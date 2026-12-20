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




Administración y seguridad
==========================

auditoria.sh
""""""""""""

.. tabs::

    .. tab:: auditoria.sh

        Crea un script llamado **auditoria.sh** que haga un chequeo de seguridad básico del sistema, imprimiendo por cada comprobación si está bien (``[ OK ]`` en verde) o mal (``[FALLO]`` en rojo), y al final cuántos problemas ha encontrado. Ejecútalo como root para poder leer ``/etc/shadow``.

        Comprobaciones:

        1) Que solo **root** tenga UID 0 (campo 3 de ``/etc/passwd``).
        #) Que no haya cuentas **sin contraseña** (campo 2 de ``/etc/shadow`` vacío).
        #) Que ``/etc/shadow`` tenga permisos ``640`` o más restrictivos.
        #) Quién puede usar ``sudo`` (miembros del grupo sudo).
        #) Qué puertos están a la escucha (``ss -tlnp``).

        .. code-block:: bash

           sudo ./auditoria.sh
           === Auditoría de seguridad de servidor1 ===
           --- Usuarios con UID 0 ---
           [ OK ] Solo root tiene UID 0
           ...
           === 0 problemas encontrados ===

        Consejo: haz que el script termine con ``exit $problemas``, así el número de fallos queda como código de salida y se puede usar desde otro script o herramienta de monitorización.

    .. tab:: Solución

        .. literalinclude:: scripts/auditoria.sh
           :language: shell

cuentas_inactivas.sh
""""""""""""""""""""

.. tabs::

    .. tab:: cuentas_inactivas.sh

        Crea un script llamado **cuentas_inactivas.sh** que detecte los usuarios reales (UID >= 1000) que no acceden al sistema desde hace más de N días (por defecto 90), y que con la opción ``-bloquear`` además los bloquee. Ejecútalo como root.

        .. code-block:: bash

           sudo ./cuentas_inactivas.sh 90
           === Usuarios sin acceso en los últimos 90 días ===
           antiguo1 (inactivo, usa -bloquear para bloquearlo)

           sudo ./cuentas_inactivas.sh 90 -bloquear
           antiguo1 bloqueado

        Es la versión "de administrador" de **lastlog.sh**: ``lastlog -b N`` lista quién no entra desde hace más de N días, y ``usermod -L`` bloquea una cuenta. Ten cuidado de no bloquear cuentas del sistema (por eso filtramos por UID >= 1000).

    .. tab:: Solución

        .. literalinclude:: scripts/cuentas_inactivas.sh
           :language: shell

vigila_fotos.sh
"""""""""""""""

.. tabs::

    .. tab:: vigila_fotos.sh

        En la empresa no se permite que los usuarios guarden fotos grandes en el servidor. Crea un script llamado **vigila_fotos.sh** que busque las fotos (``.jpg``, ``.jpeg`` o ``.png``, en mayúsculas o minúsculas) de más de un tamaño dentro de una carpeta y retire las que no sean de **root**:

        1) La carpeta y el tamaño se pasan como parámetros; por defecto, ``/home`` y ``1M``.
        #) Cada foto se mueve a ``/root/fotos_retiradas/<usuario>/``, donde ``<usuario>`` es su propietario.
        #) Por cada foto se añade una línea a ``/root/fotos_retiradas/fotos.log`` con la fecha, el usuario y el nombre de la foto.
        #) Tiene que funcionar con nombres que tengan espacios.

        .. code-block:: bash

           sudo ./vigila_fotos.sh /home 1M
           Retirada /home/tunombre/viaje/playa 1.jpg de tunombre
           Registro en /root/fotos_retiradas/fotos.log

           sudo cat /root/fotos_retiradas/fotos.log
           20/12/2026 14:40 usuario:tunombre foto:playa 1.jpg

        Pista: ``find`` con ``-printf "%u:%p\n"`` escribe el propietario y la ruta de cada fichero; léelo con ``while IFS=: read usuario foto``. Para crear fotos de prueba sin buscar imágenes: ``truncate -s 2M "playa 1.jpg"``.

    .. tab:: Solución

        .. literalinclude:: scripts/vigila_fotos.sh
           :language: shell


Gestión de usuarios locales
===========================

usuarios_WSL.sh
"""""""""""""""

.. tabs::

    .. tab:: usuarios_WSL.sh

        Crea un script llamado **usuarios_WSL.sh**, que cumpla las siguientes condiciones:

        .. code-block:: bash

           ./usuarios_WSL.sh -help  
             -help               Mostrar esta ayuda.
             -crear <N>          Crear N usuarios de forma aleatoria dentro de los grupos X, Y o Z.
             -borrar             Borrar todos los usuarios creados por este script.
             -listar             Mostrar los usuarios por grupo creados por este script.
       
        Opción ``-crear <N>``: Creará N usuarios con nombres generados automáticamente con el siguiente formato: uX01, uY23, uZ15, etc., 

        * La letra (X, Y o Z) corresponde a un grupo al que se asignará el usuario.
        * El número es un sufijo aleatorio de dos cifras (01 a 99).
        * Si no tenemos <N> creará por defecto 10 usuarios

    .. tab:: Solución

        .. literalinclude:: scripts/usuarios_WSL.sh
           :language: shell

usuarios.sh
"""""""""""

.. tabs::

    .. tab:: usuarios.sh

        Crea un script llamado **usuarios.sh**, utiliza para ello un clon enlazado de la "MV Ubuntu Server 24.04"

        .. code-block:: bash

           ./usuarios.sh -help  
             usuarios.sh -addgroup <grupo>         : Crea un grupo si no existe
             usuarios.sh -delgroup <grupo>         : Elimina un grupo si existe
             usuarios.sh -adduser <usuario> [grupo]: Crea un usuario en el grupo especificado
                                                   : Si el grupo no existe lo crea primero
                                                   : Si no damos grupo usa por defecto el grupo usuario1 
             usuarios.sh -deluser <usuario>        : Elimina un usuario si existe
             usuarios.sh -lista                    : Lista todos los grupos y sus usuarios

           En el caso de ejecutar ./usuarios.sh sin argumentos obtendremos el mensaje de ayuda.
       
        Chequea tu script con las siguientes características:

        .. code-block:: bash

           cat usuarios.sh
           for g in GA GB GC GD
           do
             ./usuarios.sh -addgroup $g
             for u in 01 02 03 04
               do
               usuario=usuario_${g}_${u}
               ./usuarios.sh -adduser ${usuario} ${g}
             done
           done
           ./usuarios.sh -lista

           ./usuarios.sh -help
           El script muestra una ayuda con las opciones que puede tiene

    .. tab:: Solución

        .. literalinclude:: scripts/usuarios.sh
           :language: shell

rsync_usuarios.sh
"""""""""""""""""

.. tabs::

    .. tab:: rsync_usuarios.sh

        Crea tres máquinas virtuales con Ubuntu Server:

        * Servidor principal llamado compute-0-0 
        * Clientes compute-0-1 y compute-0-2.

        Permite la conexión desde compute-0-0 al usuario root de compute-0-1 y compute-0-2 sin utilizar contraseña, mediante la exportación de claves SSH públicas.

        Escribe un script para clonar usuarios, el script deberá copiar los usuarios del sistema desde compute-0-0 a compute-0-1 y compute-0-2 utilizando el comando rsync para transferir los siguientes archivos:

        * /etc/passwd
        * /etc/shadow
        * /etc/group

        El script debe comprobar que los directorios /home/usuario existen en los clientes. Si no existen, deberá crearlos y configurar el acceso SSH de los usuarios.

        En los clientes, el script creará el directorio /home/usuario/.ssh para cada usuario (si no existe) y copiará su clave pública desde el servidor compute-0-0, de modo que los usuarios puedan iniciar sesión por SSH sin contraseña."

    .. tab:: Solución

        .. literalinclude:: scripts/sinc.sh
           :language: shell

        Necesitamos los siguientes archivos auxiliares

        .. code-block:: bash 

            root@compute-0-0:~# ls -la  home_usuario_cliente/
            total 32
            drwxr-xr-x 4 root root 4096 may 28 08:05 .
            drwx------ 6 root root 4096 jun  3 09:55 ..
            -rw------- 1 root root   68 may 28 08:05 .bash_history
            -rw-r--r-- 1 root root  220 may 28 08:05 .bash_logout
            -rw-r--r-- 1 root root 3771 may 28 08:05 .bashrc
            drwx------ 2 root root 4096 may 28 08:05 .cache
            -rw-r--r-- 1 root root  807 may 28 08:05 .profile
            drwxr-xr-x 2 root root 4096 may 28 08:15 .ssh
            root@compute-0-0:~# ls -la  home_usuario_server/
            total 28
            drwxr-x--- 3 root root 4096 may 28 08:04 .
            drwx------ 6 root root 4096 jun  3 09:55 ..
            -rw------- 1 root root  163 may 28 08:04 .bash_history
            -rw-r--r-- 1 root root  220 may 28 08:04 .bash_logout
            -rw-r--r-- 1 root root 3771 may 28 08:04 .bashrc
            -rw-r--r-- 1 root root  807 may 28 08:04 .profile
            drwx------ 2 root root 4096 may 28 08:11 .ssh


crear_usuarios_lista.sh
"""""""""""""""""""""""

.. tabs::

    .. tab:: crear_usuarios_lista.sh

        Genera la siguiente lista de usuarios en el archivo **lista.dat**

        .. code-block:: bash
      
           for((i=0;i<40;i++))
           do
             R=$RANDOM
             echo tunombre_$R G$(($R%4))
           done > lista.dat

        1) Crea un script llamado **crear_usuarios_lista.sh** que genere por defecto los usuarios que encuentra en el archivo **lista.dat**, con la contraseña ``cambiame``, haz que si recibe el nombre de otro archivo como lista lo utilice. En el caso de que el grupo no exista haz que lo cree en el sistema

        2) Crea otro script llamado **borrar_usuarios_lista.sh** que borre los usuarios que aparecen en el archivo **lista.dat**, haz que utilice este archivo por defecto en el caso de no recibir ningun archivo.

        3) Crea otro script llamado **crear_usuarios_grupo_lista.sh** que lea solo la primera columna de un archivo llamado **nombre_grupo.dat**, creará todos los usuarios dentro del grupo llamado **nombre_grupo**, en el caso de que no exista creara primero el grupo.

        4) Crea otro script llamdo **borrar_usuarios_grupo_lista.sh** que lea solo la primera columna de un archivo llamado **nombre_grupo.dat**, borrará todos los usuarios que encuentre en la lista, al final y sólo en el caso de que el grupo se haya quedado vacío se borrará tambien el grupo.

    .. tab:: crear_usuarios_lista.sh

        .. literalinclude:: scripts/crear_usuarios_lista.sh
           :language: shell

    .. tab:: borrar_usuarios_lista.sh

        .. literalinclude:: scripts/borrar_usuarios_lista.sh
           :language: shell

    .. tab:: crear_usuarios_grupo_lista.sh

        .. literalinclude:: scripts/crear_usuarios_grupo_lista.sh
           :language: shell

    .. tab:: borrar_usuarios_grupo_lista.sh

        .. literalinclude:: scripts/borrar_usuarios_grupo_lista.sh
           :language: shell




Gestión de usuarios LDAP
========================

usuarios_ldap.sh
""""""""""""""""

.. tabs::

    .. tab:: usuarios_ldap.sh

        Crea un script llamado **usuarios_ldap.sh**, utiliza para ello un clon enlazado de la 'MV Ubuntu Server 24.04' con un ldap configurado `aqui <https://dgtrabada.github.io/so/GNULinux/13_ldap.html#instalacion-del-servidor-ldap>`_

        .. code-block:: bash

           Uso del script:
           ./usuarios_ldap.sh -addgroup <grupo>         : Crea un grupo si no existe
           ./usuarios_ldap.sh -delgroup <grupo>         : Elimina un grupo si existe
           ./usuarios_ldap.sh -lsgroup                  : Elimina un grupo si existe
           ./usuarios_ldap.sh -adduser <usuario> [grupo]: Crea un usuario en el grupo especificado 
           ./usuarios_ldap.sh -deluser <usuario>        : Elimina un usuario si existe
           ./usuarios_ldap.sh -lista                    : Lista todos los grupos y sus usuarios
           ./usuarios_ldap.sh -lsuser                   : Elimina un grupo si existe

    .. tab:: Solución

        .. literalinclude:: scripts/crear_usuarios_ldap.sh
           :language: shell


    .. tab:: lista.dat

        .. code-block:: bash

         $ head -4 lista.dat
         tunombre_73 GA
         tunombre_36 GC
         tunombre_82 GC
         tunombre_07 GC

         for((i=0;i<$(wc -l lista.dat | cut -d' ' -f1);i++))
         do 
           ./usuarios_ldap.sh -adduser $(head -$i lista.dat | tail -1)
         done


usuarios_lista_ldap.sh
""""""""""""""""""""""

.. tabs::

    .. tab:: usuarios_lista_ldap.sh

        Crea un script llamado **usuarios_lista_ldap.sh**, haz que todos los usuarios se lean de un archivo llamado grupo.dat. Haz que todos los usuarios pertenezcan al grupo con el mismo nombre que el archivo sin la extensión .dat. En el caso de que no exista el grupo haz que se cree.

        En el archivo grupo.dat, hay una lista de emails, haz que se cree el usuario correspondiente al email, es decir usuario1@gmail.com creara el usuario usuario1. En el caso de -borrar borrara todos los usuarios del archivo, finalmente si no quedan usuarios en el grupo borra el grupo

        .. code-block:: bash

           ./usuarios_lista_ldap.sh -help
           ./usuarios_lista_ldap.sh -crear <archivo.dat> 
           ./usuarios_lista_ldap.sh -borrar <archivo.dat>

           #head -2 grupo.dat
           usuario1@gmail.com
           usuario2@gmail.com

    .. tab:: Solución

        .. literalinclude:: scripts/crear_usuarios_lista_ldap.sh
           :language: shell

Ejercicio: Servicio de directorio LDAP
""""""""""""""""""""""""""""""""""""""

.. raw:: html

   <details class="enunciado"><summary>Ver el enunciado</summary>

Parte de las cuatro máquinas del :ref:`Caso práctico: clúster Ubuntu Server con NAT y red interna`, con la red ya funcionando, compute-0-0 haciendo de router y root entrando por ssh sin contraseña desde compute-0-0 a los demás nodos (``ssh root@compute-0-2`` tiene que entrar directo, sin preguntas). Cada máquina tendrá este papel:

* **compute-0-0**: servidor y cliente LDAP
* **compute-0-1**: cliente LDAP
* **compute-0-2**: cliente LDAP
* **compute-0-3**: cliente LDAP

Antes de instalar nada más, agrupa las cuatro máquinas en un grupo de VirtualBox llamado **maquinas limpias** y clona el grupo completo. Esa copia limpia es tu punto de partida y te ahorra repetir toda la instalación y la configuración de red.

**(1 punto) Configuración de LDAP**

Instala el servidor LDAP (slapd) en compute-0-0 con el dominio ``dc=ldap,dc=tunombre,dc=local``, como en :ref:`Instalación del servidor LDAP`. Crea dos unidades organizativas: **usuarios** y **grupos**.

**(1 punto) Pantallazo**\ :sup:`1`\ **: los nodos como clientes del directorio**

Haz que los nodos sean clientes del LDAP, como en :ref:`Configuración de los clientes: Autenticación con OpenLDAP`. compute-0-0 también tiene que ser cliente de sí mismo: es el que aplica las cuotas y necesita traducir los nombres de usuario.

Sube el **pantallazo**\ :sup:`1` desde compute-0-0 en el que se vea que los clientes ven el directorio (usa un usuario que exista):

.. code-block:: bash

  for i in 1 2 3; do ssh root@compute-0-$i "hostname; getent passwd tunombre_01; id tunombre_01"; done

**(1 punto) generar_usuarios.sh**

Escribe en bash un script llamado **generar_usuarios.sh** que genere usuarios aleatorios y los guarde en un archivo. Tiene que admitir estas opciones:

.. code-block:: bash

  ./generar_usuarios.sh -help
  ./generar_usuarios.sh -crear <N> -archivo <nombre_archivo>

* **-help**: muestra una breve explicación del funcionamiento del programa y de las opciones disponibles.
* **-crear <N> -archivo <nombre_archivo>**: comprueba si existe el archivo; si no existe, lo crea y genera N usuarios aleatorios con el formato ``tunombre_X GRUPO CUOTA``. Por ejemplo:

  .. code-block:: text

    tunombre_01 A 1
    tunombre_05 B 5
    tunombre_22 B 8
    tunombre_47 C 1

Las condiciones para generar los usuarios son:

* El nombre tendrá el formato ``tunombre_X``, donde X es un número entre 01 y 99, siempre con dos dígitos (01, 02, ..., 09, 10, ..., 99).
* El grupo se elige al azar entre A, B y C.
* La cuota es un número entero aleatorio entre 1 y 10 MB.
* No puede haber usuarios duplicados: ``tunombre_01`` no puede aparecer dos veces, aunque sea en grupos diferentes.

Si el archivo ya existe, el script leerá los usuarios que ya contiene:

* Si tiene **más** usuarios que N, no crea ninguno y el archivo no se modifica. Por ejemplo, con 30 usuarios en el archivo, ``./generar_usuarios.sh -crear 20 -archivo usuarios.dat`` mostrará un mensaje parecido a ``No se crean 20 usuarios porque ya hay 30 usuarios.``
* Si tiene **menos** usuarios que N, crea solo los que faltan hasta llegar exactamente a N. Por ejemplo, si hay 30 y pedimos 34, genera 4 nuevos, que cumplirán las mismas condiciones y no podrán coincidir con ningún usuario que ya exista.

Restricciones:

* No se pueden generar más de 99 usuarios diferentes, ya que solo existen los identificadores 01 a 99.
* El programa tiene que comprobar que N es un número válido.
* Tiene que controlar situaciones incorrectas, como ejecutar el script sin argumentos o usar una opción desconocida.

Sube el script **generar_usuarios.sh**. Su funcionamiento se enseña al profesor junto con el de **usuarios_ldap.sh**.

**(1 punto) Pantallazo**\ :sup:`2`\ **: usuarios_ldap.sh**

Escribe un script en bash llamado **usuarios_ldap.sh** que gestione usuarios, grupos y cuotas LDAP con estas opciones:

.. code-block:: bash

  ./usuarios_ldap.sh -help
  ./usuarios_ldap.sh -addgroup <grupo>
  ./usuarios_ldap.sh -delgroup <grupo>
  ./usuarios_ldap.sh -lsgroup
  ./usuarios_ldap.sh -adduser <usuario> [grupo] [quota]
  ./usuarios_ldap.sh -deluser <usuario>
  ./usuarios_ldap.sh -lista
  ./usuarios_ldap.sh -lsuser
  ./usuarios_ldap.sh -addfileuser <archivo>
  ./usuarios_ldap.sh -delfileuser <archivo>

La cuota de cada usuario se guarda en el propio directorio LDAP. Para ello crea un esquema propio que defina el atributo **quotaMB** (valor entero en MB), como en :ref:`Ampliar el esquema: crear un atributo nuevo (quota)`, y una clase de objeto auxiliar que permita añadirlo a las entradas de usuario. La cuota sale de la tercera columna del archivo de usuarios y queda en el atributo quotaMB de su entrada, de forma que ``-lsuser`` y ``-lista`` puedan mostrarla consultando solo el LDAP, sin depender del archivo.

* **-help**: muestra la ayuda del programa, con todas las opciones y su funcionamiento.
* **-addgroup <grupo>**: crea el grupo LDAP si todavía no existe y muestra un mensaje de que se ha creado. Si ya existe, lo indica y no crea un grupo duplicado.
* **-delgroup <grupo>**: elimina el grupo si existe; si no, muestra un mensaje indicando que no existe. Antes de eliminarlo hay que gestionar correctamente los usuarios que pertenezcan a él.
* **-lsgroup**: muestra todos los grupos de forma clara, como mínimo con el nombre de cada uno.
* **-adduser <usuario> [grupo] [quota]**: crea un usuario LDAP, por ejemplo ``./usuarios_ldap.sh -adduser juan alumnos 250``.

  * Si el grupo no existe, se crea automáticamente.
  * Si el usuario no existe, se crea con el grupo y la cuota indicados, y con su home creado a partir de ``/etc/skel`` y con los permisos adecuados.
  * Si el usuario ya existe, no se crea de nuevo: se comprueba que pertenece al grupo indicado y que tiene la cuota indicada, y si no, se corrige.
  * El script informa de las modificaciones realizadas.

* **-deluser <usuario>**: si el usuario existe, lo elimina junto con todos sus datos asociados y muestra un mensaje de que se ha eliminado; si no existe, lo indica.
* **-lista**: muestra todos los grupos y los usuarios de cada uno, de forma que se vea fácilmente quién está en cada grupo:

  .. code-block:: text

    Grupo: alumnos
    - juan
    - maria
    - pedro

    Grupo: profesores
    - ana
    - luis

* **-lsuser**: muestra los usuarios LDAP con, como mínimo, su nombre, su grupo y su cuota:

  .. code-block:: text

    Usuario: juan    Grupo: alumnos    Quota: 2  MB
    Usuario: maria   Grupo: alumnos    Quota: 5  MB
    Usuario: ana     Grupo: profesores Quota: 10 MB

* **-addfileuser <archivo>**: crea o actualiza los usuarios de un archivo de tres columnas, ``usuario grupo quota``, que se lee línea a línea:

  .. code-block:: text

    juan alumnos 2
    maria alumnos 5
    pedro profesores 10

  * Si el grupo no existe, lo crea.
  * Si el usuario no existe, lo crea con el grupo y la cuota indicados, y con su home a partir de ``/etc/skel`` y los permisos adecuados.
  * Si el usuario ya existe, no lo crea de nuevo: si pertenece a otro grupo, le cambia el grupo, y si la cuota es diferente, la modifica.
  * Informa de las operaciones realizadas con cada usuario.

* **-delfileuser <archivo>**: elimina los usuarios de un archivo. El archivo puede tener varias columnas, pero solo se usa la primera, el nombre del usuario. Si el usuario no existe, lo indica; si existe, lo elimina con todos sus datos asociados y muestra un mensaje de que se ha eliminado.

Control de errores, como mínimo:

* Ejecutar el script sin argumentos.
* Usar una opción que no existe.
* No dar los parámetros obligatorios.
* Trabajar con un archivo que no existe.
* Crear un usuario sin indicar correctamente los datos necesarios.
* Usar valores de cuota no válidos.

En todos estos casos se mostrará un mensaje de error apropiado y el script terminará correctamente.

.. admonition:: Importante: mostrar al profesor
   :class: important

   Sube el **pantallazo**\ :sup:`2` de los siguientes comandos (sin el ``head``) y después **enséñale al profesor** **generar_usuarios.sh** y **usuarios_ldap.sh** seguidos:

   .. code-block:: bash

     # Pon aquí tu nombre, el mismo que usaste en el dominio LDAP
     X=tunombre
     # Primero borramos del LDAP los usuarios creados
     ./usuarios_ldap.sh -delfileuser usuarios.dat | head
     # Comprobamos que están todos borrados
     ldapsearch -xLLL -b "dc=ldap,dc=$X,dc=local" | grep -c uidNumber
     # Generamos de nuevo el fichero de usuarios
     rm -fr usuarios.dat
     ./generar_usuarios.sh -crear 10 -archivo usuarios.dat
     ./generar_usuarios.sh -crear 10 -archivo usuarios.dat
     ./generar_usuarios.sh -crear 30 -archivo usuarios.dat
     tail -5 usuarios.dat
     wc usuarios.dat
     cat usuarios.dat | cut -d' ' -f1 | sort | uniq | wc
     # Los creamos en el LDAP
     ./usuarios_ldap.sh -addfileuser usuarios.dat | head
     # Volvemos a crearlos y comprobamos que no se crean
     ./usuarios_ldap.sh -addfileuser usuarios.dat | head
     # Listamos los usuarios por grupo
     ./usuarios_ldap.sh -lista

   **Sube primero los pantallazos y después enséñaselo al profesor. Aunque hayas subido los pantallazos, si no se lo enseñas al profesor, todo el ejercicio vale 0.**

**(1 punto) Pantallazo**\ :sup:`3`\ **: add_quota.sh**

Habilita las cuotas de disco en el sistema y crea un script en bash llamado **add_quota.sh** que asigne las cuotas a los usuarios generados antes, usando el atributo **quotaMB** del LDAP como cuota máxima (cuota dura) en MB:

.. code-block:: bash

  ./add_quota.sh

Además, a cada usuario le pondrá una cuota blanda igual a la mitad de la dura, y mostrará por pantalla las cuotas asignadas a cada usuario.

**test_quota.sh**

Crea un segundo script en bash llamado **test_quota.sh** que compruebe el funcionamiento de las cuotas. Se ejecuta así, donde N es el número de usuarios que participan en la prueba:

.. code-block:: bash

  ./test_quota.sh -test <N>

El script tiene que:

* Sacar los usuarios disponibles del LDAP.
* Elegir N usuarios al azar; no importa que se repitan.
* Crear con ``dd`` un archivo de prueba en el home de cada usuario elegido. El nombre incluirá la fecha, la hora y un índice i que va de 01 a N, por ejemplo ``datos_20260906_083015_i.dat``. El archivo será del usuario, estará en su home y tendrá los permisos adecuados. Su tamaño tiene que permitir comprobar el funcionamiento de las cuotas.
* Mostrar la ocupación del home de cada usuario después de la prueba.
* Mostrar las cuotas asignadas a cada usuario.
* Detectar e informar cuando un usuario alcance o supere alguno de los límites.

Al final mostrará un informe de ocupación por usuario con, como mínimo:

.. code-block:: text

  USUARIO          OCUPACIÓN       CUOTA BLANDA       CUOTA DURA
  ----------------------------------------------------------------
  tunombre_04      8 MB            25 MB              50 MB
  tunombre_17      1 MB             5 MB              10 MB
  tunombre_23      5 MB            25 MB              50 MB

El script tiene que controlar los posibles errores, como:

* Usuario inexistente.
* Directorio personal inexistente.
* Error al crear el archivo con ``dd``.
* No poder escribir por la cuota.

Ejecuta ``./test_quota.sh -test 20`` hasta que algún usuario llegue a 9 MB de ocupación. Ejemplo de salida:

.. code-block:: text

  ======================================================================
  INFORME DE OCUPACION DE ESPACIO POR USUARIO

  USUARIO          OCUPACION       CUOTA BLANDA       CUOTA DURA
  ----------------------------------------------------------------------
  tunombre_05      9 MB            5 MB               10 MB
  tunombre_09      2 MB            1 MB               3 MB
  tunombre_23      1 MB            1 MB               1 MB
  tunombre_26      7 MB            4 MB               8 MB
  tunombre_35      4 MB            2 MB               5 MB
  tunombre_48      6 MB            3 MB               7 MB
  tunombre_52      1 MB            1 MB               2 MB
  tunombre_56      1 MB            1 MB               1 MB
  tunombre_57      1 MB            1 MB               1 MB
  tunombre_69      3 MB            2 MB               4 MB
  tunombre_80      8 MB            4 MB               9 MB
  tunombre_81      1 MB            1 MB               2 MB
  tunombre_91      7 MB            4 MB               8 MB
  tunombre_93      9 MB            5 MB               10 MB
  tunombre_98      9 MB            5 MB               10 MB
  ----------------------------------------------------------------------

  Usuarios que han alcanzado algun limite:
   - tunombre_05 : cuota BLANDA alcanzada (9/5 MB)
   - tunombre_09 : cuota BLANDA alcanzada (2/1 MB)
   - tunombre_26 : cuota BLANDA alcanzada (7/4 MB)
   - tunombre_35 : cuota BLANDA alcanzada (4/2 MB)
   - tunombre_48 : cuota BLANDA alcanzada (6/3 MB)
   - tunombre_52 : cuota BLANDA alcanzada (1/1 MB)
   - tunombre_69 : cuota BLANDA alcanzada (3/2 MB)
   - tunombre_80 : cuota BLANDA alcanzada (8/4 MB)
   - tunombre_81 : cuota BLANDA alcanzada (1/1 MB)
   - tunombre_91 : cuota BLANDA alcanzada (7/4 MB)
   - tunombre_93 : cuota BLANDA alcanzada (9/5 MB)
   - tunombre_98 : cuota BLANDA alcanzada (9/5 MB)

.. admonition:: Importante: mostrar al profesor
   :class: important

   Sube el **pantallazo**\ :sup:`3` de estos comandos y después **enséñaselos al profesor**. Se trata de comprobar que lo que dice tu **test_quota.sh** es lo mismo que dice el sistema de cuotas:

   .. code-block:: bash

     # Elige un usuario que todavía no haya llegado a su cuota dura
     U=tunombre_XX
     # /home tiene que ser su propia partición, no estar dentro de /
     df -h /home
     # Cuotas de todos los usuarios
     repquota --human-readable=m,k /home
     # Repite este comando hasta que le toque a ese usuario y aumente su ocupación
     ./test_quota.sh -test 20 | grep $U
     # Su línea en el sistema de cuotas tiene que cuadrar con lo que dice tu script
     repquota --human-readable=m,k /home | grep $U

   **Sube primero los pantallazos y después enséñaselo al profesor. Aunque hayas subido los pantallazos, si no se lo enseñas al profesor, todo el ejercicio vale 0.**

En esa salida aparecen, para cada usuario, el espacio ocupado, la cuota blanda y la dura en MB, el indicador ``+-`` de qué límite ha rebasado y el plazo de gracia que le queda. Los valores se redondean al MB; para ver el dato exacto en KB usa ``repquota -s /home``. El informe con el formato de más arriba es el que tiene que generar tu **test_quota.sh**.

.. raw:: html

   </details>

Procesos: control y seguimiento
===============================

Ejercicio: Procesos del sistema
"""""""""""""""""""""""""""""""

.. raw:: html

   <details class="enunciado"><summary>Ver el enunciado</summary>

Se hace en compute-0-0, con los usuarios del LDAP del :ref:`Ejercicio: Servicio de directorio LDAP`.

**(1 punto) Pantallazo**\ :sup:`1`\ **: ciclo de vida**

Lanza ``sleep 1000 &`` tres veces. Con ``ps``, ``pgrep`` y ``/proc/<pid>/status`` identifica el PID, el PPID y el estado de cada uno.

Envía a uno **SIGSTOP**, a otro **SIGCONT** y a otro **SIGTERM**, y comprueba el estado después de cada señal.

**(1 punto) Pantallazo**\ :sup:`2`\ **: monitor.sh**

Escribe **monitor.sh**, que reciba un nombre de proceso como argumento y muestre cada 5 segundos su PID, estado, %CPU, %MEM y número de hilos (usa ``ps`` y AWK).

Si el proceso consume más CPU que el umbral que se le pasa como segundo argumento, escribe una línea de alerta con la fecha en ``/var/log/monitor.log``.

Sube el script y el **pantallazo**\ :sup:`2` de:

.. code-block:: bash

  ./monitor.sh sleep 50

Fíjate en que un ``sleep`` no consume CPU, así que la tabla se ve pero no se genera ninguna alerta. Lanza ahora un proceso que sí la consuma y vuelve a vigilarlo:

.. code-block:: bash

  sha256sum /dev/zero &
  ./monitor.sh sha256sum 50
  cat /var/log/monitor.log

En el log tienen que aparecer las alertas del ``sha256sum`` y ninguna del ``sleep``. Acuérdate de terminar el ``sha256sum`` al acabar (``pkill -x sha256sum``).

**(1 punto) Pantallazo**\ :sup:`3`\ **: un top propio con AWK**

Escribe **minitop.sh**: muestra los 10 procesos que más memoria consumen, formateados con AWK en columnas (PID USUARIO %MEM %CPU COMANDO), y una línea final con el total de %MEM sumado.

Añade una opción ``-k <pid>`` que pida confirmación y termine el proceso indicado, registrando quién lo ha hecho y cuándo en el log anterior.

Sube el script y el **pantallazo**\ :sup:`3` de su ejecución.

**(1 punto) Pantallazo**\ :sup:`4`\ **: carga.sh**

Crea el script **carga.sh** para poner la máquina a trabajar: lanza procesos en nombre de usuarios del directorio elegidos al azar, para tener actividad de verdad que vigilar con los scripts anteriores. Se ejecuta como root.

.. code-block:: bash

  ./carga.sh -help
  ./carga.sh -n <N> -t <cpu|mem|sleep|mixto> -d <segundos>
  ./carga.sh -lista
  ./carga.sh -mata

* **-n <N>**: cuántos procesos lanzar. Los usuarios se eligen al azar entre los del LDAP y pueden repetirse.
* **-t <tipo>**: ``cpu`` (un proceso que consuma CPU de verdad), ``mem`` (que reserve memoria y la mantenga), ``sleep`` (que solo duerma) o ``mixto``, que reparte los tres.
* **-d <segundos>**: cuánto vive cada proceso. Cada proceso tiene que terminar solo al agotarse ese tiempo, sin depender de que nadie lo mate.
* Cada proceso se ejecuta con el usuario elegido, no con root, y en segundo plano, sin bloquear la terminal.
* **-lista**: los procesos lanzados que siguen vivos, con PID, usuario, %CPU, %MEM y comando. El nombre del usuario no debe salir truncado.
* **-mata**: termina los que queden vivos.
* Cada lanzamiento se registra en ``/var/log/carga.log`` con la fecha, el usuario, el tipo y el PID.

Control de errores, como mínimo: ejecutarlo sin ser root, sin argumentos, con una opción que no existe, con N no numérico, con un tipo desconocido y con un usuario que el sistema no resuelva.

.. admonition:: Ayuda
   :class: hint

   Para generar cada tipo de carga puedes usar:

   .. code-block:: bash

     # Uso de la CPU
     sha256sum /dev/zero
     # Uso de la memoria: reserva 64 MB y los mantiene 60 segundos
     python3 -c "import time; a=bytearray(64*1024*1024); time.sleep(60)"
     # Uso del tiempo
     sleep 60

.. admonition:: Importante: mostrar al profesor
   :class: important

   Sube el script y el **pantallazo**\ :sup:`4` y después **enséñale al profesor** el funcionamiento:

   .. code-block:: bash

     ./carga.sh -n 6 -t mixto -d 120
     ./carga.sh -lista
     ./minitop.sh
     sha256sum /dev/zero &
     ./monitor.sh sha256sum 40
     cat /var/log/monitor.log

   **Sube primero los pantallazos y después enséñaselo al profesor. Aunque hayas subido los pantallazos, si no se lo enseñas al profesor, todo el ejercicio vale 0.**

.. raw:: html

   </details>

Ejercicio: LDAP, NFS y Slurm
""""""""""""""""""""""""""""

.. raw:: html

   <details class="enunciado"><summary>Ver el enunciado</summary>

Parte de las cuatro máquinas del :ref:`Caso práctico: clúster Ubuntu Server con NAT y red interna` y móntalas así:

* **compute-0-0**

  * Servidor y cliente LDAP con 30 usuarios aleatorios con formato ``tunombre_X`` en los grupos A, B y C (los de **generar_usuarios.sh** y **usuarios_ldap.sh** del :ref:`Ejercicio: Servicio de directorio LDAP`).
  * Exporta por NFS el home de los usuarios.
  * Los usuarios y root pueden entrar por ssh en los nodos sin contraseña.

* **compute-0-1**, **compute-0-2** y **compute-0-3**

  * Clientes LDAP.
  * Montan el home de los usuarios con autofs, como en :ref:`Montar un sistema de archivos NFS usando autofs`.

**(1 punto) Pantallazo**\ :sup:`1`\ **: Slurm**

Instala el gestor de colas Slurm, como en :doc:`10_slurm`, de forma que compute-0-1 esté en la cola **tuapellido1** y compute-0-[2-3] en la cola **tuapellido2**. Quedaría como:

.. parsed-literal::

  **root@compute-0-0:~#** sinfo
  PARTITION     AVAIL  TIMELIMIT  NODES  STATE NODELIST
  tuapellido1      up   infinite      1   idle compute-0-1
  tuapellido2\*     up   infinite      1   idle compute-0-2

Sube el **pantallazo**\ :sup:`1` del comando ``sinfo``.

**(1 punto) Pantallazo**\ :sup:`2`\ **: Environment Modules**

Instala Environment Modules, como en :doc:`11_modules`, y lanza un ``script.sh`` que use el programa ``test.x`` del módulo ``test``.

Sube el **pantallazo**\ :sup:`2` de los siguientes comandos:

.. code-block:: bash

  cat script.sh
  cat /export/apps/test/bin/test.x
  sbatch script.sh
  cat salida

Tiene que quedar como este:

.. parsed-literal::

  **tunombre1@compute-0-0:~$** cat script.sh
  #!/bin/bash
  #SBATCH --job-name=serial\_job\_test    # Job name
  #SBATCH --ntasks=1                    # Run on a single CPU
  #SBATCH --mem=10mb                     # Job memory request
  #SBATCH --partition=tuapellido1
  #SBATCH --time=00:05:00               # Time limit hrs:min:sec
  #SBATCH --output=serial\_test\_%j.log   # Standard output and error log
  #SBATCH --cpus-per-task=1
  module load test
  pwd > salida
  hostname >> salida
  test.x >> salida

  **tunombre1@compute-0-0:~$** cat /export/apps/test/bin/test.x
  echo hola $(whoami)
  echo hoy es $(date)
  echo $SLURM\_CPUS\_PER\_TASK =Number of CPUs requested with -c
  echo $SLURM\_JOB\_ID = The job ID
  echo $SLURM\_JOB\_NAME = The name of the job defined with -J
  echo $SLURM\_SUBMIT\_DIR = The working directory defied with -D
  echo $SLURM\_ARRAY\_TASK\_ID

  **tunombre1@compute-0-0:~$** sbatch script.sh
  Submitted batch job 29

  **tunombre1@compute-0-0:~$** cat salida
  /home/tunombre1
  compute-0-1
  hola tunombre1
  hoy es jue 25 ago 2022 06:31:11 UTC
  1 =Number of CPUs requested with -c
  29 = The job ID
  serial\_job\_test = The name of the job defined with -J
  /home/tunombre1 = The working directory defied with -D

**(2 puntos) Pantallazo**\ :sup:`3`\ **: carga.sh con Slurm**

Añade a tu **carga.sh** del :ref:`Ejercicio: Procesos del sistema` la opción ``-slurm``, que en lugar de lanzar los procesos en local los encole con ``sbatch`` repartidos entre tus dos colas:

.. code-block:: text

  ./carga.sh --help
  carga.sh - procesos de usuarios aleatorios del directorio

  Uso:
     ./carga.sh [-n N] [-t cpu|mem|sleep|mixto] [-d segundos] [-m MB]
     ./carga.sh -slurm [-n N] [-d segundos]
     ./carga.sh -lista
     ./carga.sh -mata
     ./carga.sh -help

  Opciones:
     -n <N>          Numero de procesos o trabajos (por omision 5).
     -t <tipo>       cpu   = quema CPU (sha256sum sobre /dev/zero)
                     mem   = reserva memoria y espera
                     sleep = duerme, solo para ver estados y senales
                     mixto = una mezcla de los tres (por omision)
     -d <segundos>   Cuanto vive cada proceso (por omision 60).
     -m <MB>         Memoria que reserva cada proceso 'mem' (por omision 64).
     -slurm          En vez de procesos locales, encola trabajos con sbatch
                     repartidos entre las colas: tuapellido1 tuapellido2
     -lista          Muestra lo lanzado que sigue vivo.
     -mata           Termina todo lo que se lanzo desde aqui.

  Los usuarios se eligen al azar entre los del directorio y pueden repetirse.

Lanza ocho trabajos y sube el **pantallazo**\ :sup:`3` de ``squeue``, donde tienen que verse unos en ejecución y otros esperando. Explica qué significa el motivo que aparece entre paréntesis (``Resources``, ``Priority``) y por qué solo se ejecutan tres a la vez.

Ojo con dos cosas al hacer el pantallazo:

* ``squeue`` recorta el nombre de usuario a ocho caracteres, así que con usuarios ``tunombre_XX`` se ven todos iguales: busca cómo darle un formato propio.
* Conviene que los trabajos duren lo suficiente para que se aprecie la cola.

.. admonition:: Importante: mostrar al profesor
   :class: important

   Al terminar el ejercicio, sube los pantallazos y después **enséñale al profesor** de una vez:

   #. Environment Modules, con los mismos comandos del pantallazo\ :sup:`2`:

      .. code-block:: bash

        cat script.sh
        cat /export/apps/test/bin/test.x
        sbatch script.sh
        cat salida

   #. La ejecución de ``carga.sh -slurm`` con ocho trabajos y su ``squeue``.

   **Sube primero los pantallazos y después enséñaselo al profesor. Aunque hayas subido los pantallazos, si no se lo enseñas al profesor, todo el ejercicio vale 0.**

.. raw:: html

   </details>

Copias de seguridad, cron y systemd
===================================

Ejercicio: Automatización de tareas
"""""""""""""""""""""""""""""""""""

.. raw:: html

   <details class="enunciado"><summary>Ver el enunciado</summary>

Se usan las máquinas virtuales de los ejercicios anteriores. No se usan contenedores, porque hace falta systemd para el temporizador. La teoría está en :doc:`06_automatizacion_tareas`.

**(1 punto) backup.sh**

Las copias de seguridad se configuran en **compute-0-0**. Escribe un script en bash llamado **backup.sh** que haga copias de seguridad de la configuración y de los datos del servidor, comprimiendo los directorios ``/etc`` y ``/home``.

En compute-0-0 añade desde VirtualBox un **disco duro virtual nuevo** para las copias. Particiónalo, formatéalo con un sistema de archivos adecuado y móntalo en ``/backup`` (como en :ref:`Gestión de particiones`). Configura ``/etc/fstab`` para que se monte solo en ``/backup`` cada vez que arranque la máquina y comprueba, después de reiniciar, que se monta bien. Las copias de **backup.sh** se guardan en este disco.

* El nombre de la copia tendrá el formato ``backup_TUNOMBRE_AAAAMMDD_HHMM.tar.gz``, por ejemplo ``backup_tunombre_20260829_2230.tar.gz``.
* El script comprobará que la copia se ha hecho correctamente.
* Conservará solo las **5 copias más recientes**: las más antiguas se borran solas cuando se pase de ese número.
* Cada ejecución se registra en ``/var/log/backup.log`` con, como mínimo, la fecha y hora, el nombre del fichero generado, el tamaño de la copia, el resultado y, si hay error, su descripción. Por ejemplo:

  .. code-block:: text

    [2026-08-29 22:30:00] backup_garcia_20260829_2230.tar.gz | 125M | OK

El script controlará posibles errores, como:

* No poder acceder al directorio ``/backup``.
* No poder acceder a ``/etc`` o ``/home``.
* No poder crear la copia.
* No poder escribir en el fichero de log.

Sube el **pantallazo**\ :sup:`1` de:

.. code-block:: bash

  cat /var/log/backup.log
  df -h /backup
  ls /backup

**(1 punto) cron**

Configura cron en compute-0-0 para que ejecute **backup.sh** con dos tareas programadas:

* **Copia diaria**: todos los días a las 22:30.
* **Copia de demostración**: para poder ver el funcionamiento en clase, otra tarea que ejecute **backup.sh** cada 13 minutos.

.. admonition:: Ayuda
   :class: hint

   ``*/13`` son los minutos 0, 13, 26, 39 y 52 de cada hora. Como 13 no divide a 60, el último salto (del 52 al 0 de la hora siguiente) es de 8 minutos y no de 13; a cambio nunca cae en el minuto 30, así que esta tarea y la copia diaria de las 22:30 no se lanzan a la vez. Si coincidieran en el mismo minuto, escribirían el mismo nombre de fichero.

Sube el **pantallazo**\ :sup:`2` de ``crontab -l``.

**(1 punto) vigila.sh**

Vamos a vigilar el espacio en disco con systemd. Crea un script en bash llamado **vigila.sh** que compruebe el porcentaje de uso del sistema de archivos raíz (``/``). Si pasa del **80 %**, escribirá una alerta en ``/var/log/vigila.log`` con la fecha y hora y el porcentaje de uso. Por ejemplo:

.. code-block:: text

  [2026-08-29 10:15:00] ALERTA: uso del disco al 83 %

Además del registro, la alerta tiene que avisar a root por la consola: cuando root inicie sesión en la máquina tiene que ver en pantalla que el disco está lleno.

.. admonition:: Ayuda
   :class: hint

   Los ficheros de ``/etc/profile.d/`` se leen en cada inicio de sesión, así que el script puede dejar la alerta en un fichero (por ejemplo ``/run/vigila_tunombre.aviso``) y un ``/etc/profile.d/vigila_tunombre.sh`` mostrarla solo si ``id -u`` es 0. Ojo con tres cosas:

   * En ``/etc/profile.d/`` se usa ``return`` y nunca ``exit``: un ``exit`` cerraría la sesión del que acaba de entrar.
   * El aviso tiene que desaparecer cuando el disco baje del umbral, para que lo que vea root al entrar sea la situación de ahora y no la de la semana pasada.
   * Con ``wall`` se avisa solo a quien ya está conectado en ese momento, no al que entra después; se puede añadir, pero no sustituye a lo anterior.

**(1 punto) Servicio y temporizador de systemd**

Crea un servicio systemd llamado **vigila_tunombre.service** que ejecute **vigila.sh**, y un **temporizador** systemd (ayuda: la sección ``[Timer]``) que:

* Ejecute **vigila.sh** cada minuto.
* Se inicie automáticamente.
* Permita consultar su estado.
* Genere las alertas cuando el disco pase del 80 %.

El raíz de la máquina está muy por debajo del 80 %, así que la alerta nunca saltaría y el registro se quedaría vacío. Para probarlo se usa un **umbral del 2 %**: el script tiene que permitir cambiar el umbral sin editar el código (con una variable de entorno o una variable al principio del script) y el servicio tiene que pasárselo. Hecha la demostración, se vuelve a dejar en el 80 %.

Comprueba el funcionamiento con comandos como:

.. code-block:: bash

  systemctl status vigila_tunombre.timer
  systemctl list-timers
  journalctl

Sube el **pantallazo**\ :sup:`3` de los siguientes comandos y del aviso que ve root al iniciar sesión con el disco por encima del umbral:

.. code-block:: bash

  crontab -l
  ls -lh /backup | tail
  tail /var/log/backup.log
  systemctl list-timers
  cat /var/log/vigila.log

Sube también el script **vigila.sh** y el servicio.

**(1 punto) caduca.sh**

Con el LDAP de los ejercicios anteriores, escribe un script en bash llamado **caduca.sh** que compruebe la antigüedad de las contraseñas de los usuarios y bloquee las cuentas cuya contraseña lleve demasiado tiempo sin cambiarse. Recibe como argumento el número máximo de días permitido:

.. code-block:: text

  ./caduca.sh -help
  caduca.sh - bloquea las cuentas cuya contraseña lleva demasiado sin cambiar

  Uso:
     ./caduca.sh -N <dias>
     ./caduca.sh -list [-N <dias>]
     ./caduca.sh -N <dias> -u <usuario>
     ./caduca.sh -help

  Opciones:
     -N <dias>    Dias máximos que puede llevar una contraseña sin cambiarse.
                  Las cuentas que se pasen se bloquean.
     -list        Solo informa, no bloquea nada. Estados:
                    OK         la contraseña esta dentro del plazo
                    AVISO      le quedan 7 días o menos
                    CADUCADA   paso del limite pero aun no esta bloqueada
                    BLOQUEADA  la cuenta ya esta bloqueada
                    SIN DATOS  la cuenta no tiene shadowLastChange
     -u <usuario> Actuar sobre una sola cuenta en vez de sobre todas.
     -metodo <m>  Como se bloquea: ppolicy (pwdAccountLockedTime), shadow
                  (shadowExpire) o auto, que usa ppolicy si el servidor tiene
                  el overlay cargado y shadow si no (por omision: auto).

  Para levantar los bloqueos:
     ./desbloquea.sh

Por ejemplo, ``./caduca.sh -N 90`` bloqueará las cuentas cuya contraseña lleve más de 90 días sin cambiarse. Además, el script tiene que:

* Comprobar que se han dado exactamente dos argumentos: la opción ``-N`` y el número de días. Como el script admite además ``-list``, hay que mirar qué opción llega y no solo cuántos argumentos hay.
* Comprobar que N es un número entero positivo.
* Recorrer los usuarios del LDAP.
* Obtener la información del último cambio de contraseña.
* Calcular cuántos días han pasado desde ese cambio.
* Bloquear las cuentas que hayan superado el número máximo de días.
* Mostrar por pantalla las operaciones realizadas.
* Registrar las cuentas bloqueadas en ``/var/log/caduca.log``. Por ejemplo:

  .. code-block:: text

    [2026-08-29 11:00:00] Usuario: tunombre_05 | contraseña sin cambiar: 125 días | CUENTA BLOQUEADA

  Para los usuarios que no pasen del límite se puede registrar, por ejemplo:

  .. code-block:: text

    [2026-08-29 11:00:00] Usuario: tunombre_12 | contraseña sin cambiar: 35 días | OK

.. admonition:: Ayuda para bloquear la cuenta
   :class: hint

   Usa la política de contraseñas (ppolicy) del directorio, la que se explica en :ref:`El overlay ppolicy`. El bloqueo se escribe en el atributo ``pwdAccountLockedTime`` de la cuenta, con un ``ldapmodify`` como este:

   .. code-block:: text

     dn: uid=tunombre_05,ou=usuarios,dc=ldap,dc=tunombre,dc=local
     changetype: modify
     replace: pwdAccountLockedTime
     pwdAccountLockedTime: 000001010000Z

   Y para levantarlo, borrando el atributo:

   .. code-block:: text

     delete: pwdAccountLockedTime

   Ojo: ``pwdAccountLockedTime`` es un atributo operacional, así que en un ``ldapsearch`` no sale si no se pide con ``"*" "+"``, y solo funciona si el overlay ppolicy está cargado en el servidor. Comprueba si lo está con:

   .. code-block:: bash

     ldapsearch -Y EXTERNAL -H ldapi:/// -b cn=config -LLL "(objectClass=olcPPolicyConfig)" dn

.. admonition:: Ayuda para cargar la política, si el servidor todavía no la tiene
   :class: hint

   Son los tres pasos de :ref:`El overlay ppolicy`, y hay que hacerlos como root en el propio servidor:

   #. **El módulo**, con ``ldapmodify -Y EXTERNAL -H ldapi:///``: un ``add: olcModuleLoad`` con ``olcModuleLoad: ppolicy`` sobre ``cn=module{0},cn=config``.
   #. **La política** ``cn=default,ou=policies,dc=ldap,dc=tunombre,dc=local``, que es una entrada normal del árbol (clases ``top``, ``device`` y ``pwdPolicy``), con ``ldapadd -x -D cn=admin,...``. Los atributos que importan aquí son ``pwdLockout: TRUE`` y ``pwdMaxFailure``.
   #. **El overlay** sobre la base de datos: ``dn: olcOverlay=ppolicy,olcDatabase={1}mdb,cn=config``, con ``olcPPolicyDefault`` apuntando a la política anterior y ``olcPPolicyUseLockout: TRUE``, con ``ldapadd -Y EXTERNAL -H ldapi:///``.

   Después comprueba que no has roto el acceso de los usuarios: ``getent passwd tunombre_01`` y un inicio de sesión normal.

.. admonition:: Ayuda para comprobar que la cuenta queda bloqueada
   :class: hint

   No vale ``su - usuario`` desde root, porque root no tiene que autenticarse y entra igual. Usa un *bind* contra el directorio, que es lo que mira la política:

   .. code-block:: text

     ldapwhoami -x -D "uid=tunombre_05,ou=usuarios,dc=ldap,dc=tunombre,dc=local" -w <contraseña>
     ldap_bind: Invalid credentials (49)

   O entra de verdad con la contraseña, por ssh, y comprueba que te la rechaza.

El script tiene que controlar situaciones incorrectas como:

* Ejecutarlo sin argumentos.
* Dar más argumentos de los necesarios, o repetir ``-N``.
* Dar un número negativo.
* Dar un valor que no sea numérico.
* No poder obtener la información de una cuenta.
* Intentar bloquear una cuenta que no existe.

Haz que cron ejecute el script todos los días y bloquee las cuentas cuya contraseña lleve más de 90 días sin cambiarse. Crea también otro script, **desbloquea.sh**, que desbloquee todas las cuentas.

.. admonition:: Ayuda para la demostración
   :class: hint

   Los usuarios del directorio se crearon todos el mismo día, así que todas las contraseñas tienen la misma antigüedad y con ``-N 90`` no se bloquearía ninguna. Para tener algo que ver, envejece unas cuantas contraseñas a mano cambiando su ``shadowLastChange``, que son los días transcurridos desde el 1/1/1970:

   .. code-block:: bash

     # Días de hoy; réstale los que quieras
     echo $(( $(date +%s) / 86400 ))

   .. code-block:: text

     dn: uid=tunombre_05,ou=usuarios,dc=ldap,dc=tunombre,dc=local
     changetype: modify
     replace: shadowLastChange
     shadowLastChange: 20582

   Con tres o cuatro cuentas envejecidas, otra con pocos días de margen y alguna a la que le borres el ``shadowLastChange``, se ven de una vez todos los estados de ``-list``. Acuérdate de dejarlas como estaban al terminar.

Los estados que puede mostrar ``-list`` son: **OK**, **AVISO** (le quedan pocos días), **CADUCADA** (pasó el límite pero aún no se ha bloqueado), **BLOQUEADA** y **SIN DATOS** (la cuenta no tiene ``shadowLastChange``, que es justo el caso de no poder obtener la información de una cuenta).

La demostración se hace con un número de días que permita ver claramente el funcionamiento. Sube el script **caduca.sh** y el **pantallazo**\ :sup:`4` de:

.. code-block:: bash

  # Pon aquí tu nombre, el mismo que usaste en el dominio LDAP
  X=tunombre
  ./caduca.sh -list
  # Cuentas bloqueadas en tu directorio
  ldapsearch -Y EXTERNAL -H ldapi:/// -LLL -b "dc=ldap,dc=$X,dc=local" "(pwdAccountLockedTime=*)" uid shadowLastChange pwdAccountLockedTime

En la salida del ``ldapsearch`` tienen que salir las cuentas que ha bloqueado **caduca.sh**, con tu nombre en su ``dn``.

.. admonition:: Importante: mostrar al profesor
   :class: important

   Al terminar el ejercicio, sube los pantallazos y después **enséñale al profesor** de una vez:

   #. **backup.sh**: una ejecución y los comandos del pantallazo\ :sup:`1`.
   #. El temporizador de **vigila.sh**: los comandos del pantallazo\ :sup:`3` y el aviso que ve root al iniciar sesión con el umbral bajado.
   #. **caduca.sh**: la demostración con los comandos del pantallazo\ :sup:`4`.

   **Sube primero los pantallazos y después enséñaselo al profesor. Aunque hayas subido los pantallazos, si no se lo enseñas al profesor, todo el ejercicio vale 0.**

.. raw:: html

   </details>

Administración remota con SSH y rsync
=====================================

Ejercicio: Administración remota con SSH
""""""""""""""""""""""""""""""""""""""""

.. raw:: html

   <details class="enunciado"><summary>Ver el enunciado</summary>

Se usan las máquinas virtuales de los ejercicios anteriores. La teoría está en :doc:`04_ssh` (sobre todo :ref:`Práctica: acceso sin contraseña con clave pública`) y en :ref:`rsync`.

**(1 punto) rsync_backup.sh**

Vamos a montar un servidor de copias de seguridad con rsync. Crea una máquina virtual nueva llamada **backup-tunombre**, que hará de servidor de copias. Configúrala para que se comunique por SSH con compute-0-0 y prepara un directorio para guardar las copias, ``/copias``.

Crea un script en bash llamado **rsync_backup.sh** que, ejecutado desde backup-tunombre, copie con rsync el ``/backup/`` de compute-0-0 en el servidor de copias. El script:

* Usará SSH con claves públicas, sin pedir contraseña.
* Conservará en el servidor la estructura y los permisos de los archivos.
* Registrará en ``/var/log/rsync_backup.log`` la fecha y hora de cada sincronización, el resultado y cualquier error.
* Comprobará que compute-0-0 está disponible antes de empezar y mostrará un mensaje apropiado si no puede conectar.

Configura cron para que el script se ejecute solo y la sincronización se haga periódicamente.

Sube **rsync_backup.sh**, la configuración de SSH que haga falta y la de cron.

**(1 punto) Administración masiva**

* Escribe **ejecuta_en_todos.sh**: recibe un comando como argumento y lo ejecuta desde compute-0-0 por SSH en todos los nodos de ``nodos.txt``, mostrando la salida precedida del nombre del nodo y guardando un log por nodo.
* Escribe **inventario.sh**: recoge de cada nodo el hostname, la IP, el kernel, el uso de disco y la memoria, y genera ``inventario_tunombre.csv`` (una fila por nodo, con AWK).

Sube los dos scripts y el CSV.

**(1 punto) instala_en_todos.sh**

Vamos a instalar software en todo el clúster de una vez. Escribe un script en bash llamado **instala_en_todos.sh** que, ejecutado desde compute-0-0 y como root, instale con apt los paquetes que se le pasen como argumento en todos los nodos de ``nodos.txt``. El script tiene que:

* Aceptar uno o varios paquetes:

  .. code-block:: bash

    ./instala_en_todos.sh htop
    ./instala_en_todos.sh htop tree

* Guardar un log por nodo con la salida de apt, la orden que se ejecutó y su código de salida, por ejemplo en ``/var/log/instala/<nodo>.log``.
* Mostrar en pantalla una línea por nodo con el resultado y, al final, un resumen: en cuántos nodos se ha instalado, en cuántos ya estaba y en cuántos ha dado error.
* No hacer nada si el paquete ya está instalado en ese nodo: el script se tiene que poder ejecutar dos veces seguidas sin que la segunda cambie nada.
* Comprobar al terminar qué versión ha quedado instalada en cada nodo, y tener una opción para consultarlo sin instalar nada:

  .. code-block:: bash

    ./instala_en_todos.sh -estado htop

* Tener también una opción para desinstalar:

  .. code-block:: bash

    ./instala_en_todos.sh -quita tree

* Controlar los errores, distinguiendo unos de otros:

  * Un paquete que no existe en los repositorios.
  * Un nodo apagado o que no responde: se anota el error y se sigue con los demás nodos.
  * Un nodo donde apt está ocupado (el candado de dpkg).
  * Un nodo que no llega a los repositorios.

Sube el script.

.. admonition:: Importante: mostrar al profesor
   :class: important

   Sube el **pantallazo** de estos comandos, con las dos terminales a la vista, y después **enséñale al profesor** el funcionamiento de los tres apartados.

   En **backup-tunombre**:

   .. code-block:: bash

     # SSH sin contraseña: tiene que entrar sin preguntar nada
     ssh root@compute-0-0 hostname
     # Lo que hay ahora en el servidor de copias
     ls -l /copias | tail -3

   En **compute-0-0**, una copia nueva:

   .. code-block:: bash

     ./backup.sh
     ls -l /backup | tail -3

   Otra vez en **backup-tunombre**, la copia nueva tiene que aparecer:

   .. code-block:: bash

     ./rsync_backup.sh
     ls -l /copias | tail -3
     tail -3 /var/log/rsync_backup.log
     crontab -l

   En **compute-0-0**, la administración masiva y la instalación:

   .. code-block:: bash

     ./ejecuta_en_todos.sh "uptime"
     cat inventario_tunombre.csv
     ./instala_en_todos.sh htop
     # La segunda vez no tiene que repetir el trabajo
     ./instala_en_todos.sh htop
     ./instala_en_todos.sh -estado htop
     tail /var/log/instala/compute-0-1.log
     # Apaga compute-0-3: tiene que anotar el error y seguir con los demás
     ./instala_en_todos.sh tree

   **Sube primero los pantallazos y después enséñaselo al profesor. Aunque hayas subido los pantallazos, si no se lo enseñas al profesor, todo el ejercicio vale 0.**

.. raw:: html

   </details>

Servidor de impresión
=====================

Ejercicio: Servidor de impresión CUPS
"""""""""""""""""""""""""""""""""""""

.. raw:: html

   <details class="enunciado"><summary>Ver el enunciado</summary>

**compute-0-0** hace de servidor de impresión, y **compute-0-1**, **compute-0-2** y **compute-0-3** de clientes, por la red interna. Todo se hace como root. La teoría está en :doc:`05_cups`.

Hacen falta las claves SSH del :ref:`Ejercicio: LDAP, NFS y Slurm`, para configurar los nodos desde compute-0-0, y los usuarios del directorio del :ref:`Ejercicio: Servicio de directorio LDAP`, que se usan en la demostración. En el enunciado, **tuapellido** es tu apellido y **tunombre** tu nombre.

**(1 punto) El servidor de impresión y los clientes**

Instala y configura CUPS en compute-0-0 y crea con ``lpadmin`` una impresora virtual PDF llamada **pdf-tuapellido**, configurada como impresora predeterminada.

Configura CUPS para que la impresora se pueda usar desde compute-0-1, compute-0-2 y compute-0-3 por la red interna, configura los tres nodos como clientes de impresión y comprueba que pueden usar la impresora compartida del servidor.

Haz una prueba de impresión desde uno de los nodos clientes:

.. code-block:: bash

  echo "hola tunombre" | lp

Y comprueba en compute-0-0 que el trabajo ha llegado y que se ha generado el PDF:

.. code-block:: bash

  lpstat -W completed -o
  ls /var/spool/cups-pdf

Sube el **pantallazo**\ :sup:`1` con la configuración de la impresora y esta primera impresión.

**(1 punto) gestiona_cola.sh**

Crea en compute-0-0 un script llamado **gestiona_cola.sh** que administre la cola de impresión con estas cuatro opciones:

.. code-block:: text

  ./gestiona_cola.sh -l        lista los trabajos de la cola, con lpstat
  ./gestiona_cola.sh -c <id>   cancela el trabajo indicado, con cancel
  ./gestiona_cola.sh -p        pausa (deshabilita) la impresora, con cupsdisable
  ./gestiona_cola.sh -r        reanuda (habilita) la impresora, con cupsenable

El script comprobará los argumentos y mostrará mensajes de error apropiados. Como mínimo controlará:

* Ejecutarlo sin ninguna opción, o con una opción que no existe.
* ``-c`` sin identificador de trabajo.
* Un identificador que no está en la cola.
* Que no exista la impresora, o que CUPS no esté funcionando.

**(1 punto) informe_impresion.sh**

Crea un script llamado **informe_impresion.sh** que analice con AWK el registro ``/var/log/cups/page_log`` y genere un informe con, como mínimo, para cada usuario:

* Nombre del usuario.
* Número de trabajos de impresión.
* Número total de páginas impresas.

El procesamiento de la información tiene que hacerse con ``awk``.

Sube **gestiona_cola.sh** e **informe_impresion.sh**.

.. admonition:: Importante: mostrar al profesor
   :class: important

   Sube los pantallazos que se piden al final y después **enséñale al profesor** el funcionamiento completo siguiendo este orden:

   #. Desde compute-0-0, pon la impresora en pausa:

      .. code-block:: bash

        ./gestiona_cola.sh -p

   #. Desde los tres nodos clientes, lanza trabajos de impresión:

      .. code-block:: bash

        echo "Trabajo 1 desde compute-0-1" | lp
        echo "Trabajo 2 desde compute-0-2" | lp
        echo "Trabajo 3 desde compute-0-3" | lp

      y al menos dos más como usuarios del directorio, para que el informe tenga varios usuarios:

      .. code-block:: bash

        runuser -u tunombre_01 -- bash -lc 'echo "Trabajo de tunombre_01" | lp'

   #. Desde compute-0-0, comprueba que los trabajos siguen en la cola, cancela uno con su identificador y vuelve a consultar la cola para ver que ha desaparecido:

      .. code-block:: bash

        ./gestiona_cola.sh -l
        ./gestiona_cola.sh -c <id>
        ./gestiona_cola.sh -l

   #. Reanuda la impresora y comprueba que los trabajos pendientes se procesan: la cola se vacía y los PDF aparecen en ``/var/spool/cups-pdf``, todos menos el del trabajo cancelado:

      .. code-block:: bash

        ./gestiona_cola.sh -r
        ./gestiona_cola.sh -l
        ls /var/spool/cups-pdf

   #. Genera el informe:

      .. code-block:: bash

        ./informe_impresion.sh

   Sube el **pantallazo**\ :sup:`2` de la gestión de la cola (la cola con todo esperando, el trabajo cancelado y la cola después de reanudar) y el **pantallazo**\ :sup:`3` del informe.

   **Sube primero los pantallazos y después enséñaselo al profesor. Aunque hayas subido los pantallazos, si no se lo enseñas al profesor, todo el ejercicio vale 0.**

.. raw:: html

   </details>

Gestión automatizada con Ansible
================================

Ejercicio: Despliegue del clúster con Ansible
"""""""""""""""""""""""""""""""""""""""""""""

.. raw:: html

   <details class="enunciado"><summary>Ver el enunciado</summary>

Vamos a desplegar con Ansible todo el clúster del :ref:`Ejercicio: LDAP, NFS y Slurm`, usando un **rol creado por ti** y publicado en tu repositorio de GitHub. La teoría está en :doc:`12_ansible`, sobre todo en :ref:`Creación de un rol` y en el caso práctico del final, que instala un rol desde Ansible Galaxy.

Parte de las cuatro máquinas del :ref:`Caso práctico: clúster Ubuntu Server con NAT y red interna`, **sin nada instalado**: sin LDAP, NFS, autofs, Slurm ni Environment Modules. Son las del grupo **maquinas limpias** que clonaste en el :ref:`Ejercicio: Servicio de directorio LDAP`.

Todo lo que sigue se despliega con Ansible, con compute-0-0 como servidor y compute-0-1, compute-0-2 y compute-0-3 como clientes:

**(1 punto) LDAP**

compute-0-0 es servidor y cliente LDAP, y los tres nodos son clientes LDAP.

**(1 punto) NFS y autofs**

compute-0-0 exporta por NFS los home de los usuarios, y los tres nodos los montan con autofs.

**(1 punto) Slurm**

Slurm instalado y configurado en compute-0-0, con los tres nodos integrados en las colas.

**(1 punto) Environment Modules**

Environment Modules instalado en el clúster.

**(1 punto) GitHub y Ansible Galaxy**

* Sube el rol a tu repositorio de **GitHub**.
* Indéxalo en `Ansible Galaxy <https://galaxy.ansible.com/>`_, para poder instalarlo después con ``ansible-galaxy role install``.

.. admonition:: Importante: mostrar al profesor
   :class: important

   Sube los pantallazos y después **enséñale al profesor** el despliegue completo sobre cuatro máquinas limpias, sin LDAP, NFS, autofs, Slurm ni Environment Modules, instalando el rol desde Ansible Galaxy.

   **Sube primero los pantallazos y después enséñaselo al profesor. Aunque hayas subido los pantallazos, si no se lo enseñas al profesor, todo el ejercicio vale 0.**

.. raw:: html

   </details>

.. raw:: html

   <style>
   details.enunciado{border:1px solid #ddd;border-radius:6px;margin:0 0 1em;padding:.3em 1em}
   details.enunciado>summary{cursor:pointer;padding:.2em 0;color:#666}
   details.enunciado[open]>summary{border-bottom:1px solid #ddd;margin-bottom:.8em}
   </style>

