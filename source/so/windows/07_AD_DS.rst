****************************************
Active Directory Domain Services (AD DS)
****************************************

Active Directory
================

El Directorio Activo (Active Directory en inglés) es el servicio de directorio utilizado en entornos de red de Microsoft Windows. Proporciona un conjunto de servicios de administración centralizada de recursos de red, como usuarios, grupos, equipos, impresoras y otros objetos, en un dominio de Windows.

A diferencia de los **grupos de trabajo** — donde los equipos tienen una relación de **igual a igual** y los usuarios y privilegios se administran de forma individual en cada equipo —, en el Directorio Activo la administración es centralizada y **se organiza jerárquicamente** en los siguientes componentes:

.. image:: imagenes/AD.png

* **Bosque (Forest)**: Es el nivel más alto en la estructura del Directorio Activo. Un bosque es una colección de uno o más dominios de Windows que confían entre sí. Cada bosque tiene un dominio raíz (el primero que se crea) y todos sus dominios comparten el **esquema** (qué tipos de objetos y atributos existen), la **configuración** y el **catálogo global**. El bosque es el verdadero límite de seguridad de Active Directory.

* **Dominio (Domain)**: Un dominio es una unidad lógica en el Directorio Activo que agrupa objetos relacionados, como usuarios, grupos y recursos. Cada dominio tiene un nombre único dentro del bosque y se administra de forma independiente. Los dominios pueden tener relaciones de confianza con otros dominios dentro del mismo bosque.

* **Árbol (Tree)**: Un árbol es una colección de uno o más dominios que comparten una estructura de nombres contigua (por ejemplo, ventas.empresa.local como subdominio de empresa.local) unidos por relaciones de confianza **bidireccionales y transitivas**. El primer dominio creado en un bosque se convierte en el dominio raíz, y los dominios adicionales se agregan como subdominios en forma de árbol.

* **Unidad Organizativa (Organizational Unit - OU)**: Una OU es una unidad organizativa que se utiliza para organizar y administrar los objetos del Directorio Activo, como usuarios, grupos y equipos. Las OUs se crean dentro de los dominios y permiten la delegación de administración y la aplicación de políticas específicas a grupos de objetos.

* **Objeto**: Los objetos en el Directorio Activo representan recursos de red, como usuarios, grupos, equipos, impresoras, entre otros. Cada objeto tiene atributos que definen sus propiedades y características.

* **Contenedores**  Un contenedor es similar a una UO en términos de ser una entidad lógica utilizada para agrupar objetos relacionados dentro de un dominio de Active Directory, la principal diferencia radica en que las UOs proporcionan una estructura jerárquica para organizar y administrar objetos en un dominio de Active Directory, mientras que los contenedores son entidades más simples que se utilizan para agrupar objetos relacionados, pero sin las mismas capacidades de administración y delegación de tareas. Al crear el dominio aparecen varios contenedores predefinidos: **Users** (usuarios y grupos que crea el sistema, como Administrador o Admins. del dominio), **Computers** (donde caen los equipos que se unen al dominio) y **Builtin** (grupos locales predefinidos). La diferencia práctica más importante: **a un contenedor no se le puede vincular una GPO**, solo a una OU; por eso los equipos y usuarios se mueven de Computers o Users a una OU para aplicarles directivas.

La estructura del Directorio Activo permite una administración eficiente de la red, al permitir la centralización de la administración de usuarios, recursos y políticas de seguridad. Además, facilita la implementación de políticas de grupo, la asignación de permisos y la gestión de la seguridad en toda la red.

.. image:: imagenes/AD_orga.png

Nombres LDAP de los objetos
===========================

Active Directory es un directorio **LDAP** (el mismo protocolo que el servidor LDAP de GNU/Linux), así que cada objeto tiene un **nombre distinguido** (*Distinguished Name*, DN) que indica dónde está dentro del árbol, leído desde el objeto hacia la raíz:

* **DC** (*Domain Component*): cada parte del nombre del dominio. ``tunombre.local`` es ``DC=tunombre,DC=local``.
* **OU** (*Organizational Unit*): una unidad organizativa.
* **CN** (*Common Name*): el nombre de un objeto (usuario, grupo, equipo) o de un contenedor predefinido como Users o Computers.

Por ejemplo, el usuario tunombreA1 dentro de la OU Usuarios es ``CN=tunombreA1,OU=Usuarios,DC=tunombre,DC=local`` y un equipo recién unido al dominio es ``CN=WC1-TUNOMBRE,CN=Computers,DC=tunombre,DC=local``. Estos nombres son los que se usan en PowerShell (``-Path "OU=Usuarios,DC=tunombre,DC=local"``) y los que verás con ``Get-ADUser`` o ``Get-ADComputer``.

Para iniciar sesión, en cambio, se usa uno de estos dos formatos:

* **Nombre principal de usuario** (UPN): ``tunombreA1@tunombre.local``.
* **Nombre de dominio NetBIOS y usuario**: ``TUNOMBRE\tunombreA1``.

Controlador de dominio
======================

El controlador de dominio es un componente clave del directorio activo (Active Directory) que proporciona servicios de autenticación y autorización a los usuarios y equipos en un dominio de Active Directory. También proporciona servicios de replicación de directorio a través de la red y mantiene una copia del directorio activo en sí. Un dominio puede (y suele) tener varios controladores que replican la base de datos entre sí.

* La autenticación se hace con **Kerberos**: al iniciar sesión, el controlador de dominio entrega al usuario un *ticket* con el que luego accede a los recursos de la red sin volver a escribir la contraseña. Kerberos exige que los relojes de los equipos estén sincronizados (como mucho 5 minutos de diferencia); en el dominio, los equipos toman la hora del controlador de dominio.
* El **catálogo global** (GC) es un controlador de dominio que guarda, además de su dominio completo, una copia parcial de todos los objetos del bosque, para poder buscar en todo el bosque sin preguntar a cada dominio. El primer controlador de un bosque siempre es catálogo global.
* Un **sitio** representa una ubicación física con buena conexión entre sus equipos (por ejemplo, una sede). Sirve para que los clientes usen el controlador de dominio más cercano y para controlar la replicación entre sedes.

Maestros de operaciones (FSMO)
------------------------------

Todos los controladores de un dominio son iguales: en cualquiera se pueden crear usuarios o cambiar contraseñas, y los cambios se **replican** a los demás. Pero hay unas pocas tareas que, si las hicieran dos controladores a la vez, crearían conflictos. Cada una de ellas la hace **un único controlador**, el **maestro de operaciones** de esa tarea (*FSMO*, *Flexible Single Master Operations*). Son cinco roles:

.. list-table::
   :header-rows: 1
   :widths: 25 12 63

   * - Rol
     - Ámbito
     - Qué hace
   * - **Maestro de esquema**
     - Bosque
     - Es el único que puede modificar el esquema (los tipos de objeto y sus atributos).
   * - **Maestro de nomenclatura de dominios**
     - Bosque
     - Es el único que puede añadir o quitar dominios del bosque.
   * - **Maestro RID**
     - Dominio
     - Reparte a cada controlador bloques de números (RID) para los SID de los objetos nuevos, de modo que dos controladores nunca den el mismo SID.
   * - **Emulador de PDC**
     - Dominio
     - Es la **hora de referencia** del dominio (los demás equipos se sincronizan con él), recibe primero los cambios de contraseña y gestiona los bloqueos de cuenta.
   * - **Maestro de infraestructura**
     - Dominio
     - Mantiene al día las referencias a objetos de otros dominios (por ejemplo, un usuario de otro dominio que es miembro de un grupo del nuestro).

Con un solo controlador de dominio, este tiene los cinco roles. Cuando hay varios, los roles se pueden **transferir** de uno a otro (por ejemplo, antes de retirar un servidor) y, si el que los tenía se ha estropeado para siempre, **tomar** a la fuerza (*seize*). Para ver quién tiene cada rol: ``netdom query fsmo``. Lo practicarás en el apartado :ref:`Controlador de dominio adicional y roles FSMO <ad_controlador_adicional>` del caso práctico de red NAT.

Active Directory depende críticamente del **DNS**: los clientes localizan a su controlador de dominio mediante registros DNS especiales (registros SRV); por eso, al crear un dominio, el propio servidor suele instalarse también como servidor DNS, y los clientes deben usarlo como su DNS (es lo primero que se configura en los casos prácticos). Los equipos del dominio registran su propio nombre en ese DNS (**actualización dinámica**); con la opción por defecto, **Solo con seguridad**, solo pueden hacerlo los miembros del dominio.

Otro servicio habitual en el servidor es el **DHCP**, que reparte la configuración de red (IP, puerta de enlace, DNS) a los clientes. En un dominio, el servidor DHCP tiene que estar **autorizado** en Active Directory para repartir direcciones, de modo que no se pueda montar un DHCP pirata en la red.


Grupos del dominio
==================

En un dominio, cada grupo se define por dos características: su **tipo** (para qué sirve) y su **ámbito** (quién puede ser miembro y dónde se puede utilizar).

* **Tipos de grupos**

  * **Los grupos de distribución** sólo se pueden utilizar con aplicaciones de correo electrónico para enviar correo electrónico a grupos de usuarios. Los grupos de distribución no tienen habilitada la seguridad, lo que significa que no se pueden incluir en las listas de control de acceso.
  * **Los grupos de seguridad** se utilizan para controlar el acceso a los recursos de la red. Se pueden crear reglas de acceso a recursos, como carpetas compartidas o impresoras, y aplicarlas a un grupo de usuarios. Los usuarios que pertenecen al grupo tendrán acceso a los recursos permitidos por las reglas de acceso del grupo.

* **Ámbitos**

  * **Los grupos de ámbito universal**: pueden incluir como miembros las cuentas de cualquier dominio del bosque, los grupos globales y los grupos universales. Además, al grupo se le puede asignar permisos en cualquier dominio.
  * **Los grupos de ámbito global**: pueden incluir como miembros las cuentas del mismo dominio y los grupos globales del mismo dominio. Además, se le puede asignar permisos en cualquier dominio.
  * **Los grupos de ámbito de dominio local**: pueden incluir como miembros cuentas, grupos globales y grupos universales de cualquier dominio, además de grupos de dominio local de su propio dominio. Sin embargo, sólo se les pueden asignar permisos sobre recursos de su propio dominio.

La estrategia de uso que recomienda Microsoft se resume en las siglas **AGDLP**: las cuentas (*Accounts*) se meten en grupos **G**\ lobales, los grupos globales en grupos de **D**\ ominio **L**\ ocal, y a estos últimos se les asignan los **P**\ ermisos sobre los recursos. La idea es separar dos cosas:

* El **grupo global** dice **quién es** cada usuario: se organizan por departamentos o funciones (``Empleados``, ``Contabilidad``, ``Contratistas``).
* El **grupo de dominio local** representa **un permiso sobre un recurso** y se nombra así (``ACL_Datos_Lectura``, ``ACL_Datos_Escritura``). Solo estos grupos aparecen en la pestaña **Seguridad** de las carpetas.

Por ejemplo, si la carpeta *Datos* está en varios servidores, todas sus copias tienen un único permiso: ``ACL_Datos_Lectura`` → *Lectura*. Cuando el departamento de Contabilidad necesita leerla, basta con meter el grupo ``Contabilidad`` dentro de ``ACL_Datos_Lectura`` desde *Usuarios y equipos de Active Directory*, sin tocar los permisos de ninguna carpeta. Además, para saber quién puede entrar en *Datos* basta con mirar los miembros de ``ACL_Datos_Lectura``.

.. note::

   En una red pequeña, con un servidor y pocas carpetas, AGDLP apenas aporta nada y se suele dar el permiso directamente al grupo global (como en el :doc:`08_Caso_practico_AD_rednat`). Su ventaja se nota con muchos recursos o con varios dominios o bosques: un grupo global de otro dominio puede entrar en un grupo de dominio local del nuestro, pero no al revés. Es lo que se hace en el :doc:`08_Caso_practico_AD` para dar acceso a la carpeta **Proyecto** a los usuarios del otro bosque a través de la confianza.

Tipos de perfiles de usuario
============================

En un dominio, un usuario puede iniciar sesión desde cualquier equipo, así que importa mucho **dónde se guarda su perfil** (su escritorio, sus documentos, su configuración...). Según dónde se almacene y quién pueda modificarlo, distinguimos los siguientes tipos de perfil:

* **Perfil de usuario local**: Se guarda en el disco duro local del equipo cliente, de modo que todas las modificaciones que se realicen serán específicas del ordenador en el que se han establecido.

* **Perfil de usuario móvil**: Los crea el administrador y se almacenan en una carpeta compartida por el servidor. Está asociada a la cuenta del dominio, de modo que estará disponible de forma independiente al ordenador concreto desde el que inicie sesión el usuario. Dado que el perfil se encuentra en el servidor, todos los cambios realizados en éste también se guardan en el servidor.

* **Perfil de usuario obligatorio**: Podríamos decir que son perfiles móviles de sólo lectura, ya que solamente los administradores del dominio pueden realizar cambios en estos perfiles. De esta forma, el administrador podrá definir configuraciones para usuarios o grupos, y éstos no podrán cambiarlos.

* **Perfil de usuario temporal**: Cuando se produce un error que impide cargar un perfil móvil o un perfil obligatorio, se crea un perfil temporal para facilitar el inicio de sesión del usuario. Cuando el usuario acaba su sesión, el perfil temporal se elimina y se pierden todas las modificaciones realizadas por el usuario en su entorno.

* **Perfil de usuario super-obligatorio**: Este tipo de perfiles se incorpora a partir de Windows Server 2008 y su objetivo es similar al de los perfiles obligatorios, con la diferencia de que, si se produce un error que impida cargar el perfil, el usuario no podrá iniciar sesión. En otras palabras, un perfil de usuario super-obligatorio impedirá que se cargue un perfil temporal cuando exista algún motivo que impida la carga del perfil super-obligatorio.

.. note::

   El perfil móvil se configura en la pestaña **Perfil** de las propiedades del usuario (en *Usuarios y equipos de Active Directory*), indicando una ruta a una carpeta compartida del servidor, por ejemplo ``\\servidor\perfiles$\%username%``. Para convertirlo en obligatorio basta con renombrar el fichero ``NTUSER.DAT`` del perfil a ``NTUSER.MAN``.

Directiva de Grupo GPO
======================

Una **Directiva de Grupo** (*Group Policy Object*, GPO) es un conjunto de reglas que controlan el entorno de trabajo de las cuentas de usuario y de equipo: proporciona la gestión centralizada de la configuración del sistema operativo, de las aplicaciones y de los usuarios en un entorno de Active Directory. En otras palabras, la Directiva de Grupo controla, en parte, lo que los usuarios pueden y no pueden hacer en un sistema informático.

Toda GPO tiene dos mitades: la **Configuración del equipo** (se aplica al equipo, inicie sesión quien inicie) y la **Configuración de usuario** (se aplica al usuario, se siente donde se siente). En un dominio se administran desde la consola *Administración de directivas de grupo* (``gpmc.msc``), vinculando cada GPO al nivel que nos interese:

* **Equipo Local**: tan solo se aplican en el equipo que las tiene asignadas independientemente del dominio al que pertenezca.
* **Sitio**: se aplican a los equipos y/o usuarios de un sitio, independientemente del dominio.
* **Dominio**: se aplican a todos los equipos y/o usuarios de un dominio.
* **Unidad Organizativa (OU)**: se aplican únicamente a los equipos y/o usuarios que pertenecen a la OU.

Las directivas se aplican exactamente en ese orden — **Local → Sitio → Dominio → OU** — y, en caso de conflicto, gana la última en aplicarse, es decir, la más cercana al objeto (la de la OU). Las GPO no se pueden vincular a contenedores como Users o Computers, solo a sitios, dominios y OU.

Este comportamiento se puede modificar:

* **Herencia**: una OU hereda las GPO vinculadas al dominio y a las OU que la contienen. Con **Bloquear herencia** (botón derecho del ratón sobre la OU) deja de recibirlas.
* **Exigido** (*Enforced*): una GPO exigida se aplica aunque la OU de abajo bloquee la herencia, y sus valores ganan a los de las GPO de niveles inferiores.
* **Filtrado de seguridad**: por defecto una GPO se aplica a los *Usuarios autentificados*; quitándolos y añadiendo un grupo, la GPO solo se aplica a los miembros de ese grupo (y a los equipos que estén en él).

Al crear el dominio aparecen dos GPO: **Default Domain Policy**, vinculada al dominio, y **Default Domain Controllers Policy**, vinculada a la OU Domain Controllers.

Los equipos refrescan las directivas periódicamente; para no esperar podemos forzar su aplicación y comprobar cuáles se han aplicado:

.. code-block:: powershell

 gpupdate /force   # fuerza la aplicación inmediata de las directivas
 gpresult /r       # muestra qué GPO se han aplicado al equipo y al usuario

Directivas de contraseñas del dominio
=====================================

La directiva de contraseñas y de bloqueo de cuentas de todo el dominio (longitud mínima, complejidad, caducidad, historial, número de intentos fallidos) está en la **Default Domain Policy**, en *Configuración del equipo/Directivas/Configuración de Windows/Configuración de seguridad/Directivas de cuenta*. Solo puede haber una directiva de contraseñas por dominio: si se pone en una GPO vinculada a una OU, no afecta a las cuentas del dominio.

Para que un grupo de usuarios tenga una directiva distinta (por ejemplo, contraseñas más largas para los administradores) se usan las **directivas de contraseña específicas** (PSO, *Password Settings Object*), que se crean en el *Centro de administración de Active Directory* y se aplican a usuarios o a grupos globales, no a OU. Si a un usuario le afectan varias PSO, gana la de menor número de **precedencia**.

Recursos compartidos
====================

Los permisos NTFS y los permisos de los recursos compartidos funcionan en un dominio igual que en un equipo aislado (ver :ref:`Permisos NTFS y carpetas compartidas`), con una diferencia importante: los permisos ahora se asignan a los **usuarios y grupos del dominio**, de modo que una carpeta compartida en el servidor da servicio a todos los equipos con un único punto de administración.

Sobre esta pieza se apoyan, por ejemplo, los **perfiles móviles** y las **carpetas personales** de los usuarios: una carpeta compartida en el servidor (habitualmente oculta con ``$``) a la que se accede como ``\\servidor\recurso`` y donde el control fino de acceso se hace con los permisos NTFS.

Sistema de archivos distribuido (DFS)
-------------------------------------

Con varios servidores de archivos, cada usuario tiene que saber en qué servidor está cada carpeta (``\\SRV1\proyectos``, ``\\SRV2\nominas``…) y, si ese servidor se cae, pierde el acceso. **DFS** (*Distributed File System*) resuelve las dos cosas con dos servicios que se suelen usar juntos:

* **Espacios de nombres DFS**: una ruta única, por ejemplo ``\\tunombre.empresa.local\Comun``, que agrupa carpetas compartidas de distintos servidores. El usuario siempre usa la misma ruta aunque las carpetas cambien de servidor. En un espacio de nombres **basado en dominio**, la configuración se guarda en Active Directory y la ruta empieza por el nombre del dominio.
* **Replicación DFS** (DFSR): mantiene sincronizada una carpeta en varios servidores. Solo envía los cambios y no hay un servidor maestro: un fichero creado en cualquiera de ellos aparece en los demás.

Una carpeta del espacio de nombres puede tener varios **destinos** (la misma carpeta compartida en distintos servidores). El cliente recibe la lista de destinos (*referencias*) y se conecta a uno; si ese servidor deja de responder, pasa a otro. Con la replicación, todos los destinos tienen el mismo contenido. Lo practicarás en el apartado :ref:`Espacio de nombres y replicación DFS <ad_dfs>` del caso práctico de red NAT.

Los controladores de dominio ya usan la replicación DFS para la carpeta **SYSVOL**, donde están las GPO y los scripts de inicio de sesión (en la consola aparece como *Domain System Volume*).

Windows Deployment Services (WDS)
=================================

Windows Deployment Services (WDS) es un rol de Windows Server que permite instalar Windows en los equipos de la red sin necesidad de USB ni DVD: el servidor almacena las imágenes y el equipo cliente arranca desde la tarjeta de red (**PXE**, *Network Boot*), descarga del servidor un entorno de instalación y desde él instala el sistema. Se manejan dos tipos de imágenes:

* **Imagen de arranque** (``boot.wim``): el entorno mínimo (Windows PE) que el cliente descarga y arranca para lanzar la instalación.
* **Imagen de instalación** (``install.wim``): contiene el sistema operativo que se va a instalar; puede haber varias (distintas versiones o ediciones) en el mismo servidor.

Para que funcione, la red necesita además **DHCP** (el cliente PXE tiene que obtener una IP antes de tener sistema operativo) y **DNS**.

