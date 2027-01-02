*****************************
Ejercicios comandos básicos
*****************************

.. raw:: html

   <details class="ejercicio" id="ejercicio-1-arbol-de-directorios"><summary>Ejercicio 1: árbol de directorios</summary>

Haz el siguiente esquema de directorios; donde pone **tuNombre** haz que aparezca una carpeta con tu nombre:

.. image:: imagenes/cb_ej01_esquema.png

Si hacemos ``tree H`` obtenemos:

.. image:: imagenes/cb_ej01_tree.png

Cuando termines sube un **pantallazo** del comando ``tree H``.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-2-link-simbolico"><summary>Ejercicio 2: link simbólico</summary>

Crea un link simbólico dentro de **O** hasta la carpeta con **tuNombre**; tiene que aparecer como se ve en la imagen:

.. image:: imagenes/cb_ej02_link.jpg

Cuando termines sube un **pantallazo** del comando ``tree H``.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-3-mover-carpetas-con-mv"><summary>Ejercicio 3: mover carpetas con mv</summary>

Utilizando el comando ``mv`` cambia el orden de las carpetas para que aparezca la siguiente estructura cuando ejecutamos el comando ``tree H``:

.. image:: imagenes/cb_ej03_mv.jpg

Cuando termines sube un **pantallazo** del comando ``tree H``.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-4-caminos-a-roma"><summary>Ejercicio 4: caminos a ROMA</summary>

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

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-5-copiar-y-comparar-carpetas"><summary>Ejercicio 5: copiar y comparar carpetas</summary>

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

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-6-comando-find"><summary>Ejercicio 6: comando find</summary>

Comando ``find``. Crea el siguiente árbol de carpetas:

.. image:: imagenes/cb_ej06_arbol1.png

.. image:: imagenes/cb_ej06_arbol2.png

Cuando termines vuelve al principio y busca la carpeta que has creado con tu nombre utilizando el comando:

.. code-block:: bash

   find -name tuNombre

Sube un **pantallazo** en el que aparezcan el comando ``tree 1`` y el comando que has utilizado para encontrar la carpeta con tu nombre.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-7-comando-tar"><summary>Ejercicio 7: comando tar</summary>

Crea el archivo **1.tar.gz** a partir de la carpeta **1** y lista los archivos utilizando el comando:

.. code-block:: bash

   tar -tvzf 1.tar.gz

Haz un **pantallazo** de la salida.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-8-copia-total-y-recuperar-un-archivo"><summary>Ejercicio 8: copia total y recuperar un archivo</summary>

Una copia **total** guarda todos los archivos de una carpeta. Si se pierde uno, se puede recuperar solo ese, sin tocar los demás.

Crea una carpeta **datos** con dos archivos (en ``a.txt`` pon tu nombre) y la carpeta **copias** para guardar las copias:

.. code-block:: bash

   mkdir datos copias
   echo "hola tunombre" > datos/a.txt
   echo "dos" > datos/b.txt

Haz la **copia total**:

.. code-block:: bash

   tar -czvf copias/datos.tar.gz datos

Ahora borra ``a.txt`` «sin querer» y **recupéralo** de la copia. Al extraer, si después del archivo ``.tar.gz`` ponemos una ruta, solo se extrae ese archivo:

.. code-block:: bash

   rm datos/a.txt
   ls datos
   tar -xzvf copias/datos.tar.gz datos/a.txt
   cat datos/a.txt

Sube un **pantallazo** con todos los comandos, como este:

.. image:: imagenes/cb_ej08_total.png

Tiene que verse:

* La copia total con ``a.txt`` y ``b.txt``.
* Que ``a.txt`` ya no está después de borrarlo.
* ``a.txt`` recuperado, con tu nombre.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-9-copias-incrementales-con-tar"><summary>Ejercicio 9: copias incrementales con tar</summary>

Una copia **incremental** guarda solo los archivos que han cambiado o son nuevos desde la copia anterior, por eso ocupa menos y tarda menos que una total.

``tar`` hace copias incrementales con la opción ``-g`` (``--listed-incremental``). Esta opción señala un archivo, que suele llevar la extensión ``.snar``, donde ``tar`` apunta qué archivos ha copiado y cuándo. Si el ``.snar`` no existe, la copia es total; si existe, la copia solo lleva lo que ha cambiado desde entonces.

Sigue con las carpetas **datos** y **copias** del ejercicio anterior. Haz la **copia total**. Como ``copias/datos.snar`` todavía no existe, ``tar`` guarda todo:

.. code-block:: bash

   tar -czvf copias/total.tar.gz -g copias/datos.snar datos

Haz cambios: crea un archivo nuevo y modifica otro. Luego haz la **copia incremental** con el mismo ``.snar``:

.. code-block:: bash

   echo "tres" > datos/c.txt
   echo "dos cambiado" >> datos/b.txt
   tar -czvf copias/incremental1.tar.gz -g copias/datos.snar datos

La copia incremental solo lleva ``b.txt`` (modificado) y ``c.txt`` (nuevo): ``a.txt`` no ha cambiado y no se vuelve a copiar.

Ahora borra la carpeta **datos** entera y **restáurala**. Primero se extrae la copia total, que deja los archivos como estaban al principio:

.. code-block:: bash

   rm -r datos
   tar -xzvf copias/total.tar.gz
   cat datos/b.txt

Y después la incremental, que pone encima los cambios:

.. code-block:: bash

   tar -xzvf copias/incremental1.tar.gz
   ls datos
   cat datos/a.txt datos/b.txt datos/c.txt

Hacen falta **las dos copias y en ese orden**: la incremental sola no tiene ``a.txt``, y si se extrae antes que la total, la total vuelve a dejar el ``b.txt`` antiguo.

Sube un **pantallazo** con los comandos desde la copia total, como este:

.. image:: imagenes/cb_ej09_incremental.png

Tiene que verse:

* La copia total con ``a.txt`` y ``b.txt``.
* La copia incremental solo con ``b.txt`` y ``c.txt``.
* ``b.txt`` sin el cambio después de extraer la total.
* Los tres archivos al final, con tu nombre en ``a.txt`` y el cambio en ``b.txt``.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-10-mas-opciones-de-find"><summary>Ejercicio 10: más opciones de find</summary>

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

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-11-ver-archivos-largos-con-more-y-less"><summary>Ejercicio 11: ver archivos largos con more y less</summary>

El archivo ``/etc/services`` tiene la lista de los servicios de red y el puerto que usa cada uno. Es largo y con ``cat`` no se ve entero:

#. Muéstralo con ``cat -n``. ¡Solo se ve el final! Fíjate en cuántas líneas tiene.
#. Ábrelo con ``more`` empezando por la línea 50. Avanza dos páginas, retrocede una y sal.
#. Ábrelo con ``less``, escribe ``/https`` y pulsa **Intro** para buscar esa palabra. Pulsa **n** para ir a la siguiente, hasta llegar a la línea del puerto **443**.

Sube un **pantallazo** con ``less`` abierto, como este:

.. image:: imagenes/cb_ej11_less.png

Tiene que verse:

* En el título de la ventana, tu usuario (**tunombre**) y ``less /etc/services``.
* La palabra **https** marcada y su puerto, el **443**.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-12-corregir-un-archivo-con-vi"><summary>Ejercicio 12: corregir un archivo con vi</summary>

El ``vi`` que trae Ubuntu es una versión reducida, en la que ``Ctrl + r`` no rehace. Instala la completa:

.. code-block:: bash

   sudo apt update
   sudo apt install vim

Crea con ``vi`` el archivo **original.conf** con este contenido (pulsa **i** antes de pegarlo) y cópialo con el nombre **servidor.conf**:

.. code-block:: text

   # Servidor de tunombre
   usuario=tunombre
   puerto=80
   puerto=80
   carpeta=/home/tunombre/web
   copia=/home/tunombre/copia
   registro=si
   depurar=si
   pruebas=si
   avisos=si

Abre **servidor.conf** con ``vi`` y haz estos cambios **sin salir de él** (los comandos están en :ref:`Editor vi`):

#. Muestra los números de línea.
#. La línea ``puerto=80`` está repetida: borra una de las dos.
#. Cambia **tunombre** por **tuapellido** en todo el archivo, con un solo comando.
#. Comenta las tres últimas líneas de una vez, sin escribir la ``#`` tres veces.
#. Copia la primera línea y pégala al final del archivo.
#. Deshaz lo último que has hecho y vuelve a rehacerlo.
#. Guarda y sal.

Comprueba el resultado:

.. code-block:: bash

   cat -n original.conf
   cat -n servidor.conf

Sube un **pantallazo**, como este:

.. image:: imagenes/cb_ej12_vi.png

Tiene que verse:

* **original.conf** sin cambios.
* **servidor.conf** con *tuapellido* en lugar de *tunombre*, un solo ``puerto=80``, las tres líneas comentadas y la primera línea repetida al final.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-13-mi-propio-comando-con-path"><summary>Ejercicio 13: mi propio comando con PATH</summary>

Vas a crear un comando que funcione desde cualquier carpeta.

En tu carpeta personal, crea con ``vi`` el script **hola_tunombre.sh**. La variable ``$PWD`` contiene la carpeta en la que estás:

.. code-block:: bash

   #!/bin/bash
   echo "Hola, soy tunombre y estoy en $PWD"

Dale permiso de ejecución y pruébalo de las dos formas. La primera falla, porque tu carpeta no está en el PATH:

.. code-block:: bash

   chmod +x hola_tunombre.sh
   hola_tunombre.sh
   ./hola_tunombre.sh

Muévelo a ``~/bin``:

.. code-block:: bash

   mkdir -p ~/bin
   mv hola_tunombre.sh ~/bin

Abre ``~/.bashrc`` con ``vi``, ve al final y añade esta línea:

.. code-block:: bash

   export PATH=$PATH:~/bin

Carga los cambios y ejecútalo desde otra carpeta, ahora sin ``./``:

.. code-block:: bash

   source ~/.bashrc
   cd /tmp
   which hola_tunombre.sh
   hola_tunombre.sh

Sube un **pantallazo**, como este:

.. image:: imagenes/cb_ej13_path.png

Tiene que verse:

* El error al ejecutarlo la primera vez, sin ``./``.
* Que ``which`` lo encuentra en ``/home/tunombre/bin``.
* El script funcionando desde ``/tmp``.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-14-personalizar-la-terminal"><summary>Ejercicio 14: personalizar la terminal</summary>

Lo que se escribe en ``~/.bashrc`` se carga cada vez que abres una terminal. Necesitas haber hecho el ejercicio 13.

Haz antes una copia, por si te equivocas:

.. code-block:: bash

   cp ~/.bashrc ~/bashrc_copia

Abre ``~/.bashrc`` con ``vi`` y añade al final:

.. code-block:: bash

   alias ..='cd ..'
   alias disco='df -h /'
   alias puertos='ss -tln'
   export EDITOR=vi
   PS1='[\t] \u:\w\$ '

* Los **alias** son atajos: ``disco`` ejecutará ``df -h /``.
* **EDITOR** es el editor por defecto: el que abren otros programas cuando hay que editar algo.
* **PS1** es el *prompt*, el texto que sale delante de cada comando: ``\t`` es la hora, ``\u`` el usuario, ``\w`` la carpeta en la que estás y ``\$`` un ``$`` (o ``#`` si eres root).

**Cierra la terminal y abre otra**. El prompt tiene que haber cambiado. Comprueba los alias y el editor; ``crontab -e`` tiene que abrirse con ``vi`` (sal con ``:q!``):

.. code-block:: bash

   alias disco
   disco
   echo $EDITOR
   crontab -e
   cd /tmp
   ..

Ahora estropea el PATH a propósito, dejando solo ``~/bin``. ``ls`` deja de funcionar, pero tu script sí, porque está en esa carpeta:

.. code-block:: bash

   PATH=~/bin
   ls
   hola_tunombre.sh

Sube un **pantallazo**, como este:

.. image:: imagenes/cb_ej14_terminal.png

Tiene que verse:

* El prompt nuevo, con la hora y **tunombre**.
* El alias ``disco`` y lo que muestra.
* **vi** como editor.
* El error de ``ls`` con el PATH estropeado y tu script funcionando.

Para arreglar el PATH, cierra la terminal y abre otra: el cambio no estaba en ``~/.bashrc``. Si quieres volver a dejar la terminal como estaba, ``cp ~/bashrc_copia ~/.bashrc``.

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
