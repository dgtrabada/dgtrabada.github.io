**********
PowerShell
**********

PowerShell es una interfaz de consola con posibilidad de escritura y unión de comandos por medio de instrucciones. Es compatible con muchas plataformas, incluyendo Windows, macOS y Linux. PowerShell se distribuye bajo la **licencia MIT**, que es una licencia de software libre y de código abierto. A diferencia de cmd o bash, sus comandos no devuelven texto plano sino **objetos**, que podemos filtrar y manipular por sus propiedades.

Los **cmdlets** (comandos) de PowerShell son comandos simples que se utilizan para realizar tareas específicas dentro de PowerShell,  trabajan directamente con objetos .NET y sus métodos, podemos ver todos los los cmdlets, funciones u scripts con **Get-Command**

Un objeto es una instancia de una clase, los objetos tienen propiedades (atributos o campos) y métodos, por ejemplo :

.. code-block:: powershell
  
 # Obtener la fecha y hora actuales
 $date = Get-Date

 # Acceder a una propiedad
 $day = $date.Day             # Obtiene el día del mes
 $year = $date.Year           # Obtiene el año

 # Llamar a un método
 $newDate = $date.AddDays(5)  # Añade 5 días a la fecha actual

 # Podemos acceder a la propiedad
 $(Get-Date).Day

Podemos ver todas las propiedades de un cmdlet con **Get-Member**:

.. code-block:: powershell
 :emphasize-lines: 10, 21

 PS C:\> Get-Member -InputObject (Get-Date) -MemberType Properties
 
  
    TypeName: System.DateTime
 
 Name        MemberType     Definition
 ----        ----------     ----------
 DisplayHint NoteProperty   DisplayHintType DisplayHint=DateTime
 Date        Property       datetime Date {get;}
 Day         Property       int Day {get;}
 DayOfWeek   Property       System.DayOfWeek DayOfWeek {get;}
 DayOfYear   Property       int DayOfYear {get;}
 Hour        Property       int Hour {get;}
 Kind        Property       System.DateTimeKind Kind {get;}
 Millisecond Property       int Millisecond {get;}
 Minute      Property       int Minute {get;}
 Month       Property       int Month {get;}
 Second      Property       int Second {get;}
 Ticks       Property       long Ticks {get;}
 TimeOfDay   Property       timespan TimeOfDay {get;}
 Year        Property       int Year {get;}
 DateTime    ScriptProperty System.Object DateTime {get=if ((& { Set-StrictMode -Version 1; $this.Di.

También los métodos:

.. code-block:: powershell
 :emphasize-lines: 9

 PS C:\Users\Administrador> Get-Member -InputObject (Get-Date) -MemberType Method    


   TypeName: System.DateTime

 Name                 MemberType Definition
 ----                 ---------- ----------
 Add                  Method     datetime Add(timespan value)
 AddDays              Method     datetime AddDays(double value)
 AddHours             Method     datetime AddHours(double value)
 AddMilliseconds      Method     datetime AddMilliseconds(double value)
 AddMinutes           Method     datetime AddMinutes(double value)
 AddMonths            Method     datetime AddMonths(int months)
 AddSeconds           Method     datetime AddSeconds(double value)
 AddTicks             Method     datetime AddTicks(long value)
 AddYears             Method     datetime AddYears(int value)
 CompareTo            Method     int CompareTo(System.Object value), int CompareTo(datetime value), ... 
 Equals               Method     bool Equals(System.Object value), bool Equals(datetime value), bool... 
 GetDateTimeFormats   Method     string[] GetDateTimeFormats(), string[] GetDateTimeFormats(System.I... 
 GetHashCode          Method     int GetHashCode()
 GetObjectData        Method     void ISerializable.GetObjectData(System.Runtime.Serialization.Seria... 
 GetType              Method     type GetType()
 GetTypeCode          Method     System.TypeCode GetTypeCode(), System.TypeCode IConvertible.GetType... 
 IsDaylightSavingTime Method     bool IsDaylightSavingTime()
 Subtract             Method     timespan Subtract(datetime value), datetime Subtract(timespan value)   
 ToBinary             Method     long ToBinary()
 ToBoolean            Method     bool IConvertible.ToBoolean(System.IFormatProvider provider)
 ToByte               Method     byte IConvertible.ToByte(System.IFormatProvider provider)
 ToChar               Method     char IConvertible.ToChar(System.IFormatProvider provider)
 ToDateTime           Method     datetime IConvertible.ToDateTime(System.IFormatProvider provider)      
 ToDecimal            Method     decimal IConvertible.ToDecimal(System.IFormatProvider provider)        
 ToDouble             Method     double IConvertible.ToDouble(System.IFormatProvider provider)
 ToFileTime           Method     long ToFileTime()
 ToFileTimeUtc        Method     long ToFileTimeUtc()
 ToInt16              Method     int16 IConvertible.ToInt16(System.IFormatProvider provider)
 ToInt32              Method     int IConvertible.ToInt32(System.IFormatProvider provider)
 ToInt64              Method     long IConvertible.ToInt64(System.IFormatProvider provider)
 ToLocalTime          Method     datetime ToLocalTime()
 ToLongDateString     Method     string ToLongDateString()
 ToLongTimeString     Method     string ToLongTimeString()
 ToOADate             Method     double ToOADate()
 ToSByte              Method     sbyte IConvertible.ToSByte(System.IFormatProvider provider)
 ToShortDateString    Method     string ToShortDateString()
 ToShortTimeString    Method     string ToShortTimeString()
 ToSingle             Method     float IConvertible.ToSingle(System.IFormatProvider provider)
 ToString             Method     string ToString(), string ToString(string format), string ToString(... 
 ToType               Method     System.Object IConvertible.ToType(type conversionType, System.IForm... 
 ToUInt16             Method     uint16 IConvertible.ToUInt16(System.IFormatProvider provider)
 ToUInt32             Method     uint32 IConvertible.ToUInt32(System.IFormatProvider provider)
 ToUInt64             Method     uint64 IConvertible.ToUInt64(System.IFormatProvider provider)
 ToUniversalTime      Method     datetime ToUniversalTime()
 

Ayuda y descubrir comandos
==========================

Nadie se sabe todos los cmdlets: lo importante es saber encontrarlos. Sus nombres siempre son **verbo-nombre** (``Get-Process``, ``Stop-Service``, ``New-Item``...), así que se pueden buscar por cualquiera de las dos partes:

.. code-block:: powershell

 Get-Command *service*            # comandos que contienen service
 Get-Command -Verb Stop           # comandos que paran algo
 Get-Command -Noun Process        # comandos que trabajan con procesos
 Get-Help Get-Process             # ayuda resumida
 Get-Help Get-Process -Examples   # solo los ejemplos
 Get-Help Get-Process -Full       # ayuda completa, con todos los parámetros
 Get-Help Get-Process -Online     # abre la ayuda en el navegador
 Update-Help                      # descarga la ayuda completa (como administrador)
 Get-Date | Get-Member            # propiedades y métodos del objeto que devuelve un comando

Windows trae solo una ayuda resumida: si ``Get-Help`` dice que faltan los archivos de ayuda, ejecuta ``Update-Help`` o usa ``-Online``.

Trucos de la consola
====================

* **Tab** completa los nombres de comandos, parámetros, archivos y carpetas; pulsándolo varias veces se pasa por todas las opciones.
* **Flecha arriba y abajo** recuperan los comandos anteriores, y ``Get-History`` (alias ``h``) los lista todos.
* **Ctrl+C** interrumpe el comando que se está ejecutando.
* ``cls`` (``Clear-Host``) limpia la pantalla.
* Los nombres de los comandos y de los parámetros no distinguen mayúsculas de minúsculas, y los parámetros se pueden abreviar mientras no haya dudas (``-Desc`` por ``-Descending``).

Variables
=========

Las variables empiezan por ``$`` y pueden guardar cualquier objeto: un número, un texto, una fecha, la salida de un comando...

.. code-block:: powershell

 $nombre = "Ana"
 $hoy = Get-Date
 $fin = Get-Date "2027-06-30"
 ($fin - $hoy).Days                # dos fechas se pueden restar: días que faltan
 $procesos = Get-Process
 $procesos.Count                   # número de procesos

Hay variables que ya existen:

* ``$home``: tu carpeta personal (``C:\Users\tunombre``).
* ``$profile``: el archivo de perfil de PowerShell.
* ``$_``: el objeto actual que llega por una tubería.
* ``$env:...``: las **variables de entorno** de Windows, como ``$env:USERNAME`` (el usuario), ``$env:COMPUTERNAME`` (el nombre del equipo) o ``$env:Path``. ``ls env:`` las muestra todas.

La variable ``Path`` es la lista de carpetas, separadas por ``;``, en las que Windows busca los programas cuando escribes su nombre. Si un programa no está en ninguna de ellas, hay que escribir su ruta completa o crear un alias:

.. code-block:: powershell

 $env:Path -split ";"              # una carpeta por línea

Control de procesos y servicios
===============================

* **ps -> Get-Process** ver procesos
* **kill -> Stop-Process** mata procesos
* **Get-Service -Name <servicio>** estado de un servicio
* **Stop-Service -Name <servicio>** para un servicio
* **Start-Service -Name <servicio>** arranca un servicio
* **Suspend-Service -Name <servicio>** suspende un servicio
* **Restart-Service -Name <servicio>** reinicia un servicio
* **Set-Service -Name <servicio> -StartupType <tipo>** cambia el tipo de inicio (``Automatic``, ``Manual`` o ``Disabled``)

Ejemplo:

.. code-block:: powershell
  
 calc.exe
 Get-Process -ProcessName CalculatorApp
 Stop-Process -ProcessName CalculatorApp
 calc.exe
 Stop-Process -Id 2828   

Con los servicios:

.. code-block:: powershell

  PS C:\Users\alumno> Get-Service -Name Spooler

  Status   Name               DisplayName
  ------   ----               -----------
  Running  Spooler            Cola de impresión

  PS C:\Users\alumno> Restart-Service -Name Spooler
  ADVERTENCIA: Esperando a que se inicie el servicio 'Cola de
  impresión (Spooler)'...
 
 

Alias [#alias]_
===============

* ``New-Alias -Name ver -Value Get-ChildItem`` crea el alias ver
* **Get-Alias** ver los alias que hay en el sistema


Directiva de ejecución
======================

Un **script** de PowerShell es un archivo ``.ps1`` con comandos; el perfil (``$profile``) también lo es. Para evitar que se ejecuten scripts maliciosos, Windows tiene una **directiva de ejecución**:

* **Restricted**: no se ejecuta ningún script. Es la que viene en Windows 11.
* **RemoteSigned**: se ejecutan los scripts creados en el equipo; los descargados de Internet tienen que estar firmados. Es la que viene en Windows Server.
* **Unrestricted** y **Bypass**: se ejecuta todo (Unrestricted avisa con los descargados, Bypass no).

.. code-block:: powershell

 Get-ExecutionPolicy
 Set-ExecutionPolicy RemoteSigned -Scope CurrentUser      # solo para tu usuario, sin ser administrador
 Set-ExecutionPolicy Bypass -Scope Process                # solo para esta ventana de PowerShell

Ficheros y directorios
======================

* **cd -> Set-Location** cambia el directorio actual
* **pwd -> Get-Location** donde te encuentras
* **cp -> Copy-Item** copiar
* **mv -> Move-Item** mover, renombrar
* **rm, rm -r -> Remove-Item** borrar
* **mkdir** crear directorio
* **ls -> Get-ChildItem** listar archivos y carpetas; con **-Force** muestra también los ocultos (y con -Hidden, solo los ocultos)
  
  * l (vínculo)
  * d (directorio)
  * a (archivo)
  * r (solo lectura)
  * h (oculto)
  * s (sistema)


* **echo -> Write-Output** repetir salida estándar
* **Test-Path -Path <archivo>** nos dice si exite el archivo o carpeta
* **Compress-Archive -Path <carpeta> -DestinationPath <archivo.zip>** comprime en zip
* **Expand-Archive -Path <archivo.zip> -DestinationPath <carpeta>** descomprime un zip
* **Get-Help -Name Get-ChildItem** obtener ayuda

Ejemplo:

.. code-block:: powershell

  PS C:\> pwd

  Path
  ----
  C:\

  PS C:\> mkdir A

  Directorio: C:\
  Mode                 LastWriteTime         Length Name        
  ----                 -------------         ------ ----        
  d-----        29/03/2024      9:27                A

  PS C:\> cd A   

  PS C:\A> mkdir B  

  Directorio: C:\A
  Mode                 LastWriteTime         Length Name        
  ----                 -------------         ------ ----        
  d-----        29/03/2024      9:27                B

  PS C:\A> mkdir C

  Directorio: C:\A
  Mode                 LastWriteTime         Length Name        
  ----                 -------------         ------ ----        
  d-----        29/03/2024      9:27                C

  PS C:\A> ls                  

  Directorio: C:\A

  Mode                 LastWriteTime         Length Name        
  ----                 -------------         ------ ----        
  d-----        29/03/2024      9:27                B
  d-----        29/03/2024      9:27                C
  -a----        29/03/2024      9:28              8 archivo.dat 

  PS C:\A> Test-Path D                            
  False
  PS C:\A> Test-Path B
  True
  PS C:\A> pwd

  Path
  ----
  C:\A

  PS C:\A> mv B D
  PS C:\A> cp -r D F
  PS C:\A> ls

  Directorio: C:\A
  Mode                 LastWriteTime         Length Name        
  ----                 -------------         ------ ----        
  d-----        29/03/2024      9:27                C
  d-----        29/03/2024      9:27                D
  d-----        29/03/2024      9:29                F
  -a----        29/03/2024      9:28              8 archivo.dat 

  PS C:\A> rm F
  PS C:\A> ls

  Directorio: C:\A
  Mode                 LastWriteTime         Length Name        
  ----                 -------------         ------ ----        
  d-----        29/03/2024      9:27                C  
  d-----        29/03/2024      9:27                D
  -a----        29/03/2024      9:28              8 archivo.dat 


Enlaces
=======

Un **enlace simbólico** es una entrada que apunta a otro archivo o carpeta, como los ``ln -s`` de GNU/Linux. Se crea con ``New-Item`` como administrador (o con el **Modo de desarrollador** activado en Configuración / Sistema / Para programadores):

.. code-block:: powershell

 New-Item -ItemType SymbolicLink -Path sys32 -Target C:\Windows\System32   # enlace simbólico a una carpeta
 New-Item -ItemType SymbolicLink -Path nota.txt -Target C:\A\archivo.dat   # enlace simbólico a un archivo
 New-Item -ItemType HardLink -Path copia.dat -Target archivo.dat            # enlace duro (solo archivos de la misma unidad)
 New-Item -ItemType Junction -Path datos -Target C:\A                       # unión de carpetas (no hace falta ser administrador)

En ``ls`` la columna ``Mode`` de un enlace empieza por ``l``. Para ver a dónde apunta:

.. code-block:: powershell

 Get-Item sys32 | Select-Object Name, LinkType, Target

Al entrar con ``cd`` en un enlace a una carpeta se ve el contenido del destino. Para borrar el enlace sin tocar el destino, en Windows PowerShell 5.1 es más seguro ``cmd /c rmdir sys32`` (si es un enlace a carpeta) que ``Remove-Item``, que puede preguntar si quieres borrar también su contenido.

Desde cmd los enlaces se crean con ``mklink`` (``/D`` para carpetas, ``/H`` enlace duro, ``/J`` unión):

.. code-block:: bat

 mklink /D sys32 C:\Windows\System32

Caracteres especiales
=====================
  
* **\*** (Asterisco):

  Se utiliza como comodín para hacer coincidir cero o más caracteres en una ruta o nombre de archivo, por ejemplo, para listar todos los archivos .txt en un directorio, puedes usar:

  .. code-block:: powershell

   Get-ChildItem C:\Directorio\*.txt

* **?** (Signo de interrogación):

  Se utiliza como comodín para hacer coincidir un único carácter en una ruta o nombre de archivo, por ejemplo, para listar todos los archivos que tengan una extensión de tres caracteres en un directorio, puedes usar:

  .. code-block:: powershell

   Get-ChildItem C:\Directorio\???.*


* **[ ]** (Corchetes):

  Se utilizan como comodín para hacer coincidir un único carácter de los que hay dentro, por ejemplo, para listar los archivos que empiezan por c o por n y terminan en .exe:

  .. code-block:: powershell

   Get-ChildItem C:\Windows\System32\[cn]*.exe

* **\\** (Barra invertida):

  Se utiliza como separador de ruta en las rutas de archivo y directorio en Windows.

  .. code-block:: powershell

   cd C:\Directorio

* **\"** (Comillas dobles):

  Se utilizan para delimitar cadenas de texto que contienen espacios u otros caracteres especiales, por ejemplo, para especificar un nombre de archivo con espacios al usar un comando como Get-ChildItem:

  .. code-block:: powershell

   Get-ChildItem "C:\Directorio con Espacios\Archivo.txt"

* **\>** (Redireccionamiento de salida):

  Se utiliza para redirigir la salida de un comando hacia un archivo (sobrescribiendo el archivo si ya existe), por ejemplo, para guardar la salida de un comando en un archivo de texto:

  .. code-block:: powershell

   Get-Process > procesos.txt

* **\>\>** (Redireccionamiento de salida, añadir al final del archivo):

  Se utiliza para redirigir la salida de un comando y agregarla al final de un archivo (sin sobrescribir el contenido existente), por ejemplo, para agregar la salida de un comando al final de un archivo de registro:

  .. code-block:: powershell

   Get-Date >> registro.txt


* **$_** (Token) y la **\|** (Tubería o pipe):
  
  El token es una variable automática del objeto actual y la tubería se utiliza para pasar la salida de un comando como entrada a otro comando, por ejemplo, para filtrar la salida de un comando usando Where-Object, puedes usar: 
  
  .. code-block:: powershell

   Get-Process | Where-Object { $_.Name -eq "explorer" } 
   Get-Process | Where-Object { $_.CPU -gt 100 }
   


Búsqueda de archivos y carpetas
===============================

Buscar un archivo concreto:

.. code-block:: powershell

   Get-ChildItem -Recurse -Filter "datos.txt"

Buscar archivos por extensión

.. code-block:: powershell

    Get-ChildItem -Recurse *.pdf

Buscar archivos que empiecen por un nombre

.. code-block:: powershell

   Get-ChildItem -Recurse "tema*"

Buscar una carpeta concreta

.. code-block:: powershell

   Get-ChildItem -Recurse -Directory -Filter "backup"

Buscar archivos desde una carpeta específica

.. code-block:: powershell

   Get-ChildItem "C:\Users\Daniel\Documentos" -Recurse -Filter "*.docx"


Trabajando con objetos
======================

Hemos visto algunos ejemplos como **Get-Command**, **Get-Member**, encontramos más cmdlets interesante para la manipulación de objetos:
  
* **Select-Object** Selecciona propiedades específicas de un objeto o un conjunto de objetos, permitiendo filtrar y proyectar datos.

  .. code-block:: powershell

   Get-Process | Select-Object Name, CPU
   
   # Name                                        CPU
   # ----                                        ---
   # cmd                                           0
   # conhost                                  0,0625
   # conhost                                     0,5
   # csrss                                  0,546875
   # csrss                                     0,125
   # .
   # .
   # .

* **Where-Object** Filtra objetos en una colección basándose en una condición lógica. Cuando la condición es sobre una sola propiedad, se puede escribir sin llaves ni ``$_``: estas dos líneas hacen lo mismo:

  .. code-block:: powershell

   Get-Service | Where-Object { $_.Status -eq "Running" }
   Get-Service | Where-Object Status -eq Running

  Los operadores de comparación son ``-eq`` (igual), ``-ne`` (distinto), ``-gt`` (mayor), ``-lt`` (menor), ``-ge`` (mayor o igual), ``-le`` (menor o igual), ``-like`` (se parece, con comodines, por ejemplo ``Where-Object Name -like "Win*"``) y ``-match`` (expresión regular).


  .. code-block:: powershell

   # Filtrar los procesos que están usando más de 100 segundos de tiempo de CPU
   PS C:\A> Get-Process | Where-Object { $_.CPU -gt 100 }

   Handles  NPM(K)    PM(K)      WS(K)     CPU(s)     Id  SI ProcessName     
   -------  ------    -----      -----     ------     --  -- -----------     
   1523     113    56432      62976     179,81    528   0 lsass
    688     199   220020     129600     161,33   1800   0 MsMpEng
    280      20    10876      12840     119,36   1604   0 svchost


   # Obtener los procesos que han estado ejecutándose por más de una hora
   PS C:\> Get-Process | Where-Object { $_.StartTime -lt (Get-Date).AddHours(-1) }
   
   Handles  NPM(K)    PM(K)      WS(K)     CPU(s) Id
   -------  ------    -----      -----     ------ --
        71       5     2216       4060       0,00 04
       151      11     6704      16640       0,06 72
        89       7     1172       5524       0,25 88
       333      15     1796       5992       0,59 68
       190      12     1744       8884       0,13 44
       402      33    21376      29240      40,86 32

   # Filtrar los procesos que están utilizando más de 100 MB de memoria
   Get-Process | Where-Object { $_.WorkingSet -gt 100MB }
   
   # Filtrar procesos ejecutados por un usuario específico (como administrador)
   Get-Process -IncludeUserName | Where-Object { $_.UserName -like "*Usuario1" }
   
   # Filtrar procesos que no responden
   Get-Process | Where-Object { $_.Responding -eq $false }
   
* **Sort-Object** Ordena una colección de objetos según una o más propiedades.


  .. code-block:: powershell

   Get-Process | Sort-Object CPU -Descending

   # Handles  NPM(K)    PM(K)      WS(K)     CPU(s)     Id  SI ProcessName     
   # -------  ------    -----      -----     ------     --  -- -----------     
   # 1521     113    56476      63008     179,89    528   0 lsass
   #  687     198   224592     141488     161,36   1800   0 MsMpEng
   #  253      14    10544      12600     119,41   1604   0 svchost
   #  993      39    22360      44860      95,70    360   0 svchost
   #  401      33    20508      28288      30,86   1632   0 dfsrs
   #  760      43     8184      24432      18,48    836   0 svchost
   # 1055       0       40        140       8,22      4   0 System
   #  470      19     4100      10436       5,36    844   0 svchost
   # .
   # .
   # .


* **New-Object** Crea una instancia de un objeto .NET u otro tipo de objeto.

  .. code-block:: powershell

   $obj = New-Object -TypeName PSObject -Property @{Name="Tutankamón"; Age=3358}

   # PS C:> $obj
   # 
   # Age Name      
   #  --- ----
   # 3358 Tutankamón
   #
   # PS C:> $obj.Name
   # Tutankamón

* **ForEach-Object** Ejecuta un bloque de script en cada objeto de una colección que pasa a través del pipeline.
   
  .. code-block:: powershell
  
   Get-Process | ForEach-Object { $_.Name.ToUpper() }
   
* **Measure-Object** Calcula propiedades estadísticas de objetos como el recuento, suma, promedio, etc.

  .. code-block:: powershell
  
   Get-Process | Measure-Object CPU -Sum
   
   
* **Group-Object** Agrupa los procesos por su nombre.
  
  .. code-block:: powershell
  
   Get-Process | Group-Object Name

* **Export-Csv** guarda los objetos en un archivo CSV, que se abre con una hoja de cálculo, e **Import-Csv** los vuelve a leer como objetos. Es como se pasan datos de PowerShell a otros programas, por ejemplo para crear muchos usuarios a partir de una lista.

  .. code-block:: powershell

   Get-Service | Select-Object Name, Status, StartType | Export-Csv servicios.csv -NoTypeInformation
   Import-Csv servicios.csv | Where-Object Status -eq Stopped
   
   
Visualizadores de archivos, filtros y búsqueda de información
=============================================================

* **more** mostrar archivos haciendo pausa en cada pantalla
* **cat -> Get-Content** visualizar el contenido archivo

  **Get-Content archivo.dat -tail 10 -wait** es como el comando tail -f en GNULinux
  
  **(Get-Content archivo.dat)[2]** podemos ver la linea 3

* **select -> Select-Object** se utiliza para seleccionar y proyectar propiedades específicas de un objeto.

* **% -> ForEach-Object** se utiliza para procesar cada objeto en un flujo de datos.

  **Get-Content -head 3 archivo.dat | select -Last 1**
  
* **sls -> Select-String = grep** filtrar,
* **Select-String -Pattern <texto>** -Quiet nos devuelve el texto o nada
* **ft -> Format-Table** dar a la salida formato de tabla :

  **Get-Service | Format-Table -Property Name, DependentServices**


Ejemplo:

.. code-block:: powershell

  PS C:\> cat archivo.dat  
  1 linea
  2 linea
  3 linea
  4 linea
  5 linea 

  PS C:\> (Get-Content archivo.dat)[2]
  3 linea
 
  PS C:\> Get-Content -head 3 archivo.dat | select -last 1 
  3 linea   
 
  PS C:\> Get-Content -head 3 archivo.dat | select -First 3
  1 linea
  2 linea
  3 linea

  PS C:\> Get-Content archivo.dat | %{ $_ -replace '2', 'B' }     # % -> ForEach-Object
  1 linea
  B linea
  3 linea
  4 linea
  5 linea

  PS C:\> Get-Content archivo.dat | %{ $_ -replace '2', 'B' } | sort
  1 linea
  3 linea
  4 linea
  5 linea
  B linea 
 
  PS C:\> sls 2 archivo.dat   

  archivo.dat:2:2 linea

  PS C:\> sls linea archivo.dat 
  archivo.dat:1:1 linea
  archivo.dat:2:2 linea
  archivo.dat:3:3 linea
  archivo.dat:4:4 linea
  archivo.dat:5:5 linea

  PS C:\> sls linea archivo.dat -Quiet
  True
  PS C:\> sls J archivo.dat -Quiet    
  False
 
  PS C:\> Get-Content archivo.dat | Select-String -Pattern  2  
 
  2 linea


  PS C:\> Get-Content archivo.dat | Select-String -Pattern  liena
  PS C:\> Get-Content archivo.dat | Select-String -Pattern  linea

  1 linea
  2 linea
  3 linea
  4 linea
  5 linea

  PS C:\> Get-Service | Format-Table -Property Name, Displayname | select -First 4          
  Name                                       DisplayName
  ----                                       -----------
  ADWS                                       Servicios web de Active  Directory 
  AJRouter                                   Servicio de enrutador de AllJoyn

Información de hardware
=======================

* **Get-PSDrive** cmdlet obtiene las unidades de la sesión actual.
* **Get-NetAdapter** en PowerShell te mostrará información sobre las interfaces de red
* **Get-WmiObject** obtener información sobre el hardware consultando WMI (es el método clásico de Windows PowerShell)
* **Get-CimInstance** se utiliza para recuperar instancias de una clase (es el sustituto moderno de Get-WmiObject, el único disponible en PowerShell 7)

Ejemplo:

.. code-block:: powershell

  PS C:\>  Get-PSDrive                                                                                                          
  
  Name           Used (GB)     Free (GB) Provider      Root                                                     CurrentLocation
  ----           ---------     --------- --------      ----                                                     --------------- 
  Alias                                  Alias
  C                   8,28         91,07 FileSystem    C:\
  Cert                                   Certificate   \
  D                                      FileSystem    D:\
  Env                                    Environment
  Function                               Function
  HKCU                                   Registry      HKEY_CURRENT_USER
  HKLM                                   Registry      HKEY_LOCAL_MACHINE
  Variable                               Variable
  WSMan                                  WSMan     

  PS C:\> Get-PSDrive -PSProvider FileSystem                                                                     
         
  Name           Used (GB)     Free (GB) Provider      Root                                                     CurrentLocation
  ----           ---------     --------- --------      ----                                                     --------------- 
  C                   8,28         91,07 FileSystem    C:\
  D                                      FileSystem    D:\   

  PS C:\> Get-PSDrive -PSProvider FileSystem |  Select-Object Name, Used, Free                         
  
  Name       Used        Free
  ----       ----        ----
  C    8886775808 97782759424
  D             0   

  PS C:\> Get-PSDrive -PSProvider FileSystem |  Select-Object Name, Used, Free |  Select-Object -Index 0                                   
  Name       Used        Free
  ----       ----        ----
  C    8886775808 97782759424 
 

  PS C:\> $particion_C=$(Get-PSDrive -PSProvider FileSystem |  Select-Object Name, Used, Free |  Select-Object -Index 0)
  PS C:\> echo $particion_C.Used
  8886775808
  
  PS C:\> $porcentaje=100*$particion_C.Used/($particion_C.Used+$particion_C.Free)
  PS C:\> echo $porcentaje
  8,33112827263359
  
  PS C:\> $porcentaje=[math]::Round(100*$particion_C.Used/($particion_C.Used+$particion_C.Free),2)
  PS C:\> echo $porcentaje
  8,33
  
  PS C:\> echo "El $porcentaje % de la partición C esta ocupada"
  El 8.33 % de la partición C esta ocupada
 
 
 
Ejemplo:

.. code-block:: powershell

  PS C:\> (Get-WmiObject Win32_Processor).caption
  Intel64 Family 6 Model 142 Stepping 10
  
  PS C:\> (Get-WmiObject Win32_ComputerSystem).SystemType
  x64-based PC
  
  PS C:\> (Get-WmiObject Win32_Processor).name
  Intel(R) Core(TM) i5-8250U CPU @ 1.60GHz
  
  PS C:\> ((Get-WmiObject Win32_Processor).name).split("@")[1]
  1.60GHz
  
  PS C:\> Get-WmiObject -Class Win32_Processor | Select -Property Name, Number* 

  Name                                     NumberOfCores NumberOfEnabledCore NumberOfLogicalProcessors
  ----                                     ------------- ------------------- -------------------------
  Intel(R) Core(TM) i5-8250U CPU @ 1.60GHz             2                                             2

  
  PS C:\> Get-WmiObject -Class Win32_Processor | Select-Object NumberOfCores

  NumberOfCores
 -------------
              2

  PS C:\> Get-WmiObject win32_processor | Select-Object LoadPercentage
  
  LoadPercentage
  --------------
              44
   

  PS C:\> Get-WmiObject -class "Win32_Processor"| % { 
  >>     Write-Host "CPU ID: "
  >>     Write-Host $_.DeviceID
  >>     Write-Host "CPU Model: "
  >>     Write-Host $_.Name
  >>     Write-Host "CPU Cores: "
  >>     Write-Host $_.NumberOfCores
  >>     Write-Host "CPU Max Speed: "
  >>     Write-Host $_.MaxClockSpeed
  >>     Write-Host "CPU Status: "
  >>     Write-Host $_.Status
  >>     Write-Host 
  >> }
  CPU ID: 
  CPU0
  CPU Model:
  Intel(R) Core(TM) i5-8250U CPU @ 1.60GHz
  CPU Cores: 
  2
  CPU Max Speed:
  1800
  CPU Status: 
  OK
 

Ejemplo:

.. code-block:: powershell

  PS C:\>  Get-CimInstance -ClassName Win32_OperatingSystem

  SystemDirectory     Organization BuildNumber RegisteredUser     SerialNumber            Version   
  ---------------     ------------ ----------- --------------     ------------            -------   
  C:\Windows\system32              20348       Usuario de Windows 00454-40000-00001-AA444 10.0.20348
    
   
  PS C:\> $(Get-CimInstance -ClassName Win32_OperatingSystem).FreePhysicalMemory                       
  986776
  
  PS C:\> $(Get-CimInstance -ClassName Win32_OperatingSystem).TotalVirtualMemorySize
  3276340
  
  PS C:\> $(Get-CimInstance -ClassName Win32_OperatingSystem).NumberOfUsers                             
  6
  
  PS C:\> $(Get-CimInstance -ClassName Win32_OperatingSystem).BootDevice   
  \Device\HarddiskVolume1
  
  PS C:\> $(Get-CimInstance -ClassName Win32_OperatingSystem).Version   
  10.0.20348
  
  PS C:\> $(Get-CimInstance -ClassName Win32_OperatingSystem).WindowsDirectory
  C:\Windows
  
  PS C:\> $(Get-CimInstance -ClassName Win32_OperatingSystem).CountryCode                              
  34


Configuración de Windows (PowerShell)
=====================================

* **Reiniciar**

  .. code-block:: PowerShell
 
   shutdown /r
   shutdown /r /f    #reinicia forzando el cierre de las aplicaciones
   
* **Apagar**  

  .. code-block:: PowerShell
 
   shutdown /s   
 
* **Consultar IP**

  .. code-block:: PowerShell
  
   ipconfig

    
* **Cambiar IP**

  .. code-block:: PowerShell
  
   netsh interface ip set address name="Ethernet" source=static addr=10.4.104.100 mask=255.0.0.0 gateway=10.0.0.2


* **Cambiar y consultar el DNS**   

  .. code-block:: PowerShell
  
   ipconfig /all #consultar dns
   netsh interface ip set dns "Ethernet" static 8.8.8.8

* **Cambiar el nombre del equipo**

  .. code-block:: PowerShell
  
   Rename-Computer -NewName "WS22tunombre"

* **Habilitar ping**  

  .. code-block:: PowerShell
  
   netsh advfirewall firewall add rule name="Habilitar respuesta ICMP IPv4" protocol=icmpv4:8,any dir=in action=allow

* **Ver información de los puertos**

  .. code-block:: PowerShell

   # Mostrar todos los puertos abiertos
   netstat -an   
   
   # Mostrar conexiones y puertos en escucha
   netstat -ano

   # Ver el proceso asociado a un puerto
   Get-Process -Id (Get-NetTCPConnection -LocalPort 80).OwningProcess

* **Comprobar la red con cmdlets**

  .. code-block:: PowerShell

   Get-NetIPAddress -AddressFamily IPv4             # direcciones IPv4 de cada interfaz
   Test-Connection 8.8.8.8 -Count 2                 # el ping de PowerShell
   Test-NetConnection 10.4.104.100 -Port 22         # comprueba si un puerto está abierto (TcpTestSucceeded)
   Resolve-DnsName www.google.com                   # consulta DNS, como nslookup

  ``Test-NetConnection`` es muy útil para saber si un servicio responde: el ping puede estar bloqueado por el cortafuegos y el puerto estar abierto, o al revés.

Instalar el servidor ssh
========================

.. code-block:: powershell

 #Primero buscamos características disponibles en línea que coincidan con el patrón 
 Get-WindowsCapability -Online | Where-Object Name -like 'OpenSSH*'
 
 #Luego la añadimos:
 Add-WindowsCapability -Online -Name OpenSSH.Server~~~~0.0.1.0
   
 #Iniciar el servicio ssh :
 Start-Service sshd
   
 #Para reiniciarlo
 Restart-Service sshd
   
 #Para iniciar el servicio ssh durante el arranque de forma automática:
 Set-Service -Name sshd -StartupType Automatic
   
 #Para conectarse sin contraseña primero copia tu clave publica 
 scp -P22 .ssh/id_rsa.pub Administrador@IP:C:\Users\Administrador\.ssh\authorized_keys
   
 #Después ya te puedes conectar sin meter contraseña
 ssh -X Administrador@IP

Para instalarlo con un solo comando:

.. code-block:: powershell

  Add-WindowsCapability -Online -Name $(Get-WindowsCapability -Online | Where-Object Name -like 'OpenSSH.server*' | Select-Object  Name| Select-Object -Index 0)


En el caso que que quieras conectarte a una sesión de powershell, abre el archivo .ssh/config. Si no existe, puedes crearlo y agrega las siguientes líneas, donde la \<ip\> es la **ip o el nombre del equipo al que nos conectamos** y queremos loguarnos directamente con powershell:

.. code-block:: PowerShell
 
  Host <ip>
    RequestTTY force
    RemoteCommand powershell -NoLogo -NoProfile


Gestores de paquetes: winget y Chocolatey
=========================================

Un **gestor de paquetes** instala, actualiza y desinstala programas desde la línea de comandos, como ``apt`` en GNU/Linux. En Windows los más usados son **winget** y **Chocolatey**, y se manejan casi igual:

.. list-table::
   :header-rows: 1
   :widths: 22 39 39

   * -
     - winget
     - Chocolatey
   * - Quién lo hace
     - Microsoft
     - Chocolatey Software, con un repositorio de la comunidad
   * - Viene con Windows
     - Sí, en Windows 10 y 11
     - No, hay que instalarlo con un script
   * - Buscar
     - ``winget search vim``
     - ``choco search vim``
   * - Instalar
     - ``winget install vim.vim``
     - ``choco install vim``
   * - Ver lo instalado
     - ``winget list``
     - ``choco list``
   * - Actualizar todo
     - ``winget upgrade --all``
     - ``choco upgrade all``
   * - Desinstalar
     - ``winget uninstall vim.vim``
     - ``choco uninstall vim``
   * - Cómo instala
     - Descarga el instalador oficial del programa y lo ejecuta sin preguntar; a veces no lo añade al PATH
     - Usa sus propios paquetes y deja los programas en el PATH
   * - Límite de descargas
     - No suele dar problemas, porque descarga de la web de cada programa
     - El repositorio de la comunidad limita las descargas por IP

En winget cada programa tiene un identificador (``vim.vim``, ``Mozilla.Firefox``...), que es el que sale en la columna **Id** de ``winget search``. La primera vez que se usa pregunta si aceptas los términos del origen: hay que responder ``Y``.

.. warning::

   En un aula todos los equipos salen a Internet con la misma IP pública. Si muchos usan Chocolatey a la vez, su repositorio puede bloquear las descargas con un error **429 Too Many Requests**. winget no tiene ese problema.

Instalar editor vi
==================

* Con Chocolatey:

  .. code-block:: powershell
  
    #Instalar Chocolatey (si aún no lo tienes):
    Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://chocolatey.org/install.ps1'))
  
    choco install vim
  
* Con winget (no añade vim al PATH, así que hay que crear un alias; cambia ``vim91`` por la carpeta que salga en el ``ls``):

  .. code-block:: powershell

    winget install vim.vim
    ls "C:\Program Files\Vim"
    Set-Alias -Name vi -Value "C:\Program Files\Vim\vim91\vim.exe"

* Descargando el instalador [#alias]_:

  .. code-block:: powershell
  
    # Visita el sitio oficial de Vim para Windows en https://www.vim.org/download.php
    # Descarga el instalador adecuado para tu sistema, en mi caso:
     curl.exe https://www.vim.org/downloads/gvim_9.1.1825_x64.exe -o .\gvim.exe
  
    # Ejecutalo dentro de Windows, o desde una conexión en la que se exporte el display
    ./gvim.exe
  
    # Crea un alias:
    Set-Alias -Name vi -Value 'C:\Program Files (x86)\Vim\vim91\vim.exe'


    # Configuración de vi:
    cat .vimrc 
    filetype plugin indent off
   
 

Gestión de usuarios
===================

Para ser administrador

.. code-block:: powershell

 start-process powershell -verb runas

* **Listar usuarios, grupos y usuarios del grupo**

  .. code-block:: PowerShell

   Get-LocalUser
   Get-LocalGroup
   Get-LocalGroupMember -Name "nombre_grupo"
  
* **Crear un usuario con contraseña**

  .. code-block:: PowerShell
  
    $Password = Read-Host -AsSecureString
    New-LocalUser -Name nombre_usuario -Password $Password
  
    #Sin que pida confirmación
    $Password = ConvertTo-SecureString "alumno" -AsPlainText -Force 
    
* **Crear un usuario sin contraseña**

  .. code-block:: PowerShell
  
   New-LocalUser -Name "nombre_usuario" -NoPassword
   
   #Se la podemos asignar después: 
   Set-LocalUser -Name "nombre_usuario" -Password $Password
   
* **Asignar usuario a un grupo**

  .. code-block:: PowerShell
  
   Add-LocalGroupMember -Group "nombre_grupo" -Member "nombre_usuario"
  
* **Eliminar un usuario**

  .. code-block:: PowerShell
  
   Remove-LocalUser -Name "nombre_usuario"
  
* **Crear y borrar un grupo**

  .. code-block:: PowerShell
  
   New-LocalGroup -Name "nombre_grupo"
   Remove-LocalGroup -Name "nombre_grupo"

* `Configuración en AD <https://dgtrabada.github.io/so/windows/09_Caso_practico_AD_sin_GUI.html>`_


.. rubric:: Notas

.. [#alias] 
  
  Para crear un alias que esté disponible al principio de cada sesión de PowerShell, debes agregar el comando Set-Alias al archivo de perfil de PowerShell. El archivo de perfil es un script que se ejecuta automáticamente cada vez que inicias una nueva sesión de PowerShell.
  
  Los perfiles pueden ser específicos del usuario o del sistema. Aquí te muestro cómo crear un alias en tu perfil de usuario:

  No hace falta ser administrador para el perfil de tu usuario. Lo que sí hace falta es permitir que se ejecuten scripts, porque en Windows 11 la directiva de ejecución viene en ``Restricted`` y el perfil no se ejecutaría:

  .. code-block:: powershell

    Set-ExecutionPolicy RemoteSigned -Scope CurrentUser


  Verifica la existencia del archivo de perfil. Puedes hacerlo ejecutando el siguiente comando:
  
  .. code-block:: powershell
  
    Test-Path $PROFILE

  Si el comando anterior devuelve False, significa que no tienes un archivo de perfil. En ese caso, puedes crear uno ejecutando el siguiente comando:

  .. code-block:: powershell

    PS C:\> Test-Path $PROFILE
    False
    PS C:\> New-Item -Path $PROFILE -Type File -Force
       Directorio: C:\Users\dani\Documents\WindowsPowerShell

    Mode                 LastWriteTime         Length Name
    ----                 -------------         ------ ----
    -a----        04/05/2026      9:07              0 Microsoft.Pow
                                                  erShell_profile.ps1

  Abre el archivo de perfil en tu editor de texto preferido. Puedes hacerlo ejecutando el siguiente comando:

  .. code-block:: powershell

    C:\Program Files (x86)\Vim\vim91\vim.exe $PROFILE
    
  .. code-block:: powershell

    notepad $PROFILE

  Agrega el comando Set-Alias con el alias que deseas crear y el comando que deseas asociar. Por ejemplo:

  .. code-block:: powershell
  
    Set-Alias -Name vi -Value 'C:\Program Files (x86)\Vim\vim91\vim.exe'

  Guarda el archivo y cierra el editor de texto.

  Cierra y vuelve a abrir PowerShell. El alias que agregaste debería estar disponible al principio de cada sesión.

.. toctree::
   :hidden:

   06b_ejercicios_powershell_comandos.rst
   06_cuestionario_powershell.rst
   06c_ejercicios_powershell_usuarios.rst
   06d_ejercicios_comandos_dos.rst
