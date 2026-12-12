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

Instalación y configuración de Active Directory y DNS
-----------------------------------------------------

Puedes ver la instalación de Active Directory y la creación del dominio en el siguiente `vídeo <https://mediateca.educa.madrid.org/video/wwsk6ic84fyqa2iz>`__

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
* En la misma consola, clic con el botón derecho del ratón sobre la zona **tunombre.local**, dentro de **Zonas de búsqueda directa** (no sobre las carpetas que tiene dentro) → **Propiedades**: en la pestaña **General**, asegúrate de que la lista **Actualizaciones dinámicas** está en **Solo con seguridad**.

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

Puedes ver cómo se crean las unidades organizativas, los usuarios y los grupos en el siguiente `vídeo <https://mediateca.educa.madrid.org/video/ouk6j8emy9zoq1x9>`__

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

.. image:: imagenes/AD_entrega_uo_1.png

Tiene que verse el dominio **tunombre.local**, las UO **Usuarios** y **Grupos**, y dentro de Usuarios los cuatro usuarios con tu nombre y tu apellido.

Sube el **pantallazo**\ :sup:`2` con los miembros del grupo A, como este:

.. image:: imagenes/AD_entrega_uo_2.png

Tiene que verse la UO **Grupos** con los grupos **A** y **B**, y en las propiedades de A, pestaña **Miembros**, los usuarios tunombreA1 y tunombreA2.

.. raw:: html

   </details>

Unir un equipo al dominio
-------------------------

Puedes ver cómo se une un equipo al dominio en el siguiente `vídeo <https://mediateca.educa.madrid.org/video/trzsz9sxr4xexhh4>`__

Vamos a unir **WC1-tunombre** al dominio tunombre.local, para ello:

1. Cambiamos el nombre de la máquina a **WC1-tunombre**.

#. Ponemos como servidor DNS la IP de **SRV-tunombre** (10.0.2.10): es el requisito imprescindible, porque el cliente localiza el controlador de dominio preguntando a ese DNS.

#. En **Configuración/Sistema/Información**, pulsa el enlace **Dominio o grupo de trabajo** (no el botón *Cambiar el nombre de este equipo*, que solo cambia el nombre). Se abre la pestaña **Nombre de equipo** de *Propiedades del sistema*: pulsa **Cambiar...** y, en **Miembro de**, marca **Dominio** en lugar de Grupo de trabajo y escribe el nombre del dominio **tunombre.local**. En la imagen tienes los pasos numerados del 1 al 4:

   .. image:: imagenes/unir_dominio_pasos.png


#. Al aceptar te pedirá las credenciales de un usuario del dominio con permisos para unir equipos (por ejemplo **Administrador**). Después reinicia el equipo.

#. Para comprobarlo, en la pantalla de inicio de sesión elige "Otro usuario" y entra con una cuenta del dominio, por ejemplo **tunombreA1@tunombre.local** (también vale **TUNOMBRE\\tunombreA1**). En el servidor, el equipo aparecerá en el contenedor **Computers** de *Usuarios y equipos de Active Directory*. Además, al unirse al dominio el cliente ha registrado su nombre en el DNS él mismo (actualización dinámica segura): en **Administrador del servidor/Herramientas/DNS**, en la zona **tunombre.local** (pulsa F5 para actualizar), tiene que aparecer el registro **WC1-tunombre** con la IP 10.0.2.11. Compruébalo también desde PowerShell en el servidor:

   .. code-block:: powershell

     nslookup wc1-tunombre
     Resolve-DnsName wc1-tunombre.tunombre.local

   .. image:: imagenes/unir_dominio_comprobar.png

.. raw:: html

   <details class="entrega" id="entrega-unir-equipo-al-dominio"><summary>Entrega: Ejercicio AD: Unir equipo al Dominio</summary>

Sube el **pantallazo**\ :sup:`1` del servidor, como el que se ve arriba en el punto 5.

Tiene que verse:

* La salida de ``nslookup wc1-tunombre`` y de ``Resolve-DnsName wc1-tunombre.tunombre.local`` con la IP 10.0.2.11.
* En *Usuarios y equipos de Active Directory*, el equipo **WC1-TUNOMBRE** dentro de **Computers**.

.. raw:: html

   </details>

Quitar el equipo del dominio
----------------------------

Puedes ver cómo se saca un equipo del dominio y se vuelve a meter en el siguiente `vídeo <https://mediateca.educa.madrid.org/video/k1eqdns24fe4d8s3>`__

1. Accede a **WC1-tunombre**. Hay dos formas:

   * Con un usuario del dominio (por ejemplo **tunombreA1**): al hacer el cambio, Windows te pedirá las credenciales de un administrador para hacerte administrador en ese momento: puedes poner las del administrador local (**WC1-tunombre\\tunombre**) o las del administrador del dominio (**TUNOMBRE\\Administrador**).
   * Directamente con la cuenta de administrador local: en la pantalla de inicio de sesión elige "Otro usuario" y escribe **WC1-tunombre\\tunombre**. El nombre del equipo delante de la barra indica que es una cuenta local del equipo y no del dominio (también vale **.\\tunombre**).

#. Igual que al unirlo: en **Configuración/Sistema/Información**, pulsa el enlace **Dominio o grupo de trabajo**, luego **Cambiar...** y, en **Miembro de**, marca **Grupo de trabajo** en lugar de Dominio y escribe **WORKGROUP**.

   .. image:: imagenes/quitar_dominio_grupo_trabajo.png

#. Te pedirá las credenciales de un usuario del dominio con permisos (por ejemplo **Administrador**). Después reinicia el equipo.

#. En el servidor **Administrador del servidor/Herramientas/Usuarios y equipos de Active Directory**

#. Selecciona **tunombre.local**, y elimina del contenedor **Computers** las cuentas de los equipos que has sacado del dominio (quitar el equipo del dominio no borra su cuenta en el servidor).

#. En **Administrador del servidor/Herramientas/DNS**, en la zona **tunombre.local**, borra también el registro **WC1-tunombre**: pertenece a la cuenta antigua, y la nueva podría no poder actualizarlo.

Para volver a unir el equipo con el **mismo nombre** no hace falta cambiárselo: basta con haber borrado la cuenta de **Computers** y el registro DNS, y unirlo otra vez como en :ref:`Unir un equipo al dominio` con **TUNOMBRE\\Administrador**.

Vuelve a unir **WC1-tunombre** al dominio con el mismo nombre. Para comprobar que has sacado el equipo y lo has vuelto a meter, Windows apunta cada salida y entrada del dominio, con fecha y hora, en ``C:\Windows\debug\NetSetup.LOG``. En **WC1-tunombre**, con la sesión de **tunombreA1** y PowerShell como administrador:

.. code-block:: powershell

  whoami
  Select-String C:\Windows\debug\NetSetup.LOG -Pattern "(NetpUnJoinDomain|NetpDoDomainJoin): status"

Cada línea es el resultado de una operación: **NetpUnJoinDomain** es una salida del dominio y **NetpDoDomainJoin** una entrada; **status: 0x0** significa que salió bien. Al volver a unir el equipo puede aparecer antes un **status: 0x534**: Windows busca primero la cuenta antigua del equipo y, como la has borrado, la crea de nuevo; no es un error si la siguiente línea es **0x0**.

Y en **SRV-tunombre** (como la cuenta antigua se borró, ``whenCreated`` es la fecha de la segunda unión):

.. code-block:: powershell

  Get-ADComputer WC1-tunombre -Properties whenCreated | Select-Object Name, whenCreated

.. raw:: html

   <details class="entrega" id="entrega-quitar-el-equipo-del-dominio"><summary>Entrega: Ejercicio AD: Quitar el equipo del dominio</summary>

Sube el **pantallazo**\ :sup:`1` (todavía no hay imagen de ejemplo) en el que se vean las dos máquinas virtuales con la salida de los comandos anteriores.

Tiene que verse:

* En **WC1-tunombre**, ``whoami`` con el usuario **tunombre\\tunombrea1** y las líneas de ``NetSetup.LOG``: una de **NetpUnJoinDomain** (la salida del dominio) y, después, una de **NetpDoDomainJoin** (la vuelta a entrar), las dos con **status: 0x0** y sus fechas.
* En **SRV-tunombre**, ``Get-ADComputer`` con **WC1-TUNOMBRE** y su fecha **whenCreated**, posterior a la salida del dominio.

.. raw:: html

   </details>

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

Relación de confianza con otro dominio
--------------------------------------

Hasta ahora solo tenemos un dominio. Vamos a montar un segundo dominio, **tuapellido.local**, en otro servidor y a unir los dos con una **relación de confianza**: así un usuario de tuapellido.local podrá iniciar sesión en **WC1-tunombre**, que es un equipo de tunombre.local. Para este apartado solo necesitas encendidos **SRV-tunombre**, **SRV-tuapellido** y **WC1-tunombre** (ubuntu01 puede estar apagado).

Segundo servidor: tuapellido.local
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

* Crea un clon enlazado de :ref:`Windows Server 2025 <Caso práctico: Windows Server 2025>` llamado **SRV-tuapellido**, conectado a la misma **Red NAT**, con IP 10.0.2.30/24, puerta de enlace 10.0.2.1 y DNS 8.8.8.8.
* Instala el rol **Servicios de dominio de Active Directory** y promuévelo a controlador de dominio igual que hiciste con SRV-tunombre (ver el apartado **Creación de un dominio** de este caso), pero con **Agregar un nuevo bosque** llamado **tuapellido.local** (nombre NetBIOS **TUAPELLIDO**).
* Cuando se reinicie, en **Usuarios y equipos de Active Directory** crea en **Users** el usuario **tuapellido1** con contraseña @lumn0T1 (la contraseña nunca expira).

Comprueba en los dos servidores que tienen la misma hora (``Get-Date``): la confianza usa **Kerberos**, que rechaza la autenticación si los relojes difieren más de 5 minutos.

Reenviadores condicionales
~~~~~~~~~~~~~~~~~~~~~~~~~~

Para crear la confianza, cada servidor tiene que encontrar al otro dominio **por su nombre**, y ahora no puede: SRV-tunombre es el DNS de tunombre.local y no sabe nada de tuapellido.local (y al revés). Compruébalo en SRV-tunombre:

.. code-block:: powershell

  nslookup tuapellido.local    # falla: no existe el dominio

La solución es un **reenviador condicional**: una regla del DNS que dice "las preguntas sobre el dominio X, pásaselas al servidor Y".

1. En **SRV-tunombre**, en **Administrador del servidor/Herramientas/DNS**, botón derecho del ratón sobre **Reenviadores condicionales/Nuevo reenviador condicional**: dominio DNS **tuapellido.local** y dirección IP del servidor maestro **10.0.2.30**.
#. En **SRV-tuapellido**, lo mismo al revés: dominio DNS **tunombre.local** y servidor maestro **10.0.2.10**.

También se puede hacer con PowerShell:

.. code-block:: powershell

  # en SRV-tunombre
  Add-DnsServerConditionalForwarderZone -Name "tuapellido.local" -MasterServers 10.0.2.30
  # en SRV-tuapellido
  Add-DnsServerConditionalForwarderZone -Name "tunombre.local" -MasterServers 10.0.2.10

Comprueba que ahora resuelve: en SRV-tunombre ``nslookup tuapellido.local`` y en SRV-tuapellido ``nslookup tunombre.local``.

Crear la confianza
~~~~~~~~~~~~~~~~~~

1. En **SRV-tunombre**, abre **Administrador del servidor/Herramientas/Dominios y confianzas de Active Directory**.

#. Botón derecho del ratón sobre **tunombre.local/Propiedades**, pestaña **Confianzas**, botón **Nueva confianza**. En el asistente:

   * **Nombre de la confianza**: **tuapellido.local**.
   * **Tipo de confianza**: **Confianza de bosque**.
   * **Dirección de la confianza**: **Bidireccional**.
   * **Lados de la confianza**: **Este dominio y el dominio especificado**. Te pedirá un usuario del otro dominio: **Administrador@tuapellido.local** y su contraseña.
   * **Nivel de autenticación**: **Autenticación para todo el bosque** (en los dos bosques).
   * **Confirmar confianza saliente** y **Confirmar confianza entrante**: **Sí, confirmar**.

#. Al terminar, en la pestaña **Confianzas** aparece **tuapellido.local** en las confianzas salientes y en las entrantes. Selecciónala, pulsa **Propiedades** y luego **Validar**.

Si el asistente da error, casi siempre es por el DNS (los reenviadores condicionales) o por la hora.

Compruébalo también con PowerShell en los dos servidores:

.. code-block:: powershell

  Get-ADTrust -Filter * | Format-List Name, Direction, ForestTransitive

Iniciar sesión con un usuario del otro dominio
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

En **WC1-tunombre** (equipo de tunombre.local), en la pantalla de inicio elige **Otro usuario** y entra como **TUAPELLIDO\\tuapellido1** (o **tuapellido1@tuapellido.local**). Abre una terminal y ejecuta:

.. code-block:: powershell

  whoami
  hostname
  echo $env:LOGONSERVER

``whoami`` muestra el usuario de **tuapellido**, ``hostname`` el equipo de **tunombre**, y ``LOGONSERVER`` el controlador de dominio que ha validado al usuario: **SRV-TUAPELLIDO**, el de su dominio. WC1-tunombre solo tiene como DNS a SRV-tunombre, que gracias al reenviador condicional le ha dicho dónde está el controlador de tuapellido.local.

Carpeta compartida para usuarios del otro dominio
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

El uso más habitual de una confianza es dar acceso a recursos a usuarios del otro dominio. Vamos a crear en **SRV-tunombre** una carpeta compartida en la que puedan escribir los usuarios de tuapellido.local. Lo haremos como recomienda Microsoft con la estrategia **AGDLP**: las **cuentas** (A) van en un grupo **global** (G) de su dominio; ese grupo global se mete en un grupo de **dominio local** (DL) del dominio que tiene el recurso, y es a este grupo al que se le dan los **permisos** (P). Los grupos de dominio local son los únicos que pueden tener miembros de otros bosques.

1. En **SRV-tuapellido**, en **Usuarios y equipos de Active Directory**, crea en **Users** el grupo **G_Proyecto** (seguridad, ámbito **Global**) y mete en él a **tuapellido1**.

#. En **SRV-tunombre**, crea en la UO **Grupos** el grupo **DL_Proyecto** (seguridad, ámbito **Dominio local**). En sus propiedades, pestaña **Miembros**, pulsa **Agregar** y luego **Ubicaciones**: elige **tuapellido.local** (te pedirá las credenciales de **TUAPELLIDO\\Administrador**). Escribe **G_Proyecto**, pulsa **Comprobar nombres** y acepta.

#. En **Usuarios y equipos de Active Directory** de SRV-tunombre, activa **Ver/Características avanzadas** y abre el contenedor **ForeignSecurityPrincipals**: aparece un objeto que representa a G_Proyecto. Es la forma que tiene un dominio de "apuntar" a un grupo o usuario de otro bosque.

#. En **SRV-tunombre** crea la carpeta **C:\\Proyecto** y compártela como **Proyecto**:

   * Permisos del recurso compartido (**Uso compartido avanzado/Permisos**): **Todos** con **Control total**.
   * Permisos NTFS (pestaña **Seguridad**): añade **DL_Proyecto** con **Modificar**.

#. En **WC1-tunombre**, cierra la sesión de tuapellido1 y vuelve a entrar (los grupos se cargan al iniciar sesión). Abre ``\\srv-tunombre\Proyecto`` en el Explorador de archivos y crea el fichero **tuapellido1.txt**. Comprueba en una terminal a qué grupos pertenece:

   .. code-block:: powershell

     whoami /groups | findstr Proyecto

.. raw:: html

   <details class="entrega" id="entrega-relacion-de-confianza"><summary>Entrega: Ejercicio AD: Relación de confianza</summary>

Sube el **pantallazo**\ :sup:`1` (todavía no hay imagen de ejemplo) en el que se vea, en **SRV-tunombre**:

* la pestaña **Confianzas** de tunombre.local con **tuapellido.local** en las confianzas salientes y en las entrantes,
* la salida de ``Get-ADTrust -Filter * | Format-List Name, Direction, ForestTransitive``.

Sube el **pantallazo**\ :sup:`2` (todavía no hay imagen de ejemplo) de **WC1-tunombre** con la sesión iniciada como **TUAPELLIDO\\tuapellido1** y la salida de ``whoami``, ``hostname`` y ``echo $env:LOGONSERVER``.

Sube el **pantallazo**\ :sup:`3` (todavía no hay imagen de ejemplo) de **WC1-tunombre** con la sesión de **TUAPELLIDO\\tuapellido1** en el que se vea la carpeta ``\\srv-tunombre\Proyecto`` con el fichero **tuapellido1.txt** y la salida de ``whoami /groups | findstr Proyecto``.

.. raw:: html

   </details>

Ejercicio voluntario: autenticación selectiva
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Con **Autenticación para todo el bosque**, cualquier usuario de tuapellido.local puede validarse en cualquier equipo de tunombre.local (otra cosa es que luego tenga permisos). Con **autenticación selectiva** solo puede hacerlo en los equipos que le indiquemos.

1. En **SRV-tunombre**, en **Dominios y confianzas de Active Directory**, abre **tunombre.local/Propiedades/Confianzas**, selecciona **tuapellido.local** en las **confianzas salientes** y pulsa **Propiedades**. En la pestaña **Autenticación** elige **Autenticación selectiva**.

#. Intenta iniciar sesión en **WC1-tunombre** como **TUAPELLIDO\\tuapellido1**: ahora no puede.

#. En **Usuarios y equipos de Active Directory** de SRV-tunombre (con **Ver/Características avanzadas** activado), abre las propiedades de **WC1-tunombre**, pestaña **Seguridad**, **Agregar** (ubicación **tuapellido.local**) a **tuapellido1** y márcale el permiso **Permitido para autenticar**.

#. Vuelve a intentarlo: ahora tuapellido1 entra en WC1-tunombre, pero no puede abrir ``\\srv-tunombre\Proyecto``: la carpeta está en SRV-tunombre, y en ese equipo no tiene el permiso **Permitido para autenticar**.

Cuando termines, vuelve a poner **Autenticación para todo el bosque**.

.. rubric:: Footnotes

.. [#NetBIOS] NetBIOS (Sistema Básico de Entrada/Salida de Red) es un protocolo de red desarrollado originalmente por IBM en los años 80. Es un protocolo de capa de aplicación que permite la comunicación entre dispositivos en una red local (LAN). Aunque es una tecnología más antigua, todavía se encuentra en uso en algunas redes, especialmente en entornos heredados y redes locales más pequeñas. Las características importantes de NetBIOS:

 * Identificación de nombres de red: NetBIOS proporciona un método para que los dispositivos en una red local se identifiquen entre sí mediante nombres de red. Estos nombres NetBIOS son de hasta 15 caracteres alfanuméricos y se utilizan para identificar recursos de red como impresoras, carpetas compartidas y otros dispositivos.

 * Resolución de nombres: NetBIOS también incluye un servicio de resolución de nombres que permite a los dispositivos de la red traducir nombres de recursos NetBIOS en direcciones IP que puedan ser utilizadas para la comunicación en la red.

 * Sesiones NetBIOS: NetBIOS permite establecer sesiones entre dispositivos en la red para la transferencia de datos. Estas sesiones pueden ser utilizadas para la comunicación entre aplicaciones en diferentes dispositivos.

 * Datagramas NetBIOS: Además de las sesiones, NetBIOS también admite la comunicación de datagramas, que son mensajes de longitud fija que pueden ser enviados a todos los dispositivos en la red o a dispositivos específicos.

 * Puertos NetBIOS: NetBIOS utiliza el puerto TCP/UDP 137 para la resolución de nombres, el puerto TCP 139 para las sesiones NetBIOS y el puerto UDP 138 para datagramas NetBIOS.

.. [#DSRM] La contraseña de **DSRM** (*Directory Services Restore Mode*, modo de restauración de servicios de directorio) es la del administrador local que se utiliza para arrancar el controlador de dominio en modo de recuperación cuando Active Directory no está disponible. No es la contraseña del administrador del dominio.

.. rubric:: Vídeos antiguos

* Caso práctico completo grabado con **Windows Server 2022** y adaptador puente (los pasos son los mismos): `vídeo con Windows Server 2022 <https://mediateca.educa.madrid.org/video/v7q1diqc4c9ldsg6>`__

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
