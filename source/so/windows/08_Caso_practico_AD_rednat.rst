*********************************************************************
Caso práctico: Active Directory con red NAT y red interna
*********************************************************************

En este caso práctico vamos a montar el dominio **tunombre.empresa.local** con un controlador de dominio (**SRV-tunombre**) y tres clientes Windows 11. Antes de empezar repasa la teoría de :doc:`07_AD_DS` y haz el :doc:`08_Caso_practico_AD`. Puedes apoyarte en los vídeos [#v1]_.

Al final de cada apartado tienes desplegada la **entrega** que tienes que subir al curso.

Máquinas virtuales
------------------

Crea los siguientes clones enlazados:

* Clon enlazado 1 de :ref:`Windows Server 2025 <Caso práctico: Windows Server 2025>` llamado **SRV-tunombre** (controlador de dominio) con dos tarjetas de red:

  * Tarjeta de red en modo "Red NAT" [#redNat]_: 10.0.2.10/24, puerta de enlace 10.0.2.1 y DNS 8.8.8.8. Es la que da salida a internet. Para el Escritorio remoto reenvía el puerto **33389** del anfitrión (127.0.0.1:33389) al puerto **3389** del servidor (10.0.2.10:3389).
  * Tarjeta de red en modo "Red interna": 172.16.0.10/16, sin puerta de enlace.

* Clon enlazado 2 de :ref:`Windows 11 <Caso práctico: Windows 11>` llamado **WC1-tunombre** con una tarjeta de red en modo "Red interna": 172.16.0.11/16, puerta de enlace 172.16.0.10 y DNS 172.16.0.10.
* Clon enlazado 3 de :ref:`Windows 11 <Caso práctico: Windows 11>` llamado **WC2-tunombre** con una tarjeta de red en modo "Red interna": 172.16.0.12/16, puerta de enlace 172.16.0.10 y DNS 172.16.0.10.
* Clon enlazado 4 de :ref:`Windows 11 <Caso práctico: Windows 11>` llamado **WC3-tunombre** con una tarjeta de red en modo "Red interna" y **configuración automática (DHCP)**: recibirá la 172.16.0.100 del servidor cuando configuremos el DHCP.

Fíjate en que la puerta de enlace y el DNS de los clientes son el propio servidor: los clientes están en una red interna sin salida directa, y será el servidor quien les dé acceso al exterior haciendo de router (NAT), además de ser su controlador de dominio, su DNS y su servidor DHCP.

El servidor debe tener **IP fija** en las dos tarjetas: va a ser el controlador de dominio, el DNS y la puerta de enlace de la red interna, y los clientes lo tienen que localizar siempre en la misma dirección.

Configura las dos tarjetas del servidor siguiendo los pasos en el siguiente visor:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_red1.png
         :alt: Paso 1: tarjetas RedNAT y RedInterna

      **Paso 1:** En el servidor, en **Panel de control/Redes e Internet/Conexiones de red** (``ncpa.cpl``), cambia el nombre de las dos tarjetas a **RedNAT** y **RedInterna** (selecciona la tarjeta y pulsa **F2**, o botón derecho del ratón/**Cambiar nombre**): así sabrás en todo momento cuál es cada una cuando el asistente de enrutamiento te pida elegir.

   .. container:: paso

      .. image:: imagenes/ad_rednat_red2.png
         :alt: Paso 2: IP de la tarjeta RedInterna

      **Paso 2:** En **RedInterna/Propiedades/Protocolo de Internet versión 4** pon la **172.16.0.10** con máscara **255.255.0.0**, sin puerta de enlace.

   .. container:: paso

      .. image:: imagenes/ad_rednat_red3.png
         :alt: Paso 3: ipconfig del servidor

      **Paso 3:** Comprueba con ``ipconfig`` las dos IP y que la puerta de enlace de **RedNAT** es la **10.0.2.1**. Con ``ping 8.8.8.8`` comprueba que el servidor sale a internet.

      .. code-block:: powershell

         ipconfig | findstr "Adaptador IPv4 Puerta"
         ping -n 2 8.8.8.8

En los clientes con IP fija, en **Ethernet/Propiedades/Protocolo de Internet versión 4** pon su IP, la puerta de enlace y el DNS del servidor. Por ejemplo, en **WC1-tunombre**:

.. image:: imagenes/ad_rednat_red4.png
   :scale: 50%

Escritorio remoto
-----------------

Con la red NAT no podemos llegar desde el anfitrión al servidor directamente, así que reenviamos un puerto del anfitrión al **Escritorio remoto** (RDP, puerto 3389/TCP) del servidor. En **Herramientas/Red/Redes NAT/Reenvío de puertos** de VirtualBox añade la regla:

.. list-table::
   :header-rows: 1

   * - Nombre
     - Protocolo
     - IP anfitrión
     - Puerto anfitrión
     - IP invitado
     - Puerto invitado
   * - RDP
     - TCP
     - 127.0.0.1
     - 33389
     - 10.0.2.10
     - 3389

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

Configurar servicio de enrutamiento
-----------------------------------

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

      **Paso 5:** Elige **Configurar más adelante los servicios de nombres y direcciones**: el DNS lo instalará Active Directory y el DHCP lo configuraremos en su propio apartado.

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

Instalación de Active Directory y del dominio tunombre.empresa.local
--------------------------------------------------------------------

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

La zona **tunombre.empresa.local** se crea con las actualizaciones dinámicas en **Solo con seguridad**: los equipos del dominio registrarán su nombre en el DNS ellos mismos (lo comprobarás en el apartado :ref:`Sacar un equipo del dominio`), así que no hace falta cambiarlo.

DHCP en la red interna
----------------------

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

   <details class="entrega" id="entrega-dhcp"><summary>Entrega: Ejercicio AD: DHCP en la red interna</summary>

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/ad_rednat_entrega_dhcp.png
   :scale: 50%

Tiene que verse:

* En el servidor, la consola DHCP con el ámbito **RedInterna-tunombre** y la reserva de **WC3-tunombre** en 172.16.0.100.
* En WC3-tunombre, el comando ``ipconfig /all`` y su salida, con la dirección física, DHCP habilitado, la IP 172.16.0.100 y la puerta de enlace y el DNS 172.16.0.10.

.. raw:: html

   </details>

Unidades organizativas
----------------------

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

Borrar una UO protegida
~~~~~~~~~~~~~~~~~~~~~~~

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


Usuarios y grupos
-----------------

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

   <details class="entrega" id="entrega-ad-y-dns-con-red-interna"><summary>Entrega: Ejercicio AD: AD y DNS con red interna</summary>

Haz los apartados de enrutamiento, creación del dominio, unidades organizativas y usuarios y grupos.

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/ad_rednat_entrega_ad.png
   :scale: 50%

Tiene que verse:

* En el servidor, *Usuarios y equipos de Active Directory* con la estructura de UO y los usuarios de la UO Empleados (o Contratistas).
* En **WC1-tunombre**, un ``ping www.google.com`` que funcione.

.. raw:: html

   </details>

Unir los equipos al dominio
---------------------------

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

Sacar un equipo del dominio
---------------------------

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

      **Paso 9:** Entra con la cuenta local y, en el mismo paso, cambia el nombre a **WC4-tunombre** y vuelve a unirlo al dominio **tunombre.empresa.local** (como en el apartado anterior). Reinicia.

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

Directivas de contraseñas
-------------------------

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

      **Paso 1:** En el **Centro de administración de Active Directory** pulsa el icono de **vista de árbol** (arriba a la izquierda), despliega **tunombre (local)**, luego **System** y selecciona **Password Settings Container**.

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

   <details class="entrega" id="entrega-directivas-de-contrasenas"><summary>Entrega: Ejercicio AD: Directivas de passwords</summary>

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/ad_rednat_entrega_pso.png
   :scale: 50%

Tiene que verse:

* En el *Centro de administración de Active Directory*, tu PSO en el **Password Settings Container** con su precedencia.
* En PowerShell, la salida de ``Get-ADUserResultantPasswordPolicy`` para uno de tus usuarios, con los valores que has puesto y los grupos a los que se aplica (**AppliesTo**).

.. raw:: html

   </details>

Instalar programas y cambiar el fondo de escritorio por GPO
-----------------------------------------------------------

Vamos a establecer un fondo de pantalla a través de una GPO y a instalar VideoLAN en los ordenadores que se encuentran en la UO **Oficinas/Barcelona/Administración**. En **Usuarios y equipos de Active Directory**, mueve **WC1-tunombre** y **WC3-tunombre** desde el contenedor **Computers** a esa UO (botón derecho del ratón -> Mover). Esta directiva no se aplicará sobre WC4-tunombre (el antiguo WC2-tunombre), ya que se queda en el contenedor "Computers": las GPO se vinculan a sitios, dominios y UO, pero no a contenedores como Computers (ver :ref:`Directiva de Grupo GPO`).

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

   <details class="entrega" id="entrega-unir-equipos-al-ad"><summary>Entrega: Ejercicio AD: Unir equipos al AD</summary>

Haz que **WC1-tunombre** y **WC3-tunombre** aparezcan en **Oficinas/Barcelona/Administración** y deja **WC4-tunombre** en **Computers**. Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/ad_rednat_entrega_unir.png
   :scale: 50%

Tiene que verse:

* En *Usuarios y equipos de Active Directory*, **WC1-TUNOMBRE** y **WC3-TUNOMBRE** en Oficinas/Barcelona/Administración.
* En PowerShell, ``Get-ADComputer`` con WC1 y WC3 en ``OU=Administración,OU=Barcelona,OU=Oficinas`` y WC4 en ``CN=Computers``.

.. raw:: html

   </details>

En **Administrador del servidor/Herramientas/Administración de directivas de grupo** creamos una GPO llamada **FondoPantalla** y otra que se llame **Instalar VLC**.

La instalación de software por directivas de grupo solo admite paquetes ``.msi`` [#msi]_, así que descargamos `VideoLAN <https://www.videolan.org/>`_ en formato MSI (en `download.videolan.org/pub/videolan/vlc/last/win64 <https://download.videolan.org/pub/videolan/vlc/last/win64/>`_). Lo guardamos, junto con la imagen del fondo de pantalla, en una carpeta dentro de **C:\\Windows\\SYSVOL\\sysvol\\tunombre.empresa.local** [#sysvol]_: esta carpeta se comparte de forma predeterminada en los controladores de dominio (como ``\\SRV-tunombre\SYSVOL``) y todos los usuarios y equipos del dominio pueden leerla.

En el Objeto de **directiva de grupo (GPO) Instalar VLC**, en **Configuración del equipo/Directivas/Configuración de software/Instalación de software** creamos un nuevo paquete y especificamos la ubicación del paquete ``.msi`` con su **ruta de red** (``\\SRV-tunombre\SYSVOL\...``), nunca con la ruta local ``C:\...``: son los clientes los que tienen que poder descargarlo. Seleccionamos el método de implementación **asignada**: como la hemos puesto en *Configuración del equipo*, se instala automáticamente cuando el equipo arranca. (La instalación **publicada** solo está disponible en *Configuración de usuario*: el usuario puede elegir instalarla desde el Panel de control.)

Para cambiar el fondo de pantalla, editamos la directiva FondoPantalla y en **Configuración de usuario/Directivas/Plantillas administrativas/Active Desktop/Active Desktop/Tapiz del escritorio** la habilitamos, indicando como nombre del tapiz la **ruta de red** de la imagen.

Por último vamos a **Administración de directivas de grupo/**, buscamos **Oficinas/Barcelona/Administración** y vinculamos las **dos GPO existentes** (botón derecho del ratón -> Vincular un GPO existente).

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

      **Paso 5:** Crea la carpeta **software** en ``C:\Windows\SYSVOL\sysvol\tunombre.empresa.local`` y guarda en ella el ``.msi`` de VLC y la imagen del fondo. Comprueba que se ven por la **ruta de red** ``\\SRV-tunombre\SYSVOL\tunombre.empresa.local\software`` escribiéndola en la barra de direcciones del **Explorador de archivos**.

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

      **Paso 9:** Escribe en la barra de direcciones la **ruta de red** de la carpeta (no ``C:\...``) y elige el ``.msi``.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo11.png
         :alt: Paso 10: Asignada

      **Paso 10:** Método de implementación **Asignada** y **Aceptar**. (**Publicada** sale en gris: solo existe en *Configuración de usuario*.)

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

      .. image:: imagenes/ad_rednat_gpo15.png
         :alt: Paso 14: bucle invertido

      **Paso 14:** El tapiz es una directiva de **usuario**, pero en Administración solo hay **equipos** (los usuarios están en Usuarios/Empleados y Usuarios/Contratistas): así no se aplicaría a nadie. En la misma GPO, en **Configuración del equipo/Directivas/Plantillas administrativas/Sistema/Directiva de grupo**, abre **Configurar el modo de procesamiento de bucle invertido de la directiva de grupo de usuario**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo16.png
         :alt: Paso 15: modo Combinar

      **Paso 15:** Márcala como **Habilitada** con el modo **Combinar** y acepta. Con el *bucle invertido* (*loopback*), cualquier usuario que inicie sesión en un equipo de esa UO recibe también la configuración de usuario de las GPO vinculadas a la UO del equipo (**Combinar**: además de las suyas; **Sustituir**: en lugar de las suyas).

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo17.png
         :alt: Paso 16: Vincular un GPO existente

      **Paso 16:** Botón derecho sobre **Oficinas/Barcelona/Administración** / **Vincular un GPO existente…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo18.png
         :alt: Paso 17: seleccionar las dos GPO

      **Paso 17:** Selecciona **FondoPantalla** e **Instalar VLC** (con **Ctrl**) y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo19.png
         :alt: Paso 18: GPO vinculadas

      **Paso 18:** Las dos GPO aparecen vinculadas a **Administración**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo_espera.png
         :alt: Paso 19: Espera al arrancar

      **Paso 19:** Reinicia **WC1-tunombre**. Al arrancar, antes de la pantalla de inicio de sesión, se queda un rato en **Espera**: es cuando el equipo instala el ``.msi`` de VLC (la instalación por GPO de *Configuración del equipo* se hace al arrancar, no con la sesión iniciada).

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo_login.png
         :alt: Paso 20: inicio de sesión con E01_tunombre

      **Paso 20:** Elige **Otro usuario** y entra como **TUNOMBRE\\E01_tunombre** con su contraseña **@lumn0E1**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo20.png
         :alt: Paso 21: cliente con VLC y fondo

      **Paso 21:** El escritorio de **E01_tunombre** tiene el fondo de la GPO y el acceso directo de **VLC media player**. Si no aparece VLC, reinicia otra vez: a veces hacen falta **dos reinicios** (en el primero el equipo descubre la directiva y en el segundo instala el programa).

   .. container:: paso

      .. image:: imagenes/ad_rednat_gpo21.png
         :alt: Paso 22: gpresult

      **Paso 22:** ``gpresult /r`` muestra las GPO de usuario aplicadas: **FondoPantalla** (gracias al bucle invertido). Las de equipo (Instalar VLC) solo se ven con ``gpresult /r`` desde una consola de administrador.

Los cambios en las directivas de grupo pueden requerir que el cliente se reinicie para que tengan efecto. Si queremos aplicarlas nosotros mismos en los clientes, abre una ventana del símbolo del sistema (cmd) o PowerShell y ejecuta ``gpupdate /force``: esto obligará al equipo a buscar y aplicar las nuevas directivas de grupo. Con ``gpresult /r`` puedes ver qué directivas se han aplicado.

Si el reloj del cliente está muy desfasado respecto al del servidor (por ejemplo, después de tener la máquina virtual en pausa), el cliente no puede autenticarse en el dominio (Kerberos admite como mucho 5 minutos de diferencia) y no se aplican las directivas: reinicia el cliente para que coja la hora.

.. raw:: html

   <details class="entrega" id="entrega-gpo"><summary>Entrega: Ejercicio AD: GPO</summary>

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/ad_rednat_entrega_gpo.png
   :scale: 50%

Tiene que verse:

* En el servidor, en *Administración de directivas de grupo*, las GPO **FondoPantalla** e **Instalar VLC** vinculadas a Administración.
* En el cliente WC1-tunombre, con un usuario del dominio, el fondo de escritorio de la GPO, VLC instalado y ``gpresult /r`` con **FondoPantalla** aplicada.

**Ejercicio voluntario**: muchos programas no se distribuyen en ``.msi`` sino en ``.exe`` (por ejemplo, instaladores NSIS). Para convertirlos se usan herramientas de empaquetado como **Advanced Installer**, **WiX Toolset** (libre: describe el instalador en ficheros XML ``.wxs``) o **InstallShield**. Al convertir, algunas funciones del instalador original pueden no pasar al ``.msi``. Bájate un programa que se instale con un ``.exe``, pásalo a ``.msi`` con una de estas herramientas u otra que encuentres, crea una directiva de grupo para que se instale y, cuando termines, enséñale el resultado al profesor.

.. raw:: html

   </details>

Configuración de carpetas compartidas
-------------------------------------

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

      **Paso 1:** Crea las carpetas. Con PowerShell, por ejemplo: ``foreach($c in "empleados\E01_tunombre","empleados\E02_tunombre",...){ mkdir C:\compartida\$c }`` y compruébalo con ``tree C:\compartida``.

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

      **Paso 8:** Pulsa **Deshabilitar herencia** y elige **Convertir los permisos heredados en permisos explícitos en este objeto**.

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
         :alt: Paso 12: resto con PowerShell

      **Paso 12:** Haz lo mismo con las otras cinco carpetas (las de grupo con **Lectura y ejecución**), o con el bloque de PowerShell de abajo. ``Get-SmbShare`` muestra los recursos compartidos e ``icacls`` los permisos NTFS.

.. code-block:: powershell

   $X="tunombre"
   # quita la herencia, deja Administradores y SYSTEM, da el permiso a $quien y comparte con Control total para Todos
   function Comparte($ruta,$quien,$permiso){
     icacls $ruta /inheritance:r /grant "*S-1-5-32-544:(OI)(CI)F" "*S-1-5-18:(OI)(CI)F" "TUNOMBRE\${quien}:(OI)(CI)$permiso" | Out-Null
     New-SmbShare -Name (Split-Path $ruta -Leaf) -Path $ruta -FullAccess Todos | Out-Null
   }
   Comparte C:\compartida\empleados\E02_$X "E02_$X" M
   Comparte C:\compartida\empleados\empleados_compartida Empleados RX
   Comparte C:\compartida\contratista\C01_$X "C01_$X" M
   Comparte C:\compartida\contratista\C02_$X "C02_$X" M
   Comparte C:\compartida\contratista\contratista_compartida Contratistas RX
   Get-SmbShare | ft Name,Path

Mapear unidades de red a las carpetas compartidas
-------------------------------------------------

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

   <details class="entrega" id="entrega-carpetas-compartidas"><summary>Entrega: Ejercicio AD: Carpetas compartidas</summary>

Inicia sesión en **WC1-tunombre** como **E01_tunombre** e intenta entrar en las carpetas compartidas del servidor.

Sube el **pantallazo**\ :sup:`1` en el que se vea que no puedes entrar en la carpeta de un contratista, como este:

.. image:: imagenes/ad_rednat_entrega_compartidas_1.png
   :scale: 50%

Tiene que verse el error de acceso a ``\\SRV-tunombre\C01_tunombre`` y, en una terminal, ``hostname``, ``whoami`` e ``ipconfig`` (WC1-tunombre, E01_tunombre).

Sube el **pantallazo**\ :sup:`2` en el que se vea que puedes crear la carpeta **hola** en tu carpeta, como este:

.. image:: imagenes/ad_rednat_entrega_compartidas_2.png
   :scale: 50%

Sube el **pantallazo**\ :sup:`3` en el que se vea que no puedes crear una carpeta en **empleados_compartida** (solo tienes permiso de lectura), como este:

.. image:: imagenes/ad_rednat_entrega_compartidas_3.png
   :scale: 50%

Sube el **pantallazo**\ :sup:`4` con la GPO de mapeo de unidades en el editor, como este:

.. image:: imagenes/ad_rednat_entrega_compartidas_4.png
   :scale: 50%

Sube el **pantallazo**\ :sup:`5` en el que se vea, en **Este equipo** del cliente, la unidad montada con la carpeta compartida, como este:

.. image:: imagenes/ad_rednat_entrega_compartidas_5.png
   :scale: 50%

.. raw:: html

   </details>

Script al inicio de la sesión
-----------------------------

Vamos a hacer el mapeo de unidades en red con el siguiente script llamado **montar.bat** guardado en C:\\Windows\\SYSVOL\\sysvol\\tunombre.empresa.local\\scripts (es la carpeta que el servidor comparte como **NETLOGON**):

.. code-block:: bat

  net use h: \\SRV-tunombre\E02_tunombre
  net use i: \\SRV-tunombre\empleados_compartida

Vamos a los usuarios en los que queremos que se monten las unidades, **Usuarios y equipos del AD / Usuarios / Empleados / E02_tunombre / propiedades y en la pestaña de perfil** lo metemos en el Script de inicio de sesión (basta con escribir ``montar.bat``: se busca en NETLOGON)

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_sc1.png
         :alt: Paso 1: montar.bat en NETLOGON

      **Paso 1:** Crea **montar.bat** en NETLOGON, con el Bloc de notas o con PowerShell: ``Set-Content \\SRV-tunombre\NETLOGON\montar.bat "net use h: \\SRV-tunombre\E02_tunombre","net use i: \\SRV-tunombre\empleados_compartida"``. ``type`` muestra su contenido.

   .. container:: paso

      .. image:: imagenes/ad_rednat_sc2.png
         :alt: Paso 2: Script de inicio de sesión

      **Paso 2:** En las propiedades de **E02_tunombre**, pestaña **Perfil**, escribe ``montar.bat`` en **Script de inicio de sesión** y acepta.


.. raw:: html

   <details class="entrega" id="entrega-script-inicio-de-sesion"><summary>Entrega: Ejercicio AD: Script inicio de sesión</summary>

Inicia sesión en un cliente con **E02_tunombre** y sube el **pantallazo**\ :sup:`1` en el que se vea, en **Este equipo**, las unidades **H:** e **I:** que ha creado el script, además de la F: de la GPO, como este:

.. image:: imagenes/ad_rednat_entrega_script.png
   :scale: 50%

.. raw:: html

   </details>

Perfil móvil
------------

Un perfil móvil se guarda en una carpeta compartida del servidor, de modo que el usuario tiene el mismo escritorio, documentos y configuración inicie sesión desde el equipo que inicie (ver :ref:`Tipos de perfiles de usuario`).

Vamos a crear un perfil móvil a los contratistas, para ello primero creamos la carpeta **C:\\Perfiles**, la compartimos con el nombre **Perfiles** y damos acceso de escritura y lectura a todos los usuarios. Con PowerShell:

.. code-block:: powershell

   mkdir C:\Perfiles
   New-SmbShare -Name Perfiles -Path C:\Perfiles -FullAccess Todos

En **Usuarios y equipos de Active Directory**, en la ventana de propiedades de la cuenta, hacemos clic sobre la solapa Perfil. En ella, debemos dar valor al cuadro de texto Ruta de acceso al perfil. El contenido seguirá el siguiente formato: **\\\\SRV-tunombre\\Perfiles\\C01_tunombre**; de forma más general podríamos cambiar C01_tunombre por **%username%**, que se sustituye por el nombre de cada usuario.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_pm1.png
         :alt: Paso 1: Propiedades de los dos contratistas

      **Paso 1:** En **Usuarios/Contratistas** selecciona **C01_tunombre** y **C02_tunombre** (manteniendo pulsada la tecla Mayús) y, con el botón derecho, **Propiedades**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_pm2.png
         :alt: Paso 2: Ruta de acceso del perfil

      **Paso 2:** En la pestaña **Perfil**, marca **Ruta de acceso del perfil** y escribe ``\\SRV-tunombre\Perfiles\%username%``. Acepta.

   .. container:: paso

      .. image:: imagenes/ad_rednat_pm3.png
         :alt: Paso 3: rutas resultantes

      **Paso 3:** Cada usuario queda con su propia ruta: ``Get-ADUser -Filter * -SearchBase "OU=Contratistas,OU=Usuarios,DC=tunombre,DC=empresa,DC=local" -Properties ProfilePath | ft Name,ProfilePath``.

   .. container:: paso

      .. image:: imagenes/ad_rednat_pm4.png
         :alt: Paso 4: sesión en WC1

      **Paso 4:** Inicia sesión en **WC1-tunombre** con **C01_tunombre**: crea una carpeta en el escritorio (aquí **creado_en_WC1**) y cierra la sesión. Fíjate en que la GPO de contratistas le monta **contratos (G:)**.

Cuando se cierra la sesión, el perfil se copia al servidor en la carpeta **C01_tunombre.V6** (Windows añade el sufijo .V6). Al iniciar sesión en otro equipo, el perfil se descarga del servidor; la primera vez tarda un rato.

.. raw:: html

   <details class="entrega" id="entrega-perfil-movil"><summary>Entrega: Ejercicio AD: Perfil móvil</summary>

Hazlo con los usuarios **C01_tunombre** y **C02_tunombre**. Inicia sesión en **WC1-tunombre** con C01_tunombre, crea la carpeta **creado_en_WC1** en el escritorio, cierra la sesión, inicia sesión con el mismo usuario en **WC3-tunombre** y comprueba que ves la carpeta.

Sube el **pantallazo**\ :sup:`1` de **WC3-tunombre**, como este:

.. image:: imagenes/ad_rednat_entrega_perfil.png
   :scale: 50%

Tiene que verse:

* La carpeta **creado_en_WC1** en el escritorio.
* En una terminal, ``hostname; whoami; dir \\SRV-tunombre\Perfiles``: WC3-tunombre, tunombre\\c01_tunombre y la carpeta **C01_tunombre.V6**.

.. raw:: html

   </details>

Aplicar cuota
-------------

Vamos a limitar el espacio que puede ocupar cada perfil móvil en el servidor. Lo primero es agregar los roles y características necesarias: en **Administrador del servidor / Agregar roles y características**, en la lista de roles, dentro de **Servidor de archivos y almacenamiento / Servicios de archivos y de iSCSI / Administrador de recursos del servidor de archivos**.

Después creamos una plantilla llamada **Límite 10MB tunombre**, con advertencias al 20 y 50 %, y la aplicamos a la carpeta en la que se encuentran los perfiles móviles marcando **Aplicar plantilla autom. y crear cuotas en subcarpetas nuevas y existentes**.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_cu1.png
         :alt: Paso 1: instalar FSRM

      **Paso 1:** Instala el rol, desde **Agregar roles y características** o con PowerShell: ``Install-WindowsFeature FS-Resource-Manager -IncludeManagementTools``. Fíjate en que ni el administrador puede leer la carpeta del perfil: solo tiene permisos su usuario.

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

   <details class="entrega" id="entrega-aplicar-cuota"><summary>Entrega: Ejercicio AD: Aplicar cuota</summary>

Sube el **pantallazo**\ :sup:`1` del **Administrador de recursos del servidor de archivos** en el que se vea la cuota de la carpeta de perfiles con la plantilla **Límite 10MB tunombre** y su **% de uso**, como este:

.. image:: imagenes/ad_rednat_entrega_cuota_1.png
   :scale: 50%

Sube el **pantallazo**\ :sup:`2` del **Visor de eventos** en el que se vea el error al copiar el perfil cuando no hay espacio suficiente, como este:

.. image:: imagenes/ad_rednat_entrega_cuota_2.png
   :scale: 50%

.. raw:: html

   </details>

Perfil obligatorio
------------------

Un perfil obligatorio es un perfil móvil de solo lectura: se carga desde el servidor, pero los cambios realizados por el usuario durante la sesión no se guardan entre sesiones.

1. Personalizamos en el cliente el perfil móvil que hemos creado (C01_tunombre); este se guardará en el servidor en C:\\Perfiles\\C01_tunombre.V6.
#. Como solo C01_tunombre tiene permisos sobre su perfil, tomamos posesión de la carpeta y damos Control total a los administradores (en las propiedades, Seguridad / Opciones avanzadas / Cambiar propietario, marcando **Reemplazar propietario en subcontenedores y objetos**).
#. Copiamos la carpeta C01_tunombre.V6 a **plantilla.V6** (dentro de C:\\Perfiles, que ya está compartida) y le damos a los usuarios autentificados solo permisos de lectura.
#. Hacemos que los usuarios deseados (aquí, **C02_tunombre**) tengan esta carpeta como su perfil: **\\\\SRV-tunombre\\Perfiles\\plantilla** (la ruta se escribe **sin** el sufijo .V6, Windows lo añade solo).
#. Abrimos el registro (regedit) y seleccionamos HKEY_USERS; en Archivo / Cargar subárbol elegimos el archivo NTUSER.DAT de plantilla.V6, le ponemos un nombre a la clave (por ejemplo, perfilobligatorio) y en sus permisos damos Control total **a la clave y a todas sus subclaves** a los usuarios que van a usar el perfil (por ejemplo, al grupo Contratistas). Finalmente, en Archivo, descargamos el subárbol.
#. En plantilla.V6 renombramos NTUSER.DAT a **NTUSER.MAN**.
#. Con una GPO hacemos que los clientes borren la copia local de los perfiles móviles al cerrar sesión.

Los pasos 2 a 4 con PowerShell:

.. code-block:: powershell

   $X="tunombre"
   takeown /f "C:\Perfiles\C01_$X.V6" /r /d S | Out-Null
   icacls "C:\Perfiles\C01_$X.V6" /grant "*S-1-5-32-544:F" /t /q        # Administradores
   Copy-Item "C:\Perfiles\C01_$X.V6" C:\Perfiles\plantilla.V6 -Recurse
   icacls C:\Perfiles\plantilla.V6 /inheritance:r /grant:r "*S-1-5-32-544:(OI)(CI)F" "*S-1-5-18:(OI)(CI)F" "*S-1-5-11:(OI)(CI)RX"
   icacls C:\Perfiles\plantilla.V6\* /reset /t /q                    # que todo herede esos permisos
   icacls "C:\Perfiles\C01_$X.V6" /setowner "TUNOMBRE\C01_$X" /t /q   # devolvemos el perfil a su dueño
   Set-ADUser C02_$X -ProfilePath \\SRV-tunombre\Perfiles\plantilla

(``*S-1-5-11`` son los **Usuarios autentificados** y ``*S-1-5-18`` es SYSTEM; con el SID no depende del idioma.)

Las subclaves que regedit no puede cambiar (paso 7 del visor), con el subárbol cargado como **perfilobligatorio**:

.. code-block:: powershell

   # Activa el privilegio de tomar posesión (SeTakeOwnershipPrivilege = 9)
   Add-Type -TypeDefinition 'using System.Runtime.InteropServices;public class P{[DllImport("ntdll.dll")]public static extern int RtlAdjustPrivilege(int p,bool e,bool t,out bool o);}'
   $o=$false; [P]::RtlAdjustPrivilege(9,$true,$false,[ref]$o) | Out-Null
   $adm=New-Object Security.Principal.SecurityIdentifier "S-1-5-32-544"   # Administradores
   $regla=New-Object Security.AccessControl.RegistryAccessRule("TUNOMBRE\Contratistas","FullControl","ContainerInherit","None","Allow")
   # Subclaves en las que no está Contratistas
   $k=gci Registry::HKEY_USERS\perfilobligatorio -Recurse -EA 0 | ? { try { -not ((Get-Acl $_.PSPath).Access.IdentityReference -match "Contratistas") } catch { $true } }
   foreach($x in $k){
     $s=$x.Name.Substring(11)                                             # quita "HKEY_USERS\"
     $r=[Microsoft.Win32.Registry]::Users.OpenSubKey($s,"ReadWriteSubTree","TakeOwnership")
     $a=$r.GetAccessControl("None"); $a.SetOwner($adm); $r.SetAccessControl($a); $r.Close()
     $r=[Microsoft.Win32.Registry]::Users.OpenSubKey($s,"ReadWriteSubTree","ChangePermissions")
     $a=$r.GetAccessControl(); $a.AddAccessRule($regla); $r.SetAccessControl($a); $r.Close()
     $s
   }

La GPO del último paso con PowerShell:

.. code-block:: powershell

   New-GPO -Name "Perfiles tunombre" | New-GPLink -Target "DC=tunombre,DC=empresa,DC=local"
   Set-GPRegistryValue -Name "Perfiles tunombre" -Key "HKLM\Software\Policies\Microsoft\Windows\System" -ValueName DeleteRoamingCache -Type DWord -Value 1

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rednat_po1.png
         :alt: Paso 1: copiar y permisos

      **Paso 1:** Con el primer bloque de PowerShell: toma de posesión, copia a **plantilla.V6** y permisos de lectura para **Usuarios autentificados**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_po2.png
         :alt: Paso 2: Cargar subárbol

      **Paso 2:** Abre ``regedit``, selecciona **HKEY_USERS** y pulsa **Archivo/Cargar subárbol…**. Elige ``C:\Perfiles\plantilla.V6\NTUSER.DAT`` (es un archivo oculto: escribe la ruta en **Nombre**).

   .. container:: paso

      .. image:: imagenes/ad_rednat_po3.png
         :alt: Paso 3: nombre de clave

      **Paso 3:** Ponle de nombre **perfilobligatorio**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_po4.png
         :alt: Paso 4: subárbol cargado

      **Paso 4:** El subárbol aparece dentro de HKEY_USERS. Botón derecho sobre él / **Permisos…**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_po5.png
         :alt: Paso 5: Contratistas Control total

      **Paso 5:** **Agregar…** el grupo **Contratistas** y márcale **Control total**.

   .. container:: paso

      .. image:: imagenes/ad_rednat_po6.png
         :alt: Paso 6: reemplazar en las subclaves

      **Paso 6:** Pulsa **Opciones avanzadas**, marca **Reemplazar todas las entradas de permisos de objetos secundarios por entradas de permisos heredables de este objeto** y acepta. Saldrá el aviso «no pudo establecer la seguridad de… alguna de sus subclaves». **Sin este paso el usuario no puede leer su registro y la sesión se cierra nada más entrar.**

   .. container:: paso

      .. image:: imagenes/ad_rednat_po6c.png
         :alt: Paso 7: subclaves protegidas

      **Paso 7:** Las subclaves del aviso (unas 8: notificaciones de Windows y alguna más) no dejan cambiar sus permisos ni al administrador, y con ellas el Explorador se cierra al iniciar sesión (escritorio vacío). Con el subárbol todavía cargado, ejecuta el segundo bloque de PowerShell: toma posesión de ellas y les da Control total a Contratistas.

   .. container:: paso

      .. image:: imagenes/ad_rednat_po7.png
         :alt: Paso 8: Descargar subárbol

      **Paso 8:** Con **perfilobligatorio** seleccionado, **Archivo/Descargar subárbol…** (si dice que está en uso, cierra la ventana de PowerShell del paso anterior).

   .. container:: paso

      .. image:: imagenes/ad_rednat_po8.png
         :alt: Paso 9: NTUSER.MAN

      **Paso 9:** Renombra ``NTUSER.DAT`` a ``NTUSER.MAN`` y borra los ``NTUSER.DAT.LOG*`` y ``NTUSER.DAT{…}`` que ha creado regedit al cargar el subárbol.

   .. container:: paso

      .. image:: imagenes/ad_rednat_po6d.png
         :alt: Paso 10: GPO eliminar caché

      **Paso 10:** Con perfiles obligatorios hay que borrar la copia local del perfil al cerrar sesión; si no, a partir del segundo inicio el Explorador vuelve a cerrarse. Crea una GPO vinculada al dominio con **Configuración del equipo/Directivas/Plantillas administrativas/Sistema/Perfiles de usuario/Eliminar copias en caché de perfiles móviles** = **Habilitada** (o con el tercer bloque de PowerShell). En el cliente, ``gpupdate /force`` y reinicia.

   .. container:: paso

      .. image:: imagenes/ad_rednat_po9.png
         :alt: Paso 11: creo una carpeta

      **Paso 11:** Inicia sesión en un cliente con **C02_tunombre**: tiene el escritorio de la plantilla (fondo y carpeta **creado_en_WC1** de C01). Crea una carpeta, por ejemplo **no_se_guarda**, y cierra sesión.

   .. container:: paso

      .. image:: imagenes/ad_rednat_po10.png
         :alt: Paso 12: la carpeta no está

      **Paso 12:** Vuelve a iniciar sesión con C02_tunombre: la carpeta **no_se_guarda** ya no está, el perfil vuelve a ser el de la plantilla.

.. raw:: html

   <details class="entrega" id="entrega-perfil-obligatorio"><summary>Entrega: Ejercicio AD: Perfil obligatorio</summary>

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/ad_rednat_entrega_obligatorio.png
   :scale: 50%

Tiene que verse la carpeta **C:\\Perfiles** con las carpetas de perfil y, en las propiedades del usuario, pestaña **Perfil**, la ruta al perfil obligatorio ``\\SRV-tunombre\Perfiles\plantilla``.

.. raw:: html

   </details>

Impresora en red
----------------

Vamos a compartir una impresora en el servidor para que la usen los clientes del dominio. Como no tenemos una impresora real, crearemos una impresora que, en vez de imprimir en papel, guarda lo impreso en un fichero del servidor.

Las impresoras virtuales actuales, como PDF24 o Microsoft Print to PDF, no se pueden compartir (en la pestaña **Compartir** pone «Este tipo de impresora no se puede compartir»). Por eso usamos un controlador PostScript genérico con un puerto local que es un fichero.

1. Agrega el rol **Servidor de impresión**:

   * En **Administrador del servidor/Administrar/Agregar roles y características**, selecciona **Servicios de impresión y documentos** y, en servicios de rol, **Servidor de impresión**.
   * Haz clic en Siguiente hasta llegar a **Listo para instalar** y pulsa **Instalar**.

#. Crea la carpeta ``C:\Impresora`` y agrega y comparte la impresora como en el visor.

Con PowerShell:

.. code-block:: powershell

   Install-WindowsFeature Print-Server -IncludeManagementTools
   mkdir C:\Impresora
   Add-PrinterPort -Name "C:\Impresora\salida.ps"
   Add-PrinterDriver -Name "Microsoft PS Class Driver"
   Add-Printer -Name Impresora_tunombre -DriverName "Microsoft PS Class Driver" -PortName "C:\Impresora\salida.ps" -Shared -ShareName Impresora_tunombre -Location Aula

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

   <details class="entrega" id="entrega-impresora-en-red"><summary>Entrega: Ejercicio AD: Impresora en red</summary>

Manda a imprimir una página de prueba desde el cliente y sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/ad_rednat_entrega_impresora.png
   :scale: 50%

Tiene que verse:

* En el servidor, la cola de **Impresora_tunombre** con el trabajo enviado por el usuario del dominio.
* En el cliente, la cola de **Impresora_tunombre en SRV-tunombre** con el mismo trabajo.

.. raw:: html

   </details>

Si quieres unir también un cliente Ubuntu a este dominio, sigue los pasos del apartado :ref:`Unir un cliente Ubuntu al dominio` del caso básico, con una tarjeta en la red interna (por ejemplo 172.16.0.20/16, o por DHCP) y cambiando tunombre.local por tunombre.empresa.local.

.. rubric:: Notas

.. [#redNat] Configuración de la red NAT en VirtualBox (**Herramientas/Red/Redes NAT**). La imagen es la del :ref:`Caso práctico: clúster Ubuntu Server con NAT y red interna`, con la regla del SSH; aquí añadimos la del Escritorio remoto.

 .. image:: ../GNULinux/imagenes/redNAT.png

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
   details.entrega{border:1px solid #ddd;border-left:4px solid #2a7ab0;border-radius:6px;margin:1em 0;padding:.3em 1em}
   details.entrega>summary{cursor:pointer;padding:.2em 0;font-weight:bold;color:#2a7ab0}
   details.entrega[open]>summary{border-bottom:1px solid #ddd;margin-bottom:.8em}
   </style>
   <script>
   function abrirEntrega(){var e=location.hash&&document.getElementById(decodeURIComponent(location.hash.slice(1)));if(e&&e.tagName==='DETAILS'){e.open=true;e.scrollIntoView();}}
   window.addEventListener('hashchange',abrirEntrega);document.addEventListener('DOMContentLoaded',abrirEntrega);
   </script>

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
