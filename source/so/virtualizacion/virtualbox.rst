**********
VirtualBox
**********

.. image:: ../imagenes/virtualbox.png

Resumen:

**OVF/OVA** : es un estándar abierto para empaquetar y distribuir un dispositivo virtual que consta de una o varias máquinas virtuales (VM).

**Clonación completa**: se crea una copia exacta e independiente de la máquina original, incluyendo todos los archivos de disco duro virtual. Tarda más y ocupa más espacio, pero el clon no depende para nada de la máquina original (se puede mover o borrar cualquiera de las dos).

**Clonación enlazada**: se crea una nueva máquina, pero sus discos virtuales no son una copia, sino archivos de **diferencias** vinculados a los discos de la máquina original (VirtualBox crea para ello una instantánea de la original). Por eso el clon se crea casi al instante y ocupa muy poco espacio: solo va guardando lo que cambia respecto a la original. A cambio, la máquina original no se puede borrar mientras existan sus clones, y no podrás mover el clon a otro ordenador sin mover también los discos originales. Es la que usaremos en los casos prácticos para crear varias máquinas a partir de una misma base.

Al clonar, en **Política de dirección MAC** conviene elegir **"Generar nuevas direcciones MAC para todos los adaptadores de red"**: como ya sabemos, en una misma LAN no puede haber dos interfaces de red con igual MAC, y si el clon conserva las MAC de la original tendremos problemas de red a nivel de enlace en cuanto arranquen las dos a la vez. Si nos encontramos con MAC duplicadas después de clonar, hay que cambiarlas a mano en la configuración de red de la MV.

**VirtualBox Guest Additions** es un conjunto de controladores y aplicaciones del sistema que mejoran el rendimiento y la funcionalidad de un sistema operativo invitado que se ejecuta dentro de una máquina virtual de VirtualBox. Cuando instalas las Guest Additions en el sistema operativo invitado, se habilitan funciones como carpetas compartidas, integración de ratón sin problemas, mejor soporte de video y mejor rendimiento.

El paquete de Guest Additions proporciona controladores adicionales para el hardware de tu máquina virtual, incluyendo gráficos, redes y dispositivos de entrada. También incluye utilidades que te permiten redimensionar la ventana de la máquina virtual dinámicamente, compartir carpetas entre el sistema anfitrión y el invitado, y habilitar el intercambio de portapapeles.

**Las instantáneas (snapshots)** en VirtualBox son una característica que te permite guardar el estado actual de una máquina virtual en un punto específico del tiempo. Con las instantáneas, puedes capturar una imagen completa de la máquina virtual, incluyendo su configuración, discos virtuales y memoria, y luego restaurarla posteriormente si es necesario.

Al crear una instantánea, VirtualBox guarda una copia del estado actual de la máquina virtual, incluyendo los registros de la CPU, la memoria y el estado de los discos virtuales. Esto te permite revertir fácilmente a ese punto en el tiempo en caso de que realices cambios o configuraciones que desees deshacer más adelante.

**Las tecnologías VT-x** (Intel Virtualization Technology) y **AMD-V** (AMD Virtualization) son extensiones de hardware que proporcionan soporte para la virtualización en procesadores Intel y AMD, respectivamente. Estas tecnologías permiten que los hipervisores, como VirtualBox, ejecuten máquinas virtuales de manera más eficiente y segura. Si habilitamos esa opción, entonces también podremos habilitar "Habilitar **paginación anidada**" que mejorará aún más el rendimiento del sistema permitiendo gestionar la memoria por medio del hardware y no del software.

**los discos duros estáticos** tienen un tamaño fijo, ofrecen un rendimiento constante pero pueden ocupar más espacio en el almacenamiento del host. **Los discos duros dinámicos** crecen según sea necesario, permiten un uso eficiente del almacenamiento y son más fáciles de migrar y copiar, pero pueden experimentar fragmentación y pueden tener un rendimiento ligeramente inferior en comparación con los discos estáticos

**La opción PAE/NX** permite habilitar el acceso a más de 4 GB de memoria RAM en sistemas de 32 bits y se habilita la protección NX para mejorar la seguridad del sistema. Si se deshabilita, el sistema operativo y las aplicaciones estarán limitados a utilizar solo 4 GB de memoria y no se aprovechará la protección NX.

En “**Carpetas Compartidas**”, podemos crear una carpeta compartida entre la máquina anfitrión y la invitada. Para ello, hacemos clic en “Agregar Carpeta compartida”…

En Avanzado, podemos cambiar otras opciones, como puede ser el permitir que ambos sistemas, el invitado y el anfitrión, puedan **compartir el portapapeles**, lo que permitirá copiar y pegar de uno a otro.

* **RED**

  * **Cable conectado** que se encuentra en la parte de opciones avanzadas en la sección de red de la MV (también en el menú contextual del icono de red que se encuentra en la parte inferior derecha de la ventana de la MV, eligiendo Connect Network Adapter, o a través del menú de la MV Dispositivos -> Red).
  * **Modo NAT** es la forma más sencilla que tiene una MV para acceder a una red externa. Por lo general, no se requiere ninguna configuración en la red, ni en el anfitrión ni en el invitado. Por esta razón, es el modo de red por defecto en VB. En modo NAT, VB coloca un router entre el exterior (hacia donde hace NAT) y el invitado. Dicho router posee un servidor DHCP que sirve hacia el interior. Este router mapea el tráfico desde y hacia la MV de forma transparente. Cada MV en modo NAT tendrá su propio router, por lo que estarán en redes aisladas, lo que implica, que por defecto, las MMVV que tienen su tarjeta de red en modo NAT no pueden verse entre sí.
    La MV recibe por DHCP la IP **10.0.2.15**, con puerta de enlace **10.0.2.2** y DNS **10.0.2.3**.
  * **Modo Red NAT**, el cual funciona como el router de nuestra casa, es decir, los equipos que estén dentro de la misma red NAT podrán comunicarse entre sí, y es aquí donde radica la diferencia con el modo NAT el cual siempre constituye una red con un único equipo y no de varios como ahora es el caso.
    Para utilizarlo tenemos que crear la red NAT : Desde el menú Archivo -> Herramientas -> Administrador de red -> Redes NAT.
    La red que crea VirtualBox por defecto (**NatNetwork**) es la 10.0.2.0/24, con puerta de enlace **10.0.2.1** y servidor DHCP en la **10.0.2.3**, que reparte IP a partir de la 10.0.2.4. Si ponemos las IP a mano, conviene desactivar el DHCP de la red NAT para que no haya conflictos.
  * **Reenvío de puertos**: con NAT y Red NAT las MMVV salen al exterior, pero desde fuera (incluido el anfitrión) no se puede llegar a ellas. Para eso está el reenvío de puertos: una regla que redirige lo que llega a un puerto del anfitrión hacia un puerto de una MV. Por ejemplo, la regla *TCP, IP anfitrión 127.0.0.1, puerto anfitrión 2222, IP invitado 10.0.2.4, puerto invitado 22* permite conectarse por ssh a la MV desde el anfitrión con ``ssh -p2222 user@127.0.0.1``. En modo NAT se configura en Configuración -> Red -> Avanzadas -> Reenvío de puertos, y en Red NAT en la pestaña Reenvío de puertos de la red.
  * **Modo Adaptador puente** simula que la tarjeta virtual está conectada al mismo switch que la tarjeta física del anfitrión, por lo tanto, la MV se va a comportar como si fuese un equipo más dentro de la misma red física en la que está el equipo anfitrión.
  * **Modo Red interna**, podemos construir redes aisladas, en las cuales solo habrá comunicación entre las MsVs que pertenezcan a la misma red interna (por defecto se llama **intnet**). En una red interna no hay ningún router de VirtualBox ni servidor DHCP, así que las MMVV **no tienen salida a internet** y hay que ponerles las IP a mano.
  * **Modo Solo-anfitrión** se utiliza para crear una red interna a la que pertenecerá también el equipo anfitrión, algo que no sucede en el modo Red interna. La red que crea VirtualBox por defecto es la 192.168.56.0/24: el anfitrión tiene la 192.168.56.1 y el servidor DHCP la 192.168.56.100. Tampoco tiene salida a internet.

Resumen de los modos de red:

==================  =========  ===============  ===============================  ========
Modo                MV ↔ MV    MV → anfitrión   Anfitrión → MV                   Internet
==================  =========  ===============  ===============================  ========
NAT                 No         Sí               Solo con reenvío de puertos      Sí
Red NAT             Sí         Sí               Solo con reenvío de puertos      Sí
Adaptador puente    Sí         Sí               Sí                               Sí
Red interna         Sí         No               No                               No
Solo-anfitrión      Sí         Sí               Sí                               No
==================  =========  ===============  ===============================  ========

.. note::

   No confundas la puerta de enlace de los dos modos NAT, aunque los dos usen la red 10.0.2.0/24: en **NAT** es la **10.0.2.2** y en **Red NAT** es la **10.0.2.1**. Para saber cuál está usando una máquina, mira su ruta por defecto:

   .. code-block:: bash

     root@compute-0-0:~# ip route | grep default
     default via 10.0.2.2 dev enp0s3

   Si sale ``10.0.2.2`` la tarjeta está en modo **NAT**, que es el que usamos en **MV Ubuntu Server 26.04** y en sus clones. Si la tarjeta está en **Red NAT** y la máquina sigue con la puerta de enlace ``10.0.2.2`` (o al revés), no tendrá internet.




.. toctree::
   :hidden:

   virtualbox_introduccion.rst
   virtualbox_particiones.rst

Comandos útiles de VirtualBox
-----------------------------

- ``VBoxManage list vms``: Listar máquinas virtuales
- ``VBoxManage list runningvms``: Listar máquinas virtuales que están ejecutándose
- ``VBoxManage startvm 'Ubuntu Server 24.04' --type headless``: Ejecutarla sin entorno gráfico
- ``VBoxManage controlvm 'Ubuntu Server 24.04' savestate``: Guardar el estado

En modo gráfico (``Ctrl_derecho`` es la **tecla anfitrión** por defecto):

* ``Ctrl_derecho`` : libera el ratón y el teclado capturados por la MV
* ``Ctrl_derecho + Supr`` : Ctrl + Alt + Supr
* ``Ctrl_derecho + f`` : pasar/volver de pantalla completa
* ``Ctrl_derecho + c`` : pasar/volver de modo escalado

Iniciar un live CD (drbl-live)
------------------------------

Un **live CD** es un sistema que arranca desde la ISO sin instalar nada. Usamos **drbl-live** para particionar discos, montar RAID y LVM o clonar.

Sigue los pasos en el siguiente visor (mueve la barra o usa los botones). No guarda nada de su configuración al apagar, así que los pasos del **9 al 13** hay que repetirlos cada vez que se arranca:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/drbl_p1.png
         :alt: Paso 1: página de descarga

      **Paso 1:** entra en `drbl.org/download <https://drbl.org/download/>`__ y pulsa en la versión **stable**.

   .. container:: paso

      .. image:: imagenes/drbl_p2.png
         :alt: Paso 2: descargar la ISO

      **Paso 2:** elige **amd64** y cambia el tipo de archivo a **iso**, porque viene puesto *zip*. Pulsa **Download**.

   .. container:: paso

      .. image:: imagenes/drbl_p3.png
         :alt: Paso 3: máquina virtual nueva

      **Paso 3:** en VirtualBox, pulsa **Nueva**.

   .. container:: paso

      .. image:: imagenes/drbl_p4.png
         :alt: Paso 4: nombre e imagen ISO

      **Paso 4:** escribe el nombre de la máquina. Despliega **ISO Image** y elige **Otro...**

   .. container:: paso

      .. image:: imagenes/drbl_p5.png
         :alt: Paso 5: elegir la ISO

      **Paso 5:** busca la ISO que has descargado, en **Descargas**, y pulsa **Abrir**.

   .. container:: paso

      .. image:: imagenes/drbl_p6.png
         :alt: Paso 6: sistema operativo

      **Paso 6:** VirtualBox no reconoce esta ISO y pone *Other/Unknown*, que es de 32 bits. Cámbialo a **Linux**, **Other Linux** y **Other Linux (64-bit)**, y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/drbl_p7.png
         :alt: Paso 7: memoria y disco

      **Paso 7:** pon **2048 MB** de memoria y el tamaño de disco que pida el ejercicio. Pulsa **Siguiente** y después **Terminar**.

   .. container:: paso

      .. image:: imagenes/drbl_p8.png
         :alt: Paso 8: iniciar la máquina

      **Paso 8:** la máquina ya tiene la ISO en la unidad óptica. Pulsa **Iniciar**.

   .. container:: paso

      .. image:: imagenes/drbl_p9.png
         :alt: Paso 9: otros modos de arranque

      **Paso 9:** en el menú de arranque elige **Other modes of DRBL Live**.

   .. container:: paso

      .. image:: imagenes/drbl_p10.png
         :alt: Paso 10: modo gráfico seguro

      **Paso 10:** elige **Safe graphic settings** (modo gráfico seguro). Con la opción por defecto la pantalla se puede quedar en negro.

   .. container:: paso

      .. image:: imagenes/drbl_p11.png
         :alt: Paso 11: pregunta del teclado

      **Paso 11:** cuando pregunte por el teclado, escribe ``2`` (*Don't touch keymap*) y pulsa Intro.

   .. container:: paso

      .. image:: imagenes/drbl_p12.png
         :alt: Paso 12: iniciar el escritorio

      **Paso 12:** pulsa Intro para dejar la opción ``0``, que inicia el escritorio.

   .. container:: paso

      .. image:: imagenes/drbl_p13.png
         :alt: Paso 13: teclado en español

      **Paso 13:** abre una terminal y pon el teclado en español:

      .. code-block:: bash

         setxkbmap -layout es

**Si la máquina virtual ya está creada**, apágala y mete la ISO en **Configuración / Almacenamiento**: selecciona la unidad óptica del controlador IDE, pulsa en el icono del disco de la derecha y elige **Choose a Disk File...** Para añadir más discos duros, usa el icono del disco con el **+** verde del controlador SATA.

.. image:: imagenes/drbl_iso_configuracion.png
   :scale: 70%

Caso práctico: clúster Ubuntu Server con NAT y red interna
----------------------------------------------------------

Para los casos prácticos con varias máquinas haz **cuatro clones enlazados** de **MV Ubuntu Server 26.04**, generando nuevas direcciones MAC, con estos nombres y esta red. El usuario **root** de **compute-0-0** tiene que poder conectarse por **ssh sin contraseña** a compute-0-1, compute-0-2 y compute-0-3:

* **compute-0-0**

  * Tarjeta de red modo "NAT" : 10.0.2.10/24 con puerta de enlace 10.0.2.2 y el puerto 2222 del anfitrión reenviado al 22, tal como viene en **MV Ubuntu Server 26.04**
  * Tarjeta de red modo "Red interna" : 172.16.0.10/16

* **compute-0-1**

  * Tarjeta de red modo "Red interna" : 172.16.0.11/16 (tiene internet a través de compute-0-0)

* **compute-0-2**

  * Tarjeta de red modo "Red interna" : 172.16.0.12/16 (tiene internet a través de compute-0-0)

* **compute-0-3**

  * Tarjeta de red modo "Red interna" : 172.16.0.13/16 (tiene internet a través de compute-0-0)

Para que compute-0-1, compute-0-2 y compute-0-3 tengan internet, **compute-0-0** tiene que hacer de router, reenviando el tráfico de la red interna hacia la tarjeta en modo NAT. Lo hacemos con **nftables**, el sistema de filtrado de paquetes y firewall del kernel de Linux:

.. code-block:: bash

  apt install nftables

Añadimos en ``/etc/nftables.conf``:

.. code-block:: bash

  table ip nat {
      chain postrouting {
          type nat hook postrouting priority 100;
          oifname "enp0s3" ip saddr 172.16.0.0/16 masquerade
      }
  }

  table ip filter {
      chain forward {
          type filter hook forward priority 0;
          policy drop;
          ip saddr 172.16.0.0/16 oifname "enp0s3" accept
          ip daddr 172.16.0.0/16 ct state established,related accept
      }
  }

Activamos ``ip_forward`` para que el servidor enrute, ahora y de forma permanente:

.. code-block:: bash

  sysctl -w net.ipv4.ip_forward=1
  echo "net.ipv4.ip_forward=1" > /etc/sysctl.d/99-router.conf

Habilitamos el servicio y lo iniciamos:

.. code-block:: bash

  systemctl enable nftables
  systemctl start nftables

Vídeo: `Clúster Ubuntu Server con NAT y red interna <https://mediateca.educa.madrid.org/video/jlwnwz9ngv4lo7mc>`__

.. important::

   Sube al curso un **pantallazo** como el del vídeo, con este comando lanzado desde **compute-0-0**:

   .. code-block:: bash

      root@compute-0-0:~# ssh compute-0-1 ping -c2 8.8.8.8

   Tiene que verse que el ``ssh`` **no pide contraseña** y que compute-0-1 **tiene internet** a través de compute-0-0.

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
