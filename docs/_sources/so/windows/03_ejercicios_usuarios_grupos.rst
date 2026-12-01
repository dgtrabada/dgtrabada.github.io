******************************
Ejercicio de usuarios y grupos
******************************

Este ejercicio se hace sobre la máquina virtual de Windows 11 Education (``lusrmgr.msc`` y ``secpol.msc`` no existen en Windows 11 Home). Antes de empezar, consulta :ref:`Usuarios y grupos Windows` y :ref:`Permisos NTFS`.

**Primera parte: Cuenta local de administrador**

Crea una cuenta local con tu apellido:

* Inicio / Configuración / Cuentas / Otros usuarios, y pulsa **Agregar cuenta**.
* "No tengo los datos de inicio de sesión de esta persona".
* "Agregar un usuario sin cuenta Microsoft".
* Escribe como nombre de usuario **tuapellido** y como contraseña ``@lumn0``. En las tres preguntas de seguridad, responde a todas ``@lumn0``, así no tendrás que acordarte de nada más. Pulsa **Siguiente**.

Ahora cambia la cuenta a administrador:

* En Configuración / Cuentas / Otros usuarios, selecciona la cuenta y pulsa **Cambiar el tipo de cuenta**.
* En **Tipo de cuenta**, selecciona **Administrador** y pulsa **Aceptar**.

  .. image:: imagenes/conf1_cuenta_admin.jpg

* Inicia sesión con la nueva cuenta y sube el **pantallazo**\ :sup:`1`, en el que se vea que es administrador.

Esta es la cuenta de administrador que usarás en el resto del ejercicio.

**Segunda parte: Grupos y usuarios**

Desde Configuración / Cuentas solo se pueden crear usuarios y elegir entre usuario estándar y administrador. Para crear grupos hace falta la consola **Usuarios y grupos locales**: ``lusrmgr.msc`` (también está dentro de **Administración de equipos**, ``compmgmt.msc``).

Con ``lusrmgr.msc``:

* Crea los grupos **GA** y **GB**.
* Crea los usuarios **tunombre_A01**, **tunombre_A02**, **tunombre_B01** y **tunombre_B02**, todos con la contraseña de siempre, ``@lumn0``: Windows no deja entrar por red a una cuenta sin contraseña. Desmarca **El usuario debe cambiar la contraseña en el siguiente inicio de sesión**, que viene marcada; si no, la primera vez que entren les pedirá cambiarla.
* Agrega al grupo GA los usuarios tunombre_A01 y tunombre_A02: en **Grupos**, haz doble clic en GA, pulsa **Agregar…**, escribe el nombre del usuario, pulsa **Comprobar nombres** y **Aceptar**. Los usuarios aparecen en **Miembros**:

  .. image:: imagenes/usuarios_agregar_grupo.png

  Como dice la ventana, si el usuario ya tenía la sesión iniciada, el cambio no se aplica hasta que cierre la sesión y vuelva a entrar.

* Agrega de la misma forma al grupo GB los usuarios tunombre_B01 y tunombre_B02.

Sube el **pantallazo**\ :sup:`2`, con las propiedades del grupo GB, donde se vean los usuarios que pertenecen a él.

**Tercera parte: Permisos de carpetas**

Inicia sesión al menos una vez con tunombre_A01, tunombre_A02, tunombre_B01 y tunombre_B02. Así se crean sus carpetas personales en ``C:\Users``:

.. image:: imagenes/usuarios_carpetas_users.png

El explorador muestra esta carpeta como **Usuarios**, pero en el disco se llama ``Users``, igual que **Descargas** es ``Downloads`` o **Escritorio** es ``Desktop``.

* Inicia sesión como tunombre_A01 y crea en el escritorio una carpeta llamada **tunombre_A01**.
* Haz clic con el botón derecho sobre ella, **Mostrar más opciones / Conceder acceso a / Usuarios específicos…**, agrega a tunombre_A02 con permisos de **Lectura y escritura** y pulsa **Compartir**.
* Abre las propiedades de la carpeta, pestaña **Seguridad**, selecciona tunombre_A02 y sube el **pantallazo**\ :sup:`3`, donde se vean sus permisos.

Inicia sesión como tunombre_A02. Abre PowerShell y ejecuta ``whoami`` e ``ipconfig /all``. Después, en el explorador, intenta entrar en ``C:\Users\tunombre_B01``. Sube el **pantallazo**\ :sup:`4`, donde se vean:

* La salida de ``whoami`` con tunombre_A02.
* En ``ipconfig /all``, la **Dirección física** de la tarjeta de red (la MAC): es distinta en cada máquina virtual, así que identifica la tuya.
* El mensaje que aparece al intentar entrar en la carpeta de tunombre_B01.

Responde:

* **3.1** ¿Puede entrar en ``C:\Users\tunombre_B01``?
* **3.2** ¿Puede entrar en ``C:\Users\tunombre_A01``?
* **3.3** ¿Puede entrar en ``C:\Users\tunombre_A01\Contacts``?
* **3.4** ¿Puede entrar en ``C:\Users\tunombre_A01\Desktop\tunombre_A01``?

**Cuarta parte: Carpetas compartidas**

* Pon la red de la máquina virtual en **adaptador puente** (Configuración / Red / Conectado a: Adaptador puente).
* En Windows, configura la IP como en :ref:`Dirección IPv4 estática <windows_ip_estatica>` (10.4.X.Y/8, o DHCP si usas un portátil).
* Abre el Símbolo del sistema, ejecuta ``ipconfig`` y apunta la IP.
* Inicia sesión como tunombre_A01 y crea una carpeta llamada **tunombre** en la unidad E:.
* Haz clic con el botón derecho sobre ella, **Propiedades / Compartir / Compartir…**, y da permisos de **Lectura y escritura** al grupo **GA** y de **Lectura** al grupo **GB**. Así no hay que dar permisos usuario a usuario:

  .. image:: imagenes/usuarios_compartir.png

* Si Windows pregunta si quieres activar la detección de redes y el uso compartido de archivos, acepta. Si después no llegas a la carpeta, pon la red como **privada** en Configuración / Red e Internet / Ethernet.
* Abre la carpeta compartida desde tu ordenador (en Windows ``\\IP``; en Linux ``smb://IP``). Windows te pedirá un usuario y su contraseña. No marques **Recordar mis credenciales**, para que te las vuelva a pedir cuando pruebes con otro usuario:

  .. image:: imagenes/usuarios_smb_credenciales.png

  En la imagen se ven la IP de la máquina virtual, el usuario con el que se conecta y, en la pestaña **Compartir** de la carpeta, su ruta de red (``\\nombre_del_equipo\nombre_del_recurso``).

* Crea una carpeta desde tu ordenador y comprueba que aparece en ``E:\tunombre`` de la máquina virtual. Ejecuta ``ipconfig`` en tu ordenador y en la máquina virtual. Sube el **pantallazo**\ :sup:`5`, como este:

  .. image:: imagenes/usuarios_smb_carpeta.png

  Tiene que verse:

  * ``ipconfig`` en los dos lados: en tu ordenador y en la máquina virtual, cada uno con su IP.
  * En tu ordenador, la ruta de la carpeta compartida (la IP de la máquina virtual y ``tunombre``) con la carpeta que has creado.
  * En la máquina virtual, ``E:\tunombre`` con la misma carpeta.

Responde:

* **4.1** ¿Puedes leer y escribir en la carpeta con el usuario tunombre?
* **4.2** ¿Y con tunombre_A01?
* **4.3** ¿Y con tunombre_A02?
* **4.4** ¿Y con tunombre_B01?
* **4.5** ¿Y con tunombre_B02?

**Un usuario nuevo desde la línea de comandos**

Llega un usuario nuevo, tunombre_A03, que tiene que poder leer y escribir en la carpeta. Gracias a los grupos, no hace falta tocar los permisos de la carpeta: basta con meterlo en GA. Hazlo desde la línea de comandos (consulta los comandos ``net user`` y ``net localgroup`` en la teoría). En un Símbolo del sistema como administrador:

.. code-block:: bat

   net user tunombre_A03 * /add
   net localgroup GA tunombre_A03 /add
   net localgroup GA

El ``*`` hace que pida la contraseña sin que se vea en pantalla; pon también ``@lumn0``. El último comando muestra los miembros de GA.

* Inicia sesión una vez como tunombre_A03 y ejecuta ``whoami /groups``.
* Conéctate a la carpeta compartida con tunombre_A03 y crea una carpeta llamada tunombre_A03.

Sube el **pantallazo**\ :sup:`6`, como este:

.. image:: imagenes/usuarios_net_localgroup.png

Tiene que verse:

* En ``whoami /groups``, el grupo GA (``NOMBRE-EQUIPO\GA``).
* La salida de ``net localgroup GA`` con tunombre_A03 entre los miembros.
* La carpeta compartida abierta por red (**Red / IP / tunombre**) con la carpeta tunombre_A03 creada.

**Denegar un permiso**

Una carpeta compartida tiene dos tipos de permisos:

* Los del **recurso compartido**, que solo cuentan cuando se entra por red.
* Los **NTFS**, de la pestaña **Seguridad**, que cuentan siempre, también al entrar por red.

Cuando se entra por red se aplica lo más restrictivo de los dos. Además, si un permiso está **denegado**, el denegar gana a cualquier permitir, aunque venga de un grupo.

* Como administrador, abre las propiedades de ``E:\tunombre``, pestaña **Seguridad**, pulsa **Editar…**, agrega a tunombre_A02 y marca **Denegar** en **Escritura**.
* Conéctate desde tu ordenador como tunombre_A02 e intenta crear un archivo. **4.6** ¿Puede? ¿Y leer? ¿Por qué, si GA tiene lectura y escritura?
* En la pestaña **Seguridad**, pulsa **Opciones avanzadas**, pestaña **Acceso efectivo**. Pulsa **Seleccionar un usuario**, elige tunombre_A02 y pulsa **Ver acceso efectivo**.

Sube el **pantallazo**\ :sup:`7`, donde se vean los permisos efectivos de tunombre_A02, con la escritura sin marcar.

**Quinta parte: Directivas de contraseñas**

Consulta el apartado :ref:`Directivas de contraseñas locales`. Inicia sesión con tuapellido y, con ``secpol.msc``, configura:

* Longitud mínima de la contraseña: **8** caracteres.
* La contraseña debe cumplir los requisitos de complejidad: **Habilitada**.
* Vigencia máxima de la contraseña: **30** días.
* Umbral de bloqueo de cuenta: **3** intentos.
* Duración del bloqueo de cuenta: **5** minutos.

Abre el Símbolo del sistema como administrador, ejecuta ``net accounts`` y sube el **pantallazo**\ :sup:`8`, donde se vean los valores nuevos.

En esa misma ventana, intenta cambiar la contraseña de tunombre_B02 por una que no cumpla la directiva:

.. code-block:: bat

   net user tunombre_B02 1234

Responde:

* **5.1** ¿Qué mensaje aparece?
* **5.2** Escribe una contraseña que sí acepte y explica por qué cumple la directiva.
* **5.3** Las contraseñas de tunombre_A01 y tunombre_A02 ya existían. ¿Siguen funcionando? ¿Por qué?

Ahora cierra la sesión e intenta entrar como tunombre_B01 con una contraseña equivocada hasta que la cuenta se bloquee.

* **5.4** ¿Qué mensaje aparece cuando la cuenta se bloquea?
* Entra como tuapellido y abre las propiedades de tunombre_B01 en ``lusrmgr.msc``. Sube el **pantallazo**\ :sup:`9`, donde se vea marcada la casilla **La cuenta está bloqueada**.
* Desbloquea la cuenta. **5.5** ¿Cómo lo has hecho?
