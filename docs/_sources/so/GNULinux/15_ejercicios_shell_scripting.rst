*****************************
Ejercicios de shell scripting
*****************************

disk.sh
"""""""

.. tabs::

    .. tab:: disk.sh

        Crea un script llamado **disk.sh** que imprima por pantalla el porcentaje que esta ocupada la partición ``/home``. Tiene que quedar:

        ``75% /home``

    .. tab:: Solución

        .. literalinclude:: scripts/disk.sh
           :language: shell

mem.sh
"""""""

.. tabs::

    .. tab:: mem.sh

        Crea un script llamado **mem.sh**, obtiene solamente la memoria en MB ocupada y haz que se escriban en un archivo llamado ``free.log`` cada vez que se ejecute, sin borrar el anterior registro.

    .. tab:: Solución

        .. literalinclude:: scripts/mem.sh
           :language: shell

mac.sh
""""""

.. tabs::

    .. tab:: mac.sh

        Crea un script llamado **mac.sh** que obtiene la MAC de tu tarjeta de red

    .. tab:: Solución

        .. literalinclude:: scripts/mac.sh
           :language: shell

lastlog_ip.sh
"""""""""""""

.. tabs::

    .. tab:: lastlog_ip.sh

        Crea un script llamado **lastlog_ip.sh** que muestre un listado ordenado con el nº de veces que se ha logueado cada ip.

        Para que todos trabajemos con los mismos datos, descarga el archivo `last_w.log <https://raw.githubusercontent.com/dgtrabada/dgtrabada.github.io/refs/heads/master/source/so/GNULinux/scripts/last_w.log>`_, que simula la salida de este comando en una máquina con muchas conexiones:

        .. code-block:: bash

           last -w > last_w.log

        Utiliza ``cat last_w.log`` en lugar de ``last -w``, tiene que quedar

        .. code-block:: bash
          
           16 10.2.104.100
           11 10.2.3.100
           10 139.47.103.76
           9 10.2.105.100
           8 2.153.195.106
           8 10.2.4.100
           8 10.2.105.106
           7 10.2.104.101
           6 10.2.3.101
           5 150.244.65.12
           5 10.2.106.100
           4 88.27.14.203
           4 10.2.4.101
           3 79.145.22.87
           3 10.2.106.101
           2 62.83.190.44
           2 10.2.105.101
           1 83.45.201.19
           1 10.2.107.100


    .. tab:: Solución

        .. literalinclude:: scripts/lastlog_ip.sh
           :language: shell

    .. tab:: Solución (for)

        .. literalinclude:: scripts/lastlog_ip_for.sh
           :language: shell

lastlog.sh
""""""""""

.. tabs::

    .. tab:: lastlog.sh

        Crea un script llamado **lastlog.sh** que muestre un listado ordenado con el nº de veces que se ha logueado cada usuario.

        Para que todos trabajemos con los mismos datos, descarga el archivo `last_w.log <https://raw.githubusercontent.com/dgtrabada/dgtrabada.github.io/refs/heads/master/source/so/GNULinux/scripts/last_w.log>`_, que simula la salida de este comando en una máquina con muchas conexiones:

        .. code-block:: bash

           last -w > last_w.log

        Utiliza ``cat last_w.log`` en lugar de ``last -w``, tiene que quedar

        .. code-block:: bash
          
           24 alumno1
           20 alumno2
           18 alumno3
           14 alumno4
           11 alumno5
           9 alumno6
           7 alumno7
           5 alumno8
           3 profesor
           2 root


    .. tab:: Solución

        .. literalinclude:: scripts/lastlog.sh
           :language: shell

    .. tab:: Solución (for)

        .. literalinclude:: scripts/lastlog_for.sh
           :language: shell

tabla_multiplicar_read.sh
"""""""""""""""""""""""""

.. tabs::

    .. tab:: tabla_multiplicar_read.sh

        Crea un script llamado **tabla_multiplicar_read.sh** que pide un número al usuario y muestre su tabla de multiplicar

    .. tab:: Solución

        .. literalinclude:: scripts/tabla_multiplicar_read.sh
           :language: shell


tabla_multiplicar.sh
""""""""""""""""""""

.. tabs::

    .. tab:: tabla_multiplicar.sh

        Crea un script llamado **tabla_multiplicar.sh**, ahora no preguntará por el número al usuario y haz que muestre su tabla de multiplicar cuando se ejecute por ejemplo ``./tabla_multiplicar.sh <N>`` siendo <N> un numero del 1 al 10.

        * En el caso de ejecutar ``./tabla_multiplicar.sh --help`` mostrara un mensaje de ayuda (consejo utiliza una función)
        * En el caso de ejecutar ``./tabla_multiplicar.sh`` sin argumentos se ejecutara la opción de --help


    .. tab:: Solución

        .. literalinclude:: scripts/tabla_multiplicar.sh
           :language: shell

    .. tab:: Solución (case)

        .. literalinclude:: scripts/tabla_multiplicar_case.sh
           :language: shell

    .. tab:: Solución (array)

        .. literalinclude:: scripts/tabla_multiplicar_array.sh
           :language: shell

gauss.sh
""""""""

.. tabs::

    .. tab:: gauss.sh

        Cuenta la historia que, cuando Carl Friedrich Gauss era niño, su maestro mandó a la clase sumar todos los números del 1 al 100 para tenerlos un buen rato ocupados. Gauss dio la respuesta en un momento: se dio cuenta de que 1 + 100, 2 + 99, 3 + 98... siempre suman 101, y que hay 50 parejas, así que la suma es 50 · 101 = 5050. En general, la suma de los números del 1 al N es:

        .. code-block:: none

           1 + 2 + 3 + ... + N = N·(N+1)/2

        Crea un script llamado **gauss.sh** que reciba un número N como argumento, sume con un bucle los números del 1 al N y compruebe que el resultado coincide con la fórmula de Gauss. Si se ejecuta sin argumentos, mostrará cómo se usa:

        .. code-block:: bash

           $ ./gauss.sh 100
           Sumando con un bucle del 1 al 100: 5050
           Con la fórmula de Gauss N*(N+1)/2: 5050
           Coinciden

    .. tab:: Solución

        .. literalinclude:: scripts/gauss.sh
           :language: shell

suma_par_impar.sh
"""""""""""""""""

.. tabs::

    .. tab:: suma_par_impar.sh

        Crea un script llamado **suma_par_impar.sh** que reciba un número N como argumento. Tiene que cumplir los siguientes requisitos:

        * Con la opción ``--help`` (y también si se ejecuta sin argumentos) muestra un mensaje de ayuda. Usa una función.

        * N tiene que estar entre 1 y 20. Si no lo está, muestra el siguiente error y termina:

          .. code-block:: bash

             $ ./suma_par_impar.sh 25
             Error: N tiene que estar entre 1 y 20

        * Muestra los números del 1 al N, indicando si cada uno es par o impar.

        * Al final muestra la suma de los pares y la de los impares:

          .. code-block:: bash

             $ ./suma_par_impar.sh 5
             1 impar
             2 par
             3 impar
             4 par
             5 impar
             Suma de pares: 6, suma de impares: 9

    .. tab:: Solución

        .. literalinclude:: scripts/suma_par_impar.sh
           :language: shell

primos.sh
"""""""""

.. tabs::

    .. tab:: primos.sh

        Crea un script llamado **primos.sh** que reciba dos números y muestre los números primos que hay entre ellos. Usa una función **EsPrimo** que responda con ``return 0`` si el número es primo y con ``return 1`` si no lo es.

        .. code-block:: bash

           $ ./primos.sh 1 30
           2 3 5 7 11 13 17 19 23 29

           $ ./primos.sh
           Uso: ./primos.sh A B

        Pista: un número es primo si es mayor que 1 y no se puede dividir entre ningún otro, es decir, si ningún resto (``%``) da 0. Puedes comprobar el resultado con ``factor 29``: si solo sale el propio número, es primo.

    .. tab:: Solución

        .. literalinclude:: scripts/primos.sh
           :language: shell

horoscopo.sh
""""""""""""

.. tabs::

    .. tab:: horoscopo.sh

        Crea un script llamado **horoscopo.sh** que pregunte el año de nacimiento y diga qué animal te corresponde en el horóscopo chino. Los animales se repiten cada 12 años: el resto de dividir el año entre 12 es 0 para el mono, 1 para el gallo, 2 para el perro, y así sucesivamente: cerdo, rata, buey, tigre, conejo, dragón, serpiente, caballo y cabra.

        .. code-block:: bash

           $ ./horoscopo.sh
           ¿En qué año naciste? 2000
           Tu animal es: dragón

           $ ./horoscopo.sh
           ¿En qué año naciste? abc
           Escribe un año de cuatro cifras

        Pista: guarda los animales en un array, en ese orden. El año chino empieza entre enero y febrero, así que a los nacidos en esas fechas les puede tocar el animal anterior; no hace falta tenerlo en cuenta.

    .. tab:: Solución

        .. literalinclude:: scripts/horoscopo.sh
           :language: shell

capicua.sh
""""""""""

.. tabs::

    .. tab:: capicua.sh

        Crea un script llamado **capicua.sh** que pida números y diga si son capicúas (se leen igual al derecho que al revés). Termina cuando se escribe **0**. Si lo escrito no es un número, avisa y vuelve a pedirlo.

        .. code-block:: bash

           $ ./capicua.sh
           Dime un número (0 para salir): 12321
           12321 es capicúa
           Dime un número (0 para salir): 1234
           1234 no es capicúa
           Dime un número (0 para salir): 12a
           Escribe solo números
           Dime un número (0 para salir): 0

        Pista: ``echo 1234 | rev`` le da la vuelta a una cadena, y ``[[ "$num" =~ ^[0-9]+$ ]]`` comprueba que solo tenga cifras.

    .. tab:: Solución

        .. literalinclude:: scripts/capicua.sh
           :language: shell

validar_ip.sh
"""""""""""""

.. tabs::

    .. tab:: validar_ip.sh

        Crea un script llamado **validar_ip.sh** que reciba una o varias IP y diga si son correctas. Una IP es correcta si tiene **cuatro números separados por puntos** y cada uno está **entre 0 y 255**. Usa una función **ValidarIP** que responda con ``return 0`` si es correcta y con ``return 1`` si no lo es. Si no se le pasa ninguna IP, muestra cómo se usa.

        .. code-block:: bash

           $ ./validar_ip.sh 192.168.1.10 192.168.1.300 192.168.1
           192.168.1.10 es correcta
           192.168.1.300 no es correcta
           192.168.1 no es correcta

           $ ./validar_ip.sh
           Uso: ./validar_ip.sh IP [IP ...]

        Pista: comprueba primero la forma con ``=~`` (``[0-9]{1,3}`` es de 1 a 3 cifras y ``\.`` es un punto) y después recorre los cuatro números con ``tr '.' ' '``.

    .. tab:: Solución

        .. literalinclude:: scripts/validar_ip.sh
           :language: shell

permisos.sh
"""""""""""

.. tabs::

    .. tab:: permisos.sh

        Crea un script llamado **permisos.sh** que convierta los permisos de un archivo de números a letras y de letras a números. Usa dos funciones, **ALetras** y **ANumero**. Si lo que se le pasa no son unos permisos correctos, muestra cómo se usa.

        .. code-block:: bash

           $ ./permisos.sh 750
           rwxr-x---

           $ ./permisos.sh rw-r--r--
           644

           $ ./permisos.sh 888
           Uso: ./permisos.sh 750   o   ./permisos.sh rwxr-x---

        Pista: **r** vale 4, **w** vale 2 y **x** vale 1. ``${1:0:1}`` es la primera letra del argumento, ``${1:1:1}`` la segunda, y así sucesivamente. Puedes comprobar el resultado con ``stat -c "%a %A" archivo``.

    .. tab:: Solución

        .. literalinclude:: scripts/permisos.sh
           :language: shell

clave.sh
""""""""

.. tabs::

    .. tab:: clave.sh

        Crea un script llamado **clave.sh** que pida una contraseña, sin que se vea al escribirla, y diga si es segura. Tiene que tener al menos **8 caracteres**, algún **número** y algún **símbolo**. Si no lo es, muestra todo lo que le falta:

        .. code-block:: bash

           $ ./clave.sh
           Contraseña:
           Tiene que tener al menos 8 caracteres
           Tiene que tener algún símbolo
           La contraseña no es segura

           $ ./clave.sh
           Contraseña:
           La contraseña es segura

        Pista: ``read -s`` no muestra lo que se escribe, ``${#clave}`` es el número de caracteres y ``[[ "$clave" =~ [[:punct:]] ]]`` comprueba si hay algún símbolo.

    .. tab:: Solución

        .. literalinclude:: scripts/clave.sh
           :language: shell

imag.sh
"""""""

.. tabs::

    .. tab:: imag.sh

        Crea una carpeta llamada imagenes, entra dentro y ejecuta los siguiente comandos:

        .. code-block:: bash
          
           for i in jpeg jpg png gif tiff bmp svg
           do
             for((j=0;j<10;j++))
             do
               echo imag_${RANDOM}.$i > imag_${RANDOM}.$i 
             done
           done

        Crea un script llamado **imag.sh** que cambie todas extensiones de todos los archivos a png conservando el nombre

    .. tab:: Solución

        .. literalinclude:: scripts/imag.sh
           :language: shell

extensiones.sh
""""""""""""""

.. tabs::

    .. tab:: extensiones.sh

        Crea un script llamado **extensiones.sh** que genere y analice archivos dentro de una carpeta llamada ``archivos``. Los archivos están vacíos: lo único que importa es su extensión. Tiene que cumplir los siguientes requisitos:

        * Con la opción ``--help`` o sin argumentos muestra la ayuda (usa una función):

          .. code-block:: bash

             Uso:
               ./extensiones.sh -generar <N1> <N2> <N3> <N4>   genera N1 txt, N2 pdf, N3 png y N4 jpg
               ./extensiones.sh -analisis                      muestra cuántos archivos hay de cada extensión

        * En ``-generar`` hay que dar los cuatro números N1, N2, N3 y N4. Si falta alguno, muestra la ayuda y termina.

        * Opción ``-generar <N1> <N2> <N3> <N4>``: borra los archivos antiguos y crea en la carpeta ``archivos`` N1 archivos ``txt``, N2 archivos ``pdf``, N3 archivos ``png`` y N4 archivos ``jpg``, con nombre ``a_`` seguido de un número aleatorio y la extensión, por ejemplo ``a_11032.pdf``.

        * Opción ``-analisis``: muestra cuántos archivos hay de cada extensión, ordenados de mayor a menor:

          .. code-block:: bash

             $ ./extensiones.sh -generar 2 6 1 4
             $ ./extensiones.sh -analisis
                   6 pdf
                   4 jpg
                   2 txt
                   1 png

    .. tab:: Solución

        .. literalinclude:: scripts/extensiones.sh
           :language: shell

puertos.sh
""""""""""

.. tabs::

    .. tab:: puertos.sh

        Crea un script llamado **puertos.sh** que simule el registro de conexiones de un cortafuegos: cada línea del archivo es una conexión con la IP de origen, el puerto de destino y el protocolo:

        .. code-block:: bash

           10.0.1.4 3389 tcp
           10.0.1.13 3389 tcp
           10.0.1.7 3306 tcp

        Tiene que cumplir los siguientes requisitos:

        * Sin argumentos o con una opción que no exista muestra la ayuda (usa una función):

          .. code-block:: bash

             Uso:
               ./puertos.sh -file <archivo> <N>  crea <archivo> con N conexiones a puertos aleatorios
               ./puertos.sh -read <archivo>      muestra los puertos ordenados por número de conexiones

        * Opción ``-file <archivo> <N>``: crea el archivo con N líneas con el formato anterior. La IP es aleatoria dentro del rango 10.0.1.0/27 (de 10.0.1.1 a 10.0.1.30), el puerto se escoge al azar entre ``22 80 443 3306 3389 8080`` (usa un array) y el protocolo es siempre ``tcp``. Si no se indica N, tomará 50; si tampoco se indica el archivo, se llamará ``conexiones.dat``.

        * Opción ``-read <archivo>``: muestra cuántas conexiones hay a cada puerto, de mayor a menor. Si el archivo no existe muestra ``Error: el archivo no existe``:

          .. code-block:: bash

             $ ./puertos.sh -read puertos.dat
                  11 3389
                  10 3306
                   8 443
                   6 22
                   3 80
                   2 8080

    .. tab:: Solución

        .. literalinclude:: scripts/puertos.sh
           :language: shell

menu.sh
"""""""

.. tabs::

    .. tab:: menu.sh

        Crea un script llamado **menu.sh** que muestre un menú numerado con las opciones **Disco**, **Memoria**, **Usuarios conectados** y **Salir**, ejecute el comando correspondiente y vuelva a preguntar hasta que se escoja Salir. Si se escoge un número que no existe mostrará ``Opción no válida``.

        .. code-block:: bash

           ./menu.sh
           1) Disco                 3) Usuarios conectados
           2) Memoria               4) Salir
           Escoge una opción:

        Consejos:

        * El bucle ``select opcion in ...`` genera el menú numerado él solo y guarda en ``$opcion`` la opción escogida, combínalo con ``case``.
        * La variable ``PS3`` es el mensaje que muestra ``select`` para preguntar.

    .. tab:: Solución

        .. literalinclude:: scripts/menu.sh
           :language: shell

do_rnd.sh y suma_rnd.sh
"""""""""""""""""""""""

.. tabs::

    .. tab:: do_rnd.sh y suma_rnd.sh

        Crea dos scripts:

        * **do_rnd.sh**, que guarde en un archivo llamado **R.dat** N números aleatorios, uno por línea. N se pasa como argumento, por ejemplo ``./do_rnd.sh 10``; si no se pasa ningún argumento, guardará 4 números.

        * **suma_rnd.sh**, que lea el archivo **R.dat** y saque por pantalla cuántos números tiene y su suma:

          .. code-block:: bash

             $ ./do_rnd.sh 5
             $ cat R.dat
             31587
             18338
             10555
             8616
             26898
             $ ./suma_rnd.sh
             El archivo R.dat tiene 5 números, la suma es 95994

    .. tab:: Solución do_rnd.sh

        .. literalinclude:: scripts/do_rnd.sh
           :language: shell

    .. tab:: Solución suma_rnd.sh

        .. literalinclude:: scripts/suma_rnd.sh
           :language: shell

    .. tab:: Max_min

        Amplía **suma_rnd.sh** para que, además de la suma, saque por pantalla el valor máximo y el mínimo:

        .. code-block:: bash

           $ ./suma_rnd.sh
           El archivo R.dat tiene 5 números, la suma es 95994
           El valor máximo es 31587 y el mínimo es 8616

    .. tab:: Solución máximo y mínimo

        .. literalinclude:: scripts/suma_rnd_max_min.sh
           :language: shell

    .. tab:: allrnd.sh

        Une los dos scripts en uno solo llamado **allrnd.sh**, que funcione con las siguientes opciones:

        * ``./allrnd.sh -help``: muestra un mensaje de ayuda (también si se ejecuta sin argumentos).
        * ``./allrnd.sh -generar -n <N> -archivo <archivo>``: guarda N números aleatorios en <archivo>. Las dos opciones son optativas y pueden ir en cualquier orden: si no se pone ``-n`` se guardan 4 números, y si no se pone ``-archivo`` se guardan en **R.dat**. Por ejemplo, ``./allrnd.sh -generar`` guarda 4 números en **R.dat** y ``./allrnd.sh -generar -n 10`` guarda 10 números en **R.dat**.
        * ``./allrnd.sh -analizar -archivo <archivo>``: muestra cuántos números tiene <archivo>, su suma, el valor máximo y el mínimo. Si no se pone ``-archivo``, analiza **R.dat**. Si el archivo no existe, avisa.

        Por ejemplo:

        .. code-block:: bash

           $ ./allrnd.sh -generar -n 3 -archivo datos.dat
           Se han guardado 3 números aleatorios en datos.dat
           $ ./allrnd.sh -analizar -archivo datos.dat
           El archivo datos.dat tiene 3 números, la suma es 59511
           El valor máximo es 29239 y el mínimo es 2093
           $ ./allrnd.sh -analizar -archivo noexiste.dat
           El archivo noexiste.dat no existe

    .. tab:: Solución allrnd.sh

        .. literalinclude:: scripts/allrnd.sh
           :language: shell

temperatura.sh
""""""""""""""

.. tabs::

    .. tab:: temperatura.sh

        Crea un script llamado **temperatura.sh**, que lea las temperatura del archivo `temperatura.dat <https://raw.githubusercontent.com/dgtrabada/dgtrabada.github.io/refs/heads/master/source/so/GNULinux/scripts/temperatura.dat>`_ y saque por pantalla la temperatura media


    .. tab:: Solución

        .. literalinclude:: scripts/temperatura.sh
           :language: shell

    .. tab:: Solución (awk)

        .. literalinclude:: scripts/temperatura_awk.sh
           :language: shell

    .. tab:: Solución (array)

        .. literalinclude:: scripts/temperatura_array.sh
           :language: shell

meteo.sh
""""""""

.. tabs::

    .. tab:: meteo.sh

        Crea un script llamado **meteo.sh** que lea los datos de una estación meteorológica del archivo `meteo.dat <https://raw.githubusercontent.com/dgtrabada/dgtrabada.github.io/refs/heads/master/source/so/GNULinux/scripts/meteo.dat>`_, cada línea es un día con cuatro columnas: día, temperatura mínima, temperatura máxima y humedad

        .. code-block:: bash

           01/06 12.5 22.1 65
           02/06 10.2 24.0 58
           03/06 14.0 26.5 60

        Se pide:

        1) La temperatura mínima media, la máxima media y la humedad media, con un decimal.
        #) El día más caluroso y el día más frío.
        #) El día con mayor amplitud térmica (temperatura máxima - mínima).

        La salida tiene que quedar:

        .. code-block:: bash

           ./meteo.sh
           Temperatura mínima media : 12.3 ºC
           Temperatura máxima media : 24.1 ºC
           Humedad media            : 61.5 %
           Día más caluroso         : 06/06 (29.6 ºC)
           Día más frío             : 08/06 (8.7 ºC)
           Día con mayor amplitud   : 09/06 (16.5 ºC)

        Consejos:

        * ``read`` puede leer varias variables a la vez: ``while read dia tmin tmax hum``, cada columna llega a una variable sin necesidad de ``cut``.
        * Con decimales no se puede comparar con ``-gt`` o ``-lt``, compara con bc: ``$(echo "$tmax > $t_caluroso" | bc -l)`` devuelve 1 si es cierto.

    .. tab:: Solución

        .. literalinclude:: scripts/meteo.sh
           :language: shell

    .. tab:: Solución (awk)

        .. literalinclude:: scripts/meteo_awk.sh
           :language: shell

    .. tab:: Solución (array)

        .. literalinclude:: scripts/meteo_array.sh
           :language: shell

listar_usuario_grupo.sh
"""""""""""""""""""""""

.. tabs::

    .. tab:: listar_usuario_grupo.sh

        Crea un script llamado **listar_usuario_grupo.sh** que saque por pantalla el nombre de los usuarios que hay creados en el sistema (los que tienen ``/bin/bash`` salvo root), el grupo principal al que pertenecen y el espacio que ocupa su carpeta personal en ``/home``.

        Para que todos trabajemos con los mismos datos, descarga los archivos `etc_passwd.log <https://raw.githubusercontent.com/dgtrabada/dgtrabada.github.io/refs/heads/master/source/so/GNULinux/scripts/etc_passwd.log>`_, `etc_group.log <https://raw.githubusercontent.com/dgtrabada/dgtrabada.github.io/refs/heads/master/source/so/GNULinux/scripts/etc_group.log>`_ y `du_home.log <https://raw.githubusercontent.com/dgtrabada/dgtrabada.github.io/refs/heads/master/source/so/GNULinux/scripts/du_home.log>`_, que simulan la salida de estos comandos en una máquina con usuarios de varios grupos:

        .. code-block:: bash

           cat /etc/passwd > etc_passwd.log
           cat /etc/group > etc_group.log
           sudo du -sh /home/* > du_home.log

        Utiliza estos archivos en lugar de ``/etc/passwd``, ``/etc/group`` y ``du -sh /home/*``, tiene que quedar

        .. code-block:: bash

           profesor : profesores : 22G
           alumno1 : smr1 : 3,2G
           alumno2 : smr1 : 512M
           alumno3 : smr2 : 1,8G
           alumno4 : smr2 : 7,5G
           alumno5 : asir1 : 96K
           alumno6 : asir1 : 2,4G
           alumno7 : asir2 : 14G
           alumno8 : asir2 : 850M

        Pista: el grupo principal es el 4º campo de ``/etc/passwd`` (GID) y hay que buscar ese GID en el 3º campo de ``/etc/group``.

    .. tab:: Solución

        .. literalinclude:: scripts/listar_usuario_grupo.sh
           :language: shell

    .. tab:: Solución (groups)

        En la propia máquina, sin archivos auxiliares, se puede obtener el usuario y sus grupos con ``groups``:

        .. literalinclude:: scripts/listar_usuario_grupo_groups.sh
           :language: shell


alerta_disco.sh
"""""""""""""""

.. tabs::

    .. tab:: alerta_disco.sh

        Crea un script llamado **alerta_disco.sh** que cada cierto tiempo recorra las particiones montadas y, por cada una que supere un umbral de ocupación, escriba una alerta con la fecha en el archivo ``alertas.log`` y también por pantalla. Se ejecutará como ``./alerta_disco.sh [umbral] [tiempo]``:

        * Con dos argumentos, el primero es el umbral en % y el segundo el tiempo de espera en segundos entre una revisión y la siguiente.
        * Con un argumento, cambia el umbral y el tiempo será 1 s.
        * Sin argumentos, el umbral será 80 % y el tiempo 1 s.
        * Con ``./alerta_disco.sh --help`` mostrará un mensaje de ayuda (consejo: utiliza una función).
        * Si encuentra un archivo llamado ``stop`` en la carpeta, se para y lo borra.

        .. code-block:: bash

           ./alerta_disco.sh 50 10
           2026-07-07 10:30:00 /dev/sda2 está al 57% (umbral 50%)
           2026-07-07 10:30:10 /dev/sda2 está al 57% (umbral 50%)
           2026-07-07 10:30:20 /dev/sda2 está al 57% (umbral 50%)
           2026-07-07 10:30:25 alerta_disco.sh parado

        En otra terminal, en la misma carpeta:

        .. code-block:: bash

           touch stop
           cat alertas.log
           2026-07-07 10:30:00 /dev/sda2 está al 57% (umbral 50%)
           2026-07-07 10:30:10 /dev/sda2 está al 57% (umbral 50%)
           2026-07-07 10:30:20 /dev/sda2 está al 57% (umbral 50%)

        Una vez hecho, ¿cómo lo ejecutarías para que siga funcionando al cerrar la terminal?

    .. tab:: Solución

        .. literalinclude:: scripts/alerta_disco.sh
           :language: shell

    .. tab:: Solución (pregunta)

        Con ``nohup`` el script sigue funcionando aunque cerremos la terminal, y con ``&`` se ejecuta en segundo plano:

        .. code-block:: bash

           nohup ./alerta_disco.sh 50 60 &
           [1] 4321
           nohup: se ignora la entrada y se añade la salida a 'nohup.out'

        Lo que sale por pantalla se guarda en ``nohup.out`` y las alertas, como siempre, en ``alertas.log``. Si no queremos el ``nohup.out``, redirigimos la salida:

        .. code-block:: bash

           nohup ./alerta_disco.sh 50 60 > /dev/null &

        Para comprobar que sigue funcionando y para pararlo:

        .. code-block:: bash

           ps aux | grep alerta_disco
           touch stop

rnd.sh
""""""

.. tabs::

    .. tab:: rnd.sh

        Haz un script llamado **rnd.sh** que muestre 5 números aleatorios del 1 al 10 seguidos de el mismo número de As,

        .. code-block:: bash

           1 A
           3 AAA
           1 A
           6 AAAAAA
           2 AA

        Haz que el reciba como argumento de entrada en numero de intentos, es decir ``./rnd.sh 5``

        En el caso de no recibir ningún numero haz que saque 5

    .. tab:: Solución

        .. literalinclude:: scripts/rnd.sh
           :language: shell

    .. tab:: Solución (array)

        .. literalinclude:: scripts/rnd_array.sh
           :language: shell


adivina.sh
""""""""""

.. tabs::

    .. tab:: adivina.sh

        Crea un script llamado **adivina.sh** que escoja un numero aleatorio entre 1 y 20, pregunte al usuario, le diga si es más pequeño o más grande y que continué hasta que acierte.

        Cuando el usuario acierte haz que muestre el número de intentos.

    .. tab:: Solución

        .. literalinclude:: scripts/adivina.sh
           :language: shell

contar_monedas.sh
"""""""""""""""""

.. tabs::

    .. tab:: contar_monedas.sh

        Crea un script llamado **contar_monedas.sh** que lea el número de monedas que hay de un archivo llamado monedas.dat.

        Genera el archivo **monedas.dat** utilizando el siguiente codigo:

        .. code-block:: bash

           for((i=0;i<10;i++)) 
           do 
           echo $((RANDOM%10))
           done > monedas.dat

    .. tab:: Solución

        .. literalinclude:: scripts/contar_monedas.sh
           :language: shell

    .. tab:: Solución (array)

        .. literalinclude:: scripts/contar_monedas_array.sh
           :language: shell

piedra_papel_tijera.sh
""""""""""""""""""""""

.. tabs::

    .. tab:: piedra_papel_tijera.sh

        Crea un script en Bash llamado **piedra_papel_tijera.sh** que simule el juego de (Piedra, Papel o Tijera) entre dos jugadores durante un número dado de partidas.

        Cada jugador debe elegir aleatoriamente entre piedra, papel o tijera. El programa deberá contar cuántas veces gana el Jugador 1, cuántas gana el Jugador 2 y cuántas veces empatan.

        La salida debe ser un resumen con los porcentajes de empate, victoria del Jugador 1 y victoria del Jugador 2, con dos cifras decimales de precisión.

        Una vez creado el script,  muestra los resultados, como sigue:

        .. code-block:: bash

           for i in 10 50 100 1000 10000 100000; 
           do 
             echo $i $(./piedra_papel_tijera.sh $i)
           done

           10 Empate = 40.00 %, Gana 1 = 40.00 %, Gana 2 = 20.00 %
           50 Empate = 36.00 %, Gana 1 = 46.00 %, Gana 2 = 18.00 %
           100 Empate = 31.00 %, Gana 1 = 32.00 %, Gana 2 = 37.00 %
           1000 Empate = 34.30 %, Gana 1 = 34.40 %, Gana 2 = 31.30 %
           10000 Empate = 33.75 %, Gana 1 = 33.01 %, Gana 2 = 33.24 %
           100000 Empate = 33.30 %, Gana 1 = 33.24 %, Gana 2 = 33.44 %


    .. tab:: Solución

        .. literalinclude:: scripts/piedra_papel_tijera.sh
           :language: shell


notas.sh
""""""""

.. tabs::

    .. tab:: notas.sh

        Haz un script llamado **notas.sh** que a partir de un fichero donde se recogen las calificaciones de los alumnos en los distintos módulos denominado `calificaciones.txt <https://raw.githubusercontent.com/dgtrabada/dgtrabada.github.io/refs/heads/master/source/so/GNULinux/scripts/calificaciones.txt>`_ con el siguiente formato:

        .. code-block:: bash

           Lucía Sánchez: 10, 6, 6, 5, 8
           María Vargas: 9, 7, 4, 4, 7
           Lucía Pérez: 7, 5, 10, 8, 4
           Miguel González: 9, 7, 10, 3, 5
           Miguel López: 6, 4, 6, 10, 9
           Elena García: 3, 3, 3, 10, 4
           Pedro Torres: 6, 4, 10, 9, 4

        Se pide:
    
        1) El número de alumnos matriculados.
        #) El número de alumnos que han aprobado todos los módulos.
        #) El número de alumnos que han suspendido sólo un módulo.
        #) El número de alumnos que han suspendido dos módulos.
        #) El número de alumnos que han suspendido tres módulos o más.
        #) Indicar el número de alumnos aprobados/suspensos en porcentaje.

    .. tab:: Solución

        .. literalinclude:: scripts/notas.sh
           :language: shell

    .. tab:: Solución (awk)

        .. literalinclude:: scripts/notas_awk.sh
           :language: shell

    .. tab:: Solución (csv)

        Ahora las calificaciones están en formato csv con cabecera, en el archivo `calificaciones.csv <https://raw.githubusercontent.com/dgtrabada/dgtrabada.github.io/refs/heads/master/source/so/GNULinux/scripts/calificaciones.csv>`_:

        .. code-block:: bash

           nombre,mod1,mod2,mod3,mod4,mod5
           Lucía Sánchez,10,6,6,5,8
           María Vargas,9,7,4,4,7

        Fíjate que al separar los campos con ``IFS=','`` y ``read`` el script se simplifica: cada nota llega a una variable sin necesidad de ``cut``.

        .. literalinclude:: scripts/notas_csv.sh
           :language: shell


analizar_cal.sh
"""""""""""""""

.. tabs::

    .. tab:: analizar_cal.sh

        Descarga el archivo `calendario.dat <https://raw.githubusercontent.com/dgtrabada/dgtrabada.github.io/refs/heads/master/source/so/GNULinux/scripts/calendario.dat>`_, encontrará 543 citas donde el primer campo es el mes, el segundo campo es el día, el tercer campo es la hora y el cuarto la cita

        Crea un script llamado **analizar_cal.sh** que considere las siguientes entradas:

        
        * Muestra un mensaje de ayuda

          .. code-block:: bash

           ./analizar_cal.sh --help
           salida:
           Uso : analizar [OPCION]
           Options:
           - mes <mes>  muestra el número de citas que hay en un mes
           - d <día> muestra el numero de citas que hay para ese día para todos los meses

        * En el caso de no dar ninguna entrada también mostrará el mensaje de ayuda

        * Muestra el número de citas que hay por mes

          .. code-block:: bash

           ./analizar_cal.sh -mes Julio
           39

        * Muestra el número de citas que hay por un determinado día para todos los meses

          .. code-block:: bash

           ./analizar_cal.sh -d 4
           11

        * Muestra el número de citas que se han producido durante todo el año de forma ordenada

          .. code-block:: bash

           ./analizar_cal.sh -resumen citas | head
           23 Reunión de trabajo.
           16 Cita con el médico.
           14 Llamada con un cliente.
           14 Entrega de proyectos.
           14 Cumpleaños de un amigo.
           14 Clase de yoga o ejercicio.
           14 Cena con amigos.
           14 Aniversario de boda.
           13 Conferencia o seminario.
           10 Visita al dentista.


        * Muestra el numero de citas que hay por diferentes franjas horarias

          .. code-block:: bash

           ./analizar_cal.sh -resumen horas
           De 10:00-10:59 hay 87 citas
           De 11:00-10:59 hay 80 citas
           De 12:00-10:59 hay 99 citas
           De 13:00-10:59 hay 97 citas
           De 14:00-10:59 hay 79 citas
           De 15:00-10:59 hay 101 citas

    .. tab:: Solución

        .. literalinclude:: scripts/analizar_cal.sh
           :language: shell

analizar_web.sh
"""""""""""""""

.. tabs::

    .. tab:: analizar_web.sh

        Crea un script llamado **analizar_web.sh** que analice el registro de accesos de un servidor Apache (``access.log``). Si no recibe ningún archivo usará ``/var/log/apache2/access.log``, y si el archivo no existe mostrará un error.

        Para que todos trabajemos con los mismos datos, descarga el archivo `access.log <https://raw.githubusercontent.com/dgtrabada/dgtrabada.github.io/refs/heads/master/source/so/GNULinux/scripts/access.log>`_, que simula el registro de un servidor Apache con 40 peticiones de varios equipos (incluido uno que busca páginas como ``/wp-login.php`` o ``/admin``). En tu servidor lo obtendrías con:

        .. code-block:: bash

           sudo cp /var/log/apache2/access.log access.log

        El script debe mostrar:

        * El número total de peticiones.
        * Las 5 IPs que más veces han conectado.
        * Las 5 URLs más pedidas.
        * El recuento de códigos de respuesta (200, 404, 302...).
        * Las páginas que dan 404.
        * El número de peticiones por hora.

        Utiliza este archivo en lugar de ``/var/log/apache2/access.log``, tiene que quedar

        .. code-block:: bash

           ./analizar_web.sh access.log
           === Análisis de access.log (40 peticiones) ===

           --- Top 5 IPs ---
                12 192.168.1.10
                 9 192.168.1.25
                 7 10.0.0.7
                 5 192.168.1.33
                 4 10.0.0.12

           --- Top 5 URLs ---
                11 /
                 8 /index.html
                 7 /css/estilo.css
                 5 /img/logo.png
                 3 /contacto.html

           --- Códigos de respuesta ---
                35 200
                 4 404
                 1 301

           --- Páginas no encontradas (404) ---
                 2 /favicon.ico
                 1 /wp-login.php
                 1 /admin

           --- Peticiones por hora ---
                 6 09:00
                14 10:00
                12 11:00
                 8 12:00

        Cuando funcione, pruébalo también con el log de tu propio Apache (tema **Apache**): visita varias veces tu servidor desde el navegador, incluyendo alguna página que no exista para provocar errores 404.

        Es la culminación de la cadena ``sort | uniq -c | sort -rn`` que empezó en **rep.sh**: en el formato común de Apache el campo 1 es la IP, el 7 la URL y el 9 el código de respuesta (``cut -d' '``), y para las 404 y la hora conviene usar ``awk``.

    .. tab:: Solución

        .. literalinclude:: scripts/analizar_web.sh
           :language: shell

parking.sh
""""""""""

.. tabs::

    .. tab:: parking.sh

        Crea un script llamado **parking.sh** que lleve el control de los coches de un parking en el fichero **parking.txt**. Pide matrículas hasta que se pulsa Intro sin escribir nada:

        * La matrícula tiene que tener el formato español actual: 4 cifras y 3 letras sin vocales (``1234BCD``). Admite minúsculas y las pasa a mayúsculas. Si no es correcta, avisa.
        * Si el coche no está en **parking.txt**, entra: añade una línea con la matrícula, la fecha y la hora.
        * Si ya está, sale: muestra cuándo entró y borra su línea.
        * Al terminar, dice cuántos coches quedan dentro.

        .. code-block:: bash

           $ ./parking.sh
           Matrícula: 1234bcd
           1234BCD entra
           Matrícula: 5678XYZ
           5678XYZ entra
           Matrícula: 12BCD
           Matrícula incorrecta (formato 1234BCD)
           Matrícula: 1234BCD
           1234BCD sale. Entró el 20/12/2026 a las 14:44
           Matrícula:
           Coches dentro: 1

           $ cat parking.txt
           5678XYZ:20/12/2026 a las 14:44

        Pista: ``${mat^^}`` pasa la variable a mayúsculas, ``grep -q`` solo dice si encuentra algo (por su código de salida) y ``sed -i "/^$mat:/d" parking.txt`` borra la línea del fichero.

    .. tab:: Solución

        .. literalinclude:: scripts/parking.sh
           :language: shell

rep.sh
""""""

.. tabs::

    .. tab:: rep.sh

        Crea un script llamado **rep.sh** que diga el número de veces que están repetidos los siguientes nombres del archivo `nombres.dat <https://raw.githubusercontent.com/dgtrabada/dgtrabada.github.io/refs/heads/master/source/so/GNULinux/scripts/nombres.dat>`_

    .. tab:: Solución

        .. literalinclude:: scripts/rep.sh
           :language: shell

    .. tab:: Solución (array)

        .. literalinclude:: scripts/rep_array.sh
           :language: shell

duplicados.sh
"""""""""""""

.. tabs::

    .. tab:: duplicados.sh

        Crea un script llamado **duplicados.sh** que encuentre los archivos con el mismo contenido dentro de un directorio (aunque tengan nombres distintos), agrupándolos. Si no recibe el directorio como argumento analizará el directorio actual.

        Para probarlo genera unos archivos con duplicados:

        .. code-block:: bash

           mkdir ficheros
           for i in 1 2 3; do echo "contenido $i" > ficheros/original_$i.txt; done
           cp ficheros/original_1.txt ficheros/copia_1.txt
           cp ficheros/original_1.txt ficheros/otra_copia.txt
           cp ficheros/original_2.txt ficheros/copia_2.txt

           ./duplicados.sh ficheros
           Duplicados:
           ficheros/copia_1.txt
           ficheros/original_1.txt
           ficheros/otra_copia.txt
           Duplicados:
           ficheros/copia_2.txt
           ficheros/original_2.txt

        Consejos:

        * ``md5sum`` calcula un hash del contenido: dos archivos con el mismo contenido tienen el mismo hash, se llamen como se llamen.
        * ``find <dir> -type f -exec md5sum {} \;`` calcula el hash de todos los archivos, y con ``sort | uniq -d`` sobre la columna del hash tienes los repetidos (la misma cadena que en **rep.sh**).
        * ``$$`` es el PID del script, útil para crear un archivo temporal (``/tmp/hashes.$$``) que no pise el de otra ejecución.

    .. tab:: Solución

        .. literalinclude:: scripts/duplicados.sh
           :language: shell

monedas.sh
""""""""""

.. tabs::

    .. tab:: monedas.sh

        Sube al curso un script llamado  **monedas.sh** que tire tres monedas y escriba en un archivo el resultado.

        Haz que lea el archivo y obtenga el porcentaje de veces que salen 3 caras.

        En el caso de que no se proporcione el número de tiradas ni el archivo, tomara por defecto el archivo llamado tiradas.dat y hará 100 tiradas.

        En el caso de que no encuentre el archivo cuando lo va a leer, tomara por defecto monedas.dat, si este no existe, mostrará que no existe.

        .. code-block:: bash

           $ ./monedas.sh -help
           -n <tiradas> <archivo>
           -read <archivo>

    .. tab:: Solución

        .. literalinclude:: scripts/monedas.sh
           :language: shell

ip.sh
"""""

.. tabs::

    .. tab:: ip.sh

        Crea un script en Bash llamado **ips.sh** que cumpla con los siguientes requisitos:

        Si ejecutas el script con ``./ips.sh -help``, debe mostrar la siguiente ayuda:

        .. code-block:: bash

           -help                         : muestra la ayuda  
           -file <archivo> <número_ips>  : Crea un archivo llamado <archivo> con <número_ips>.
           -find <archivo> <ip>          : Muestra cuantas veces aparece la <ip>
           -read <archivo>               : Muestra de forma ordenada las IPs por número de conexiones

        * Si ejecutas el script sin argumentos ./ips.sh, también debe mostrar la ayuda.
        * Si ejecutas el ./ips.sh -file sin indicar el <número_ips> tomara por defecto 50, en el caso de no darle el <archivo> tomará por defecto ip.dat.  Cada línea tendrá una IP aleatoria dentro del rango 192.168.2.0/28. La primera IP utilizable es 192.168.2.1 y la última es 192.168.2.14.
        * Si ejecutas el ./ips.sh -find lee el <archivo>, si no existe o no se le indica, mostrará por pantalla "El archivo no existe", en el caso de que no se proporcione <ip> mostrará por pantalla "Proporcionar ip"
        * Si ejecutas el ./ips.sh -read lee el <archivo>, si no existe o no se le indica, mostrará por pantalla "El archivo no existe"

    .. tab:: Solución

        .. literalinclude:: scripts/ip.sh
           :language: shell

    .. tab:: Uso

        Puedes probar todas las opciones con el script **uso_ip.sh**, la función ``run`` imprime el comando antes de ejecutarlo (fíjate en el uso de ``"$@"``):

        .. literalinclude:: scripts/uso_ip.sh
           :language: shell

ssh.sh
""""""

.. tabs::

    .. tab:: ssh.sh

        Crea un script en Bash llamado **ssh.sh** que simule el registro de conexiones SSH de un servidor, como el de ``/var/log/auth.log``. Cada línea es un intento de conexión, por ejemplo:

        .. code-block:: text

           sshd[4821]: Accepted password for alumno from 192.168.10.7 port 2222 ssh2
           sshd[1464]: Failed password for root from 192.168.10.3 port 22 ssh2

        ``sshd[4821]`` es el proceso de ``sshd`` que atendió la conexión, con su PID.

        Sin argumentos o con una opción que no exista muestra la ayuda (usa una función):

        .. code-block:: text

           Uso:
             ./ssh.sh -file <archivo> <N>  crea <archivo> con N intentos de conexión SSH
             ./ssh.sh -puerto <archivo>    muestra los intentos aceptados y fallidos por puerto
             ./ssh.sh -read <archivo>      muestra los intentos fallidos por usuario y el total

        * Si ejecutas ``./ssh.sh -file <archivo> <N>`` creará el archivo con N líneas con ese formato, donde:

          * el PID es aleatorio entre 1000 y 9999,
          * el resultado es ``Accepted`` o ``Failed`` al azar,
          * el usuario se escoge al azar entre ``root admin alumno tunombre ubuntu invitado`` (en lugar de ``tunombre`` pon tu nombre),
          * la IP es aleatoria entre 192.168.10.1 y 192.168.10.14 (rango 192.168.10.0/28),
          * el puerto se escoge al azar entre ``22 2222 2022 8022 22022``.

          Usa arrays para los resultados, los usuarios y los puertos. Si falta el archivo o N, muestra la ayuda y no hace nada más.

        * Si ejecutas ``./ssh.sh -puerto <archivo>`` mostrará, en dos bloques, cuántos intentos **aceptados** y cuántos **fallidos** ha recibido cada puerto, cada bloque de mayor a menor (si dos puertos empatan, da igual el orden entre ellos). Con el archivo de ejemplo :download:`ssh.dat <scripts/ssh.dat>`:

          .. code-block:: text

             $ ./ssh.sh -puerto ssh.dat
             Accepted:
                   7 2222
                   6 22
                   5 8022
                   4 22022
                   1 2022
             Failed:
                   7 22022
                   7 22
                   6 2022
                   4 8022
                   3 2222

        * Si ejecutas ``./ssh.sh -read <archivo>`` mostrará cuántos intentos **fallidos** hay con cada usuario, de mayor a menor, y al final el total de conexiones aceptadas y fallidas. Con el mismo :download:`ssh.dat <scripts/ssh.dat>`:

          .. code-block:: text

             $ ./ssh.sh -read ssh.dat
                   8 root
                   6 admin
                   5 alumno
                   4 invitado
                   3 ubuntu
                   1 tunombre
             Accepted: 23  Failed: 27

        * En ``-puerto`` y ``-read``, si el archivo no existe mostrará ``Error: el archivo no existe``.

    .. tab:: Solución

        .. literalinclude:: scripts/ssh.sh
           :language: shell

    .. tab:: Uso

        Puedes probar todas las opciones con el script **uso_ssh.sh**, la función ``run`` imprime el comando antes de ejecutarlo (fíjate en el uso de ``"$@"``):

        .. literalinclude:: scripts/uso_ssh.sh
           :language: shell

inventario.sh
"""""""""""""

.. tabs::

    .. tab:: inventario.sh

        Crea un script en Bash llamado **inventario.sh** que gestione un inventario de equipos en formato CSV. Cada línea del archivo tendrá los campos ``hostname,ip,ram_gb,estado``, y la primera línea será la cabecera:

        .. code-block:: bash

           hostname,ip,ram_gb,estado
           pc-01,192.168.1.54,4,mantenimiento
           pc-02,192.168.1.95,4,activo
           pc-03,192.168.1.17,64,activo

        Si ejecutas el script con ``./inventario.sh -help``, debe mostrar la siguiente ayuda:

        .. code-block:: bash

           -help                                        : muestra la ayuda
           -crear <archivo> <N>                         : Crea un csv con N equipos
           -add <archivo> <hostname> <ip> <ram> <estado>: Añade un equipo al csv
           -find <archivo> <hostname>                   : Muestra la información del equipo
           -del <archivo> <hostname>                    : Borra el equipo del csv
           -read <archivo>                              : Muestra el inventario en forma de tabla
           -resumen <archivo>                           : Muestra un resumen del inventario

        * Si ejecutas el script sin argumentos ``./inventario.sh``, también debe mostrar la ayuda.
        * Si ejecutas ``./inventario.sh -crear`` sin indicar ``<N>`` tomará por defecto 20 equipos, en el caso de no darle el ``<archivo>`` tomará por defecto inventario.csv. Los hostname serán pc-01, pc-02..., la IP será aleatoria dentro de 192.168.1.0/24, la RAM se escogerá aleatoriamente entre 4, 8, 16, 32 y 64 GB, y el estado entre activo, apagado y mantenimiento.
        * Si ejecutas ``./inventario.sh -add`` añadirá una línea al final del archivo, si el archivo no existe o faltan campos mostrará un mensaje de error.
        * Si ejecutas ``./inventario.sh -find`` buscará el equipo por su hostname y mostrará sus campos uno por línea (consejo: utiliza ``IFS=','`` con ``read``):

          .. code-block:: bash

             ./inventario.sh -find inventario.csv pc-03
              hostname: pc-03
              ip      : 192.168.1.17
              ram     : 64 GB
              estado  : activo

        * Si ejecutas ``./inventario.sh -del`` borrará la línea del equipo indicado, si el equipo no existe mostrará "No se encuentra el equipo" (consejo: utiliza ``sed -i`` con la dirección ``/^<hostname>,/d``).
        * Si ejecutas ``./inventario.sh -read`` mostrará el inventario alineado en columnas (consejo: mira ``man column``).
        * Si ejecutas ``./inventario.sh -resumen`` mostrará el número de equipos, la RAM total y el número de equipos por estado (consejo: utiliza ``awk -F','`` saltando la cabecera con ``NR>1``):

          .. code-block:: bash

             ./inventario.sh -resumen inventario.csv
             Equipos   : 20
             RAM total : 484 GB
             mantenimiento : 4
             apagado : 6
             activo : 10

        * En todas las opciones que leen el archivo, si este no existe mostrará "El archivo no existe".

    .. tab:: Solución

        .. literalinclude:: scripts/inventario.sh
           :language: shell

    .. tab:: Uso

        Puedes probar todas las opciones con el script **uso_inventario.sh**, la función ``run`` imprime el comando antes de ejecutarlo (fíjate en el uso de ``"$@"``):

        .. literalinclude:: scripts/uso_inventario.sh
           :language: shell

backup.sh
"""""""""

.. tabs::

    .. tab:: backup.sh

        Crea un script en Bash llamado **backup.sh** que gestione copias de seguridad comprimidas. Si ejecutas el script con ``./backup.sh -help``, debe mostrar la siguiente ayuda:

        .. code-block:: bash

           -help                : muestra la ayuda
           <directorio>         : Crea backups/backup_<directorio>_<fecha>.tar.gz
           -lista               : Muestra los backups con su tamaño
           -limpiar <días>      : Borra los backups con más de <días> días, por defecto 7
           -restaurar <archivo> : Extrae el backup en el directorio restaurado

        * Si ejecutas el script sin argumentos ``./backup.sh``, también debe mostrar la ayuda.
        * Si ejecutas ``./backup.sh <directorio>`` creará el directorio ``backups`` si no existe y dentro un ``backup_<directorio>_<fecha>.tar.gz``, si ``<directorio>`` no existe mostrará un error:

          .. code-block:: bash

             ./backup.sh ficheros
             Creado backups/backup_ficheros_2026-07-07_1030.tar.gz

        * Si ejecutas ``./backup.sh -lista`` mostrará los backups con su tamaño (consejo: ``du -h``).
        * Si ejecutas ``./backup.sh -limpiar <días>`` borrará los backups con más de ``<días>`` días mostrando cuáles borra, por defecto 7 días (consejo: ``find -mtime +N``, para probarlo envejece un backup con ``touch -d "10 days ago" <archivo>``).
        * Si ejecutas ``./backup.sh -restaurar <archivo>`` lo extraerá dentro del directorio ``restaurado`` (consejo: ``tar -xzf <archivo> -C restaurado``).

        Consejos:

        * ``date +%F_%H%M`` da la fecha con el formato ``2026-07-07_1030``.
        * ``basename <ruta>`` se queda con el último componente de la ruta, para construir el nombre del backup.

    .. tab:: Solución

        .. literalinclude:: scripts/backup.sh
           :language: shell

backup_incremental.sh
"""""""""""""""""""""""

.. tabs::

    .. tab:: backup_incremental.sh

        Mejora **backup.sh** creando **backup_incremental.sh**, que haga copias incrementales al estilo de rsnapshot: cada copia (*snapshot*) parece una copia completa, pero los ficheros que no han cambiado respecto al snapshot anterior no se copian de nuevo, sino que se enlazan con un **hardlink**, así que ocupan espacio en disco una sola vez.

        Recibirá como argumentos el directorio origen (por defecto ``/home``), el destino (por defecto ``/backups``) y el número de snapshots a conservar (por defecto 7).

        .. code-block:: bash

           ./backup_incremental.sh /home /backups 7
           Primer backup (completo)
           Creado /backups/snapshot_2026-07-07_210009

           # tras modificar algún fichero y volver a ejecutarlo
           Backup incremental respecto a snapshot_2026-07-07_210009
           Creado /backups/snapshot_2026-07-07_210533

        Para comprobar que los hardlinks funcionan, mira el número de inodo con ``ls -li``: un fichero sin cambios tendrá **el mismo inodo** en los dos snapshots (es el mismo fichero físico), mientras que uno modificado tendrá inodos distintos.

        Consejos:

        * ``rsync -a --delete --link-dest=<snapshot_anterior> <origen>/ <nuevo>/`` es la clave: ``--link-dest`` hace los hardlinks de lo que no cambia.
        * ``rsync`` resuelve ``--link-dest`` respecto al directorio destino, así que pásale una ruta absoluta (``realpath``).
        * Usa ``date +%F_%H%M%S`` con segundos en el nombre, si no dos backups en el mismo minuto colisionarían.
        * Para la rotación, ``ls -1d ... | head -n -N`` lista todos menos los N últimos.

    .. tab:: Solución

        .. literalinclude:: scripts/backup_incremental.sh
           :language: shell

dados.sh
""""""""

.. tabs::

    .. tab:: dados.sh

        Sube al curso un script llamado  **dados.sh** que obtenga dos números aleatorios entre el 1 y el 6, obtén la suma de los dos dados, Haz que salga por pantalla el numero de tiradas y el porcentaje de veces que sale cada una.

        Haz que el número de tiradas lo reciba como un argumento,  el caso de que no reciba ningún argumento haz que haga 1000 tiradas

        .. code-block:: bash

           $ ./dados.sh
           De 1000 tiradas : 2(1%) 3(7%) 4(10%) 5(12%) 6(14%) 7(17%) 8(14%) 9(12%) 10(10%) 11(7%) 12(1%)

    .. tab:: Solución

        .. literalinclude:: scripts/dados.sh
           :language: shell

    .. tab:: Solución (general)

        .. literalinclude:: scripts/ndados.sh
           :language: shell

adivina_cpu.sh
""""""""""""""

.. tabs::

    .. tab:: adivina_cpu.sh

        Crea un script en Bash llamado **adivina_cpu.sh** que simule un juego automático de adivinanza en el que la CPU intenta adivinar un número secreto aleatorio, generado al inicio del programa. El número estará comprendido entre 1 y un valor máximo definido por la variable n_max_adivinar. En cada intento, la CPU elige otro número al azar dentro del rango posible, ajustando los límites mínimo y máximo según si el número es menor o mayor al número secreto.

        El script debe cumplir con los siguientes requisitos:

        * No se deben repetir los números ya probados.
        * Tras cada intento, si el número elegido es menor que el número secreto, se actualiza el mínimo.
        * Si el número elegido es mayor, se actualiza el máximo.
        * El proceso se repite hasta que se adivine el número secreto.
        * Al final, se muestra el número total de intentos que necesitó la CPU para adivinar el número.

        Cuando el usuario acierte haz que muestre el número de intentos.

    .. tab:: Solución

        .. literalinclude:: scripts/adivina_cpu.sh
           :language: shell


    .. tab:: Test

        Para testearlo puedes usar:

        .. code-block:: bash
            
            ntot=100
            sum=0
            for((i=0;i<$ntot;i++))
            do 
              n=$(./adivina_cpu.sh) 
              sum=$((sum+n))
            done
            resultado=$(echo "1/($sum/$ntot)" | bc -l)
            printf "%.2f\n" "$resultado"
            0.23

        Como se puede ver, la probabilidad de acertar el número se incrementa notablemente gracias a dos factores clave del algoritmo: evitar repetir números y ajustar dinámicamente los valores máximo y mínimo tras cada intento.

        Si no se evitaran los números repetidos y no se acotara el intervalo con el mínimo y el máximo, cada intento sería completamente aleatorio dentro del rango total (por ejemplo, del 1 al 20). En ese caso, la probabilidad de acertar en un intento sería simplemente: 1/20=0.05 es decir, solo un 5% de probabilidad frente al 23%


tragaperras.sh
""""""""""""""


.. tabs::

    .. tab:: tragaperras.sh

        Crea un script llamado **tragaperras.sh** que simule una máquina tragaperras con tres rodillos. Cada rodillo muestra un número aleatorio del 0 al 9. Las reglas del juego son las siguientes:

        Cada partida cuesta 1 moneda.

        * Si aparecen dos números iguales, el jugador gana 2 monedas.
        * Si aparecen tres números iguales, el jugador gana 3 monedas.
        * Si los tres números son 7, el jugador gana 10 monedas.

        El programa debe simular una cantidad significativa de partidas y calcular:

        * El número total de monedas ganadas.
        * El número total de monedas gastadas.
        * El balance final.

        Y, finalmente, responder a la pregunta: ¿Es rentable esta tragaperras para el jugador?

        Haz que el número de tiradas lo reciba como un argumento,  el caso de que no reciba ningún argumento haz que haga 1000 tiradas

    .. tab:: Solución

        .. literalinclude:: scripts/tragaperras.sh
           :language: shell

flor.sh
"""""""

.. tabs::

    .. tab:: flor.sh

        Crea un script llamado **flor.sh** que juegue a adivinar una palabra letra a letra: con cada fallo la flor pierde un pétalo y al sexto fallo la flor se marchita y se pierde la partida. El script debe utilizar las siguientes palabras como ejemplo:

        .. code-block:: bash

           palabra=("PYTHON" "LINUX" "BASH" "GITHUB" "DOCKER")

           # La flor completa:

             @ @ @
            @ (o) @
               |
              \|/
           =========

           # La flor marchita:

              (o)
                \
              \|/
           =========

    .. tab:: Solución

        .. literalinclude:: scripts/flor.sh
           :language: shell
