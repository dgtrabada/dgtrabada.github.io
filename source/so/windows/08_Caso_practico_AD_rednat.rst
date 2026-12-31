*********************************************************************
Caso práctico: Active Directory con red NAT y red interna
*********************************************************************

En este caso práctico vamos a montar el dominio **tunombre.empresa.local** con un controlador de dominio (**SRV-tunombre**) y tres clientes Windows 11. Antes de empezar repasa la teoría de :doc:`07_AD_DS` y haz el :doc:`08_Caso_practico_AD`. Puedes apoyarte en los vídeos [#v1]_.

El caso está dividido en 28 ejercicios. Pulsa sobre un ejercicio para abrirlo; casi todos terminan con la **entrega** que tienes que subir al curso.

**Las máquinas del caso**

Vamos a trabajar con cuatro clones enlazados, el servidor y tres clientes. No te preocupes si ahora te parecen muchos datos: se van configurando a lo largo de los ejercicios. Esta lista es para que sepas qué vamos a montar y para consultarla cuando te haga falta:

* Clon enlazado 1 de :ref:`Windows Server 2025 <ad_caso_ws2025>` llamado **SRV-tunombre** (controlador de dominio) con dos tarjetas de red:

  * Tarjeta de red en modo "Red NAT": 10.0.2.10/24, puerta de enlace 10.0.2.1 y DNS 8.8.8.8. Es la que da salida a internet.
  * Tarjeta de red en modo "Red interna": 172.16.0.10/16, sin puerta de enlace.

* Clon enlazado 2 de :ref:`Windows 11 <instalacion_windows_11>` llamado **WC1-tunombre** con una tarjeta de red en modo "Red interna": 172.16.0.11/16, puerta de enlace 172.16.0.10 y DNS 172.16.0.10.
* Clon enlazado 3 de :ref:`Windows 11 <instalacion_windows_11>` llamado **WC2-tunombre** con una tarjeta de red en modo "Red interna": 172.16.0.12/16, puerta de enlace 172.16.0.10 y DNS 172.16.0.10.
* Clon enlazado 4 de :ref:`Windows 11 <instalacion_windows_11>` llamado **WC3-tunombre** con una tarjeta de red en modo "Red interna" y **configuración automática (DHCP)**: recibirá la 172.16.0.100 del servidor cuando configuremos el DHCP.

Fíjate en que la puerta de enlace y el DNS de los clientes son el propio servidor: los clientes están en una red interna sin salida directa, y será el servidor quien les dé acceso al exterior haciendo de router (NAT), además de ser su controlador de dominio, su DNS y su servidor DHCP.

El servidor debe tener **IP fija** en las dos tarjetas: va a ser el controlador de dominio, el DNS y la puerta de enlace de la red interna, y los clientes lo tienen que localizar siempre en la misma dirección.

.. admonition:: Consejo
   :class: tip

   Todos los ejercicios se hacen sobre las mismas máquinas (**no** se hace un clon por ejercicio) y los ejercicios **1 al 7** son la base de los demás, así que cuando termines el 7 apaga todas las máquinas y haz una **instantánea** de cada una: si algo sale mal más adelante, restaura las de **todas** a la vez, para que el servidor y los clientes sigan de acuerdo.

Montar el dominio
-----------------

.. raw:: html

   <details class="ejercicio" id="maquinas-virtuales"><summary>Ejercicio 1: Máquinas virtuales, escritorio remoto y enrutamiento</summary>

**Máquinas virtuales y red**

Crea los cuatro clones enlazados de **Las máquinas del caso**, al principio de la página, cada uno con sus tarjetas de red.

Prepara la Red NAT en VirtualBox (pasos 1 y 2) y configura las dos tarjetas del servidor (pasos 3 a 5) siguiendo los pasos en el siguiente visor:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_nat1.png
         :alt: Paso 1: Red NAT en VirtualBox

      **Paso 1:** En VirtualBox abre la herramienta **Red** (el icono recuadrado de la izquierda; solo sale en modo **Expert**, que se elige en **Preferencias**) y la pestaña **Redes NAT**. Comprueba que tienes ``NatNetwork`` con la red **10.0.2.0/24**; si no hay ninguna, pulsa **Crear**. Si no ves la parte de abajo, selecciona la red y pulsa **Propiedades**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_nat2.png
         :alt: Paso 2: Reenvío de puertos para el Escritorio remoto

      **Paso 2:** Desde el anfitrión no se puede llegar directamente a una máquina que está en la Red NAT, así que reenviamos un puerto del anfitrión al **Escritorio remoto** del servidor. En la pestaña **Reenvío de puertos**, pulsa **+**, haz doble clic en cada casilla para rellenar la regla y pulsa **Aplicar**:

      * **Nombre:** RDP
      * **Protocolo:** TCP
      * **IP anfitrión:** 127.0.0.1 y **puerto anfitrión:** 33389
      * **IP invitado:** 10.0.2.10 (el servidor) y **puerto invitado:** 3389, el del Escritorio remoto

      Si ya tenías otras reglas, de otros casos prácticos, déjalas como están.

   .. container:: paso

      .. image:: imagenes/ad_rednat_red1.png
         :alt: Paso 3: tarjetas RedNAT y RedInterna

      **Paso 3:** En el servidor, en **Panel de control/Redes e Internet/Conexiones de red** (``ncpa.cpl``), cambia el nombre de las dos tarjetas a **RedNAT** y **RedInterna** (selecciona la tarjeta y pulsa **F2**, o botón derecho del ratón/**Cambiar nombre**): así sabrás en todo momento cuál es cada una cuando el asistente de enrutamiento te pida elegir.

   .. container:: paso

      .. image:: imagenes/ad_rednat_red2.png
         :alt: Paso 4: IP de la tarjeta RedInterna

      **Paso 4:** En **RedInterna/Propiedades/Protocolo de Internet versión 4** pon la **172.16.0.10** con máscara **255.255.0.0**, sin puerta de enlace.

   .. container:: paso

      .. image:: imagenes/ad_rednat_red3.png
         :alt: Paso 5: ipconfig del servidor

      **Paso 5:** Comprueba con ``ipconfig`` las dos IP y que la puerta de enlace de **RedNAT** es la **10.0.2.1**. Con ``ping 8.8.8.8`` comprueba que el servidor sale a internet.

      .. code-block:: powershell

         ipconfig | findstr "Adaptador IPv4 Puerta"
         ping -n 2 8.8.8.8

En los clientes con IP fija, en **Ethernet/Propiedades/Protocolo de Internet versión 4** pon su IP, la puerta de enlace y el DNS del servidor. Por ejemplo, en **WC1-tunombre**:

.. image:: imagenes/ad_rednat_red4.png
   :scale: 50%

.. _escritorio-remoto:

**Escritorio remoto**


El puerto **33389** del anfitrión ya está reenviado al **3389** del servidor (paso 2 del visor anterior). Falta activar el Escritorio remoto y conectarse.

En el servidor activa el Escritorio remoto en **Configuración/Sistema/Escritorio remoto** o con ``sconfig`` (opción 7, **h** para habilitar y **1** para exigir la autenticación a nivel de red). Al activarlo se abre también la regla del firewall.

.. image:: imagenes/ad_rednat_rdp1.png
   :scale: 50%

Con PowerShell:

.. code-block:: powershell

   Set-ItemProperty 'HKLM:\System\CurrentControlSet\Control\Terminal Server' -Name fDenyTSConnections -Value 0
   Enable-NetFirewallRule -DisplayGroup "Escritorio remoto"   # "Remote Desktop" si el sistema está en inglés

Para conectarte desde el anfitrión:

* Desde Windows: ``mstsc`` (Conexión a Escritorio remoto), conectando a ``127.0.0.1:33389``.
* Desde GNU/Linux: Remmina o ``xfreerdp /v:127.0.0.1:33389 /u:Administrador``.

.. _configurar-servicio-de-enrutamiento:

**Configurar servicio de enrutamiento**


Para que los clientes de la red interna tengan internet, el servidor tiene que hacer de router.

.. note::

   En una red real **no se suele enrutar con Windows Server**, y menos con el controlador de dominio. Lo habitual es que la salida a internet la dé un router o un cortafuegos dedicado (un equipo de red, o una distribución como pfSense u OPNsense, o un GNU/Linux con nftables como en el :ref:`Caso práctico: clúster Ubuntu Server con NAT y red interna`), y que el controlador de dominio se limite a dar el directorio y el DNS: cuantos menos servicios tenga, menos superficie de ataque y menos cosas que se caen a la vez. Aquí lo hacemos con el servidor para no añadir otra máquina y para ver cómo funciona el rol de Acceso remoto.

Para instalar el rol de enrutamiento sigue los pasos en el siguiente visor:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_rol1.png
         :alt: Paso 1: rol Acceso remoto

      **Paso 1:** En **Administrador del servidor/Panel/Agregar roles y características**, elige **Instalación basada en características o en roles** y el servidor **SRV-tunombre**. En **Roles de servidor** marca **Acceso remoto**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_rol2.png
         :alt: Paso 2: servicios de rol

      **Paso 2:** En **Servicios de rol** marca **DirectAccess y VPN (RAS)** y **Enrutamiento**, y acepta las características que te pide añadir (también se añade el rol de servidor web IIS). Sigue hasta **Instalar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_rol3.png
         :alt: Paso 3: instalación correcta

      **Paso 3:** Cuando en la bandera de notificaciones ponga **Instalación correcta**, **reinicia el servidor**: si no, la consola de Enrutamiento y acceso remoto puede no llegar a abrirse.

Para configurar el **enrutamiento** con NAT sigue los pasos en el siguiente visor:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_rr1.png
         :alt: Paso 1: Herramientas/Enrutamiento y acceso remoto

      **Paso 1:** **Administrador del servidor/Herramientas/Enrutamiento y acceso remoto**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_rr2.png
         :alt: Paso 2: Configurar y habilitar

      **Paso 2:** Botón derecho del ratón sobre **SRV-TUNOMBRE (local)/Configurar y habilitar Enrutamiento y acceso remoto**. En la bienvenida del asistente pulsa Siguiente.

   .. container:: paso

      .. image:: imagenes/ad_rednat_rr3.png
         :alt: Paso 3: Traducción de direcciones de red (NAT)

      **Paso 3:** Elige **Traducción de direcciones de red (NAT)**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_rr4.png
         :alt: Paso 4: interfaz pública RedNAT

      **Paso 4:** Como interfaz pública elige **RedNAT** (10.0.2.10): es la que da salida a internet. Aquí se ve por qué renombramos las tarjetas.

   .. container:: paso

      .. image:: imagenes/ad_rednat_rr5.png
         :alt: Paso 5: configurar más adelante DNS y DHCP

      **Paso 5:** Elige **Configurar más adelante los servicios de nombres y direcciones**: el DNS lo instalará Active Directory y el DHCP lo configuraremos en el ejercicio 3.

   .. container:: paso

      .. image:: imagenes/ad_rednat_rr6.png
         :alt: Paso 6: resumen

      **Paso 6:** Comprueba el resumen (NAT en la interfaz **RedNAT**) y pulsa **Finalizar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_rr7.png
         :alt: Paso 7: aviso del firewall

      **Paso 7:** Puede salir un aviso de que no se pueden abrir los puertos de Enrutamiento y acceso remoto en el firewall. Es para las conexiones VPN, que no vamos a usar: pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_rr8.png
         :alt: Paso 8: error al iniciar el servicio

      **Paso 8:** Si la máquina va lenta, también puede salir un error al iniciar el servicio. Pulsa **Aceptar** y espera un poco: lo que importa es el paso siguiente.

   .. container:: paso

      .. image:: imagenes/ad_rednat_rr9.png
         :alt: Paso 9: NAT con las dos interfaces

      **Paso 9:** **SRV-TUNOMBRE (local)** tiene que tener la flecha verde, y en **IPv4/NAT** tienen que aparecer **RedNAT** y **RedInterna**. Si la flecha está en rojo, botón derecho del ratón sobre el servidor/**Todas las tareas/Iniciar**.

En **WC1-tunombre** comprueba que ya sale a internet con ``ping 8.8.8.8``. En cambio, ``ping www.google.com`` todavía falla: su DNS es 172.16.0.10 y en el servidor aún no hay ningún servidor DNS.

.. image:: imagenes/ad_rednat_rr10.png
   :scale: 50%

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="instalacion-de-active-directory-y-del-dominio-tunombre-empresa-local"><summary>Ejercicio 2: Instalación de Active Directory y del dominio tunombre.empresa.local</summary>

.. _ad_instalar:

**Necesitas tener hecho:** el ejercicio 1.


Igual que en el caso anterior, en **SRV-tunombre** instala el rol **Servicios de dominio de Active Directory** y promueve el servidor a controlador de dominio de un bosque nuevo, esta vez con el dominio **tunombre.empresa.local**. Sigue los pasos en el siguiente visor:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_ad1.png
         :alt: Paso 1: rol Servicios de dominio de Active Directory

      **Paso 1:** En **Administrador del servidor/Panel/Agregar roles y características**, elige **Instalación basada en características o en roles** y el servidor **SRV-tunombre**. En **Roles de servidor** marca **Servicios de dominio de Active Directory** y acepta las características que te pide añadir. Sigue hasta **Instalar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_ad2.png
         :alt: Paso 2: Promover este servidor a controlador de dominio

      **Paso 2:** Al terminar, pulsa **Promover este servidor a controlador de dominio**. Si has cerrado la ventana, está en el icono de advertencia (la bandera) del Administrador del servidor.

   .. container:: paso

      .. image:: imagenes/ad_rednat_ad3.png
         :alt: Paso 3: nuevo bosque tunombre.empresa.local

      **Paso 3:** **Agregar un nuevo bosque** con el dominio raíz **tunombre.empresa.local**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_ad4.png
         :alt: Paso 4: DNS, catálogo global y contraseña DSRM

      **Paso 4:** **DNS** y **Catálogo global** marcados; contraseña DSRM [#DSRM]_ **@lumn0**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_ad5.png
         :alt: Paso 5: advertencia de la delegación DNS

      **Paso 5:** La advertencia de la delegación DNS es normal: no hay ningún servidor DNS con la zona **empresa.local** en el que delegar tunombre.empresa.local. Deja sin marcar **Crear delegación DNS**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_ad6.png
         :alt: Paso 6: nombre NetBIOS TUNOMBRE

      **Paso 6:** Nombre NetBIOS [#NetBIOS]_ **TUNOMBRE**: el asistente lo saca de la primera parte del dominio (como mucho 15 caracteres). En **Rutas de acceso** y **Revisar opciones** deja lo que viene.

   .. container:: paso

      .. image:: imagenes/ad_rednat_ad7.png
         :alt: Paso 7: comprobación de requisitos previos

      **Paso 7:** En la comprobación de requisitos previos vuelve a salir la advertencia de la delegación. Pulsa **Instalar**: el servidor se reinicia solo. Después entrarás como **TUNOMBRE\\Administrador**.

Cuando se reinicie, comprueba que el DNS de las dos tarjetas del servidor es él mismo (127.0.0.1): ahora el servidor es el DNS del dominio, y ya resuelve nombres de internet:

.. code-block:: powershell

   Get-DnsClientServerAddress -AddressFamily IPv4 | ft InterfaceAlias,ServerAddresses
   Resolve-DnsName www.google.com -Type A

.. image:: imagenes/ad_rednat_ad8.png
   :scale: 50%

Los nombres de internet los resuelve gracias a los **reenviadores**: al promover, el asistente pone como reenviador el DNS que tenía la tarjeta (8.8.8.8). Lo puedes ver en **Administrador del servidor/Herramientas/DNS**, botón derecho del ratón sobre **SRV-TUNOMBRE/Propiedades/Reenviadores**, o con ``Get-DnsServerForwarder``. Si no estuviera, añade 8.8.8.8.

.. image:: imagenes/ad_rednat_ad9.png
   :scale: 50%

Vuelve a **WC1-tunombre**: ahora ``ping www.google.com`` sí tiene que funcionar, porque el servidor ya responde a las consultas DNS.

.. image:: imagenes/ad_rednat_ad10.png
   :scale: 50%

La zona **tunombre.empresa.local** se crea con las actualizaciones dinámicas en **Solo con seguridad**: los equipos del dominio registrarán su nombre en el DNS ellos mismos (lo comprobarás en el ejercicio 7, en :ref:`Sacar un equipo del dominio <sacar-un-equipo-del-dominio>`), así que no hace falta cambiarlo.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="dhcp-en-la-red-interna"><summary>Ejercicio 3: DHCP en la red interna</summary>

**Necesitas tener hechos:** los ejercicios 1 y 2.


Hasta ahora hemos dado las IP a mano. Vamos a hacer que el servidor reparta la configuración de red en la red interna, como hace el router de casa:

Instala el rol **Servidor DHCP** y crea un ámbito para la red interna. Sigue los pasos en el siguiente visor:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_dh1.png
         :alt: Paso 1: rol Servidor DHCP

      **Paso 1:** En **Administrador del servidor/Agregar roles y características** marca **Servidor DHCP**, acepta las características y pulsa **Instalar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dh2.png
         :alt: Paso 2: Completar configuración de DHCP

      **Paso 2:** Al terminar, en la bandera de notificaciones pulsa **Completar configuración de DHCP**. Si no aparece (o cerraste el aviso), pulsa la **bandera** de la parte de arriba del Administrador del servidor: ahí sigue el enlace mientras no se complete.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dh3.png
         :alt: Paso 3: grupos de seguridad y autorización

      **Paso 3:** Con las credenciales de **TUNOMBRE\\Administrador** pulsa **Confirmar**: crea los grupos de seguridad y **autoriza** el servidor en Active Directory. En un dominio, un DHCP sin autorizar no reparte direcciones; así se evita que cualquiera monte un DHCP pirata en la red.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dh4.png
         :alt: Paso 4: Ámbito nuevo

      **Paso 4:** En **Herramientas/DHCP**, despliega **srv-tunombre.tunombre.empresa.local** y, con el botón derecho del ratón sobre **IPv4**, elige **Ámbito nuevo**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dh5.png
         :alt: Paso 5: nombre del ámbito

      **Paso 5:** Nombre **RedInterna-tunombre**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dh6.png
         :alt: Paso 6: intervalo de direcciones

      **Paso 6:** De **172.16.0.100** a **172.16.0.200**; la longitud **16** y la máscara **255.255.0.0** las pone solo.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dh7.png
         :alt: Paso 7: enrutador

      **Paso 7:** Antes salen dos pantallas en las que no hay que cambiar nada, solo pulsar **Siguiente**: en **Agregar exclusiones y retraso** no añadas ninguna exclusión (sirven para que el DHCP no reparta IP del intervalo que ya tienen equipos con IP fija) y en **Duración de la concesión** deja los **8 días**. Después deja **Configurar estas opciones ahora** y como enrutador escribe **172.16.0.10** y pulsa **Agregar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dh8.png
         :alt: Paso 8: dominio y DNS

      **Paso 8:** El dominio **tunombre.empresa.local** y el DNS **172.16.0.10** ya vienen puestos.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dh9.png
         :alt: Paso 9: activar el ámbito

      **Paso 9:** Antes sale **Servidores WINS**: no pongas ninguno y pulsa **Siguiente** (WINS es el antiguo servicio de nombres NetBIOS, ya no se usa). Después elige **Activar este ámbito ahora** y pulsa **Finalizar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dh10.png
         :alt: Paso 10: ámbito activo

      **Paso 10:** El ámbito aparece como **Activo**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dh11.png
         :alt: Paso 11: enlaces con las dos tarjetas

      **Paso 11:** En **IPv4/Propiedades/Opciones avanzadas/Enlaces** vienen marcadas las dos tarjetas.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dh12.png
         :alt: Paso 12: enlace solo en RedInterna

      **Paso 12:** Desmarca **RedNAT** y acepta: el servidor solo dará servicio por **RedInterna** (172.16.0.10). En la red NAT ya reparte IP VirtualBox y no queremos que nuestro DHCP conteste por ahí.

1. En **WC3-tunombre**, que tiene la red en automático, ejecuta:

   .. code-block:: powershell

     ipconfig /renew
     ipconfig /all

   Tiene que tener una IP entre 172.16.0.100 y 172.16.0.200, y en **Puerta de enlace predeterminada** y **Servidores DNS**, 172.16.0.10.

#. Haz que WC3-tunombre reciba siempre la misma IP con una **reserva**. La reserva asocia la IP a la **dirección MAC** de la tarjeta.

   .. container:: visor-pasos

      .. container:: paso

         .. image:: imagenes/ad_rednat_dh13.png
            :alt: Paso 1: concesión de WC3

         **Paso 1:** En **Ámbito/Concesiones de direcciones** aparece la concesión de WC3. Todavía tiene el nombre que traía la plantilla (**DESKTOP-…**): le cambiaremos el nombre al unirlo al dominio.

      .. container:: paso

         .. image:: imagenes/ad_rednat_dh14.png
            :alt: Paso 2: Agregar a reserva

         **Paso 2:** Botón derecho del ratón sobre la concesión y **Agregar a reserva**.

      .. container:: paso

         .. image:: imagenes/ad_rednat_dh15.png
            :alt: Paso 3: concesión convertida en reserva

         **Paso 3:** Acepta el aviso: la concesión ya es una reserva con la IP que tenía.

      .. container:: paso

         .. image:: imagenes/ad_rednat_dh16.png
            :alt: Paso 4: IP de la reserva en gris

         **Paso 4:** En las propiedades de la reserva (**Ámbito/Reservas**) la **Dirección IP** sale en gris: no se puede cambiar. Si la IP no es la 172.16.0.100, cancela, elimina la reserva y créala de nuevo.

      .. container:: paso

         .. image:: imagenes/ad_rednat_dh17.png
            :alt: Paso 5: Reserva nueva

         **Paso 5:** Botón derecho del ratón sobre **Reservas** y **Reserva nueva…**.

      .. container:: paso

         .. image:: imagenes/ad_rednat_dh18.png
            :alt: Paso 6: datos de la reserva

         **Paso 6:** Nombre **WC3-tunombre**, IP **172.16.0.100** y la **dirección MAC** de WC3 (la *Dirección física* de ``ipconfig /all``, escrita sin guiones). Pulsa **Agregar** y después **Cerrar**.

      .. container:: paso

         .. image:: imagenes/ad_rednat_dh19.png
            :alt: Paso 7: reserva creada

         **Paso 7:** La reserva aparece en **Ámbito/Reservas**.

      .. container:: paso

         .. image:: imagenes/ad_rednat_dh20.png
            :alt: Paso 8: ipconfig /all en WC3

         **Paso 8:** En WC3-tunombre vuelve a ejecutar ``ipconfig /renew`` e ``ipconfig /all``: ya tiene la **172.16.0.100**.

      .. container:: paso

         .. image:: imagenes/ad_rednat_dh21.png
            :alt: Paso 9: concesión con la reserva

         **Paso 9:** En **Concesiones de direcciones** la concesión aparece como **Reserva (activa)**.

.. raw:: html

   <details class="entrega" id="entrega-dhcp"><summary>Entrega: Ejercicio 3: DHCP en la red interna</summary>

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/ad_rednat_entrega_dhcp.png
   :scale: 50%

Tiene que verse:

* En el servidor, la consola DHCP con el ámbito **RedInterna-tunombre** y la reserva de **WC3-tunombre** en 172.16.0.100.
* En WC3-tunombre, el comando ``ipconfig /all`` y su salida, con la dirección física, DHCP habilitado, la IP 172.16.0.100 y la puerta de enlace y el DNS 172.16.0.10.

.. raw:: html

   </details>

.. raw:: html

   </details>

Usuarios y equipos
------------------

.. raw:: html

   <details class="ejercicio" id="unidades-organizativas"><summary>Ejercicio 4: Unidades organizativas</summary>

**Necesitas tener hechos:** los ejercicios 1 y 2.


La estructura lógica de Windows Server se basa en la utilización de dominios y unidades organizativas. En un dominio se puede crear una jerarquía de unidades organizativas, las cuales pueden contener usuarios, grupos, equipos, impresoras y carpetas compartidas, además de otras unidades organizativas.

Para crear las unidades organizativas, en **Administrador del servidor/Herramientas/Usuarios y equipos de Active Directory**, dentro del dominio **tunombre.empresa.local** haz clic con el botón derecho del ratón -> Nuevo -> Unidad Organizativa, y crea la siguiente estructura:

* OU=Oficinas

  * OU=Madrid

    * OU=Ventas

    * OU=Marketing

    * OU=Administración

  * OU=Barcelona

    * OU=Ventas

    * OU=Marketing

    * OU=Administración

* OU=Departamentos

  * OU=Recursos Humanos

  * OU=Finanzas

  * OU=IT

* OU=Usuarios

  * OU=Empleados

  * OU=Contratistas

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_uo1.png
         :alt: Paso 1: Nuevo/Unidad organizativa

      **Paso 1:** Botón derecho del ratón sobre **tunombre.empresa.local/Nuevo/Unidad organizativa**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_uo2.png
         :alt: Paso 2: UO Oficinas

      **Paso 2:** Escribe el nombre (**Oficinas**) y deja marcado **Proteger contenedor contra eliminación accidental**. Para las UO de dentro, haz lo mismo sobre la UO padre.

   .. container:: paso

      .. image:: imagenes/ad_rednat_uo3.png
         :alt: Paso 3: UO dentro de otra UO

      **Paso 3:** Para crear una UO dentro de otra, haz botón derecho del ratón sobre la UO padre: por ejemplo, para Madrid y Barcelona, sobre **Oficinas/Nuevo/Unidad organizativa**; y para Ventas, Marketing y Administración, sobre **Madrid** o **Barcelona**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_uo4.png
         :alt: Paso 4: estructura de UO

      **Paso 4:** La estructura terminada. Despliega las UO con la flechita de la izquierda para comprobar que cada una está dentro de la que le corresponde.

* La **OU Oficinas** se utiliza para agrupar las unidades organizativas por ubicación geográfica.

* Las **OU Madrid y Barcelona** se utilizan para agrupar los departamentos dentro de cada oficina.

* La **OU Departamentos** se utiliza para agrupar las unidades organizativas por función.

* La **OU Usuarios** se utiliza para agrupar las cuentas de usuario.

La notación ``OU=…`` es la de LDAP (ver :ref:`Nombres LDAP de los objetos`). Por ejemplo, la UO Administración de Barcelona es ``OU=Administración,OU=Barcelona,OU=Oficinas,DC=tunombre,DC=empresa,DC=local``.

.. _borrar-una-uo-protegida:

**Borrar una UO protegida**


Al crear las UO dejamos marcado **Proteger contenedor contra eliminación accidental**, así que no se pueden borrar sin más. Para verlo, crea una UO llamada **Prueba** y bórrala siguiendo el visor:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_uo5.png
         :alt: Paso 1: UO Prueba

      **Paso 1:** Botón derecho del ratón sobre **tunombre.empresa.local/Nuevo/Unidad organizativa**. Llámala **Prueba** y deja marcado **Proteger contenedor contra eliminación accidental**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_uo6.png
         :alt: Paso 2: Eliminar

      **Paso 2:** Botón derecho del ratón sobre **Prueba/Eliminar** y confirma con **Sí**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_uo7.png
         :alt: Paso 3: no se puede eliminar

      **Paso 3:** No deja: *No tiene suficientes privilegios para eliminar Prueba, o bien este objeto está protegido contra eliminación accidental*. Pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_uo8.png
         :alt: Paso 4: Características avanzadas

      **Paso 4:** La protección se quita en la pestaña **Objeto** de las propiedades, que solo aparece con **Ver/Características avanzadas** activado. Al activarlo también se ven contenedores del sistema que normalmente están ocultos (LostAndFound, Program Data, System…).

   .. container:: paso

      .. image:: imagenes/ad_rednat_uo9.png
         :alt: Paso 5: pestaña Objeto

      **Paso 5:** Botón derecho del ratón sobre **Prueba/Propiedades**, pestaña **Objeto**: ahí está marcado **Proteger objeto contra eliminación accidental**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_uo10.png
         :alt: Paso 6: quitar la protección

      **Paso 6:** Desmárcalo y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_uo11.png
         :alt: Paso 7: eliminar de nuevo

      **Paso 7:** Vuelve a hacer botón derecho del ratón sobre **Prueba/Eliminar** y confirma con **Sí**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_uo12.png
         :alt: Paso 8: Prueba eliminada

      **Paso 8:** Ahora sí se elimina: **Prueba** ya no aparece. Si quieres, desactiva otra vez **Ver/Características avanzadas**.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="usuarios-y-grupos"><summary>Ejercicio 5: Usuarios y grupos</summary>

**Necesitas tener hechos:** los ejercicios 1, 2 y 4.


Crea el grupo de seguridad de ámbito global (ver :ref:`Grupos del dominio`) **Empleados** dentro de la UO Empleados y el grupo **Contratistas** dentro de la UO Contratistas.

Dentro de cada unidad organizativa crea los siguientes usuarios. Para todos ellos:

* Nombre de inicio de sesión del usuario: el nombre del usuario seguido de **@tunombre.empresa.local**, por ejemplo **E01_tunombre@tunombre.empresa.local**.
* Contraseña: **@lumn0** seguido del código del usuario sin el cero, por ejemplo **@lumn0E1** (para E01_tunombre), **@lumn0E2**, **@lumn0C1** y **@lumn0C2**.
* Desmarca **El usuario debe cambiar la contraseña en el siguiente inicio de sesión**.
* La contraseña nunca expira.

Los usuarios son:

* UO Empleados

  * **E01_tunombre** perteneciente al grupo Empleados

  * **E02_tunombre** perteneciente al grupo Empleados

* UO Contratistas

  * **C01_tunombre** perteneciente al grupo Contratistas

  * **C02_tunombre** perteneciente al grupo Contratistas

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_us1.png
         :alt: Paso 1: grupo Empleados

      **Paso 1:** Botón derecho del ratón sobre la UO **Empleados/Nuevo/Grupo**: nombre **Empleados**, ámbito **Global** y tipo **Seguridad**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_us2.png
         :alt: Paso 2: nuevo usuario

      **Paso 2:** Botón derecho del ratón sobre la UO **Empleados/Nuevo/Usuario**: nombre de pila e inicio de sesión **E01_tunombre**; el dominio **@tunombre.empresa.local** ya viene puesto.

   .. container:: paso

      .. image:: imagenes/ad_rednat_us3.png
         :alt: Paso 3: contraseña

      **Paso 3:** Contraseña **@lumn0E1**. Desmarca **El usuario debe cambiar la contraseña…** y marca **La contraseña nunca expira**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_us4.png
         :alt: Paso 4: la contraseña no cumple la directiva

      **Paso 4:** Si pones **@lumn0E01** sale este error: la directiva de complejidad no deja que la contraseña contenga un trozo de 3 o más caracteres del nombre del usuario, y **E01** es un trozo de **E01_tunombre** (el guion bajo separa los trozos). Por eso quitamos el cero.

   .. container:: paso

      .. image:: imagenes/ad_rednat_us5.png
         :alt: Paso 5: Agregar a un grupo

      **Paso 5:** Botón derecho del ratón sobre el usuario/**Agregar a un grupo**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_us6.png
         :alt: Paso 6: grupo Empleados

      **Paso 6:** Escribe **Empleados**, pulsa **Comprobar nombres** y **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_us7.png
         :alt: Paso 7: UO Contratistas

      **Paso 7:** Repite los pasos 2, 3, 5 y 6 con **E02_tunombre**. Después crea el grupo **Contratistas** en la UO Contratistas, como en el paso 1, y en ella los usuarios **C01_tunombre** y **C02_tunombre** (contraseñas **@lumn0C1** y **@lumn0C2**), que meterás en el grupo Contratistas.

   .. container:: paso

      .. image:: imagenes/ad_rednat_us8.png
         :alt: Paso 8: miembros del grupo

      **Paso 8:** Para comprobar quién hay en cada grupo, haz doble clic sobre el grupo y abre la pestaña **Miembros**.

.. raw:: html

   <details class="entrega" id="entrega-ad-y-dns-con-red-interna"><summary>Entrega: Ejercicio 5: AD y DNS con red interna</summary>

Haz los ejercicios 1, 2, 4 y 5.

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/ad_rednat_entrega_ad.png
   :scale: 50%

Tiene que verse:

* En el servidor, *Usuarios y equipos de Active Directory* con la estructura de UO y los usuarios de la UO Empleados (o Contratistas).
* En **WC1-tunombre**, un ``ping www.google.com`` que funcione.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="plantilla-de-usuario"><summary>Ejercicio 6: Plantilla de usuario</summary>

**Necesitas tener hechos:** los ejercicios 1, 2, 4 y 5.


Cuando hay que crear muchos usuarios parecidos, se crea un **usuario modelo** (plantilla) con lo que tienen en común y los demás se crean con **Copiar…**. La copia se crea en la misma UO y hereda, entre otros, los **grupos** (pestaña *Miembro de*), el **departamento** y la **organización**, las opciones de la cuenta y la ruta del perfil. **No** se copian el nombre, la contraseña, la descripción ni el **puesto**. La plantilla se deja **deshabilitada** para que nadie pueda iniciar sesión con ella; para que se vea la primera en la lista, su nombre empieza por guion bajo.

Vamos a crear la plantilla **_Modelo_Contratista** y, a partir de ella, el usuario **C03_tunombre**:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_plantilla1.png
         :alt: Paso 1: nuevo usuario modelo

      **Paso 1:** Botón derecho del ratón sobre la UO **Contratistas/Nuevo/Usuario**: nombre de pila e inicio de sesión **_Modelo_Contratista**. El nombre anterior a Windows 2000 admite como mucho 20 caracteres; si te pasas, se corta.

   .. container:: paso

      .. image:: imagenes/ad_rednat_plantilla2.png
         :alt: Paso 2: cuenta deshabilitada

      **Paso 2:** Ponle una contraseña que cumpla la complejidad (por ejemplo **@lumn0M1**), desmarca **El usuario debe cambiar la contraseña…** y marca **La contraseña nunca expira** y **La cuenta está deshabilitada**. Pulsa **Siguiente** y **Finalizar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_plantilla3.png
         :alt: Paso 3: pestaña Organización

      **Paso 3:** Abre las propiedades de **_Modelo_Contratista**. En **General** pon la descripción *Plantilla para crear contratistas*. En la pestaña **Organización** escribe el puesto **Contratista externo**, el departamento **Contratas** y la organización **Empresa tunombre**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_plantilla4.png
         :alt: Paso 4: grupo Contratistas

      **Paso 4:** En la pestaña **Miembro de** pulsa **Agregar…**, escribe **Contratistas**, pulsa **Comprobar nombres** y **Aceptar**. Pulsa **Aceptar** en las propiedades.

   .. container:: paso

      .. image:: imagenes/ad_rednat_plantilla5.png
         :alt: Paso 5: Copiar

      **Paso 5:** Botón derecho del ratón sobre **_Modelo_Contratista/Copiar…**. La flecha hacia abajo del icono indica que la cuenta está deshabilitada.

   .. container:: paso

      .. image:: imagenes/ad_rednat_plantilla6.png
         :alt: Paso 6: nombre del usuario nuevo

      **Paso 6:** Se abre **Copiar objeto: Usuario**, que crea el usuario en la misma UO. Nombre de pila e inicio de sesión **C03_tunombre**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_plantilla7.png
         :alt: Paso 7: contraseña y habilitar la cuenta

      **Paso 7:** Contraseña **@lumn0C3**. Las opciones vienen copiadas de la plantilla: **desmarca La cuenta está deshabilitada**, porque si no el usuario no podrá entrar. Pulsa **Siguiente** y **Finalizar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_plantilla8.png
         :alt: Paso 8: Organización copiada

      **Paso 8:** Abre las propiedades de **C03_tunombre**. En **Organización** están el departamento y la organización de la plantilla, pero el **puesto** está vacío: no se copia.

   .. container:: paso

      .. image:: imagenes/ad_rednat_plantilla9.png
         :alt: Paso 9: grupo copiado

      **Paso 9:** En **Miembro de** aparece **Contratistas**: el usuario ya está en el grupo sin haberlo añadido a mano.

.. raw:: html

   <details class="entrega" id="entrega-plantilla-de-usuario"><summary>Entrega: Ejercicio 6: Plantilla de usuario</summary>

Sube el **pantallazo**\ :sup:`1` de las propiedades de **C03_tunombre**, como este:

.. image:: imagenes/ad_rednat_plantilla8.png
   :scale: 50%

Tiene que verse:

* El título *Propiedades de C03_tunombre*.
* En la pestaña **Organización**, el departamento **Contratas** y la organización **Empresa tunombre** copiados de la plantilla.

Sube el **pantallazo**\ :sup:`2` de las propiedades de **C03_tunombre**, como este:

.. image:: imagenes/ad_rednat_plantilla9.png
   :scale: 50%

Tiene que verse:

* En la pestaña **Miembro de**, el grupo **Contratistas**.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="unir-los-equipos-al-dominio"><summary>Ejercicio 7: Unir, sacar y mover equipos</summary>

.. _ad_unir_equipos:

**Necesitas tener hechos:** los ejercicios 1 al 5.


Puedes ver cómo se unen los equipos al dominio en el siguiente `vídeo <https://mediateca.educa.madrid.org/video/trzsz9sxr4xexhh4>`__

Vamos a unir **WC1-tunombre**, **WC2-tunombre** y **WC3-tunombre** al dominio tunombre.empresa.local. Repite en cada uno de ellos estos pasos (se muestran con WC1-tunombre):

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_un1.png
         :alt: Paso 1: ping al dominio

      **Paso 1:** Comprueba que el cliente encuentra el dominio: ``ping tunombre.empresa.local`` tiene que responder desde **172.16.0.10**. Es el requisito imprescindible, porque el cliente localiza el controlador de dominio preguntando a su DNS.

   .. container:: paso

      .. image:: imagenes/ad_rednat_un2.png
         :alt: Paso 2: menú de Inicio

      **Paso 2:** Botón derecho del ratón en **Inicio** y **Sistema**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_un3.png
         :alt: Paso 3: Dominio o grupo de trabajo

      **Paso 3:** En **Sistema/Información**, baja hasta **Vínculos relacionados** y pulsa **Dominio o grupo de trabajo**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_un4.png
         :alt: Paso 4: Propiedades del sistema

      **Paso 4:** Se abre **Propiedades del sistema** en la pestaña **Nombre de equipo**. Todos los clientes clonados se llaman igual (**DESKTOP-…**), por eso hay que cambiarles el nombre. Pulsa **Cambiar…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_un5.png
         :alt: Paso 5: nombre y dominio

      **Paso 5:** En el mismo paso escribe el nombre (**WC1-tunombre**, **WC2-tunombre** o **WC3-tunombre**) y, en **Miembro del**, marca **Dominio** y escribe **tunombre.empresa.local**. Pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_un6.png
         :alt: Paso 6: credenciales del dominio

      **Paso 6:** Te pide un usuario del dominio con permiso para unir equipos: **Administrador** y su contraseña.

   .. container:: paso

      .. image:: imagenes/ad_rednat_un7.png
         :alt: Paso 7: unido al dominio

      **Paso 7:** El equipo se ha unido al dominio.

   .. container:: paso

      .. image:: imagenes/ad_rednat_un8.png
         :alt: Paso 8: aviso del nombre DNS

      **Paso 8:** Al cambiar el nombre y unirlo al dominio a la vez puede salir este aviso. No tiene importancia: el sufijo DNS se queda en **tunombre.empresa.local**. Acepta.

   .. container:: paso

      .. image:: imagenes/ad_rednat_un9.png
         :alt: Paso 9: pendiente de reinicio

      **Paso 9:** Ya aparece el nombre completo **WC1-tunombre.tunombre.empresa.local** y el dominio, pero los cambios se aplican al reiniciar. Pulsa **Cerrar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_un10.png
         :alt: Paso 10: Reiniciar ahora

      **Paso 10:** Pulsa **Reiniciar ahora**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_un11.png
         :alt: Paso 11: equipo en Computers

      **Paso 11:** En el servidor, en *Usuarios y equipos de Active Directory*, el equipo aparece en el contenedor **Computers** (en la imagen, ya con los tres clientes unidos).

   .. container:: paso

      .. image:: imagenes/ad_rednat_un12.png
         :alt: Paso 12: Otro usuario

      **Paso 12:** Para comprobarlo, en la pantalla de inicio de sesión elige **Otro usuario**: debajo pone **Iniciar sesión en TUNOMBRE**. Entra con una cuenta del dominio, por ejemplo **E01_tunombre** (o **E01_tunombre@tunombre.empresa.local**, o **TUNOMBRE\\E01_tunombre**) y su contraseña **@lumn0E1**. La primera vez tarda porque crea el perfil del usuario.

   .. container:: paso

      .. image:: imagenes/ad_rednat_un13.png
         :alt: Paso 13: whoami y hostname

      **Paso 13:** En una terminal, ``whoami`` muestra el usuario del dominio (**tunombre\\e01_tunombre**) y ``hostname`` el nuevo nombre del equipo.

.. _sacar-un-equipo-del-dominio:

**Sacar un equipo del dominio**


Puedes ver cómo se saca un equipo del dominio en el siguiente `vídeo <https://mediateca.educa.madrid.org/video/k1eqdns24fe4d8s3>`__

Vamos a ver qué ocurre en el dominio cuando sacamos un equipo, le cambiamos el nombre y lo volvemos a meter. Lo haremos con **WC2-tunombre**, que pasará a llamarse **WC4-tunombre**:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_sa1.png
         :alt: Paso 1: cuenta local

      **Paso 1:** Entra en **WC2-tunombre** con una cuenta de **administrador local** (aquí **tunombre**): cuando el equipo salga del dominio, las cuentas del dominio dejarán de funcionar en él.

   .. container:: paso

      .. image:: imagenes/ad_rednat_sa2.png
         :alt: Paso 2: Grupo de trabajo

      **Paso 2:** Abre **Propiedades del sistema** (``sysdm.cpl``) / **Nombre de equipo** / **Cambiar…**. En **Miembro del** marca **Grupo de trabajo**, escribe **WORKGROUP** y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_sa3.png
         :alt: Paso 3: aviso del administrador local

      **Paso 3:** Avisa de que después necesitarás la contraseña del administrador local. Acepta.

   .. container:: paso

      .. image:: imagenes/ad_rednat_sa4.png
         :alt: Paso 4: credenciales

      **Paso 4:** Te pide un usuario del dominio con permiso para quitar el equipo: **Administrador**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_sa5.png
         :alt: Paso 5: unido a WORKGROUP

      **Paso 5:** El equipo ya está en el grupo de trabajo. Acepta, cierra y **reinicia**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_sa6.png
         :alt: Paso 6: cuenta deshabilitada

      **Paso 6:** En el servidor, en *Usuarios y equipos de Active Directory* / **Computers**, la cuenta **WC2-TUNOMBRE** sigue ahí: no se borra, se **deshabilita** (flecha hacia abajo en el icono).

   .. container:: paso

      .. image:: imagenes/ad_rednat_sa7.png
         :alt: Paso 7: Habilitar cuenta

      **Paso 7:** Con el botón derecho del ratón sobre ella sale **Habilitar cuenta**: confirma que está deshabilitada.

   .. container:: paso

      .. image:: imagenes/ad_rednat_sa8.png
         :alt: Paso 8: solo la cuenta local

      **Paso 8:** Al reiniciar el cliente solo aparece la cuenta local; ya no sale **Otro usuario** para entrar en el dominio.

   .. container:: paso

      .. image:: imagenes/ad_rednat_sa9.png
         :alt: Paso 9: WC4 y dominio

      **Paso 9:** Entra con la cuenta local y, en el mismo paso, cambia el nombre a **WC4-tunombre** y vuelve a unirlo al dominio **tunombre.empresa.local** (como has hecho al principio del ejercicio). Reinicia.

   .. container:: paso

      .. image:: imagenes/ad_rednat_sa10.png
         :alt: Paso 10: WC4 en Computers

      **Paso 10:** En **Computers** aparece **WC4-TUNOMBRE**: se ha creado una cuenta **nueva**; la de WC2-TUNOMBRE sigue deshabilitada.

   .. container:: paso

      .. image:: imagenes/ad_rednat_sa11.png
         :alt: Paso 11: registro DNS de WC4

      **Paso 11:** En el DNS (**Administrador del servidor/Herramientas/DNS**), en la zona **tunombre.empresa.local**, está el registro **WC4-tunombre** con la IP 172.16.0.12: lo ha creado el propio cliente al unirse al dominio (actualización dinámica segura). El registro de WC2-tunombre ya no está: el cliente lo borró al salir del dominio.

   .. container:: paso

      .. image:: imagenes/ad_rednat_sa12.png
         :alt: Paso 12: eliminar WC2

      **Paso 12:** Quitar un equipo del dominio no borra su cuenta en el servidor: bórrala tú (botón derecho del ratón / **Eliminar** / **Sí**).

   .. container:: paso

      .. image:: imagenes/ad_rednat_sa13.png
         :alt: Paso 13: Computers limpio

      **Paso 13:** Quedan **WC1-TUNOMBRE**, **WC3-TUNOMBRE** y **WC4-TUNOMBRE**.

Responde a las siguientes preguntas:

* ¿Qué ha pasado con la cuenta de **WC2-TUNOMBRE** al sacar el equipo del dominio? ¿Se ha borrado?
* Cuando el equipo ha vuelto al dominio con otro nombre, ¿ha reutilizado la cuenta antigua o se ha creado una nueva?
* ¿Qué tendrías que hacer para que en el dominio no queden cuentas de equipos que ya no existen?

.. note::

   **Si sale «No se pudo establecer una relación de confianza entre esta estación de trabajo y el dominio principal»**

   El equipo y el dominio ya no comparten la misma contraseña de la cuenta de equipo; pasa, por ejemplo, al restaurar una instantánea antigua de la máquina virtual. Las cuentas del dominio no funcionan, pero la local sí. Entra con el **administrador local**, abre PowerShell como administrador y ejecuta:

   .. code-block:: powershell

      Test-ComputerSecureChannel -Repair -Credential TUNOMBRE\Administrador

   Si devuelve ``True``, cierra la sesión y entra con la cuenta del dominio. Si no, saca el equipo del dominio y vuelve a unirlo.

.. _mover-los-equipos-a-su-uo:

**Mover los equipos a su UO**


Al unirse al dominio, los equipos quedan en el contenedor **Computers**. Vamos a mover **WC1-tunombre** y **WC3-tunombre** a la UO **Oficinas/Barcelona/Administración**; **WC4-tunombre** se queda en **Computers**.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo1.png
         :alt: Paso 1: Mover

      **Paso 1:** En **Usuarios y equipos de Active Directory**, en **Computers**, selecciona **WC1-TUNOMBRE** y **WC3-TUNOMBRE** (con **Mayús** o **Ctrl**) y, con el botón derecho del ratón, pulsa **Mover…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo2.png
         :alt: Paso 2: Oficinas/Barcelona/Administración

      **Paso 2:** Despliega **Oficinas/Barcelona**, elige **Administración** y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo3.png
         :alt: Paso 3: equipos en Administración

      **Paso 3:** Los dos equipos están ahora en **Oficinas/Barcelona/Administración**; en **Computers** solo queda **WC4-TUNOMBRE**.

Con PowerShell puedes ver en qué UO está cada equipo:

.. code-block:: powershell

   Get-ADComputer -Filter * | ft Name,DistinguishedName

.. raw:: html

   <details class="entrega" id="entrega-unir-equipos-al-ad"><summary>Entrega: Ejercicio 7: Unir equipos al AD</summary>

Haz que **WC1-tunombre** y **WC3-tunombre** aparezcan en **Oficinas/Barcelona/Administración** y deja **WC4-tunombre** en **Computers**. Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/ad_rednat_entrega_unir.png
   :scale: 50%

Tiene que verse:

* En *Usuarios y equipos de Active Directory*, **WC1-TUNOMBRE** y **WC3-TUNOMBRE** en Oficinas/Barcelona/Administración.
* En PowerShell, ``Get-ADComputer`` con WC1 y WC3 en ``OU=Administración,OU=Barcelona,OU=Oficinas`` y WC4 en ``CN=Computers``.

.. raw:: html

   </details>

.. raw:: html

   </details>

Seguridad de las cuentas
------------------------

.. raw:: html

   <details class="ejercicio" id="controlar-el-inicio-de-sesion"><summary>Ejercicio 8: Controlar el inicio de sesión</summary>

.. _ad_controlar_inicio:

**Necesitas tener hechos:** los ejercicios 1 al 7.


En la pestaña **Cuenta** de las propiedades de un usuario podemos limitar **cuándo** puede iniciar sesión (**Horas de inicio de sesión**) y **desde qué equipos** (**Iniciar sesión en**). Lo comprueba el controlador de dominio cada vez que el usuario intenta entrar, así que no hace falta reiniciar los clientes. Las horas se comparan con el **reloj del controlador de dominio**: si el servidor no está en hora, el resultado no es el esperado.

Vamos a hacer que **E02_tunombre** solo pueda entrar de lunes a viernes de 8:00 a 15:00 y, después, solo desde **WC3-tunombre**:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_login1.png
         :alt: Paso 1: pestaña Cuenta

      **Paso 1:** En el servidor, en **Usuarios y equipos de Active Directory**, abre las propiedades de **E02_tunombre** (en **Usuarios/Empleados**) y ve a la pestaña **Cuenta**. Ahí están los botones **Horas de inicio de sesión…** e **Iniciar sesión en…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_login2.png
         :alt: Paso 2: Horas de inicio de sesión

      **Paso 2:** Pulsa **Horas de inicio de sesión…**. Pulsa **Todo** y marca **Inicio de sesión denegado**; después selecciona con el ratón de **lunes a viernes** de **8:00 a 15:00** y marca **Inicio de sesión permitido**. Abajo tiene que poner *De lunes a viernes de 8:00 a 15:00 horas*. Pulsa **Aceptar** y **Aceptar** en las propiedades.

   .. container:: paso

      .. image:: imagenes/ad_rednat_login3.png
         :alt: Paso 3: error por horario

      **Paso 3:** Fuera de ese horario (por ejemplo, por la tarde o en fin de semana), intenta entrar en **WC1-tunombre** como **TUNOMBRE\\E02_tunombre**: sale *Tu cuenta tiene restricciones de tiempo que no te dejan iniciar la sesión ahora*. (Si haces la práctica por la mañana, deja permitido otro tramo, por ejemplo solo de 0:00 a 6:00.)

   .. container:: paso

      .. image:: imagenes/ad_rednat_login4.png
         :alt: Paso 4: Iniciar sesión en

      **Paso 4:** Vuelve a **Horas de inicio de sesión…**, pulsa **Todo** e **Inicio de sesión permitido** para quitar la restricción de horario. Ahora pulsa **Iniciar sesión en…**, marca **Los siguientes equipos**, escribe **WC3-tunombre**, pulsa **Agregar** y **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_login5.png
         :alt: Paso 5: error por equipo

      **Paso 5:** En **WC1-tunombre**, **E02_tunombre** ya no puede entrar: *La configuración de tu cuenta no deja que uses este equipo. Prueba con otro equipo*.

   .. container:: paso

      .. image:: imagenes/ad_rednat_login6.png
         :alt: Paso 6: E02 en WC3

      **Paso 6:** En **WC3-tunombre** sí puede iniciar sesión. Cuando termines, vuelve a dejar **Iniciar sesión en…** en **Todos los equipos** para no tener problemas en las prácticas siguientes.

.. raw:: html

   <details class="entrega" id="entrega-controlar-el-inicio-de-sesion"><summary>Entrega: Ejercicio 8: Controlar el inicio de sesión</summary>

Sube el **pantallazo**\ :sup:`1` de **WC1-tunombre** con el error de horario, como este:

.. image:: imagenes/ad_rednat_login3.png
   :scale: 50%

Tiene que verse:

* El mensaje *Tu cuenta tiene restricciones de tiempo que no te dejan iniciar la sesión ahora*.

Sube el **pantallazo**\ :sup:`2` de **WC1-tunombre** con el error de equipo, como este:

.. image:: imagenes/ad_rednat_login5.png
   :scale: 50%

Tiene que verse:

* El mensaje *La configuración de tu cuenta no deja que uses este equipo*.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="directivas-de-contrasenas"><summary>Ejercicio 9: Directivas de contraseñas</summary>

**Necesitas tener hechos:** los ejercicios 1 al 7.


La directiva de contraseñas de todo el dominio está en la GPO **Default Domain Policy** (ver :ref:`Directivas de contraseñas del dominio`). Vamos a crear una directiva de contraseña específica (PSO, *Password Settings Object*) sobre los grupos Empleados y Contratistas; este tipo de directivas tiene prioridad sobre la directiva de contraseñas general del dominio. Para ello abre el **Centro de administración de Active Directory** (``dsac.exe``) y selecciona **tunombre (local)/System/Password Settings Container**.

Los campos que nos pide la configuración de contraseña son:

* **Nombre**: Es el nombre que le asignas a la política de contraseña para identificarla fácilmente. Puedes darle un nombre descriptivo que refleje los requisitos o el propósito de la política.

* **Precedencia**: Decide qué PSO se aplica cuando a un usuario le afectan varias (por ejemplo, porque está en dos grupos con PSO distintas). Gana la de **número más bajo**: una PSO con precedencia 1 se impone a una con precedencia 10.

* **Longitud mínima**: Especifica la longitud mínima que deben tener las contraseñas para cumplir con la política. Puedes establecer un valor numérico para indicar el número mínimo de caracteres requeridos.

* **Complejidad de la contraseña**: Si está marcada, la contraseña tiene que tener caracteres de al menos tres de estos tipos: mayúsculas, minúsculas, números y símbolos, y no puede contener el nombre de la cuenta.

* **Vigencia mínima y máxima**: La **mínima** es el número de días que hay que esperar para volver a cambiar la contraseña (así el usuario no puede cambiarla varias veces seguidas para volver a la de siempre). La **máxima** es el tiempo que una contraseña puede estar en uso antes de que el usuario tenga que cambiarla.

* **Historial de contraseñas**: Este campo define el número de contraseñas anteriores que los usuarios no pueden reutilizar. Por ejemplo, si estableces un historial de contraseñas de 5, los usuarios no podrán usar ninguna de las últimas 5 contraseñas que hayan utilizado.

* **Bloqueo** de cuenta por intentos fallidos: Puedes configurar el número máximo de intentos fallidos de inicio de sesión permitidos antes de que una cuenta de usuario se bloquee temporalmente. Esto ayuda a proteger las cuentas contra ataques de fuerza bruta.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_pso1.png
         :alt: Paso 1: Password Settings Container

      **Paso 1:** En el **Administrador del servidor**, menú **Herramientas/Centro de administración de Active Directory**. Pulsa el icono de **vista de árbol** (arriba a la izquierda), despliega **tunombre (local)**, luego **System** y selecciona **Password Settings Container**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_pso2.png
         :alt: Paso 2: Nuevo, Configuración de contraseña

      **Paso 2:** En el panel **Tareas** de la derecha, **Nuevo/Configuración de contraseña**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_pso3.png
         :alt: Paso 3: campos de la PSO

      **Paso 3:** Rellena los campos. En el ejemplo: nombre **PSO-tunombre**, precedencia **10**, longitud mínima **8**, historial de **5** contraseñas, complejidad, vigencia máxima de **90** días y bloqueo de la cuenta durante 30 minutos tras **5** intentos fallidos. Una PSO no cambia las contraseñas que ya existen: solo se comprueba cuando el usuario pone una nueva (las de los usuarios, como **@lumn0E1**, tienen 8 caracteres y cumplen).

   .. container:: paso

      .. image:: imagenes/ad_rednat_pso4.png
         :alt: Paso 4: Agregar los grupos

      **Paso 4:** En **Se aplica directamente a** pulsa **Agregar…**, escribe ``Empleados; Contratistas`` y pulsa **Comprobar nombres**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_pso5.png
         :alt: Paso 5: grupos añadidos

      **Paso 5:** Los dos grupos aparecen en la lista. Pulsa **Aceptar** para crear la PSO.

   .. container:: paso

      .. image:: imagenes/ad_rednat_pso6.png
         :alt: Paso 6: PSO creada

      **Paso 6:** La PSO aparece en el **Password Settings Container** con su precedencia. Al seleccionarla ves abajo un resumen; con doble clic abres todas sus propiedades.

   .. container:: paso

      .. image:: imagenes/ad_rednat_pso7.png
         :alt: Paso 7: comprobación en PowerShell

      **Paso 7:** Comprueba en PowerShell qué directiva se le aplica de verdad a un usuario: ``Get-ADUserResultantPasswordPolicy E01_tunombre``. Si el usuario no tiene ninguna PSO, no devuelve nada y se le aplica la directiva del dominio.

.. code-block:: powershell

   Get-ADUserResultantPasswordPolicy E01_tunombre | fl Name,Precedence,MinPasswordLength,PasswordHistoryCount,MaxPasswordAge,LockoutThreshold,AppliesTo

.. raw:: html

   <details class="entrega" id="entrega-directivas-de-contrasenas"><summary>Entrega: Ejercicio 9: Directivas de passwords</summary>

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/ad_rednat_entrega_pso.png
   :scale: 50%

Tiene que verse:

* En el *Centro de administración de Active Directory*, tu PSO en el **Password Settings Container** con su precedencia.
* En PowerShell, la salida de ``Get-ADUserResultantPasswordPolicy`` para uno de tus usuarios, con los valores que has puesto y los grupos a los que se aplica (**AppliesTo**).

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="bloqueo-y-desbloqueo-de-cuentas"><summary>Ejercicio 10: Bloqueo y desbloqueo de cuentas</summary>

**Necesitas tener hechos:** los ejercicios 1 al 7 y el 9.


La PSO que creamos en el ejercicio 9 bloquea la cuenta durante 30 minutos tras **5** intentos fallidos. Mientras está bloqueada, el usuario no puede entrar **ni siquiera con la contraseña correcta**. Así se frenan los ataques de fuerza bruta, que prueban contraseñas una detrás de otra. Si un usuario se queda bloqueado, no hace falta esperar: un administrador puede desbloquear la cuenta.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_bloqueo1.png
         :alt: Paso 1: cuenta bloqueada

      **Paso 1:** En **WC1-tunombre**, intenta iniciar sesión con **E01_tunombre** escribiendo mal la contraseña **5 veces** (Windows hace esperar un poco entre intento e intento). Después escribe la buena, **@lumn0E1**: aparece *La cuenta a que se hace referencia está bloqueada y no se puede utilizar*.

   .. container:: paso

      .. image:: imagenes/ad_rednat_bloqueo2.png
         :alt: Paso 2: pestaña Cuenta

      **Paso 2:** En el servidor, en **Usuarios y equipos de Active Directory**, abre las propiedades de **E01_tunombre** (**Usuarios/Empleados**) y ve a la pestaña **Cuenta**: aparece *Desbloquear cuenta. Esta cuenta está bloqueada en este controlador de dominio de Active Directory*.

   .. container:: paso

      .. image:: imagenes/ad_rednat_bloqueo3.png
         :alt: Paso 3: Desbloquear cuenta

      **Paso 3:** Marca **Desbloquear cuenta** y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_bloqueo4.png
         :alt: Paso 4: sesión iniciada

      **Paso 4:** Vuelve a **WC1-tunombre**: ahora **E01_tunombre** entra con su contraseña. En una terminal, ``whoami & hostname`` muestra el usuario y el equipo.

.. raw:: html

   <details class="entrega" id="entrega-bloqueo-de-cuentas"><summary>Entrega: Ejercicio 10: Bloqueo y desbloqueo de cuentas</summary>

Sube el **pantallazo**\ :sup:`1` del servidor, como este:

.. image:: imagenes/ad_rednat_entrega_bloqueo.png
   :scale: 50%

Tiene que verse:

* Las propiedades de **E01_tunombre**, en la pestaña **Cuenta**.
* El mensaje *Desbloquear cuenta. Esta cuenta está bloqueada en este controlador de dominio de Active Directory*.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="delegacion-de-control"><summary>Ejercicio 11: Delegación de control</summary>

**Necesitas tener hechos:** los ejercicios 1 al 7.


Delegar el control es dar a un usuario normal permiso para hacer **una tarea concreta** de administración **solo sobre una UO**, sin hacerlo administrador del dominio. Por ejemplo, que el responsable de los contratistas pueda restablecer sus contraseñas, pero no las de los empleados. El asistente **Delegar control** no crea nada nuevo: añade permisos en la pestaña **Seguridad** de la UO.

Para probarlo desde **WC1-tunombre** hace falta la consola **Usuarios y equipos de Active Directory**, que en Windows 11 no viene instalada. Inicia sesión en WC1 como **TUNOMBRE\\Administrador** (el administrador del dominio, no el local) y, en **Configuración › Sistema › Características opcionales › Ver características**, busca e instala **RSAT: Herramientas de Active Directory Domain Services…**. Necesita Internet y puede tardar bastante.

Si no lo encuentras, comprueba que tienes Internet. También puedes instalarlo con PowerShell (ábrelo como administrador):

.. code-block:: powershell

   Get-WindowsCapability -Online -Name Rsat.ActiveDirectory* | Add-WindowsCapability -Online

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_deleg1.png
         :alt: Paso 1: Delegar control

      **Paso 1:** En el servidor, en **Usuarios y equipos de Active Directory**, haz clic derecho sobre la UO **Usuarios/Contratistas** y elige **Delegar control…**. En la bienvenida del asistente pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_deleg2.png
         :alt: Paso 2: usuario

      **Paso 2:** Pulsa **Agregar…**, escribe **E02_tunombre**, **Comprobar nombres** y **Aceptar**. Después, **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_deleg3.png
         :alt: Paso 3: tarea

      **Paso 3:** Marca solo **Restablecer contraseñas de usuario y forzar el cambio de contraseña** y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_deleg4.png
         :alt: Paso 4: resumen

      **Paso 4:** El resumen muestra la UO, el usuario y la tarea delegada. Pulsa **Finalizar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_deleg5.png
         :alt: Paso 5: Características avanzadas

      **Paso 5:** Para ver qué ha hecho el asistente, activa **Ver › Características avanzadas**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_deleg6.png
         :alt: Paso 6: permiso

      **Paso 6:** En las **Propiedades** de **Contratistas**, pestaña **Seguridad**, pulsa **Opciones avanzadas**: aparece **E02_tunombre** con el permiso **Restablecer contraseña** sobre los objetos usuario de la UO. El asistente solo ha añadido permisos en la UO.

   .. container:: paso

      .. image:: imagenes/ad_rednat_deleg7.png
         :alt: Paso 7: Restablecer contraseña

      **Paso 7:** En **WC1-tunombre**, inicia sesión con **E02_tunombre** y abre **Usuarios y equipos de Active Directory** (``dsa.msc``). En **Usuarios/Contratistas**, haz clic derecho sobre **C01_tunombre** y elige **Restablecer contraseña…**. Pon **@lumn0C1** (la misma que tenía) y **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_deleg8.png
         :alt: Paso 8: permitido

      **Paso 8:** El cambio funciona: E02 puede restablecer contraseñas de la UO **Contratistas**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_deleg9.png
         :alt: Paso 9: denegado

      **Paso 9:** Haz lo mismo con **E01_tunombre**, en **Usuarios/Empleados**: *Acceso denegado*, porque la delegación es solo sobre **Contratistas**.

.. raw:: html

   <details class="entrega" id="entrega-delegacion-de-control"><summary>Entrega: Ejercicio 11: Delegación de control</summary>

Sube el **pantallazo**\ :sup:`1` de WC1-tunombre, como este:

.. image:: imagenes/ad_rednat_entrega_delegacion.png
   :scale: 50%

Tiene que verse:

* **E01_tunombre** seleccionado en **Usuarios/Empleados**.
* El mensaje *Acceso denegado* al restablecer su contraseña con **E02_tunombre**.

Si no has podido instalar RSAT en WC1, sube en su lugar el pantallazo del **Paso 6**, donde se vea **E02_tunombre** con **Restablecer contraseña** en la configuración de seguridad avanzada de **Contratistas**.

.. raw:: html

   </details>

.. raw:: html

   </details>

Directivas de grupo (GPO)
-------------------------

.. raw:: html

   <details class="ejercicio" id="instalar-programas-y-cambiar-el-fondo-de-escritorio-por-gpo"><summary>Ejercicio 12: Instalar programas y cambiar el fondo de escritorio por GPO</summary>

**Necesitas tener hechos:** los ejercicios 1 al 7.


Vamos a establecer un fondo de pantalla a través de una GPO y a instalar VideoLAN en los ordenadores que se encuentran en la UO **Oficinas/Barcelona/Administración**, donde ya están **WC1-tunombre** y **WC3-tunombre** (ver :ref:`Mover los equipos a su UO <mover-los-equipos-a-su-uo>`). Esta directiva no se aplicará sobre WC4-tunombre (el antiguo WC2-tunombre), ya que se queda en el contenedor "Computers": las GPO se vinculan a sitios, dominios y UO, pero no a contenedores como Computers (ver :ref:`Directiva de Grupo GPO`).

Crearemos dos GPO, **FondoPantalla** e **Instalar VLC**, y las vincularemos a esa UO.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo_herramientas.png
         :alt: Paso 1: Herramientas

      **Paso 1:** En el **Administrador del servidor**, menú **Herramientas** / **Administración de directivas de grupo** (también puedes ejecutar ``gpmc.msc``).

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo4.png
         :alt: Paso 2: Nuevo GPO

      **Paso 2:** En **Administración de directivas de grupo**, despliega **Bosque/Dominios/tunombre.empresa.local**, botón derecho sobre **Objetos de directiva de grupo** y **Nuevo**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo5.png
         :alt: Paso 3: FondoPantalla

      **Paso 3:** Llámala **FondoPantalla** y pulsa **Aceptar**. Repite para crear **Instalar VLC**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo6.png
         :alt: Paso 4: las dos GPO

      **Paso 4:** Las dos GPO aparecen en **Objetos de directiva de grupo**. Todavía no se aplican a nadie: hay que vincularlas a una UO.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo7.png
         :alt: Paso 5: MSI y fondo en SYSVOL

      **Paso 5:** La instalación de software por GPO solo admite paquetes ``.msi`` [#msi]_: descarga `VideoLAN <https://www.videolan.org/>`_ en formato MSI (en `download.videolan.org/pub/videolan/vlc/last/win64 <https://download.videolan.org/pub/videolan/vlc/last/win64/>`_). Crea la carpeta **software** en ``C:\Windows\SYSVOL\sysvol\tunombre.empresa.local`` [#sysvol]_ y guarda en ella el ``.msi`` de VLC y la imagen del fondo: SYSVOL se comparte en los controladores de dominio y todos los usuarios y equipos del dominio pueden leerla. Comprueba que se ven por la **ruta de red** ``\\SRV-tunombre\SYSVOL\tunombre.empresa.local\software`` escribiéndola en la barra de direcciones del **Explorador de archivos**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo8.png
         :alt: Paso 6: Editar Instalar VLC

      **Paso 6:** Botón derecho sobre **Instalar VLC** / **Editar…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo_arbol.png
         :alt: Paso 7: Instalación de software

      **Paso 7:** Se abre el **Editor de administración de directivas de grupo**, con dos grandes carpetas: **Configuración del equipo** y **Configuración de usuario**. Despliega **Configuración del equipo/Directivas/Configuración de software** hasta ver **Instalación de software**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo9.png
         :alt: Paso 8: Nuevo paquete

      **Paso 8:** En **Configuración del equipo/Directivas/Configuración de software**, botón derecho sobre **Instalación de software** / **Nuevo/Paquete…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo10.png
         :alt: Paso 9: ruta de red del MSI

      **Paso 9:** Escribe en la barra de direcciones la **ruta de red** de la carpeta (no ``C:\...``: son los clientes los que tienen que poder descargarlo) y elige el ``.msi``.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo11.png
         :alt: Paso 10: Asignada

      **Paso 10:** Método de implementación **Asignada** y **Aceptar**: como está en *Configuración del equipo*, se instala sola al arrancar el equipo. **Publicada** sale en gris porque solo existe en *Configuración de usuario*: el usuario elige si la instala desde el Panel de control.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo12.png
         :alt: Paso 11: paquete asignado

      **Paso 11:** El paquete **VLC media player** queda **Asignado**, con origen en ``\\SRV-tunombre\SYSVOL\...``.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo13.png
         :alt: Paso 12: Tapiz del escritorio

      **Paso 12:** Edita **FondoPantalla**. En **Configuración de usuario/Directivas/Plantillas administrativas/Active Desktop/Active Desktop** abre **Tapiz del escritorio**. (La carpeta que en inglés se llama *Desktop*, «Escritorio», aparece traducida como **Active Desktop**.)

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo14.png
         :alt: Paso 13: ruta de la imagen

      **Paso 13:** Márcala como **Habilitada**, escribe la ruta de red de la imagen (``\\SRV-tunombre\SYSVOL\tunombre.empresa.local\software\fondo.jpg``), elige el estilo (por ejemplo **Rellenar**) y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo_sistema.png
         :alt: Paso 14: Sistema

      **Paso 14:** Hay un problema: lo que se configura en *Configuración de usuario* solo se aplica a los **usuarios** que están en la UO donde se vincula la GPO, y en **Administración** solo hay **equipos** (E01, E02… están en **Usuarios/Empleados**). Así el fondo no le llegaría a nadie. Para arreglarlo, en la misma GPO **FondoPantalla** sube en el árbol hasta **Configuración del equipo** y despliega **Directivas/Plantillas administrativas/Sistema**. Abajo, elige la pestaña **Estándar** para que se vean los nombres enteros: a la derecha aparece **Directiva de grupo**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo15.png
         :alt: Paso 15: bucle invertido

      **Paso 15:** Abre **Directiva de grupo** y haz doble clic en **Configurar el modo de procesamiento de bucle invertido de la directiva de grupo de usuario**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo16.png
         :alt: Paso 16: modo Combinar

      **Paso 16:** Márcala como **Habilitada** con el modo **Combinar** y acepta. Con el *bucle invertido* (*loopback*), cualquier usuario que inicie sesión en un equipo de esa UO recibe también la configuración de usuario de las GPO vinculadas a la UO del equipo (**Combinar**: además de las suyas; **Sustituir**: en lugar de las suyas).

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo17.png
         :alt: Paso 17: Vincular un GPO existente

      **Paso 17:** Botón derecho sobre **Oficinas/Barcelona/Administración** / **Vincular un GPO existente…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo18.png
         :alt: Paso 18: seleccionar las dos GPO

      **Paso 18:** Selecciona **FondoPantalla** e **Instalar VLC** (con **Ctrl**) y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo19.png
         :alt: Paso 19: GPO vinculadas

      **Paso 19:** Las dos GPO aparecen vinculadas a **Administración**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo_espera.png
         :alt: Paso 20: Espera al arrancar

      **Paso 20:** Reinicia **WC1-tunombre**. Al arrancar, antes de la pantalla de inicio de sesión, se queda un rato en **Espera**: es cuando el equipo instala el ``.msi`` de VLC (la instalación por GPO de *Configuración del equipo* se hace al arrancar, no con la sesión iniciada).

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo_login.png
         :alt: Paso 21: inicio de sesión con E01_tunombre

      **Paso 21:** Elige **Otro usuario** y entra como **TUNOMBRE\\E01_tunombre** con su contraseña **@lumn0E1**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo20.png
         :alt: Paso 22: cliente con VLC y fondo

      **Paso 22:** El escritorio de **E01_tunombre** tiene el fondo de la GPO y el acceso directo de **VLC media player**. Si no aparece VLC, reinicia otra vez: a veces hacen falta **dos reinicios** (en el primero el equipo descubre la directiva y en el segundo instala el programa).

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo21.png
         :alt: Paso 23: gpresult

      **Paso 23:** Con **E01_tunombre**, abre el **Símbolo del sistema** (``cmd``) y ejecuta ``gpresult /r`` (el comando queda arriba, fuera de la imagen). En **Objetos de directiva de grupo aplicados** aparecen las GPO de usuario: **FondoPantalla** (gracias al bucle invertido). Las de equipo (Instalar VLC) solo se ven con ``gpresult /r`` desde una consola de administrador.

Los cambios en las directivas de grupo pueden requerir que el cliente se reinicie para que tengan efecto. Si queremos aplicarlas nosotros mismos en los clientes, abre una ventana del símbolo del sistema (cmd) o PowerShell y ejecuta ``gpupdate /force``: esto obligará al equipo a buscar y aplicar las nuevas directivas de grupo. Con ``gpresult /r`` puedes ver qué directivas se han aplicado.

Si el reloj del cliente está muy desfasado respecto al del servidor (por ejemplo, después de tener la máquina virtual en pausa), el cliente no puede autenticarse en el dominio (Kerberos admite como mucho 5 minutos de diferencia) y no se aplican las directivas: reinicia el cliente para que coja la hora.

.. note::

   **Quitar y actualizar un programa instalado por GPO.** En el editor de **Instalar VLC**, en **Instalación de software**:

   * **Quitar**: botón derecho sobre el paquete → **Todas las tareas/Quitar…**. Hay dos opciones: **desinstalar inmediatamente** el software de los equipos, o **permitir que se siga usando** pero impedir nuevas instalaciones (los equipos que ya lo tienen lo conservan).
   * **Fuera del ámbito**: en las **Propiedades** del paquete, pestaña **Implementación**, la casilla para **desinstalar la aplicación cuando esté fuera del ámbito de administración** hace que, si sacas el equipo de la UO (o desvinculas la GPO), el programa se desinstale.
   * **Actualizar**: se añade el ``.msi`` de la versión nueva como otro paquete y, en sus **Propiedades**, pestaña **Actualizaciones**, se indica a qué paquete sustituye (desinstalando el anterior o instalando encima).

   Como la instalación está en *Configuración del equipo*, todo esto se aplica **al reiniciar el equipo**, antes de que nadie inicie sesión, y afecta a todos los usuarios de ese equipo por igual. ``gpupdate /force`` no instala ni desinstala nada en caliente: como mucho avisa de que hace falta reiniciar.

.. raw:: html

   <details class="entrega" id="entrega-gpo"><summary>Entrega: Ejercicio 12: GPO</summary>

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/ad_rednat_entrega_gpo.png
   :scale: 50%

Tiene que verse:

* En el servidor, en *Administración de directivas de grupo*, las GPO **FondoPantalla** e **Instalar VLC** vinculadas a Administración.
* En el cliente WC1-tunombre, con un usuario del dominio, el fondo de escritorio de la GPO, VLC instalado y ``gpresult /r`` con **FondoPantalla** aplicada.

**Ejercicio voluntario**: muchos programas no se distribuyen en ``.msi`` sino en ``.exe`` (por ejemplo, instaladores NSIS). Para convertirlos se usan herramientas de empaquetado como **Advanced Installer**, **WiX Toolset** (libre: describe el instalador en ficheros XML ``.wxs``) o **InstallShield**. Al convertir, algunas funciones del instalador original pueden no pasar al ``.msi``. Bájate un programa que se instale con un ``.exe``, pásalo a ``.msi`` con una de estas herramientas u otra que encuentres, crea una directiva de grupo para que se instale y, cuando termines, enséñale el resultado al profesor.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="restringir-programas-por-gpo"><summary>Ejercicio 13: Restringir programas por GPO</summary>

**Necesitas tener hechos:** los ejercicios 1 al 7.


Con las **Directivas de restricción de software** (SRP, *Software Restriction Policies*) podemos impedir que unos usuarios ejecuten ciertos programas. Se pueden crear reglas por **ruta de acceso**, por **hash** del ejecutable, por **certificado** o por **zona de red**. Una regla de ruta con solo el nombre del ejecutable (``notepad.exe``) vale para ese fichero esté en la carpeta que esté. Las SRP son antiguas pero siguen funcionando; la alternativa moderna es **AppLocker** (Configuración del equipo/Directivas/Configuración de Windows/Configuración de seguridad/Directivas de control de aplicaciones), que solo se aplica en ediciones Enterprise y Education.

Vamos a impedir que los **contratistas** usen el **Bloc de notas**:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_notepad1.png
         :alt: Paso 1: crear la GPO en Contratistas

      **Paso 1:** En **Administración de directivas de grupo**, botón derecho sobre la UO **Usuarios/Contratistas** → **Crear un GPO en este dominio y vincularlo aquí…**. Es una directiva de **usuario**, así que la vinculamos a la UO donde están los usuarios.

   .. container:: paso

      .. image:: imagenes/ad_rednat_notepad2.png
         :alt: Paso 2: nombre de la GPO

      **Paso 2:** Llámala **Bloquear Bloc de notas** y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_notepad3.png
         :alt: Paso 3: editar la GPO

      **Paso 3:** Despliega **Contratistas**, botón derecho sobre el vínculo **Bloquear Bloc de notas** → **Editar…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_notepad4.png
         :alt: Paso 4: nuevas directivas de restricción

      **Paso 4:** Ve a **Configuración de usuario/Directivas/Configuración de Windows/Configuración de seguridad/Directivas de restricción de software**. Selecciónala, botón derecho → **Nuevas directivas de restricción de software**. A la derecha avisa de que, tras crearlas, hace falta reiniciar (o volver a iniciar sesión) para que se apliquen.

   .. container:: paso

      .. image:: imagenes/ad_rednat_notepad5.png
         :alt: Paso 5: regla de nueva ruta de acceso

      **Paso 5:** Selecciona **Reglas adicionales** y, con el botón derecho en la parte derecha, elige **Regla de nueva ruta de acceso…**. Las dos reglas que ya aparecen dejan como *Ilimitado* las carpetas de Windows y de Archivos de programa.

   .. container:: paso

      .. image:: imagenes/ad_rednat_notepad6.png
         :alt: Paso 6: notepad.exe No permitido

      **Paso 6:** En **Ruta de acceso** escribe **notepad.exe**, deja **Nivel de seguridad** en **No permitido**, pon una descripción y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_notepad7.png
         :alt: Paso 7: regla creada

      **Paso 7:** La regla **notepad.exe** aparece con nivel **No permitido**. Cierra el editor.

   .. container:: paso

      .. image:: imagenes/ad_rednat_notepad8.png
         :alt: Paso 8: Bloc de notas bloqueado

      **Paso 8:** En **WC1-tunombre** inicia sesión como **TUNOMBRE\\C01_tunombre**, cierra la sesión y vuelve a entrar (en el primer inicio la directiva se descarga, pero todavía no está activa). Pulsa **Windows + R**, escribe **notepad** y pulsa **Aceptar**: sale *El administrador del sistema bloqueó esta aplicación*. Con ``gpresult /r`` verás **Bloquear Bloc de notas** entre las GPO aplicadas. Un empleado (**E01_tunombre**) sí puede abrir el Bloc de notas, porque la GPO solo está vinculada a Contratistas.

.. raw:: html

   <details class="entrega" id="entrega-restringir-programas"><summary>Entrega: Ejercicio 13: Restringir programas por GPO</summary>

Sube el **pantallazo**\ :sup:`1` de **WC1-tunombre** con **C01_tunombre**, como este:

.. image:: imagenes/ad_rednat_notepad8.png
   :scale: 50%

Tiene que verse:

* El mensaje *El administrador del sistema bloqueó esta aplicación* al ejecutar ``notepad``.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="derechos-de-usuario-por-gpo"><summary>Ejercicio 14: Derechos de usuario por GPO</summary>

**Necesitas tener hechos:** los ejercicios 1 al 7.


Los **derechos de usuario** dicen qué puede hacer cada usuario o grupo **en un equipo**: iniciar sesión en él (localmente o por escritorio remoto), apagarlo, cambiar la hora, hacer copias de seguridad, etc. Están en **Configuración del equipo/Directivas/Configuración de Windows/Configuración de seguridad/Directivas locales/Asignación de derechos de usuario**, así que la GPO se vincula a la UO donde están los **equipos**, no los usuarios. Los derechos de tipo **Denegar…** tienen prioridad sobre los que permiten.

A diferencia de **Iniciar sesión en…** (ver :ref:`Ejercicio 8 <ad_controlar_inicio>`), que se pone usuario a usuario, con una GPO podemos quitar un derecho a todo un grupo en todos los equipos de una UO. Vamos a impedir que los **contratistas** inicien sesión en los equipos de **Administración** (WC1 y WC3):

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_derechos1.png
         :alt: Paso 1: crear la GPO en Administración

      **Paso 1:** En **Administración de directivas de grupo**, botón derecho sobre la UO **Oficinas/Barcelona/Administración** → **Crear un GPO en este dominio y vincularlo aquí…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_derechos2.png
         :alt: Paso 2: nombre de la GPO

      **Paso 2:** Llámala **Derechos de usuario** y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_derechos3.png
         :alt: Paso 3: editar la GPO

      **Paso 3:** En la lista de GPO vinculadas a Administración, botón derecho sobre **Derechos de usuario** → **Editar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_derechos4.png
         :alt: Paso 4: Asignación de derechos de usuario

      **Paso 4:** Ve a **Configuración del equipo/Directivas/Configuración de Windows/Configuración de seguridad/Directivas locales/Asignación de derechos de usuario**. Fíjate en la lista de derechos y haz doble clic en **Denegar el inicio de sesión local**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_derechos5.png
         :alt: Paso 5: agregar el grupo Contratistas

      **Paso 5:** Marca **Definir esta configuración de directiva**, pulsa **Agregar usuario o grupo…**, escribe **TUNOMBRE\\Contratistas** (o búscalo con **Examinar…**) y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_derechos6.png
         :alt: Paso 6: grupo añadido

      **Paso 6:** El grupo **TUNOMBRE\\Contratistas** aparece en la lista. Pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_derechos7.png
         :alt: Paso 7: directiva definida

      **Paso 7:** **Denegar el inicio de sesión local** queda con **TUNOMBRE\\Contratistas**. Cierra el editor.

   .. container:: paso

      .. image:: imagenes/ad_rednat_derechos8.png
         :alt: Paso 8: inicio de sesión denegado

      **Paso 8:** Es una directiva de equipo: reinicia **WC1-tunombre** (o ejecuta ``gpupdate /force`` en él) e intenta entrar como **TUNOMBRE\\C01_tunombre**: sale *El método de inicio de sesión que intentas usar no está permitido*. Con **TUNOMBRE\\E01_tunombre** sí puedes entrar.

   .. container:: paso

      .. image:: imagenes/ad_rednat_derechos9.png
         :alt: Paso 9: deshabilitar el vínculo

      **Paso 9:** Cuando termines, deshabilita la GPO para que los contratistas puedan usar WC1 y WC3 en las prácticas siguientes: botón derecho sobre el vínculo **Derechos de usuario** → desmarca **Vínculo habilitado** y acepta. En la columna **Vínculo habilitado** tiene que poner **No**. Reinicia WC1 para que deje de aplicarla.

.. raw:: html

   <details class="entrega" id="entrega-derechos-de-usuario"><summary>Entrega: Ejercicio 14: Derechos de usuario por GPO</summary>

Sube el **pantallazo**\ :sup:`1` de **WC1-tunombre**, como este:

.. image:: imagenes/ad_rednat_derechos8.png
   :scale: 50%

Tiene que verse:

* El usuario **TUNOMBRE\\C01_tunombre**.
* El mensaje *El método de inicio de sesión que intentas usar no está permitido*.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="bloquear-almacenamiento-extraible-por-gpo"><summary>Ejercicio 15: Bloquear almacenamiento extraíble por GPO</summary>

**Necesitas tener hechos:** los ejercicios 1 al 7.


Para que nadie se lleve datos de la empresa en un pendrive (ni meta virus desde él), se puede bloquear el **almacenamiento extraíble**: memorias USB, discos externos, CD y DVD, disquetes, móviles conectados como dispositivo multimedia (WPD), etc. Las directivas están en **Plantillas administrativas/Sistema/Acceso de almacenamiento extraíble**, tanto en **Configuración del equipo** (se aplican a todos los que usen el equipo) como en **Configuración de usuario** (se aplican a esos usuarios en cualquier equipo). Hay una directiva para denegar la lectura y otra para denegar la escritura de cada clase de dispositivo, por ejemplo *Discos extraíbles: denegar acceso de escritura* deja leer los pendrives pero no copiar nada en ellos, y **Todas las clases de almacenamiento extraíble: denegar acceso a todo** las bloquea todas a la vez.

Vamos a impedir que los **contratistas** usen cualquier almacenamiento extraíble. En la máquina virtual no hay pendrive, así que lo probaremos con el **CD**: con WC1 encendida, en VirtualBox ve a **Dispositivos/Unidades ópticas** y elige cualquier ISO que tengas en el equipo.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_usb1.png
         :alt: Paso 1: crear la GPO en Contratistas

      **Paso 1:** En **Administración de directivas de grupo**, botón derecho sobre la UO **Usuarios/Contratistas** → **Crear un GPO en este dominio y vincularlo aquí…**. Es una directiva de **usuario**, así que la vinculamos a la UO donde están los usuarios.

   .. container:: paso

      .. image:: imagenes/ad_rednat_usb2.png
         :alt: Paso 2: nombre de la GPO

      **Paso 2:** Llámala **Bloquear USB y CD** y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_usb3.png
         :alt: Paso 3: editar la GPO

      **Paso 3:** En la lista de GPO vinculadas a Contratistas, botón derecho sobre **Bloquear USB y CD** → **Editar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_usb4.png
         :alt: Paso 4: Acceso de almacenamiento extraíble

      **Paso 4:** Ve a **Configuración de usuario/Directivas/Plantillas administrativas/Sistema/Acceso de almacenamiento extraíble**. Fíjate en la lista: hay una directiva de lectura y otra de escritura para cada clase de dispositivo. Haz doble clic en **Todas las clases de almacenamiento extraíble: denegar acceso a todo**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_usb5.png
         :alt: Paso 5: habilitar la directiva

      **Paso 5:** Marca **Habilitada** y pulsa **Aceptar**. Como dice la ayuda, esta directiva tiene prioridad sobre las de cada clase.

   .. container:: paso

      .. image:: imagenes/ad_rednat_usb6.png
         :alt: Paso 6: directiva habilitada

      **Paso 6:** La directiva queda **Habilitada**. Cierra el editor.

   .. container:: paso

      .. image:: imagenes/ad_rednat_usb7.png
         :alt: Paso 7: acceso denegado al CD

      **Paso 7:** En **WC1-tunombre** inicia sesión como **TUNOMBRE\\C01_tunombre** y ejecuta ``gpupdate /force`` en un ``cmd`` (o cierra la sesión y vuelve a entrar). Escribe ``whoami`` y ``dir D:\``, y en el explorador, en **Este equipo**, haz doble clic en la unidad de CD: en los dos sitios sale **Acceso denegado**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_usb8.png
         :alt: Paso 8: un empleado sí puede usar el CD

      **Paso 8:** Inicia sesión con un empleado (por ejemplo **TUNOMBRE\\E02_tunombre**) y ejecuta ``dir D:\``: él sí ve el contenido del CD, porque la GPO solo está vinculada a Contratistas.

Si tienes un pendrive, puedes comprobar que también queda bloqueado: conéctalo a la máquina virtual desde **Dispositivos/USB** de VirtualBox.

.. raw:: html

   <details class="entrega" id="entrega-bloquear-almacenamiento-extraible"><summary>Entrega: Ejercicio 15: Bloquear almacenamiento extraíble por GPO</summary>

Sube el **pantallazo**\ :sup:`1` de **WC1-tunombre** con **C01_tunombre**, como este:

.. image:: imagenes/ad_rednat_usb7.png
   :scale: 50%

Tiene que verse:

* El usuario **tunombre\\c01_tunombre** (``whoami``) y el **Acceso denegado** de ``dir D:\``.
* El mensaje *No se puede obtener acceso a D:\\. Acceso denegado.* al abrir la unidad de CD en el explorador.

.. raw:: html

   </details>

.. raw:: html

   </details>

Carpetas y perfiles
-------------------

.. raw:: html

   <details class="ejercicio" id="configuracion-de-carpetas-compartidas"><summary>Ejercicio 16: Carpetas compartidas y unidades de red</summary>

**Necesitas tener hechos:** los ejercicios 1 al 7.


Al compartir una carpeta intervienen dos juegos de permisos (ver :ref:`Permisos NTFS y carpetas compartidas`): los **permisos del recurso compartido**, que solo son tres (**Control total**, **Cambiar** y **Leer**) y solo se aplican al acceder por red, y los **permisos NTFS** de la carpeta. Cuando un usuario accede por red se aplica el más restrictivo de los dos.

Para compartir una carpeta, con el **botón derecho del ratón** accedemos a sus propiedades, vamos a la pestaña de **Compartir** y, en **Uso compartido avanzado**, seleccionamos **Compartir esta carpeta**. En **Permisos** damos los permisos del recurso compartido y en la pestaña **Seguridad** los permisos NTFS.

Crea las siguientes carpetas compartidas con los siguientes permisos:

* C:\\compartida\\empleados\\E01_tunombre (E01_tunombre tiene permisos de lectura y escritura)

* C:\\compartida\\empleados\\E02_tunombre (E02_tunombre tiene permisos de lectura y escritura)

* C:\\compartida\\empleados\\empleados_compartida (el grupo Empleados tiene permiso de lectura)

* C:\\compartida\\contratista\\C01_tunombre (C01_tunombre tiene permisos de lectura y escritura)

* C:\\compartida\\contratista\\C02_tunombre (C02_tunombre tiene permisos de lectura y escritura)

* C:\\compartida\\contratista\\contratista_compartida (el grupo Contratistas tiene permiso de lectura)

Cada carpeta queda compartida en **\\\\SRV-tunombre\\nombre_del_recurso**, por ejemplo **\\\\SRV-tunombre\\empleados_compartida**.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_cp1.png
         :alt: Paso 1: crear las carpetas

      **Paso 1:** Crea las carpetas con el **Explorador de archivos**: en ``C:\`` crea ``compartida`` y dentro ``empleados`` y ``contratista``; en cada una, **botón derecho** sobre una zona vacía / **Nuevo** / **Carpeta** y crea sus tres carpetas.

   .. container:: paso

      .. image:: imagenes/ad_rednat_cp2.png
         :alt: Paso 2: Propiedades

      **Paso 2:** Botón derecho sobre la carpeta **E01_tunombre** / **Propiedades**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_cp3.png
         :alt: Paso 3: pestaña Compartir

      **Paso 3:** Pestaña **Compartir** / **Uso compartido avanzado…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_cp4.png
         :alt: Paso 4: Compartir esta carpeta

      **Paso 4:** Marca **Compartir esta carpeta** (el nombre del recurso es el de la carpeta) y pulsa **Permisos**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_cp5.png
         :alt: Paso 5: permisos del recurso

      **Paso 5:** Por defecto *Todos* solo tiene **Leer**, así que nadie podría escribir por red. Da **Control total** a *Todos*: quién puede hacer qué lo decidirán los permisos NTFS. Acepta las dos ventanas.

   .. container:: paso

      .. image:: imagenes/ad_rednat_cp6.png
         :alt: Paso 6: ruta de red

      **Paso 6:** La carpeta ya está compartida en ``\\SRV-TUNOMBRE\E01_tunombre``. Ve a la pestaña **Seguridad**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_cp7.png
         :alt: Paso 7: permisos NTFS heredados

      **Paso 7:** En **Seguridad** están los permisos NTFS que la carpeta hereda de ``C:\``. El grupo **Usuarios** (en un controlador de dominio incluye a todos los usuarios del dominio) puede leer y crear carpetas: hay que quitarlo. Pulsa **Opciones avanzadas**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_cp8.png
         :alt: Paso 8: Deshabilitar herencia

      **Paso 8:** Pulsa **Deshabilitar herencia** y elige **Convertir los permisos heredados en permisos explícitos en este objeto**. Deshabilitar la herencia hace que la carpeta deje de recibir los permisos de la carpeta de arriba; al convertirlos en explícitos se quedan copiados en ella y ya los podemos quitar o cambiar.

   .. container:: paso

      .. image:: imagenes/ad_rednat_cp9.png
         :alt: Paso 9: quitar Usuarios

      **Paso 9:** Selecciona las dos entradas de **Usuarios** y pulsa **Quitar**. Quedan Administradores, SYSTEM y CREATOR OWNER. Pulsa **Agregar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_cp10.png
         :alt: Paso 10: E01 Modificar

      **Paso 10:** En **Seleccionar una entidad de seguridad** escribe **E01_tunombre** y marca **Modificar** (lectura y escritura, incluido borrar).

   .. container:: paso

      .. image:: imagenes/ad_rednat_cp11.png
         :alt: Paso 11: permisos finales

      **Paso 11:** Así quedan los permisos de **E01_tunombre**. Acepta.

   .. container:: paso

      .. image:: imagenes/ad_rednat_cp12.png
         :alt: Paso 12: recursos compartidos

      **Paso 12:** Haz lo mismo con las otras cinco carpetas. Para comprobar que están compartidas, abre **Carpetas compartidas** (``fsmgmt.msc``) / **Recursos compartidos**: deben aparecer las seis con su ruta.

   .. container:: paso

      .. image:: imagenes/ad_rednat_cp13.png
         :alt: Paso 13: permisos de un grupo

      **Paso 13:** En las carpetas de grupo (**empleados_compartida** y **contratista_compartida**) agrega el grupo (**Empleados** o **Contratistas**) con **Lectura y ejecución** en lugar de Modificar: sus miembros pueden leer pero no escribir.

.. _mapear-unidades-de-red-a-las-carpetas-compartidas:

**Mapear unidades de red a las carpetas compartidas**


Queremos que se monte de forma automática la carpeta contratista_compartida en la unidad G: con la etiqueta contratos a los usuarios que están dentro de la OU Contratistas, y la carpeta empleados_compartida en F: con la etiqueta comunicados a los usuarios que están dentro de la OU Empleados.

En **Administrador del servidor/Herramientas/Administración de directivas de grupo** creamos una GPO directamente en **"Usuarios / Empleados"** llamada **"Mapeo de unidades de empleados"**. En el **Editor de administración de directivas de grupo**, en **Configuración de usuario / Preferencias / Configuración de Windows / Asignaciones de unidades**, con el botón derecho del ratón, **Nuevo / Unidad asignada**, con la acción **Crear**. Haz lo mismo para los contratistas con una GPO en **"Usuarios / Contratistas"**.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_ma1.png
         :alt: Paso 1: Crear un GPO y vincularlo

      **Paso 1:** En **Administración de directivas de grupo**, botón derecho sobre **Usuarios/Empleados** / **Crear un GPO en este dominio y vincularlo aquí…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_ma2.png
         :alt: Paso 2: nombre de la GPO

      **Paso 2:** Llámala **Mapeo de unidades de empleados**. Después, botón derecho sobre ella / **Editar…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_ma3.png
         :alt: Paso 3: Unidad asignada

      **Paso 3:** En **Configuración de usuario/Preferencias/Configuración de Windows**, botón derecho sobre **Asignaciones de unidades** / **Nuevo/Unidad asignada**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_ma4.png
         :alt: Paso 4: unidad F:

      **Paso 4:** Acción **Crear**, ubicación ``\\SRV-tunombre\empleados_compartida``, **Reconectar**, etiqueta **comunicados** y, en **Usar**, la letra **F**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_ma5.png
         :alt: Paso 5: unidad creada

      **Paso 5:** La unidad **F:** aparece en la GPO (pestaña **Estándar**).

   .. container:: paso

      .. image:: imagenes/ad_rednat_ma6.png
         :alt: Paso 6: unidad G:

      **Paso 6:** Repite con una GPO **Mapeo de unidades de contratistas** en **Usuarios/Contratistas**: ``\\SRV-tunombre\contratista_compartida``, etiqueta **contratos**, letra **G**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_ma7.png
         :alt: Paso 7: dos GPO

      **Paso 7:** Cada GPO queda vinculada a su UO.

   .. container:: paso

      .. image:: imagenes/ad_rednat_ma8.png
         :alt: Paso 8: gpupdate y net use

      **Paso 8:** En el cliente, con **E01_tunombre**: ``gpupdate /force`` y ``net use`` muestra la unidad **F:** conectada.

   .. container:: paso

      .. image:: imagenes/ad_rednat_ma9.png
         :alt: Paso 9: Este equipo

      **Paso 9:** En **Este equipo** aparece **comunicados (F:)** en *Ubicaciones de red*.

En el caso de que tengamos problemas, ``gpupdate /force`` fuerza una actualización de las políticas de grupo en el cliente; si aun así no aparece la unidad, cierra la sesión y vuelve a entrar.

.. raw:: html

   <details class="entrega" id="entrega-carpetas-compartidas"><summary>Entrega: Ejercicio 16: Carpetas compartidas</summary>

Inicia sesión en **WC1-tunombre** como **E01_tunombre** e intenta entrar en las carpetas compartidas del servidor.

Sube el **pantallazo**\ :sup:`1` en el que se vea que no puedes entrar en la carpeta de un contratista, como este:

.. image:: imagenes/ad_rednat_entrega_compartidas_1.png
   :scale: 50%

Tiene que verse el error de acceso a ``\\SRV-tunombre\C01_tunombre`` y, en una terminal, ``hostname``, ``whoami`` e ``ipconfig`` (WC1-tunombre, E01_tunombre).

Sube el **pantallazo**\ :sup:`2` en el que se vea que puedes crear la carpeta **hola** en tu carpeta, como este:

.. image:: imagenes/ad_rednat_entrega_compartidas_2.png
   :scale: 50%

Tiene que verse, en la misma terminal de antes, ``hostname``, ``whoami`` e ``ipconfig``, y la carpeta **hola** en ``Red › SRV-tunombre › E01_tunombre``.

Sube el **pantallazo**\ :sup:`3` en el que se vea que no puedes crear una carpeta en **empleados_compartida** (solo tienes permiso de lectura), como este:

.. image:: imagenes/ad_rednat_entrega_compartidas_3.png
   :scale: 50%

Tiene que verse la terminal con ``hostname``, ``whoami`` e ``ipconfig`` y el aviso *Necesita permisos para realizar esta acción* en ``Red › SRV-tunombre › empleados_compartida``.

Sube el **pantallazo**\ :sup:`4` con la GPO de mapeo de unidades en el editor, como este:

.. image:: imagenes/ad_rednat_entrega_compartidas_4.png
   :scale: 50%

Sube el **pantallazo**\ :sup:`5` en el que se vea, en una terminal del cliente, ``gpupdate /force`` y ``net use`` con la unidad montada, como este:

.. image:: imagenes/ad_rednat_entrega_compartidas_5.png
   :scale: 50%

Tiene que verse la unidad **F:** conectada a ``\\SRV-tunombre\empleados_compartida``.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="redireccion-de-carpetas"><summary>Ejercicio 17: Redirección de carpetas</summary>

**Necesitas tener hechos:** los ejercicios 1 al 7 y el 16.


La **redirección de carpetas** guarda carpetas del perfil del usuario (Documentos, Escritorio, Imágenes…) en una carpeta compartida del servidor en lugar de en el equipo. Así los documentos están en el servidor, se incluyen en sus copias de seguridad y el usuario los encuentra en cualquier equipo del dominio. A diferencia del perfil móvil, no se copian al iniciar y cerrar la sesión: se trabaja directamente sobre el servidor (Windows guarda además una copia sin conexión).

Vamos a redirigir **Documentos** de los empleados a su carpeta personal compartida (``\\SRV-tunombre\E01_tunombre``, ``\\SRV-tunombre\E02_tunombre``).

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_redir1.png
         :alt: Paso 1: crear la GPO

      **Paso 1:** En **Administración de directivas de grupo** (``gpmc.msc``), haz clic derecho sobre la UO **Usuarios/Empleados** y elige **Crear un GPO en este dominio y vincularlo aquí…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_redir2.png
         :alt: Paso 2: nombre

      **Paso 2:** Llámala **Redirigir carpetas de empleados** y acepta.

   .. container:: paso

      .. image:: imagenes/ad_rednat_redir3.png
         :alt: Paso 3: editar

      **Paso 3:** Haz clic derecho sobre la GPO y elige **Editar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_redir4.png
         :alt: Paso 4: Documentos

      **Paso 4:** Ve a **Configuración de usuario / Directivas / Configuración de Windows / Redirección de carpetas**, haz clic derecho sobre **Documentos** y elige **Propiedades**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_redir5.png
         :alt: Paso 5: destino

      **Paso 5:** En la pestaña **Destino** elige **Básico: redirigir la carpeta de todos a la misma ubicación** y **Redirigir a la ubicación siguiente**. En **Ruta de acceso raíz** escribe ``\\SRV-tunombre\%USERNAME%\Documentos``: cada empleado guarda sus documentos dentro de su carpeta personal compartida (``%USERNAME%`` se sustituye por el nombre de cada usuario).

   .. container:: paso

      .. image:: imagenes/ad_rednat_redir6.png
         :alt: Paso 6: configuración

      **Paso 6:** En la pestaña **Configuración**, desmarca **Otorgar al usuario derechos exclusivos en Documentos**: la carpeta personal ya tiene sus permisos (el usuario no podría cambiarlos y la redirección fallaría). Deja marcado **Mover el contenido de Documentos a la nueva ubicación** y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_redir7.png
         :alt: Paso 7: advertencia

      **Paso 7:** Avisa de que la directiva no se aplicará a sistemas antiguos (Windows XP, 2000…). Pulsa **Sí**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_redir8.png
         :alt: Paso 8: gpupdate

      **Paso 8:** En **WC1-tunombre**, inicia sesión con **E01_tunombre** y ejecuta ``gpupdate /force``. La redirección de carpetas solo se aplica al iniciar sesión, así que pregunta si quieres cerrar la sesión: responde **S** y vuelve a entrar con **E01_tunombre**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_redir9.png
         :alt: Paso 9: ubicación

      **Paso 9:** En el **Explorador de archivos**, **Documentos** tiene un icono verde de sincronización. Crea un documento de texto **prueba_tunombre**. Después, clic derecho sobre **Documentos** / **Propiedades** / pestaña **Ubicación**: la carpeta está en ``\\SRV-tunombre\E01_tunombre\Documentos``.

   .. container:: paso

      .. image:: imagenes/ad_rednat_redir10.png
         :alt: Paso 10: en el servidor

      **Paso 10:** En el servidor, el documento está en ``C:\compartida\empleados\E01_tunombre\Documentos``.

.. raw:: html

   <details class="entrega" id="entrega-redireccion-de-carpetas"><summary>Entrega: Ejercicio 17: Redirección de carpetas</summary>

Sube el **pantallazo**\ :sup:`1` de WC1-tunombre, como este:

.. image:: imagenes/ad_rednat_entrega_redireccion.png
   :scale: 50%

Tiene que verse:

* El documento **prueba_tunombre** en **Documentos**.
* Las **Propiedades de Documentos**, pestaña **Ubicación**, con la ruta ``\\SRV-tunombre\E01_tunombre\Documentos``.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="auditoria-de-acceso-a-archivos"><summary>Ejercicio 18: Auditoría de acceso a archivos</summary>

**Necesitas tener hechos:** los ejercicios 1 al 7, el 16 y el 17.


La **auditoría** registra en el Visor de eventos quién ha hecho qué con un archivo o carpeta: abrirlo, modificarlo, borrarlo… Hacen falta dos cosas: activar la auditoría del sistema de archivos con una GPO y decir en la carpeta (pestaña **Seguridad / Opciones avanzadas / Auditoría**) qué usuarios y qué accesos se auditan. Solo se debe auditar lo necesario, porque cada acceso auditado añade eventos al registro de seguridad.

Vamos a auditar quién borra archivos en la carpeta personal de **E01_tunombre**.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_audit1.png
         :alt: Paso 1: crear la GPO

      **Paso 1:** La auditoría se activa en el equipo que guarda los archivos, que en nuestro caso es el controlador de dominio. En **Administración de directivas de grupo**, haz clic derecho sobre **Domain Controllers** y elige **Crear un GPO en este dominio y vincularlo aquí…**. Llámala **Auditoria de archivos**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_audit2.png
         :alt: Paso 2: editar

      **Paso 2:** Haz clic derecho sobre la GPO y elige **Editar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_audit3.png
         :alt: Paso 3: Acceso a objetos

      **Paso 3:** Ve a **Configuración del equipo / Directivas / Configuración de Windows / Configuración de seguridad / Configuración de directiva de auditoría avanzada / Directivas de auditoría / Acceso a objetos** y haz doble clic en **Auditar sistema de archivos**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_audit4.png
         :alt: Paso 4: Correcto

      **Paso 4:** Marca **Configurar los siguientes eventos de auditoría** y **Correcto** (registra los accesos que se permiten). Acepta y cierra el editor.

   .. container:: paso

      .. image:: imagenes/ad_rednat_audit5.png
         :alt: Paso 5: gpupdate

      **Paso 5:** En una terminal del servidor ejecuta primero ``gpupdate /force``, que aplica la GPO, y después ``auditpol /get /subcategory:"Sistema de archivos"``, que muestra que ya se auditan los **Aciertos**. (En el pantallazo van en una sola línea unidos con ``&``, que solo funciona en **cmd**; en PowerShell da error.)

   .. container:: paso

      .. image:: imagenes/ad_rednat_audit6.png
         :alt: Paso 6: Seguridad

      **Paso 6:** Con esto Windows aún no registra nada: hay que decir **qué** carpeta y **qué** accesos se auditan. En el Explorador, abre las **Propiedades** de ``C:\compartida\empleados\E01_tunombre``, pestaña **Seguridad**, y pulsa **Opciones avanzadas**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_audit7.png
         :alt: Paso 7: entrada de auditoría

      **Paso 7:** En la pestaña **Auditoría** pulsa **Agregar**. En **Seleccionar una entidad de seguridad** elige **E01_tunombre**, tipo **Correcto**. Pulsa **Mostrar permisos avanzados**, **Borrar todo** y marca solo **Eliminar subcarpetas y archivos** y **Eliminar**. Acepta.

   .. container:: paso

      .. image:: imagenes/ad_rednat_audit8.png
         :alt: Paso 8: auditoría

      **Paso 8:** La entrada queda en la lista. Acepta las ventanas.

   .. container:: paso

      .. image:: imagenes/ad_rednat_audit9.png
         :alt: Paso 9: borrar

      **Paso 9:** En **WC1-tunombre**, con **E01_tunombre**, borra el documento **prueba_tunombre** de **Documentos** (está redirigido a esa carpeta del servidor).

   .. container:: paso

      .. image:: imagenes/ad_rednat_audit10.png
         :alt: Paso 10: filtrar 4663

      **Paso 10:** En el servidor, abre el **Visor de eventos** (``eventvwr.msc``), **Registros de Windows / Seguridad**. Hay muchos eventos: pulsa **Filtrar registro actual…** y escribe **4663** (*Se intentó tener acceso a un objeto*).

   .. container:: paso

      .. image:: imagenes/ad_rednat_audit11.png
         :alt: Paso 11: quién y qué

      **Paso 11:** El evento muestra **quién** (*Nombre de cuenta*: E01_tunombre) y **qué** (*Nombre del objeto*: la ruta de **prueba_tunombre.txt**). Para que se vea mejor, arrastra hacia arriba la separación entre la lista y el detalle.

   .. container:: paso

      .. image:: imagenes/ad_rednat_audit12.png
         :alt: Paso 12: DELETE

      **Paso 12:** Más abajo, **Accesos: DELETE**: lo ha borrado.

.. raw:: html

   <details class="entrega" id="entrega-auditoria"><summary>Entrega: Ejercicio 18: Auditoría de acceso a archivos</summary>

Sube el **pantallazo**\ :sup:`1` del Visor de eventos, como este:

.. image:: imagenes/ad_rednat_entrega_auditoria.png
   :scale: 50%

Tiene que verse:

* El evento **4663**.
* El nombre de cuenta **E01_tunombre**.
* El nombre del objeto: ``C:\compartida\empleados\E01_tunombre\Documentos\prueba_tunombre.txt``.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="sesiones-y-archivos-abiertos"><summary>Ejercicio 19: Sesiones y archivos abiertos</summary>

**Necesitas tener hechos:** los ejercicios 1 al 7, el 16 y el 17.


Desde el servidor podemos ver quién está usando las carpetas compartidas. Es útil, por ejemplo, antes de apagar el servidor o cuando un archivo está bloqueado porque otro usuario lo tiene abierto. Con el botón derecho se puede cerrar una sesión o un archivo abierto (el usuario puede perder lo que no haya guardado).

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_smb1.png
         :alt: Paso 1: Sesiones

      **Paso 1:** En el servidor, abre **Administración de equipos** (``compmgmt.msc``) y ve a **Herramientas del sistema / Carpetas compartidas / Sesiones**: aparecen los usuarios conectados a las carpetas compartidas, desde qué equipo (la IP de WC1-tunombre), cuántos archivos tienen abiertos y cuánto tiempo llevan conectados.

   .. container:: paso

      .. image:: imagenes/ad_rednat_smb2.png
         :alt: Paso 2: Archivos abiertos

      **Paso 2:** En **Archivos abiertos** se ven los archivos y carpetas abiertos y quién los tiene abiertos: E01_tunombre tiene abierta su carpeta **Documentos**, que está redirigida.

.. raw:: html

   <details class="entrega" id="entrega-sesiones"><summary>Entrega: Ejercicio 19: Sesiones y archivos abiertos</summary>

Sube el **pantallazo**\ :sup:`1` de **Administración de equipos**, como este:

.. image:: imagenes/ad_rednat_entrega_sesiones.png
   :scale: 50%

Tiene que verse:

* **Carpetas compartidas / Sesiones**.
* **E01_tunombre** conectado desde la IP de WC1-tunombre.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="script-al-inicio-de-la-sesion"><summary>Ejercicio 20: Script al inicio de la sesión</summary>

**Necesitas tener hechos:** los ejercicios 1 al 7 y el 16.


Vamos a hacer el mapeo de unidades en red con el siguiente script llamado **montar.bat** guardado en C:\\Windows\\SYSVOL\\sysvol\\tunombre.empresa.local\\scripts (es la carpeta que el servidor comparte como **NETLOGON**):

.. code-block:: bat

  net use h: \\SRV-tunombre\E02_tunombre /persistent:no

Con ``/persistent:no`` la unidad no se recuerda al cerrar la sesión. Sin esa opción, Windows guarda la conexión y, en el siguiente inicio de sesión, el script da el error *El nombre del dispositivo local ya está en uso*, porque H: ya está montada.

Vamos a los usuarios en los que queremos que se monten las unidades, **Usuarios y equipos del AD / Usuarios / Empleados / E02_tunombre / propiedades y en la pestaña de perfil** lo metemos en el Script de inicio de sesión (basta con escribir ``montar.bat``: se busca en NETLOGON)

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_sc1.png
         :alt: Paso 1: montar.bat en NETLOGON

      **Paso 1:** Crea **montar.bat** en NETLOGON, con el Bloc de notas o con PowerShell: ``Set-Content \\SRV-tunombre\NETLOGON\montar.bat "net use h: \\SRV-tunombre\E02_tunombre /persistent:no"``. ``type`` muestra su contenido. Si lo haces con el Bloc de notas, activa en el Explorador **Ver › Mostrar › Extensiones de nombre de archivo** o, al guardar, elige **Tipo: Todos los archivos**; si no, se guarda como **montar.bat.txt** y no se ejecuta.

   .. container:: paso

      .. image:: imagenes/ad_rednat_sc2.png
         :alt: Paso 2: Script de inicio de sesión

      **Paso 2:** En las propiedades de **E02_tunombre**, pestaña **Perfil**, escribe ``montar.bat`` en **Script de inicio de sesión** y acepta.


.. raw:: html

   <details class="entrega" id="entrega-script-inicio-de-sesion"><summary>Entrega: Ejercicio 20: Script inicio de sesión</summary>

Inicia sesión en un cliente con **E02_tunombre** y sube el **pantallazo**\ :sup:`1` en el que se vea, en **Este equipo**, la unidad **H:** que ha creado el script, además de la F: de la GPO, como este:

.. image:: imagenes/ad_rednat_entrega_script.png
   :scale: 50%

Tiene que verse:

* **comunicados (F:)**, montada por la GPO de empleados.
* **E02_tunombre (\\\\SRV-tunombre) (H:)**, montada por el script.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="perfil-movil"><summary>Ejercicio 21: Perfil móvil</summary>

**Necesitas tener hechos:** los ejercicios 1 al 7.


Un perfil móvil se guarda en una carpeta compartida del servidor, de modo que el usuario tiene el mismo escritorio, documentos y configuración inicie sesión desde el equipo que inicie (ver :ref:`Tipos de perfiles de usuario`).

Vamos a crear un perfil móvil a los contratistas: primero creamos la carpeta **C:\\Perfiles** en el servidor y la compartimos con el nombre **Perfiles**; después indicamos a cada contratista que guarde allí su perfil.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_pm_carpeta.png
         :alt: Paso 1: C:\Perfiles

      **Paso 1:** En el servidor, abre ``C:\`` en el **Explorador de archivos** y crea la carpeta **Perfiles** (**Nuevo / Carpeta**).

   .. container:: paso

      .. image:: imagenes/ad_rednat_pm_compartir.png
         :alt: Paso 2: Compartir

      **Paso 2:** Botón derecho sobre **Perfiles** / **Propiedades**, pestaña **Compartir** / **Uso compartido avanzado…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_pm_avanzado.png
         :alt: Paso 3: Compartir esta carpeta

      **Paso 3:** Marca **Compartir esta carpeta** (el nombre del recurso es **Perfiles**) y pulsa **Permisos**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_pm_permisos.png
         :alt: Paso 4: Todos, Control total

      **Paso 4:** Da **Control total** a **Todos** y acepta las ventanas: los usuarios tienen que poder leer y escribir su perfil. La carpeta queda compartida como ``\\SRV-tunombre\Perfiles``.

   .. container:: paso

      .. image:: imagenes/ad_rednat_pm1.png
         :alt: Paso 5: Propiedades de los dos contratistas

      **Paso 5:** En **Usuarios y equipos de Active Directory**, en **Usuarios/Contratistas**, selecciona **C01_tunombre** y **C02_tunombre** (manteniendo pulsada la tecla Mayús) y, con el botón derecho, **Propiedades**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_pm2.png
         :alt: Paso 6: Ruta de acceso del perfil

      **Paso 6:** En la pestaña **Perfil**, marca **Ruta de acceso del perfil** y escribe ``\\SRV-tunombre\Perfiles\%username%``. Acepta. Para un solo usuario pondríamos su nombre (``\\SRV-tunombre\Perfiles\C01_tunombre``); con **%username%**, Windows lo sustituye por el nombre de cada usuario.

   .. container:: paso

      .. image:: imagenes/ad_rednat_pm_ruta.png
         :alt: Paso 7: ruta de C01_tunombre

      **Paso 7:** Abre las propiedades de **C01_tunombre**, pestaña **Perfil**: ``%username%`` se ha sustituido por su nombre, ``\\SRV-tunombre\Perfiles\C01_tunombre``. Cada usuario queda con su propia ruta.

   .. container:: paso

      .. image:: imagenes/ad_rednat_pm4.png
         :alt: Paso 8: sesión en WC1

      **Paso 8:** Inicia sesión en **WC1-tunombre** con **C01_tunombre**: crea una carpeta en el escritorio (aquí **creado_en_WC1**) y cierra la sesión. Fíjate en que la GPO de contratistas le monta **contratos (G:)**.

Cuando se cierra la sesión, el perfil se copia al servidor en la carpeta **C01_tunombre.V6** (Windows añade el sufijo .V6). Al iniciar sesión en otro equipo, el perfil se descarga del servidor; la primera vez tarda un rato.

Si en el servidor intentas abrir **C:\\Perfiles\\C01_tunombre.V6**, sale *Acceso denegado* aunque seas administrador: Windows crea la carpeta del perfil con permisos solo para su usuario. Es normal y no hace falta entrar (el espacio que ocupa se ve en el apartado siguiente con las cuotas). Si quieres que los administradores puedan abrirla, antes de que se creen los perfiles habilita en una GPO vinculada a los equipos **Configuración del equipo/Directivas/Plantillas administrativas/Sistema/Perfiles de usuario/Agregar el grupo de seguridad Administradores a perfiles de usuarios móviles** (solo afecta a los perfiles nuevos).

.. raw:: html

   <details class="entrega" id="entrega-perfil-movil"><summary>Entrega: Ejercicio 21: Perfil móvil</summary>

Hazlo con los usuarios **C01_tunombre** y **C02_tunombre**. Inicia sesión en **WC1-tunombre** con C01_tunombre, crea la carpeta **creado_en_WC1** en el escritorio, cierra la sesión, inicia sesión con el mismo usuario en **WC3-tunombre** y comprueba que ves la carpeta.

Sube el **pantallazo**\ :sup:`1` de **WC3-tunombre**, como este:

.. image:: imagenes/ad_rednat_entrega_perfil.png
   :scale: 50%

Tiene que verse:

* La carpeta **creado_en_WC1** en el escritorio.
* En una terminal, ``hostname; whoami; dir \\SRV-tunombre\Perfiles``: WC3-tunombre, tunombre\\c01_tunombre y la carpeta **C01_tunombre.V6**.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="aplicar-cuota"><summary>Ejercicio 22: Aplicar cuota</summary>

**Necesitas tener hechos:** los ejercicios 1 al 7 y el 21.


Vamos a limitar a **10 MB** el espacio que puede ocupar cada perfil móvil en el servidor con el **Administrador de recursos del servidor de archivos** (FSRM): instalamos el rol, creamos una plantilla de cuota y la aplicamos a ``C:\Perfiles``.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_cu1.png
         :alt: Paso 1: instalar FSRM

      **Paso 1:** En el **Administrador del servidor**, **Administrar** / **Agregar roles y características**. Avanza hasta **Roles de servidor**, despliega **Servicios de archivos y almacenamiento** / **Servicios de iSCSI y archivo**, marca **Administrador de recursos del servidor de archivos** (acepta agregar las herramientas que te propone) e instálalo.

   .. container:: paso

      .. image:: imagenes/ad_rednat_cu2.png
         :alt: Paso 2: Crear plantilla de cuota

      **Paso 2:** Abre el **Administrador de recursos del servidor de archivos** (``fsrm.msc``). En **Administración de cuotas**, botón derecho sobre **Plantillas de cuota** / **Crear plantilla de cuota…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_cu3.png
         :alt: Paso 3: umbral 20%

      **Paso 3:** Pulsa **Agregar…** para crear un umbral al **20** %. Como no hay servidor de correo, desmarca las dos casillas de la pestaña **Mensaje de correo electrónico** y, en **Registro de eventos**, marca **Enviar advertencia al registro de eventos**. Repite con el **50** %.

   .. container:: paso

      .. image:: imagenes/ad_rednat_cu4.png
         :alt: Paso 4: plantilla

      **Paso 4:** Nombre **Límite 10MB tunombre**, límite **10 MB**, **Cuota máxima** y los dos umbrales. Acepta.

   .. container:: paso

      .. image:: imagenes/ad_rednat_cu5.png
         :alt: Paso 5: Crear cuota

      **Paso 5:** Botón derecho sobre **Cuotas** / **Crear cuota…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_cu6.png
         :alt: Paso 6: aplicar a Perfiles

      **Paso 6:** Ruta ``C:\Perfiles``, marca **Aplicar plantilla autom. y crear cuotas en subcarpetas nuevas y existentes** y elige la plantilla **Límite 10MB tunombre**. Pulsa **Crear**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_cu7.png
         :alt: Paso 7: cuotas creadas

      **Paso 7:** Queda la cuota automática ``C:\Perfiles\*`` y una cuota para cada perfil que ya existía (pulsa **Actualizar**): el de C01_tunombre ocupa el 14 %.

   .. container:: paso

      .. image:: imagenes/ad_rednat_cu8.png
         :alt: Paso 8: evento 1600

      **Paso 8:** En el cliente, con C01_tunombre, crea un fichero de más de 10 MB en el escritorio y cierra la sesión: el perfil no se puede copiar al servidor. Al volver a entrar, en el **Visor de eventos** (``eventvwr.msc``), **Registros de Windows/Aplicación**, aparecen el aviso **1600** (*no dispone de suficiente espacio en disco*) y el error **1504**.

Para crear el fichero grande sin buscar uno, en PowerShell: ``[IO.File]::WriteAllBytes("$env:USERPROFILE\Desktop\grande.bin",(New-Object byte[] 15MB))``. El Visor de eventos puede tardar un par de minutos en mostrar la lista la primera vez. Al terminar, borra el fichero y cierra la sesión para que el perfil vuelva a sincronizarse.

.. raw:: html

   <details class="entrega" id="entrega-aplicar-cuota"><summary>Entrega: Ejercicio 22: Aplicar cuota</summary>

Sube el **pantallazo**\ :sup:`1` del **Administrador de recursos del servidor de archivos** en el que se vea la cuota de la carpeta de perfiles con la plantilla **Límite 10MB tunombre** y su **% de uso**, como este:

.. image:: imagenes/ad_rednat_entrega_cuota_1.png
   :scale: 50%

Sube el **pantallazo**\ :sup:`2` del **Visor de eventos** en el que se vea el error al copiar el perfil cuando no hay espacio suficiente, como este:

.. image:: imagenes/ad_rednat_entrega_cuota_2.png
   :scale: 50%

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="perfil-obligatorio"><summary>Ejercicio 23: Perfil obligatorio</summary>

**Necesitas tener hechos:** los ejercicios 1 al 7 y el 21.


Un perfil obligatorio es un perfil móvil de solo lectura: se carga desde el servidor, pero los cambios realizados por el usuario durante la sesión no se guardan entre sesiones.

Vamos a convertir el perfil móvil de **C01_tunombre** (que ya tiene el escritorio personalizado, con la carpeta **creado_en_WC1**) en una plantilla de solo lectura y a ponérsela como perfil obligatorio a **C02_tunombre**.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_po_propietario.png
         :alt: Paso 1: propietario

      **Paso 1:** En el servidor, abre las **Propiedades** de ``C:\Perfiles\C01_tunombre.V6``, pestaña **Seguridad** / **Opciones avanzadas**. El propietario es **C01_tunombre** y, al crear el perfil, Windows le dio permisos solo a él: para poder copiarlo, el administrador tiene que tomar posesión. Pulsa **Cambiar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_po_reemplazar.png
         :alt: Paso 2: Reemplazar propietario

      **Paso 2:** Escribe **Administradores**, **Comprobar nombres** (elige el grupo **Administradores**) y **Aceptar**. Marca **Reemplazar propietario en subcontenedores y objetos** y acepta. Si en la lista no está **Administradores** con **Control total**, agrégalo (**Agregar**) y acepta.

   .. container:: paso

      .. image:: imagenes/ad_rednat_po_copia.png
         :alt: Paso 3: plantilla.V6

      **Paso 3:** En ``C:\Perfiles``, copia **C01_tunombre.V6** (**Ctrl+C** y **Ctrl+V**) y renombra la copia a **plantilla.V6**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_po_permisos.png
         :alt: Paso 4: permisos de plantilla.V6

      **Paso 4:** En **Propiedades** de **plantilla.V6** / **Seguridad** / **Opciones avanzadas**, pulsa **Deshabilitar herencia** (convierte los permisos heredados en explícitos) y deja solo **Administradores** y **SYSTEM** con **Control total** y **Usuarios autentificados** con **Lectura y ejecución** (agrégalos y quita las demás entradas). Marca **Reemplazar todas las entradas de permisos de objetos secundarios…** para que todo lo que hay dentro tenga esos permisos y acepta. Así los usuarios pueden leer la plantilla, pero no modificarla.

   .. container:: paso

      .. image:: imagenes/ad_rednat_po_ruta.png
         :alt: Paso 5: ruta de C02

      **Paso 5:** En **Usuarios y equipos de Active Directory**, en las propiedades de **C02_tunombre**, pestaña **Perfil**, escribe ``\\SRV-tunombre\Perfiles\plantilla`` en **Ruta de acceso al perfil** (**sin** el sufijo .V6: Windows lo añade solo).

   .. container:: paso

      .. image:: imagenes/ad_rednat_po2.png
         :alt: Paso 6: Cargar subárbol

      **Paso 6:** Abre ``regedit``, selecciona **HKEY_USERS** y pulsa **Archivo/Cargar subárbol…**. Elige ``C:\Perfiles\plantilla.V6\NTUSER.DAT`` (es un archivo oculto: escribe la ruta en **Nombre**).

   .. container:: paso

      .. image:: imagenes/ad_rednat_po3.png
         :alt: Paso 7: nombre de clave

      **Paso 7:** Ponle de nombre **perfilobligatorio**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_po4.png
         :alt: Paso 8: subárbol cargado

      **Paso 8:** El subárbol aparece dentro de HKEY_USERS. Botón derecho sobre él / **Permisos…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_po5.png
         :alt: Paso 9: Contratistas Control total

      **Paso 9:** **Agregar…** el grupo **Contratistas** y márcale **Control total**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_po6.png
         :alt: Paso 10: propietario y permisos en las subclaves

      **Paso 10:** Pulsa **Opciones avanzadas**. Hay unas pocas subclaves (notificaciones de Windows y alguna más) cuyo propietario es **TrustedInstaller** y en las que el administrador solo puede leer: para poder cambiar sus permisos, primero hay que hacerse propietario. Junto a **Propietario**, pulsa **Cambiar**, escribe **Administradores** y marca **Reemplazar propietario en subcontenedores y objetos**. Marca también **Reemplazar todas las entradas de permisos de objetos secundarios por entradas de permisos heredables de este objeto** y acepta. **Sin este paso el usuario no puede leer su registro: la sesión se cierra nada más entrar o el Explorador no arranca (escritorio vacío).**

   .. container:: paso

      .. image:: imagenes/ad_rednat_po6c.png
         :alt: Paso 11: aviso del propietario

      **Paso 11:** Saldrá el aviso «no pudo establecer el propietario de la clave actualmente seleccionada o alguna de sus subclaves»: pulsa **Aceptar** y después **Sí** para reemplazar los permisos. A pesar del aviso, todas las subclaves quedan con **Administradores** como propietario y con **Contratistas** en sus permisos.

   .. container:: paso

      .. image:: imagenes/ad_rednat_po7.png
         :alt: Paso 12: Descargar subárbol

      **Paso 12:** Con **perfilobligatorio** seleccionado, **Archivo/Descargar subárbol…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_po8.png
         :alt: Paso 13: NTUSER.MAN

      **Paso 13:** Renombra ``NTUSER.DAT`` a ``NTUSER.MAN`` y borra los ``NTUSER.DAT.LOG*`` y ``NTUSER.DAT{…}`` que ha creado regedit al cargar el subárbol.

   .. container:: paso

      .. image:: imagenes/ad_rednat_po6d.png
         :alt: Paso 14: GPO eliminar caché

      **Paso 14:** Con perfiles obligatorios hay que borrar la copia local del perfil al cerrar sesión; si no, a partir del segundo inicio el Explorador vuelve a cerrarse. Crea una GPO vinculada al dominio con **Configuración del equipo/Directivas/Plantillas administrativas/Sistema/Perfiles de usuario/Eliminar copias en caché de perfiles móviles** = **Habilitada**. En el cliente, ``gpupdate /force`` y reinicia.

   .. container:: paso

      .. image:: imagenes/ad_rednat_po9.png
         :alt: Paso 15: creo una carpeta

      **Paso 15:** Inicia sesión en un cliente con **C02_tunombre**: tiene el escritorio de la plantilla (fondo y carpeta **creado_en_WC1** de C01). Crea una carpeta, por ejemplo **no_se_guarda**, y cierra sesión.

   .. container:: paso

      .. image:: imagenes/ad_rednat_po10.png
         :alt: Paso 16: la carpeta no está

      **Paso 16:** Vuelve a iniciar sesión con C02_tunombre: la carpeta **no_se_guarda** ya no está, el perfil vuelve a ser el de la plantilla.

.. raw:: html

   <details class="entrega" id="entrega-perfil-obligatorio"><summary>Entrega: Ejercicio 23: Perfil obligatorio</summary>

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/ad_rednat_entrega_obligatorio.png
   :scale: 50%

Tiene que verse la carpeta **C:\\Perfiles** con las carpetas de perfil y, en las propiedades del usuario, pestaña **Perfil**, la ruta al perfil obligatorio ``\\SRV-tunombre\Perfiles\plantilla``.

.. raw:: html

   </details>

.. raw:: html

   </details>

Servicios y mantenimiento
-------------------------

.. raw:: html

   <details class="ejercicio" id="impresora-en-red"><summary>Ejercicio 24: Impresora en red</summary>

**Necesitas tener hechos:** los ejercicios 1 al 7.


Vamos a compartir una impresora en el servidor para que la usen los clientes del dominio. Como no tenemos una impresora real, crearemos una impresora que, en vez de imprimir en papel, guarda lo impreso en un fichero del servidor.

Las impresoras virtuales actuales, como PDF24 o Microsoft Print to PDF, no se pueden compartir (en la pestaña **Compartir** pone «Este tipo de impresora no se puede compartir»). Por eso usamos un controlador PostScript genérico con un puerto local que es un fichero.

1. Agrega el rol **Servidor de impresión**:

   * En **Administrador del servidor/Administrar/Agregar roles y características**, selecciona **Servicios de impresión y documentos** y, en servicios de rol, **Servidor de impresión**.
   * Haz clic en Siguiente hasta llegar a **Listo para instalar** y pulsa **Instalar**.

#. Crea la carpeta ``C:\Impresora`` y agrega y comparte la impresora como en el visor.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_im1.png
         :alt: Paso 1: Agregar impresora

      **Paso 1:** Abre **Administración de impresión** (``printmanagement.msc``, o desde **Herramientas** del Administrador del servidor). En **Servidores de impresión/SRV-tunombre (local)**, botón derecho sobre **Impresoras** / **Agregar impresora…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_im2.png
         :alt: Paso 2: nuevo puerto local

      **Paso 2:** Elige **Crear un nuevo puerto y agregar una nueva impresora** con **Local Port**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_im3.png
         :alt: Paso 3: nombre del puerto

      **Paso 3:** Como nombre del puerto pon el fichero donde se guardará lo impreso: ``C:\Impresora\salida.ps`` (la carpeta tiene que existir).

   .. container:: paso

      .. image:: imagenes/ad_rednat_im4.png
         :alt: Paso 4: controlador

      **Paso 4:** **Instalar un nuevo controlador**: fabricante **Microsoft**, impresora **Microsoft PS Class Driver** (genera PostScript y viene con Windows, así que los clientes no tienen que instalar nada).

   .. container:: paso

      .. image:: imagenes/ad_rednat_im5.png
         :alt: Paso 5: nombre y compartir

      **Paso 5:** Nombre **Impresora_tunombre**, deja marcado **Compartir esta impresora** con el mismo nombre y pon una ubicación.

   .. container:: paso

      .. image:: imagenes/ad_rednat_im6.png
         :alt: Paso 6: resumen

      **Paso 6:** Revisa el resumen, pulsa **Siguiente** y después **Finalizar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_im7.png
         :alt: Paso 7: pausar

      **Paso 7:** Para que el trabajo que mandes desde el cliente se quede en la cola y puedas verlo, botón derecho sobre **Impresora_tunombre** / **Pausar la impresión**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_im8.png
         :alt: Paso 8: cliente

      **Paso 8:** En el cliente, con un usuario del dominio, abre ``\\SRV-tunombre``: la impresora aparece junto a las carpetas compartidas. Haz doble clic sobre ella para instalarla.

   .. container:: paso

      .. image:: imagenes/ad_rednat_im9.png
         :alt: Paso 9: página de prueba

      **Paso 9:** Se abre su cola. En **Impresora/Propiedades**, pulsa **Imprimir página de prueba**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_im10.png
         :alt: Paso 10: trabajo en la cola

      **Paso 10:** El trabajo queda en la cola (pausada) con el usuario como propietario.

   .. container:: paso

      .. image:: imagenes/ad_rednat_im11.png
         :alt: Paso 11: salida.ps

      **Paso 11:** En el servidor, al quitar la pausa, el trabajo se escribe en ``C:\Impresora\salida.ps``.

Si el cliente no la encuentra, agrégala a mano en **Configuración/Bluetooth y dispositivos/Impresoras y escáneres/Agregar dispositivo/Agregar manualmente**, eligiendo **Seleccionar una impresora compartida por nombre** y escribiendo ``\\SRV-tunombre\Impresora_tunombre``.

.. raw:: html

   <details class="entrega" id="entrega-impresora-en-red"><summary>Entrega: Ejercicio 24: Impresora en red</summary>

Manda a imprimir una página de prueba desde el cliente y sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/ad_rednat_entrega_impresora.png
   :scale: 50%

Tiene que verse:

* En el servidor, la cola de **Impresora_tunombre** con el trabajo enviado por el usuario del dominio.
* En el cliente, la cola de **Impresora_tunombre en SRV-tunombre** con el mismo trabajo.

.. raw:: html

   </details>


.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="copias-de-seguridad-de-windows-server"><summary>Ejercicio 25: Copias de seguridad de Windows Server</summary>

**Necesitas tener hechos:** los ejercicios 1 al 7 y el 16.


**Copias de seguridad de Windows Server** (``wbadmin.msc``) es una característica que no viene instalada. Permite copiar:

* **Servidor completo**: todos los volúmenes y el **estado del sistema**. Con ella se puede reconstruir el servidor entero arrancando desde el DVD de instalación (*Reparar el equipo*).
* **Volúmenes**: un disco entero, por ejemplo C:. La copia se hace por bloques y después se pueden recuperar archivos sueltos.
* **Archivos y carpetas** sueltos.
* **Estado del sistema**: el registro, los ficheros de arranque y, en un controlador de dominio, la base de datos de Active Directory (``NTDS.dit``) y SYSVOL.

El destino tiene que ser otro disco (o una carpeta compartida de otro equipo), nunca el mismo volumen que se copia. Se puede hacer una copia **una vez** o **programarla** (por ejemplo, cada noche).

Para recuperar Active Directory desde el estado del sistema hay que arrancar el controlador de dominio en **modo de restauración de servicios de directorio** (DSRM, con la contraseña que pusimos al promover el servidor\ [#DSRM]_). Para recuperar un objeto borrado por error es mucho más sencillo usar la **Papelera de reciclaje de Active Directory**, que veremos en el apartado siguiente.

Vamos a copiar el disco C: del servidor en un disco nuevo, borrar un fichero de la carpeta compartida de los contratistas y recuperarlo desde la copia:

#. Con **SRV-tunombre** apagado, en VirtualBox ve a **Configuración/Almacenamiento**, en el **Controlador SATA** pulsa **Añadir disco duro**, **Crear** un disco VDI de **40 GB** (reservado dinámicamente) y selecciónalo. Tiene que caber lo que ocupa C: (unos 22 GB).

#. Arranca el servidor y, como administrador, crea el fichero de prueba con un texto cualquiera:

   .. code-block:: powershell

      Set-Content C:\compartida\contratista\contratista_compartida\presupuesto_tunombre.txt "Presupuesto 2027 de tunombre"

#. Haz la copia y recupera el fichero:

   .. container:: visor-pasos

      .. container:: paso

         .. image:: imagenes/ad_rednat_copia1.png
            :alt: Paso 1: disco Copias (E:)

         **Paso 1:** En **Administración de discos** (``diskmgmt.msc``) te pedirá inicializar el disco nuevo: elige **GPT**. Después, botón derecho sobre el espacio **No asignado** → **Nuevo volumen simple…**, formato **NTFS**, etiqueta **Copias** y letra **E:**.

      .. container:: paso

         .. image:: imagenes/ad_rednat_copia2.png
            :alt: Paso 2: instalar la característica

         **Paso 2:** En el **Administrador del servidor**, **Administrar/Agregar roles y características**. Pulsa **Siguiente** hasta **Características**, marca **Copias de seguridad de Windows Server** e **Instala**. No hace falta reiniciar.

      .. container:: paso

         .. image:: imagenes/ad_rednat_copia3.png
            :alt: Paso 3: hacer copia de seguridad una vez

         **Paso 3:** Abre **Herramientas/Copias de seguridad de Windows Server** (``wbadmin.msc``), selecciona **Copia de seguridad local** (tarda un poco en cargar) y, en **Acciones**, pulsa **Hacer copia de seguridad una vez…**. En la primera pantalla deja **Opciones diferentes** y pulsa **Siguiente**.

      .. container:: paso

         .. image:: imagenes/ad_rednat_copia4.png
            :alt: Paso 4: personalizada

         **Paso 4:** Elige **Personalizada**. La copia de **Servidor completo** ocupa casi 22 GB e incluye el estado del sistema; aquí solo necesitamos los datos.

      .. container:: paso

         .. image:: imagenes/ad_rednat_copia5.png
            :alt: Paso 5: Disco local (C:)

         **Paso 5:** Pulsa **Agregar elementos**, marca **Disco local (C:)** y pulsa **Aceptar**. Si despliegas C: podrías marcar solo la carpeta ``compartida``, pero en nuestras máquinas la copia de una carpeta suelta se queda indefinidamente en *Examinando el sistema de archivos…*; la del volumen entero no tiene ese problema.

      .. container:: paso

         .. image:: imagenes/ad_rednat_copia6.png
            :alt: Paso 6: destino Copias (E:)

         **Paso 6:** Deja **Unidades locales** y, como destino, **Copias (E:)**.

      .. container:: paso

         .. image:: imagenes/ad_rednat_copia7.png
            :alt: Paso 7: confirmación

         **Paso 7:** Comprueba que se va a copiar **Disco local (C:)** en **Copias (E:)** y pulsa **Copia de seguridad**.

      .. container:: paso

         .. image:: imagenes/ad_rednat_copia8.png
            :alt: Paso 8: copia completada

         **Paso 8:** Espera a que el estado sea **Completada** (unos 20 minutos para 20 GB). Pulsa **Cerrar**.

      .. container:: paso

         .. image:: imagenes/ad_rednat_copia9.png
            :alt: Paso 9: borrar el fichero

         **Paso 9:** En el Explorador, ve a ``C:\compartida\contratista\contratista_compartida``, selecciona **presupuesto_tunombre** y bórralo con **Mayús + Supr**, para que no vaya a la papelera.

      .. container:: paso

         .. image:: imagenes/ad_rednat_copia10.png
            :alt: Paso 10: recuperar

         **Paso 10:** En ``wbadmin.msc`` pulsa **Recuperar…**. La copia está en **Este servidor (SRV-TUNOMBRE)**.

      .. container:: paso

         .. image:: imagenes/ad_rednat_copia11.png
            :alt: Paso 11: fecha de la copia

         **Paso 11:** Las fechas que tienen copias salen en negrita. Elige la de hoy y la hora de la copia.

      .. container:: paso

         .. image:: imagenes/ad_rednat_copia12.png
            :alt: Paso 12: archivos y carpetas

         **Paso 12:** Elige **Archivos y carpetas**. Con **Volúmenes** se restauraría el disco C: entero.

      .. container:: paso

         .. image:: imagenes/ad_rednat_copia13.png
            :alt: Paso 13: seleccionar el fichero

         **Paso 13:** Despliega **SRV-tunombre/Disco local (C:)/compartida/contratista**, selecciona **contratista_compartida** y, a la derecha, el fichero **presupuesto_tunombre.txt**, que está en la copia aunque ya lo hayamos borrado del disco.

      .. container:: paso

         .. image:: imagenes/ad_rednat_copia14.png
            :alt: Paso 14: ubicación original

         **Paso 14:** Recupéralo en la **Ubicación original**, conservando los permisos (la casilla de las listas de control de acceso). Pulsa **Siguiente** y **Recuperar**.

      .. container:: paso

         .. image:: imagenes/ad_rednat_copia15.png
            :alt: Paso 15: recuperación completada

         **Paso 15:** La recuperación termina enseguida con el estado **Completada**.

      .. container:: paso

         .. image:: imagenes/ad_rednat_copia16.png
            :alt: Paso 16: el fichero ha vuelto

         **Paso 16:** El fichero **presupuesto_tunombre** vuelve a estar en la carpeta, con su fecha de modificación original.

.. raw:: html

   <details class="entrega" id="entrega-copias-de-seguridad"><summary>Entrega: Ejercicio 25: Copias de seguridad de Windows Server</summary>

Sube el **pantallazo**\ :sup:`1` de ``wbadmin.msc``, como este:

.. image:: imagenes/ad_rednat_entrega_copia.png
   :scale: 50%

Tiene que verse:

* En **Mensajes**, la **Copia de seguridad** y la **Recuperación de archivos** con la descripción **Correcta**.
* En **Última copia de seguridad**, el estado **Correcta**.

Sube el **pantallazo**\ :sup:`2` de la carpeta ``C:\compartida\contratista\contratista_compartida``, como este:

.. image:: imagenes/ad_rednat_copia16.png
   :scale: 50%

Tiene que verse:

* El fichero **presupuesto_tunombre** recuperado.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="papelera-de-reciclaje-de-active-directory"><summary>Ejercicio 26: Papelera de reciclaje de Active Directory</summary>

**Necesitas tener hechos:** los ejercicios 1 al 7.


Cuando se borra un objeto de Active Directory (un usuario, un grupo, una UO…) no desaparece en ese momento: pasa al contenedor oculto **Deleted Objects** y se elimina del todo cuando pasa su tiempo de vida (180 días por defecto). Si la **Papelera de reciclaje de Active Directory** está deshabilitada, que es lo que viene por defecto, el objeto borrado pierde casi todos sus atributos (grupos, departamento, descripción…) y recuperarlo es complicado. Con la papelera habilitada, el objeto conserva todos sus atributos y se restaura con dos clics, sin parar el servidor ni usar una copia de seguridad.

La papelera se habilita para todo el bosque y **no se puede deshabilitar**. Se maneja desde el **Centro de administración de Active Directory** (``dsac.exe``); en **Usuarios y equipos de Active Directory** no se ve.

Vamos a habilitarla, borrar el usuario **C03_tunombre** y restaurarlo:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_papelera1.png
         :alt: Paso 1: habilitar papelera de reciclaje

      **Paso 1:** Abre **Herramientas/Centro de administración de Active Directory**. Botón derecho sobre **tunombre (local)** → **Habilitar papelera de reciclaje…** (también está en el panel **Tareas**).

   .. container:: paso

      .. image:: imagenes/ad_rednat_papelera2.png
         :alt: Paso 2: confirmación

      **Paso 2:** Avisa de que, una vez habilitada, no se puede deshabilitar. Pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_papelera3.png
         :alt: Paso 3: actualizar la consola

      **Paso 3:** Pide que actualices la consola. Con varios controladores de dominio habría que esperar a que todos repliquen el cambio. Pulsa **Aceptar** y luego el botón de **actualizar** (las flechas de arriba a la derecha).

   .. container:: paso

      .. image:: imagenes/ad_rednat_papelera4.png
         :alt: Paso 4: aparece Deleted Objects

      **Paso 4:** Aparece el contenedor **Deleted Objects** y la tarea **Habilitar papelera de reciclaje…** queda en gris.

   .. container:: paso

      .. image:: imagenes/ad_rednat_papelera5.png
         :alt: Paso 5: eliminar C03_tunombre

      **Paso 5:** Entra en **Usuarios/Contratistas**, botón derecho sobre **C03_tunombre** → **Eliminar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_papelera6.png
         :alt: Paso 6: confirmar la eliminación

      **Paso 6:** Confirma con **Sí**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_papelera7.png
         :alt: Paso 7: C03 ya no está

      **Paso 7:** En **Contratistas** quedan 4 objetos: **C03_tunombre** ya no está.

   .. container:: paso

      .. image:: imagenes/ad_rednat_papelera8.png
         :alt: Paso 8: restaurar desde Deleted Objects

      **Paso 8:** Vuelve a **tunombre (local)** y entra en **Deleted Objects**. Ahí está **C03_tunombre**, con la fecha en que se borró y la UO en la que estaba. Selecciónalo y, en **Tareas**, pulsa **Restaurar** (con **Restaurar en…** lo llevarías a otra UO).

   .. container:: paso

      .. image:: imagenes/ad_rednat_papelera9.png
         :alt: Paso 9: C03 ha vuelto

      **Paso 9:** **C03_tunombre** desaparece de Deleted Objects y vuelve a **Usuarios/Contratistas** (actualiza la consola si no lo ves).

   .. container:: paso

      .. image:: imagenes/ad_rednat_papelera10.png
         :alt: Paso 10: conserva sus grupos

      **Paso 10:** Abre sus **Propiedades**: conserva el departamento y la compañía de la plantilla y, en **Miembro de**, sigue en el grupo **Contratistas**. También conserva su contraseña (``@lumn0C3``).

.. raw:: html

   <details class="entrega" id="entrega-papelera-de-reciclaje-de-ad"><summary>Entrega: Ejercicio 26: Papelera de reciclaje de Active Directory</summary>

Sube el **pantallazo**\ :sup:`1` de las propiedades de **C03_tunombre** restaurado, como este:

.. image:: imagenes/ad_rednat_papelera10.png
   :scale: 50%

Tiene que verse:

* El nombre **C03_tunombre**.
* En **Miembro de**, el grupo **Contratistas**.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="controlador-de-dominio-adicional-y-roles-fsmo"><summary>Ejercicio 27: Controlador de dominio adicional y roles FSMO</summary>

.. _ad_controlador_adicional:

**Necesitas tener hechos:** los ejercicios 1 al 7.


Hasta ahora el dominio tiene un solo controlador, SRV-tunombre: si se estropea, nadie puede iniciar sesión. Vamos a añadir un segundo controlador, **SRV2-tunombre**, comprobar que los dos se **replican** el directorio y pasarle algunos **roles FSMO** (ver :ref:`Maestros de operaciones (FSMO)`).

Prepara el servidor:

* Crea un clon enlazado de :ref:`Windows Server 2025 <ad_caso_ws2025>` llamado **SRV2-tunombre** con una tarjeta de red en modo **Red interna**. Antes de arrancarlo, desmarca **Cable conectado** en **Configuración/Red** de VirtualBox: el clon arranca con el nombre y la IP de la plantilla.
* **Generalízalo con Sysprep** (paso 1 del visor). SRV-tunombre y SRV2-tunombre salen de la misma plantilla y tendrían el mismo SID de equipo. Al terminar, Sysprep reinicia y pide la configuración inicial (región, licencia y contraseña del **Administrador**).
* Ponle la IP **172.16.0.20/16**, puerta de enlace **172.16.0.10** y DNS **172.16.0.10**, y vuelve a marcar **Cable conectado**. Con ``ping 8.8.8.8`` comprueba que sale a internet a través de SRV-tunombre.
* Sysprep reinicia el periodo de evaluación de Windows Server y deja la licencia **sin activar** (10 días de gracia). Actívala, ya con internet, desde una consola de administrador: ``slmgr /ato``. Así vuelve a tener 180 días.
* Cámbiale el nombre a **SRV2-tunombre** y únelo al dominio **tunombre.empresa.local**, igual que hiciste con los clientes (ver :ref:`Ejercicio 7 <ad_unir_equipos>`). Reinicia e inicia sesión como **TUNOMBRE\\Administrador**.
* Instala el rol **Servicios de dominio de Active Directory**, como en el :ref:`Ejercicio 2 <ad_instalar>`, pero sin crear el dominio: lo promovemos en el visor.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_fsmo1.png
         :alt: Paso 1: Sysprep con Generalizar

      **Paso 1:** En el clon, antes de unirlo al dominio, ejecuta ``C:\Windows\System32\Sysprep\sysprep.exe``: **Iniciar la Configuración rápida (OOBE) del sistema**, marca **Generalizar** y, en **Opciones de apagado**, **Reiniciar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_fsmo2.png
         :alt: Paso 2: Promover este servidor

      **Paso 2:** Con el rol instalado, en el **Administrador del servidor**, pulsa la bandera y **Promover este servidor a controlador de dominio**. Si la bandera no avisa, entra en **Servidor local** para que se actualice.

   .. container:: paso

      .. image:: imagenes/ad_rednat_fsmo3.png
         :alt: Paso 3: Agregar un controlador de dominio a un dominio existente

      **Paso 3:** Esta vez elige **Agregar un controlador de dominio a un dominio existente**, con el dominio **tunombre.empresa.local** y las credenciales de **TUNOMBRE\\Administrador**. Puede tardar un par de minutos en activarse **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_fsmo4.png
         :alt: Paso 4: DNS, catálogo global y DSRM

      **Paso 4:** Deja marcados **DNS** y **Catálogo global (GC)**. Contraseña DSRM [#DSRM]_: ``@lumn0SRV2``. Ahora el dominio ya existe y su directiva pide al menos 7 caracteres, así que ``@lumn0`` no vale.

   .. container:: paso

      .. image:: imagenes/ad_rednat_fsmo5.png
         :alt: Paso 5: Replicar desde

      **Paso 5:** Acepta el aviso de la delegación DNS (igual que con SRV-tunombre). En **Opciones adicionales**, **Replicar desde: Cualquier controlador de dominio**: SRV2 copiará el directorio de SRV-tunombre. Deja las rutas por defecto.

   .. container:: paso

      .. image:: imagenes/ad_rednat_fsmo6.png
         :alt: Paso 6: Revisar opciones

      **Paso 6:** **Revisar opciones** resume la operación: un controlador de dominio **adicional** para tunombre.empresa.local.

   .. container:: paso

      .. image:: imagenes/ad_rednat_fsmo7.png
         :alt: Paso 7: requisitos e Instalar

      **Paso 7:** Si los requisitos son correctos, pulsa **Instalar**. Al terminar, el servidor se reinicia solo. Inicia sesión como **TUNOMBRE\\Administrador**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_fsmo8.png
         :alt: Paso 8: dos controladores de dominio

      **Paso 8:** En **Usuarios y equipos de Active Directory**, la UO **Domain Controllers** tiene ya los dos controladores, los dos catálogo global (**GC**).

   .. container:: paso

      .. image:: imagenes/ad_rednat_fsmo9.png
         :alt: Paso 9: netdom query fsmo antes

      **Paso 9:** En un ``cmd`` de administrador de SRV2, ``netdom query fsmo``: los cinco roles siguen en **SRV-tunombre**, el primer controlador.

   .. container:: paso

      .. image:: imagenes/ad_rednat_fsmo10.png
         :alt: Paso 10: crear E03_tunombre en SRV2

      **Paso 10:** Vamos a ver la replicación. En **SRV2**, en **Usuarios y equipos de Active Directory**, crea en **Usuarios/Empleados** el usuario **E03_tunombre** (contraseña ``@lumn0E3``, que no caduque).

   .. container:: paso

      .. image:: imagenes/ad_rednat_fsmo11.png
         :alt: Paso 11: E03 en SRV2

      **Paso 11:** Arriba, entre corchetes, aparece el controlador al que está conectada la consola: **SRV2-tunombre**. Ahí está E03_tunombre (si el árbol no deja ver el nombre del servidor, arrastra la separación de los paneles).

   .. container:: paso

      .. image:: imagenes/ad_rednat_fsmo12.png
         :alt: Paso 12: E03 replicado en SRV-tunombre

      **Paso 12:** En **SRV-tunombre**, abre **Usuarios y equipos de Active Directory** (o pulsa **F5**): la consola está conectada a **SRV-tunombre** y E03_tunombre ya aparece. Entre controladores del mismo sitio la replicación tarda unos segundos.

   .. container:: paso

      .. image:: imagenes/ad_rednat_fsmo13.png
         :alt: Paso 13: Maestro de operaciones

      **Paso 13:** Ahora pasaremos a SRV2 los tres roles del dominio. En **SRV2**, botón derecho sobre **tunombre.empresa.local** → **Maestro de operaciones…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_fsmo14.png
         :alt: Paso 14: pestaña RID y Cambiar

      **Paso 14:** Hay una pestaña por rol del dominio: **RID**, **Controlador principal de dominio** (el emulador de PDC) e **Infraestructura**. Arriba sale quién tiene el rol (SRV-tunombre) y abajo el controlador al que está conectada la consola (SRV2-tunombre). Pulsa **Cambiar…** y confirma con **Sí**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_fsmo15.png
         :alt: Paso 15: rol transferido

      **Paso 15:** *Se ha transferido con éxito el rol del maestro de operaciones* y arriba aparece ya **SRV2-tunombre**. Repite en las pestañas **Controlador principal de dominio** e **Infraestructura**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_fsmo16.png
         :alt: Paso 16: netdom query fsmo después

      **Paso 16:** Vuelve a ejecutar ``hostname & netdom query fsmo``: **PDC**, **RID** e **infraestructura** están en **SRV2-tunombre**. Los dos roles del bosque (esquema y nomenclatura de dominios) siguen en SRV-tunombre: se cambian desde otras consolas y no los vamos a mover.

El emulador de PDC es la hora de referencia del dominio. Al pasárselo a SRV2, configura en él la sincronización con un servidor NTP externo, y en SRV-tunombre que tome la hora del dominio, desde un ``cmd`` de administrador:

.. code-block:: bat

  rem En SRV2-tunombre (nuevo PDC)
  w32tm /config /manualpeerlist:pool.ntp.org /syncfromflags:manual /reliable:yes /update
  w32tm /resync /force
  rem En SRV-tunombre
  w32tm /config /syncfromflags:domhier /reliable:no /update

.. raw:: html

   <details class="entrega" id="entrega-controlador-adicional-fsmo"><summary>Entrega: Ejercicio 27: Controlador de dominio adicional y roles FSMO</summary>

Sube el **pantallazo**\ :sup:`1` de **SRV-tunombre** con el usuario creado en SRV2, como este:

.. image:: imagenes/ad_rednat_fsmo12.png
   :scale: 50%

Tiene que verse:

* La consola conectada a **SRV-tunombre** (entre corchetes, arriba).
* El usuario **E03_tunombre** en **Usuarios/Empleados**.

Sube el **pantallazo**\ :sup:`2` de ``netdom query fsmo`` en SRV2 después de la transferencia, como este:

.. image:: imagenes/ad_rednat_fsmo16.png
   :scale: 50%

Tiene que verse:

* ``hostname``: **SRV2-tunombre**.
* **PDC**, **Administrador de grupos RID** y **Maestro de infraestructura** en **SRV2-tunombre**.
* **Maestro de esquema** y **Maestro nomencl. dominios** en **SRV-tunombre**.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="espacio-de-nombres-y-replicacion-dfs"><summary>Ejercicio 28: Espacio de nombres y replicación DFS</summary>

.. _ad_dfs:

**Necesitas tener hechos:** los ejercicios 1 al 7 y el 27.


Con dos servidores podemos ofrecer una carpeta que no dependa de uno solo (ver :ref:`Sistema de archivos distribuido (DFS)`). Crearemos el espacio de nombres ``\\tunombre.empresa.local\Comun`` con una carpeta **Proyectos** que estará en SRV-tunombre y en SRV2-tunombre, y la replicación DFS mantendrá iguales las dos copias.

En **SRV2-tunombre** instala también los roles **Espacios de nombres DFS** y **Replicación DFS** (paso 1). El resto se hace desde la consola de SRV-tunombre.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_dfs1.png
         :alt: Paso 1: roles de DFS

      **Paso 1:** En **Agregar roles y características**, dentro de **Servicios de archivos y almacenamiento/Servicios de iSCSI y archivo**, marca **Espacios de nombres DFS** (acepta agregar las herramientas de administración) y **Replicación DFS**, e instala. Haz lo mismo en SRV2-tunombre.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dfs2.png
         :alt: Paso 2: Nuevo espacio de nombres

      **Paso 2:** En SRV-tunombre, abre **Herramientas/Administración de DFS** y pulsa **Nuevo espacio de nombres…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dfs3.png
         :alt: Paso 3: servidor del espacio de nombres

      **Paso 3:** El servidor que alojará el espacio de nombres: **SRV-tunombre**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dfs4.png
         :alt: Paso 4: nombre Comun

      **Paso 4:** Nombre del espacio de nombres: **Comun**. El asistente crea en el servidor una carpeta compartida para la raíz (``C:\Raíces DFS\Comun``).

   .. container:: paso

      .. image:: imagenes/ad_rednat_dfs5.png
         :alt: Paso 5: basado en dominio

      **Paso 5:** **Espacio de nombres basado en dominio**, con el modo Windows Server 2008. La ruta será ``\\tunombre.empresa.local\Comun``. Pulsa **Siguiente** y **Crear**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dfs6.png
         :alt: Paso 6: nueva carpeta y destino

      **Paso 6:** Selecciona el espacio de nombres y pulsa **Nueva carpeta…**. Nombre **Proyectos** y, en **Agregar…**, el primer destino: ``\\SRV-tunombre\Proyectos``. Como esa carpeta compartida aún no existe, el asistente pregunta si quieres crearla: **Sí**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dfs7.png
         :alt: Paso 7: crear recurso compartido

      **Paso 7:** Ruta local ``C:\Proyectos`` y permisos **Los administradores tienen acceso total; otros usuarios tienen permisos de lectura y escritura**. Acepta y deja que cree la carpeta.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dfs8.png
         :alt: Paso 8: dos destinos

      **Paso 8:** Vuelve a pulsar **Agregar…** y repite los pasos 6 y 7 con ``\\SRV2-tunombre\Proyectos``: la carpeta y el recurso compartido se crean en SRV2 desde aquí. La carpeta queda con **dos destinos**. Pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dfs9.png
         :alt: Paso 9: crear grupo de replicación

      **Paso 9:** Con dos destinos, la consola ofrece crear un **grupo de replicación** para que tengan el mismo contenido: **Sí**. Se abre el asistente de replicación con el nombre del grupo ya puesto. En **Idoneidad para replicación** los dos destinos aparecen como válidos.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dfs10.png
         :alt: Paso 10: miembro principal

      **Paso 10:** **Miembro principal: SRV-TUNOMBRE**. Si las dos carpetas ya tuvieran ficheros, en la primera replicación ganaría el contenido del miembro principal.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dfs11.png
         :alt: Paso 11: malla completa

      **Paso 11:** Topología **Malla completa**: cada miembro replica con todos los demás. En la página siguiente deja **Replicar de forma continua** con ancho de banda **Completo**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dfs12.png
         :alt: Paso 12: revisar configuración

      **Paso 12:** Revisa los dos miembros y las rutas locales (``C:\Proyectos`` en cada servidor) y pulsa **Crear**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dfs13.png
         :alt: Paso 13: retardo de replicación

      **Paso 13:** La replicación no empieza hasta que los servidores leen la nueva configuración de Active Directory, lo que puede tardar unos minutos. Para no esperar, ejecuta ``dfsrdiag pollad`` en un ``cmd`` de administrador de **cada** servidor.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dfs14.png
         :alt: Paso 14: carpeta con dos destinos y grupo de replicación

      **Paso 14:** La carpeta **Proyectos** tiene dos destinos habilitados y en **Replicación** aparece el grupo ``tunombre.empresa.local\comun\proyectos`` (el otro, **Domain System Volume**, es la replicación de SYSVOL entre los dos controladores).

   .. container:: paso

      .. image:: imagenes/ad_rednat_dfs15.png
         :alt: Paso 15: acceso desde el cliente

      **Paso 15:** En **WC1**, inicia sesión como **E01_tunombre** y abre ``\\tunombre.empresa.local\Comun\Proyectos`` (Win+R). Crea la carpeta **Proyecto1_tunombre** y el documento de texto **informe_tunombre**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dfs16.png
         :alt: Paso 16: pestaña DFS

      **Paso 16:** Botón derecho en un espacio vacío de la carpeta / **Propiedades**, pestaña **DFS**: la **lista de referencias** tiene los dos servidores y **Activo: Sí** indica a cuál está conectado el cliente (aquí, SRV2-tunombre). El cliente elige uno al azar entre los del mismo sitio, así que a ti te puede salir el otro.

   .. container:: paso

      .. image:: imagenes/ad_rednat_dfs17.png
         :alt: Paso 17: los ficheros en el otro servidor

      **Paso 17:** En el servidor que **no** estaba activo (aquí SRV-tunombre), en PowerShell: ``hostname; ls C:\Proyectos``. La carpeta y el documento ya están ahí: se han creado en un servidor y la replicación DFS los ha copiado al otro.

.. raw:: html

   <details class="entrega" id="entrega-dfs"><summary>Entrega: Ejercicio 28: Espacio de nombres y replicación DFS</summary>

Sube el **pantallazo**\ :sup:`1` de la pestaña **DFS** en WC1, como este:

.. image:: imagenes/ad_rednat_dfs16.png
   :scale: 50%

Tiene que verse:

* La ruta ``\\tunombre.empresa.local\Comun\Proyectos`` con **Proyecto1_tunombre** e **informe_tunombre**.
* En la lista de referencias, los dos servidores y cuál está **activo**.

Sube el **pantallazo**\ :sup:`2` de ``hostname; ls C:\Proyectos`` en el servidor que **no** estaba activo, como este:

.. image:: imagenes/ad_rednat_dfs17.png
   :scale: 50%

Tiene que verse:

* El nombre del servidor.
* **Proyecto1_tunombre** e **informe_tunombre.txt** replicados.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. rubric:: Notas

.. [#DSRM] La contraseña de **DSRM** (*Directory Services Restore Mode*, modo de restauración de servicios de directorio) es la del administrador local que se utiliza para arrancar el controlador de dominio en modo de recuperación cuando Active Directory no está disponible. No es la contraseña del administrador del dominio.

.. [#NetBIOS] NetBIOS (Sistema Básico de Entrada/Salida de Red) es un protocolo de red desarrollado originalmente por IBM en los años 80. Es un protocolo de capa de aplicación que permite la comunicación entre dispositivos en una red local (LAN). Aunque es una tecnología más antigua, todavía se encuentra en uso en algunas redes, especialmente en entornos heredados y redes locales más pequeñas. Las características importantes de NetBIOS:

 * Identificación de nombres de red: NetBIOS proporciona un método para que los dispositivos en una red local se identifiquen entre sí mediante nombres de red. Estos nombres NetBIOS son de hasta 15 caracteres alfanuméricos y se utilizan para identificar recursos de red como impresoras, carpetas compartidas y otros dispositivos.

 * Resolución de nombres: NetBIOS también incluye un servicio de resolución de nombres que permite a los dispositivos de la red traducir nombres de recursos NetBIOS en direcciones IP que puedan ser utilizadas para la comunicación en la red.

 * Sesiones NetBIOS: NetBIOS permite establecer sesiones entre dispositivos en la red para la transferencia de datos. Estas sesiones pueden ser utilizadas para la comunicación entre aplicaciones en diferentes dispositivos.

 * Datagramas NetBIOS: Además de las sesiones, NetBIOS también admite la comunicación de datagramas, que son mensajes de longitud fija que pueden ser enviados a todos los dispositivos en la red o a dispositivos específicos.

 * Puertos NetBIOS: NetBIOS utiliza el puerto TCP/UDP 137 para la resolución de nombres, el puerto TCP 139 para las sesiones NetBIOS y el puerto UDP 138 para datagramas NetBIOS.

.. [#msi] El formato **MSI** es un estándar de instalación utilizado en Windows que proporciona una forma estructurada y coherente de distribuir, administrar y desinstalar aplicaciones. Permite una gestión centralizada, una instalación consistente y confiable, y un mantenimiento y actualización eficientes de las aplicaciones en entornos Windows.

.. [#sysvol] SYSVOL significa Volumen del Sistema, y es un directorio compartido utilizado por Active Directory (AD) para almacenar sus datos públicos, como políticas de grupo, scripts y otros datos esenciales. Juega un papel crucial en la replicación de controladores de dominio y en el mantenimiento de la consistencia en todo un dominio.

  Dentro de SYSVOL, encontrarás varias carpetas y archivos, incluidos:

  * **Policies** (Políticas): Esta carpeta contiene Objetos de Política de Grupo (GPO), que definen varios ajustes y configuraciones para usuarios y computadoras dentro de un dominio.

  * **Scripts**: Esta carpeta puede contener scripts de inicio de sesión u otros scripts utilizados para diversas tareas administrativas.

  * **Staging** (Escenario): Utilizado durante el proceso de replicación para preparar cambios antes de que se apliquen a otros controladores de dominio.

  * **Domain** (Dominio): Contiene información específica del dominio.

  * **StarterGPOs**: Contiene Objetos de Política de Grupo Iniciales, que son plantillas para crear nuevos GPO.

.. [#v1] vídeos (grabados con versiones anteriores del caso)

 * Active Directory con red NAT y red interna (próximamente)
 * `Active Directory con red interna <https://mediateca.educa.madrid.org/video/ifaxyhi1amzd8jg3>`_
 * `Active Directory y DNS con adaptador puente <https://mediateca.educa.madrid.org/video/v7q1diqc4c9ldsg6>`_
 * `Instalación de software utilizando directivas de grupo <https://mediateca.educa.madrid.org/video/3eeqjzksxsgrpaco>`_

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
