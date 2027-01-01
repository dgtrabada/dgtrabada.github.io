*****
Samba
*****

Samba es una implementación libre del protocolo de archivos compartidos de Microsoft Windows **SMB** (Server Message Block), también conocido por el nombre de su dialecto antiguo CIFS (hoy obsoleto; las versiones actuales del protocolo son SMB2 y SMB3). De esta forma, es posible que computadoras con GNU/Linux, macOS o Unix en general se vean como servidores o actúen como clientes en redes de Windows. Samba también permite validar usuarios haciendo de Controlador Principal de Dominio (PDC), como miembro de dominio e incluso como un dominio Active Directory para redes basadas en Windows; aparte de ser capaz de servir colas de impresión, directorios compartidos y autenticar con su propio archivo de usuarios.

El servidor son dos servicios: **smbd**, que sirve los archivos y las impresoras (puerto 445), y **nmbd**, que se encarga de la resolución de nombres NetBIOS en redes antiguas. La configuración está en ``/etc/samba/smb.conf``.

.. raw:: html

   <details class="ejercicio" id="ejercicio-1-compartir-una-carpeta-sin-autenticacion"><summary>Ejercicio 1: Compartir una carpeta sin autenticación</summary>

Podemos ver el `vídeo <https://mediateca.educa.madrid.org/video/hpxp95mqhnryu8v7>`_.

.. _preparar-la-maquina:

**Preparar la máquina**

Haz un **nuevo clon enlazado** de **MV Ubuntu Server 26.04**, generando nuevas direcciones MAC. Para poder entrar en la carpeta compartida desde tu ordenador, la máquina tiene que estar en su misma red:

* En VirtualBox, en **Configuración/Red**, cambia el **Adaptador 1** a **Adaptador puente**.
* La MV viene con la IP fija 10.0.2.10, que es de la red NAT. En ``/etc/netplan/00-installer-config.yaml`` cámbiala para que tome la IP por DHCP de la red del aula:

  .. code-block:: yaml

    network:
      ethernets:
        enp0s3:
          dhcp4: true
      version: 2

* Aplica los cambios y apunta la IP que le ha dado el DHCP (la usarás en lugar de ``IP`` en el resto del ejercicio):

  .. code-block:: bash

    sudo netplan apply
    ip -4 a show enp0s3

.. _instalar-y-configurar-samba:

**Instalar y configurar Samba**

Instalamos el servidor de samba:

.. code-block:: bash

 sudo apt install samba

Al final de ``/etc/samba/smb.conf`` añadimos el recurso:

.. code-block:: bash

 [share]
  comment = Ubuntu File Server Share
  path = /srv/samba/share
  browseable = yes
  guest ok = yes
  read only = no
  create mask = 0755

* **[share]** es el nombre con el que se verá el recurso en la red.
* **guest ok = yes** permite entrar sin usuario ni contraseña (invitado).
* **read only = no** permite escribir.
* **create mask** son los permisos con los que se crearán los archivos nuevos.

Creamos la carpeta:

.. code-block:: bash

 sudo mkdir -p /srv/samba/share

Le cambiamos el propietario al usuario invitado de Samba:

.. code-block:: bash

 sudo chown nobody:nogroup /srv/samba/share/

En el caso de tener problemas puedes probar con ``chmod a+rwx`` (vale para salir del paso en el laboratorio, pero en un servidor real hay que ajustar los permisos, no abrirlos del todo).

Comprobamos que no hay errores en la configuración y reiniciamos el servicio:

.. code-block:: bash

  testparm
  sudo systemctl restart smbd

.. _acceder-al-recurso:

**Acceder al recurso**

* Desde GNU/Linux, en el administrador de archivos: ``smb://IP/share/``
* Desde la terminal podemos listar los recursos que comparte un servidor y también montarlos:

  .. code-block:: bash

   smbclient -L //IP                                    # listar los recursos compartidos
   sudo apt install cifs-utils
   sudo mount -t cifs //IP/share /mnt -o guest          # montar el share como invitado

* Desde Windows: ``\\IP\share``

Desde el administrador de archivos de tu ordenador, entra en la carpeta compartida y crea dentro una carpeta con tu apellido.

.. raw:: html

   <details class="entrega" id="entrega-samba-sin-autenticacion"><summary>Entrega: Ejercicio Samba 1: Compartir una carpeta sin autenticación</summary>

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/samba_ej_carpeta.jpg

Tiene que verse:

* La carpeta con tu apellido en el administrador de archivos de tu ordenador, dentro del recurso compartido.
* En el servidor, la salida de ``ip a``, ``whoami`` y ``ls /srv/samba/share``, con la misma carpeta.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-2-compartir-una-carpeta-con-usuario-y-contrasena"><summary>Ejercicio 2: Compartir una carpeta con usuario y contraseña</summary>

En la misma máquina vamos a compartir otra carpeta a la que solo pueda entrar un usuario, con contraseña.

Samba tiene su **propia base de datos de contraseñas**, separada de la del sistema: el usuario debe existir en Linux y además hay que darlo de alta en Samba con ``smbpasswd``. Crea el usuario **tunombre** y dalo de alta en Samba:

.. code-block:: bash

 sudo adduser tunombre
 sudo smbpasswd -a tunombre     # da de alta el usuario en Samba y le asigna contraseña

Añadimos al final de ``/etc/samba/smb.conf`` un recurso que solo admite a ese usuario:

.. code-block:: bash

 [privado]
  comment = Carpeta privada
  path = /srv/samba/privado
  browseable = yes
  guest ok = no
  read only = no
  valid users = tunombre

Creamos la carpeta, se la asignamos al usuario y reiniciamos:

.. code-block:: bash

 sudo mkdir -p /srv/samba/privado
 sudo chown tunombre:tunombre /srv/samba/privado
 sudo systemctl restart smbd

Al acceder a ``smb://IP/privado/`` (o ``\\IP\privado`` desde Windows) nos pedirá el usuario y la contraseña **de Samba**. Entra con **tunombre** y crea dentro un archivo llamado **tuapellido.txt**.

.. raw:: html

   <details class="entrega" id="entrega-samba-usuario-contrasena"><summary>Entrega: Ejercicio Samba 2: Compartir una carpeta con usuario y contraseña</summary>

Sube el **pantallazo**\ :sup:`2` en el que se vea:

* La ventana del administrador de archivos de tu ordenador que pide el usuario y la contraseña al abrir ``smb://IP/privado/`` (o ``\\IP\privado``), con **tunombre** escrito en el usuario.

Sube el **pantallazo**\ :sup:`3` en el que se vea:

* El recurso **privado** abierto en el administrador de archivos de tu ordenador, con el archivo **tuapellido.txt**.
* En el servidor, la salida de ``ls -l /srv/samba/privado``: el propietario de **tuapellido.txt** es **tunombre**, porque Samba crea los archivos con el usuario que ha entrado.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-3-samba-como-controlador-de-dominio"><summary>Ejercicio 3 (voluntario): Samba como controlador de dominio</summary>

Samba no solo comparte carpetas: también puede ser un **controlador de dominio de Active Directory**, como un Windows Server con AD DS (consulta :doc:`../windows/07_AD_DS`). Lleva dentro todo lo que necesita un dominio: el directorio (LDAP), la autenticación (Kerberos) y su propio servidor DNS. Los equipos Windows se unen a él y los usuarios inician sesión igual que con un dominio de Windows.

Vamos a crear el dominio **tunombre.local** en un Ubuntu Server, unir un Windows 11 e iniciar sesión con un usuario creado desde Linux.

.. _preparar-el-controlador-y-el-cliente:

**Preparar el controlador y el cliente**

* Haz un clon enlazado de **MV Ubuntu Server 26.04**, generando nuevas direcciones MAC, con la tarjeta de red en modo **Red NAT** (la misma red NAT del :ref:`Caso práctico: Active Directory con red NAT y red interna`). Será el controlador de dominio, con el nombre **dc** y la IP fija **10.0.2.20**:

  .. code-block:: bash

    # cat /etc/netplan/00-installer-config.yaml
    network:
      version: 2
      ethernets:
        enp0s3:
          addresses: [10.0.2.20/24]
          routes:
            - to: default
              via: 10.0.2.1
          nameservers:
            addresses: [8.8.8.8]

    # netplan apply
    # hostnamectl set-hostname dc

  En ``/etc/hosts``, borra la línea con el nombre antiguo de la máquina y añade la del controlador con su nombre completo:

  .. code-block:: bash

    10.0.2.20 dc.tunombre.local dc

* Haz un clon enlazado de :ref:`Windows 11 <instalacion_windows_11>`, también en la **Red NAT**. Necesitas unos 6 GB de RAM libres para tener las dos máquinas encendidas.

.. _crear-el-dominio:

**Crear el dominio**

En **dc**, como root, instala Samba como controlador de dominio y el cliente de Kerberos. Durante la instalación, ``krb5-user`` pregunta el reino de Kerberos: escribe **TUNOMBRE.LOCAL** y deja vacíos los servidores (luego copiaremos la configuración que genera Samba):

.. code-block:: bash

  apt install samba-ad-dc krb5-user bind9-dnsutils

Un controlador de dominio no usa los servicios de Samba de los ejercicios anteriores (``smbd``, ``nmbd`` y ``winbind``), sino uno solo, ``samba-ad-dc``. Además, el DNS del dominio lo da el propio Samba, así que desactivamos ``systemd-resolved`` y hacemos que el servidor se pregunte a sí mismo:

.. code-block:: bash

  systemctl disable --now smbd nmbd winbind
  systemctl disable --now systemd-resolved
  rm /etc/resolv.conf
  printf "nameserver 127.0.0.1\nsearch tunombre.local\n" > /etc/resolv.conf

Guarda la configuración de Samba que viene por defecto y crea el dominio con ``samba-tool domain provision``. La contraseña del administrador tiene que cumplir los requisitos de complejidad, como en Windows (al menos 7 caracteres, con mayúsculas, minúsculas, números o símbolos):

.. code-block:: bash

  mv /etc/samba/smb.conf /etc/samba/smb.conf.orig
  samba-tool domain provision --realm=TUNOMBRE.LOCAL --domain=TUNOMBRE \
      --server-role=dc --dns-backend=SAMBA_INTERNAL \
      --option="dns forwarder = 8.8.8.8" --adminpass="Admin_alumno1"

* **--realm**: el nombre DNS del dominio, en mayúsculas (es el reino de Kerberos).
* **--domain**: el nombre corto (NetBIOS), el que se pone delante del usuario: ``TUNOMBRE\tunombre1``.
* **--dns-backend=SAMBA_INTERNAL**: el DNS del dominio lo da el propio Samba, y lo que no sea del dominio lo reenvía al 8.8.8.8.

Copia la configuración de Kerberos que ha generado Samba y arranca el controlador de dominio:

.. code-block:: bash

  cp /var/lib/samba/private/krb5.conf /etc/krb5.conf
  systemctl unmask samba-ad-dc
  systemctl enable --now samba-ad-dc

Comprueba que funcionan el dominio, el DNS (los registros SRV son los que usan los clientes para encontrar el controlador) y Kerberos:

.. code-block:: bash

  samba-tool domain level show
  host -t SRV _ldap._tcp.tunombre.local
  host -t A dc.tunombre.local
  kinit administrator      # pide la contraseña del administrador del dominio
  klist                    # muestra el ticket de Kerberos

Crea dos usuarios y un grupo con ellos. Las contraseñas también deben cumplir la complejidad:

.. code-block:: bash

  samba-tool user create tunombre1 "Alumno_123" --given-name=Tunombre --surname=Uno
  samba-tool user create tunombre2 "Alumno_123"
  samba-tool group add GA
  samba-tool group addmembers GA tunombre1,tunombre2
  samba-tool user list
  samba-tool group listmembers GA

.. _unir-windows-11-al-dominio:

**Unir Windows 11 al dominio**

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/samba_ad_1.png
         :alt: Paso 1: DNS del controlador de dominio

      **Paso 1:** El cliente tiene que usar como DNS el controlador de dominio, porque es el que conoce el dominio **tunombre.local**. Con ``ncpa.cpl`` abre las propiedades de **Ethernet**, entra en **Protocolo de Internet versión 4 (TCP/IPv4)** y pon como servidor DNS preferido **10.0.2.20**. La IP se sigue recibiendo automáticamente de la red NAT.

   .. container:: paso

      .. image:: imagenes/samba_ad_2.png
         :alt: Paso 2: Nombre del equipo y dominio

      **Paso 2:** Con ``sysdm.cpl``, en **Nombre de equipo**, pulsa **Cambiar**. Pon de nombre **W11-tunombre**, marca **Dominio**, escribe **tunombre.local** y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/samba_ad_3.png
         :alt: Paso 3: Credenciales del dominio

      **Paso 3:** Escribe el usuario **administrator** y la contraseña que pusiste al crear el dominio. Puede tardar un poco en aparecer esta ventana.

   .. container:: paso

      .. image:: imagenes/samba_ad_4.png
         :alt: Paso 4: Unido al dominio

      **Paso 4:** El equipo se ha unido al dominio, igual que si el controlador fuera un Windows Server. Acepta y reinicia el equipo.

   .. container:: paso

      .. image:: imagenes/samba_ad_5.png
         :alt: Paso 5: Iniciar sesión con un usuario del dominio

      **Paso 5:** En la pantalla de inicio, elige **Otro usuario** y entra como **TUNOMBRE\\tunombre1**, el usuario que creaste desde Linux. Debajo aparece **Iniciar sesión en TUNOMBRE**. La primera vez tarda unos minutos, porque Windows crea el perfil del usuario.

Ya en la sesión de tunombre1, abre un **Símbolo del sistema** y comprueba quién eres, qué controlador de dominio te ha validado y a qué grupos perteneces:

.. code-block:: bash

  whoami
  echo %logonserver%
  net user tunombre1 /domain | findstr /c:Nombre /c:*

.. raw:: html

   <details class="entrega" id="entrega-samba-ad"><summary>Entrega: Ejercicio Samba 3: Samba como controlador de dominio</summary>

Sube el **pantallazo**\ :sup:`4`, como este:

.. image:: imagenes/samba_ad_ej_dc.png
   :scale: 70%

Tiene que verse, en **dc**:

* El registro SRV de LDAP, que apunta a ``dc.tunombre.local``.
* Los usuarios **tunombre1** y **tunombre2**, miembros del grupo **GA**.
* El equipo **W11-TUNOMBRE$** en la lista de equipos del dominio.

Sube el **pantallazo**\ :sup:`5`, como este:

.. image:: imagenes/samba_ad_ej_w11.png
   :scale: 70%

Tiene que verse, en **W11-tunombre** con la sesión de tunombre1:

* ``tunombre\tunombre1`` en ``whoami``.
* ``\\DC`` como servidor que ha validado la sesión.
* Que tunombre1 es miembro del grupo **GA**, creado desde Linux.

.. raw:: html

   </details>

.. raw:: html

   </details>

Cuando termines y lo haya corregido el profesor, borra los clones enlazados, pero deja las máquinas originales.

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

   <style>
   .pasos-control { display: flex; align-items: center; gap: .6em; flex-wrap: wrap; margin: .6em 0; }
   .pasos-control input[type=range] { flex: 1; min-width: 12em; }
   .pasos-control button { padding: 3px 12px; border-radius: 5px; border: 1px solid rgba(128,128,128,.6);
                           background: transparent; color: inherit; cursor: pointer; }
   .pasos-control button:hover { background: rgba(128,128,128,.15); }
   .pasos-control span { font-weight: bold; min-width: 7em; }
   </style>
   <script>
   // convierte cada bloque .visor-pasos en un visor con barra deslizante (sin JavaScript se ven todos los pasos)
   document.addEventListener('DOMContentLoaded', function () {
     document.querySelectorAll('.visor-pasos').forEach(function (cont) {
       var pasos = cont.querySelectorAll(':scope > .paso'), n = pasos.length;
       var ctrl = document.createElement('div');
       ctrl.className = 'pasos-control';
       ctrl.innerHTML = '<button type="button">&#9664; Anterior</button>' +
         '<input type="range" min="1" max="' + n + '" value="1">' +
         '<button type="button">Siguiente &#9654;</button><span></span>';
       cont.insertBefore(ctrl, cont.firstChild);
       var barra = ctrl.querySelector('input'), botones = ctrl.querySelectorAll('button'), etiqueta = ctrl.querySelector('span');
       function muestra(i) {
         i = Math.max(1, Math.min(n, i));
         barra.value = i;
         pasos.forEach(function (p, k) { p.style.display = k === i - 1 ? '' : 'none'; });
         etiqueta.textContent = 'Paso ' + i + ' de ' + n;
       }
       barra.addEventListener('input', function () { muestra(+barra.value); });
       botones[0].addEventListener('click', function () { muestra(+barra.value - 1); });
       botones[1].addEventListener('click', function () { muestra(+barra.value + 1); });
       muestra(1);
     });
   });
   </script>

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
