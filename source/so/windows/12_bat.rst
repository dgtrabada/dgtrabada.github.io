**************
Scripting .bat
**************

Un archivo o programa de procesamiento por lotes es un archivo de texto sin formato que contiene uno o más comandos de MS-DOS y que tiene asignada la extensión **.bat**.

Cuando se escribe el nombre del programa de procesamiento por lotes en la línea de comandos (cmd), los comandos se ejecutan como un grupo. Es el lenguaje de scripting clásico de MS-DOS y Windows, anterior a PowerShell.

* **pause**: suspende la ejecución de un programa de procesamiento por lotes y muestra un mensaje indicando al usuario que presione cualquier tecla para continuar.

* **rem** permite que se incluyan comentarios

* **echo [texto]** muestra el texto por pantalla. Con **echo on/off** se activa o desactiva que cada comando se muestre por pantalla al ejecutarse, y la ``@`` delante de un comando evita que se muestre ese comando concreto: por eso los scripts suelen empezar con ``@echo off`` (desactiva la presentación de comandos sin mostrarse ni siquiera él mismo).

  Ejemplo:

  .. code-block:: bat

   C:\>type hola.bat
   @echo off
   rem Esto es un comentario
   rem con @echo on se presentarian los comandos por pantalla
   echo Hola Mundo
   pause
   C:\>hola.bat
   Hola Mundo
   Presione una tecla para continuar . . .

* **for** (repite un comando)

  .. code-block:: bat

   FOR %%variable IN (conjunto) DO comando [parametros_del_comando]

  Ojo: dentro de un archivo .bat la variable se escribe con dos porcentajes (``%%j``), pero al usar for directamente en la línea de comandos se escribe con uno solo (``%j``).

  Ejemplo con ``/L``, que genera una lista de números (inicio, paso, fin):

  .. code-block:: bat

   C:\>type for.bat
   @echo off
   echo -------------------------------
   echo cuenta hasta 10 de 2 en 2
   for /L %%j in (1,2,10) do echo hola %%j

   C:\>for.bat
   -------------------------------
   cuenta hasta 10 de 2 en 2
   hola 1
   hola 3
   hola 5
   hola 7
   hola 9

  Con el parámetro ``/R`` el comando se ejecuta recursivamente, recorriendo el directorio y todos sus subdirectorios (aquí en la línea de comandos, por eso la variable lleva un solo ``%``):

  .. code-block:: bat

   for /R %x in (*) do @echo %x

  Visualizamos todas las dll que empiecen por A de C:\\Windows\\System32:

  .. code-block:: bat

   for /R C:\Windows\System32 %x in (A*.dll) do @echo %x

* **Parámetros de entrada**: a los valores suministrados al ejecutar el archivo .bat se les llama argumentos y se denotan %0, %1, ..., %9 (%0 es el propio nombre del script).

* **shift** cambia los valores de los parámetros reemplazables %0 a %9 copiando cada parámetro en el anterior, es decir, el valor de %1 es copiado en %0, el valor de %2 es copiado en %1 y así sucesivamente. Sirve para procesar más de 9 argumentos o para recorrerlos uno a uno.

  .. code-block:: bat

   C:\>type args.bat
   @echo off
   echo el script se llama %0
   echo el primer argumento es %1 y el segundo %2
   shift
   echo tras shift, el primer argumento es %1

   C:\>args.bat uno dos tres
   el script se llama args.bat
   el primer argumento es uno y el segundo dos
   tras shift, el primer argumento es dos

* **if** (condicional)

  .. code-block:: bat

   C:\>type if.bat
   @echo off
   set a=%1
   set b=%2
   echo a = %a% ; b = %b%
   if %a% equ %b% echo %a% y %b% son iguales
   if %a% neq %b% echo %a% y %b% son distintos
   if %a% leq %b% echo %a% es menor o igual que %b%
   if %a% geq %b% echo %a% es mayor o igual que %b%
   if %a% lss %b% echo %a% es menor que %b%
   if %a% gtr %b% echo %a% es mayor que %b%
   echo -------------------------------------

   C:\> if.bat 3 3
   a = 3 ; b = 3
   3 y 3 son iguales
   3 es menor o igual que 3
   3 es mayor o igual que 3
   -------------------------------------

   C:\> if.bat 3 5
   a = 3 ; b = 5
   3 y 5 son distintos
   3 es menor o igual que 5
   3 es menor que 5
   -------------------------------------

   C:\> if.bat 3 1
   a = 3 ; b = 1
   3 y 1 son distintos
   3 es mayor o igual que 1
   3 es mayor que 1
   -------------------------------------

* **goto** salta a una línea marcada por una etiqueta (una línea que empieza por ``:``) dentro del programa de procesamiento por lotes. Combinado con if permite construir bucles:

  .. code-block:: bat

   C:\>type goto.bat
   @echo off
   set /a contador=0
   :inicio
   set /a contador+=1
   echo vuelta %contador%
   if %contador% lss 3 goto inicio
   echo fin

   C:\>goto.bat
   vuelta 1
   vuelta 2
   vuelta 3
   fin

Ejercicios
==========

.. raw:: html

   <details class="ejercicio" id="ejercicio-01-firma-con-type"><summary>Ejercicio 01: firma con type</summary>

* Crea un archivo llamado **signat.dat** con un dibujo parecido al siguiente:

  .. code-block:: text

                         ' ' '
                        ( 0 0 )
     -----------oOo-------(_)-------------------------
    |            Pon tu nombre y apellido             |
    |                  Administrador                  |
     --------------------------------oOo--------------
                       |__| |__|
                        oOo oOo

* Crea un archivo llamado **Ejercicio_01.bat** que borre la pantalla y muestre el contenido del archivo anterior con el comando ``type``.

* Sube el **pantallazo**\ :sup:`1`, con la salida de:

  .. code-block:: bat

     type Ejercicio_01.bat
     Ejercicio_01.bat

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-02-comparar-dos-numeros"><summary>Ejercicio 02: comparar dos números</summary>

* Crea un archivo llamado **Ejercicio_02.bat** que reciba dos números como argumentos y diga si son iguales o si el primero es mayor o menor que el segundo.

* Sube el **pantallazo**\ :sup:`2`, con la salida de:

  .. code-block:: bat

     type Ejercicio_02.bat
     Ejercicio_02.bat 2 1
     Ejercicio_02.bat 1 2
     Ejercicio_02.bat 2 2

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-03-comprobar-si-existe-un-archivo"><summary>Ejercicio 03: comprobar si existe un archivo</summary>

* Crea un archivo llamado **Ejercicio_03.bat** que reciba un archivo como argumento y diga si existe. Si tiene extensión **txt**, que además muestre su contenido por pantalla.

* Crea antes el archivo **archivo.txt** con lo que quieras dentro y sube el **pantallazo**\ :sup:`3`, con la salida de:

  .. code-block:: bat

     type Ejercicio_03.bat
     Ejercicio_03.bat archivo.txt

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-04-menu-con-etiquetas"><summary>Ejercicio 04: menú con etiquetas</summary>

* Crea un archivo llamado **Ejercicio_04.bat** que te dé a elegir entre tres opciones (a/b/c) y que cada opción vaya a una etiqueta diferente:

  * con la opción **a** se muestra: ``opcion1``
  * con la opción **b** se muestra: ``opcion2``
  * con la opción **c** se muestra: ``opcion3``
  * con cualquier otra entrada se muestra: ``opcion incorrecta``

* Sube el **pantallazo**\ :sup:`4`, con la salida de ``type Ejercicio_04.bat`` y de ejecutar ``Ejercicio_04.bat`` tres veces, eligiendo **a**, **b** y **x**.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-05-analizar-scriptmenu-bat"><summary>Ejercicio 05: analizar ScriptMenu.bat</summary>

Descárgate :download:`ScriptMenu.bat <12_bat/ScriptMenu.bat>`, míralo, estúdialo y explica con tus palabras qué hace.

.. literalinclude:: 12_bat/ScriptMenu.bat
   :language: bat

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
