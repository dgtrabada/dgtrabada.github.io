*******************************
Ejercicios PowerShell comandos
*******************************

Lee la teoría de :doc:`06_powershell` y realiza los siguientes ejercicios.

.. raw:: html

   <details class="ejercicio" id="ejercicio-1-listados-con-comodines"><summary>Ejercicio 1: Listados con comodines</summary>

Consulta :ref:`Ficheros y directorios` y :ref:`Caracteres especiales`. Los comodines sirven para elegir varios archivos por su nombre: ``*`` vale por cualquier número de caracteres (también ninguno), ``?`` por un solo carácter y ``[abc]`` por uno de los caracteres de la lista.

**Primero, ejecuta y fíjate en lo que sale**

Usa la tecla **Tab** para completar los nombres y las flechas para repetir comandos (consulta :ref:`Trucos de la consola`).

.. code-block:: powershell

   cd C:\Windows\System32
   pwd
   ls *.exe
   ls e*
   ls *e
   ls *e*
   ls ????.exe
   ls [cn]*.exe

Fíjate en la diferencia: ``e*`` son los que **empiezan** por e, ``*e`` los que **terminan** en e (todos los ``.exe``, entre otros) y ``*e*`` los que **contienen** una e en cualquier sitio.

**Ahora hazlo tú**

Sin que te demos los comandos, en ``C:\Windows\System32``:

#. Lista los archivos que empiezan por **l**.
#. Lista los archivos que empiezan por **l** y tienen 5 caracteres antes del punto (por ejemplo, ``label.exe``).
#. Lista los archivos que terminan en **dll**.
#. Lista los archivos que contienen la palabra **net**.
#. Lista las consolas de administración, las que terminan en ``.msc``. ¿Reconoces alguna de las que usamos en la parte gráfica?
#. Lista los archivos que empiezan por **c** o por **d** y terminan en ``.exe``.

Sube un **pantallazo**\ :sup:`1`, donde se vean los comandos y la salida de los puntos 2 y 5.

Ahora con tu carpeta personal:

#. Tu carpeta personal está en la variable ``$home``. ¿Dónde está? Muéstralo con ``echo $home``.
#. Ve a ella con ``cd`` y lista su contenido.
#. Lista también los archivos y carpetas ocultos (consulta las opciones de ``ls`` en la teoría). ¿Aparecen ``AppData`` y ``NTUSER.DAT``?
#. Muestra tu usuario y el nombre del equipo con las variables de entorno ``$env:USERNAME`` y ``$env:COMPUTERNAME`` (consulta :ref:`Variables`).
#. Muestra las carpetas del ``Path``, una por línea, con ``$env:Path -split ";"``. ¿Está ``C:\Windows\System32``? Por eso puedes abrir ``notepad`` sin escribir su ruta.

Sube un **pantallazo**\ :sup:`2`, donde se vean estos cinco puntos.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-2-carpetas-y-arbol-de-directorios"><summary>Ejercicio 2: Carpetas y árbol de directorios</summary>

Haz el siguiente esquema de directorios:

.. image:: imagenes/ej_arbol_esquema.png

Si hacemos ``tree 1``:

.. image:: imagenes/ps_ej02_tree.png

Intercambia la carpeta **9** por la **4** como se indica en la figura:

.. image:: imagenes/ej_arbol_intercambio.png

* Ejecuta el comando ``tree 1 /A`` y sube un **pantallazo**\ :sup:`3`.
* Busca la carpeta que has creado con tu nombre utilizando un comando que vimos en la teoría y sube un **pantallazo**\ :sup:`4`.

Ahora crea un enlace simbólico (consulta :ref:`Enlaces`). En PowerShell como administrador, colócate en la carpeta donde está la carpeta **1** y crea dentro de **1** un enlace llamado **atajo_tunombre** que apunte a la carpeta con tu nombre (usa la ruta que te ha salido al buscarla):

.. code-block:: powershell

   New-Item -ItemType SymbolicLink -Path 1\atajo_tunombre -Target <ruta de la carpeta tunombre>

* Ejecuta ``ls 1`` y ``Get-Item 1\atajo_tunombre | Select-Object Name, LinkType, Target``.
* Crea un archivo dentro del enlace (``New-Item 1\atajo_tunombre\prueba.txt``) y comprueba con ``ls`` que aparece en la carpeta con tu nombre.

Sube un **pantallazo**\ :sup:`5`, donde se vean la ``l`` del enlace en la columna ``Mode``, el destino del enlace y el archivo ``prueba.txt`` en la carpeta con tu nombre.

Por último, comprime el árbol en un zip y descomprímelo en otra carpeta:

.. code-block:: powershell

   Compress-Archive -Path 1 -DestinationPath tunombre_arbol.zip
   Expand-Archive -Path tunombre_arbol.zip -DestinationPath copia_arbol
   tree copia_arbol /A

Sube un **pantallazo**\ :sup:`6`, donde se vean el zip con ``ls`` y el árbol de ``copia_arbol``. ¿Aparece dentro el enlace ``atajo_tunombre``? ¿Como enlace o como una carpeta normal?

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-3-servidor-ssh"><summary>Ejercicio 3: Servidor SSH</summary>

Instala el servidor SSH (consulta :ref:`Instalar el servidor ssh`) y conéctate desde tu ordenador a la máquina virtual de Windows. Si la máquina virtual está en NAT, necesitas un reenvío de puertos, como en el ejercicio 4 de :doc:`02b_ejercicios_configuracion`.

Al entrar por SSH, el intérprete es el Símbolo del sistema (cmd), no PowerShell. Ejecuta:

.. code-block:: powershell

   whoami
   hostname
   ipconfig
   powershell
   ls

Haz un **pantallazo**\ :sup:`7`, donde se vean los comandos, el cambio a PowerShell (el prompt pasa a empezar por ``PS``) y la salida de ``ls``.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-4-informacion-del-equipo-y-red"><summary>Ejercicio 4: Información del equipo y red</summary>

Consulta :ref:`Información de hardware` y :ref:`Configuración de Windows (PowerShell)` y ejecuta:

* La versión de Windows y la memoria libre (``FreePhysicalMemory`` está en KB):

  .. code-block:: powershell

     Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version, FreePhysicalMemory

* El espacio usado y libre de las unidades:

  .. code-block:: powershell

     Get-PSDrive -PSProvider FileSystem

* Los adaptadores de red con su MAC:

  .. code-block:: powershell

     Get-NetAdapter | Select-Object Name, Status, MacAddress

* Con el servidor SSH del ejercicio 3 en marcha, el puerto 22 en escucha y el proceso que lo usa (puede salir dos veces, una por IPv4 y otra por IPv6):

  .. code-block:: powershell

     netstat -an | Select-String ":22 "
     Get-Process -Id (Get-NetTCPConnection -LocalPort 22 -State Listen).OwningProcess
     Test-NetConnection localhost -Port 22

Sube un **pantallazo**\ :sup:`8`, donde se vean la versión de Windows, el espacio libre de C:, la MAC, el proceso ``sshd`` en el puerto 22 y ``TcpTestSucceeded : True``.

Responde:

#. ¿Cuánta memoria libre tiene tu máquina virtual, en GB?
#. Detén el servicio con ``Stop-Service sshd`` y vuelve a ejecutar el ``netstat`` y el ``Test-NetConnection``. ¿Sigue apareciendo el puerto 22? ¿Qué vale ahora ``TcpTestSucceeded``? Vuelve a iniciarlo con ``Start-Service sshd``.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-5-configurar-la-red-desde-la-linea-de-comandos"><summary>Ejercicio 5: Configurar la red desde la línea de comandos</summary>

Es lo mismo que hiciste con ventanas en el ejercicio 4 de :doc:`02b_ejercicios_configuracion`, pero sin ratón. Consulta :ref:`Configuración de Windows (PowerShell)`. Hazlo en la ventana de la máquina virtual y no por SSH: al cambiar la IP se corta la conexión.

**El adaptador de red de VirtualBox**

Pon la máquina virtual en **adaptador puente**. Puedes hacerlo en VirtualBox (Configuración / Red / Conectado a: Adaptador puente) o también por línea de comandos, en tu ordenador, con ``VBoxManage`` (en Windows está en ``C:\Program Files\Oracle\VirtualBox``):

.. code-block:: bash

   VBoxManage list runningvms        # nombre de la máquina virtual
   VBoxManage list bridgedifs        # tarjetas de red de tu ordenador (campo Name)
   VBoxManage controlvm "nombre de la máquina" nic1 bridged "nombre de la tarjeta"

**Nombre, IP y DNS**

En la máquina virtual, abre PowerShell como administrador. Mira el nombre del adaptador con ``Get-NetAdapter`` (normalmente **Ethernet**) y configura, cambiando ``X.Y`` por los tuyos (si usas un portátil, deja DHCP y sáltate los dos comandos de ``netsh``):

.. code-block:: powershell

   Rename-Computer -NewName "PS-tuapellido"
   netsh interface ip set address name="Ethernet" source=static addr=10.4.X.Y mask=255.0.0.0 gateway=10.0.0.2
   netsh interface ip set dns name="Ethernet" static 8.8.8.8
   shutdown /r

El nombre del equipo puede tener como mucho 15 caracteres. Después de reiniciar, comprueba:

.. code-block:: powershell

   hostname
   ipconfig /all
   Get-NetIPAddress -AddressFamily IPv4 | Select-Object InterfaceAlias, IPAddress, PrefixLength
   Test-Connection www.google.com -Count 2
   Resolve-DnsName www.google.com

``Test-Connection`` es el ping de PowerShell y ``Resolve-DnsName`` consulta el DNS. ``PrefixLength`` es la máscara en formato corto: 8 equivale a 255.0.0.0.

**El ping desde tu ordenador**

Desde tu ordenador, haz ping a la IP de la máquina virtual. Si no responde, es el cortafuegos de Windows: añade la regla que permite el ping y vuelve a probar:

.. code-block:: powershell

   netsh advfirewall firewall add rule name="Habilitar respuesta ICMP IPv4" protocol=icmpv4:8,any dir=in action=allow

Sube un **pantallazo**\ :sup:`9`, donde se vean:

* En la máquina virtual, ``hostname`` con **PS-tuapellido** y, en ``ipconfig /all``, la IP, la máscara, la puerta de enlace y el DNS.
* En tu ordenador, el ping a la máquina virtual con respuesta.

Responde:

#. ¿Respondía el ping antes de añadir la regla? ¿Por qué?
#. ¿Qué comando usarías para borrar la regla? (Pista: ``netsh advfirewall firewall delete rule``).

Al terminar, deja la red como estaba: vuelve a DHCP y, si usas NAT para el SSH, vuelve a poner el adaptador en NAT:

.. code-block:: powershell

   netsh interface ip set address name="Ethernet" source=dhcp
   netsh interface ip set dns name="Ethernet" source=dhcp

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-6-ayuda-de-comandos"><summary>Ejercicio 6: Ayuda de comandos</summary>

**Descubrir comandos**

Cuando no sabes qué comando usar, PowerShell te ayuda a encontrarlo. Ejecuta:

.. code-block:: powershell

   Get-Command *service*
   Get-Help Get-Process -Examples
   Get-Date | Get-Member

``Get-Command`` busca comandos por su nombre, ``Get-Help -Examples`` muestra ejemplos de uso y ``Get-Member`` las propiedades (``Property``) y los métodos (``Method``) de un objeto. Con ellos, y sin que te demos los comandos:

#. ¿Qué fecha será dentro de 100 días? Pista: el método ``AddDays``.
#. ¿Qué día de la semana naciste? Pista: ``(Get-Date "AAAA-MM-DD")`` y la propiedad ``DayOfWeek``.
#. ¿Cuántos días faltan para el 30 de junio? Pista: dos fechas se pueden restar, y el resultado tiene la propiedad ``Days``.

Sube un **pantallazo**\ :sup:`10`, donde se vean los comandos de los tres puntos y su salida.

**Guardar y filtrar la ayuda**

Guarda en un archivo llamado **ayuda.txt** la ayuda de PowerShell de los comandos ``dir``, ``copy`` y ``move``. El ``>`` crea el archivo y el ``>>`` añade al final:

.. code-block:: powershell

   Get-Help dir > ayuda.txt
   Get-Help copy >> ayuda.txt
   Get-Help move >> ayuda.txt

``dir``, ``copy`` y ``move`` son alias de ``Get-ChildItem``, ``Copy-Item`` y ``Move-Item``, así que lo que se guarda es la ayuda de esos cmdlets.

#. Haz que salgan por pantalla solo las líneas que contengan la palabra **Get** del archivo ayuda.txt. Sube un **pantallazo**\ :sup:`11` de la salida.
#. Haz que salgan las 3 últimas líneas del archivo ayuda.txt. Sube un **pantallazo**\ :sup:`12` de la salida.
#. Haz que salga la línea 10 del archivo ayuda.txt; en el caso de que esté vacía saca la 11, o la 12... Sube un **pantallazo**\ :sup:`13` de la salida.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-7-profile"><summary>Ejercicio 7: Profile</summary>

Los profiles son un script que se ejecuta cuando se inicia PowerShell. También se puede usar un perfil si quieres personalizar el entorno, cambiar los colores de fondo, etc. PowerShell aplicará estos cambios a cada nueva sesión que inicie.

Como el profile es un script, antes hay que permitir que se ejecuten. En Windows 11 la **directiva de ejecución** viene en ``Restricted``, que no deja ejecutar ningún script. ``RemoteSigned`` deja ejecutar los scripts creados en el equipo y exige que los descargados de Internet estén firmados:

.. code-block:: powershell

   Get-ExecutionPolicy
   Set-ExecutionPolicy RemoteSigned -Scope CurrentUser

La ruta del perfil de PowerShell del usuario actual la puedes ver con ``echo $profile``. Normalmente ni el archivo ni su carpeta existen: compruébalo con ``Test-Path $profile`` y, si sale ``False``, créalo (``-Force`` crea también la carpeta). Después ábrelo con el Bloc de notas:

.. code-block:: powershell

   New-Item -Path $profile -ItemType File -Force
   notepad $profile

Escribe al final:

.. code-block:: powershell

   echo "Hola tu nombre"
   date

Abre una nueva sesión y sube un **pantallazo**\ :sup:`14` donde se vea el mensaje personalizado.

Responde a la siguiente pregunta: en el caso de que quisiéramos cambiar el profile de todos los usuarios, ¿cuál sería el archivo que tendríamos que cambiar?

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-8-alias"><summary>Ejercicio 8: Alias</summary>

Un alias es un nombre alternativo para un cmdlet o para un elemento de comando, como una función, un script, un archivo o un archivo ejecutable. Puedes usar el alias en lugar del nombre del comando en cualquier comando de PowerShell. Para buscar todos los alias de PowerShell disponibles en el entorno, usa el cmdlet ``Get-Alias``.

Crea el alias llamado **mostrar**, que tiene que mostrar todas las líneas del archivo que recibe como argumento. Haz que esté presente cada vez que inicies una sesión de PowerShell y haz un **pantallazo**\ :sup:`15` del comando ``Get-Alias`` donde aparezca el nuevo alias que has creado.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-9-procesos-y-servicios"><summary>Ejercicio 9: Procesos y servicios</summary>

**Primero, ejecuta y fíjate en lo que sale**

Abre PowerShell como administrador y ejecuta estos comandos uno a uno. En ``Stop-Process``, cambia ``<Id>`` por el Id que te haya salido en ``Get-Process``:

.. code-block:: powershell

   notepad
   Get-Process notepad
   Stop-Process -Id <Id>
   Get-Service Spooler | Select-Object Name, Status, StartType
   Stop-Service Spooler
   Get-Service Spooler
   Start-Service Spooler
   Get-Service | Where-Object Status -eq Running

Fíjate en la forma de los comandos: un verbo y un nombre (``Get-Process``, ``Stop-Service``...), ``Select-Object`` para elegir las columnas y ``Where-Object`` para filtrar las filas.

**Ahora hazlo tú**

Sin que te demos los comandos, cambiando los de arriba:

#. Abre tres Bloc de notas y ciérralos todos con un solo comando, sin usar el Id. Pista: mira ``Get-Help Stop-Process``.
#. Muestra el nombre, el estado y el tipo de inicio del servicio Windows Update (``wuauserv``).
#. Lista solo los servicios que están detenidos.
#. Cuenta cuántos servicios hay en ejecución. Pista: ``(...).Count``.
#. Lista los servicios cuyo nombre empieza por **Win**. Pista: el operador ``-like`` (consulta :ref:`Trabajando con objetos`).
#. Muestra los procesos de notepad con el usuario que los ejecuta. Pista: ``Get-Help Get-Process`` y busca un parámetro con ``UserName``.
#. Ejecuta ``echo tunombre $(date)``.

Sube un **pantallazo**\ :sup:`16`, donde se vean los comandos que has usado en estos siete puntos y su salida.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-10-trabajar-con-objetos"><summary>Ejercicio 10: Trabajar con objetos</summary>

Los comandos de PowerShell devuelven objetos, no texto: se pueden ordenar, contar o exportar por sus propiedades. Consulta :ref:`Trabajando con objetos` y ejecuta:

* Los 5 procesos que más memoria usan, solo con su nombre, su Id y la memoria (``WS``):

  .. code-block:: powershell

     Get-Process | Sort-Object WS -Descending | Select-Object -First 5 Name, Id, WS

* Cuántos archivos ``.dll`` hay en ``C:\Windows\System32`` y cuánto ocupan en total (``Length`` es el tamaño en bytes):

  .. code-block:: powershell

     Get-ChildItem C:\Windows\System32 -Filter *.dll | Measure-Object Length -Sum

* La lista de servicios exportada a un archivo CSV, que se puede abrir con una hoja de cálculo:

  .. code-block:: powershell

     Get-Service | Select-Object Name, Status, StartType | Export-Csv $home\tunombre_servicios.csv -NoTypeInformation
     notepad $home\tunombre_servicios.csv

* El CSV leído otra vez como objetos, filtrando los servicios detenidos:

  .. code-block:: powershell

     Import-Csv $home\tunombre_servicios.csv | Where-Object Status -eq Stopped

Sube un **pantallazo**\ :sup:`17`, donde se vean la salida de los dos primeros comandos, el archivo CSV abierto en el Bloc de notas y la salida de ``Import-Csv``.

Responde: ¿cómo cambiarías el primer comando para que muestre los 3 procesos que más CPU han usado?

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-11-gestores-de-paquetes"><summary>Ejercicio 11: Gestores de paquetes</summary>

Consulta :ref:`Gestores de paquetes: winget y Chocolatey`. Vas a instalar vim con winget y nano con Chocolatey, en PowerShell como administrador.

**Con winget**

.. code-block:: powershell

   winget search vim
   winget install vim.vim

La primera vez pregunta si aceptas los términos del origen: responde ``Y``. winget no añade vim al PATH, así que cierra PowerShell, vuelve a abrirlo como administrador, mira en qué carpeta se ha instalado y crea un alias (cambia ``vim91`` por la carpeta que te salga):

.. code-block:: powershell

   ls "C:\Program Files\Vim"
   Set-Alias -Name vi -Value "C:\Program Files\Vim\vim91\vim.exe"

El alias solo dura esta sesión: ponlo también en tu profile, como hiciste con ``mostrar`` en el ejercicio 8, para tenerlo siempre.

**Con Chocolatey**

Instala Chocolatey:

.. code-block:: powershell

   Set-ExecutionPolicy Bypass -Scope Process -Force
   iex ((New-Object System.Net.WebClient).DownloadString('https://chocolatey.org/install.ps1'))

Cierra PowerShell, vuelve a abrirlo como administrador e instala nano:

.. code-block:: powershell

   choco install nano

.. warning::

   Si muchos lo hacéis a la vez desde clase, el repositorio de Chocolatey puede bloquear las descargas con un error **429 Too Many Requests**. Si te pasa, no insistas: el error vale para el pantallazo.

Sube un **pantallazo**\ :sup:`18`, donde se vean la instalación de vim con winget y la de nano con Chocolatey (o el error que te haya dado).

Abre una sesión nueva de PowerShell (así se comprueba que el alias ``vi`` está en el profile), crea el archivo llamado **archivo.dat** con ``vi``, escribe tu nombre y sube un **pantallazo**\ :sup:`19` de los siguientes comandos:

.. code-block:: powershell

   type archivo.dat
   Test-Path -Path archivo.dat

.. raw:: html

   </details>

.. raw:: html

   <style>
   details.ejercicio{border:1px solid #ccc;border-radius:6px;margin:0 0 1em;padding:.4em 1em}
   details.ejercicio>summary>a,details.entrega>summary>a{color:inherit;text-decoration:none}
   details.ejercicio>summary>a:hover,details.entrega>summary>a:hover{text-decoration:underline}
   details.ejercicio>summary{font-size:1.2em;font-weight:bold;cursor:pointer;padding:.3em 0}
   details.ejercicio[open]>summary{border-bottom:1px solid #ccc;margin-bottom:.8em}
   </style>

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
