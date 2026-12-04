*********************************
Ejercicio de servicios y arranque
*********************************

Este ejercicio se hace sobre la máquina virtual de Windows 11. Antes de empezar, consulta :ref:`Arranque de Windows`.

**Primera parte: Consulta de servicios**

Un **servicio** es un programa que se ejecuta en segundo plano, sin ventana, normalmente desde que arranca Windows y antes de que nadie inicie sesión: la cola de impresión, Windows Update, el cliente DHCP, el escritorio remoto...

Abre la consola de servicios (**Win+R** y escribe ``services.msc``), busca el servicio que se encarga de las actualizaciones, **Windows Update**, y haz doble clic sobre él. Sube el **pantallazo**\ :sup:`1`, con sus propiedades, donde se vean:

* El **nombre de servicio** (``wuauserv``), que es el que se usa en los comandos.
* El **tipo de inicio** (automático, manual, deshabilitado…).
* El **estado** (en ejecución, detenido…).

En la misma consola ``services.msc``, busca en la lista el servicio **Cola de impresión** (``Spooler``), haz doble clic sobre él y mira sus pestañas. No lo confundas con la ventana **Abrir cola de impresión** de una impresora (Configuración / Bluetooth y dispositivos / Impresoras y escáneres): esa ventana muestra los documentos que esperan a imprimirse, y es este servicio el que los gestiona.


* **General**: el **nombre de servicio** (``Spooler``, el que se usa en los comandos), el **tipo de inicio** y el **estado**.
* **Iniciar sesión**: la cuenta con la que se ejecuta el servicio.
* **Dependencias**: los servicios que necesita para funcionar y los que lo necesitan a él.

Responde:

* **1.1** ¿Con qué cuenta se ejecuta la Cola de impresión?
* **1.2** ¿De qué servicio depende? ¿Qué pasaría con la Cola de impresión si ese servicio se detuviera?

Sube el **pantallazo**\ :sup:`2`, con la pestaña **Dependencias** de la Cola de impresión.

**Segunda parte: Estado y tipo de inicio**

Un servicio tiene un **estado** (en ejecución o detenido) y un **tipo de inicio** (lo que hace Windows con él al arrancar). Son cosas distintas: vamos a verlo con la Cola de impresión, desde sus propiedades en ``services.msc``.

* En la pestaña **General**, pulsa **Detener**.
* Abre el Bloc de notas y pulsa **Archivo / Imprimir**. Sin la cola de impresión, Windows no encuentra ninguna impresora, ni siquiera **Microsoft Print to PDF**.
* Reinicia el equipo y vuelve a mirar el estado del servicio. **2.1** ¿Está detenido? ¿Por qué?
* Ahora cambia el **Tipo de inicio** a **Deshabilitado**, pulsa **Aplicar**, pulsa **Detener** y reinicia.
* Después de reiniciar, abre otra vez las propiedades de la Cola de impresión y sube el **pantallazo**\ :sup:`3`, donde se vean el tipo de inicio **Deshabilitado** y el estado **Detenido** después del reinicio.
* Deja el servicio como estaba: tipo de inicio **Automático**, **Aplicar** e **Iniciar**.
* **2.2** ¿Qué diferencia hay entre detener un servicio y deshabilitarlo?

Desde PowerShell, todo esto se hace con ``Stop-Service``, ``Start-Service`` y ``Set-Service -StartupType``; lo verás en :ref:`Control de procesos y servicios`.

**Tercera parte: Programas de inicio**

Los programas de inicio se ejecutan cuando el usuario inicia sesión (no al arrancar el equipo, como los servicios). Hay dos sitios habituales donde se configuran:

* La **carpeta de inicio** del usuario: pulsa **Win+R** y escribe ``shell:startup``. Dentro, haz clic con el botón derecho, **Nuevo / Acceso directo**, escribe ``calc.exe`` y llámalo **tunombre_calculadora**.
* La clave **Run** del registro: en ``regedit``, ve a ``HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Run`` y crea un **Valor de cadena** llamado ``tunombre_bloc`` con el dato ``C:\Windows\System32\notepad.exe``.

Sube el **pantallazo**\ :sup:`4`, como este:

.. image:: imagenes/arranque_programas_inicio.png

Tiene que verse:

* La carpeta de inicio (``shell:startup`` abre **Menú Inicio / Programas / Inicio**) con el acceso directo tunombre_calculadora.
* En ``regedit``, la clave ``Run`` con el valor ``tunombre_bloc`` y la ruta del Bloc de notas.

Cierra la sesión y vuelve a entrar: se tienen que abrir solos la calculadora y el Bloc de notas. Abre el Administrador de tareas (**Ctrl+Mayús+Esc**), ve a **Aplicaciones de arranque** y comprueba que aparecen los dos.

* Deshabilita uno de los dos con el botón derecho, cierra la sesión y vuelve a entrar. **3.1** ¿Se abre? ¿Ha desaparecido el acceso directo de la carpeta o el valor del registro?
* Para terminar, borra el acceso directo de ``shell:startup`` y el valor ``tunombre_bloc`` del registro.

**Cuarta parte: El arranque del sistema**

* Abre ``msinfo32`` y busca **Modo de BIOS** y **Estado de arranque seguro**. **4.1** ¿Tu máquina virtual arranca con BIOS o con UEFI? ¿Tiene activado el arranque seguro?
* En PowerShell, ejecuta ``systeminfo`` y busca la línea **Tiempo de arranque del sistema**. **4.2** ¿Cuándo arrancó el equipo por última vez?
* En PowerShell como administrador, ejecuta ``bcdedit /enum``. Muestra las dos partes del BCD: el **Administrador de arranque de Windows** (bootmgr) y el **Cargador de arranque de Windows** del sistema que arranca.

Sube el **pantallazo**\ :sup:`5`, donde se vean:

* En ``msinfo32``, el modo de BIOS y el estado del arranque seguro.
* En ``bcdedit /enum``, la línea ``path`` del cargador, con ``winload.efi``: es el cargador de la fase 3 del arranque, el que carga el núcleo de Windows.

**Quinta parte: Modo seguro**

Crea un clon enlazado de la máquina virtual de Windows 11 y haz esta parte en el clon. Vamos a arrancar en modo seguro de tres formas distintas.

*Con msconfig*

* Con ``msconfig`` (consulta :ref:`msconfig`), en la pestaña **Arranque**, marca **Arranque a prueba de errores** con la opción **Shell alterno** y reinicia.
* Arranca con una consola en lugar del escritorio. Ejecuta ``whoami``, ``hostname`` y ``dir`` y sube el **pantallazo**\ :sup:`6`, donde se vea la salida de los tres comandos.
* Escribe ``shutdown -r`` para reiniciar. **5.1** ¿Vuelve a arrancar en modo normal? ¿Por qué?
* Desde la consola, abre ``msconfig``, desmarca **Arranque a prueba de errores** y reinicia.

*Con bcdedit*

``msconfig`` en realidad cambia el BCD. Lo mismo se puede hacer con ``bcdedit``, en PowerShell como administrador (en PowerShell ``{current}`` tiene que ir entre comillas):

.. code-block:: powershell

   bcdedit /set "{current}" safeboot minimal

* Reinicia: Windows arranca en modo seguro, con el texto **Modo seguro** en las esquinas de la pantalla.
* Para volver al arranque normal, quita ese valor y reinicia:

  .. code-block:: powershell

     bcdedit /deletevalue "{current}" safeboot

*Con el inicio avanzado*

Las dos formas anteriores necesitan que Windows funcione. Si Windows no arranca, se entra en modo seguro desde el **entorno de recuperación** (WinRE):

* Mantén pulsada la tecla **Mayús** mientras pulsas **Inicio / Iniciar/apagar / Reiniciar**.
* Ve a **Solucionar problemas / Opciones avanzadas / Configuración de inicio** y pulsa **Reiniciar**.
* En la lista de opciones, pulsa **4** (o **F4**) para **Habilitar el modo seguro**.
* Inicia sesión, abre PowerShell, ejecuta ``whoami`` y sube el **pantallazo**\ :sup:`7`, donde se vean el texto **Modo seguro** y la salida del comando.
* Reinicia. **5.2** ¿Arranca en modo normal o en modo seguro? ¿Por qué esta vez no has tenido que deshacer nada?

**Para saber más (opcional)**

En ``msconfig``, pestaña **Arranque**, marca **Registro de arranque** y reinicia. Windows guarda en ``C:\Windows\ntbtlog.txt`` la lista de controladores que ha cargado (y los que no) durante el arranque. Ábrelo con el Bloc de notas y busca algún controlador de VirtualBox (``vbox``). Cuando termines, desmarca la opción.

Cuestionario de Windows
=======================

Para repasar la configuración, los usuarios y grupos, los permisos y carpetas compartidas y el arranque, haz el :doc:`04c_cuestionario_windows`.
