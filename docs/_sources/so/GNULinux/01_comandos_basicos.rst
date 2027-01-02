**************************
Comandos básicos GNU/Linux
**************************

Control de procesos
===================

* **ps** ver procesos: ``ps -ef`` o ``ps aux`` (este muestra también el estado y el uso de CPU y memoria)
* **top, htop** monitorización de procesos

  * **PID** Número único que identifica cada proceso en el sistema
  * **USUARIO** Nombre del usuario que es dueño del proceso
  * **PR** Prioridad del proceso en el sistema operativo 
  * **NI** Valor de "amabilidad" que afecta cuánto CPU recibe el proceso
  * **VIRT** Memoria virtual total que el proceso está usando
  * **RES** Memoria física (RAM) real que el proceso está usando
  * **SHR** Memoria que el proceso comparte con otros procesos
  * **%CPU** Porcentaje de tiempo de CPU que el proceso está usando
  * **%MEM** Porcentaje de memoria RAM total que el proceso está usando
  * **S** Estado actual del proceso (ejecutándose, dormido, etc.), los **estados** más comunes son:

    * **R** Ejecutándose o listo para ejecutar
    * **S** Durmiendo (esperando por algo)
    * **D** Durmiendo profundamente (no se puede interrumpir)
    * **Z** Zombie (proceso terminado pero no eliminado)
    * **T** Detenido/pausado

  Con estas teclas se maneja:

  .. container:: visor-pasos

     .. container:: paso

        .. image:: imagenes/top_paso1.png
           :alt: Paso 1: top recién abierto

        **Paso 1:** al ejecutar ``top`` se ven los procesos y se actualizan solos cada 3 segundos. Arriba está el resumen: el tiempo encendido y la carga, el número de tareas, el uso de la CPU, la memoria y el intercambio (swap). Con **espacio** se refresca al momento, con **h** se abre la ayuda y con **q** se sale.

     .. container:: paso

        .. image:: imagenes/top_paso2.png
           :alt: Paso 2: las columnas

        **Paso 2:** cada fila es un proceso y cada columna, uno de los datos de la lista de arriba (PID, USUARIO, PR, NI...). El primero es ``yes``, un programa que hemos dejado en segundo plano para gastar CPU.

     .. container:: paso

        .. image:: imagenes/top_paso3.png
           :alt: Paso 3: P, ordenar por CPU

        **Paso 3:** pulsa **P** (mayúscula) para ordenar por uso de la CPU: los que más gastan, arriba. Es el orden con el que se abre ``top``. El estado **I** que tienen algunos procesos del kernel quiere decir que están inactivos.

     .. container:: paso

        .. image:: imagenes/top_paso4.png
           :alt: Paso 4: M, ordenar por memoria

        **Paso 4:** pulsa **M** (mayúscula) para ordenar por uso de la memoria. Ahora ``yes`` ya no sale el primero: gasta mucha CPU, pero casi nada de memoria.

     .. container:: paso

        .. image:: imagenes/top_paso5.png
           :alt: Paso 5: u, elegir un usuario

        **Paso 5:** pulsa **u**, escribe el nombre del usuario (aquí **tunombre**) y pulsa Intro.

     .. container:: paso

        .. image:: imagenes/top_paso6.png
           :alt: Paso 6: solo los procesos de tunombre

        **Paso 6:** ya solo se ven los procesos de **tunombre**. Para volver a verlos todos, pulsa **u** e Intro sin escribir nada.

     .. container:: paso

        .. image:: imagenes/top_paso7.png
           :alt: Paso 7: n, número de procesos

        **Paso 7:** pulsa **n**, escribe **5** y pulsa Intro para ver solo 5 procesos. Con **0** vuelven a salir todos.

     .. container:: paso

        .. image:: imagenes/top_paso8.png
           :alt: Paso 8: k, matar un proceso

        **Paso 8:** pulsa **k**, escribe el PID del proceso (si pulsas Intro sin escribir nada, es el primero de la lista, aquí ``yes``) y después la señal: Intro para la **15**, que le pide que termine, o **9** para matarlo a la fuerza.

     .. container:: paso

        .. image:: imagenes/top_paso9.png
           :alt: Paso 9: el proceso ya no está

        **Paso 9:** ``yes`` ha desaparecido de la lista. Solo puedes matar tus procesos; para los de otros usuarios hay que abrirlo con ``sudo top``.

     .. container:: paso

        .. image:: imagenes/top_paso10.png
           :alt: Paso 10: htop

        **Paso 10:** ``htop`` hace lo mismo en color, con una barra para cada CPU y para la memoria. Se instala con ``sudo apt install htop``. Te mueves con las flechas y abajo están las teclas: **F4** filtrar, **F6** elegir el orden, **F9** matar el proceso seleccionado y **F10** salir.

* **nice** ejecuta un comando con una prioridad determinada; **renice** modifica la prioridad de un proceso en ejecución
* **kill** mata procesos

  * ``kill PID`` le pide al proceso que termine
  * ``kill -9 PID`` lo mata a la fuerza, cuando no hace caso al anterior

* **xkill** cierra a la fuerza un programa gráfico haciendo clic en su ventana
* **pstree** muestra en vista de árbol (de forma jerárquica) una lista de los procesos en ejecución.
* **nohup** permite mantener la ejecución de un comando pese a salir de la terminal
* **jobs, fg, bg, Ctrl+C, Ctrl+Z** manejan los trabajos de la terminal:

.. code-block:: bash

 sleep 10m &  # lo ponemos en segundo plano añadiendo & al final del comando
 jobs         # lista los trabajos con su número
 fg %1        # trae el trabajo 1 al primer plano
 Ctrl+Z       # detiene (pausa) el que está en primer plano
 bg %1        # lo continúa en segundo plano
 Ctrl+C       # cancela el que está en primer plano
 kill %1      # mata el trabajo 1

Por ejemplo, con tres trabajos a la vez:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/jobs_paso1.png
         :alt: Paso 1: tres trabajos en segundo plano

      **Paso 1:** ejecuta tres veces ``sleep 10m &``. El ``&`` del final los manda al segundo plano, y la terminal queda libre. Entre corchetes sale el número del trabajo y al lado su PID.

   .. container:: paso

      .. image:: imagenes/jobs_paso2.png
         :alt: Paso 2: jobs

      **Paso 2:** ``jobs`` lista los trabajos: los tres se están ejecutando. El **+** marca el trabajo actual, el que usan ``fg`` y ``bg`` si no pones número.

   .. container:: paso

      .. image:: imagenes/jobs_paso3.png
         :alt: Paso 3: fg %1

      **Paso 3:** ``fg %1`` trae el trabajo 1 al primer plano. La terminal queda bloqueada hasta que termine.

   .. container:: paso

      .. image:: imagenes/jobs_paso4.png
         :alt: Paso 4: Ctrl+Z

      **Paso 4:** **Ctrl+Z** lo detiene sin matarlo, y recuperas la terminal.

   .. container:: paso

      .. image:: imagenes/jobs_paso5.png
         :alt: Paso 5: el trabajo 1 está detenido

      **Paso 5:** con ``jobs`` se ve que el 1 está detenido y los otros dos siguen.

   .. container:: paso

      .. image:: imagenes/jobs_paso6.png
         :alt: Paso 6: bg %1

      **Paso 6:** ``bg %1`` lo continúa en segundo plano: vuelven a ejecutarse los tres (hemos limpiado la pantalla con ``clear``).

   .. container:: paso

      .. image:: imagenes/jobs_paso7.png
         :alt: Paso 7: kill %1

      **Paso 7:** ``kill %1`` mata el trabajo 1. Quedan el 2 y el 3.

   .. container:: paso

      .. image:: imagenes/jobs_paso8.png
         :alt: Paso 8: Ctrl+C

      **Paso 8:** ``fg %2`` trae el trabajo 2 al primer plano y **Ctrl+C** lo cancela. Solo queda el 3.

**/etc/security/limits.conf** limita lo que puede gastar cada usuario o grupo (procesos, archivos abiertos, memoria...), para que uno solo no bloquee el equipo. Cada línea lleva el usuario o ``@grupo``, el tipo, el recurso y el valor:

.. code-block:: bash

 alumno       soft   nproc    100    # límite normal: el usuario puede subirlo hasta el hard
 alumno       hard   nproc    200    # máximo que no puede pasar
 @profesores  hard   nofile   4096   # archivos abiertos, para un grupo

Se aplica al volver a iniciar sesión. Con ``ulimit -u`` ves tu límite de procesos y con ``ulimit -n`` el de archivos abiertos.

**/proc** es una carpeta virtual donde el kernel muestra la información de los procesos: cada uno tiene la suya, con su PID. **/proc/self** es un enlace a la del proceso que la consulta.

.. code-block:: bash

 cat /proc/1/status      # nombre, estado, memoria... del proceso 1
 cat /proc/self/status   # los del propio cat

Para repasar los procesos, haz el :doc:`01_cuestionario_procesos`.

Ficheros y directorios
======================

* **ls** listar archivos y carpetas

  .. code-block:: bash

   ls -l      #ver archivos y directorios en formato detallado o extendido
   ls -la     #ver archivos ocultos (empiezan por .)
   ls *dat    #ver los archivos acabados en dat
   ls *T*     #ver archivos que contienen T
   ls ???.dat #ver archivos que tienen 3 caracteres y terminan en .dat
   ls -ai     #ver inodos
  
* **touch** crea un archivo vacío o actualiza su fecha de modificación
* **echo** escribe un texto en la pantalla; con ``>`` o ``>>`` lo guarda en un archivo:

  .. code-block:: bash

   touch a.dat           #crea a.dat vacío
   echo hola             #escribe hola en la pantalla
   echo hola > a.dat     #lo guarda en a.dat; si tenía algo, lo borra
   echo adios >> a.dat   #lo añade al final, sin borrar nada
   cat a.dat             #muestra lo que contiene a.dat

  Lo veremos con más detalle en :doc:`07_comandos_avanzados`.

* **date** muestra la fecha y la hora
* **cal** muestra el calendario del mes; ``cal 2027`` muestra el año entero. Se instala con ``sudo apt install ncal``

* **ln -s** crea enlaces simbólicos; sin la opción ``-s``, **ln** crea enlaces duros:

  .. container:: visor-pasos

     .. container:: paso

        .. image:: imagenes/enlaces_paso1.png
           :alt: Paso 1: un archivo y su inodo

        **Paso 1:** creamos ``a.dat`` con la palabra *hola* dentro, vemos su contenido con ``cat`` y lo listamos con ``ls -li``. El primer número es su **inodo**, que identifica al archivo en el disco. El **1** que hay después de los permisos es el número de nombres (enlaces duros) que tiene.

     .. container:: paso

        .. image:: imagenes/enlaces_paso2.png
           :alt: Paso 2: enlace duro

        **Paso 2:** ``ln a.dat linkH.dat`` crea un **enlace duro**: otro nombre para el mismo archivo. Los dos tienen **el mismo inodo** y el número de enlaces pasa de 1 a **2**.

     .. container:: paso

        .. image:: imagenes/enlaces_paso3.png
           :alt: Paso 3: enlace simbólico o blando

        **Paso 3:** ``ln -s a.dat linkS.dat`` crea un **enlace simbólico** (o blando): una especie de acceso directo que guarda la ruta del original. Tiene **su propio inodo**, sus permisos empiezan por **l** y se ve adónde apunta con ``->``.

     .. container:: paso

        .. image:: imagenes/enlaces_paso4.png
           :alt: Paso 4: se escribe en uno y cambia en todos

        **Paso 4:** añadimos una línea a ``linkH.dat`` con ``>>`` y aparece en los tres, porque todos llevan al mismo contenido.

     .. container:: paso

        .. image:: imagenes/enlaces_paso5.png
           :alt: Paso 5: borramos el original

        **Paso 5:** al borrar ``a.dat``, el enlace duro **conserva el contenido**: el archivo solo desaparece cuando se borra su último nombre. El simbólico queda **roto** (en rojo), porque apunta a algo que ya no existe: *No such file or directory*, no existe el archivo o el directorio.

     .. container:: paso

        .. image:: imagenes/enlaces_paso6.png
           :alt: Paso 6: enlaces a carpetas

        **Paso 6:** a una carpeta se le puede hacer un enlace simbólico, pero no uno duro: *hard link not allowed for directory*, no se permiten enlaces duros a directorios.

  Lo normal es usar ``ln -s``, que vale para carpetas y entre discos o particiones distintas; el enlace duro, no.

* **stat** muestra información del inodo

* **cp -r** copiar
* **mv** mover, renombrar
* **rm -fr** borrar
* **mkdir** crear directorio
* **tree** muestra las carpetas y los archivos en forma de árbol: ``tree H``. Se instala con ``sudo apt install tree``
* **cd** cambiar directorio

  * Entrar en A : ``cd A``
  * Subir un nivel : ``cd ..``
  * Ir al home (ruta al directorio personal del usuario actual): ``cd <enter>`` o ``cd $HOME``
  * Volver al directorio anterior : ``cd -``

* **pwd** muestra la carpeta en la que estás
* **Rutas**: si estás en ``/home/tunombre`` y quieres entrar en ``docs``:

  * con la **ruta absoluta**, que empieza por ``/`` y vale desde cualquier sitio: ``cd /home/tunombre/docs``
  * con la **ruta relativa**, que depende de la carpeta en la que estás: ``cd docs``

Buscar archivos
===============

* **whereis** localiza los archivos binarios (ejecutables), páginas de manual (man) y archivos fuente de un comando o programa
* **locate** es muy rápido porque busca en una base de datos preconstruida

  .. code-block:: bash

    locate sshd_config
    locate "*.ssh"
    locate -i SSH                   # Ignorar mayúsculas/minúsculas
    locate -r "ssh[0-9]*\.conf$"    # utiliza expresiones regulares
    sudo updatedb                   # actualizar su base de datos

* **find** busca en tiempo real recorriendo el sistema de archivos

  .. code-block:: bash

    find /etc -name "sshd_config"                            # Busca en el directorio /etc (y todos sus subdirectorios) un archivo llamado exactamente "sshd_config"
    find /etc -iname "sshd_config"                           # ignorando mayúsculas/minúsculas
    find /etc -name "sshd_config" -ls                        # muestra permisos, dueño, tamaño, etc.
    find . -name "*dat"                                      # las comillas evitan que el shell expanda el *
    find . -not -name "*dat"
    find . -type f -size +20M                                # para buscar por tamaño
    find . -type f -size -1024k                              # de menos de 1 MB (con -1M solo salen los vacíos, porque find redondea hacia arriba)
    find . -maxdepth 1 -type d                               # solo en el directorio actual, sin entrar en subdirectorios (d directorios, f ficheros)
    find . -name "*.jpg" -o -name "*.png"                    # -o: cumple una condición u otra
    find . \( -name "*.jpg" -o -name "*.png" \) -size +100k  # los paréntesis agrupan; van con \ para que no los interprete el shell
    find ~ -type f -executable                               # ficheros ejecutables
    find . -type f -empty                                    # ficheros vacíos
  

Compresión
==========
            
* **tar** junta una carpeta en un solo archivo, pero no lo comprime
* **gzip** comprime un archivo y **gunzip** lo descomprime; con ``tar -z`` se hace todo de una vez (también hay otros compresores, como bzip2 o xz)
* **zip** junta y comprime a la vez; se extrae con **unzip**

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/tar_paso1.png
         :alt: Paso 1: gzip no comprime carpetas

      **Paso 1:** tenemos la carpeta ``A``, con un archivo dentro. ``gzip`` solo comprime archivos sueltos: con una carpeta responde *A is a directory -- ignored*, es un directorio y lo ignora. Primero hay que juntarla en un solo archivo.

   .. container:: paso

      .. image:: imagenes/tar_paso2.png
         :alt: Paso 2: tar junta la carpeta

      **Paso 2:** ``tar -cvf A.tar A`` junta la carpeta en un archivo: **c** crear, **v** mostrar lo que va metiendo y **f** el nombre del archivo, que va justo detrás. No comprime: ``A.tar`` ocupa 1,3 MB, como el original.

   .. container:: paso

      .. image:: imagenes/tar_paso3.png
         :alt: Paso 3: gzip comprime el .tar

      **Paso 3:** ``gzip A.tar`` lo comprime: pasa de 1,3 MB a 419 KB. El archivo ``A.tar`` desaparece y en su lugar queda ``A.tar.gz``. Para deshacerlo está ``gunzip A.tar.gz``.

   .. container:: paso

      .. image:: imagenes/tar_paso4.png
         :alt: Paso 4: las dos cosas de una vez

      **Paso 4:** con la **z** de gzip, ``tar -czvf A.tar.gz A`` junta y comprime a la vez. Es lo que se usa normalmente, y el resultado ocupa lo mismo.

   .. container:: paso

      .. image:: imagenes/tar_paso5.png
         :alt: Paso 5: ver lo que hay dentro

      **Paso 5:** ``tar -tvzf A.tar.gz`` lista el contenido sin extraerlo: **t** en lugar de **c**. Viene bien para comprobar una copia.

   .. container:: paso

      .. image:: imagenes/tar_paso6.png
         :alt: Paso 6: extraer

      **Paso 6:** borramos la carpeta ``A`` y la recuperamos con ``tar -xzvf A.tar.gz``: **x** de extraer. Se extrae en la carpeta en la que estás, y el ``.tar.gz`` no se borra.

   .. container:: paso

      .. image:: imagenes/tar_paso7.png
         :alt: Paso 7: zip

      **Paso 7:** ``zip -r A.zip A`` junta y comprime él solo; la **r** es para que incluya lo que hay dentro de la carpeta. Con ``unzip -l A.zip`` se ve el contenido y con ``unzip A.zip`` se extrae. Ocupa lo mismo que el ``.tar.gz`` y es cómodo para compartir con Windows.

.. code-block:: bash

  tar -czvf A.tar.gz carpeta/   # crear el tarball comprimido con gzip
  tar -xzvf A.tar.gz            # extraerlo
  tar -tvzf A.tar.gz            # listar los archivos sin descomprimir
  zip -r A.zip carpeta/         # comprimir en formato zip
  unzip A.zip                   # descomprimir el zip

Visualizadores de archivos
==========================
    
* **cat** visualizar el contenido del archivo, si queremos numerar las líneas ``cat -n``
* **more** ver archivos página por página, si queremos abrir el archivo comenzando en la línea número n ``more +n``, more +50 acceso.log. Con **espacio** se avanza una página, con **b** se retrocede y con **q** se sale
* **less** visor avanzado con navegación completa

Editor vi
=========

Ubuntu trae una versión reducida de ``vi``; con ``sudo apt install vim`` se instala la completa.

* **vi hola.dat** abrir y editar el archivo hola.dat

  * Cambiar de modo

    .. code-block:: bash

      i                      # modo insertar, para escribir
      Esc                    # vuelve al modo comandos: todo lo demás se usa en este modo
      Shift + R              # reemplazar: escribe encima de lo que hay

  * Guardar y salir

    .. code-block:: bash

      :w                     # guardar
      :q                     # salir
      :wq                    # guardar y salir
      :q!                    # salir sin guardar
      :e otro.dat            # abrir otro archivo sin salir de vi

  * Moverse y buscar

    .. code-block:: bash

      :25                    # ir a la línea 25
      G                      # ir al final del archivo
      /cadena                # buscar una cadena (n siguiente, Shift + N anterior)
      :set nu                # ver los números de línea (:set nonu los quita)

  * Editar

    .. code-block:: bash

      x                      # borrar el carácter que hay bajo el cursor
      dd                     # borrar la línea (5dd borra 5 líneas)
      yy                     # copiar la línea (5yy copia 5 líneas)
      p                      # pegar lo copiado o lo borrado
      u                      # deshacer (también :undo)
      Ctrl + r               # rehacer lo deshecho (también :redo)
      :%s/cadena1/cadena2/g  # sustituir una cadena por otra en todo el archivo

  * Comentar varias líneas: ``Ctrl + v``, bajar las líneas, ``Shift + I``, ``#`` y ``Esc``
  * Descomentarlas: ``Ctrl + v``, bajar las líneas y ``x``

  Para establecer la configuración por defecto usamos el archivo .vimrc, por ejemplo:
  
  .. code-block:: bash 
 
    $ cat ~/.vimrc
    filetype indent off
  
  Para configurar que el editor vi sea nuestro editor de forma predeterminada:
   
  .. code-block:: bash
     
     export EDITOR=/usr/bin/vim

  Esta configuración se aplica solo para la sesión actual, para que sea permanente agrega esta línea al archivo .bashrc

  .. code-block:: bash

    echo 'export EDITOR=/usr/bin/vim' >> ~/.bashrc
    source ~/.bashrc     # recarga la configuración en la sesión actual
   
Alias
=====

Un alias es una forma de crear atajos o abreviaturas para comandos largos o frecuentemente utilizados.

Puedes definir alias en Bash utilizando el comando alias. Por ejemplo, si deseas crear un alias para un comando largo como ls -l, puedes hacerlo de la siguiente manera:

.. code-block:: bash

  alias ll='ls -l'

Para hacer que los alias sean persistentes y estén disponibles cada vez que abras una terminal, puedes agregarlos al archivo de configuración donde se cargan los valores por defecto cada vez que abres una terminal ~/.bashrc

La variable PATH
================

Cuando escribimos un comando, bash lo busca en las carpetas que hay en la variable **PATH**, separadas por ``:``. La carpeta actual no está en la lista, por eso para ejecutar un script nuestro hay que poner ``./`` delante:

.. code-block:: bash

  $ echo $PATH
  /usr/local/bin:/usr/bin:/bin

  $ which ls            # en qué carpeta está un comando
  /usr/bin/ls

  $ hola.sh
  hola.sh: command not found

  $ ./hola.sh
  Hola

Para ejecutar nuestros scripts desde cualquier carpeta, los guardamos en ``~/bin`` y la añadimos al PATH:

.. code-block:: bash

  mkdir -p ~/bin
  mv hola.sh ~/bin
  echo 'export PATH=$PATH:~/bin' >> ~/.bashrc
  source ~/.bashrc
  hola.sh

No olvides poner ``$PATH:`` delante: si escribes solo ``PATH=~/bin``, la terminal deja de encontrar los demás comandos. Se arregla abriendo otra terminal, si no lo has guardado en ``.bashrc``.

Instalar software
=================

Con **apt** se instalan programas desde los repositorios de la distribución. Él solo descarga el paquete y todo lo que necesita para funcionar (sus **dependencias**):

.. code-block:: bash

  sudo apt update             # actualiza la lista de paquetes disponibles, no instala nada
  sudo apt upgrade            # actualiza los programas instalados
  apt search editor           # busca paquetes
  sudo apt install tree       # instala un programa
  sudo apt remove tree        # lo desinstala
  sudo apt purge tree         # lo desinstala y borra también su configuración

**apt-get** es el comando antiguo: hace lo mismo y lo verás en muchos manuales.

Con **dpkg** se instala un archivo ``.deb`` que hemos descargado y se consulta lo que hay instalado:

.. code-block:: bash

  sudo dpkg -i paquete.deb    # instala un .deb
  sudo apt install -f         # instala las dependencias que le falten
  dpkg -l | grep openssh      # ¿está instalado? (ii = sí)
  dpkg -L openssh-client      # qué archivos ha instalado un paquete
  dpkg -S /usr/bin/scp        # de qué paquete es un archivo

Si una instalación se ha quedado a medias, ``sudo dpkg --configure -a`` la termina.

Cada familia de distribuciones tiene sus comandos. ``apt`` y ``dpkg`` son los de **Debian** (Ubuntu, Linux Mint...); en las demás:

* **Red Hat** (Fedora, Rocky Linux...): ``dnf`` (antes ``yum``) y ``rpm``
* **SUSE** (openSUSE...): ``zypper`` y ``rpm``
* **Arch** (Arch Linux, Manjaro...): ``pacman``, que hace las dos cosas

Configuración de la red
=======================

* **Obtener IP local**
  
  .. code-block:: bash
   
   ip a

* **Reiniciar tarjeta de red**

  .. code-block:: bash

    sudo systemctl restart systemd-networkd   # en servidores con netplan/networkd
    sudo systemctl restart NetworkManager     # en equipos de escritorio

* **Activar/desactivar tarjeta red**
  
  .. code-block:: bash
   
   sudo ip link set enp0s3 down/up
   
* **NetPlan** es la nueva utilidad para configurar la red, el antiguo /etc/network/interfaces ya no funciona. Se configura en un archivo ``.yaml`` de ``/etc/netplan`` (el nombre cambia según la instalación), por ejemplo:
  
  .. code-block:: yaml
  
   network:
     ethernets:
       enp0s3:
         addresses:
         - 10.4.105.100/8
         routes:
         - to: default
           via: 10.0.0.2
         nameservers:
           addresses: [8.8.8.8]
     version: 2

* **Probar NetPlan**: aplica los cambios y, si no los confirmas con Intro en 120 segundos, vuelve a la configuración anterior
  
  .. code-block:: bash
    
   sudo netplan try
  
* **Aplicar NetPlan**
  
  .. code-block:: bash
    
   sudo netplan apply

Gestión de particiones
======================


* **gparted** editor de particiones para el entorno de escritorio GNOME
* **fdisk** utilidad de línea de comandos que se utiliza para manejar particiones de discos duros en sistemas operativos (`vídeo <https://mediateca.educa.madrid.org/video/3ehvjqglgqchzd3j>`_).

  .. code-block:: bash
  
    fdisk -l         # muestra discos y particiones que hay en el sistema
    fdisk /dev/sdX   # para hacer el particionado del disco /dev/sdX
      # o crear nueva tabla de particiones (MSDOS)
      # n crear nueva particion (para poner tamaño +25G)
      # p ver la tabla de particiones
      # w escribir los cambios

  Por ejemplo, para crear una partición de 1 GB en un disco nuevo, darle formato y montarla:

  .. container:: visor-pasos

     .. container:: paso

        .. image:: imagenes/fdisk_paso1.png
           :alt: Paso 1: localizar el disco

        **Paso 1:** con ``lsblk`` miramos qué disco es el nuevo: ``sdb``, de 5 GB y sin particiones. En ``sda`` está el sistema, ese no se toca. La opción ``-e7`` oculta los discos ``loop`` de los paquetes Snap.

     .. container:: paso

        .. image:: imagenes/fdisk_paso2.png
           :alt: Paso 2: abrir el disco con fdisk

        **Paso 2:** ``sudo fdisk /dev/sdb`` abre el disco entero, sin número de partición. Como está vacío, le crea una tabla de particiones MBR (``dos``); para que sea GPT, pulsa **g**. Hasta que no escribas los cambios, el disco no se toca.

     .. container:: paso

        .. image:: imagenes/fdisk_paso3.png
           :alt: Paso 3: n, partición nueva

        **Paso 3:** pulsa **n** para crear una partición: **p** (primaria), número **1**, Intro para aceptar el primer sector y **+1G** en el último para que ocupe 1 GB. Si en el último pulsas Intro, ocupa todo el espacio libre.

     .. container:: paso

        .. image:: imagenes/fdisk_paso4.png
           :alt: Paso 4: p, ver cómo queda

        **Paso 4:** pulsa **p** para ver la tabla antes de guardarla: aparece ``/dev/sdb1``, de 1 GB. Si te has equivocado, con **d** borras la partición y con **q** sales sin guardar nada.

     .. container:: paso

        .. image:: imagenes/fdisk_paso5.png
           :alt: Paso 5: w, escribir los cambios

        **Paso 5:** pulsa **w** para escribir los cambios en el disco y salir. Ahora sí que no hay vuelta atrás.

     .. container:: paso

        .. image:: imagenes/fdisk_paso6.png
           :alt: Paso 6: dar formato

        **Paso 6:** la partición ya sale en ``lsblk``, pero todavía no se pueden guardar archivos. Con ``sudo mkfs.ext4 /dev/sdb1`` le damos formato **ext4**; aquí sí se pone el número.

     .. container:: paso

        .. image:: imagenes/fdisk_paso7.png
           :alt: Paso 7: montar la partición

        **Paso 7:** creamos la carpeta ``/media/datos`` y montamos en ella la partición. Con ``df -h`` y ``lsblk`` se ve que está montada. Al reiniciar se desmonta; para que se monte siempre hay que añadirla a ``/etc/fstab``.

* **cfdisk** hace lo mismo que fdisk, pero con menús: se maneja con las flechas e Intro, sin aprenderse las teclas. La misma partición de antes, en el mismo disco vacío:

  .. container:: visor-pasos

     .. container:: paso

        .. image:: imagenes/cfdisk_paso1.png
           :alt: Paso 1: el comando

        **Paso 1:** partimos del mismo disco vacío, ``sdb``. Se abre igual que con ``fdisk``: ``sudo cfdisk /dev/sdb``, con el disco entero y sin número de partición.

     .. container:: paso

        .. image:: imagenes/cfdisk_paso2.png
           :alt: Paso 2: la pantalla de entrada

        **Paso 2:** aquí está la diferencia: ``fdisk`` espera a que escribas una letra, y ``cfdisk`` abre una pantalla con menús. Como el disco está vacío, lo primero que pregunta es el tipo de tabla de particiones: **gpt** o **dos** (MBR) son las que se usan.

     .. container:: paso

        .. image:: imagenes/cfdisk_paso3.png
           :alt: Paso 3: elegir el tipo de tabla

        **Paso 3:** con la flecha abajo elegimos **dos** (MBR), la misma que creó ``fdisk``, y pulsamos Intro.

     .. container:: paso

        .. image:: imagenes/cfdisk_paso4.png
           :alt: Paso 4: Nueva

        **Paso 4:** aquí se ve siempre cómo está el disco, sin tener que pulsar **p** como en ``fdisk``. Con las flechas arriba y abajo se elige la línea, y con izquierda y derecha, la acción del menú. Sobre **Espacio libre**, pulsa Intro en **Nueva**.

     .. container:: paso

        .. image:: imagenes/cfdisk_paso5.png
           :alt: Paso 5: el tamaño

        **Paso 5:** borra el tamaño que propone (todo el espacio libre), escribe **1G** e Intro. No pregunta por los sectores.

     .. container:: paso

        .. image:: imagenes/cfdisk_paso6.png
           :alt: Paso 6: primaria o extendida

        **Paso 6:** elige **primaria** e Intro.

     .. container:: paso

        .. image:: imagenes/cfdisk_paso7.png
           :alt: Paso 7: la partición creada

        **Paso 7:** ya aparece ``/dev/sdb1``, de 1 GB, y debajo los 4 GB que quedan libres. Todavía no se ha guardado nada: si te has equivocado, **Suprimir** la borra. Para guardarla, ve con las flechas a **Escribir** e Intro.

     .. container:: paso

        .. image:: imagenes/cfdisk_paso8.png
           :alt: Paso 8: confirmar

        **Paso 8:** a diferencia de ``fdisk``, antes de escribir pide confirmación: escribe **si**, sin tilde, e Intro.

     .. container:: paso

        .. image:: imagenes/cfdisk_paso9.png
           :alt: Paso 9: salir

        **Paso 9:** avisa de que se ha modificado la tabla de particiones. Elige **Salir** e Intro.

     .. container:: paso

        .. image:: imagenes/cfdisk_paso10.png
           :alt: Paso 10: el resultado

        **Paso 10:** ``sdb1`` queda igual que con ``fdisk``. Ahora faltaría darle formato y montarla, como en los pasos 6 y 7 de ``fdisk``.

* **mkfs.ext4 /dev/sdX1** dar formato ext4 a la partición sdX1
* **fsck** Utilidad para detectar, verificar y corregir los errores del sistema de archivo
* **mkswap /dev/sdX1** para convertir la partición /dev/sdX1 al formato SWAP
* **swapon** activa particiones de swap
* **swapoff** desactiva particiones de swap
* **swapon --show** muestra las swap activas
* **blkid** muestra el UUID y el sistema de archivos de cada partición

* **df -h** muestra el estado actual de las particiones montadas
* **du -skh** tamaño de archivos y directorios, por ejemplo ``du -skh /home``
* **mount** se utiliza para conectar (montar) un sistema de archivos (disco, USB, partición, recurso de red) en un directorio (punto de montaje) para poder acceder a sus archivos. Para montar utilizamos ``mount [opciones] <dispositivo> <punto_montaje>`` y para desmontar ``umount <punto_montaje>``

  .. code-block:: bash
      
    mount /dev/sda1 /media/carpeta1
    umount /media/carpeta1

    mount -t ext3 /dev/sdb3 /home
    
* **lsblk -a** nos muestra información de todos los dispositivos de bloque
* **file** sirve para determinar el tipo archivo
* **dd** copia y clona datos, discos y particiones.
  Podemos usarlo para borrar el MBR de un disco, con su tabla de particiones:

  .. code-block:: bash
  
   dd if=/dev/zero of=/dev/sdX bs=512 count=1 

  .. warning::

     ``dd`` no pide confirmación. Comprueba antes con ``lsblk`` qué disco es: si te equivocas y pones el del sistema, te quedas sin sus particiones y no volverá a arrancar.
  
* **/etc/fstab** es la lista de lo que se monta solo al arrancar. Cada línea es una partición y tiene 6 datos, separados por espacios o tabuladores:

  .. image:: imagenes/fstab_linea.png
     :alt: Los seis datos de una línea de /etc/fstab: qué, dónde, formato, cómo, copia y revisar

  .. list-table::
     :header-rows: 1
     :widths: 25 75

     * - Dato
       - Qué se pone
     * - **1. Qué** se monta
       - el UUID de la partición, que da ``blkid``. También vale ``/dev/sdb1``, pero ese nombre puede cambiar al añadir o quitar discos
     * - **2. Dónde**
       - la carpeta, que tiene que existir; en la swap, ``none``
     * - **3. Formato**
       - el sistema de archivos: ``ext4``, ``vfat``, ``ntfs``, ``swap``...
     * - **4. Cómo**
       - las opciones, separadas por comas; casi siempre ``defaults``
     * - **5. Copia**
       - si el programa dump hace copia de seguridad; ya no se usa, se pone ``0``
     * - **6. Revisar**
       - el orden en que fsck la revisa al arrancar: ``1`` para ``/``, ``2`` para las demás y ``0`` para no revisarla

  .. raw:: html

     <details class="mas" id="fstab-ejemplo"><summary>Ver un ejemplo de /etc/fstab</summary>

  Un equipo con el sistema y ``/home`` en particiones distintas, la swap en un archivo y un segundo disco para datos:

  .. code-block:: bash

   # <qué>                                    <dónde>       <formato>  <cómo>           <copia>  <revisar>

   # el sistema, en la primera partición de sda
   UUID=7d7a0ade-74b2-440c-8f59-ca329e605333  /             ext4       defaults         0        1

   # las carpetas de los usuarios, en otra partición
   UUID=67e5efb5-ee9f-4b2d-ae1f-c816a6223863  /home         ext4       defaults         0        2

   # la swap, en un archivo: no se monta en ninguna carpeta
   /swap.img                                  none          swap       sw               0        0

   # un segundo disco con datos: si falta, el equipo arranca igual
   UUID=7c1f4e52-3a9b-4d06-8e21-5b90c7da1f34  /media/datos  ext4       defaults,nofail  0        2

  Las líneas que empiezan por ``#`` son comentarios. El instalador de Ubuntu escribe ``/dev/disk/by-uuid/7d7a...`` en lugar de ``UUID=7d7a...``: es lo mismo.

  .. raw:: html

     </details>

  Las opciones más usadas:

  * **defaults**: lo normal, lectura y escritura y se monta al arrancar
  * **ro**: solo lectura
  * **noexec**: no deja ejecutar los programas que haya dentro
  * **noauto**: no se monta al arrancar
  * **nofail**: si falta el disco, el equipo arranca igual

  .. raw:: html

     <details class="mas" id="fstab-mas-opciones"><summary>Más opciones de montaje</summary>

  * **auto** : indica que el dispositivo se monta siempre que se inicie el sistema. La opuesta es noauto.
  * **rw**: indica que el dispositivo se monta con permisos de lectura y escritura.
  * **owner**: indica que un usuario normal puede montarlo si es el dueño del dispositivo.
  * **user** : indica que cualquier usuario puede montar y solo el mismo usuario podrá desmontar el dispositivo. La opción opuesta es nouser.
  * **users** : indica que cualquier usuario puede montar y cualquiera también puede desmontar el dispositivo.
  * **suid** : indica que el bit "s" (SUID/SGID) tenga efecto para los ejecutables presentes en el dispositivo: se ejecutan con los permisos del dueño del archivo (normalmente root) en vez de con los del usuario que los invoca. La opción opuesta es nosuid.
  * **exec** : indica que los binarios ejecutables almacenados en el dispositivo se pueden ejecutar. La opción opuesta es noexec.
  * **async** : expresa que todas las operaciones de entrada y salida se hacen de forma asíncrona, o sea, no necesariamente en el momento en que se invocan. La opción opuesta es sync.
  * **dev** : indica que se interprete como tal a los dispositivos especiales de bloques y de caracteres presentes en el dispositivo. La opción opuesta es nodev.
  * **defaults** : es una opción equivalente a la unión de rw, suid, dev, exec, auto, nouser y async.

  .. raw:: html

     </details>

  Por ejemplo, para que la partición que hemos creado con fdisk se monte siempre:

  .. container:: visor-pasos

     .. container:: paso

        .. image:: imagenes/fstab_paso1.png
           :alt: Paso 1: blkid, el UUID de la partición

        **Paso 1:** seguimos con la partición ``sdb1`` de antes, ya con formato ext4 y con la carpeta ``/media/datos`` creada. ``sudo blkid /dev/sdb1`` da su **UUID**, el identificador que no cambia aunque el disco pase a llamarse ``sdc``. Cópialo, sin las comillas.

     .. container:: paso

        .. image:: imagenes/fstab_paso2.png
           :alt: Paso 2: añadir la línea

        **Paso 2:** abre el archivo con ``sudo vi /etc/fstab`` y añade la línea al final, con sus 6 datos: ``UUID=... /media/datos ext4 defaults 0 2``. No toques las demás: son las del sistema.

     .. container:: paso

        .. image:: imagenes/fstab_paso3.png
           :alt: Paso 3: comprobar

        **Paso 3:** ``sudo systemctl daemon-reload`` avisa a systemd del cambio y ``sudo findmnt --verify`` comprueba el archivo. Tiene que dar **0 errores**; el aviso de ``/swap.img`` ya estaba y es normal. No te saltes este paso: con un error, el equipo puede no arrancar.

     .. container:: paso

        .. image:: imagenes/fstab_paso4.png
           :alt: Paso 4: mount -a

        **Paso 4:** ``sudo mount -a`` monta todo lo que está en el archivo y todavía no está montado, sin reiniciar. En ``lsblk`` ya sale en ``/media/datos``.

     .. container:: paso

        .. image:: imagenes/fstab_paso5.png
           :alt: Paso 5: después de reiniciar

        **Paso 5:** reiniciamos y se ha montado sola: ``uptime`` muestra que el equipo lleva encendido 1 minuto, y la partición ya está en su sitio.

rsync
=====

rsync sirve para sincronización de archivos

.. code-block:: bash

  rsync [opciones] [origen] [destino]

Opciones comunes

* **-v** (verbose): Muestra información detallada sobre el proceso de sincronización.
* **-r** (recursive): Copia directorios recursivamente.
* **-a** (archive): Modo de copia de seguridad, que conserva metadatos como permisos, propiedades y fechas de modificación.
* **--delete**: Elimina archivos en el destino que no existen en el origen (útil para mantener los dos sistemas iguales).
* **--exclude**: Permite excluir ciertos archivos o patrones de archivos de la sincronización.
* **-n** (dry-run): Realiza una simulación de la sincronización sin realizar cambios en el sistema de archivos.
* **-P** (progress): Muestra el progreso de la transferencia.

Ejemplos de uso

.. code-block:: bash
  
  #Copiar un directorio local a otro lugar local
  rsync -av /ruta/de/origen/ /ruta/de/destino/
 
  #Copiar de local a un servidor remoto (SSH)
  rsync -av -e ssh /ruta/local/ usuario@servidor:/ruta/destino/

  #Copiar de un servidor remoto a local
  rsync -av -e ssh usuario@servidor:/ruta/origen/ /ruta/local/destino/

  #Eliminar archivos en el destino que no existen en el origen
  rsync -av --delete /ruta/de/origen/ /ruta/de/destino/

Consejos adicionales

* Usa ``-n`` para simular una sincronización antes de ejecutarla realmente. Esto te permitirá ver qué cambios se realizarán sin efectuarlos.

* Usa ``--exclude`` para evitar copiar ciertos archivos o directorios. Por ejemplo, ``--exclude=archivo.txt`` evitará la copia del archivo llamado archivo.txt.

.. toctree::
   :hidden:

   01_cuestionario_procesos.rst
   01_ejercicios_comandos_basicos.rst
   01_cuestionario_comandos_basicos.rst
   01_cuestionario_gestion_particiones.rst
   01_ejercicios_gestion_particiones.rst
   01_ejercicios_raid_lvm.rst

  

.. raw:: html

   <style>
   details.mas { margin: 0 0 1em; }
   details.mas > summary { cursor: pointer; font-weight: bold; padding: .2em 0; }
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
