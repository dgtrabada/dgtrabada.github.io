****************************
Ejercicios de configuración
****************************

Estos ejercicios se hacen sobre la máquina virtual de Windows 11 Education que se instala en el Ejercicio 1. En cada pantallazo tiene que aparecer **tunombre**.

.. raw:: html

   <details class="ejercicio" id="ejercicio-1-instalacion-de-windows-11"><summary>Ejercicio 1: Instalación de Windows 11</summary>


.. _instalacion_windows_11:

Vídeo: `Instalación de Windows 11 en VirtualBox <https://mediateca.educa.madrid.org/video/6dt2sxke3wyubdno>`__

Sigue los pasos en el siguiente visor (mueve la barra o usa los botones). Las capturas son de VirtualBox 7.2 y Windows 11 26H2; en otras versiones puede cambiar alguna pantalla:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/w11_inst_01.png
         :alt: Paso 1: elegir la ISO

      **Paso 1:** entra en la página de `Microsoft <https://www.microsoft.com/es-es/software-download/windows11>`__ y baja hasta **Descargar una imagen de disco (archivo ISO)**. Elige la ISO para dispositivos x64 y pulsa **Descargar ahora**.

   .. container:: paso

      .. image:: imagenes/w11_inst_02.png
         :alt: Paso 2: idioma de la ISO

      **Paso 2:** elige **Español** (no *Español (México)*) y pulsa **Confirmar**.

   .. container:: paso

      .. image:: imagenes/w11_inst_03.png
         :alt: Paso 3: descargar la ISO

      **Paso 3:** pulsa **64 bits Descargar**. Ocupa unos 8,5 GB.

   .. container:: paso

      .. image:: imagenes/w11_inst_04.png
         :alt: Paso 4: nombre e imagen ISO

      **Paso 4:** en VirtualBox, pulsa **Nueva**. Llama a la máquina **Windows11**, elige la ISO en **ISO Image** y **desmarca** *Proceed with Unattended Installation* (instalación desatendida), que se marca sola. Pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/w11_inst_05.png
         :alt: Paso 5: memoria, procesadores y disco

      **Paso 5:** pon **4096 MB** de memoria, **4** procesadores y **100 GB** de disco, con **Use EFI** marcado. Pulsa **Siguiente** y después **Terminar**.

   .. container:: paso

      .. image:: imagenes/w11_inst_06.png
         :alt: Paso 6: red en puente y cable desconectado

      **Paso 6:** entra en **Configuración / Red** y pulsa **Expert** para ver todas las opciones. Elige **Adaptador puente** y **desmarca** *Virtual Cable Connected* (cable conectado): sin red, Windows deja crear una cuenta local. Pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/w11_inst_07.png
         :alt: Paso 7: iniciar la máquina

      **Paso 7:** comprueba que la máquina tiene TPM 2.0, EFI, Secure Boot y 128 MB de memoria de vídeo (VirtualBox los pone solos) y pulsa **Iniciar**. Si aparece *Press any key to boot from CD or DVD*, pulsa una tecla enseguida.

   .. container:: paso

      .. image:: imagenes/w11_inst_08.png
         :alt: Paso 8: instalar Windows 11

      **Paso 8:** deja el idioma y el teclado en español. Elige **Instalar Windows 11**, marca **Acepto que se elimine todo** y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/w11_inst_09.png
         :alt: Paso 9: sin clave de producto

      **Paso 9:** pulsa **No tengo clave de producto**.

   .. container:: paso

      .. image:: imagenes/w11_inst_10.png
         :alt: Paso 10: Windows 11 Education

      **Paso 10:** elige **Windows 11 Education** y pulsa **Siguiente**. Acepta los términos de licencia.

   .. container:: paso

      .. image:: imagenes/w11_inst_11.png
         :alt: Paso 11: elegir el disco

      **Paso 11:** elige el disco de 100 GB, que está sin asignar, y pulsa **Siguiente**. Windows crea las particiones que necesita.

   .. container:: paso

      .. image:: imagenes/w11_inst_12.png
         :alt: Paso 12: listo para instalar

      **Paso 12:** comprueba que pone **Windows 11 Education** y pulsa **Instalar**. La máquina se reinicia varias veces: no pulses ninguna tecla, para que no vuelva a arrancar desde la ISO.

   .. container:: paso

      .. image:: imagenes/w11_inst_13.png
         :alt: Paso 13: país y teclado

      **Paso 13:** elige **España** y el teclado **Español**. Cuando pregunte por una segunda distribución de teclado, pulsa **Omitir**.

   .. container:: paso

      .. image:: imagenes/w11_inst_14.png
         :alt: Paso 14: sin conexión a internet

      **Paso 14:** como el cable está desconectado, aparece **No tengo Internet**: púlsalo. [#f1]_

   .. container:: paso

      .. image:: imagenes/w11_inst_15.png
         :alt: Paso 15: usuario local

      **Paso 15:** escribe **tunombre** y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/w11_inst_16.png
         :alt: Paso 16: contraseña

      **Paso 16:** escribe la contraseña **@lumn0** y repítela para confirmarla.

   .. container:: paso

      .. image:: imagenes/w11_inst_17.png
         :alt: Paso 17: preguntas de seguridad

      **Paso 17:** contesta **@lumn0** a estas tres preguntas: el nombre de tu primera mascota, la ciudad en la que naciste y tu apodo de infancia.

   .. container:: paso

      .. image:: imagenes/w11_inst_18.png
         :alt: Paso 18: privacidad

      **Paso 18:** contesta **No** a todas las preguntas de privacidad (ubicación, encontrar mi dispositivo, escritura y ofertas) y **Solo obligatorios** en los datos de diagnóstico, para dar a Microsoft los mínimos permisos.

   .. container:: paso

      .. image:: imagenes/w11_inst_19.png
         :alt: Paso 19: Windows instalado

      **Paso 19:** Windows ya está instalado, con la cuenta **tunombre**. Vuelve a marcar *Virtual Cable Connected* en **Configuración / Red** para tener internet.

**Comprueba la instalación:**

* Crea en el escritorio una carpeta con **tunombre**.
* Crea en el disco C: una carpeta llamada **DATOS**.
* Dentro de ``C:\DATOS`` crea con el Bloc de notas el fichero ``tunombre.txt`` y escribe en él tu apellido.
* Haz clic con el botón derecho en el fichero, abre **Propiedades** y marca **Solo lectura**.
* Abre el fichero, añade tu dirección e intenta guardarlo: comprueba que Windows no te deja guardar los cambios en ese fichero.
* Vuelve a **Propiedades** y marca también **Oculto**. Para seguir viéndolo sin quitarle el atributo, activa en el explorador **Ver / Mostrar / Elementos ocultos**.

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/w11_inst_entrega.png

Tiene que verse:

* La carpeta con **tunombre** en el escritorio.
* El fichero ``tunombre.txt`` en ``C:\DATOS``.
* Sus propiedades, con **Solo lectura** y **Oculto** marcados.

.. rubric:: Notas
  
.. [#f1] Si no aparece, haz la instalación como si el equipo fuera a formar parte de un dominio.

.. raw:: html

   </details>

.. tip::

   Cuando tengas que hacer los ejercicios del 2 al 7, hazlos en una **clonación enlazada** de **Windows11**. Usa **el mismo clon para todos**, porque unos ejercicios aprovechan lo que has hecho en los anteriores. Si algo sale mal, borras el clon y haces otro, sin tener que volver a instalar. **No borres Windows11 mientras uses el clon**, porque sin la máquina original no arranca.

.. raw:: html

   <details class="ejercicio" id="ejercicio-1-informacion-del-sistema"><summary>Ejercicio 2: Información del sistema</summary>


**Información del sistema**

* En el escritorio tiene que estar la carpeta con **tunombre** del Ejercicio 1. Si no está, créala.
* Instala Firefox desde Microsoft Store y ánclalo a la barra de tareas.
* Haz que Firefox sea el navegador predeterminado:

  * Inicio / Configuración / Aplicaciones / Aplicaciones predeterminadas.
  * Busca **Firefox** en la lista y selecciónalo.
  * Pulsa **Establecer predeterminado**.

* Abre Firefox, entra en **Ajustes / Inicio** y desmarca **Accesos directos**, **Widgets**, **Historias** y **Apoyar a Firefox**, para que la página de inicio quede limpia.
* Configura Firefox para que no ofrezca traducir las páginas:

  * Abre **Ajustes / Idiomas**.
  * Desmarca **Ofrecer traducción de página completa**.
  * **Ayuda**: si no lo encuentras, es esta casilla:

    .. image:: imagenes/conf1_firefox_traduccion.png

* Entra en Inicio / Configuración / Sistema / Información, donde aparecen el almacenamiento usado y la RAM instalada.

Sube el **pantallazo**\ :sup:`1`, en el que se vea lo que está recuadrado en rojo en este: la carpeta con tunombre, Firefox en la barra de tareas, el almacenamiento y la RAM.

.. image:: imagenes/conf1_informacion.png

**Rendimiento de Windows**

Consulta el apartado :ref:`Administrador de tareas` y sube:

* El **pantallazo**\ :sup:`2`, con el rendimiento de tu CPU.
* El **pantallazo**\ :sup:`3`, con los procesos que se están ejecutando, con el botón **Finalizar tarea** a la vista.
* El **pantallazo**\ :sup:`4`, con el Monitor de recursos.

**Hardware y software**

* **2.1** Abre la información del sistema con el comando ``msinfo32``. Esta herramienta muestra un resumen del equipo (sistema operativo, procesador, BIOS, memoria) y, en el árbol de la izquierda, el detalle de los recursos de hardware, los componentes y el entorno de software. Escribe:

  * El procesador.
  * La versión y fecha de la BIOS.
  * La memoria física total.

* **2.2** Abre la herramienta de diagnóstico de DirectX con el comando ``dxdiag``. Si te pregunta si quieres comprobar las firmas de los controladores, pulsa **No**. Esta herramienta informa de los componentes y controladores de DirectX instalados. Busca y escribe:

  * En la pestaña **Sistema**, la versión de DirectX.
  * En la pestaña **Sistema**, la arquitectura del sistema operativo: x64 o x86 (es decir, 64 bits o 32 bits).
  * En la pestaña **Pantalla**, el nombre del adaptador.

**CPU-Z**

`CPU-Z <https://www.cpuid.com/softwares/cpu-z.html>`__ es una aplicación gratuita para Windows que muestra información del procesador, la memoria y la placa base: nombre, número y nombre en clave del procesador, etc.

No está en Microsoft Store: descárgala de su página web e instálala. Ábrela dos veces para tener a la vista la pestaña **CPU** y la pestaña **Bench**, y pulsa **Bench CPU**.

**Ayuda**: la página de descarga es un poco liosa y tiene mucha publicidad. Elige el instalador en inglés (*setup · english*), pulsa el botón **DOWNLOAD NOW!** e instálalo con las opciones por defecto:

.. image:: imagenes/conf1_cpuz_descarga.png

Sube el **pantallazo**\ :sup:`5`, en el que se vean los datos de la CPU, el resultado del *benchmark* y la carpeta con tunombre, como este:

.. image:: imagenes/conf1_cpuz.png

Cuando hayas subido el pantallazo, desinstala CPU-Z:

* Inicio / Configuración / Aplicaciones / Aplicaciones instaladas.
* Busca **CPUID CPU-Z** en la lista, pulsa los tres puntos (**…**) de su derecha y elige **Desinstalar**.

Sube el **pantallazo**\ :sup:`6`, justo antes de pulsar **Desinstalar**, en el que se vea tunombre en la cuenta de usuario, como este:

.. image:: imagenes/conf1_cpuz_desinstalar.png

**WinDirStat**

WinDirStat (https://windirstat.net/) analiza qué es lo que más ocupa en las unidades de disco. Descárgalo y analiza el disco duro.

Sube el **pantallazo**\ :sup:`7`, con el resultado del análisis y tu carpeta de usuario (``C:\Users\tunombre``) seleccionada, como este:

.. image:: imagenes/conf1_windirstat.png

Responde:

* **2.3** ¿Bajo qué licencia está publicado?
* **2.4** ¿Existe una versión para Linux y macOS?

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-2-escritorio-y-explorador"><summary>Ejercicio 3: Escritorio y explorador</summary>


**Acceso directo en el escritorio**

* Crea un acceso directo a la calculadora en el escritorio. La calculadora se abre con el comando ``calc.exe``.
* Sube el **pantallazo**\ :sup:`1`.

**Opciones de Windows**

* **3.1** Cambia el protector de pantalla y configúralo para que el monitor se apague a los 15 minutos y los discos duros no se apaguen nunca. ¿Cómo lo has hecho?
* Haz que se vean los archivos ocultos.
* Comprime la carpeta con tunombre que tienes en el escritorio.
* Abre el explorador y ve a ``C:\Usuarios\tunombre``.

Sube el **pantallazo**\ :sup:`2`, en el que se vea lo que está recuadrado en rojo en este: la carpeta comprimida en el escritorio, la ruta, y la carpeta ``AppData`` y el fichero ``NTUSER.DAT``, que están ocultos.

.. image:: imagenes/conf2_ocultos.png

**Búsquedas**

Consulta el apartado :ref:`Explorador de Windows` y responde:

* **3.2** Busca todos los archivos de C: que empiecen por **no** y acaben por **exe**. ¿Cómo lo has hecho?
* **3.3** ¿Cómo buscarías todos los ficheros de ``C:\Windows`` (incluidas las subcarpetas) que empiecen por **M**, con cualquier extensión?
* **3.4** ¿Cómo buscarías todos los ficheros creados hace un mes?
* **3.5** ¿Cómo buscarías todos los ficheros de ``C:\Windows`` (incluidas las subcarpetas) que contengan la palabra **Multimedia**?
* **3.6** ¿Cómo buscarías todos los ficheros creados entre el 1 de enero de 1999 y hoy que contengan la palabra **Screen**?
* **3.7** ¿Cómo buscarías todos los ficheros con un tamaño máximo de 300 KB?

**La papelera**

* Dentro de la carpeta con tunombre que tienes en el escritorio, crea la siguiente estructura de carpetas:

  .. image:: imagenes/conf2_carpeta_tunombre.png

* Selecciona la carpeta con tunombre con el ratón y pulsa **Supr**.
* Abre la papelera y sube el **pantallazo**\ :sup:`3`, antes de restaurarla, en el que se vean la carpeta con tunombre, su **Ubicación original** y su **Fecha eliminación**, como este:

  .. image:: imagenes/conf2_papelera.png

* Restáurala. **3.8** ¿Cuánto espacio disponible tiene la papelera?
* Vuelve a seleccionar la carpeta con tunombre en el escritorio y pulsa **Mayús + Supr**. **3.9** ¿Puedes volver a restaurarla?

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-3-equipo-y-red"><summary>Ejercicio 4: Equipo y red</summary>


**Cambiar el nombre del equipo**

* Abre una terminal (**Win+R** y escribe ``cmd``) y ejecuta el comando ``hostname``.
* Cambia el nombre del equipo por **PC-tuapellido1**:

  * Inicio / Configuración / Sistema / Información
  * Cambiar el nombre de este equipo

* Reinicia el equipo y vuelve a ejecutar ``hostname``. El nombre nuevo tiene que verse en el pantallazo del apartado siguiente.

.. _windows_ip_estatica:

**Dirección IPv4 estática**

Pon la máquina virtual en **adaptador puente** y configura en Windows:

* Dirección IP: 10.4.X.Y/8 (máscara 255.0.0.0)
* Puerta de enlace: 10.0.0.2
* DNS: 8.8.8.8

Si usas un portátil, déjalo en DHCP.

Comprueba la configuración en la máquina virtual con ``ipconfig``, que tiene salida a internet con ``ping -n 2 www.google.com`` y el nombre del equipo con ``hostname``. En el anfitrión, ejecuta también ``ipconfig``.

Sube el **pantallazo**\ :sup:`1`, en el que se vean a la vez el anfitrión y la máquina virtual, como este:

.. image:: imagenes/conf3_ip_estatica.png

Tiene que verse lo que está recuadrado en rojo:

* En el anfitrión, ``ipconfig`` y su dirección IPv4.
* En la máquina virtual, ``ipconfig`` y su dirección IPv4, el ``ping`` con las respuestas y ``hostname`` con **PC-tuapellido1**.
* En la configuración de la tarjeta de red de la máquina virtual, la IP, la máscara, la puerta de enlace y el DNS puestos a mano.

**Ping y cortafuegos**

Por defecto, el cortafuegos de Windows no responde al ``ping`` que llega de otros equipos.

* Desde el anfitrión, haz ``ping`` a la IP de la máquina virtual (10.4.X.Y). **4.1** ¿Responde?

En la máquina virtual, crea una regla de entrada en el cortafuegos que permita el ``ping``:

#. Abre el cortafuegos con ``wf.msc``, selecciona **Reglas de entrada** y, a la derecha, pulsa **Nueva regla…** En **Tipo de regla**, elige **Personalizada**:

   .. image:: imagenes/conf3_firewall1.png
      :scale: 60 %

#. Programa: **Todos los programas**.
#. Protocolo y puertos: en **Tipo de protocolo** elige **ICMPv4** y pulsa **Personalizar…**; marca **Tipos específicos de ICMP** y, dentro, **Solicitud de eco**:

   .. image:: imagenes/conf3_firewall2.png
      :scale: 60 %

#. Ámbito: deja **Cualquier dirección IP** en las dos listas.
#. Acción: **Permitir la conexión**.
#. Perfil: deja marcados **Dominio**, **Privado** y **Público**.
#. Nombre: **Ping tunombre**, y pulsa **Finalizar**:

   .. image:: imagenes/conf3_firewall3.png
      :scale: 60 %

Vuelve a hacer ``ping`` desde el anfitrión y sube el **pantallazo**\ :sup:`2`, en el que se vean el ``ping`` sin respuesta, el ``ping`` con respuesta y la regla **Ping tunombre** en **Reglas de entrada**, como este:

.. image:: imagenes/conf3_firewall_ping.png

* **4.2** Windows ya trae una regla para esto, deshabilitada. Búscala en **Reglas de entrada** de ``wf.msc`` (contiene "ICMPv4" en el nombre). ¿Cómo se llama?

.. note::

   La misma regla se puede crear con un comando, desde el Símbolo del sistema como administrador:

   .. code-block:: bat

      netsh advfirewall firewall add rule name="Ping tunombre" protocol=icmpv4:8,any dir=in action=allow

   ``icmpv4:8`` es el tipo 8 de ICMP, la solicitud de eco que envía ``ping``.

**Escritorio remoto**

Conéctate a Windows por escritorio remoto. Antes tienes que habilitarlo en Configuración / Sistema / Escritorio remoto. Windows 11 Home no admite conexiones de escritorio remoto, y la cuenta con la que te conectes tiene que tener contraseña.

* Si te conectas desde Linux:

  .. image:: imagenes/conf2_rdp_linux.png

* Si te conectas desde Windows, abre en el anfitrión el programa **Conexión a Escritorio remoto** de una de estas formas:

  * Escribe "Conexión a Escritorio remoto" en el menú Inicio.
  * Pulsa **Win+R** y escribe ``mstsc``.

  En **Equipo**, escribe la IP de la máquina virtual (10.4.X.Y), no su nombre, y pulsa **Conectar**. Como usuario, pon **tunombre** y su contraseña. Fíjate bien en la IP: si te equivocas, sale el error 0x204 ("Escritorio remoto no se puede conectar al equipo remoto").

  **Ayuda**: así se ve el escritorio remoto activado en la máquina virtual y la conexión desde el anfitrión:

  .. image:: imagenes/conf3_rdp_windows.png
     :scale: 60 %

  También puedes abrirlo directamente con la IP: ``mstsc /v:10.4.X.Y``.

  Si la ventana remota sale demasiado grande, antes de conectar pulsa **Mostrar opciones**, ve a la pestaña **Pantalla** y baja la resolución con el control deslizante. Con la conexión ya abierta, **Ctrl+Alt+Pausa** alterna entre pantalla completa y ventana.

* Dentro de la sesión remota, abre PowerShell y ejecuta ``ipconfig``, ``query session``, ``whoami`` y ``netstat -an | findstr 3389``. En el anfitrión, ejecuta también ``netstat -an | findstr 3389`` e ``ipconfig``.
* Sube el **pantallazo**\ :sup:`3`, en el que se vean la ventana del escritorio remoto y la terminal del anfitrión, como este:

  .. image:: imagenes/conf3_rdp_sesion.png

  Tiene que verse lo que está recuadrado en rojo:

  * En el título de la ventana, la IP a la que te has conectado.
  * En la máquina virtual: su IP; tu sesión ``rdp-tcp#0`` con el usuario tunombre en estado **Activo**; ``whoami`` con el equipo y el usuario, y la conexión **ESTABLISHED** de ``netstat``.
  * En el anfitrión: la misma conexión **ESTABLISHED** vista desde el otro lado y su IP.

  ``netstat -an`` muestra las conexiones de red del equipo (``-a``, todas; ``-n``, con IP y puerto en número, sin traducir a nombres) y ``findstr 3389`` deja solo las líneas del puerto 3389, que es el del escritorio remoto. Cada línea tiene el protocolo, la dirección local, la dirección remota y el estado:

  * ``0.0.0.0:3389 … LISTENING``: la máquina virtual está **escuchando** en el puerto 3389 en todas sus IP, esperando conexiones.
  * ``10.4.X.Y:3389  10.2.X.Y:63341  ESTABLISHED``: la conexión **establecida** entre el puerto 3389 de la máquina virtual y un puerto alto del anfitrión, que Windows elige al azar para cada conexión.
  * En el anfitrión aparece la misma conexión al revés: su dirección local es la del puerto alto y la remota es la de la máquina virtual con el puerto 3389.
  * Las líneas ``UDP`` son porque el escritorio remoto también usa UDP en el puerto 3389 para ir más fluido.

**Resolución de nombres**

Consulta el apartado :ref:`Resolución de nombres en Windows` y responde:

* **4.3** Ejecuta ``ipconfig /all``. ¿Qué servidores DNS tiene configurados tu tarjeta de red?
* **4.4** Ejecuta ``nslookup www.educa.madrid.org``. ¿Qué servidor ha respondido y qué IP tiene ese nombre?
* **4.5** Ejecuta ``nslookup www.educa.madrid.org 1.1.1.1``. ¿Qué ha cambiado en la respuesta?

Ahora vas a dar un nombre a tu equipo sin usar el DNS:

* Abre el Bloc de notas como administrador y añade al final del fichero ``C:\Windows\System32\drivers\etc\hosts`` una línea con tu IP y el nombre **tunombre.aula**:

  .. code-block:: text

     10.4.X.Y    tunombre.aula

  Si usas un portátil con DHCP, pon la IP que te muestre ``ipconfig``.

* Ejecuta ``ping tunombre.aula`` y ``nslookup tunombre.aula``.
* Sube el **pantallazo**\ :sup:`4`, donde se vean el contenido del fichero hosts y el resultado de los dos comandos.

Responde:

* **4.6** ¿Por qué ``ping`` encuentra el nombre y ``nslookup`` no?
* **4.7** Ejecuta ``ipconfig /displaydns`` y después ``ipconfig /flushdns``. ¿Qué hace cada uno?

**NAT y reenvío de puertos**

Hasta ahora la máquina virtual estaba en **adaptador puente**, como un equipo más de la red de clase, y por eso el anfitrión llegaba a ella directamente. Ahora la vas a poner en **NAT**: VirtualBox coloca un router entre la máquina virtual y la red, así que la máquina virtual sale a internet, pero desde fuera (incluido el anfitrión) no se puede llegar a ella. Para eso está el **reenvío de puertos**: lo que llega a un puerto del anfitrión se redirige a un puerto de la máquina virtual. Consulta los modos de red en :ref:`VirtualBox`.

Cambia la red a NAT:

* Antes de nada, abre el Bloc de notas como administrador y borra del fichero ``C:\Windows\System32\drivers\etc\hosts`` la línea de **tunombre.aula** que añadiste en el apartado anterior: con NAT la máquina virtual va a cambiar de IP y esa línea dejaría de ser correcta.
* En VirtualBox, en Configuración / Red / Adaptador 1, cambia **Conectado a** por **NAT**. Se puede hacer con la máquina encendida.
* En Windows, la IP fija 10.4.X.Y ya no sirve: en Configuración / Red e Internet / Ethernet, pon **Asignación de IP** y **Asignación de servidor DNS** en **Automático (DHCP)**.
* Ejecuta ``ipconfig /all`` y ``ping -n 2 www.google.com``.

Responde:

* **4.8** ¿Qué IP, puerta de enlace y servidor DNS tiene ahora la máquina virtual? ¿Quién se los ha dado?
* **4.9** Desde el anfitrión, haz ``ping`` a la IP de la máquina virtual. ¿Responde? ¿Y el ``ping`` a internet desde la máquina virtual?

Ahora crea el reenvío de puertos para el escritorio remoto. En VirtualBox, en Configuración / Red / Adaptador 1 / **Avanzadas** / **Reenvío de puertos**, añade esta regla:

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
     - 10.0.2.15
     - 3389

Es decir, lo que llegue al puerto 33389 del anfitrión se manda al puerto 3389 (escritorio remoto) de la máquina virtual. No se usa el 3389 en el anfitrión porque puede estar ocupado por su propio escritorio remoto.

* Conéctate desde el anfitrión con **Conexión a Escritorio remoto**, poniendo en **Equipo** ``127.0.0.1:33389``:

  .. image:: imagenes/conf3_nat_mstsc.png

* Dentro de la sesión remota, ejecuta ``ipconfig`` y ``netstat -an | findstr 3389``. En el anfitrión, ejecuta también ``netstat -an | findstr 3389``, que muestra tanto el puerto 3389 como el 33389.
* Sube el **pantallazo**\ :sup:`5`, como este:

  .. image:: imagenes/conf3_nat_rdp.png

  Tiene que verse lo que está recuadrado en rojo:

  * En el título de la ventana, la conexión a ``127.0.0.1:33389``.
  * En la máquina virtual: su IP 10.0.2.15, la puerta de enlace 10.0.2.2 y la conexión **ESTABLISHED** al puerto 3389. Fíjate en que la conexión no llega desde la IP del anfitrión, sino desde la **10.0.2.2**: es el router de VirtualBox, que recibe la conexión en el puerto 33389 del anfitrión y la abre de nuevo hacia la máquina virtual en su nombre. La máquina virtual nunca ve al anfitrión directamente; solo ve a su router.
  * En el anfitrión: el puerto 33389 en **LISTENING** (es VirtualBox, esperando para reenviar) y la conexión **ESTABLISHED** de ``mstsc`` contra él.
  * En VirtualBox, la regla de reenvío de puertos.

**Ayuda**: al cambiar de red, Windows puede considerarla una red nueva y ponerla como **pública**. Si no conecta, pon la red como **privada** en Configuración / Red e Internet / Ethernet.

**SSH por el puerto 2222**

Vas a añadir un segundo reenvío de puertos, esta vez para conectarte a la máquina virtual por ``ssh``. Windows 11 trae el cliente de ``ssh``, pero el **servidor OpenSSH** hay que instalarlo.

*Instalar el servidor OpenSSH en la máquina virtual*

#. Inicio / Configuración / Sistema / **Características opcionales** y pulsa **Ver características**.
#. Busca **Servidor OpenSSH**, márcalo y pulsa **Siguiente** e **Instalar**. Tarda un poco, porque lo descarga de internet:

   .. image:: imagenes/conf3_openssh.png
      :scale: 60 %

Al instalarlo, Windows crea también la regla del cortafuegos que abre el puerto 22. Para verla, abre el cortafuegos (pulsa **Win+R** y escribe ``wf.msc``, o busca "Windows Defender Firewall con seguridad avanzada" en el menú Inicio) y, en **Reglas de entrada**, busca la de OpenSSH. Si después no puedes conectarte, mira su columna **Perfil**: si no incluye **Público**, haz doble clic en la regla (**OpenSSH SSH Server (sshd)**) y márcalo en la pestaña **Opciones avanzadas**:

.. image:: imagenes/conf3_sshd_cortafuegos.png
   :scale: 60 %

*Arrancar el servidor*

El servidor de ``ssh`` es un servicio de Windows, **sshd**, que se instala detenido. Arráncalo desde la consola de servicios:

#. Pulsa **Win+R** y escribe ``services.msc``.
#. Busca **OpenSSH SSH Server** y haz doble clic sobre él.
#. En **Tipo de inicio**, elige **Automático**, para que arranque solo con Windows.
#. Pulsa **Iniciar** y después **Aceptar**. En la lista, su estado tiene que ser **En ejecución**:

   .. image:: imagenes/conf3_sshd_servicio.png
      :scale: 60 %

*Reenvío de puertos y conexión*

* En VirtualBox, en Configuración / Red / Adaptador 1 / **Avanzadas** / **Reenvío de puertos**, añade una segunda regla:

  .. list-table::
     :header-rows: 1

     * - Nombre
       - Protocolo
       - IP anfitrión
       - Puerto anfitrión
       - IP invitado
       - Puerto invitado
     * - SSH
       - TCP
       - 127.0.0.1
       - 2222
       - 10.0.2.15
       - 22

* Desde una terminal del anfitrión (sirve igual en Windows y en Linux), conéctate con el usuario tunombre y su contraseña. La primera vez te preguntará si confías en la huella del servidor: responde ``yes``.

  .. code-block:: bat

     ssh -p 2222 tunombre@127.0.0.1

  **Ayuda**: puede que en vez de pedirte la contraseña salga ``WARNING: REMOTE HOST IDENTIFICATION HAS CHANGED!`` y ``Host key verification failed``:

  .. image:: imagenes/conf3_ssh_huella.png

  Qué pasa: la primera vez que te conectas a un servidor, ``ssh`` guarda su **huella** (la clave pública con la que se identifica el servidor) en el fichero ``known_hosts`` de tu usuario (``C:\Users\tuusuario\.ssh\known_hosts``), asociada a la IP y al puerto. En las conexiones siguientes la compara, y si no coincide se niega a conectar: podría ser otra máquina haciéndose pasar por el servidor para robarte la contraseña (un ataque *man-in-the-middle*). Aquí no es un ataque: en ``127.0.0.1`` y el puerto 2222 antes respondía otra máquina (por ejemplo, Ubuntu Server de los ejercicios de VirtualBox) y ahora responde Windows.

  Cómo se corrige: borra la huella antigua con ``ssh-keygen -R``. Te dice en qué línea estaba y guarda una copia del fichero como ``known_hosts.old``:

  .. code-block:: bat

     ssh-keygen -R "[127.0.0.1]:2222"

  Vuelve a conectarte: como ya no tiene huella guardada, te pregunta si confías en la nueva; responde ``yes`` y escribe la contraseña.

* Dentro de la sesión de ``ssh``, ejecuta ``hostname`` y ``netstat -an | findstr :22``.
* Sube el **pantallazo**\ :sup:`6`, como este:

  .. image:: imagenes/conf3_ssh_sesion.png

  Tiene que verse lo que está recuadrado en rojo:

  * El comando ``ssh`` con el puerto 2222 y la respuesta ``yes`` a la huella.
  * El indicador ``tunombre@PC-tuapellido1`` y la salida de ``hostname``, que demuestran que estás dentro de la máquina virtual.
  * La conexión **ESTABLISHED** al puerto 22.

Responde:

* **4.10** En el ``netstat`` de la máquina virtual, ¿desde qué IP y a qué puerto llega la conexión de ``ssh``? ¿Por qué es el 22 y no el 2222?
* **4.11** ¿Qué diferencia hay entre conectarte por escritorio remoto y por ``ssh``?

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-4-discos-y-copias-de-seguridad"><summary>Ejercicio 5: Discos y copias de seguridad</summary>


**Disco duro nuevo**

* Con la máquina de Windows 11 apagada, en Configuración / Almacenamiento añade un disco nuevo de **100 GB** reservado dinámicamente.
* Llámalo ``tunombre.vdi``, selecciónalo y marca **Conectable en caliente**:

  .. image:: imagenes/conf4_disco_virtualbox.png
     :scale: 60 %

  Fíjate en que el disco es de 100 GB (**Virtual size**), pero el fichero solo ocupa 2 MB en el anfitrión (**Actual size**).
* Arranca Windows y busca en Inicio **Crear y formatear particiones del disco duro** (es ``diskmgmt.msc``, consulta :ref:`Administración de discos`).
* Al abrirlo, Windows detecta el disco nuevo y pide inicializarlo: elige **GPT (tabla de particiones GUID)**.
* Haz clic con el botón derecho en el espacio **No asignado** del disco nuevo, **Nuevo volumen simple…**, usa todo el tamaño, asígnale la letra **E:** y dale formato NTFS con la etiqueta "tunombre".
* Sube el **pantallazo**\ :sup:`1`, como este:

  .. image:: imagenes/conf4_disco_E.png
     :scale: 60 %

  Tiene que verse lo que está recuadrado en rojo: el volumen **tunombre (E:)** de unos 100 GB en NTFS, en la lista y en el **Disco 1**.

Algunas explicaciones:

* **GPT o MBR**: MBR es el formato antiguo y solo admite discos de hasta 2 TB y 4 particiones primarias; GPT admite discos mucho más grandes y hasta 128 particiones, y es el que usan los equipos con UEFI.
* **Reservado dinámicamente**: el fichero ``.vdi`` del anfitrión empieza casi vacío y crece a medida que se escriben datos, hasta los 100 GB como máximo.
* **Conectable en caliente**: el disco se puede conectar y desconectar con la máquina virtual encendida, como un disco USB.

**Reducir y extender un volumen**

Un volumen se puede hacer más pequeño o más grande sin perder lo que tiene dentro. Antes de empezar, crea en E: un archivo ``tunombre.txt`` y escribe dentro la fecha, la hora y tunombre, por ejemplo:

.. image:: imagenes/conf4_tunombre_txt.png
   :scale: 60 %

* En ``diskmgmt.msc``, haz clic con el botón derecho en E:, **Reducir volumen…**, y redúcelo en **10240** MB (10 GB). Al final del disco quedan 10 GB **No asignados**.
* En ese espacio, crea un **Nuevo volumen simple** de **5120** MB (5 GB), con la letra **F:**, formato NTFS y la etiqueta "tunombre F".
* Haz clic con el botón derecho en F:, **Extender volumen…**, y añádele los 5 GB que quedan libres. F: tiene que quedar con 10 GB.
* Abre ``E:\tunombre.txt`` y comprueba que sigue ahí.
* Sube el **pantallazo**\ :sup:`2`, como este:

  .. image:: imagenes/conf4_reducir_extender.png
     :scale: 60 %

  Tiene que verse lo que está recuadrado en rojo:

  * En ``diskmgmt.msc``, los volúmenes **E:** (unos 90 GB) y **F:** (10 GB), en la lista y en el **Disco 1**.
  * ``tunombre.txt`` en E: y su contenido, con la fecha y la hora en que lo creaste: está creado antes de reducir E: y sigue ahí.

Al reducir E: no se pierde nada, porque solo se quita espacio libre del final del volumen. En cambio, E: ya no se podría extender: Windows solo extiende un volumen con espacio **No asignado** que esté justo detrás de él, y detrás de E: está F:.

**Historial de archivos**

El **Historial de archivos** copia cada cierto tiempo las carpetas de tu usuario (Escritorio, Documentos, Imágenes…) en otra unidad y guarda **varias versiones** de cada archivo. Así puedes recuperar un archivo borrado o volver a una versión anterior de un archivo que has cambiado. Consulta :ref:`Copia de seguridad y restauración`.

Ábrelo: escribe "Historial de archivos" en el menú Inicio (se abre en el Panel de control).

* Crea en el **escritorio** un archivo ``tunombre_escritorio.txt`` con la fecha, la hora, tunombre y "versión 1" (por ejemplo, "Archivo creado en el escritorio 17/11/2026 12:13 por tunombre versión 1"). Se crea en el escritorio y no en E: porque el Historial de archivos solo copia las carpetas de tu usuario (Bibliotecas, Escritorio, Contactos y Favoritos), no la unidad E:, que es donde guarda las copias.
* A la izquierda, pulsa **Seleccionar unidad**, elige la unidad E: que has creado en el apartado anterior y acepta. Después pulsa **Activar** y, cuando ponga **Historial de archivos activado**, pulsa **Ejecutar ahora** para hacer la primera copia:

  .. image:: imagenes/conf4_historial.png
     :scale: 60 %

* En **Configuración avanzada**, mira cada cuánto guarda las copias y cuánto tiempo las conserva.
* Espera un minuto, para que cada copia tenga una hora distinta. Cambia el texto de ``tunombre_escritorio.txt`` por "versión 2", con la fecha y la hora nuevas, guárdalo y vuelve a pulsar **Ejecutar ahora**.
* Espera otro minuto y haz lo mismo con "versión 3": cambia el texto, guárdalo y pulsa **Ejecutar ahora**. Ya tienes tres copias, cada una con una versión del archivo.
* Borra ``tunombre_escritorio.txt`` de forma permanente (**Mayús+Supr**), para que no esté ni en la papelera.

Recupera la última versión (la 3):

* En el Historial de archivos, pulsa **Restaurar archivos personales**. Se abre en la copia más reciente; arriba se ven su fecha y su hora y cuál es (por ejemplo, "4 de 4").
* Entra en **Escritorio**, selecciona ``tunombre_escritorio.txt`` y pulsa el botón verde:

  .. image:: imagenes/conf4_historial_restaurar.png
     :scale: 60 %

* Abre ``tunombre_escritorio.txt`` en el escritorio: tiene que poner "versión 3".

Ahora recupera una versión anterior (la 2):

#. Pulsa otra vez **Restaurar archivos personales**, entra en **Escritorio** y haz doble clic en ``tunombre_escritorio.txt``. Se abre una vista previa con su contenido, sin restaurarlo. Arriba pone cuántas versiones distintas del archivo hay guardadas ("3 de 3" es la última):

   .. image:: imagenes/conf4_historial_v3.png
      :scale: 60 %

#. Pulsa la flecha de la izquierda hasta que el contenido ponga "versión 2" y pulsa el botón verde.
#. Como el archivo ya existe en el escritorio, Windows pregunta qué hacer: elige **Reemplazar el archivo en el destino**.
#. Abre ``tunombre_escritorio.txt`` en el escritorio: ahora tiene que poner "versión 2".

Sube el **pantallazo**\ :sup:`3`, como este:

.. image:: imagenes/conf4_historial_v2.png
   :scale: 60 %

Tiene que verse lo que está recuadrado en rojo: la fecha y la hora de la copia con "2 de 3", el contenido con "versión 2", la flecha con la que has retrocedido y el botón verde para restaurarla.

Responde:

* **5.1** ¿Cada cuánto hace la copia y cuánto tiempo la conserva, según la **Configuración avanzada**?
* **5.2** Busca en E: dónde guarda las copias. ¿En qué carpeta están?

**Imagen del sistema**

El Historial de archivos solo copia tus archivos. La **imagen del sistema** copia los volúmenes enteros que necesita Windows para arrancar (el sistema, los programas, la configuración y tus archivos), y sirve para dejar el equipo como estaba aunque el disco se estropee.

Crea la imagen:

* Abre el Panel de control (**Win+R** y escribe ``control``) y ve a **Sistema y seguridad / Copia de seguridad y restauración (Windows 7)**.
* A la izquierda, pulsa **Crear una imagen de sistema**.
* En **¿Dónde desea guardar la copia de seguridad?**, elige **En un disco duro** y la unidad E:.
* Fíjate en qué unidades se incluyen (no se pueden quitar las que hacen falta para arrancar Windows) y pulsa **Iniciar copia de seguridad**. Tarda un rato.
* Mientras se hace la copia, abre E: en el Explorador: aparece la carpeta ``WindowsImageBackup``, donde se guarda la imagen:

  .. image:: imagenes/conf4_imagen_sistema.png
     :scale: 60 %

* Al terminar pregunta si quieres crear un disco de reparación del sistema: di que **No**.

Restaura la imagen:

* Antes, haz una **instantánea** de la máquina virtual en VirtualBox, por si algo sale mal.
* Crea en el escritorio una carpeta llamada ``tunombre_despues``.
* Entra en el entorno de recuperación: **Configuración / Sistema / Recuperación / Inicio avanzado / Reiniciar ahora**.
* Ve a **Solucionar problemas / Opciones avanzadas / Ver más opciones de recuperación / Recuperación de imagen del sistema**. Se abre el asistente **Recrear la imagen del equipo**, que busca solo la imagen más reciente. Sube el **pantallazo**\ :sup:`4`, como este:

  .. image:: imagenes/conf4_restaurar_imagen.png
     :scale: 60 %

  Tiene que verse lo que está recuadrado en rojo:

  * El aviso de que **todo el contenido del equipo se reemplazará** con la imagen: lo que hayas hecho después de crearla se pierde.
  * La **ubicación** de la imagen, con la etiqueta tunombre de tu disco. La letra puede no ser E:, porque el entorno de recuperación es un Windows reducido que reparte las letras a su manera (aquí sale como D:); por eso hay que fijarse en la etiqueta.
  * La **fecha y hora** de la imagen, que tiene que ser la de cuando la creaste.
  * El nombre del **equipo** del que se hizo la imagen.

* Pulsa **Siguiente** y sigue el asistente sin marcar **Formatear y volver a crear particiones de discos**: no hace falta y podría borrar otros volúmenes, como F:. Al final, el equipo se reinicia.
* Cuando Windows arranque, mira el escritorio.

Responde:

* **5.3** ¿Qué ha pasado con la carpeta ``tunombre_despues``? ¿Por qué?
* **5.4** ¿Qué diferencia hay entre la imagen del sistema, el Historial de archivos y un punto de restauración?
* **5.5** ¿Por qué la imagen no puede guardarse en la unidad C:?

**Guest Additions de VirtualBox**

Las **Guest Additions** son unos controladores y programas de VirtualBox que se instalan dentro de la máquina virtual. Con ellas:

* La pantalla se ajusta al tamaño de la ventana y va más fluida, porque Windows usa el controlador de vídeo de VirtualBox en vez de uno genérico.
* El ratón entra y sale de la ventana sin quedarse capturado (ya no hace falta la tecla **Ctrl derecha**).
* Se puede compartir el portapapeles y arrastrar archivos entre el anfitrión y la máquina virtual (**Dispositivos / Portapapeles compartido / Bidireccional**).
* Se pueden usar carpetas compartidas con el anfitrión.
* La hora de la máquina virtual se sincroniza con la del anfitrión.

Descárgalas e instálalas:

#. Mira tu versión de VirtualBox en **Ayuda / Acerca de VirtualBox**. Las Guest Additions tienen que ser de la misma versión.
#. Ve a ``https://download.virtualbox.org/virtualbox/<versión>/`` (por ejemplo, https://download.virtualbox.org/virtualbox/7.2.20/) y descarga ``VBoxGuestAdditions_<versión>.iso``.
#. En **Configuración / Almacenamiento** de la máquina virtual, selecciona la unidad óptica (pone **Vacío**) y, con el icono del disco de la derecha, elige el ``.iso`` que has descargado:

   .. image:: imagenes/conf4_guest_additions.png
      :scale: 60 %

#. En Windows, abre la unidad de CD en el Explorador, ejecuta ``VBoxWindowsAdditions.exe``, deja las opciones por defecto, acepta instalar los controladores de Oracle y reinicia.

También puedes hacerlo desde la ventana de la máquina virtual, en **Dispositivos / Insertar imagen de CD de las "Guest Additions"…**: VirtualBox mete el ``.iso`` que trae (o lo descarga) sin pasar por la web.

**Copia de seguridad de los controladores**

Ahora que tienes instaladas las Guest Additions, haz una copia de sus controladores. Con la herramienta DISM puedes exportar a una carpeta los controladores instalados. Si reinstalas Windows, puedes volver a instalarlos desde esa carpeta (en otra partición, un USB o un disco externo) sin programas de terceros.

#. Abre PowerShell como administrador: haz clic con el botón derecho en el botón de Inicio y elige **Terminal (Administrador)**, o busca "PowerShell" en el menú Inicio y pulsa **Ejecutar como administrador**. En el título de la ventana tiene que poner **Administrador**.
#. Ejecuta:

   .. code-block:: bat

      dism /online /export-driver /destination:e:\Controladores

#. Abre ``E:\Controladores`` en el Explorador y sube el **pantallazo**\ :sup:`5`, como este:

   .. image:: imagenes/conf4_dism.png
      :scale: 60 %

   Tiene que verse lo que está recuadrado en rojo:

   * **Administrador** en el título de la ventana: sin permisos de administrador, DISM no funciona.
   * El comando ``dism``: ``/online`` indica que trabaja sobre el Windows que está en marcha (no sobre una imagen guardada), ``/export-driver`` que exporte los controladores y ``/destination`` la carpeta donde dejarlos.
   * La salida, con cada paquete exportado. Windows guarda los controladores que no son suyos con un nombre ``oemN.inf`` (``oem0.inf``, ``oem1.inf``…); DISM los exporta con su nombre original.
   * La carpeta ``E:\Controladores``, con una subcarpeta por controlador (el nombre del ``.inf``, la arquitectura ``amd64`` y un código). Los recuadrados son los de las Guest Additions: ``vboxguest`` es el controlador principal de VirtualBox y ``vboxwddm`` el de la pantalla. Los otros dos (``prnms009``, la impresora **Microsoft Print to PDF**, y ``voiceclarityep``, un componente de audio) ya estaban antes de instalarlas.

.. note::

   DISM solo exporta los controladores que no vienen dentro de Windows (los ``oemN.inf``). Sin las Guest Additions, en una máquina virtual salen muy pocos; con ellas tienen que aparecer también los de VirtualBox (sus nombres empiezan por ``vbox``).

Ahora instala los controladores desde la copia, como harías después de reinstalar Windows. En la misma ventana de PowerShell como administrador, ejecuta:

.. code-block:: powershell

   pnputil /add-driver E:\Controladores\*.inf /subdirs /install

``pnputil`` añade al sistema los controladores de los ficheros ``.inf``; ``/subdirs`` busca también en las subcarpetas (DISM guarda cada controlador en una) e ``/install`` los instala en los dispositivos que los usan.

Sube el **pantallazo**\ :sup:`6`, como este:

.. image:: imagenes/conf4_pnputil.png
   :scale: 60 %

Tiene que verse lo que está recuadrado en rojo:

* **Administrador** en el título y el comando ``pnputil``.
* Los dos controladores de las Guest Additions. Como ya estaban instalados, dice **ya existe en el sistema**; en un Windows recién instalado los añadiría. **Nombre publicado** es el nombre ``oemN.inf`` que Windows le da dentro del sistema, y la última línea dice en qué dispositivo se usa: ``VEN_80EE`` es el código del fabricante, VirtualBox; ``DEV_CAFE`` es el dispositivo de servicio de VirtualBox (``vboxguest``) y ``DEV_BEEF`` su tarjeta gráfica (``vboxwddm``).
* El resumen final: cuántos paquetes ha encontrado en la carpeta (**totales**) y cuántos ha agregado.

**Cifrado con BitLocker**

**BitLocker** cifra una unidad entera. Los permisos NTFS solo funcionan dentro de Windows: si alguien saca el disco y lo conecta a otro equipo, puede leerlo todo. Con BitLocker, sin la contraseña o la clave de recuperación solo ve datos cifrados. Lo vamos a usar en F:.

* En el Explorador, haz clic con el botón derecho en F:, **Mostrar más opciones / Activar BitLocker** (también está en Panel de control / Sistema y seguridad / Cifrado de unidad BitLocker).
* Marca **Usar una contraseña para desbloquear la unidad** y escribe una contraseña de **al menos 8 caracteres** (por ejemplo, ``@lumn0123``).
* Guarda la **clave de recuperación** en un archivo, en una carpeta ``E:\clave`` (no te deja guardarla en la misma unidad que cifras).
* Elige **Cifrar solo el espacio en disco utilizado** y el modo **Compatible**, pulsa **Iniciar cifrado** y espera a que termine:

  .. image:: imagenes/conf4_bitlocker_clave.png
     :scale: 60 %

* Crea en F: una carpeta ``tunombre_apellido`` y reinicia Windows.
* Abre el Explorador: F: aparece con un candado. Si haces doble clic, pide la contraseña:

  .. image:: imagenes/conf4_bitlocker_contrasena.png
     :scale: 60 %

* Imagina que la has olvidado: pulsa **Más opciones / Escribir la clave de recuperación**. Abre el archivo de ``E:\clave``, comprueba que su **Identificador** empieza igual que el **Id. de clave** que te muestra BitLocker, copia la **clave de recuperación** y pulsa **Desbloquear**.
* Sube el **pantallazo**\ :sup:`7`, como este:

  .. image:: imagenes/conf4_bitlocker_recuperacion.png
     :scale: 60 %

  Tiene que verse lo que está recuadrado en rojo:

  * BitLocker pidiendo la **clave de recuperación de 48 dígitos**, con su **Id. de clave**.
  * En el archivo de ``E:\clave``, el **Identificador**, que coincide con el Id. de clave: así sabes que es la clave de esa unidad y no de otra.
  * La clave de recuperación, copiada del archivo en el cuadro de BitLocker.

* Comprueba que F: queda desbloqueada y ves tu carpeta:

  .. image:: imagenes/conf4_bitlocker_desbloqueada.png
     :scale: 60 %

Si pierdes la contraseña **y** la clave de recuperación, los datos de F: no se pueden recuperar de ninguna forma: por eso la clave se guarda fuera de la unidad cifrada (en otro disco, impresa o en la cuenta de Microsoft).

Abre ``diskmgmt.msc``: además de F:, también aparece C: como **Cifrado con BitLocker**, aunque no la has cifrado tú:

.. image:: imagenes/conf4_bitlocker_discos.png
   :scale: 80 %

Lo hace Windows 11 por su cuenta: desde la versión 24H2 activa el **cifrado del dispositivo** (que es BitLocker) al instalarse, si el equipo tiene **TPM 2.0** y **arranque seguro**, como esta máquina virtual. Con una cuenta de Microsoft, guarda la clave de recuperación en esa cuenta y activa la protección. Con una cuenta local, como la tuya, no tiene dónde guardarla: el disco queda cifrado, pero con la protección **desactivada**, esperando a que se active. Puedes verlo en PowerShell como administrador con:

.. code-block:: powershell

   manage-bde -status C:

En una máquina virtual no merece la pena tenerlo: cifrar y descifrar gasta CPU, y sin protección no sirve de nada. Busca cómo desactivar el cifrado del dispositivo en Windows 11 y quítalo de C:. El descifrado tarda un rato.

**Ayuda**: está en **Configuración / Privacidad y seguridad / Cifrado del dispositivo**. Mientras descifra, puedes seguir usando Windows:

.. image:: imagenes/conf4_cifrado_dispositivo.png
   :scale: 60 %

Cuando termine, ejecuta otra vez ``manage-bde -status C:`` en PowerShell como administrador y sube el **pantallazo**\ :sup:`8`, como este:

.. image:: imagenes/conf4_manage_bde.png
   :scale: 70 %

Tiene que verse lo que está recuadrado en rojo:

* El comando ``manage-bde -status C:``.
* **Estado de conversión**: **Descifrado completo**, con el **Porcentaje cifrado** al 0 %.
* **Estado de protección**: **Protección desactivada**.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-5-recuperacion-y-registro"><summary>Ejercicio 6: Recuperación y registro</summary>


**Punto de restauración**

Los puntos de restauración permiten devolver el sistema a una fecha anterior. Es útil si una actualización o un programa nuevo da problemas.

* En el cuadro de búsqueda de la barra de tareas, escribe **Crear un punto de restauración** y selecciónalo.
* La primera vez hay que activar la protección del sistema: selecciona la unidad C:, pulsa **Configurar**, marca **Activar protección del sistema**, reserva algo de espacio en **Uso máximo** (por ejemplo, un 5 %) y pulsa **Aceptar**:

  .. image:: imagenes/conf5_proteccion_sistema.png

* Pulsa **Crear**, escribe como descripción tunombre y la fecha actual, y pulsa **Crear** otra vez. Windows añade también la fecha y la hora automáticamente:

  .. image:: imagenes/conf5_crear_punto.png
     :scale: 80 %

* Instala 7-Zip (https://www.7-zip.org) y Notepad++ (https://notepad-plus-plus.org) con los instaladores de sus páginas web, no desde Microsoft Store.
* Crea una carpeta en el escritorio con la fecha y hora actual y tu nombre de usuario.
* Abre **Restaurar sistema** (``rstrui.exe``), elige tu punto de restauración y pulsa **Detectar programas afectados**.

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/conf5_punto_restauracion.png

En el pantallazo se tiene que ver:

* La descripción del punto de restauración con tunombre, y su fecha.
* 7-Zip y Notepad++ en la lista de programas que van a eliminarse.
* La carpeta del escritorio con la fecha, la hora y tu nombre de usuario.

Termina la restauración. El equipo se reinicia y, al volver a entrar, aparece este mensaje:

.. image:: imagenes/conf5_restauracion_completada.png

7-Zip y Notepad++ desaparecen porque se instalaron después del punto de restauración. En cambio, la carpeta del escritorio sigue ahí: los puntos de restauración guardan los programas, los controladores y el registro, pero no los archivos personales.

Ojo: si un programa se instala solo para tu usuario, va a tu carpeta personal (``C:\Users\tunombre\AppData\Local\Programs``). Como el punto de restauración no toca los archivos personales, no lo detecta como programa afectado y sigue instalado después de restaurar.

**Copia y modificación del registro**

Consulta el apartado :ref:`El registro de Windows` antes de empezar.

Antes de tocar el registro, haz una copia de la clave que vas a modificar:

#. En el menú Inicio, escribe ``regedit.exe`` y pulsa Intro. Si te pide contraseña de administrador o confirmación, dásela.
#. Ve a la clave ``HKEY_CLASSES_ROOT\Directory\Background\shell``.
#. Haz clic en **Archivo / Exportar**.
#. Guarda la copia como ``E:\shell.reg``.

Si algo sale mal, puedes volver atrás con **Archivo / Importar** y el archivo ``E:\shell.reg`` (o con doble clic sobre él).

También se puede hacer desde la línea de comandos con ``reg``. Por ejemplo, para exportar e importar la misma clave:

.. code-block:: none

   reg export "HKCR\Directory\Background\shell" E:\shell.reg
   reg import E:\shell.reg

Ahora vamos a añadir un programa al **menú contextual**. Es el menú que aparece al pulsar el botón derecho del ratón sobre algo, y se llama así porque sus opciones dependen del contexto, es decir, de dónde se pulse: sobre un archivo salen opciones como **Abrir** o **Copiar**, sobre una carpeta salen otras y sobre una zona vacía del escritorio salen **Ver**, **Ordenar por**, **Nuevo**, etc.

Cada uno de estos menús se guarda en una clave distinta del registro. El del fondo del escritorio y de las carpetas está en ``HKEY_CLASSES_ROOT\Directory\Background\shell``: cada subclave que hay dentro de ``shell`` es una opción del menú, y su subclave ``command`` indica el programa que se ejecuta al elegirla.


* Ve a la clave ``HKEY_CLASSES_ROOT\Directory\Background\shell``.
* Dentro de ``shell``, crea una clave nueva con el nombre del programa (por ejemplo, ``Notepad``) y, dentro de ella, otra clave llamada ``command``.
* La clave ``command`` tiene un valor **(Predeterminado)**. Haz doble clic sobre él y escribe, entre comillas, la ruta del ``.exe`` del programa:

  .. image:: imagenes/conf3_regedit_notepad.png

En Windows 11 la entrada nueva no sale en el menú contextual reducido: pulsa **Mostrar más opciones** (o **Mayús + F10**) para ver el menú completo.

Elige una aplicación distinta de Notepad que venga con Windows (por ejemplo, ``C:\Windows\System32\mspaint.exe``) o que esté instalada desde su página web, en ``C:\Program Files``. Las aplicaciones de Microsoft Store están en una carpeta protegida (``C:\Program Files\WindowsApps``) y no sirven. Crea su entrada en el menú contextual y sube el **pantallazo**\ :sup:`2`, como este:

.. image:: imagenes/conf3_menu_contextual.png

**Modo oscuro y extensiones**

* Activa el modo oscuro: en ``HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize``, cambia a ``0`` los valores ``AppsUseLightTheme`` (aplicaciones) y ``SystemUsesLightTheme`` (barra de tareas y menú Inicio).
* Muestra las extensiones de los archivos: en ``HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced``, cambia ``HideFileExt`` a ``0``.
* Cierra la sesión y vuelve a entrar para que se apliquen los cambios.

Sube el **pantallazo**\ :sup:`3`, donde se vea:

* La barra de tareas en modo oscuro.
* Un explorador en modo oscuro con algún archivo donde se vea la extensión (por ejemplo, ``desktop.reg`` o ``tunombre.txt``).
* tunombre.

Ahora vuelve al tema claro sin tocar el registro. Aunque **Configuración / Personalización** esté bloqueado por no tener Windows activado, se puede aplicar un **tema** abriendo su archivo ``.theme``. Pulsa **Win + R** y escribe:

.. code-block:: none

   C:\Windows\Resources\Themes\aero.theme

``aero.theme`` es el tema claro predeterminado de Windows 11; en la misma carpeta está ``dark.theme``, el oscuro. Un archivo ``.theme`` es un archivo de texto con el fondo, los colores, los sonidos y el puntero del ratón del tema (puedes abrirlo con el Bloc de notas para verlo). Al aplicarlo, Windows cambia los mismos valores del registro que has cambiado tú a mano: comprueba en ``regedit`` (**F5**) que ``AppsUseLightTheme`` y ``SystemUsesLightTheme`` vuelven a valer ``1``. El tema también cambia el fondo de escritorio por el suyo.

**Fondo de escritorio**

* Descarga dos imágenes relacionadas con la astronomía.
* Pon una de ellas como fondo de escritorio. Como Windows no está activado, **Configuración / Personalización** está bloqueado; hazlo desde el explorador:

  .. image:: imagenes/conf3_fondo.jpg

* En el registro, ve a ``HKEY_CURRENT_USER\Control Panel\Desktop``, haz clic con el botón derecho y elige **Exportar**. Guarda la copia en el escritorio con el nombre ``desktop.reg``.
* Cambia el valor ``WallPaper`` por la ruta de la otra imagen:

  .. image:: imagenes/conf3_wallpaper.png

  Para no equivocarte con la ruta, haz clic con el botón derecho sobre la imagen en el explorador y elige **Copiar como ruta de acceso** (o **Ctrl + Mayús + C**), y luego pégala quitando las comillas. Verás que la carpeta **Descargas** es en realidad ``C:\Users\tunombre\Downloads``: el explorador muestra los nombres de las carpetas del usuario traducidos (**Descargas**, **Escritorio**, **Documentos**...), pero en el disco se llaman en inglés (``Downloads``, ``Desktop``, ``Documents``...).

* Cierra la sesión y vuelve a entrar (no hace falta reiniciar). **6.1** ¿Qué fondo tiene ahora?
* Restaura la copia ``desktop.reg`` que dejaste en el escritorio.
* Cierra la sesión y vuelve a entrar. **6.2** ¿Qué fondo tiene ahora?

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-6-raid-1"><summary>Ejercicio 7: RAID 1 con Espacios de almacenamiento</summary>


Consulta el apartado :ref:`RAID en Windows` antes de empezar.

**Discos nuevos**

* Con la máquina de Windows 11 apagada, añade dos discos nuevos de **20 GB** reservados dinámicamente, llamados ``tunombre_raid1.vdi`` y ``tunombre_raid2.vdi``, y marca **Conectable en caliente** en los dos (como en el Ejercicio 5).

**Crear el RAID 1**

Arranca Windows y sigue los pasos del visor:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/conf6_1.png
         :alt: Paso 1: buscar Espacios de almacenamiento

      **Paso 1:** En el menú Inicio, escribe "espacios de almacenamiento" y abre **Administrar espacios de almacenamiento**.

   .. container:: paso

      .. image:: imagenes/conf6_2.png
         :alt: Paso 2: crear un grupo nuevo

      **Paso 2:** Pulsa **Crear un nuevo grupo y espacios de almacenamiento** y acepta el aviso de Control de cuentas de usuario.

   .. container:: paso

      .. image:: imagenes/conf6_3.png
         :alt: Paso 3: elegir los discos

      **Paso 3:** Marca los dos discos de 20 GB y pulsa **Crear grupo**. Solo salen los discos sin formatear: lo que tuvieran se borra.

   .. container:: paso

      .. image:: imagenes/conf6_4.png
         :alt: Paso 4: nombre, letra y resistencia

      **Paso 4:** Como nombre pon **RAID tunombre**, letra **R:**, sistema de archivos NTFS y tipo de resistencia **Reflejo doble** (es el RAID 1). Escribe **19** GB de tamaño: con reflejo doble ocupa el doble, **Incluyendo resistencia** 38 GB, que es lo que tiene el grupo. Pulsa **Crear espacio de almacenamiento**.

   .. container:: paso

      .. image:: imagenes/conf6_5.png
         :alt: Paso 5: espacio creado

      **Paso 5:** El espacio **RAID tunombre (R:)** queda en **Aceptar**, y en **Unidades físicas** salen los dos discos.

   .. container:: paso

      .. image:: imagenes/conf6_6.png
         :alt: Paso 6: archivo de prueba en R:

      **Paso 6:** Crea en R: un archivo ``tunombre.txt`` con la fecha, la hora y tunombre. Por ejemplo, con **Win + R**:

      .. code-block:: none

         cmd /k echo Archivo creado en el RAID por tunombre %date% %time% > R:\tunombre.txt & type R:\tunombre.txt & dir R:\

**Simular que se estropea un disco**

* Apaga Windows y, en la configuración de la máquina virtual, quita el disco ``tunombre_raid2.vdi`` (sin borrar el fichero).
* Arranca, abre **Administrar espacios de almacenamiento** y muestra el contenido de ``R:\tunombre.txt``. Si la ventana de ``cmd`` tapa el panel, puedes usar una consola más pequeña:

  .. code-block:: none

     conhost cmd /k "mode con cols=66 lines=4 & type R:\tunombre.txt"

* Sube el **pantallazo**\ :sup:`1`, como este:

  .. image:: imagenes/conf6_7.png
     :scale: 50 %

  Tiene que verse lo que está recuadrado en rojo:

  * El contenido de ``R:\tunombre.txt``: los datos siguen ahí aunque falte un disco.
  * **RAID tunombre (R:)** en **Advertencia**, con **Resistencia reducida**.
  * El disco que falta, en **Advertencia**.

**Reparar el RAID**

* Apaga Windows y añade un disco nuevo de **20 GB**, ``tunombre_raid3.vdi``, conectable en caliente: es el disco que sustituye al estropeado.
* Arranca y abre **Administrar espacios de almacenamiento**. Los enlaces salen en gris: pulsa **Cambiar configuración** y acepta el Control de cuentas de usuario.

  .. image:: imagenes/conf6_8.png
     :scale: 60 %

* Pulsa **Agregar unidades**, marca el disco nuevo y pulsa **Agregar unidades**:

  .. image:: imagenes/conf6_9.png
     :scale: 60 %

* El disco que falta sigue en el grupo y Windows no deja quitarlo desde el panel. Abre **PowerShell como administrador**, retíralo y repara el espacio, para que copie en el disco nuevo los datos que faltan:

  .. code-block:: powershell

     $roto = Get-PhysicalDisk | where OperationalStatus -eq "Lost Communication"
     $roto | Set-PhysicalDisk -Usage Retired
     Repair-VirtualDisk -FriendlyName "RAID tunombre"

* Vuelve al panel y actualízalo (**F5**): el espacio vuelve a **Aceptar** y el disco que falta queda **Listo para quitar**:

  .. image:: imagenes/conf6_10.png
     :scale: 60 %

* Quítalo del grupo en PowerShell:

  .. code-block:: powershell

     Remove-PhysicalDisk -PhysicalDisks $roto -StoragePoolFriendlyName "Grupo de almacenamiento" -Confirm:$false

* Actualiza el panel (**F5**) y sube el **pantallazo**\ :sup:`2`, como este:

  .. image:: imagenes/conf6_11.png
     :scale: 50 %

  Tiene que verse lo que está recuadrado en rojo:

  * El **Grupo de almacenamiento** en **Aceptar**.
  * **RAID tunombre (R:)** en **Aceptar**.
  * En **Unidades físicas**, solo dos discos, los dos en **Aceptar**.

.. raw:: html

   </details>

.. raw:: html

   <style>
   details.ejercicio{border:1px solid #ccc;border-radius:6px;margin:0 0 1em;padding:.4em 1em}
   details.ejercicio>summary>a{color:inherit;text-decoration:none}
   details.ejercicio>summary>a:hover{text-decoration:underline}
   details.ejercicio>summary{font-size:1.4em;font-weight:bold;cursor:pointer;padding:.3em 0}
   details.ejercicio[open]>summary{border-bottom:1px solid #ccc;margin-bottom:.8em}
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
