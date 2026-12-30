**************************
Ejercicios Ubuntu Server
**************************

En estos ejercicios vamos a practicar desde la línea de comandos lo visto en :ref:`Permisos en GNU/Linux` y :ref:`Usuarios y grupos GNU/Linux`, sobre una máquina virtual con Ubuntu Server.

Ejercicio 1: Instalación de Ubuntu Server
=========================================

* Instala la máquina virtual **MV Ubuntu Server 26.04** siguiendo el :ref:`Caso práctico: MV Ubuntu Server 26.04`.
* Sube el **pantallazo**\ :sup:`1`, con la salida de:

  .. code-block:: bash

     sudo fdisk -l

* Si no lo has hecho durante la instalación, instala el servidor SSH, conéctate desde el ordenador anfitrión y sube el **pantallazo**\ :sup:`2`, donde se vea la conexión.

Vídeos de ayuda: `configuración ssh server + MobaXterm <https://mediateca.educa.madrid.org/video/i2z3z9s487z4jg55>`__ y `ssh-copy-id <https://mediateca.educa.madrid.org/video/d7modxsrdcxzzdnm>`__.

.. important::

   Cuando termines, apaga la máquina y exporta **MV Ubuntu Server 26.04** a un archivo **OVA** (Archivo / Exportar servicio virtualizado). Guárdalo en un **USB externo**, no en el ordenador de clase, para no llenar su disco duro. Así tendrás la máquina recién instalada por si la necesitas más adelante (`vídeo <https://mediateca.educa.madrid.org/video/abo2552y3rtg5vyn>`__).

.. tip::

   Haz los siguientes ejercicios en una **clonación enlazada** de **MV Ubuntu Server 26.04**. Si algo sale mal, borras el clon y haces otro, sin tener que volver a instalar.

Ejercicio 2: Usuarios, grupos y permisos
========================================

Vídeo de ayuda: `Gestión de usuarios <https://mediateca.educa.madrid.org/video/7koaa9my5wzg1zwq>`__.

* Crea los siguientes usuarios y grupos **sin entorno gráfico**:

  * **tunombre1**, con contraseña tunombre1, dentro del grupo **GA**
  * **tunombre2**, con contraseña tunombre2, dentro del grupo **GA**
  * **tunombre3**, con contraseña tunombre3, dentro del grupo **GB**
  * **tunombre4**, con contraseña tunombre4, dentro del grupo **GB**

  **2.1** ¿Qué comandos has utilizado para crear el grupo GA y el usuario tunombre1?

* Sube el **pantallazo**\ :sup:`3`, con la salida de:

  .. code-block:: bash

     tail -4 /etc/passwd
     tail -2 /etc/group

* Crea en ``/home`` una carpeta llamada **carpetaGA**, del usuario root y del grupo GA, con permisos de lectura, escritura y ejecución para los miembros del grupo y ninguno para los demás.

  **2.2** ¿Puedes entrar en ella como tunombre1?

* Intenta crear dentro de ``/home/carpetaGA`` una carpeta **u1** con tunombre1, **u2** con tunombre2, **u3** con tunombre3 y **u4** con tunombre4. Sube el **pantallazo**\ :sup:`4`, con la salida de:

  .. code-block:: bash

     ls -la /home/carpetaGA

* Quita a tunombre3 del grupo GB y mételo en el grupo GA.

  **2.3** ¿Qué comando has utilizado? Sube el **pantallazo**\ :sup:`5`, con la salida de ``tail -4 /etc/passwd``.

* **2.4** Cuando se crea un usuario, ¿dónde está la carpeta que se usa como molde para su directorio personal? ¿Cómo harías para que todos los usuarios nuevos tengan unas preferencias determinadas?

* **2.5** ¿Qué archivo se lee cuando el usuario inicia sesión? ¿Qué escribirías en él para que aparezca el siguiente mensaje?

  .. code-block:: text

     root@compute-0-0:~# su tunombre3
     Hola tunombre3
     Te encuentras en compute-0-0
     mar 27 oct 2026 19:30:12 CET

Ejercicio 3: sudo y permisos especiales
=======================================

**sudo**

Como has visto en :ref:`visudo`, el archivo ``/etc/sudoers`` indica qué usuarios pueden usar ``sudo``. Con ``visudo``, añade a tunombre1:

.. code-block:: text

   tunombre1 ALL=(ALL:ALL) ALL

Sube el **pantallazo**\ :sup:`6`, con la salida de:

.. code-block:: bash

   su tunombre1
   sudo ls /root
   su tunombre2
   sudo ls /root

Ten en cuenta que tunombre2 no tiene que estar en ``/etc/sudoers``.

**Bit setuid**

Consulta :ref:`Permisos especiales (setuid, setgid, sticky bit)`. Usa el bit setuid para que tunombre4 pueda ejecutar ``fdisk -l`` (`vídeo <https://mediateca.educa.madrid.org/video/blyluzp5zn31pil9>`__).

Sube el **pantallazo**\ :sup:`7`, con la salida de los siguientes comandos ejecutados como tunombre4:

.. code-block:: bash

   whoami
   ls -l /sbin/fdisk
   fdisk -l

**Sticky bit**

Crea un directorio compartido que pertenezca al usuario tunombre2 y al grupo GA. Añádele el sticky bit para que nadie, salvo el dueño de cada archivo, pueda borrarlo (`vídeo <https://mediateca.educa.madrid.org/video/ng5qlooz4vo5vbke>`__). Crea archivos con varios usuarios del grupo GA y responde:

* **3.1** ¿Puedes copiar los archivos de otros usuarios?
* **3.2** ¿Puedes ver los archivos de otros usuarios?
* **3.3** ¿Puedes borrarlos?

Ejercicio 4: Listas de control de acceso
========================================

Consulta :ref:`Listas de control de acceso (ACL)`. Usamos los usuarios y grupos del ejercicio 2: después de cambiar a tunombre3 de grupo, en **GA** están tunombre1, tunombre2 y tunombre3, y en **GB** solo tunombre4.

Vamos a crear una carpeta de informes del grupo GA en la que el grupo GB pueda leer pero no escribir, algo que no se puede hacer solo con ``chmod``.

* Crea la carpeta ``/home/informes``, de root y del grupo GA, con todos los permisos para el grupo, ninguno para los demás y el bit setgid, y comprueba que tunombre4 no puede entrar:

  .. code-block:: bash

     mkdir /home/informes
     chown root:GA /home/informes
     chmod 2770 /home/informes
     su tunombre4 -c "ls /home/informes"

* Da lectura al grupo GB con una ACL. Pon también la misma ACL **por defecto**, para que la hereden los ficheros que se creen dentro:

  .. code-block:: bash

     setfacl -m g:GB:rx /home/informes
     setfacl -d -m g:GB:rx /home/informes

* Crea un informe con tunombre1 y comprueba que tunombre4 lo puede leer, pero no modificar:

  .. code-block:: bash

     su tunombre1 -c "echo 'Informe de tunombre1' > /home/informes/informe1.txt"
     su tunombre4 -c "cat /home/informes/informe1.txt"
     su tunombre4 -c "echo 'Cambio de tunombre4' >> /home/informes/informe1.txt"

* Sube el **pantallazo**\ :sup:`8`, con la salida de los comandos anteriores y de:

  .. code-block:: bash

     ls -ld /home/informes
     getfacl /home/informes
     getfacl /home/informes/informe1.txt

  Tiene que verse:

  * El ``Permiso denegado`` de tunombre4 al entrar en la carpeta antes de la ACL.
  * El **+** en ``ls -ld`` y las entradas ``group:GB:r-x`` y ``default:group:GB:r-x`` en el ``getfacl`` de la carpeta.
  * En el ``getfacl`` de ``informe1.txt``, la entrada ``group:GB`` heredada de la carpeta.
  * Que tunombre4 lee el informe, pero recibe ``Permiso denegado`` al escribir.

* Ahora tunombre4 tiene que revisar ese informe. Dale permiso de escritura **solo a él y solo en ese fichero**, comprueba que ya puede escribir, quítale la ACL y comprueba que vuelve a no poder:

  .. code-block:: bash

     setfacl -m u:tunombre4:rw /home/informes/informe1.txt
     getfacl /home/informes/informe1.txt
     su tunombre4 -c "echo 'Revisado por tunombre4' >> /home/informes/informe1.txt"
     cat /home/informes/informe1.txt
     setfacl -x u:tunombre4 /home/informes/informe1.txt
     su tunombre4 -c "echo 'Otro cambio' >> /home/informes/informe1.txt"

* Sube el **pantallazo**\ :sup:`9`, con la salida de estos comandos. Tiene que verse:

  * La entrada ``user:tunombre4:rw-`` en el ``getfacl``.
  * La línea ``Revisado por tunombre4`` dentro del informe.
  * El ``Permiso denegado`` del último comando, después de quitar la ACL.

Ejercicio 5: Cuotas
===================

Para este ejercicio utiliza un **nuevo clon enlazado** de la máquina que ya tiene los usuarios. Consulta :ref:`Añadir Quotas a los usuarios` (`vídeo <https://mediateca.educa.madrid.org/video/145lrmv6eqsma3pi>`__).

* Haz que el usuario tunombre1 tenga una cuota dura de 10 MB. Sube el **pantallazo**\ :sup:`10`, con el comando que has utilizado.
* Haz que el grupo GB tenga una cuota blanda de 5 MB y una cuota dura de 10 MB. Sube el **pantallazo**\ :sup:`11`, con el comando que has utilizado.
* Inicia sesión con tunombre1 (grupo GA) y ejecuta:

  .. code-block:: bash

     dd if=/dev/zero of=test.img bs=20M count=1

* Inicia sesión con un usuario del grupo GB y ejecuta:

  .. code-block:: bash

     dd if=/dev/zero of=test.img bs=6M count=1

* Sube el **pantallazo**\ :sup:`12`, con la salida de:

  .. code-block:: bash

     sudo du -skh /home/*
     sudo repquota -vg /home

Ejercicio 6: RAID 5 en la instalación
=====================================

Vamos a instalar un Ubuntu Server con ``/home`` en un **RAID 5** por software, que crearemos desde el propio instalador. Después quitaremos un disco, comprobaremos que no se pierde nada y repararemos el RAID con ``mdadm``. Consulta la teoría de :ref:`RAID`.

Para este ejercicio **no** uses un clon: crea una máquina virtual nueva llamada **Ubuntu Server RAID**:

* 2048 MB de memoria y 2 procesadores.
* **5 discos duros** VDI reservados dinámicamente de **25 GB**, todos en el controlador **SATA**: ``RAID_1.vdi`` en el puerto 0, ``RAID_2.vdi`` en el 1, etc.
* La ISO de Ubuntu Server 26.04 en la unidad óptica.

El disco ``RAID_1.vdi`` (puerto SATA 0) será el del sistema y los otros cuatro formarán el RAID 5. VirtualBox arranca desde el disco del **puerto 0**, así que el sistema tiene que ir en ese disco. El instalador no muestra los discos por su nombre en VirtualBox ni en orden, sino como ``VBOX_HARDDISK_VB`` seguido del principio de su **UUID**: mira el UUID de ``RAID_1.vdi`` en **Herramientas / Medios** de VirtualBox para saber cuál es.

Particiones en el instalador
----------------------------

Instala Ubuntu Server como en el :ref:`Caso práctico: MV Ubuntu Server 26.04`, con el usuario **tunombre**, la contraseña **alumno** y el nombre de servidor **raid5**, pero con estas particiones:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/raid_us_1.png
         :alt: Paso 1: Custom storage layout

      **Paso 1:** En **Guided storage configuration** elige **Custom storage layout** y pulsa **Hecho**.

   .. container:: paso

      .. image:: imagenes/raid_us_2.png
         :alt: Paso 2: Create software RAID (md)

      **Paso 2:** Aparecen los cinco discos. Primero creamos el RAID: elige **Create software RAID (md)**.

   .. container:: paso

      .. image:: imagenes/raid_us_3.png
         :alt: Paso 3: RAID 5 md5 con cuatro discos

      **Paso 3:** Llámalo **md5**, elige **RAID Level 5** y marca los **cuatro discos que no son** ``RAID_1.vdi``. Con cuatro discos de 25 GB, el RAID 5 tiene unos 75 GB: el espacio de un disco se usa para la paridad. Pulsa **Crear**.

   .. container:: paso

      .. image:: imagenes/raid_us_4.png
         :alt: Paso 4: disco de arranque

      **Paso 4:** En el disco que queda fuera del RAID (``RAID_1.vdi``) elige **Use As Boot Device**. El instalador crea en él una pequeña partición para GRUB.

   .. container:: paso

      .. image:: imagenes/raid_us_5.png
         :alt: Paso 5: partición / de 23 GB

      **Paso 5:** En el **espacio disponible** de ese disco, **Add GPT Partition** de **23G**, con formato **ext4** y montada en **/**.

   .. container:: paso

      .. image:: imagenes/raid_us_6.png
         :alt: Paso 6: swap

      **Paso 6:** En el espacio que queda en ese disco (unos 2 GB), otra partición con formato **swap**. Deja el tamaño vacío para usar todo el espacio.

   .. container:: paso

      .. image:: imagenes/raid_us_7.png
         :alt: Paso 7: /home en md5

      **Paso 7:** En el **espacio disponible** de **md5**, una partición **ext4** montada en **/home**, con todo el espacio.

   .. container:: paso

      .. image:: imagenes/raid_us_8.png
         :alt: Paso 8: resumen

      **Paso 8:** El resumen tiene que quedar así: ``/`` y ``SWAP`` en el disco local y ``/home`` en el software RAID 5. Pulsa **Hecho** y **Continuar**, y sigue con la instalación.

Al terminar la instalación, si al pulsar **Reiniciar ahora** la pantalla se queda en negro, apaga la máquina desde VirtualBox y vuelve a arrancarla. Si no arranca, comprueba que el disco donde has instalado ``/`` está en el **puerto 0** del controlador SATA y cámbialo de puerto si hace falta.

El RAID se sincroniza en segundo plano durante unos minutos después de crearlo; puedes seguirlo con ``watch cat /proc/mdstat``. Cuando acabe, entra con **tunombre**, crea unas carpetas en ``/home`` y comprueba las particiones y el estado del RAID:

.. code-block:: bash

   sudo mkdir -p /home/tuapellido/A/B /home/tuapellido/C
   echo hola | sudo tee /home/tuapellido/A/B/prueba.txt
   lsblk -e7 -o NAME,SIZE,TYPE,MOUNTPOINTS   # -e7 oculta los dispositivos loop de los snaps
   cat /proc/mdstat
   ls -R /home/tuapellido

Sube el **pantallazo**\ :sup:`13`, como este:

.. image:: imagenes/raid_us_ej_instalado.png
   :scale: 70%

Tiene que verse:

* ``/`` y la swap en ``sda``.
* ``/home`` en ``md5``, el RAID 5 formado por ``sdb``, ``sdc``, ``sdd`` y ``sde``.
* ``[UUUU]`` en ``/proc/mdstat``: los cuatro discos del RAID funcionan.
* El archivo **prueba.txt** dentro de las carpetas que has creado.

Fallo de un disco y reparación
------------------------------

* Apaga la máquina y, en **Configuración / Almacenamiento**, quita un disco del RAID, por ejemplo ``RAID_3.vdi``.
* Arranca la máquina. **El sistema arranca**: el RAID 5 sigue funcionando con un disco menos, en modo **degradado**, y los datos de ``/home`` siguen ahí. Compruébalo con ``cat /proc/mdstat``: aparece ``[4/3] [U_UU]``.
* Apaga la máquina, crea un disco nuevo de 25 GB llamado **tuapellido.vdi** y conéctalo en el puerto SATA que ha quedado libre.
* Arranca, busca el disco nuevo (es el que no tiene particiones en ``lsblk``) y añádelo al RAID. En nuestro caso es ``/dev/sdc``:

  .. code-block:: bash

     sudo -i
     lsblk -e7 -o NAME,SIZE,TYPE,MOUNTPOINTS
     cat /proc/mdstat                         # [4/3] [U_UU]: falta un disco
     mdadm --manage /dev/md5 --add /dev/sdc   # añadimos el disco nuevo
     cat /proc/mdstat                         # el RAID se está reconstruyendo (recovery)

Sube el **pantallazo**\ :sup:`14`, como este:

.. image:: imagenes/raid_us_ej_reparar.png
   :scale: 70%

Tiene que verse:

* El disco nuevo sin particiones.
* El RAID degradado, ``[U_UU]``.
* ``mdadm: added /dev/sdc``.
* La reconstrucción en marcha (``recovery``).

Cuando termine la reconstrucción (unos minutos; síguela con ``watch cat /proc/mdstat``), comprueba el estado del RAID:

.. code-block:: bash

   mdadm --detail /dev/md5

Sube el **pantallazo**\ :sup:`15`, como este:

.. image:: imagenes/raid_us_ej_detail.png
   :scale: 70%

Tiene que verse:

* ``State : clean`` y ``Active Devices : 4``.
* Los cuatro discos en ``active sync``.

Cuando termines y lo haya corregido el profesor, borra la máquina **Ubuntu Server RAID**.

Ejercicio 7: Recuperar la contraseña del administrador
======================================================

Si se olvida la contraseña del administrador, se puede poner una nueva desde el modo de recuperación, sin conocer la anterior. Por eso es importante proteger el acceso físico a los equipos (y, si hace falta, poner contraseña a GRUB).

Vamos a resetear la contraseña del administrador. Para ello entramos en el modo de recuperación desde GRUB, en **Advanced options for Ubuntu**:

.. image:: imagenes/arranque_ej04_1.png

Elegimos la entrada **(recovery mode)**:

.. image:: imagenes/arranque_ej04_2.png

Y en el menú de recuperación entramos en **root** (consola de superusuario):

.. image:: imagenes/arranque_ej04_3.png

Ejecutamos el comando ``passwd alumno`` (en nuestro caso este es el usuario administrador). Si da error porque el sistema de archivos está en modo solo lectura, ejecuta antes ``mount -o remount,rw /``. Haz un **pantallazo**\ :sup:`16` de este paso y súbelo al curso.

.. code-block:: bash

   passwd alumno
   init 6  # reiniciamos el ordenador

* Comprueba que la contraseña es la nueva.
* Cambia la contraseña por la anterior. Si te da problemas, hazte root (``sudo su``) y luego ejecuta el mismo comando ``passwd alumno``.

.. note::

   Si no puedes acceder al modo de recuperación porque no aparece el menú de GRUB, cambia lo siguiente en el archivo ``/etc/default/grub``:

   .. code-block:: bash

      GRUB_TIMEOUT=10
      GRUB_CMDLINE_LINUX_DEFAULT="quiet splash"

   Guarda los cambios, ejecuta ``sudo update-grub`` en la terminal y reinicia con ``init 6``.

Ejercicio 8: Instalación desatendida
====================================

Cuando hay que instalar muchos servidores iguales, no se contestan a mano las preguntas del instalador: se escriben las respuestas en un archivo y el instalador lo hace todo solo. Es una **instalación desatendida**.

El instalador de Ubuntu Server lee las respuestas de un archivo YAML llamado ``user-data``: idioma, teclado, usuario, discos, paquetes, órdenes que ejecutar al final… El archivo va dentro de un **CD de datos** (una ISO pequeña con la etiqueta ``CIDATA``) que se pone en una segunda unidad óptica. Al arrancar, el instalador encuentra el archivo, pide una sola confirmación y hace el resto.

Preparar el archivo ``user-data``
---------------------------------

Hazlo en tu **MV Ubuntu Server 26.04** (o en un clon). Al instalarla, el instalador guardó tus respuestas en formato autoinstall. Míralo para ver de dónde sale el formato:

.. code-block:: bash

   sudo cat /var/log/installer/autoinstall-user-data

Ahí aparecen tu usuario, la contraseña cifrada, la distribución del teclado, las particiones del disco con sus tamaños, etc. No lo copiamos entero: la parte de red y la de discos son de esta máquina (su MAC, su disco) y no servirían en otra. Escribimos uno más corto:

.. code-block:: bash

   mkdir ~/auto && cd ~/auto
   openssl passwd -6 alumno     # contraseña cifrada: copia la salida, empieza por $6$
   nano user-data

.. code-block:: yaml

   #cloud-config
   autoinstall:
     version: 1
     locale: es_ES.UTF-8
     keyboard:
       layout: es
     identity:
       hostname: tunombre-auto
       realname: tunombre
       username: tunombre
       password: "$6$...la salida de openssl..."
     ssh:
       install-server: true
       allow-pw: true
     storage:
       layout:
         name: lvm
     packages:
       - tree
       - htop
     late-commands:
       - echo "Instalado sin tocar el instalador por tunombre" > /target/etc/motd

* ``identity``: nombre del servidor y usuario administrador. La contraseña va **cifrada**, nunca en claro.
* ``storage``: usa todo el disco con **LVM**, como la opción por defecto del instalador.
* ``packages``: paquetes que se instalan además del sistema base.
* ``late-commands``: órdenes que se ejecutan al final. El sistema nuevo está montado en ``/target``, por eso escribimos en ``/target/etc/motd`` (el mensaje que sale al iniciar sesión).

Respeta los espacios: en YAML la sangría indica qué va dentro de qué, y no se pueden usar tabuladores.

Crea el CD de datos. Además de ``user-data`` necesita un archivo ``meta-data``, que puede estar vacío:

.. code-block:: bash

   sudo apt update
   sudo apt install cloud-image-utils
   touch meta-data
   cloud-localds seed.iso user-data meta-data
   cat user-data
   ls -l

Sube el **pantallazo**\ :sup:`17`, como este:

.. image:: imagenes/auto_user_data.png
   :scale: 70%

Tiene que verse:

* El usuario y el nombre del servidor con *tunombre*.
* El disco con ``lvm`` y los paquetes ``tree`` y ``htop``.
* El ``late-commands`` que escribe el ``/etc/motd`` con *tunombre*.
* El archivo ``seed.iso``.

Instalar la máquina nueva
-------------------------

* Copia ``seed.iso`` al ordenador anfitrión: con MobaXterm, desde el panel de archivos de la izquierda, o con ``scp`` desde el anfitrión, como hiciste en el :ref:`Ejercicio 1: Instalación de Ubuntu Server`:

  .. code-block:: bash

     scp tunombre@IP_DEL_SERVIDOR:auto/seed.iso .

* Crea una máquina virtual nueva llamada **Ubuntu Server Auto**, con 4096 MB de memoria, 2 procesadores y un disco de 25 GB, con la ISO de Ubuntu Server 26.04 en la unidad óptica. Si VirtualBox ofrece su propia instalación desatendida, **omítela**: queremos que se use nuestro archivo.
* En **Configuración / Almacenamiento**, añade una **segunda unidad óptica** en el mismo controlador y pon en ella ``seed.iso``.
* Arranca la máquina. El instalador encuentra el ``user-data`` y pide confirmación. Escribe ``yes`` y pulsa Intro:

  .. image:: imagenes/auto_confirmar.png

* No toques nada más. La instalación tarda un buen rato, porque al final descarga las actualizaciones de seguridad. Cuando termina, la máquina se reinicia sola y arranca el sistema instalado.

  Si vuelve a aparecer el instalador, contesta ``no``, apaga la máquina, quita las dos ISO de las unidades ópticas y arranca de nuevo.

* Entra con **tunombre** y la contraseña **alumno**, y comprueba que se ha aplicado todo:

  .. code-block:: bash

     cat /etc/motd
     hostname
     lsblk -e7 /dev/sda
     tree --version

Sube el **pantallazo**\ :sup:`18`, como este:

.. image:: imagenes/auto_instalada.png
   :scale: 70%

Tiene que verse:

* El mensaje de ``/etc/motd`` con *tunombre*.
* El nombre del servidor, **tunombre-auto**.
* La raíz ``/`` en un volumen lógico (``lvm``).
* ``tree`` instalado.

Cuando lo haya corregido el profesor, borra la máquina **Ubuntu Server Auto**.

Ejercicio 9: Mover /home a otro disco y swap en un archivo
==========================================================

Cuando ``/home`` se llena, una solución es pasarlo a un disco nuevo y más grande. Y si falta memoria de intercambio (swap), no hace falta reparticionar: se puede usar un **archivo** como swap. En los dos casos el cambio se hace permanente en ``/etc/fstab``.

Haz este ejercicio en un **nuevo clon enlazado** de **MV Ubuntu Server 26.04**. Antes de empezar, haz una **instantánea** del clon en VirtualBox: si te equivocas en ``/etc/fstab``, el sistema puede no arrancar y así vuelves atrás en un momento.

Mover /home a un disco nuevo
----------------------------

Con la máquina apagada, añade en **Configuración / Almacenamiento** un disco nuevo de **10 GB** llamado **home_tunombre.vdi**. Arranca, entra como **tunombre** y hazte root. El disco nuevo es el que no tiene particiones (en nuestro caso ``/dev/sdb``):

.. code-block:: bash

   sudo -i
   lsblk -e7

Crea una partición que ocupe todo el disco, dale formato y móntala en una carpeta provisional:

.. code-block:: bash

   parted /dev/sdb --script mklabel gpt mkpart home ext4 0% 100%
   mkfs.ext4 -L home2 /dev/sdb1
   mkdir /mnt/home2
   mount /dev/sdb1 /mnt/home2

Copia todo ``/home`` al disco nuevo con ``rsync``. Las opciones ``-aAX`` conservan dueños, permisos, ACL y fechas; la barra al final de ``/home/`` copia el **contenido** de la carpeta, no la carpeta:

.. code-block:: bash

   rsync -aAX /home/ /mnt/home2/
   ls -l /mnt/home2
   umount /mnt/home2

Ahora le decimos al sistema que monte el disco nuevo en ``/home`` al arrancar. Mira el **UUID** de la partición nueva:

.. code-block:: bash

   blkid /dev/sdb1

Edita ``/etc/fstab`` con ``nano``: **comenta** (con ``#`` delante) la línea de ``/home`` que hay y añade una nueva con el UUID de ``/dev/sdb1``:

.. code-block:: bash

   # /dev/disk/by-uuid/02724912-... /home ext4 defaults 0 1
   UUID=757f3711-...  /home  ext4  defaults  0  2

Antes de reiniciar, comprueba que ``/etc/fstab`` no tiene errores. Si ``findmnt --verify`` da algún error (``[E]``), corrígelo antes de reiniciar; los avisos (``[W]``) no impiden arrancar:

.. code-block:: bash

   findmnt --verify
   reboot

Al arrancar, entra como **tunombre** y comprueba que tu carpeta personal está ahora en el disco nuevo:

.. code-block:: bash

   lsblk -e7 -o NAME,SIZE,TYPE,MOUNTPOINTS
   grep home /etc/fstab
   df -h /home
   ls /home
   pwd; touch prueba_tunombre; ls

La partición antigua (``sda3``) sigue teniendo los datos, pero ya no se monta: se podría borrar o usar para otra cosa.

Sube el **pantallazo**\ :sup:`19`, como este:

.. image:: imagenes/us_ej_home.png
   :scale: 70%

Tiene que verse:

* ``/home`` montado en ``sdb1``, el disco nuevo.
* En ``/etc/fstab``, la línea antigua comentada y la nueva con el UUID.
* ``df -h /home`` con ``/dev/sdb1``.

Swap en un archivo
------------------

Crea un archivo de 1 GB, protégelo para que solo lo lea root (tiene trozos de la memoria de los procesos), dale formato de swap y actívalo:

.. code-block:: bash

   sudo -i
   fallocate -l 1G /swapfile
   chmod 600 /swapfile
   mkswap /swapfile
   swapon /swapfile
   swapon --show

Para que se active en cada arranque, añade esta línea al final de ``/etc/fstab``:

.. code-block:: bash

   /swapfile  none  swap  sw  0  0

Comprueba con ``findmnt --verify``, reinicia y, como **tunombre**, comprueba que la swap ahora es la partición más el archivo:

.. code-block:: bash

   ls -lh /swapfile
   grep swap /etc/fstab
   swapon --show
   free -h

Sube el **pantallazo**\ :sup:`20`, como este:

.. image:: imagenes/us_ej_swapfile.png
   :scale: 70%

Tiene que verse:

* ``/swapfile`` con permisos ``-rw-------`` y de dueño root.
* La línea de ``/swapfile`` en ``/etc/fstab``.
* El archivo y la partición en ``swapon --show``, después de reiniciar.
* La swap total en ``free -h``: 2 GB de la partición más 1 GB del archivo.

Cuando lo haya corregido el profesor, borra el clon.

Cuando termines los ejercicios y los haya corregido el profesor, borra las máquinas enlazadas, pero deja la original **MV Ubuntu Server 26.04**.

.. raw:: html

   <style>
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
