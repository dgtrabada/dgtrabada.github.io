**********
DHCP y DNS
**********

En una red, cada equipo necesita una dirección IP, una puerta de enlace y un servidor DNS. El **DHCP** se los da automáticamente y el **DNS** traduce los nombres (``www.tunombre.com``) a direcciones IP. En Ubuntu Server lo habitual es usar **Kea** como servidor DHCP y **BIND9** como servidor DNS, los dos de ISC (*Internet Systems Consortium*). Kea sustituye a ``isc-dhcp-server``, que ya no se mantiene.

DHCP
====

El **DHCP** (*Dynamic Host Configuration Protocol*) usa UDP: el servidor escucha en el puerto **67** y el cliente en el **68**. Cuando un equipo arranca sin IP, la pide en cuatro pasos, que se conocen como **DORA**:

#. **Discover**: el cliente pregunta por difusión (*broadcast*) si hay algún servidor DHCP.
#. **Offer**: el servidor le ofrece una IP.
#. **Request**: el cliente pide esa IP.
#. **Ack**: el servidor la confirma.

Puedes ver estos paquetes capturados con Wireshark en el :ref:`Caso práctico: Router Cisco (DHCP)`.

Lo que se configura en el servidor:

* **Rango** (*pool*): las direcciones que puede repartir.
* **Concesión** (*lease*): el tiempo durante el que el cliente puede usar la IP. Antes de que termine, el cliente la renueva.
* **Reserva**: una IP fija para un equipo concreto, identificado por la dirección **MAC** de su tarjeta. Así un servidor o una impresora reciben siempre la misma IP, pero se siguen configurando por DHCP.
* **Opciones**: lo que se da además de la IP, como la puerta de enlace (``routers``) y los servidores DNS (``domain-name-servers``).

DNS
===

El **DNS** (*Domain Name System*) usa el puerto **53**. Los nombres se organizan en una jerarquía de **zonas**: la raíz (``.``), los dominios de primer nivel (``com``, ``es``…) y por debajo los demás (``tunombre.com``). Cada zona la gestiona un servidor **autoritativo**, que tiene sus datos en un **fichero de zona**.

* **Zona directa**: de nombre a IP (``tunombre.com``).
* **Zona inversa**: de IP a nombre. Se escribe con la IP al revés y el sufijo ``in-addr.arpa``; la red 172.16.0.0/16 es la zona ``16.172.in-addr.arpa``.

Los registros más usados son:

.. list-table::
   :header-rows: 1

   * - Registro
     - Para qué sirve
   * - **SOA**
     - Datos de la zona: servidor principal, correo del responsable, número de serie y tiempos
   * - **NS**
     - Servidor DNS de la zona
   * - **A**
     - Nombre → dirección IPv4 (**AAAA** para IPv6)
   * - **CNAME**
     - Alias de otro nombre
   * - **MX**
     - Servidor de correo del dominio, con su prioridad
   * - **PTR**
     - IP → nombre, en la zona inversa

Si al servidor le preguntan por un nombre que no es de sus zonas (``google.es``), lo resuelve preguntando a otros servidores (**recursión**) o se lo pasa a otro servidor DNS (**reenviador**, *forwarder*), como el 8.8.8.8.

Para hacer consultas se usan ``dig`` y ``nslookup``:

.. code-block:: bash

  dig www.tunombre.com             # registro A (y el CNAME si es un alias)
  dig tunombre.com MX +short       # solo la respuesta, del registro MX
  dig -x 172.16.0.11 +short        # consulta inversa (PTR)
  dig @172.16.0.10 www.tunombre.com  # preguntando a un servidor concreto
  nslookup www.tunombre.com

.. raw:: html

   <details class="ejercicio" id="ejercicio-1-servidor-dhcp-con-kea"><summary>Ejercicio 1: Servidor DHCP con Kea</summary>

Usamos las máquinas del :ref:`Caso práctico: clúster Ubuntu Server con NAT y red interna`: **compute-0-0** ya hace de router de la red interna y ahora también repartirá las IP. **compute-0-1** y **compute-0-2** dejarán de tener la IP fija y la pedirán por DHCP. Todo se hace como root.

.. _configurar-el-servidor-dhcp:

**Configurar el servidor DHCP**

Antes de nada, mira en **compute-0-1** la dirección MAC de su tarjeta de red, porque le vamos a reservar la IP 172.16.0.11:

.. code-block:: bash

  ip -br link show enp0s3

En **compute-0-0**, instala Kea y guarda una copia de la configuración que trae, que es un ejemplo muy largo:

.. code-block:: bash

  apt install kea-dhcp4-server
  cp /etc/kea/kea-dhcp4.conf /root/kea-dhcp4.conf.orig

Sustituye el contenido de ``/etc/kea/kea-dhcp4.conf`` por el siguiente, cambiando la MAC por la de tu compute-0-1:

.. code-block:: json

  {
  "Dhcp4": {
      "interfaces-config": {
          "interfaces": [ "enp0s8" ]
      },
      "lease-database": {
          "type": "memfile",
          "persist": true,
          "name": "/var/lib/kea/kea-leases4.csv"
      },
      "valid-lifetime": 3600,
      "subnet4": [
          {
              "id": 1,
              "subnet": "172.16.0.0/16",
              "pools": [ { "pool": "172.16.0.100 - 172.16.0.200" } ],
              "option-data": [
                  { "name": "routers", "data": "172.16.0.10" },
                  { "name": "domain-name-servers", "data": "172.16.0.10" }
              ],
              "reservations": [
                  {
                      "hw-address": "08:00:27:8f:ec:60",
                      "ip-address": "172.16.0.11",
                      "hostname": "compute-0-1"
                  }
              ]
          }
      ]
  }
  }

* **interfaces**: Kea solo reparte IP por la tarjeta de la red interna, ``enp0s8``. La ``enp0s3`` es la de NAT, que ya recibe su configuración de VirtualBox.
* **lease-database**: las concesiones se guardan en el fichero ``/var/lib/kea/kea-leases4.csv``.
* **valid-lifetime**: la concesión dura 3600 segundos (una hora).
* **subnet4**: la red, con su rango (de la 172.16.0.100 a la 172.16.0.200), las opciones y las reservas. La puerta de enlace y el DNS son compute-0-0 (172.16.0.10), que montaremos como servidor DNS en el ejercicio 2.

Comprueba que el fichero no tiene errores y reinicia el servicio. La comprobación se hace como el usuario ``_kea``, porque AppArmor no deja a ``kea-dhcp4`` leer la configuración como root y daría ``Unable to open file``:

.. code-block:: bash

  sudo -u _kea kea-dhcp4 -t /etc/kea/kea-dhcp4.conf
  systemctl restart kea-dhcp4-server
  systemctl status kea-dhcp4-server

.. _configurar-los-clientes:

**Configurar los clientes**

En **compute-0-1** y en **compute-0-2**, cambia el netplan para que la tarjeta de la red interna pida la IP por DHCP, en lugar de la IP fija, la puerta de enlace y el DNS que tenía:

.. code-block:: bash

  # cat /etc/netplan/00-installer-config.yaml
  network:
    version: 2
    ethernets:
      enp0s3:
        dhcp4: true

  # netplan apply

Comprueba en compute-0-1 que ha recibido la IP reservada, la puerta de enlace y el DNS, y que sigue teniendo internet:

.. code-block:: bash

  ip -4 -br a show enp0s3
  ip route | grep default
  resolvectl dns enp0s3
  ping -c2 8.8.8.8

compute-0-2 no tiene reserva, así que recibe la primera IP libre del rango, la 172.16.0.100. En compute-0-0 se ve cada concesión en el registro del servicio:

.. code-block:: bash

  journalctl -u kea-dhcp4-server -o cat | grep LEASE_ALLOC

.. raw:: html

   <details class="entrega" id="entrega-dhcp"><summary>Entrega: Ejercicio 1: Servidor DHCP con Kea</summary>

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/dhcp_ej_cliente.png
   :scale: 70%

Tiene que verse, en **compute-0-1**:

* La MAC de la tarjeta, la misma que pusiste en la reserva.
* La IP **172.16.0.11**, la puerta de enlace y el DNS **172.16.0.10**, recibidos por DHCP (``proto dhcp``).
* El ``ping`` a internet.

Sube el **pantallazo**\ :sup:`2`, como este:

.. image:: imagenes/dhcp_ej_servidor.png
   :scale: 60%

Tiene que verse, en **compute-0-0**:

* El servicio ``kea-dhcp4-server`` **active (running)**.
* Las concesiones de compute-0-1 (172.16.0.11, la reservada para su MAC) y de compute-0-2 (172.16.0.100, del rango).

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-2-servidor-dns-con-bind9"><summary>Ejercicio 2: Servidor DNS con BIND9</summary>

Ahora compute-0-0 será también el servidor DNS de la red interna, con la zona **tunombre.com** (cambia **tunombre** por tu nombre). Los clientes ya lo usan como DNS, porque se lo da el DHCP.

En **compute-0-0**, instala BIND9:

.. code-block:: bash

  apt install bind9

.. _configurar-el-servidor-dns:

**Configurar el servidor DNS**

La configuración está en ``/etc/bind``. En ``named.conf.options`` indicamos a quién responde el servidor y a qué servidor pasa las consultas que no son de sus zonas. Guarda una copia y déjalo así:

.. code-block:: bash

  # cp /etc/bind/named.conf.options /root/named.conf.options.orig
  # cat /etc/bind/named.conf.options
  options {
  	directory "/var/cache/bind";
  	forwarders { 8.8.8.8; };
  	allow-query { localhost; 172.16.0.0/16; };
  	allow-recursion { localhost; 172.16.0.0/16; };
  };

* **forwarders**: las consultas de otros dominios se reenvían al 8.8.8.8.
* **allow-query** y **allow-recursion**: solo responde al propio servidor y a la red interna.

Declara las dos zonas al final de ``/etc/bind/named.conf.local``. ``primary`` indica que este servidor es el principal de la zona:

.. code-block:: bash

  zone "tunombre.com" {
  	type primary;
  	file "/etc/bind/db.tunombre.com";
  };

  zone "16.172.in-addr.arpa" {
  	type primary;
  	file "/etc/bind/db.172.16";
  };

Crea el fichero de la zona directa, ``/etc/bind/db.tunombre.com``. En los ficheros de zona, ``@`` es el nombre de la zona, ``;`` empieza un comentario y los nombres completos acaban en punto (``compute-0-0.tunombre.com.``); los que no llevan punto se completan con la zona (``www`` es ``www.tunombre.com``):

.. code-block:: bash

  $TTL 86400
  @	IN	SOA	compute-0-0.tunombre.com. admin.tunombre.com. (
  		1	; serie
  		3600	; refresco
  		900	; reintento
  		604800	; caducidad
  		86400 )	; TTL negativo
  @		IN	NS	compute-0-0.tunombre.com.
  @		IN	MX 10	correo.tunombre.com.
  compute-0-0	IN	A	172.16.0.10
  compute-0-1	IN	A	172.16.0.11
  correo		IN	A	172.16.0.10
  www		IN	CNAME	compute-0-0

* **SOA**: el servidor principal es compute-0-0 y el correo del responsable es ``admin@tunombre.com`` (en el fichero, la ``@`` se escribe como un punto).
* **MX 10**: el correo del dominio va a ``correo.tunombre.com``, con prioridad 10 (si hay varios, se usa primero el de número más bajo).
* **www** es un alias de compute-0-0.

Y el de la zona inversa, ``/etc/bind/db.172.16``. Como la zona es ``16.172.in-addr.arpa``, la IP 172.16.0.11 se escribe ``11.0``:

.. code-block:: bash

  $TTL 86400
  @	IN	SOA	compute-0-0.tunombre.com. admin.tunombre.com. (
  		1	; serie
  		3600	; refresco
  		900	; reintento
  		604800	; caducidad
  		86400 )	; TTL negativo
  @	IN	NS	compute-0-0.tunombre.com.
  10.0	IN	PTR	compute-0-0.tunombre.com.
  11.0	IN	PTR	compute-0-1.tunombre.com.

Comprueba la configuración y las dos zonas, y reinicia el servicio, que se llama ``named``:

.. code-block:: bash

  named-checkconf
  named-checkzone tunombre.com /etc/bind/db.tunombre.com
  named-checkzone 16.172.in-addr.arpa /etc/bind/db.172.16
  systemctl restart named
  systemctl status named

Cada vez que cambies un fichero de zona, **aumenta el número de serie** y recarga la zona con ``rndc reload``.

.. _probar-desde-el-cliente:

**Probar desde el cliente**

En **compute-0-1**, consulta los registros de tu zona y comprueba que también resuelve los nombres de internet, gracias al reenviador:

.. code-block:: bash

  dig www.tunombre.com +noall +answer
  dig tunombre.com MX +short
  dig -x 172.16.0.11 +short
  ping -c2 google.es

Usa siempre el nombre completo: ``ping compute-0-0`` no funciona, pero ``ping compute-0-0.tunombre.com`` sí.

.. raw:: html

   <details class="entrega" id="entrega-dns"><summary>Entrega: Ejercicio 2: Servidor DNS con BIND9</summary>

Sube el **pantallazo**\ :sup:`3`, como este:

.. image:: imagenes/dns_ej_dig.png
   :scale: 70%

Tiene que verse, en **compute-0-1**:

* Que ``www.tunombre.com`` es un alias (CNAME) de ``compute-0-0.tunombre.com``, con la IP 172.16.0.10.
* El registro MX, ``correo.tunombre.com``.
* La consulta inversa: 172.16.0.11 es ``compute-0-1.tunombre.com``.
* El ``ping`` a ``google.es``, que se resuelve a través de compute-0-0.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <style>
   details.ejercicio{border:1px solid #ccc;border-radius:6px;margin:0 0 1em;padding:.4em 1em}
   details.ejercicio>summary>a,details.entrega>summary>a{color:inherit;text-decoration:none}
   details.ejercicio>summary>a:hover,details.entrega>summary>a:hover{text-decoration:underline}
   details.ejercicio>summary{font-size:1.2em;font-weight:bold;cursor:pointer;padding:.3em 0}
   details.ejercicio[open]>summary{border-bottom:1px solid #ccc;margin-bottom:.8em}
   details.entrega{border:1px solid #ddd;border-left:4px solid #2a7ab0;border-radius:6px;margin:1em 0;padding:.3em 1em}
   details.entrega>summary{cursor:pointer;padding:.2em 0;font-weight:bold;color:#2a7ab0}
   details.entrega[open]>summary{border-bottom:1px solid #ddd;margin-bottom:.8em}
   </style>

.. raw:: html

   <script>
   // al llegar por un enlace a un ejercicio, abre su desplegable
   (function () {
     function abrir() {
       var id = decodeURIComponent(location.hash.slice(1));
       var destino = id && document.getElementById(id);
       var d = destino && destino.closest('details');
       if (!d) { return; }
       while (d) { d.open = true; d = d.parentElement.closest('details'); }
       destino.scrollIntoView();
     }
     window.addEventListener('load', abrir);
     window.addEventListener('hashchange', abrir);
   })();
   // el título de cada ejercicio y entrega es su propio enlace: al abrirlo, la dirección del navegador apunta a él
   document.querySelectorAll('details.ejercicio[id] > summary, details.entrega[id] > summary').forEach(function (s) {
     var d = s.parentElement, a = document.createElement('a');
     a.href = '#' + d.id;
     while (s.firstChild) { a.appendChild(s.firstChild); }
     s.appendChild(a);
     s.addEventListener('click', function (e) {
       if (e.ctrlKey || e.metaKey || e.shiftKey) { return; }
       e.preventDefault();
       d.open = !d.open;
       if (d.open) { history.replaceState(null, '', '#' + d.id); }
       else if (location.hash === '#' + d.id) { history.replaceState(null, '', location.pathname + location.search); }
     });
   });
   </script>
