*************************
Ejercicios RAID y LVM
*************************

Ejercicio 1: RAID 0
===================

Vídeo de ayuda: `RAID 0 <https://mediateca.educa.madrid.org/video/e6i7h1y9rpbmsgd8>`__.

* Crea cinco discos duros virtuales e inicia drbl-live para crear un RAID 0.

  .. image:: imagenes/raid_ej01_discos.png

* Crea un RAID 0 como vimos en :ref:`Caso práctico: Crear un RAID 0`. Ten en cuenta que en los apuntes solo utilizamos dos discos duros, ``/dev/sda`` y ``/dev/sdb``; ahora tienes que hacerlo con cinco.

* Cuando termines sube un **pantallazo**\ :sup:`1` en el que se vean los discos duros en gparted con la etiqueta **tunombre** y la salida del comando ``cat /proc/mdstat``:

  .. image:: imagenes/raid_ej01_mdstat.png

Ejercicio 2: RAID 5
===================

Vídeo de ayuda: `RAID 5 <https://mediateca.educa.madrid.org/video/49jooqeigvolxbtn>`__.

* Crea otra máquina y haz un RAID 5 con otros cinco discos virtuales. Cuando termines sube un **pantallazo**\ :sup:`2` como el siguiente:

  .. image:: imagenes/raid_ej02_raid5.png

* Abre una terminal y ejecuta los siguientes comandos para montar la partición y crear una carpeta llamada **tuapellido**:

  .. code-block:: bash

     sudo su
     cd /
     mount /dev/md0 /media
     mkdir /media/tuapellido

* Sube un **pantallazo**\ :sup:`3` donde se vea la carpeta que has creado, como se muestra a continuación:

  .. image:: imagenes/raid_ej02_carpeta.png

* Apaga la máquina virtual y borra un disco duro, por ejemplo ``raid_3.vdi``:

  .. image:: imagenes/raid_ej02_borrar.png

* Arranca la máquina virtual y sube un **pantallazo**\ :sup:`4` de gparted.

* Crea un disco nuevo con la misma capacidad llamado **tuapellido**:

  .. image:: imagenes/raid_ej02_nuevo.png

* Inicia la máquina virtual; verás algo parecido a esto:

  .. image:: imagenes/raid_ej02_inicio.png

* Uno de los discos duros es el nuevo:

  .. image:: imagenes/raid_ej02_disco_nuevo.png

* Recupera el RAID 5 y sube un **pantallazo**\ :sup:`5` en el que se vea:

  * La salida del comando ``cat /proc/mdstat``. Si hay mucha información, puedes seguir el proceso de recuperación con ``watch cat /proc/mdstat``.
  * La partición montada, en la que se muestra la carpeta **tuapellido**.
  * El disco duro **tuapellido.vdi**.

  Ejemplo de pantallazo:

  .. image:: imagenes/raid_ej02_recuperado.png

Ejercicio 3: LVM
================

Inicia drbl-live con cuatro discos duros y crea un volumen lógico como vimos en :ref:`Caso práctico: Crear LVM`:

.. code-block:: bash

   fdisk /dev/sda  # preparamos el disco duro; si pones +1G luego puedes agrandar la partición con gparted
   n
   p
   1
   2048
   +1G
   t
   L
   8e
   w
   # hacemos lo mismo para /dev/sdb, /dev/sdc y /dev/sdd
   pvcreate /dev/sda1 /dev/sdb1 /dev/sdc1 /dev/sdd1  # crea los volúmenes físicos
   pvdisplay  # comprueba que se crean correctamente
   vgcreate GrupoLVM /dev/sda1 /dev/sdb1 /dev/sdc1 /dev/sdd1  # crea el grupo de volúmenes (VG) GrupoLVM con los volúmenes físicos anteriores
   vgdisplay  # comprueba que se crean correctamente
   vgscan
   vgrename GrupoLVM DatosLVM  # renombra el grupo de volúmenes a DatosLVM
   lvcreate --name imagenes --size 3.9G DatosLVM  # crea el volumen lógico
   vgdisplay
   #lvextend -L1G /dev/DatosLVM/imagenes  # en el caso de que queramos extenderlo
   mkfs.ext4 /dev/DatosLVM/imagenes  # formateamos
   mount /dev/DatosLVM/imagenes /mnt  # montamos en /mnt
   df -h  # comprobamos que está todo bien

Sube un **pantallazo**\ :sup:`6` del comando ``df -h``. Ejemplo de salida:

.. image:: imagenes/lvm_ej03_df.png

Ejercicio 4: Ampliar el LVM y hacer una instantánea
===================================================

Seguimos con la máquina del Ejercicio 3: la gran ventaja de LVM es que un volumen lógico puede crecer añadiendo discos, y que podemos hacer **instantáneas** (*snapshots*) para volver atrás si algo sale mal.

Ampliar el volumen lógico
-------------------------

* Crea la carpeta **tuapellido** en el volumen lógico:

  .. code-block:: bash

     mkdir /mnt/tuapellido

* Apaga la máquina virtual, añade un quinto disco duro virtual y vuelve a arrancar drbl-live. Los datos del LVM siguen en los discos, pero hay que activar el grupo de volúmenes y volver a montarlo:

  .. code-block:: bash

     sudo su
     vgchange -ay DatosLVM  # activa el grupo de volúmenes (si ya está activo, no pasa nada)
     mount /dev/DatosLVM/imagenes /mnt
     ls /mnt  # la carpeta tuapellido sigue ahí

* Prepara el disco nuevo (``/dev/sde``) igual que los otros, con una partición de 1 GB de tipo ``8e``, y añádelo al grupo de volúmenes:

  .. code-block:: bash

     fdisk /dev/sde  # n, p, 1, 2048, +1G, t, 8e, w
     pvcreate /dev/sde1  # crea el volumen físico
     vgextend DatosLVM /dev/sde1  # añade el volumen físico al grupo
     vgs  # ahora hay 5 PV y tiene espacio libre (VFree)

* Amplía el volumen lógico en 500 MB. La opción ``-r`` (*resizefs*) amplía también el sistema de archivos; sin ella el volumen crece, pero ``df -h`` seguiría mostrando el tamaño antiguo:

  .. code-block:: bash

     umount /mnt
     lvextend -r -L +500M /dev/DatosLVM/imagenes
     mount /dev/DatosLVM/imagenes /mnt
     df -h /mnt  # ha crecido y los datos siguen ahí
     ls /mnt

  En un sistema actual (por ejemplo, Ubuntu Server) se puede ampliar ext4 sin desmontar: ``lvextend -r`` funciona con el volumen montado y en uso. La versión de drbl-live que usamos es antigua y da un error de *checksum* si lo intentamos en caliente; por eso desmontamos antes.

Sube el **pantallazo**\ :sup:`7`, como este:

.. image:: imagenes/lvm_ej04_ampliar.png

Tiene que verse:

* El grupo **DatosLVM** con 5 volúmenes físicos y espacio libre.
* El mensaje de ``lvextend`` de que el volumen lógico se ha ampliado.
* ``df -h`` con el nuevo tamaño de ``/dev/mapper/DatosLVM-imagenes``.
* La carpeta **tuapellido**.

Hacer una instantánea y volver atrás
------------------------------------

Una instantánea es una «foto» del volumen lógico en un momento dado. Al crearla no se copia nada: LVM reserva un espacio y, cada vez que cambia un bloque del volumen original, guarda antes en ese espacio cómo estaba (*copy-on-write*). Por eso ocupa solo lo que cambia. Sirve para volver atrás después de un cambio que sale mal o para hacer una copia de seguridad del volumen mientras se sigue usando. No es una copia de seguridad por sí misma: si se rompen los discos, se pierden el volumen y la instantánea.

* Crea una instantánea de 400 MB del volumen **imagenes**, usando el espacio libre que queda en el grupo:

  .. code-block:: bash

     lvcreate -s -n imagenes_snap -L 400M /dev/DatosLVM/imagenes
     lvs -o lv_name,lv_size,origin,data_percent  # imagenes_snap tiene como origen imagenes

* Simula un desastre: borra la carpeta **tuapellido**.

  .. code-block:: bash

     rm -r /mnt/tuapellido
     ls /mnt

* Vuelve al estado de la instantánea fusionándola con el volumen original. El volumen tiene que estar desmontado; al terminar, la instantánea desaparece:

  .. code-block:: bash

     umount /mnt
     lvconvert --merge /dev/DatosLVM/imagenes_snap  # tarda unos segundos en llegar al 100 %
     mount /dev/DatosLVM/imagenes /mnt
     ls /mnt  # la carpeta tuapellido ha vuelto
     lvs -o lv_name,lv_size,origin

Sube el **pantallazo**\ :sup:`8`, como este:

.. image:: imagenes/lvm_ej04_instantanea.png

Tiene que verse:

* La instantánea **imagenes_snap** con origen **imagenes**.
* ``ls /mnt`` sin la carpeta **tuapellido** después de borrarla.
* La fusión de la instantánea al 100 %.
* La carpeta **tuapellido** recuperada.
