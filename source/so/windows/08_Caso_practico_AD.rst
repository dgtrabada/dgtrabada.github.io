**********************************
Casos prácticos : Active Directory
**********************************

En este caso práctico vamos a montar el dominio **tunombre.local** con un controlador de dominio (**SRV-tunombre**), un cliente Windows 11 y un cliente Ubuntu. Antes de empezar repasa la teoría de :doc:`07_AD_DS`.

Al final de cada apartado tienes desplegada la **entrega** que tienes que subir al curso. Las imágenes de ejemplo de las entregas pueden ser de una versión anterior del caso (Windows Server 2022 y otros nombres de equipo): fíjate en lo que dice el texto de cada entrega.

Crea los siguientes clones enlazados, con el adaptador conectado a la **Red NAT** de VirtualBox (``NatNetwork``, 10.0.2.0/24):

* Clon enlazado 1 de :ref:`Windows Server 2025 <Caso práctico: Windows Server 2025>` llamado **SRV-tunombre** con IP 10.0.2.10/24, puerta de enlace 10.0.2.1 y DNS 8.8.8.8
* Clon enlazado 2 de :ref:`Windows 11 <Caso práctico: Windows 11>` llamado **WC1-tunombre** con IP 10.0.2.11/24, puerta de enlace 10.0.2.1 y DNS 10.0.2.10 (el servidor)
* Clon enlazado 3 de **MV Ubuntu 26.04** llamado **ubuntu01** con IP 10.0.2.20/24, puerta de enlace 10.0.2.1 y DNS 10.0.2.10 (lo usaremos en el último apartado)

El servidor debe tener **IP fija**: va a ser el controlador de dominio y el DNS de la red, y los clientes lo tienen que localizar siempre en la misma dirección.

Puedes ver la configuración en el siguiente `vídeo <https://mediateca.educa.madrid.org/video/v7q1diqc4c9ldsg6>`_ (está grabado con adaptador puente y Windows Server 2022, pero los pasos son los mismos).

Instalación y configuración de Active Directory y DNS
-----------------------------------------------------

* En **SRV-tunombre** vamos a **Administrador del servidor/Panel/Agregar roles y características/Instalación basada en características o en roles** Seleccionar un servidor del grupo de servidores, escoger **SRV-tunombre/Marcar la casilla Servicios de dominio de Active Directory**


Creación de un dominio
----------------------

* Partiendo de la ventana Resultados de la instalación de Active Directory, pulsar en Promover este servidor a controlador de dominio. (Si se había cerrado la ventana anterior es posible acceder a ella pulsando en el icono de advertencia de la barra de herramientas del Administrador del servidor)

  .. image:: imagenes/WS_promoverservidorCD.png

* De momento, el servidor SRV-tunombre no pertenece a ningún dominio. Tampoco existe un bosque al que agregar un nuevo dominio. Por lo tanto, el primer paso para formar el dominio **tunombre.local** es crear un nuevo bosque. Para ello seleccionar la opción **Agregar un nuevo bosque**. Tras escribir el nombre del dominio: tunombre.local, pulsar Siguiente. En capacidades del controlador del dominio, el Servidor de Sistema de nombres de dominio (DNS) y el Catálogo global (GC) deben estar marcados. Como contraseña de **restauración de servicios de directorio (DSRM)** [#DSRM]_ pondremos @lumn0

Verificar el nombre NetBIOS [#NetBIOS]_ TUNOMBRE y pulsar Siguiente

.. note::

   En **Opciones de DNS** y en **Comprobación de requisitos previos** aparece la advertencia "No se puede crear una delegación para este servidor DNS…". Es normal: tunombre.local es un bosque nuevo y no hay ninguna zona superior (de la que seamos dueños) en la que delegar. Deja sin marcar **Crear delegación DNS** y continúa. Otra advertencia habitual es la de los algoritmos criptográficos compatibles con Windows NT 4.0; también es normal.

Si todo ha sido configurado correctamente, hacer clic en Instalar. El servidor se reiniciará.

Cuando se reinicie:

* Comprueba que el DNS de la tarjeta del servidor es ahora él mismo (127.0.0.1): el servidor es el DNS del dominio. Si no resolviera nombres de internet, en **Administrador del servidor/Herramientas/DNS**, botón derecho del ratón sobre **SRV-TUNOMBRE/Propiedades/Reenviadores**, añade 8.8.8.8.
* Abre **Administrador del servidor/Herramientas/DNS**, expande **SRV-TUNOMBRE/Zonas de búsqueda directa** y mira la zona **tunombre.local**: el asistente la ha creado integrada en Active Directory, con las carpetas **_msdcs**, **_sites**, **_tcp** y **_udp**, donde están los registros SRV con los que los clientes encuentran al controlador de dominio.
* En **tunombre.local/Propiedades/General**, la lista **Actualizaciones dinámicas** está en **Solo con seguridad**: los equipos del dominio podrán registrar su nombre en el DNS ellos mismos (lo comprobaremos al unir WC1-tunombre), pero solo después de identificarse como miembros del dominio. La opción **Sin seguridad y con seguridad** dejaría a cualquier equipo de la red crear o cambiar nombres en nuestro DNS, así que la dejamos como está.

.. raw:: html

   <details class="entrega" id="entrega-ad-y-dns"><summary>Entrega: Ejercicio AD: AD y DNS</summary>

Sube el **pantallazo**\ :sup:`1` con las propiedades de la zona tunombre.local, como este:

.. image:: imagenes/AD_entrega_dns_1.jpg

Tiene que verse:

* La zona **tunombre.local** con sus carpetas _msdcs, _sites, _tcp y _udp.
* **Tipo**: Integrado en Active Directory.
* **Actualizaciones dinámicas**: Solo con seguridad (la imagen es de cuando se cambiaba a Sin seguridad y con seguridad).

Sube el **pantallazo**\ :sup:`2` con la salida del comando ``sconfig``, como este:

.. image:: imagenes/AD_entrega_dns_2.jpg

Tiene que verse el dominio **tunombre.local** y el nombre de equipo **SRV-TUNOMBRE**.

.. raw:: html

   </details>

Unidades Organizativas, usuarios y grupos
-----------------------------------------

La estructura lógica de Windows Server se basa en la utilización de dominios y unidades organizativas. En un dominio se puede crear una jerarquía de unidades organizativas, las cuales pueden contener usuarios, grupos, equipos, impresoras y carpetas compartidas, además de otras unidades organizativas.

Para crear las unidades organizativas, en **Administrador del servidor/Herramientas/Usuarios y equipos de Active Directory**, dentro del dominio **tunombre.local** crea las unidades organizativas **Usuarios** y **Grupos** (clic con el botón derecho del ratón -> Nuevo -> Unidad Organizativa)

.. image:: imagenes/WS_UO.png

Dentro de la UO Grupos, crea los grupos de seguridad de ámbito global **A** y **B**

Dentro de la UO Usuarios, crea los usuarios:

* tunombreA1

  * Nombre completo: tunombreA1 tuapellidoA1.
  * Contraseña @lumn0A1
  * Nombre de inicio de sesión del usuario: tunombreA1@tunombre.local
  * La contraseña nunca expira
  * Hazle miembro del grupo A

* tunombreA2

  * Nombre completo: tunombreA2 tuapellidoA2
  * Contraseña @lumn0A2
  * Nombre de inicio de sesión del usuario: tunombreA2@tunombre.local
  * La contraseña nunca expira
  * Hazle miembro del grupo A

* tunombreB1

  * Nombre completo: tunombreB1 tuapellidoB1.
  * Contraseña @lumn0B1
  * Nombre de inicio de sesión del usuario: tunombreB1@tunombre.local
  * La contraseña nunca expira
  * Hazle miembro del grupo B

* tunombreB2

  * Nombre completo: tunombreB2 tuapellidoB2
  * Contraseña @lumn0B2
  * Nombre de inicio de sesión del usuario: tunombreB2@tunombre.local
  * La contraseña nunca expira
  * Hazle miembro del grupo B

.. raw:: html

   <details class="entrega" id="entrega-uo-usuarios-y-grupos"><summary>Entrega: Ejercicio AD: UO, usuarios y grupos</summary>

Sube el **pantallazo**\ :sup:`1` con los usuarios de la UO Usuarios, como este:

.. image:: imagenes/AD_entrega_uo_1.jpg

Tiene que verse el dominio **tunombre.local**, las UO **Usuarios** y **Grupos**, y dentro de Usuarios los cuatro usuarios con tu nombre y tu apellido.

Sube el **pantallazo**\ :sup:`2` con los miembros del grupo A, como este:

.. image:: imagenes/AD_entrega_uo_2.png

Tiene que verse la UO **Grupos** con los grupos **A** y **B**, y en las propiedades de A, pestaña **Miembros**, los usuarios tunombreA1 y tunombreA2.

.. raw:: html

   </details>

Unir un equipo al dominio
-------------------------

Vamos a unir **WC1-tunombre** al dominio tunombre.local, para ello:

1. Cambiamos el nombre de la máquina a **WC1-tunombre**.

#. Ponemos como servidor DNS la IP de **SRV-tunombre** (10.0.2.10): es el requisito imprescindible, porque el cliente localiza el controlador de dominio preguntando a ese DNS.

#. Haz clic derecho en el botón "Inicio" y selecciona "Sistema > Información" en el menú desplegable.

#. En la ventana de "Sistema", haz clic en "Configuración avanzada del sistema" en el panel izquierdo.

#. Se abrirá la ventana de "Propiedades del sistema". Haz clic en la pestaña "Nombre de equipo" y luego en el botón "Cambiar".

#. En la siguiente ventana, verás la opción "Miembro de". Asegúrate de seleccionar la opción "Dominio" en lugar de "Grupo de trabajo".

#. Ingresa un nombre del dominio **tunombre.local**

   .. image:: imagenes/quitar_dominio.png


#. Al aceptar te pedirá las credenciales de un usuario del dominio con permisos para unir equipos (por ejemplo **Administrador**).

#. Haz clic en "OK" para guardar los cambios. Es posible que se te solicite reiniciar el equipo para aplicar los nuevos ajustes.

#. Para comprobarlo, en la pantalla de inicio de sesión elige "Otro usuario" y entra con una cuenta del dominio, por ejemplo **tunombreA1@tunombre.local** (también vale **TUNOMBRE\\tunombreA1**). En el servidor, el equipo aparecerá en el contenedor **Computers** de *Usuarios y equipos de Active Directory*.

#. Al unirse al dominio, el cliente ha registrado su nombre en el DNS él mismo (actualización dinámica segura). En el servidor, en **Administrador del servidor/Herramientas/DNS**, abre la zona **tunombre.local** (pulsa F5 para actualizar): tiene que aparecer el registro **WC1-tunombre** con la IP 10.0.2.11. Compruébalo también desde PowerShell en el servidor:

   .. code-block:: powershell

     nslookup wc1-tunombre
     Resolve-DnsName wc1-tunombre.tunombre.local

   (Un ``ping`` a WC1-tunombre seguramente no responda: el firewall de Windows 11 bloquea el ping entrante. Lo importante es que el nombre se resuelve.)

.. raw:: html

   <details class="entrega" id="entrega-unir-equipo-al-dominio"><summary>Entrega: Ejercicio AD: Unir equipo al Dominio</summary>

Sube el **pantallazo**\ :sup:`1`, en el que se vean las dos máquinas virtuales, como este:

.. image:: imagenes/AD_entrega_unir.png

Tiene que verse:

* En el cliente, con la sesión iniciada con **tunombreA1**, la salida de ``ipconfig`` (10.0.2.11) y de ``hostname`` (WC1-tunombre).
* En el servidor, en *Usuarios y equipos de Active Directory*, el equipo **WC1-TUNOMBRE** dentro de **Computers**.

Sube el **pantallazo**\ :sup:`2` (todavía no hay imagen de ejemplo) en el que se vea, en el servidor, la zona **tunombre.local** de la consola DNS con el registro de **WC1-tunombre** y la salida de ``nslookup wc1-tunombre``.

.. raw:: html

   </details>

Quitar el equipo del dominio
----------------------------

1. Accede al equipo con una cuenta de administrador local.

#. Haz clic derecho en el botón "Inicio" y selecciona "Sistema" en el menú desplegable.

#. En la ventana de "Sistema", haz clic en "Configuración avanzada del sistema" en el panel izquierdo.

#. Se abrirá la ventana de "Propiedades del sistema". Haz clic en la pestaña "Nombre de equipo" y luego en el botón "Cambiar".

#. En la siguiente ventana, verás la opción "Miembro de". Asegúrate de seleccionar la opción "Grupo de trabajo" en lugar de "Dominio".

#. Ingresa un nombre de grupo de trabajo para el equipo. Por defecto, el grupo de trabajo suele ser "WORKGROUP", pero puedes ingresar un nombre diferente si lo deseas.

#. Haz clic en "OK" para guardar los cambios. Es posible que se te solicite reiniciar el equipo para aplicar los nuevos ajustes.

#. En el servidor **Administrador del servidor/Herramientas/Usuarios y equipos de Active Directory**

#. Selecciona **tunombre.local**, y elimina del contenedor **Computers** las cuentas de los equipos que has sacado del dominio (quitar el equipo del dominio no borra su cuenta en el servidor).

Las carpetas compartidas, la instalación de programas por GPO y el resto de la administración del dominio los veremos en el :doc:`08_Caso_practico_AD_rednat`.

Unir un cliente Ubuntu al dominio
---------------------------------

Un cliente GNU/Linux también puede formar parte del dominio y validar a sus usuarios contra Active Directory. Para ello utilizaremos **realmd** (une la máquina al dominio), **SSSD** (consulta los usuarios y grupos del dominio) y **Kerberos** (autenticación).

Puedes ver la configuración en el siguiente `vídeo <https://mediateca.educa.madrid.org/video/rc3ogoh99gwnkmbh>`_

* Comprueba que **ubuntu01** tiene la IP 10.0.2.20/24 con puerta de enlace 10.0.2.1 y DNS 10.0.2.10 (en **Configuración/Red**), y que su nombre es ubuntu01 (``sudo hostnamectl set-hostname ubuntu01``).

* Añade el servidor en ``/etc/hosts``:

  .. code-block:: bash

    10.0.2.10  srv-tunombre.tunombre.local  srv-tunombre

  .. note::

     En Ubuntu los nombres que terminan en **.local** se buscan primero por **mDNS** (Avahi, la resolución de nombres sin servidor de las redes domésticas) y no en el DNS, así que el nombre del controlador de dominio puede no resolverse aunque el DNS sea el servidor. Ponerlo en ``/etc/hosts``, que se consulta antes, lo evita. Por esto Microsoft desaconseja usar ``.local`` en los dominios reales: lo habitual es un subdominio de un dominio propio (por ejemplo ``ad.empresa.es``) o ``.internal``, reservado para redes privadas.

* Sincroniza la hora de los dos ordenadores: Kerberos rechaza la autenticación si los relojes difieren más de unos minutos.

Instala los paquetes necesarios:

.. code-block:: bash

  apt install sssd-ad sssd-tools realmd adcli

  apt install krb5-user
  #Reino predeterminado de la versión 5 de Kerberos:
  Reino de Kerberos: TUNOMBRE.LOCAL
  Servidores : srv-tunombre.tunombre.local
  Servidor administrativo: srv-tunombre.tunombre.local

Deshabilitamos la resolución inversa de DNS (rdns = false) en ``/etc/krb5.conf``:

.. code-block:: bash

  head -3  /etc/krb5.conf
  [libdefaults]
        default_realm = TUNOMBRE.LOCAL
        rdns = false

Añadimos nuestro Ubuntu al dominio:

.. code-block:: bash

  sudo realm join --user=Administrador -v tunombre.local
  realm list   # comprobamos que estamos en el dominio

Para que se cree el home de forma automática cuando el usuario inicia sesión (marcar la opción *Create home directory on login*):

.. code-block:: bash

  pam-auth-update

En el servidor, el equipo **UBUNTU01** aparecerá en el contenedor **Computers** de *Usuarios y equipos de Active Directory*.

Para entrar con un usuario del dominio, en la pantalla de inicio selecciona "¿No está en la lista?" y escribe el usuario con el dominio, por ejemplo **tunombreA1@tunombre.local**. También puedes conectarte por ssh desde otra máquina (``ssh 'tunombrea1@tunombre.local'@10.0.2.20``).

Ayuda: usa ``kinit Administrador@TUNOMBRE.LOCAL`` para comprobar que Kerberos funciona y ``id tunombreA1@tunombre.local`` para comprobar que el cliente ve los usuarios del dominio. Puedes verificar la configuración DNS en ``/etc/resolv.conf``.

.. raw:: html

   <details class="entrega" id="entrega-unir-un-cliente-ubuntu-al-dominio"><summary>Entrega: Ejercicio: Unir un cliente Ubuntu al dominio Windows Server</summary>

Sube el **pantallazo**\ :sup:`1` de *Usuarios y equipos de Active Directory*, como este:

.. image:: imagenes/ubuntuADSRV.png

Tiene que verse el equipo **UBUNTU01** dentro de **Computers**.

Sube el **pantallazo**\ :sup:`2` del escritorio de Ubuntu con la sesión iniciada con un usuario del dominio, como este:

.. image:: imagenes/ubuntuAD.png
    :scale: 50%

Sube el **pantallazo**\ :sup:`3` de una conexión por ssh con un usuario del dominio, como este:

.. image:: imagenes/ubuntuADssh.png
    :scale: 50%

.. raw:: html

   </details>

.. rubric:: Footnotes

.. [#NetBIOS] NetBIOS (Sistema Básico de Entrada/Salida de Red) es un protocolo de red desarrollado originalmente por IBM en los años 80. Es un protocolo de capa de aplicación que permite la comunicación entre dispositivos en una red local (LAN). Aunque es una tecnología más antigua, todavía se encuentra en uso en algunas redes, especialmente en entornos heredados y redes locales más pequeñas. Las características importantes de NetBIOS:

 * Identificación de nombres de red: NetBIOS proporciona un método para que los dispositivos en una red local se identifiquen entre sí mediante nombres de red. Estos nombres NetBIOS son de hasta 15 caracteres alfanuméricos y se utilizan para identificar recursos de red como impresoras, carpetas compartidas y otros dispositivos.

 * Resolución de nombres: NetBIOS también incluye un servicio de resolución de nombres que permite a los dispositivos de la red traducir nombres de recursos NetBIOS en direcciones IP que puedan ser utilizadas para la comunicación en la red.

 * Sesiones NetBIOS: NetBIOS permite establecer sesiones entre dispositivos en la red para la transferencia de datos. Estas sesiones pueden ser utilizadas para la comunicación entre aplicaciones en diferentes dispositivos.

 * Datagramas NetBIOS: Además de las sesiones, NetBIOS también admite la comunicación de datagramas, que son mensajes de longitud fija que pueden ser enviados a todos los dispositivos en la red o a dispositivos específicos.

 * Puertos NetBIOS: NetBIOS utiliza el puerto TCP/UDP 137 para la resolución de nombres, el puerto TCP 139 para las sesiones NetBIOS y el puerto UDP 138 para datagramas NetBIOS.

.. [#DSRM] La contraseña de **DSRM** (*Directory Services Restore Mode*, modo de restauración de servicios de directorio) es la del administrador local que se utiliza para arrancar el controlador de dominio en modo de recuperación cuando Active Directory no está disponible. No es la contraseña del administrador del dominio.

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
