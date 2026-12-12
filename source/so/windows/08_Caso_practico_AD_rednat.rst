*********************************************************************
Caso práctico: Active Directory con red NAT y red interna
*********************************************************************

En este caso práctico vamos a montar el dominio **tunombre.empresa.local** con un controlador de dominio (**SRV-tunombre**) y tres clientes Windows 11. Antes de empezar repasa la teoría de :doc:`07_AD_DS` y haz el :doc:`08_Caso_practico_AD`. Puedes apoyarte en los vídeos [#v1]_.

Al final de cada apartado tienes desplegada la **entrega** que tienes que subir al curso. Las imágenes de ejemplo de las entregas pueden ser de una versión anterior del caso (Windows Server 2022, el dominio empresa_tunombre.local y otros nombres de equipo): fíjate en lo que dice el texto de cada entrega.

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

En el servidor, en **Panel de control/Redes e Internet/Conexiones de red** (``ncpa.cpl``), cambia el nombre de las dos tarjetas a **RedNAT** y **RedInterna**: así sabrás en todo momento cuál es cada una cuando el asistente de enrutamiento te pida elegir.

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

En el servidor activa el Escritorio remoto en **Configuración/Sistema/Escritorio remoto** o con ``sconfig`` (opción 7). Al activarlo se abre también la regla del firewall. Con PowerShell:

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

Para configurar el servicio de enrutamiento vamos a:

* Panel / Agregar roles y características

  Seleccionamos nuestro servidor **SRV-tunombre**

En Roles de servidor marcamos la casilla de:

* [x] Remote Access / **Acceso remoto**

En servicios de rol seleccionamos:

* [x] DirectAccess and VPN(RAS)

* [x] Routing

Para configurar el servicio de **enrutamiento** vamos a **Administrador del servidor/Herramientas/Enrutamiento y acceso remoto**, seleccionamos nuestro servidor **SRV-tunombre**, pulsamos con el botón derecho del ratón y configuramos y habilitamos el enrutamiento y acceso remoto seleccionando:

* [x] Traducción de direcciones de red (NAT)

Como interfaz pública seleccionamos la tarjeta **RedNAT** (10.0.2.10): es la que da salida a internet.

Cuando el asistente pregunte por los servicios de nombres y direcciones (DNS/DHCP), elegimos configurarlos más adelante: el DNS lo instalará Active Directory y el DHCP lo configuraremos en su propio apartado.

En **WC1-tunombre** comprueba que ya sale a internet con ``ping 8.8.8.8``. En cambio, ``ping www.google.com`` todavía falla: su DNS es 172.16.0.10 y en el servidor aún no hay ningún servidor DNS.

Instalación y configuración de Active Directory y DNS
-----------------------------------------------------

* En **SRV-tunombre** vamos a **Administrador del servidor/Panel/Agregar roles y características/Instalación basada en características o en roles**, seleccionamos un servidor del grupo de servidores, escogemos **SRV-tunombre** y marcamos la casilla **Servicios de dominio de Active Directory**.

Creación de un dominio
----------------------

* Partiendo de la ventana Resultados de la instalación de Active Directory, pulsa en **Promover este servidor a controlador de dominio**. (Si se había cerrado la ventana anterior es posible acceder a ella pulsando en el icono de advertencia de la barra de herramientas del Administrador del servidor.)

  .. image:: imagenes/WS_promoverservidorCD.png

* De momento, el servidor SRV-tunombre no pertenece a ningún dominio. Tampoco existe un bosque al que agregar un nuevo dominio. Por lo tanto, el primer paso para formar el dominio **tunombre.empresa.local** es crear un nuevo bosque: selecciona la opción **Agregar un nuevo bosque**, escribe el nombre del dominio **tunombre.empresa.local** y pulsa Siguiente.
* En capacidades del controlador del dominio, el **Servidor de Sistema de nombres de dominio (DNS)** y el **Catálogo global (GC)** deben estar marcados. Como contraseña de **restauración de servicios de directorio (DSRM)** [#DSRM]_ pon **@lumn0**.
* En **Opciones de DNS** y en **Comprobación de requisitos previos** aparece la advertencia "No se puede crear una delegación para este servidor DNS…". Es normal: no tenemos ningún servidor DNS con la zona **empresa.local** en el que delegar el subdominio tunombre.empresa.local. Deja sin marcar **Crear delegación DNS**.
* Verifica el nombre NetBIOS [#NetBIOS]_ **TUNOMBRE** y pulsa Siguiente. El asistente lo propone a partir de la primera parte del nombre del dominio; un nombre NetBIOS tiene como mucho 15 caracteres, y con un nombre largo el asistente lo recortaría.
* Si todo ha sido configurado correctamente, haz clic en **Instalar**. El servidor se reiniciará.

Cuando se reinicie, comprueba que el DNS de las dos tarjetas del servidor es él mismo (127.0.0.1): ahora el servidor es el DNS del dominio. Si no resolviera nombres de internet, en **Administrador del servidor/Herramientas/DNS**, botón derecho del ratón sobre **SRV-TUNOMBRE/Propiedades/Reenviadores**, añade 8.8.8.8.

Vuelve a **WC1-tunombre**: ahora ``ping www.google.com`` sí tiene que funcionar, porque el servidor ya responde a las consultas DNS.

La zona **tunombre.empresa.local** se crea con las actualizaciones dinámicas en **Solo con seguridad**: los equipos del dominio registrarán su nombre en el DNS ellos mismos (lo comprobarás en el apartado :ref:`Sacar un equipo del dominio`), así que no hace falta cambiarlo.

DHCP en la red interna
----------------------

Hasta ahora hemos dado las IP a mano. Vamos a hacer que el servidor reparta la configuración de red en la red interna, como hace el router de casa:

1. En **Administrador del servidor/Agregar roles y características** marca **Servidor DHCP** e instálalo.

#. Al terminar, en la bandera de notificaciones del Administrador del servidor pulsa **Completar configuración de DHCP**. El asistente crea los grupos de seguridad del DHCP y **autoriza** el servidor en Active Directory: en un dominio, un servidor DHCP que no está autorizado no reparte direcciones (así se evita que cualquiera monte un DHCP pirata en la red).

#. En **Administrador del servidor/Herramientas/DHCP**, despliega **srv-tunombre.tunombre.empresa.local**, botón derecho del ratón sobre **IPv4/Ámbito nuevo**:

   * Nombre: **RedInterna-tunombre**
   * Intervalo de direcciones: de **172.16.0.100** a **172.16.0.200**, longitud 16 (máscara 255.255.0.0)
   * Exclusiones: ninguna. Duración de la concesión: la que viene (8 días)
   * Enrutador (puerta de enlace predeterminada): **172.16.0.10**
   * Dominio primario y servidores DNS: **tunombre.empresa.local** y **172.16.0.10**
   * Servidores WINS: ninguno
   * Activar el ámbito ahora: sí

#. Comprueba en **IPv4/Propiedades/Avanzadas/Enlaces** que el servidor solo da servicio por la tarjeta **RedInterna** (172.16.0.10): en la red NAT ya reparte IP el propio VirtualBox.

#. En **WC3-tunombre**, que tiene la red en automático, ejecuta:

   .. code-block:: powershell

     ipconfig /renew
     ipconfig /all

   Tiene que tener una IP entre 172.16.0.100 y 172.16.0.200, y en **Servidor DHCP**, **Puerta de enlace** y **Servidores DNS**, 172.16.0.10.

#. Haz que WC3-tunombre reciba siempre la misma IP con una **reserva**: en la consola DHCP, en **Ámbito/Concesiones de direcciones**, botón derecho del ratón sobre la concesión de WC3-tunombre y **Agregar a reserva**. Si su IP no era la 172.16.0.100, edita la reserva en **Ámbito/Reservas** y pon la **172.16.0.100**. La reserva asocia la IP a la **dirección MAC** de la tarjeta (la *Dirección física* de ``ipconfig /all``). Vuelve a ejecutar ``ipconfig /renew`` en WC3-tunombre.

.. raw:: html

   <details class="entrega" id="entrega-dhcp"><summary>Entrega: Ejercicio AD: DHCP en la red interna</summary>

Sube el **pantallazo**\ :sup:`1` (todavía no hay imagen de ejemplo) en el que se vea:

* En el servidor, la consola DHCP con el ámbito **RedInterna-tunombre** y la reserva de **WC3-tunombre** en 172.16.0.100.
* En WC3-tunombre, la salida de ``ipconfig /all`` con la IP 172.16.0.100, el servidor DHCP, la puerta de enlace y el DNS 172.16.0.10.

Responde: ¿qué pasaría si dos servidores DHCP de la misma red repartieran direcciones del mismo intervalo?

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

.. image:: imagenes/ADINT01.png

* La **OU Oficinas** se utiliza para agrupar las unidades organizativas por ubicación geográfica.

* Las **OU Madrid y Barcelona** se utilizan para agrupar los departamentos dentro de cada oficina.

* La **OU Departamentos** se utiliza para agrupar las unidades organizativas por función.

* La **OU Usuarios** se utiliza para agrupar las cuentas de usuario.

La notación ``OU=…`` es la de LDAP (ver :ref:`Nombres LDAP de los objetos`). Por ejemplo, la UO Administración de Barcelona es ``OU=Administración,OU=Barcelona,OU=Oficinas,DC=tunombre,DC=empresa,DC=local``.

**Ayuda**: en el caso de querer borrar una OU que está protegida contra el borrado accidental, en propiedades, en la pestaña Objeto, desmarca dicha protección. En el caso de no ver esta pestaña, haz clic en Ver en la barra de menú y selecciona Características avanzadas.

Usuarios y grupos
-----------------

Crea el grupo de seguridad de ámbito global (ver :ref:`Grupos del dominio`) **Empleados** dentro de la UO Empleados y el grupo **Contratistas** dentro de la UO Contratistas.

Dentro de cada unidad organizativa crea los siguientes usuarios. Para todos ellos:

* Nombre de inicio de sesión del usuario: el nombre del usuario seguido de **@tunombre.empresa.local**, por ejemplo **E01_tunombre@tunombre.empresa.local**.
* Contraseña: **@lumn0** seguido del código del usuario, por ejemplo **@lumn0E01**.
* La contraseña nunca expira.

Los usuarios son:

* UO Empleados

  * **E01_tunombre** perteneciente al grupo Empleados

  * **E02_tunombre** perteneciente al grupo Empleados

* UO Contratistas

  * **C01_tunombre** perteneciente al grupo Contratistas

  * **C02_tunombre** perteneciente al grupo Contratistas

.. image:: imagenes/ADINT02.png

.. raw:: html

   <details class="entrega" id="entrega-ad-y-dns-con-red-interna"><summary>Entrega: Ejercicio AD: AD y DNS con red interna</summary>

Haz los apartados de enrutamiento, creación del dominio, unidades organizativas y usuarios y grupos.

Sube el **pantallazo**\ :sup:`1` (todavía no hay imagen de ejemplo) en el que se vea:

* En el servidor, *Usuarios y equipos de Active Directory* con la estructura de UO y los usuarios de la UO Empleados (o Contratistas).
* En **WC1-tunombre**, un ``ping www.google.com`` que funcione.

.. raw:: html

   </details>

Unir los equipos al dominio
---------------------------

Puedes ver cómo se unen los equipos al dominio en el siguiente `vídeo <https://mediateca.educa.madrid.org/video/trzsz9sxr4xexhh4>`__

Vamos a unir **WC1-tunombre**, **WC2-tunombre** y **WC3-tunombre** al dominio tunombre.empresa.local. En cada uno de ellos:

1. Cambiamos el nombre de la máquina (**WC1-tunombre**, **WC2-tunombre** o **WC3-tunombre**).

#. Comprobamos que el servidor DNS es la IP de **SRV-tunombre** en la red interna (172.16.0.10): es el requisito imprescindible, porque el cliente localiza el controlador de dominio preguntando a ese DNS. Puedes comprobarlo con ``ping tunombre.empresa.local``.

#. Haz clic derecho en el botón "Inicio" y selecciona "Sistema > Información" en el menú desplegable.

#. En la ventana de "Sistema", haz clic en "Configuración avanzada del sistema" en el panel izquierdo.

#. Se abrirá la ventana de "Propiedades del sistema". Haz clic en la pestaña "Nombre de equipo" y luego en el botón "Cambiar".

#. En la siguiente ventana, verás la opción "Miembro de". Asegúrate de seleccionar la opción "Dominio" en lugar de "Grupo de trabajo".

#. Escribe el nombre del dominio **tunombre.empresa.local**.

   .. image:: imagenes/quitar_dominio.png

#. Al aceptar te pedirá las credenciales de un usuario del dominio con permisos para unir equipos (por ejemplo **Administrador**).

#. Haz clic en "OK" para guardar los cambios. Es posible que se te solicite reiniciar el equipo para aplicar los nuevos ajustes.

#. Para comprobarlo, en la pantalla de inicio de sesión elige "Otro usuario" y entra con una cuenta del dominio, por ejemplo **E01_tunombre@tunombre.empresa.local** (o **TUNOMBRE\\E01_tunombre**). En el servidor, los equipos aparecerán en el contenedor **Computers** de *Usuarios y equipos de Active Directory*.

Sacar un equipo del dominio
---------------------------

Puedes ver cómo se saca un equipo del dominio en el siguiente `vídeo <https://mediateca.educa.madrid.org/video/k1eqdns24fe4d8s3>`__

Vamos a ver qué ocurre en el dominio cuando sacamos un equipo, le cambiamos el nombre y lo volvemos a meter. Lo haremos con **WC2-tunombre**, que pasará a llamarse **WC4-tunombre**:

1. Entra en **WC2-tunombre** con una cuenta de administrador local: cuando el equipo salga del dominio, las cuentas del dominio dejarán de funcionar en él.

#. En **Propiedades del sistema/Nombre de equipo/Cambiar**, en "Miembro de" selecciona **Grupo de trabajo** y escribe **WORKGROUP**. Te pedirá las credenciales de un usuario del dominio (por ejemplo **Administrador**). Reinicia el equipo.

#. En el servidor, en **Usuarios y equipos de Active Directory**, mira el contenedor **Computers**. ¿Sigue estando **WC2-TUNOMBRE**? ¿Qué ha cambiado en su icono?

#. En el cliente, cambia el nombre del equipo a **WC4-tunombre** y reinicia.

#. Vuelve a unirlo al dominio **tunombre.empresa.local** como en el apartado anterior y reinicia.

#. En el servidor, comprueba que aparece **WC4-TUNOMBRE** en el contenedor **Computers** y, en el DNS (**Administrador del servidor/Herramientas/DNS**), en la zona **tunombre.empresa.local**, su registro con la IP 172.16.0.12: lo ha creado el propio cliente al unirse al dominio (actualización dinámica segura).

Responde a las siguientes preguntas:

* ¿Qué ha pasado con la cuenta de **WC2-TUNOMBRE** al sacar el equipo del dominio? ¿Se ha borrado?
* Cuando el equipo ha vuelto al dominio con otro nombre, ¿ha reutilizado la cuenta antigua o se ha creado una nueva?
* ¿Qué tendrías que hacer para que en el dominio no queden cuentas de equipos que ya no existen?

Cuando termines, borra la cuenta **WC2-TUNOMBRE** del contenedor **Computers** y su registro del DNS si sigue apareciendo: quitar un equipo del dominio no borra su cuenta en el servidor.

Directivas de contraseñas
-------------------------

La directiva de contraseñas de todo el dominio está en la GPO **Default Domain Policy** (ver :ref:`Directivas de contraseñas del dominio`). Vamos a crear una directiva de contraseña específica (PSO, *Password Settings Object*) sobre los grupos Empleados y Contratistas; este tipo de directivas tiene prioridad sobre la directiva de contraseñas general del dominio. Para ello abre el **Centro de administración de Active Directory** y selecciona **tunombre (local)/System/Password Settings Container**

.. image:: imagenes/directivaPASS01.jpeg

Nuevo/Configuración de contraseña

.. image:: imagenes/directivaPASS02.jpeg

Los campos que nos pide la configuración de contraseña son:

* **Nombre**: Es el nombre que le asignas a la política de contraseña para identificarla fácilmente. Puedes darle un nombre descriptivo que refleje los requisitos o el propósito de la política.

* **Precedencia**: Decide qué PSO se aplica cuando a un usuario le afectan varias (por ejemplo, porque está en dos grupos con PSO distintas). Gana la de **número más bajo**: una PSO con precedencia 1 se impone a una con precedencia 10.

* **Longitud mínima**: Especifica la longitud mínima que deben tener las contraseñas para cumplir con la política. Puedes establecer un valor numérico para indicar el número mínimo de caracteres requeridos.

* **Complejidad de la contraseña**: Este campo te permite configurar si las contraseñas deben cumplir con requisitos de complejidad. Puedes habilitar o deshabilitar la complejidad y definir qué elementos se requieren, como letras mayúsculas, letras minúsculas, números y caracteres especiales.

* **Duración máxima de la contraseña**: Aquí puedes especificar el tiempo máximo que una contraseña puede estar en uso antes de que los usuarios deban cambiarla. Puedes establecer una cantidad de días después de los cuales se requiere un cambio de contraseña.

* **Historial de contraseñas**: Este campo define el número de contraseñas anteriores que los usuarios no pueden reutilizar. Por ejemplo, si estableces un historial de contraseñas de 5, los usuarios no podrán usar ninguna de las últimas 5 contraseñas que hayan utilizado.

* **Bloqueo** de cuenta por intentos fallidos: Puedes configurar el número máximo de intentos fallidos de inicio de sesión permitidos antes de que una cuenta de usuario se bloquee temporalmente. Esto ayuda a proteger las cuentas contra ataques de fuerza bruta.

.. image:: imagenes/directivaPASS03.jpeg

.. raw:: html

   <details class="entrega" id="entrega-directivas-de-contrasenas"><summary>Entrega: Ejercicio AD: Directivas de passwords</summary>

Sube el **pantallazo**\ :sup:`1` de tu PSO en el *Centro de administración de Active Directory*, como este:

.. image:: imagenes/ADnat_entrega_pso.png

Tiene que verse el **Password Settings Container** del dominio **tunombre (local)**, tu PSO con su precedencia, y en la parte de abajo su configuración.

Explica en la entrega los diferentes campos y los valores que les has asignado, y aplica la PSO sobre un grupo o sobre un usuario (en **Se aplica directamente a**).

.. raw:: html

   </details>

Instalar programas y cambiar el fondo de escritorio por GPO
-----------------------------------------------------------

Vamos a establecer un fondo de pantalla a través de una GPO y a instalar VideoLAN en los ordenadores que se encuentran en la UO **Oficinas/Barcelona/Administración**. En **Usuarios y equipos de Active Directory**, mueve **WC1-tunombre** y **WC3-tunombre** desde el contenedor **Computers** a esa UO (botón derecho del ratón -> Mover). Esta directiva no se aplicará sobre WC4-tunombre (el antiguo WC2-tunombre), ya que se queda en el contenedor "Computers": las GPO se vinculan a sitios, dominios y UO, pero no a contenedores como Computers (ver :ref:`Directiva de Grupo GPO`).

.. image:: imagenes/GPOINT01.png

.. raw:: html

   <details class="entrega" id="entrega-unir-equipos-al-ad"><summary>Entrega: Ejercicio AD: Unir equipos al AD</summary>

Haz que **WC1-tunombre** y **WC3-tunombre** aparezcan en **Oficinas/Barcelona/Administración** y deja **WC4-tunombre** en **Computers**. Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/ADnat_entrega_unir.jpg

Tiene que verse, en *Usuarios y equipos de Active Directory*, **WC4-TUNOMBRE** en Computers (en la imagen, WC6TUNOMBRE) y **WC1-TUNOMBRE** y **WC3-TUNOMBRE** en Oficinas/Barcelona/Administración (en la imagen, WC05TUNOMBRE y WC07TUNOMBRE).

.. raw:: html

   </details>

En **Administrador del servidor/Herramientas/Administración de directivas de grupo** creamos una GPO llamada **FondoPantalla** y otra que se llame **Instalar VLC**.

.. image:: imagenes/GPOINT02.png

La instalación de software por directivas de grupo solo admite paquetes ``.msi`` [#msi]_, así que descargamos `VideoLAN <https://www.videolan.org/>`_ en formato MSI. Lo guardamos, junto con la imagen del fondo de pantalla, en la carpeta **C:\\Windows\\SYSVOL** [#sysvol]_: esta carpeta se comparte de forma predeterminada en los controladores de dominio, lo que permite a los clientes y a otros controladores de dominio acceder a los archivos de políticas de grupo y scripts de inicio y cierre.

.. image:: imagenes/GPOINT03.png

En el Objeto de **directiva de grupo (GPO) Instalar VLC**, en la pestaña de **Configuración/Configuración del equipo** vamos a Edición, en **Directivas Instalar VLC/Configuración del equipo/Directivas/Configuración de software/Instalación de software/** creamos un nuevo paquete y especificamos la ubicación del paquete ``.msi`` con su **ruta de red** (``\\SRV-tunombre\SYSVOL\...``), nunca con la ruta local ``C:\...``: son los clientes los que tienen que poder descargarlo. Seleccionamos el método de implementación **asignada**: como la hemos puesto en *Configuración del equipo*, se instala automáticamente cuando el equipo arranca. (La instalación **publicada** solo está disponible en *Configuración de usuario*: el usuario puede elegir instalarla desde el Panel de control.)

.. image:: imagenes/GPOINT04.png

Para cambiar el fondo de pantalla, editamos la directiva FondoPantalla y en **Configuración de usuario/Directivas/Plantillas administrativas/Escritorio/Active Desktop/Tapiz del escritorio** la habilitamos, indicando como nombre del tapiz la **ruta de red** de la imagen (una carpeta compartida a la que los usuarios tengan acceso de lectura).

.. image:: imagenes/GPOINT05.png

Por último vamos a **Administración de directivas de grupo/**, buscamos **Oficinas/Barcelona/Administración** y vinculamos las **dos GPO existentes** (botón derecho del ratón -> Vincular un GPO existente).

.. image:: imagenes/GPOINT06.png

Los cambios en las directivas de grupo pueden requerir que el cliente se reinicie para que tengan efecto. Si queremos aplicarlas nosotros mismos en los clientes, abre una ventana del símbolo del sistema (cmd) o PowerShell y ejecuta ``gpupdate /force``: esto obligará al equipo a buscar y aplicar las nuevas directivas de grupo. Con ``gpresult /r`` puedes ver qué directivas se han aplicado.

.. raw:: html

   <details class="entrega" id="entrega-gpo"><summary>Entrega: Ejercicio AD: GPO</summary>

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/ADnat_entrega_gpo.jpg

Tiene que verse:

* En el servidor, *Usuarios y equipos de Active Directory* con WC1-TUNOMBRE y WC3-TUNOMBRE en Oficinas/Barcelona/Administración.
* En *Administración de directivas de grupo*, las GPO **FondoPantalla** e **Instalar VLC** vinculadas a Administración.
* En el cliente, el fondo de escritorio de la GPO y VLC instalado.

Ayuda: ``gpupdate /force``.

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

Mapear unidades de red a las carpetas compartidas
-------------------------------------------------

Queremos que se monte de forma automática la carpeta contratista_compartida en la unidad G: con la etiqueta contratos a los usuarios que están dentro de la OU Contratistas, y la carpeta empleados_compartida en F: con la etiqueta comunicados a los usuarios que están dentro de la OU Empleados.

En **Administrador del servidor/Herramientas/Administración de directivas de grupo** creamos una GPO directamente en **"Usuarios / Empleados"** llamada **"Mapeo de unidades de empleados"**

.. image:: imagenes/GPOINT07.png

Con el botón derecho del ratón abrimos el **"Editor de administración de directivas de grupo / Configuración de usuario / Preferencias / Asignaciones de unidades -> nuevo / unidad asignada"**

.. image:: imagenes/GPOINT08.png

Seleccionamos la Acción de Crear:

.. image:: imagenes/GPOINT09.png

Haz lo mismo para los contratistas con una GPO en **"Usuarios / Contratistas"**. En el cliente tenemos que:

.. image:: imagenes/GPOINT10.png

En el caso de que tengamos problemas, ``gpupdate /force`` fuerza una actualización de las políticas de grupo en el cliente.

.. raw:: html

   <details class="entrega" id="entrega-carpetas-compartidas"><summary>Entrega: Ejercicio AD: Carpetas compartidas</summary>

Inicia sesión en **WC1-tunombre** como **E01_tunombre** e intenta entrar en las carpetas compartidas del servidor.

Sube el **pantallazo**\ :sup:`1` en el que se vea que no puedes entrar en la carpeta de un contratista, como este:

.. image:: imagenes/ADnat_entrega_compartidas_1.jpg

Tiene que verse el error de acceso a ``\\srv-tunombre\C01_tunombre`` y, en una terminal, ``ipconfig`` y ``hostname`` (WC1-tunombre) con el usuario E01_tunombre.

Sube el **pantallazo**\ :sup:`2` en el que se vea que puedes crear la carpeta **hola** en tu carpeta, como este:

.. image:: imagenes/ADnat_entrega_compartidas_2.jpg

Sube el **pantallazo**\ :sup:`3` en el que se vea que no puedes crear una carpeta en **empleados_compartida** (solo tienes permiso de lectura), como este:

.. image:: imagenes/ADnat_entrega_compartidas_3.jpg

Sube el **pantallazo**\ :sup:`4` con la GPO de mapeo de unidades en el editor, como este:

.. image:: imagenes/ADnat_entrega_compartidas_4.jpg

Sube el **pantallazo**\ :sup:`5` en el que se vea, en **Este equipo** del cliente, la unidad montada con la carpeta compartida, como este:

.. image:: imagenes/ADnat_entrega_compartidas_5.jpg

En las imágenes las unidades son H: e I:; en el enunciado actual son F: (comunicados) y G: (contratos).

.. raw:: html

   </details>

Script al inicio de la sesión
-----------------------------

Vamos a hacer el mapeo de unidades en red con el siguiente script llamado **montar.bat** guardado en C:\\Windows\\SYSVOL\\sysvol\\tunombre.empresa.local\\scripts (es la carpeta que el servidor comparte como **NETLOGON**):

.. code-block:: bat

  net use h: \\SRV-tunombre\E02_tunombre
  net use i: \\SRV-tunombre\empleados_compartida

Vamos a los usuarios en los que queremos que se monten las unidades, **Usuarios y equipos del AD / Usuarios / Empleados / E02_tunombre / propiedades y en la pestaña de perfil** lo metemos en el Script de inicio de sesión (basta con escribir ``montar.bat``: se busca en NETLOGON)

.. image:: imagenes/Perfil01.png

.. raw:: html

   <details class="entrega" id="entrega-script-inicio-de-sesion"><summary>Entrega: Ejercicio AD: Script inicio de sesión</summary>

Inicia sesión en un cliente con **E02_tunombre** y sube el **pantallazo**\ :sup:`1` (todavía no hay imagen de ejemplo) en el que se vea, en **Este equipo**, las unidades **H:** e **I:** que ha creado el script, además de la F: de la GPO.

Responde: si el script montara también ``\\SRV-tunombre\contratista_compartida``, ¿se crearía la unidad? ¿Podría E02_tunombre ver su contenido? ¿Por qué?

.. raw:: html

   </details>

Perfil móvil
------------

Un perfil móvil se guarda en una carpeta compartida del servidor, de modo que el usuario tiene el mismo escritorio, documentos y configuración inicie sesión desde el equipo que inicie (ver :ref:`Tipos de perfiles de usuario`).

Vamos a crear un perfil móvil a los contratistas, para ello primero creamos la carpeta **C:\\Perfiles**, la compartimos con el nombre **Perfiles** y damos acceso de escritura y lectura a todos los usuarios.

En **Usuarios y equipos de Active Directory**, en la ventana de propiedades de la cuenta, hacemos clic sobre la solapa Perfil. En ella, debemos dar valor al cuadro de texto Ruta de acceso al perfil. El contenido seguirá el siguiente formato: **\\\\SRV-tunombre\\Perfiles\\C01_tunombre**; de forma más general podríamos cambiar C01_tunombre por **%username%**

.. image:: imagenes/Perfil02.png

Cuando se cierra la sesión, el perfil se actualizará en el servidor:

.. image:: imagenes/Perfil03.png

.. raw:: html

   <details class="entrega" id="entrega-perfil-movil"><summary>Entrega: Ejercicio AD: Perfil móvil</summary>

Hazlo con los usuarios **C01_tunombre** y **C02_tunombre**. Inicia sesión en **WC1-tunombre** con C01_tunombre, crea la carpeta **HOLA** en el escritorio, cierra la sesión, inicia sesión con el mismo usuario en **WC3-tunombre** y comprueba que ves la carpeta.

Sube el **pantallazo**\ :sup:`1` en el que se vea la carpeta compartida **Perfiles** con el perfil **C01_tunombre.V6**, como el de la imagen anterior.

.. raw:: html

   </details>

Aplicar cuota
-------------

Vamos a limitar el espacio que puede ocupar cada perfil móvil en el servidor. Lo primero es agregar los roles y características necesarias: en **Administrador del servidor / Agregar roles y características**, en la lista de roles, dentro de **Servidor de archivos y almacenamiento / Servicios de archivos y de iSCSI / Administrador de recursos del servidor de archivos**

.. image:: imagenes/CuotaAD01.png

Para activar las cuotas vamos a:

.. image:: imagenes/CuotaAD02.png

Creamos una nueva plantilla llamada **Límite 10MB tunombre**, con Advertencia al 20 y 50%

.. image:: imagenes/CuotaAD03.png

Aplica la plantilla creada en la carpeta compartida en la que se encuentran los perfiles móviles; cuando lo apliques no olvides marcar **Aplica la plantilla aut. y crear cuotas en subcarpetas nuevas y existentes.**

.. image:: imagenes/CuotaAD04.png

Inicia la sesión con algún usuario, copia algún archivo para que exceda la cuota, cuando cierres la sesión te dará un error en la sincronización del perfil, vuelve a iniciar sesión con el usuario y abre el visor de eventos:

.. image:: imagenes/CuotaAD05.png

.. raw:: html

   <details class="entrega" id="entrega-aplicar-cuota"><summary>Entrega: Ejercicio AD: Aplicar cuota</summary>

Sube el **pantallazo**\ :sup:`1` (todavía no hay imagen de ejemplo) del **Administrador de recursos del servidor de archivos** en el que se vea la cuota de la carpeta de perfiles con la plantilla **Límite 10MB tunombre** y su **% de uso**.

Sube el **pantallazo**\ :sup:`2` del **Visor de eventos** en el que se vea el error al copiar el perfil cuando no hay espacio suficiente, como el de la imagen anterior.

.. raw:: html

   </details>

Perfil obligatorio
------------------

Un perfil obligatorio es un perfil móvil de solo lectura: se carga desde el servidor, pero los cambios realizados por el usuario durante la sesión no se guardan entre sesiones.

1. Personalizamos en el cliente el perfil móvil que hemos creado; este se guardará en el servidor en C:\\Perfiles\\C01_tunombre.v6

#. Desde propiedades de la carpeta del perfil vamos a Seguridad / Opciones avanzadas y cambiamos el propietario a Administrador, marcamos la opción de reemplazar en todas las subcarpetas

#. Copiamos la carpeta C01_tunombre.v6 a plantilla.v6 y la compartimos para todos solo con permisos de lectura

#. Hacemos que los usuarios deseados tengan esta carpeta como su perfil: \\\\SRV-tunombre\\Perfiles\\plantilla (la ruta se escribe **sin** el sufijo .v6, Windows lo añade solo)

#. Entramos en la carpeta plantilla.v6, activamos los elementos ocultos, y si en AppData hay carpetas llamadas Local o LocalLow las eliminamos (esas carpetas no se sincronizan con el servidor; Roaming, en cambio, hay que conservarla).

#. Abrimos el registro (regedit) y seleccionamos HKEY_USERS; en Archivo / Cargar subárbol elegimos el archivo NTUSER.DAT de plantilla.v6, le ponemos un nombre a la clave (por ejemplo, perfilobligatorio) y en sus permisos damos Control total con herencia a los usuarios que van a usar el perfil (por ejemplo, al grupo Contratistas). Finalmente, en Archivo, descargamos el subárbol.

#. En plantilla.v6 renombramos NTUSER.DAT a **NTUSER.MAN**.

.. raw:: html

   <details class="entrega" id="entrega-perfil-obligatorio"><summary>Entrega: Ejercicio AD: Perfil obligatorio</summary>

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/ADnat_entrega_obligatorio.jpg

Tiene que verse la carpeta compartida **Perfiles** con las carpetas de perfil y, en las propiedades del usuario, pestaña **Perfil**, la ruta al perfil obligatorio (en el enunciado actual, ``\\SRV-tunombre\Perfiles\plantilla``).

.. raw:: html

   </details>

Impresora en red
----------------

Vamos a compartir una impresora en el servidor para que la usen los clientes del dominio. Como no tenemos una impresora real, usaremos una **impresora virtual** que "imprime" en PDF.

1. Agrega el rol **Servidor de impresión**:

   * En **Administrador del servidor/Administrar/Agregar roles y características**, selecciona **Servicios de impresión y documentos** y, en servicios de rol, **Servidor de impresión**.
   * Haz clic en Siguiente hasta llegar a **Listo para instalar** y pulsa **Instalar**.

#. Instala una impresora virtual en el servidor, por ejemplo `PDF24 Creator <https://tools.pdf24.org/en/creator>`_.

#. En **Panel de control/Hardware y sonido/Dispositivos e impresoras**, selecciona la impresora **PDF24** y, en el menú **Impresora**, elige **Compartir**:

   .. image:: imagenes/ADnat_impresora_1.jpg

#. En el cliente, la impresora aparece junto a las carpetas compartidas del servidor en ``\\SRV-tunombre``; haz doble clic sobre ella para instalarla:

   .. image:: imagenes/ADnat_impresora_2.jpg

#. Si no la encuentra, agrégala a mano en **Configuración/Bluetooth y dispositivos/Impresoras y escáneres/Agregar dispositivo/Agregar manualmente**, eligiendo **Seleccionar una impresora compartida por nombre** y escribiendo ``\\SRV-tunombre\PDF24``:

   .. image:: imagenes/ADnat_impresora_3.jpg

.. raw:: html

   <details class="entrega" id="entrega-impresora-en-red"><summary>Entrega: Ejercicio AD: Impresora en red</summary>

Manda a imprimir una página de prueba desde el cliente y sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/ADnat_entrega_impresora.jpg

Tiene que verse:

* En el servidor, la cola de la impresora **PDF24** compartida con el trabajo enviado por el usuario del dominio.
* En el cliente, la impresora **PDF24 en SRV-tunombre**.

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
