***************
Shell Scripting
***************

Dar permisos de ejecución a un script:

.. code-block:: bash

 $ cat script.sh 
 #!/bin/bash
 nombre=$(whoami)
 echo hola ${nombre}

 $ chmod +x script.sh
 
 $ ./script.sh 
 hola dani


Entrada de datos
****************

* Argumentos de entrada

  .. code-block:: bash
  
   $ cat args.sh
   #!/bin/bash
   X=$1
   Y=$2
   Z=$3
   echo X=$X Y=$Y Z=$Z
   echo "En total hay $# argumentos : $@"
   
   $ ./args.sh uno dos tres
   X=uno Y=dos Z=tres
   En total hay 3 argumentos : uno dos tres
   

* **shift** desplaza los argumentos el número de veces que aparezca

  .. code-block:: bash
  
   $ cat args.sh
   #!/bin/bash
   shift
   X=$1
   Y=$2
   Z=$3
   echo X=$X Y=$Y Z=$Z
   echo "En total hay $# argumentos : $@"
   
   $ ./args.sh uno dos tres
   X=dos Y=tres Z=
   En total hay 2 argumentos : dos tres
   
   $ cat args.sh
   #!/bin/bash
   shift
   shift
   X=$1
   Y=$2
   Z=$3
   echo X=$X Y=$Y Z=$Z
   echo "En total hay $# argumentos : $@"
   
   $ ./args.sh uno dos tres
   X=tres Y= Z=
   En total hay 1 argumentos : tres

* En el caso de que queramos que se tome un argumento por defecto:

  .. code-block:: bash
  
   $ cat args.sh
   #!/bin/bash
   X=${1:-hola}
   Y=${2:-33}
   Z=${3:-$(whoami)}
   echo X=$X Y=$Y Z=$Z
   echo "En total hay $# argumentos : $@"
   
   $ ./args.sh uno dos tres
   X=uno Y=dos Z=tres
   En total hay 3 argumentos : uno dos tres
   
   $ ./args.sh
   X=hola Y=33 Z=dani
   En total hay 0 argumentos :

* En el caso de que queramos que el programa se pare a preguntar por el valor de una variable utilizaremos **read**

  .. code-block:: bash
  
   $ cat args.sh
   #!/bin/bash
   echo "Hola, ¿Cómo te llamas?"
   read X
   echo Hola $X
   
   $ ./args.sh
   Hola, ¿Cómo te llamas?
   dani
   Hola dani

  Con la opción **-p** la pregunta se escribe en la misma orden y se responde en la misma línea:

  .. code-block:: bash

   $ cat args.sh
   #!/bin/bash
   read -p "¿Cómo te llamas? " X
   echo Hola $X

   $ ./args.sh
   ¿Cómo te llamas? dani
   Hola dani

* Mostrar datos con formato: **printf**

  Funciona como ``echo``, pero podemos elegir el formato: ``%s`` es un texto y ``%d`` un número entero. No salta de línea solo, hay que poner ``\n``:

  .. code-block:: bash

   $ printf "pc-%02d\n" 7            # número con 2 cifras, rellena con ceros
   pc-07

   $ printf "%-10s %5s\n" pc-01 8    # columnas: 10 a la izquierda, 5 a la derecha
   pc-01          8

* Archivos temporales con **$$**

  ``$$`` es el PID del script. Si lo ponemos en el nombre de un archivo temporal, dos ejecuciones a la vez no usan el mismo archivo:

  .. code-block:: bash

   $ cat temporal.sh
   #!/bin/bash
   tmp=/tmp/lista.$$
   ls /etc > $tmp
   echo "He guardado $(wc -l < $tmp) nombres en $tmp"
   rm $tmp

   $ ./temporal.sh
   He guardado 246 nombres en /tmp/lista.1472681

Bucles y condicionales
**********************

* Sintaxis básica de **for**

  .. code-block:: bash

   for variable in elemento1 elemento2 elemento3
   do
      # Código a ejecutar para cada elemento de la lista
   done

   for ((inicio; condición; incremento))
   do
      # Código a ejecutar mientras la condición sea verdadera
   done

* Estructura básica de **if**, **elif**, **else**

  .. code-block:: bash

   if [ condición1 ]
   then
      # Código a ejecutar si condición1 es verdadera
   elif [ condición2 ]; then
      # Código a ejecutar si condición2 es verdadera y condición1 es falsa
   else
      # Código a ejecutar si ninguna de las condiciones anteriores es verdadera
   fi

* Sintaxis básica de **case**

  .. code-block:: bash

   case $variable in
      patrón1)
        # Código a ejecutar si $variable coincide con patrón1
        ;;
      patrón2)
        # Código a ejecutar si $variable coincide con patrón2
        ;;
      *)
        # Código a ejecutar si no coincide con ninguno de los patrones anteriores
        ;; 
   esac

  Los patrones usan los mismos comodines que los nombres de archivo:

  .. code-block:: bash

   hola)       # coincide exactamente con hola
   a|b)        # | separa alternativas: coincide con a o con b
   *)          # * cualquier cadena, se usa al final como opción por defecto
   ?)          # ? un único carácter cualquiera
   [1-9])      # [ ] un carácter del rango: 1, 2, ... 9
   [sS]*)      # empieza por s o S: si, Si, sí, S ...
   *.txt)      # termina en .txt
   ""|--help)  # cadena vacía (sin argumento) o --help

  Los patrones se comprueban en orden y solo se ejecuta el primero que coincide, por eso ``*)`` va el último.

  .. code-block:: bash

   case $1 in
      ""|--help)
        echo "Uso: $0 <número del 1 al 10>"
        ;;
      [1-9]|10)
        echo "$1 es un número del 1 al 10"
        ;;
      *)
        echo "$1 no es un número del 1 al 10"
        ;;
   esac

* Menús con **select**

  ``select`` muestra una lista numerada de opciones, pregunta cuál queremos y guarda la opción escogida en una variable. El mensaje con el que pregunta se guarda en la variable ``PS3``: es una variable especial de bash, como ``PATH`` o ``HOME``, así que tiene que llamarse exactamente así (si guardamos el mensaje en otra variable, por ejemplo ``X``, ``select`` no la usa). Si no definimos ``PS3``, ``select`` pregunta con el mensaje por defecto, ``#?``. Igual que un bucle, se repite hasta que se ejecuta ``break``, así que se suele combinar con ``case``:

  .. code-block:: bash

   PS3="Elige un color: "
   select color in rojo verde azul salir
   do
     case $color in
       rojo)
         echo "Has elegido el rojo"
         ;;
       verde)
         echo "Has elegido el verde"
         ;;
       azul)
         echo "Has elegido el azul"
         ;;
       salir)
         break
         ;;
       *)
         echo "Opción no válida"
         ;;
     esac
   done

  Al ejecutarlo:

  .. code-block:: bash

   1) rojo
   2) verde
   3) azul
   4) salir
   Elige un color: 2
   Has elegido el verde
   Elige un color: 7
   Opción no válida
   Elige un color: 4

  Si se escribe un número que no está en la lista, la variable queda vacía y se ejecuta la opción ``*)``. Si se pulsa Intro sin escribir nada, ``select`` vuelve a mostrar el menú.

* Juntar expresiones **and** y **or**

  .. code-block:: bash

   for i in a b c
   do
     for j in a b c
     do
       if [ $i == $j ] && [ $j == "a" ]    
       then
         echo $i $j ',i j son iguales y j = a'
       fi
       if [ $i == $j ] || [ $j == "a" ]    
       then
         echo $i $j ',i j son iguales o j = a'
       fi
     done
   done
   a a ,i j son iguales y j = a
   a a ,i j son iguales o j = a
   b a ,i j son iguales o j = a
   b b ,i j son iguales o j = a
   c a ,i j son iguales o j = a
   c c ,i j son iguales o j = a

* Bucles 

  .. code-block:: bash
   
   $ cat for.sh
   #!/bin/bash
   for ((i=0;i<6;i++))
   do
     echo $i
   done
   
   $ ./for.sh
   0
   1
   2
   3
   4
   5
   
* Bucles y condicionales

  .. code-block:: bash
  
   $ cat for.sh
   #!/bin/bash
   for ((i=1;i<6;i++))
   do
     X=3
     if [ $i -gt $X ]
     then
       echo $i es mayor que $X
     else
       echo $i es menor o igual que $X
     fi
   done
   
   $ ./for.sh
   1 es menor o igual que 3
   2 es menor o igual que 3
   3 es menor o igual que 3
   4 es mayor que 3
   5 es mayor que 3
   
  Podríamos sustituir la linea  if [ $i -gt $X ] por :
  
  .. code-block:: bash

   if [[ $i -gt $X ]]
   if test $i -gt $X
    
* Evaluación de condiciones numéricas
  
  .. code-block:: bash
   
   if test $i -gt $X # -gt greater than
   if test $i -ge $X # -ge greater or equal than
   if test $i -lt $X # -lt less than
   if test $i -eq $X # -eq equal than
   if test $i -ne $X # -ne not equal than

* Comparación de cadenas

  .. code-block:: bash

   $ grep '/bin/bash' file.dat | grep -v root
   
   dani:x:1001:1000:dani,,,:/home/dani:/bin/bash
   ramon:x:1002:1000:ramon,,,:/home/ramon:/bin/bash
   pablo:x:1003:1000:pablo,,,:/home/pablo:/bin/bash
   alvaro:x:1004:1000:alvaro,,,:/home/alvaro:/bin/bash
   cris:x:1005:1000:cris,,,:/home/cris:/bin/bash
   ana:x:1006:1000:ana,,,:/home/ana:/bin/bash
   elvira:x:1007:1000:elvira,,,:/home/elvira:/bin/bash
   
   $ cat for2.sh
   #!/bin/bash
   for i in $(grep '/bin/bash' file.dat | grep -v root|cut -d':' -f1)
   do
     echo $i
   done
   
   $ ./for2.sh
   dani
   ramon
   pablo
   alvaro
   cris
   ana
   elvira

   $ cat for2.sh
   #!/bin/bash
   for i in $(grep '/bin/bash' file.dat | grep -v root|cut -d':' -f1)
   do
     if test $i == "dani"
     then
       echo $i encontrado
     fi
   done

    $ ./for2.sh
    dani encontrado

  Podríamos sustituir la linea if test $i == "dani" por:
  
  .. code-block:: bash
   
   if [ $i == "dani" ]
   if [[ $i == "dani" ]]
   
* Evaluación de condiciones con cadenas de caracteres:

  .. code-block:: bash
  
   Str1 == Str2 # Returns true if the strings are equal
   Str1 != Str2 # Returns true if the strings are not equal
   -n Str1      # Returns true if the string is not null
   -z Str1      # Returns true if the string is null

   #Ejemplo:
   cadena="Hola"
   if [ -n "$cadena" ]     #no olvidar ""
   then  
     echo "La cadena no está vacía"
   else
     echo "La cadena está vacía"
   fi
   La cadena no está vacía


* Comprobar si un texto cumple una expresión regular con **=~**

  Solo funciona con los corchetes dobles ``[[ ]]`` y la expresión regular va sin comillas:

  .. code-block:: bash

   $ cat numero.sh
   #!/bin/bash
   read -p "Dime un número: " num
   if [[ "$num" =~ ^[0-9]+$ ]]     # de principio (^) a fin ($), solo cifras
   then
     echo "$num es un número"
   else
     echo "$num no es un número"
   fi

   $ ./numero.sh
   Dime un número: 25
   25 es un número

   $ ./numero.sh
   Dime un número: 2a
   2a no es un número

* Otras forma de hacer bucles

  .. code-block:: bash
  
   for i in a b c
   do
     echo $i
   done
   a
   b
   c
   
   i=0
   while [ $i -lt 4 ]
   do
     i=$(($i+1))
   echo $i
   done
   1
   2
   3
   4
   
   #seguirá hasta que el archivo file.dat sea creado
   while ! test -e file.dat
   do
     sleep 1s
     date
   done

* Salir de un bucle con **break** o del script con **exit**

  ``break`` sale del bucle en el que está (``for``, ``while``, ``until`` o ``select``) y el script sigue por la línea que hay después del ``done``. ``exit`` termina el script entero en ese momento, aunque esté dentro de un bucle:

  .. code-block:: bash

   $ cat break.sh
   #!/bin/bash
   for i in 1 2 3 4 5
   do
     if [ $i -eq 3 ]
     then
       break
     fi
     echo $i
   done
   echo "Fin del bucle"

   $ ./break.sh
   1
   2
   Fin del bucle

  Si cambiamos ``break`` por ``exit``, el script termina al llegar al 3 y no se muestra ``Fin del bucle``:

  .. code-block:: bash

   $ ./exit.sh
   1
   2

  Con bucles anidados, ``break 2`` sale de los dos bucles a la vez. Y aunque ``break`` esté escrito dentro de un ``case`` (como en el menú con ``select``), sale del bucle, porque el ``case`` no es un bucle: cada opción del ``case`` termina con ``;;``.

* Saltar a la siguiente vuelta con **continue**

  ``continue`` no sale del bucle: deja la vuelta actual a medias y pasa a la siguiente. Si en ``break.sh`` cambiamos ``break`` por ``continue``, solo se salta el 3:

  .. code-block:: bash

   $ ./continue.sh
   1
   2
   4
   5
   Fin del bucle

* Leer un archivo línea a línea con **while read**

  En cada vuelta ``read`` lee una línea del archivo que ponemos después del ``done`` y guarda cada campo en una variable. ``IFS`` es el carácter que separa los campos, y ``-r`` hace que las barras invertidas se lean tal cual:

  .. code-block:: bash

   $ cat equipos.csv
   nombre,ip,ram
   pc-01,192.168.1.10,8
   pc-02,192.168.1.11,16

   $ cat equipos.sh
   #!/bin/bash
   while IFS=',' read -r nombre ip ram
   do
     if [[ $nombre == "nombre" ]]; then continue; fi   # saltamos la cabecera
     echo "$nombre tiene la IP $ip y $ram GB"
   done < equipos.csv

   $ ./equipos.sh
   pc-01 tiene la IP 192.168.1.10 y 8 GB
   pc-02 tiene la IP 192.168.1.11 y 16 GB

Propiedades de archivos y carpetas
**********************************

.. code-block:: bash

 $ cat file.sh
 #!/bin/bash
 archivo=$1

 if test -e $archivo #True si existe
 then
   if test -d $archivo
   then
     echo "La carpeta $archivo existe"
   fi
   if test -f $archivo
   then
     echo "El archivo $archivo existe" 
   fi
   if test -r $archivo
   then
     echo "tiene permisos de lectura"
   fi
   if test -w $archivo
   then
     echo "tiene permisos de escritura"
   fi
   if test -x $archivo
   then
     echo "tiene permisos de ejecución"
   fi
 else
   echo $archivo" no existe "
 fi
  
 $ echo hola > hola.dat
 $ chmod +rwx hola.dat    
 $ ./file.sh hola.dat
 El archivo hola.dat existe
 tiene permisos de lectura
 tiene permisos de escritura
 tiene permisos de ejecución
  
 $ mkdir dir
 $ chmod +rw dir
 $ chmod -x dir
 $ ./file.sh dir
 La carpeta dir/ existe
 tiene permisos de lectura
 tiene permisos de escritura
 


Funciones
*********

.. code-block:: bash

 function Suma(){
 a=$1
 b=$2
 c=$((a+b))
 echo $c
 }

 $ Suma 1 2
 3

Una función recibe los argumentos igual que un script: ``$1``, ``$2``, ``$#`` ... Se puede escribir ``function Suma(){`` o solo ``Suma(){``.

* Guardar el resultado en una variable con **$( )**

  .. code-block:: bash

   $ cat suma.sh
   #!/bin/bash
   function Suma(){
     echo $(($1+$2))
   }

   total=$(Suma 3 4)
   echo "El total es $total"

   $ ./suma.sh
   El total es 7

* Variables que solo existen dentro de la función con **local**

  .. code-block:: bash

   $ cat local.sh
   #!/bin/bash
   function Saludo(){
     local nombre="Ana"
     echo "Dentro: $nombre"
   }

   nombre="Luis"
   Saludo
   echo "Fuera: $nombre"

   $ ./local.sh
   Dentro: Ana
   Fuera: Luis

  Si quitamos ``local``, la función cambia la variable del script y la última línea muestra ``Fuera: Ana``.

* Funciones que responden sí o no con **return**

  ``return 0`` es sí y ``return 1`` es no. Se usan directamente en un ``if``:

  .. code-block:: bash

   $ cat par.sh
   #!/bin/bash
   function EsPar(){
     if [ $(($1%2)) -eq 0 ]
     then
       return 0     # sí
     else
       return 1     # no
     fi
   }

   for i in 1 2 3 4
   do
     if EsPar $i
     then
       echo "$i es par"
     else
       echo "$i es impar"
     fi
   done

   $ ./par.sh
   1 es impar
   2 es par
   3 es impar
   4 es par

  ``return`` no sirve para devolver un resultado como 7: para eso se usa ``echo`` dentro de la función y se recoge con ``$( )``, como en ``suma.sh``.


Opciones con getopts
********************

``getopts`` lee las opciones de un script, como ``-u usuario -g grupo``, en cualquier orden. En ``"u:g:h"`` van las letras permitidas: las que llevan ``:`` detrás necesitan un valor, que se guarda en ``$OPTARG``.

.. code-block:: bash

 $ cat opciones.sh
 #!/bin/bash
 grupo=alumnos     # valor por defecto

 while getopts "u:g:h" opcion
 do
   case $opcion in
     u) usuario=$OPTARG ;;
     g) grupo=$OPTARG ;;
     h) echo "Uso: $0 -u usuario [-g grupo]"; exit 0 ;;
     *) exit 1 ;;     # opción que no existe
   esac
 done

 echo "Usuario: $usuario, grupo: $grupo"

 $ ./opciones.sh -g profes -u luis
 Usuario: luis, grupo: profes

 $ ./opciones.sh -u ana
 Usuario: ana, grupo: alumnos

 $ ./opciones.sh -x
 ./opciones.sh: illegal option -- x

Limpiar al terminar con trap
****************************

``trap 'orden' EXIT`` ejecuta la orden cuando termina el script, aunque se corte con Ctrl+C. Se usa sobre todo para borrar los archivos temporales:

.. code-block:: bash

 $ cat trap.sh
 #!/bin/bash
 tmp=/tmp/lista.$$
 trap 'rm -f $tmp; echo "Borrado $tmp"' EXIT

 ls /etc > $tmp
 echo "Trabajando con $tmp ..."
 sleep 30

 $ ./trap.sh
 Trabajando con /tmp/lista.1489536 ...
 ^C
 Borrado /tmp/lista.1489536

Con ``kill -9`` no funciona, porque esa señal termina el script sin dejarle hacer nada más.

Arrays
******

.. code-block:: bash

  $ palabra=("PYTHON" "LINUX" "BASH" "GITHUB" "DOCKER")
  
  $ echo ${palabra[0]}
  PYTHON
  
  $ echo ${palabra[1]}
  LINUX
  
  $ longitud=${#palabra[@]}
  $ echo $longitud 
  5
  
  $ for((i=0;i<$longitud;i++)) 
  > do 
  > echo palabra[$i]=${palabra[$i]}
  > done
    
  palabra[0]=PYTHON
  palabra[1]=LINUX
  palabra[2]=BASH
  palabra[3]=GITHUB
  palabra[4]=DOCKER

  $ for i in ${palabra[@]}
  > do
  > echo $i
  > done
  PYTHON
  LINUX
  BASH
  GITHUB
  DOCKER


.. code-block:: bash
 
 $ A[0]=1
 $ echo ${A[0]}
 1
 
 $ echo ${A[1]}
 
 $ for i in 1 2 3 4
 > do
 > A[$i]=$i
 > done
 
 $ for i in 1 2 3 4
 > do
 > echo ${A[$i]}
 > done
 1
 2
 3
 4
 
 $ echo $((${A[1]}+${A[2]}))
 3


Escritura de archivos
*********************

.. code-block:: bash

 $ tunombre=dani
 $ cat << EOF > new_file.dat
 Mi nombre es $tunombre
 hoy es $(date)
 EOF
 
 $ cat new_file.dat
 Mi nombre es dani
 hoy es mié 12 oct 2022 16:37:57 CEST
   
Podemos hacer lo mismo:
  
.. code-block:: bash
  
 $ echo "Mi nombre es $tunombre
 hoy es $(date)" >> new_file.dat
 
AWK
***

**awk** es una herramienta de procesamiento de texto y manipulación de datos,  la estructura básica es ``awk 'patrón { acción }' archivo``.

Variables especiales de awk:

* **$0**: Toda la línea actual.
* **$1, $2, ..., $n**: Campos (columnas) de la línea.
* **NR**: Número de línea actual.
* **NF**: Número de campos en la línea actual.
* **FS**: Delimitador de campos (por defecto es espacio).
* **OFS**: Delimitador de salida (por defecto es espacio).

Vemos a continuación ejemplos

.. code-block:: bash
  
 $ cat datos.dat 
 maria    8.9   54.2
 pedro    15.2  20.2 
 ana      7.6   5.6 
 carlos   20.3  8.9
 elena    10.8  43.2
 sergio   3.4   4.4
 laura    6.7   5.5
 david    9.2   6.6

 $ awk '{ print $1 }' datos.dat 
 maria
 pedro
 ana
 carlos
 elena
 sergio
 laura
 david

 $ awk '{ print $1,$3 }' datos.dat 
 maria 54.2
 pedro 20.2
 ana 5.6
 carlos 8.9
 elena 43.2
 sergio 4.4
 laura 5.5
 david 6.6

 #sumar los valores de la columna 3
 $ awk '{ suma += $3 } END { print suma }' datos.dat 
 148.6

 #Calcular promedio
 $ awk '{ suma += $3 } END { print suma/NR }' datos.dat
 18.575

 #contar el número de líneas
 $ awk 'END { print NR }' datos.dat 
 8

 #imprimir lineas con un número específico de campos
 $ awk 'NF == 3 { print }' datos.dat 
 maria    8.9   54.2
 pedro    15.2  20.2 
 ana      7.6   5.6 
 carlos   20.3  8.9
 elena    10.8  43.2
 sergio   3.4   4.4
 laura    6.7   5.5
 david    9.2   6.6

 $ awk 'NF == 2 { print }' datos.dat 

 #agregar texto adicional a la salida
 $ awk '{print "Linea:", $0 }' datos.dat
 Linea: maria    8.9   54.2
 Linea: pedro    15.2  20.2 
 Linea: ana      7.6   5.6 
 Linea: carlos   20.3  8.9
 Linea: elena    10.8  43.2
 Linea: sergio   3.4   4.4
 Linea: laura    6.7   5.5
 Linea: david    9.2   6.6

 #usar condiciones
 $ awk '$2 > 10 { print }' datos.dat
 pedro    15.2  20.2 
 carlos   20.3  8.9
 elena    10.8  43.2

 $ awk '$2 > 10 && $3 > 10 { print }' datos.dat
 pedro    15.2  20.2 
 elena    10.8  43.2

 $ awk '$2 > 10 || $3 > 10 { print }' datos.dat 
 maria    8.9   54.2
 pedro    15.2  20.2 
 carlos   20.3  8.9
 elena    10.8  43.2

 #sumar columnas
 $ awk '{ print $2 + $3 }' datos.dat 
 63.1
 35.4
 13.2
 29.2
 54
 7.8
 12.2
 15.8

 $ awk '{suma=$2+$3 ;  print $1, $2, $3, suma }' datos.dat
 maria 8.9 54.2 63.1
 pedro 15.2 20.2 35.4
 ana 7.6 5.6 13.2
 carlos 20.3 8.9 29.2
 elena 10.8 43.2 54
 sergio 3.4 4.4 7.8
 laura 6.7 5.5 12.2
 david 9.2 6.6 15.8

 #sumar la filas y mostrar solo al final el total
 $ awk '{suma +=$2+$3} END {print "Total:",suma }' datos.dat 
 Total: 230.7

 #mostrar las columnas 1, 3 y 4 de /etc/passwd separadas por - 
 $ cat /etc/passwd | awk 'BEGIN{FS=":";OFS=" - "} {print $1,$3,$4}'
 

