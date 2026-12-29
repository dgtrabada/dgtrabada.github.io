*****************************
Ejercicios comandos básicos
*****************************

Ejercicio 1: árbol de directorios
=================================

Haz el siguiente esquema de directorios; donde pone **tuNombre** haz que aparezca una carpeta con tu nombre:

.. image:: imagenes/cb_ej01_esquema.png

Si hacemos ``tree H`` obtenemos:

.. image:: imagenes/cb_ej01_tree.png

Cuando termines sube un **pantallazo** del comando ``tree H``.

Ejercicio 2: link simbólico
===========================

Crea un link simbólico dentro de **O** hasta la carpeta con **tuNombre**; tiene que aparecer como se ve en la imagen:

.. image:: imagenes/cb_ej02_link.jpg

Cuando termines sube un **pantallazo** del comando ``tree H``.

Ejercicio 3: mover carpetas con mv
==================================

Utilizando el comando ``mv`` cambia el orden de las carpetas para que aparezca la siguiente estructura cuando ejecutamos el comando ``tree H``:

.. image:: imagenes/cb_ej03_mv.jpg

Cuando termines sube un **pantallazo** del comando ``tree H``.

Ejercicio 4: caminos a ROMA
===========================

Utiliza la línea de comandos y ejecuta los siguientes comandos:

.. code-block:: bash

   mkdir camino
   cd camino
   mkdir camino1 camino2
   cd camino1
   mkdir ROMA
   cd ../camino2/
   mkdir camino3 camino4
   cd camino3
   mkdir camino5 camino6
   cd camino5
   ln -s ../../../camino1/
   cd ../camino6/
   ln -s ../camino5/

No todos los caminos nos llevan a **ROMA**, ¿cuál o cuáles no nos llevan...?

Ejercicio 5: copiar y comparar carpetas
=======================================

* Crea la carpeta **a1**.
* Dentro de **a1** tenemos dos carpetas **b** y **c**.
* Dentro de **b** la carpeta **d**.
* Copia la carpeta **a1** a **a2**.
* Cambia la carpeta **d** de la carpeta **a2**, que está dentro de **b**, a **c**, es decir:

.. code-block:: bash

   $ tree a1/
   a1/
   |-- b -- d
   `-- c
   $ tree a2/
   a2/
   |-- b
   `-- c -- d

Escribe un comando que obtenga la diferencia entre estas dos carpetas y sube un **pantallazo** utilizándolo.

Ejercicio 6: comando find
=========================

Comando ``find``. Crea el siguiente árbol de carpetas:

.. image:: imagenes/cb_ej06_arbol1.png

.. image:: imagenes/cb_ej06_arbol2.png

Cuando termines vuelve al principio y busca la carpeta que has creado con tu nombre utilizando el comando:

.. code-block:: bash

   find -name tuNombre

Sube un **pantallazo** en el que aparezcan el comando ``tree 1`` y el comando que has utilizado para encontrar la carpeta con tu nombre.

Ejercicio 7: comando tar
========================

Crea el archivo **1.tar.gz** a partir de la carpeta **1** y lista los archivos utilizando el comando:

.. code-block:: bash

   tar -tvzf 1.tar.gz

Haz un **pantallazo** de la salida.

Ejercicio 8: copias incrementales con tar
=========================================

Una copia **total** guarda todos los archivos. Una copia **incremental** guarda solo los que han cambiado o son nuevos desde la copia anterior, por eso ocupa menos y tarda menos.

``tar`` hace copias incrementales con la opción ``-g`` (``--listed-incremental``). Esta opción apunta a un archivo, que suele llevar la extensión ``.snar``, donde ``tar`` apunta qué archivos ha copiado y cuándo. Si el ``.snar`` no existe, la copia es total; si existe, la copia solo lleva lo que ha cambiado desde entonces.

Crea una carpeta **datos** con dos archivos (en ``a.txt`` pon tu nombre) y la carpeta **copias** para guardar las copias:

.. code-block:: bash

   mkdir datos copias
   echo "hola tunombre" > datos/a.txt
   echo "dos" > datos/b.txt

Haz la **copia total**. Como ``copias/datos.snar`` todavía no existe, ``tar`` guarda todo:

.. code-block:: bash

   tar -czvf copias/total.tar.gz -g copias/datos.snar datos

Haz cambios: crea un archivo nuevo y modifica otro. Luego haz la **copia incremental** con el mismo ``.snar``:

.. code-block:: bash

   echo "tres" > datos/c.txt
   echo "dos cambiado" >> datos/b.txt
   tar -czvf copias/incremental1.tar.gz -g copias/datos.snar datos

La copia incremental solo lleva ``b.txt`` (modificado) y ``c.txt`` (nuevo): ``a.txt`` no ha cambiado y no se vuelve a copiar.

Ahora borra ``a.txt`` «sin querer» y **recupéralo** de la copia total. Al extraer, si después del archivo ``.tar.gz`` ponemos una ruta, solo se extrae ese archivo:

.. code-block:: bash

   rm datos/a.txt
   tar -xzvf copias/total.tar.gz datos/a.txt
   cat datos/a.txt

Sube un **pantallazo** con los comandos desde la copia total, como este:

.. image:: imagenes/cb_ej08_tar.png

Tiene que verse:

* La copia total con ``a.txt`` y ``b.txt``.
* La copia incremental solo con ``b.txt`` y ``c.txt``.
* ``a.txt`` recuperado, con tu nombre.

Ejercicio 9: más opciones de find
=================================

Crea esta carpeta con ficheros de prueba (``truncate -s`` crea un fichero del tamaño indicado):

.. code-block:: bash

   mkdir -p buscar/documentos/viejos buscar/fotos buscar/videos buscar/scripts
   cd buscar
   touch "documentos/examen final.txt" documentos/apuntes.txt documentos/viejos/ejercicio1.txt documentos/.notas.txt .oculto
   truncate -s 2M videos/pelicula.avi; truncate -s 200K videos/clase1.mp4; truncate -s 50K videos/anuncio.mp4
   truncate -s 3M fotos/orla.jpg; truncate -s 20K fotos/avatar.png
   echo echo hola > scripts/saludo.sh; chmod +x scripts/saludo.sh; touch scripts/notas.sh

Desde la carpeta **buscar**, escribe un comando ``find`` que muestre:

#. Los directorios que hay en la carpeta actual, sin entrar en las subcarpetas.
#. Los ficheros que tienen espacios en el nombre.
#. Los ficheros ocultos.
#. Los ficheros que empiezan por vocal, en mayúscula o minúscula.
#. Los ficheros de más de 1 MB.
#. Las películas: ficheros ``.avi`` o ``.mp4`` de más de 150 KB.
#. Los ficheros ejecutables.
#. Los ficheros vacíos.

Sube un **pantallazo** con los ocho comandos y su salida, como este (los comandos están borrosos):

.. image:: imagenes/cb_ej08_find.png

Tiene que verse:

* Tu usuario en el prompt (**tunombre**).
* Los ocho comandos, cada uno con la misma salida que en la imagen.
