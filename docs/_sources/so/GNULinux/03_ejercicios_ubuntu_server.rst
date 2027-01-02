**************************
Ejercicios Ubuntu Server
**************************

En estos ejercicios vamos a practicar desde la línea de comandos lo visto en :ref:`Permisos en GNU/Linux` y :ref:`Usuarios y grupos GNU/Linux`, sobre una máquina virtual con Ubuntu Server.

.. raw:: html

   <details class="ejercicio" id="ejercicio-1-instalacion-de-ubuntu-server"><summary>Ejercicio 1: Instalación de Ubuntu Server</summary>


.. _instalacion_ubuntu_server:


Sigue los pasos en el siguiente visor (mueve la barra o usa los botones). Las capturas son de VirtualBox 7.2 y Ubuntu Server 26.04.1; en otras versiones puede cambiar alguna pantalla:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/us_inst_01.png
         :alt: Paso 1: nombre e imagen ISO

      **Paso 1:** descarga la ISO de **Ubuntu Server 26.04 LTS** de la `página de Ubuntu <https://ubuntu.com/download/server>`__. En VirtualBox, pulsa **Nueva**, llama a la máquina **MV Ubuntu Server 26.04**, elige la ISO en **ISO Image** y **desmarca** *Proceed with Unattended Installation* (instalación desatendida), que se marca sola. Si VirtualBox la detecta como Ubuntu 25.04, no importa. Pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/us_inst_02.png
         :alt: Paso 2: memoria y disco

      **Paso 2:** pon **4096 MB** de memoria, **2** procesadores y **200 GB** de disco. Pulsa **Siguiente** y después **Terminar**.

   .. container:: paso

      .. image:: imagenes/us_inst_03.png
         :alt: Paso 3: red NAT

      **Paso 3:** entra en **Configuración / Red** y pulsa **Expert** para ver todas las opciones. Deja la red en **NAT** y pulsa **Reenvío de puertos**.

   .. container:: paso

      .. image:: imagenes/us_inst_04.png
         :alt: Paso 4: reenvío de puertos

      **Paso 4:** añade una regla con el botón **+**: protocolo **TCP**, puerto anfitrión **2222**, IP invitado **10.0.2.10** y puerto invitado **22**. Así podrás entrar desde el anfitrión con ``ssh -p2222 tunombre@127.0.0.1``. No dejes vacía la IP del invitado: VirtualBox reenviaría a la 10.0.2.15, que es la que reparte su DHCP, y no llegarías a la máquina. Pulsa **Aceptar** en las dos ventanas.

   .. container:: paso

      .. image:: imagenes/us_inst_05.png
         :alt: Paso 5: iniciar la máquina

      **Paso 5:** pulsa **Iniciar**. En el menú de arranque elige **Try or Install Ubuntu Server** (si no tocas nada, arranca solo).

   .. container:: paso

      .. image:: imagenes/us_inst_06.png
         :alt: Paso 6: idioma

      **Paso 6:** con las flechas, elige **Español** y pulsa **Intro**.

   .. container:: paso

      .. image:: imagenes/us_inst_07.png
         :alt: Paso 7: teclado

      **Paso 7:** comprueba que la disposición y la variante son **Spanish** y pulsa **Hecho**.

   .. container:: paso

      .. image:: imagenes/us_inst_08.png
         :alt: Paso 8: tipo de instalación

      **Paso 8:** deja marcado **Ubuntu Server** y pulsa **Hecho**.

   .. container:: paso

      .. image:: imagenes/us_inst_09.png
         :alt: Paso 9: editar la IPv4

      **Paso 9:** la máquina ha recibido por DHCP la 10.0.2.15. Para poner una IP fija, entra en **enp0s3** y elige **Edit IPv4**.

   .. container:: paso

      .. image:: imagenes/us_inst_10.png
         :alt: Paso 10: IP fija

      **Paso 10:** cambia el método a **Manual** y escribe la subred **10.0.2.0/24**, la dirección **10.0.2.10**, la puerta de enlace **10.0.2.2** y el servidor de nombres **8.8.8.8**. Pulsa **Guardar**. Aunque hayas elegido el teclado español, el instalador escribe con el **americano**: la ``/`` está en la tecla del guion (``-``).

   .. container:: paso

      .. image:: imagenes/us_inst_11.png
         :alt: Paso 11: comprobar la IP

      **Paso 11:** comprueba que ahora pone **static 10.0.2.10/24** y pulsa **Hecho**. Deja vacío el proxy y, cuando termine la prueba de la réplica (*mirror*), pulsa **Hecho** otra vez.

   .. container:: paso

      .. image:: imagenes/us_inst_12.png
         :alt: Paso 12: Custom storage layout

      **Paso 12:** baja hasta **Custom storage layout**, márcalo con la **barra espaciadora** y pulsa **Hecho**.

   .. container:: paso

      .. image:: imagenes/us_inst_13.png
         :alt: Paso 13: crear una partición

      **Paso 13:** entra en **espacio disponible** y elige **Add GPT Partition**. Lo harás tres veces, una por partición.

   .. container:: paso

      .. image:: imagenes/us_inst_14.png
         :alt: Paso 14: partición /

      **Paso 14:** la primera, de **80G**, con formato **ext4** y montada en **/**. Pulsa **Crear**.

   .. container:: paso

      .. image:: imagenes/us_inst_15.png
         :alt: Paso 15: swap

      **Paso 15:** la segunda, de **2G** y con formato **swap**.

   .. container:: paso

      .. image:: imagenes/us_inst_16.png
         :alt: Paso 16: partición /home

      **Paso 16:** la tercera, con formato **ext4** y montada en **/home**. Deja vacío el tamaño para usar todo el espacio que queda.

   .. container:: paso

      .. image:: imagenes/us_inst_17.png
         :alt: Paso 17: resumen de particiones

      **Paso 17:** el resumen tiene que quedar así. Pulsa **Hecho** y, en el aviso de que se borrará el disco, **Continuar**.

   .. container:: paso

      .. image:: imagenes/us_inst_18.png
         :alt: Paso 18: usuario y nombre del servidor

      **Paso 18:** escribe **tunombre** como nombre y como usuario, **compute-0-0** como nombre del servidor y **alumno** como contraseña. Con el teclado americano, el guion está en la tecla del apóstrofo (``'``). Pulsa **Hecho** y, en la pantalla de Ubuntu Pro, deja **Skip for now** y pulsa **Continuar**.

   .. container:: paso

      .. image:: imagenes/us_inst_19.png
         :alt: Paso 19: servidor SSH

      **Paso 19:** marca **Instalar servidor OpenSSH** con la **barra espaciadora** y pulsa **Hecho**. En la lista de *snaps* no marques nada y pulsa **Hecho**.

   .. container:: paso

      .. image:: imagenes/us_inst_20.png
         :alt: Paso 20: reiniciar

      **Paso 20:** la instalación termina con las actualizaciones (*Updating system*), que tardan varios minutos: no apagues la máquina. Cuando el título cambie a **Installation complete!**, pulsa **Reiniciar ahora**. Si aparece *Please remove the installation medium*, pulsa **Intro**. Entra con **tunombre** y **alumno**; aquí el teclado ya es el español.

* Cuando termine la instalación, deja la configuración de red en ``/etc/netplan/00-installer-config.yaml`` así, sin ``dhcp6`` y sin atar la tarjeta a su **dirección MAC** (``match``, ``macaddress`` y ``set-name``):

  .. code-block:: yaml

    network:
      ethernets:
        enp0s3:
          addresses:
          - 10.0.2.10/24
          nameservers:
            addresses:
            - 8.8.8.8
          routes:
          - to: default
            via: 10.0.2.2
      version: 2

  Aplica el cambio y comprueba que sigues teniendo red:

  .. code-block:: bash

    root@compute-0-0:~# netplan apply
    root@compute-0-0:~# ip -4 a show enp0s3
    root@compute-0-0:~# ping -c2 8.8.8.8

  .. important::

     Hazlo **antes de clonar** la máquina. Los clones enlazados se crean generando **nuevas direcciones MAC**, así que con el ``match`` del instalador la configuración ya no coincide con la tarjeta del clon y este arranca **sin red**. El ``dhcp6`` sobra porque no usamos IPv6.

Vídeos Ubuntu 26.04:

* `Instalar Ubuntu Server 26.04 LTS <https://mediateca.educa.madrid.org/video/juftackhumstdaey>`_
* `Configuración ssh server Ubuntu Server 26.04 LTS <https://mediateca.educa.madrid.org/video/ba53lb6igw554eq2>`_
* `Exportar OVA <https://mediateca.educa.madrid.org/video/abo2552y3rtg5vyn>`_

Vídeos Ubuntu 24.04: `vídeo de instalación <https://mediateca.educa.madrid.org/video/jd2dvobosm9ekzsz>`_ , `vídeo de configuración ssh server + MobaXterm <https://mediateca.educa.madrid.org/video/i2z3z9s487z4jg55>`_, `vídeo ssh-copy.id <https://mediateca.educa.madrid.org/video/d7modxsrdcxzzdnm>`_ ,  `Gestión de usuarios <https://mediateca.educa.madrid.org/video/7koaa9my5wzg1zwq>`_

**Comprueba la instalación:**

* Comprueba las particiones:

  .. code-block:: bash

     sudo fdisk -l

  Sube el **pantallazo**\ :sup:`1`, como este:

  .. image:: imagenes/us_inst_entrega.png
     :alt: Salida de sudo fdisk -l con las particiones de 80 GB, 2 GB y 118 GB

  Tiene que verse:

  * el usuario **tunombre** y el servidor **compute-0-0**
  * las particiones de 80 GB, 2 GB (swap) y 118 GB

* Si no lo has hecho durante la instalación, instala el servidor SSH, conéctate desde el ordenador anfitrión y sube el **pantallazo**\ :sup:`2`, donde se vea la conexión.

.. important::

   Cuando termines, apaga la máquina y exporta **MV Ubuntu Server 26.04** a un archivo **OVA** (Archivo / Exportar servicio virtualizado). Guárdalo en un **USB externo**, no en el ordenador de clase, para no llenar su disco duro. Así tendrás la máquina recién instalada por si la necesitas más adelante (`vídeo <https://mediateca.educa.madrid.org/video/abo2552y3rtg5vyn>`__).

.. raw:: html

   </details>

.. tip::

   Cuando tengas que hacer los ejercicios del 2 al 11, hazlos en una **clonación enlazada** de **MV Ubuntu Server 26.04**: si algo sale mal, borras el clon y haces otro, sin tener que volver a instalar.

.. raw:: html

   <details class="ejercicio" id="ejercicio-2-usuarios-grupos-y-permisos"><summary>Ejercicio 2: Usuarios, grupos y permisos</summary>



Vídeo de ayuda: `Gestión de usuarios <https://mediateca.educa.madrid.org/video/7koaa9my5wzg1zwq>`__.

Vamos a hacer, **sin entorno gráfico**:

* Los grupos **GA** y **GB** y estos usuarios:

  * **tunombre1**, con contraseña tunombre1, dentro del grupo **GA**
  * **tunombre2**, con contraseña tunombre2, dentro del grupo **GA**
  * **tunombre3**, con contraseña tunombre3, dentro del grupo **GB**
  * **tunombre4**, con contraseña tunombre4, dentro del grupo **GB**

* En ``/home``, una carpeta **carpetaGA**, del usuario root y del grupo GA, con permisos de lectura, escritura y ejecución para los miembros del grupo y ninguno para los demás. Cada usuario intentará crear dentro su carpeta (**u1**, **u2**, **u3** y **u4**).
* Pasar a tunombre3 del grupo GB al grupo GA.
* Ver cómo se prepara la carpeta personal de los usuarios nuevos (``/etc/skel``) y poner un mensaje de bienvenida a tunombre3.

Sigue los pasos del visor. Debajo de cada captura tienes la explicación y los comandos, para copiarlos. Hazlo todo como root (``sudo -i``).

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/us2_1.png
         :alt: Paso 1: crear los grupos

      **Paso 1:** creamos los dos grupos. Cada grupo es una línea de ``/etc/group`` con el formato ``nombre:x:GID:miembros``. El **GID** es el número que identifica al grupo: el sistema trabaja con números, el nombre es para nosotros.

      .. code-block:: bash

         sudo -i
         groupadd GA
         groupadd GB
         tail -2 /etc/group

   .. container:: paso

      .. image:: imagenes/us2_2.png
         :alt: Paso 2: crear tunombre1

      **Paso 2:** creamos el primer usuario y le ponemos contraseña. ``passwd`` la pide dos veces y no muestra nada mientras escribes.

      * ``-m`` crea su carpeta personal, ``/home/tunombre1``.
      * ``-s /bin/bash`` le pone bash como intérprete de comandos.
      * ``-g GA`` hace que GA sea su **grupo principal**: los archivos que cree serán de ese grupo.

      .. code-block:: bash

         useradd -m -s /bin/bash -g GA tunombre1
         passwd tunombre1

   .. container:: paso

      .. image:: imagenes/us2_3.png
         :alt: Paso 3: crear los otros tres usuarios

      **Paso 3:** igual con los otros tres usuarios. Fíjate en el grupo de cada uno.

      .. code-block:: bash

         useradd -m -s /bin/bash -g GA tunombre2
         passwd tunombre2
         useradd -m -s /bin/bash -g GB tunombre3
         passwd tunombre3
         useradd -m -s /bin/bash -g GB tunombre4
         passwd tunombre4

   .. container:: paso

      .. image:: imagenes/us2_4.png
         :alt: Paso 4: comprobar /etc/passwd y /etc/group

      **Paso 4:** comprobamos. Cada usuario es una línea de ``/etc/passwd``: ``nombre:x:UID:GID:comentario:carpeta personal:shell``. El cuarto campo es el GID de su grupo principal: 1001 es GA y 1002 es GB. La contraseña no está aquí, sino cifrada en ``/etc/shadow``.

      En ``/etc/group`` el último campo está vacío porque solo lista los miembros que tienen el grupo como **secundario**. ``id`` muestra todo junto.

      .. code-block:: bash

         tail -4 /etc/passwd
         tail -2 /etc/group
         id tunombre1

   .. container:: paso

      .. image:: imagenes/us2_5.png
         :alt: Paso 5: crear carpetaGA

      **Paso 5:** creamos la carpeta, la hacemos del usuario root y del grupo GA (``chown usuario:grupo``) y le damos permisos **770**: ``7`` (rwx) para el dueño, ``7`` (rwx) para el grupo y ``0`` (nada) para los demás. ``ls -ld`` muestra la propia carpeta, no su contenido: ``drwxrwx--- root GA``.

      .. code-block:: bash

         mkdir /home/carpetaGA
         chown root:GA /home/carpetaGA
         chmod 770 /home/carpetaGA
         ls -ld /home/carpetaGA

   .. container:: paso

      .. image:: imagenes/us2_6.png
         :alt: Paso 6: tunombre1 y tunombre2 crean su carpeta

      **Paso 6:** entramos como tunombre1 y tunombre2 con ``su -`` (root no necesita su contraseña) y cada uno crea su carpeta. Pueden, porque son del grupo GA, que tiene rwx. ``exit`` vuelve a root.

      .. code-block:: bash

         su - tunombre1
         cd /home/carpetaGA
         mkdir u1
         exit
         su - tunombre2
         mkdir /home/carpetaGA/u2
         exit

   .. container:: paso

      .. image:: imagenes/us2_7.png
         :alt: Paso 7: tunombre3 y tunombre4 no pueden

      **Paso 7:** lo mismo con tunombre3 y tunombre4. **No pueden** ni entrar (``cd``) ni crear nada: son del grupo GB, así que para carpetaGA son «los demás», que no tienen ningún permiso. Como root, ``ls -la`` muestra que solo están ``u1`` y ``u2``, del grupo GA.

      .. code-block:: bash

         su - tunombre3
         cd /home/carpetaGA
         mkdir /home/carpetaGA/u3
         exit
         su - tunombre4
         mkdir /home/carpetaGA/u4
         exit
         ls -la /home/carpetaGA

   .. container:: paso

      .. image:: imagenes/us2_8.png
         :alt: Paso 8: pasar tunombre3 al grupo GA

      **Paso 8:** pasamos tunombre3 a GA cambiando su grupo principal con ``usermod -g``. En ``/etc/passwd`` su GID pasa de 1002 a 1001, y ahora sí puede crear ``u3``.

      No confundas ``-g`` con ``-aG``: ``usermod -aG GA tunombre3`` **añadiría** GA como grupo secundario, pero tunombre3 seguiría en GB. Si el usuario tenía una sesión abierta, el cambio se nota al volver a entrar.

      .. code-block:: bash

         usermod -g GA tunombre3
         id tunombre3
         tail -4 /etc/passwd
         su - tunombre3
         mkdir /home/carpetaGA/u3
         exit
         ls -l /home/carpetaGA

   .. container:: paso

      .. image:: imagenes/us2_9.png
         :alt: Paso 9: /etc/skel, el molde de la carpeta personal

      **Paso 9:** al crear un usuario con ``-m``, su carpeta personal es una **copia de** ``/etc/skel``. Si queremos que todos los usuarios nuevos tengan un archivo o unas preferencias (por ejemplo, unos alias en ``.bashrc``), lo ponemos en ``/etc/skel``. Lo probamos con un usuario nuevo, tunombre5, y luego lo borramos con su carpeta (``userdel -r``). A los usuarios que ya existen no les afecta.

      .. code-block:: bash

         ls -A /etc/skel
         echo 'Normas del servidor: no guardes archivos grandes' > /etc/skel/LEEME.txt
         useradd -m -s /bin/bash -g GB tunombre5
         ls -A /home/tunombre5
         cat /home/tunombre5/LEEME.txt
         userdel -r tunombre5

   .. container:: paso

      .. image:: imagenes/us2_10.png
         :alt: Paso 10: mensaje de bienvenida para tunombre3

      **Paso 10:** cada vez que el usuario abre una terminal bash, se ejecuta su ``~/.bashrc``. Añadimos al final del de tunombre3 tres comandos que muestran un saludo, el nombre de la máquina y la fecha. ``cat >> archivo <<'EOF'`` añade al archivo las líneas que escribas hasta ``EOF``. Después lo probamos con ``su tunombre3``.

      .. code-block:: bash

         cat >> /home/tunombre3/.bashrc <<'EOF'
         echo "Hola $USER"
         echo "Te encuentras en $(hostname)"
         date
         EOF
         tail -3 /home/tunombre3/.bashrc
         su tunombre3

Sube el **pantallazo**\ :sup:`1`, después del paso 4, como este:

.. image:: imagenes/us_ej2_entrega1.png

Tiene que verse:

* Los cuatro usuarios en ``/etc/passwd``, con el GID de su grupo.
* Los grupos GA y GB en ``/etc/group``.

Sube el **pantallazo**\ :sup:`2`, después del paso 7, como este:

.. image:: imagenes/us_ej2_entrega2.png

Tiene que verse:

* tunombre3 y tunombre4 sin permiso para entrar en carpetaGA ni crear su carpeta.
* Solo ``u1`` y ``u2`` dentro de carpetaGA.

Sube el **pantallazo**\ :sup:`3`, al terminar, con la salida de estos comandos, como este:

.. code-block:: bash

   id tunombre3
   ls -l /home/carpetaGA
   su tunombre3

.. image:: imagenes/us_ej2_entrega3.png

Tiene que verse:

* tunombre3 en el grupo GA.
* ``u3`` creada por tunombre3.
* El mensaje de bienvenida de tunombre3.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-3-sudo-y-permisos-especiales"><summary>Ejercicio 3: sudo y permisos especiales</summary>



Vídeos de ayuda: `bit setuid <https://mediateca.educa.madrid.org/video/blyluzp5zn31pil9>`__ y `sticky bit <https://mediateca.educa.madrid.org/video/ng5qlooz4vo5vbke>`__. Teoría: :ref:`visudo` y :ref:`Permisos especiales (setuid, setgid, sticky bit)`.

Seguimos con los usuarios y grupos del ejercicio 2: en **GA** están tunombre1, tunombre2 y tunombre3, y en **GB** solo tunombre4. Vamos a:

* Dejar que tunombre1 use ``sudo``, pero no tunombre2.
* Usar el bit **setuid** para que tunombre4 pueda ejecutar ``fdisk -l``.
* Crear una carpeta compartida con el **sticky bit**, en la que cada usuario solo pueda borrar sus propios archivos.

Sigue los pasos del visor. Debajo de cada captura tienes la explicación y los comandos, para copiarlos. Hazlo todo como root (``sudo -i``).

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/us3_1.png
         :alt: Paso 1: añadir tunombre1 a sudoers con visudo

      **Paso 1:** el archivo ``/etc/sudoers`` dice quién puede usar ``sudo``. No se edita directamente, sino con ``visudo``, que comprueba que no hay errores antes de guardar: un error en este archivo puede dejar a todos sin ``sudo``. ``EDITOR=vi`` hace que lo abra con ``vi``; en Ubuntu, si no, lo abre con nano. Para que sea siempre ``vi``: ``update-alternatives --config editor``.

      Busca la línea de ``root`` en **User privilege specification**, pon el cursor en ella y pulsa ``o`` para escribir en una línea nueva debajo. Añade la de tunombre1, pulsa ``Esc`` y guarda con ``:wq``. La línea quiere decir: tunombre1, en cualquier máquina, puede ejecutar como cualquier usuario y grupo cualquier comando.

      .. code-block:: bash

         sudo -i
         EDITOR=vi visudo

      .. code-block:: text

         tunombre1 ALL=(ALL:ALL) ALL

   .. container:: paso

      .. image:: imagenes/us3_2.png
         :alt: Paso 2: probar sudo con tunombre1 y tunombre2

      **Paso 2:** creamos un archivo en la carpeta de root y probamos a verla con ``sudo`` desde los dos usuarios. ``sudo`` pide la contraseña **del propio usuario** (tunombre1), no la de root, y a tunombre1 le deja. A tunombre2, que no está en ``sudoers``, ni siquiera le pide la contraseña: le dice que no.

      En Ubuntu, el usuario que se crea al instalar puede usar ``sudo`` porque está en el grupo **sudo** (``%sudo ALL=(ALL:ALL) ALL``, más abajo en el mismo archivo). Otra forma de dar ``sudo`` a un usuario es ``usermod -aG sudo usuario``.

      .. code-block:: bash

         touch /root/solo_root.txt
         su - tunombre1
         sudo ls /root
         exit
         su - tunombre2
         sudo ls /root
         exit

   .. container:: paso

      .. image:: imagenes/us3_3.png
         :alt: Paso 3: tunombre4 no puede usar fdisk

      **Paso 3:** como tunombre4, ``fdisk -l /dev/sda`` no puede leer el disco: ``Permission denied``. El programa sí lo puede ejecutar (``x`` para todos), pero se ejecuta con los permisos de tunombre4, y el disco solo lo puede leer root.

      .. code-block:: bash

         su - tunombre4
         whoami
         ls -l /sbin/fdisk
         fdisk -l /dev/sda
         exit

   .. container:: paso

      .. image:: imagenes/us3_4.png
         :alt: Paso 4: poner el bit setuid a fdisk

      **Paso 4:** el bit **setuid** hace que un programa se ejecute con los permisos de **su dueño**, no con los de quien lo lanza. Como ``fdisk`` es de root, cualquiera que lo ejecute lo hará como root. En ``ls -l`` aparece una ``s`` en lugar de la ``x`` del dueño: ``-rwsr-xr-x``. En número es un 4 delante: ``chmod 4755``.

      .. code-block:: bash

         chmod u+s /sbin/fdisk
         ls -l /sbin/fdisk

   .. container:: paso

      .. image:: imagenes/us3_5.png
         :alt: Paso 5: tunombre4 ya puede usar fdisk

      **Paso 5:** repetimos lo del paso 3. ``whoami`` sigue diciendo tunombre4, pero ``fdisk`` ya lee el disco, porque se ejecuta como root.

      .. code-block:: bash

         su - tunombre4
         whoami
         ls -l /sbin/fdisk
         fdisk -l /dev/sda
         exit

   .. container:: paso

      .. image:: imagenes/us3_6.png
         :alt: Paso 6: quitar el bit setuid

      **Paso 6:** dejar ``fdisk`` con setuid es peligroso: cualquier usuario podría ver y modificar las particiones. Por eso los programas con setuid son pocos y están muy vigilados (por ejemplo ``passwd``, que tiene que escribir en ``/etc/shadow``: míralo con ``ls -l /usr/bin/passwd``). Se lo quitamos y comprobamos que tunombre4 vuelve a no poder.

      .. code-block:: bash

         chmod u-s /sbin/fdisk
         ls -l /sbin/fdisk
         su - tunombre4 -c 'fdisk -l /dev/sda'

   .. container:: paso

      .. image:: imagenes/us3_7.png
         :alt: Paso 7: carpeta compartida con sticky bit

      **Paso 7:** creamos la carpeta compartida, de tunombre2 y del grupo GA, con todos los permisos para el dueño y el grupo y el **sticky bit** (el 1 delante de ``770``). En ``ls -ld`` aparece como una ``t`` al final; sale en mayúscula, ``T``, porque los demás no tienen ``x``.

      .. code-block:: bash

         mkdir /home/compartida
         chown tunombre2:GA /home/compartida
         chmod 1770 /home/compartida
         ls -ld /home/compartida

   .. container:: paso

      .. image:: imagenes/us3_8.png
         :alt: Paso 8: cada usuario crea un archivo

      **Paso 8:** tres usuarios del grupo GA crean un archivo cada uno. ``su - usuario -c 'orden'`` ejecuta una sola orden como ese usuario, sin quedarse en su sesión.

      .. code-block:: bash

         su - tunombre1 -c 'echo Hola de tunombre1 > /home/compartida/t1.txt'
         su - tunombre2 -c 'echo Hola de tunombre2 > /home/compartida/t2.txt'
         su - tunombre3 -c 'echo Hola de tunombre3 > /home/compartida/t3.txt'
         ls -l /home/compartida

   .. container:: paso

      .. image:: imagenes/us3_9.png
         :alt: Paso 9: tunombre3 puede leer y copiar, pero no borrar lo de otros

      **Paso 9:** entramos como tunombre3 y probamos con el archivo de tunombre1:

      * **Verlo**: sí, el archivo tiene ``r`` para el grupo.
      * **Copiarlo**: sí, porque se puede leer. La copia es de tunombre3.
      * **Borrarlo**: no, ``Operation not permitted``. Es lo que hace el sticky bit: en la carpeta solo puede borrar un archivo su dueño (o el dueño de la carpeta, o root).

      Su propio archivo, ``t3.txt``, sí lo puede borrar. ``rm -f`` borra sin preguntar.

      .. code-block:: bash

         su - tunombre3
         cd /home/compartida
         cat t1.txt
         cp t1.txt copia_t1.txt
         rm -f t1.txt
         rm -f t3.txt
         ls -l
         exit

   .. container:: paso

      .. image:: imagenes/us3_10.png
         :alt: Paso 10: sin sticky bit sí se puede borrar

      **Paso 10:** para ver la diferencia, quitamos el sticky bit (``chmod -t``) y repetimos: ahora tunombre3 **sí** borra el archivo de tunombre1. Borrar un archivo no depende de los permisos del archivo, sino de poder escribir en la **carpeta**, y el grupo GA tiene ``w`` en ella. Al final se lo volvemos a poner con ``chmod +t``. Es lo que tiene ``/tmp``: todos pueden escribir, pero nadie borra lo de los demás. Con ``ls -ld /tmp`` se ve ``drwxrwxrwt``, que en número es **1777**; aquí la ``t`` sale en minúscula porque los demás sí tienen ``x``.

      .. code-block:: bash

         chmod -t /home/compartida
         ls -ld /home/compartida
         su - tunombre3 -c 'rm -f /home/compartida/t1.txt'
         ls -l /home/compartida
         chmod +t /home/compartida

Sube el **pantallazo**\ :sup:`1`, después del paso 2, como este:

.. image:: imagenes/us_ej3_entrega1.png

Tiene que verse:

* tunombre1 ve el contenido de ``/root`` con ``sudo``.
* tunombre2 no puede usar ``sudo``.

Sube el **pantallazo**\ :sup:`2`, después del paso 5, como este:

.. image:: imagenes/us_ej3_entrega2.png

Tiene que verse:

* ``whoami`` con tunombre4.
* La ``s`` del setuid en ``/sbin/fdisk``.
* La información del disco que muestra ``fdisk``.

Sube el **pantallazo**\ :sup:`3`, después del paso 9, como este:

.. image:: imagenes/us_ej3_entrega3.png

Tiene que verse:

* tunombre3 lee y copia el archivo de tunombre1.
* El ``Operation not permitted`` al intentar borrarlo.
* La copia de tunombre3 y el archivo de tunombre1, que sigue ahí.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-4-listas-de-control-de-acceso"><summary>Ejercicio 4: Listas de control de acceso</summary>



Consulta :ref:`Listas de control de acceso (ACL)`. Usamos los usuarios y grupos del ejercicio 2: después de cambiar a tunombre3 de grupo, en **GA** están tunombre1, tunombre2 y tunombre3, y en **GB** solo tunombre4.

Vamos a crear una carpeta de informes del grupo GA en la que el grupo GB pueda leer pero no escribir, algo que no se puede hacer solo con ``chmod``.

* Crea la carpeta ``/home/informes``, de root y del grupo GA, con todos los permisos para el grupo, ninguno para los demás y el bit **setgid** (el 2 delante de ``770``), y comprueba que tunombre4 no puede entrar. Con el setgid, todo lo que se cree dentro será del grupo **GA**, el de la carpeta, y no del grupo principal de quien lo crea. En ``ls -ld`` se ve una ``s`` en la parte del grupo: ``drwxrws---``:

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

* Sube el **pantallazo**\ :sup:`1`, con la salida de los comandos anteriores y de:

  .. code-block:: bash

     ls -ld /home/informes
     getfacl /home/informes
     getfacl /home/informes/informe1.txt

  En la salida de ``getfacl``:

  * ``user::``, ``group::`` y ``other::`` son los permisos normales, los de ``chmod``.
  * ``group:GB:r-x`` es la ACL que hemos añadido, y las líneas ``default:`` son las que heredará lo que se cree dentro.
  * ``mask::`` es el **máximo** que pueden tener el grupo y las ACL; se calcula sola. Si una entrada tiene más permisos que la máscara, a su lado sale ``#effective:`` con los que de verdad se aplican. Pasa en ``informe1.txt``: GB hereda ``r-x``, pero se queda en ``r--``.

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

* Sube el **pantallazo**\ :sup:`2`, con la salida de estos comandos. Tiene que verse:

  * La entrada ``user:tunombre4:rw-`` en el ``getfacl``.
  * La línea ``Revisado por tunombre4`` dentro del informe.
  * El ``Permiso denegado`` del último comando, después de quitar la ACL.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-5-cuotas"><summary>Ejercicio 5: Cuotas</summary>



Vídeo de ayuda: `cuotas <https://mediateca.educa.madrid.org/video/145lrmv6eqsma3pi>`__. Teoría: :ref:`Añadir Quotas a los usuarios`.

Para este ejercicio utiliza un **nuevo clon enlazado** de la máquina que ya tiene los usuarios del ejercicio 2: en **GA** están tunombre1, tunombre2 y tunombre3, y en **GB** solo tunombre4. Vamos a:

* Activar las cuotas en la partición ``/home``.
* Poner a tunombre1 una cuota dura de 10 MB.
* Poner al grupo GB una cuota blanda de 5 MB y una dura de 10 MB.
* Comprobar qué pasa cuando un usuario intenta pasarse.

Sigue los pasos del visor. Debajo de cada captura tienes la explicación y los comandos, para copiarlos. Hazlo todo como root (``sudo -i``).

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/us5_1.png
         :alt: Paso 1: instalar quota

      **Paso 1:** instalamos el paquete ``quota``, que trae los comandos para gestionar las cuotas (``quotacheck``, ``quotaon``, ``setquota``, ``quota``, ``repquota``…).

      .. code-block:: bash

         sudo -i
         apt install -y quota

   .. container:: paso

      .. image:: imagenes/us5_2.png
         :alt: Paso 2: añadir usrquota y grpquota en /etc/fstab

      **Paso 2:** las cuotas se activan por sistema de archivos. Abrimos ``/etc/fstab`` y, en la línea de ``/home``, cambiamos ``defaults`` por ``defaults,usrquota,grpquota``: ``usrquota`` para las cuotas de usuario y ``grpquota`` para las de grupo. Deja el resto de la línea como está (tu UUID será otro).

      En ``vi``: ve a la línea con las flechas, pon el cursor justo después de ``defaults``, pulsa ``i`` para escribir, añade ``,usrquota,grpquota``, pulsa ``Esc`` y guarda y sal con ``:wq``. Si te equivocas, ``Esc`` y ``:q!`` sale sin guardar.

      .. code-block:: bash

         vi /etc/fstab

      .. code-block:: text

         /dev/disk/by-uuid/XXXX /home ext4 defaults,usrquota,grpquota 0 1

   .. container:: paso

      .. image:: imagenes/us5_3.png
         :alt: Paso 3: remontar /home

      **Paso 3:** para que el cambio se aplique sin reiniciar, avisamos a systemd de que ha cambiado el fstab y volvemos a montar ``/home``. ``findmnt`` muestra con qué opciones está montado: tienen que salir ``usrquota`` y ``grpquota``. Si sale algún error, revisa la línea del fstab.

      .. code-block:: bash

         systemctl daemon-reload
         mount -o remount /home
         findmnt /home

   .. container:: paso

      .. image:: imagenes/us5_4.png
         :alt: Paso 4: crear los ficheros de cuotas con quotacheck

      **Paso 4:** ``quotacheck`` recorre ``/home``, calcula lo que ocupa cada usuario y cada grupo, y lo guarda en dos ficheros nuevos, ``aquota.user`` y ``aquota.group``. Las opciones: ``-c`` crea los ficheros, ``-u`` usuarios, ``-g`` grupos y ``-m`` no hace falta desmontar.

      Puedes ignorar los avisos: ``Cannot stat() mounted device tmpfs`` sale en todos los comandos de cuotas y no afecta; el otro dice que ext4 tiene otra forma más moderna de llevar las cuotas, pero esta sigue funcionando.

      .. code-block:: bash

         quotacheck -cugm /home
         ls -l /home/aquota.*

   .. container:: paso

      .. image:: imagenes/us5_5.png
         :alt: Paso 5: activar las cuotas con quotaon

      **Paso 5:** activamos las cuotas de usuarios y grupos en ``/home`` y comprobamos que están en ``on``. Las de proyecto (``project``) no las usamos.

      .. code-block:: bash

         quotaon -ugv /home
         quotaon -pa

   .. container:: paso

      .. image:: imagenes/us5_6.png
         :alt: Paso 6: cuota dura de 10 MB para tunombre1

      **Paso 6:** ``setquota`` recibe cuatro límites y el punto de montaje: espacio blando, espacio duro, ficheros blando y ficheros duro. Un ``0`` es «sin límite». A tunombre1 le ponemos solo una cuota **dura** de 10 MB, que no podrá superar nunca. Si no se pone la ``M``, los números son KB: ``10M`` es lo mismo que ``10240``. También se puede hacer a mano, con ``edquota tunombre1``.

      ``quota -s`` muestra su uso en unidades legibles: ``space`` es lo que ocupa ahora, ``quota`` el límite blando y ``limit`` el duro (10240K = 10 MB).

      .. code-block:: bash

         setquota -u tunombre1 0 10M 0 0 /home
         quota -s -u tunombre1

   .. container:: paso

      .. image:: imagenes/us5_7.png
         :alt: Paso 7: cuota blanda y dura para el grupo GB

      **Paso 7:** al grupo GB le ponemos una cuota **blanda** de 5 MB y una **dura** de 10 MB. Cuenta todo lo que ocupan, juntos, los archivos del grupo GB. La blanda se puede pasar durante un **periodo de gracia** (7 días, se cambia con ``edquota -t``); la dura, nunca. Poner la blanda a la mitad de la dura es lo razonable: el usuario recibe el aviso antes de quedarse sin espacio de golpe.

      .. code-block:: bash

         setquota -g GB 5M 10M 0 0 /home
         quota -s -g GB

   .. container:: paso

      .. image:: imagenes/us5_8.png
         :alt: Paso 8: tunombre1 intenta escribir 20 MB

      **Paso 8:** entramos como tunombre1 e intentamos crear un fichero de 20 MB con ``dd`` (copia ceros de ``/dev/zero``). La escritura se corta con ``Disk quota exceeded`` y el fichero se queda a medias, por debajo de los 10 MB. ``exit`` vuelve a root.

      .. code-block:: bash

         su - tunombre1
         dd if=/dev/zero of=test.img bs=20M count=1
         ls -lh test.img
         quota -s
         exit

   .. container:: paso

      .. image:: imagenes/us5_9.png
         :alt: Paso 9: tunombre4 pasa la cuota blanda de GB

      **Paso 9:** ahora entramos con tunombre4, que es del grupo GB, y creamos un fichero de 6 MB. Pasa la cuota blanda (5 MB) pero no la dura (10 MB), así que se escribe entero. ``quota -s -g`` marca el límite pasado con un ``*`` y en ``grace`` aparecen los 7 días que tiene el grupo para bajar de 5 MB. Si no lo hace, la cuota blanda empezará a funcionar como dura.

      .. code-block:: bash

         su - tunombre4
         dd if=/dev/zero of=test.img bs=6M count=1
         ls -lh test.img
         quota -s -g
         exit

   .. container:: paso

      .. image:: imagenes/us5_10.png
         :alt: Paso 10: du y repquota

      **Paso 10:** como root, vemos lo que ocupa cada carpeta de ``/home`` y el informe de cuotas de los grupos. En ``repquota`` los bloques son de 1 KB. En la fila de GB, el ``+-`` indica que ha pasado el límite de espacio (``+``) pero no el de ficheros (``-``), y ``7days`` el periodo de gracia. Para ver el informe de los usuarios: ``repquota -vu /home``. Para verlo en MB: ``repquota -g --human-readable=m,k /home``, con las dos letras (espacio y ficheros); ojo, que redondea hacia arriba.

      .. code-block:: bash

         du -skh /home/*
         repquota -vg /home

Sube el **pantallazo**\ :sup:`1`, después del paso 6, como este:

.. image:: imagenes/us_ej5_entrega1.png

Tiene que verse:

* El comando ``setquota`` con la cuota de tunombre1.
* El límite duro (``limit``) de 10240K.

Sube el **pantallazo**\ :sup:`2`, después del paso 7, como este:

.. image:: imagenes/us_ej5_entrega2.png

Tiene que verse:

* El comando ``setquota`` con la cuota del grupo GB.
* El límite blando (``quota``) de 5120K y el duro (``limit``) de 10240K.

Sube el **pantallazo**\ :sup:`3`, al terminar, como el del paso 10:

.. image:: imagenes/us_ej5_entrega3.png

Tiene que verse:

* La carpeta de tunombre1 por debajo de 10 MB y la de tunombre4 con unos 6 MB.
* En ``repquota``, el grupo GB con ``+-`` y el periodo de gracia.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-6-raid-5-en-la-instalacion"><summary>Ejercicio 6: RAID 5 en la instalación</summary>



Vamos a instalar un Ubuntu Server con ``/home`` en un **RAID 5** por software, que crearemos desde el propio instalador. Después quitaremos un disco, comprobaremos que no se pierde nada y repararemos el RAID con ``mdadm``. Consulta la teoría de :ref:`RAID`.

Para este ejercicio **no** uses un clon: crea una máquina virtual nueva llamada **Ubuntu Server RAID**:

* 2048 MB de memoria y 2 procesadores.
* **5 discos duros** VDI reservados dinámicamente de **25 GB**, todos en el controlador **SATA**: ``RAID_1.vdi`` en el puerto 0, ``RAID_2.vdi`` en el 1, etc.
* La ISO de Ubuntu Server 26.04 en la unidad óptica.

El disco ``RAID_1.vdi`` (puerto SATA 0) será el del sistema y los otros cuatro formarán el RAID 5. VirtualBox arranca desde el disco del **puerto 0**, así que el sistema tiene que ir en ese disco. El instalador no muestra los discos por su nombre en VirtualBox ni en orden, sino como ``VBOX_HARDDISK_VB`` seguido del principio de su **UUID**: mira el UUID de ``RAID_1.vdi`` en **Herramientas / Medios** de VirtualBox para saber cuál es.

**Particiones en el instalador**

Instala Ubuntu Server como en el :ref:`Ejercicio 1 <instalacion_ubuntu_server>`, con el usuario **tunombre**, la contraseña **alumno** y el nombre de servidor **raid5**, pero con estas particiones:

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

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/raid_us_ej_instalado.png

Tiene que verse:

* ``/`` y la swap en ``sda``.
* ``/home`` en ``md5``, el RAID 5 formado por ``sdb``, ``sdc``, ``sdd`` y ``sde``.
* ``[UUUU]`` en ``/proc/mdstat``: los cuatro discos del RAID funcionan.
* El archivo **prueba.txt** dentro de las carpetas que has creado.

**Fallo de un disco y reparación**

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

Sube el **pantallazo**\ :sup:`2`, como este:

.. image:: imagenes/raid_us_ej_reparar.png

Tiene que verse:

* El disco nuevo sin particiones.
* El RAID degradado, ``[U_UU]``.
* ``mdadm: added /dev/sdc``.
* La reconstrucción en marcha (``recovery``).

Cuando termine la reconstrucción (unos minutos; síguela con ``watch cat /proc/mdstat``), comprueba el estado del RAID:

.. code-block:: bash

   mdadm --detail /dev/md5

Sube el **pantallazo**\ :sup:`3`, como este:

.. image:: imagenes/raid_us_ej_detail.png

Tiene que verse:

* ``State : clean`` y ``Active Devices : 4``.
* Los cuatro discos en ``active sync``.

Cuando termines y lo haya corregido el profesor, borra la máquina **Ubuntu Server RAID**.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-7-recuperar-la-contrasena-del-administrador"><summary>Ejercicio 7: Recuperar la contraseña del administrador</summary>

Vídeo de ayuda: `recuperar la contraseña <https://mediateca.educa.madrid.org/video/df391snkbvi1zqz1>`__.

Si se olvida la contraseña del administrador, se puede poner una nueva desde el modo de recuperación, sin conocer la anterior. Por eso es importante proteger el acceso físico a los equipos (y, si hace falta, poner contraseña a GRUB).

Vamos a resetear la contraseña del administrador. Hazlo en un **clon enlazado** de **MV Ubuntu Server 26.04**. Arranca la máquina y mantén pulsada la tecla **Mayúsculas** hasta que salga el menú de GRUB, que normalmente está oculto. Entramos en **Advanced options for Ubuntu**:

.. image:: imagenes/arranque_ej04_1.png

Elegimos la entrada **(recovery mode)**:

.. image:: imagenes/arranque_ej04_2.png

Y en el menú de recuperación entramos en **root** (consola de superusuario):

.. image:: imagenes/arranque_ej04_3.png

Debajo del menú aparece ``Press Enter for system maintenance``: pulsa **Intro** y ya eres root. Si pide la contraseña de root es porque en esa máquina root tiene una: en Ubuntu, por defecto, no la tiene.

Ponemos una contraseña nueva a **tunombre**, que es el usuario administrador, y reiniciamos. Si ``passwd`` da error porque el sistema de archivos está en modo solo lectura, ejecuta antes ``mount -o remount,rw /``.

.. code-block:: bash

   passwd tunombre
   reboot

Entra como **tunombre** con la contraseña nueva y comprueba cuándo se cambió:

.. code-block:: bash

   date
   sudo passwd -S tunombre

La fecha que sale detrás de la ``P`` es la del último cambio de contraseña: tiene que ser la de hoy. Después puedes volver a poner la contraseña anterior con ``sudo passwd tunombre``.

.. note::

   Si no consigues que salga el menú de GRUB con la tecla Mayúsculas y todavía puedes entrar en el sistema, haz que salga siempre. Cambia estas líneas en el archivo ``/etc/default/grub``:

   .. code-block:: bash

      GRUB_TIMEOUT_STYLE=menu
      GRUB_TIMEOUT=10

   Guarda los cambios, ejecuta ``sudo update-grub`` y reinicia con ``sudo reboot``.

Sube el **pantallazo**\ :sup:`1`, antes de reiniciar, como este:

.. image:: imagenes/us_ej7_passwd.png

Tiene que verse:

* Que eres **root** en la consola de recuperación.
* El comando ``passwd tunombre`` y el mensaje de que la contraseña se ha actualizado.

Sube el **pantallazo**\ :sup:`2`, después de entrar con la contraseña nueva, como este:

.. image:: imagenes/us_ej7_comprobar.png

Tiene que verse:

* Que has entrado como **tunombre**.
* La fecha de hoy en ``date`` y la misma en ``passwd -S tunombre``.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-8-instalacion-desatendida"><summary>Ejercicio 8: Instalación desatendida</summary>



Cuando hay que instalar muchos servidores iguales, no se contestan a mano las preguntas del instalador: se escriben las respuestas en un archivo y el instalador lo hace todo solo. Es una **instalación desatendida**.

El instalador de Ubuntu Server lee las respuestas de un archivo YAML llamado ``user-data``: idioma, teclado, usuario, discos, paquetes, órdenes que ejecutar al final… El archivo va dentro de un **CD de datos** (una ISO pequeña con la etiqueta ``CIDATA``) que se pone en una segunda unidad óptica. Al arrancar, el instalador encuentra el archivo, pide una sola confirmación y hace el resto.

**Preparar el archivo user-data**

Hazlo en tu **MV Ubuntu Server 26.04** (o en un clon). Al instalarla, el instalador guardó tus respuestas en formato autoinstall. Míralo para ver de dónde sale el formato:

.. code-block:: bash

   sudo cat /var/log/installer/autoinstall-user-data

Ahí aparecen tu usuario, la contraseña cifrada, la distribución del teclado, las particiones del disco con sus tamaños, etc. No lo copiamos entero: la parte de red y la de discos son de esta máquina (su MAC, su disco) y no servirían en otra. Escribimos uno más corto:

.. code-block:: bash

   mkdir ~/auto && cd ~/auto
   openssl passwd -6 alumno     # contraseña cifrada: copia la salida, empieza por $6$
   vi user-data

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

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/auto_user_data.png

Tiene que verse:

* El usuario y el nombre del servidor con *tunombre*.
* El disco con ``lvm`` y los paquetes ``tree`` y ``htop``.
* El ``late-commands`` que escribe el ``/etc/motd`` con *tunombre*.
* El archivo ``seed.iso``.

**Instalar la máquina nueva**

* Copia ``seed.iso`` al ordenador anfitrión: con MobaXterm, desde el panel de archivos de la izquierda, o con ``scp`` desde el anfitrión, como hiciste en el :ref:`Ejercicio 1 <instalacion_ubuntu_server>`:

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

Sube el **pantallazo**\ :sup:`2`, como este:

.. image:: imagenes/auto_instalada.png

Tiene que verse:

* El mensaje de ``/etc/motd`` con *tunombre*.
* El nombre del servidor, **tunombre-auto**.
* La raíz ``/`` en un volumen lógico (``lvm``).
* ``tree`` instalado.

Cuando lo haya corregido el profesor, borra la máquina **Ubuntu Server Auto**.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-9-mover-home-a-otro-disco-y-swap-en-un-archivo"><summary>Ejercicio 9: Mover /home a otro disco y swap en un archivo</summary>



Cuando ``/home`` se llena, una solución es pasarlo a un disco nuevo y más grande. Y si falta memoria de intercambio (swap), no hace falta reparticionar: se puede usar un **archivo** como swap. En los dos casos el cambio se hace permanente en ``/etc/fstab``.

Haz este ejercicio en un **nuevo clon enlazado** de **MV Ubuntu Server 26.04**. Antes de empezar, haz una **instantánea** del clon en VirtualBox: si te equivocas en ``/etc/fstab``, el sistema puede no arrancar y así vuelves atrás en un momento.

**Mover /home a un disco nuevo**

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

Edita ``/etc/fstab`` con ``vi``: **comenta** (con ``#`` delante) la línea de ``/home`` que hay y añade una nueva con el UUID de ``/dev/sdb1``:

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

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/us_ej_home.png

Tiene que verse:

* ``/home`` montado en ``sdb1``, el disco nuevo.
* En ``/etc/fstab``, la línea antigua comentada y la nueva con el UUID.
* ``df -h /home`` con ``/dev/sdb1``.

**Swap en un archivo**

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

Sube el **pantallazo**\ :sup:`2`, como este:

.. image:: imagenes/us_ej_swapfile.png

Tiene que verse:

* ``/swapfile`` con permisos ``-rw-------`` y de dueño root.
* La línea de ``/swapfile`` en ``/etc/fstab``.
* El archivo y la partición en ``swapon --show``, después de reiniciar.
* La swap total en ``free -h``: 2 GB de la partición más 1 GB del archivo.

Cuando lo haya corregido el profesor, borra el clon.

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-10-mantenimiento-del-servidor"><summary>Ejercicio 10: Mantenimiento del servidor</summary>



Te dejan a cargo de un servidor que ya funciona y tienes que mantenerlo: que se actualice solo y que no se rompa nada. La teoría está en :ref:`Mantenimiento del servidor`.

Haz este ejercicio en un **nuevo clon enlazado** de **MV Ubuntu Server 26.04**, con conexión a Internet.

**Actualizaciones**

Primero pon el servidor al día. La primera vez puede tardar varios minutos. Si dice que no puede bloquear ``/var/lib/dpkg/lock-frontend``, es que se está actualizando solo: espera un poco y repite.

.. code-block:: bash

   sudo apt update
   sudo apt upgrade
   sudo apt autoremove
   sudo reboot

Al volver a entrar, comprueba que las actualizaciones automáticas están activadas (los dos valores a ``"1"``) y cuándo les toca:

.. code-block:: bash

   cat /etc/apt/apt.conf.d/20auto-upgrades
   systemctl list-timers 'apt-daily*'

Con ``sudo vi /etc/apt/apt.conf.d/52tunombre`` crea tu propio archivo de configuración, para que el servidor se reinicie solo a las 4 de la mañana si algún parche lo necesita y quite lo que sobre:

.. code-block:: text

   Unattended-Upgrade::Automatic-Reboot "true";
   Unattended-Upgrade::Automatic-Reboot-Time "04:00";
   Unattended-Upgrade::Remove-Unused-Dependencies "true";

Comprueba que el sistema lo ha leído. Si te has dejado un ``;`` o unas comillas, saldrá un error:

.. code-block:: bash

   apt-config dump | grep Unattended-Upgrade::

Imagina ahora que una aplicación de la empresa solo funciona con la **primera versión** de ``wget`` que salió con Ubuntu 26.04. Mira las versiones disponibles e instala la más antigua, la última de la lista:

.. code-block:: bash

   apt policy wget
   sudo apt install wget=1.25.0-2ubuntu4

El problema es que las actualizaciones automáticas lo volverían a actualizar esta noche. Compruébalo con una **simulación**, congela el paquete y repítela:

.. code-block:: bash

   clear
   cat /etc/apt/apt.conf.d/52tunombre
   sudo unattended-upgrade --dry-run -v | grep upgraded
   sudo apt-mark hold wget
   apt-mark showhold
   sudo unattended-upgrade --dry-run -v | grep upgraded
   sudo apt upgrade

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/us_ej10_actualizaciones.png

Tiene que verse:

* Tu archivo ``52tunombre`` con las tres opciones.
* En la primera simulación, que ``wget`` se iba a actualizar (``Packages that will be upgraded: wget``).
* ``wget`` en la lista de paquetes congelados.
* En la segunda simulación, que ya no hay nada que actualizar.
* En ``apt upgrade``, ``wget`` en **No actualizando**.

No borres el clon: lo seguirás usando en este ejercicio.

**Analizar los logs**

El servidor lo apunta todo en ``/var/log``. Vamos a usar tuberías para sacar de ahí lo que nos interesa (:ref:`Analizar un log con tuberías`).

**¿Cuántos paquetes se han actualizado cada día?** Está en ``/var/log/dpkg.log``. Mira primero cómo son las líneas y añade un paso cada vez:

.. code-block:: bash

   grep " upgrade " /var/log/dpkg.log | tail -3
   grep " upgrade " /var/log/dpkg.log | tail -3 | cut -d" " -f1
   grep " upgrade " /var/log/dpkg.log | cut -d" " -f1 | sort | uniq -c

La última línea es de hoy: son los paquetes que has actualizado en el apartado anterior.

**¿Qué se ha hecho con sudo?** Cada ``sudo`` queda en ``/var/log/auth.log``, con el usuario y el comando. Saca los cinco más repetidos:

.. code-block:: bash

   grep "COMMAND=" /var/log/auth.log | tail -3
   grep -o "COMMAND=.*" /var/log/auth.log | tail -3
   grep -o "COMMAND=.*" /var/log/auth.log | sort | uniq -c | sort -nr | head -5

**¿Quién ha intentado entrar sin permiso?** Haz de atacante: desde el propio servidor, intenta entrar por SSH con dos usuarios que no existen. Escribe una contraseña cualquiera las tres veces que la pide, y con ``intruso1`` repítelo dos veces:

.. code-block:: bash

   ssh intruso1_tunombre@localhost
   ssh intruso1_tunombre@localhost
   ssh intruso2_tunombre@localhost

Busca los intentos en el log y cuenta cuántos hay de cada usuario. El nombre es la columna 9, separando por espacios:

.. code-block:: bash

   grep "Failed password for invalid user" /var/log/auth.log | tail -2
   grep "Failed password for invalid user" /var/log/auth.log | tail -2 | cut -d" " -f9
   grep "Failed password for invalid user" /var/log/auth.log | cut -d" " -f9 | sort | uniq -c

En un servidor conectado a Internet esta lista tendría cientos de nombres: por eso se usa fail2ban (:doc:`04_ssh`).

Para la entrega, ejecuta seguidas las tuberías terminadas:

.. code-block:: bash

   clear
   grep " upgrade " /var/log/dpkg.log | cut -d" " -f1 | sort | uniq -c
   grep -o "COMMAND=.*" /var/log/auth.log | sort | uniq -c | sort -nr | head -5
   grep "Failed password for invalid user" /var/log/auth.log | tail -2
   grep "Failed password for invalid user" /var/log/auth.log | cut -d" " -f9 | sort | uniq -c

Sube el **pantallazo**\ :sup:`2`, como este:

.. image:: imagenes/us_ej10_logs.png

Tiene que verse:

* Los paquetes actualizados cada día, con el día de hoy.
* Los cinco comandos más repetidos con ``sudo``.
* Los intentos de ``intruso1_tunombre`` (6) y de ``intruso2_tunombre`` (3).

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-11-el-informe-del-servidor"><summary>Ejercicio 11: El informe del servidor</summary>



Tu jefe quiere un resumen del servidor en un archivo de texto. Lo vas a hacer con lo que has visto en :doc:`07_comandos_avanzados`: cada apartado saca un dato con una tubería y lo añade a ``informe_tunombre.txt``.

Puedes usar el mismo clon del ejercicio 10. Hazlo todo como **tunombre**, en tu carpeta personal, sin ``sudo``. Monta cada tubería **poco a poco**: mira primero qué sale en pantalla y, cuando esté bien, repite el comando añadiendo la redirección al archivo.

.. important::

   ``>`` crea el archivo de nuevo y borra lo que tenía; ``>>`` añade al final. Solo el primer comando lleva ``>``. Si te equivocas, empieza el informe otra vez.

**Crear el informe**

**La cabecera**, con tu nombre, la fecha y el nombre del servidor. Lo que va dentro de ``$( )`` se ejecuta y se cambia por su resultado:

.. code-block:: bash

   echo "INFORME DE tunombre, $(date +%d/%m/%Y)" > informe_tunombre.txt
   echo "Servidor: $(hostname)" >> informe_tunombre.txt
   cat informe_tunombre.txt

**Los usuarios que pueden entrar.** En ``/etc/passwd`` hay muchos usuarios del sistema que no pueden iniciar sesión: su shell, la última columna, es ``nologin``, ``false`` o ``sync``. Los quitamos con ``grep -v`` y nos quedamos con el nombre (columna 1) y el shell (columna 7), separando por ``:``:

.. code-block:: bash

   cat /etc/passwd
   grep -vE "nologin|false|sync" /etc/passwd
   grep -vE "nologin|false|sync" /etc/passwd | cut -d: -f1,7 | sort

Cuando esté bien, añádelo al informe con un título:

.. code-block:: bash

   echo "--- Usuarios que pueden entrar" >> informe_tunombre.txt
   grep -vE "nologin|false|sync" /etc/passwd | cut -d: -f1,7 | sort >> informe_tunombre.txt

**Las particiones, de más llena a menos.** ``df -h`` separa las columnas con varios espacios, y ``cut`` contaría cada espacio como una columna. ``tr -s " "`` los junta en uno solo. El porcentaje de uso es la columna 5 y el punto de montaje la 6:

.. code-block:: bash

   df -h
   df -h | grep "^/dev"
   df -h | grep "^/dev" | tr -s " "
   df -h | grep "^/dev" | tr -s " " | cut -d" " -f5,6 | sort -nr

.. code-block:: bash

   echo "--- Particiones, de más llena a menos" >> informe_tunombre.txt
   df -h | grep "^/dev" | tr -s " " | cut -d" " -f5,6 | sort -nr >> informe_tunombre.txt

**Las cinco carpetas que más ocupan en /var**, en MB. Como no eres root, ``du`` da errores en las carpetas que no puedes leer. Los errores van por otra salida, la 2: con ``2> /dev/null`` los descartamos. Por eso los tamaños son aproximados:

.. code-block:: bash

   du -sm /var/*
   du -sm /var/* 2> /dev/null
   du -sm /var/* 2> /dev/null | sort -nr | head -5

.. code-block:: bash

   echo "--- Lo que más ocupa en /var (MB)" >> informe_tunombre.txt
   du -sm /var/* 2> /dev/null | sort -nr | head -5 >> informe_tunombre.txt

Mira el informe terminado:

.. code-block:: bash

   clear
   cat informe_tunombre.txt

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/us_ej11_informe.png

Tiene que verse:

* La cabecera, con tu nombre y la fecha.
* Los usuarios que pueden entrar, con su shell.
* Las particiones, de más llena a menos.
* Las cinco carpetas de ``/var``, de mayor a menor.

**Proponer un cambio con sed y diff**

Quieres proponer que SSH escuche en el puerto 2222. En vez de tocar la configuración del servidor, haces una **copia cambiada** y enseñas la diferencia.

``sed`` sustituye un texto por otro y saca el resultado por pantalla, sin modificar el original. Lo guardamos en ``sshd_tunombre`` y con ``diff`` vemos qué líneas cambian: ``<`` es la del original y ``>`` la de la copia. El último comando enseña la configuración que cuenta, sin los comentarios (``^#``) ni las líneas vacías (``^$``):

.. code-block:: bash

   clear
   sed "s/#Port 22/Port 2222/" /etc/ssh/sshd_config > sshd_tunombre
   diff /etc/ssh/sshd_config sshd_tunombre
   grep -vE "^#|^$" sshd_tunombre

Sube el **pantallazo**\ :sup:`2`, como este:

.. image:: imagenes/us_ej11_diff.png

Tiene que verse:

* En el ``diff``, una sola línea distinta: ``#Port 22`` en el original y ``Port 2222`` en tu copia.
* ``Port 2222`` en la configuración sin comentarios.

.. raw:: html

   </details>

Cuando termines los ejercicios y los haya corregido el profesor, borra las máquinas enlazadas, pero deja la original **MV Ubuntu Server 26.04**.

.. raw:: html

   <style>
   .pasos-control { display: flex; align-items: center; gap: .6em; flex-wrap: wrap; margin: .6em 0; }
   .pasos-control input[type=range] { flex: 1; min-width: 12em; }
   .pasos-control button { padding: 3px 12px; border-radius: 5px; border: 1px solid rgba(128,128,128,.6);
                           background: transparent; color: inherit; cursor: pointer; }
   .pasos-control button:hover { background: rgba(128,128,128,.15); }
   .pasos-control span { font-weight: bold; min-width: 7em; }
   details.ejercicio{border:1px solid #ccc;border-radius:6px;margin:0 0 1em;padding:.4em 1em}
   details.ejercicio>summary>a,details.entrega>summary>a{color:inherit;text-decoration:none}
   details.ejercicio>summary>a:hover,details.entrega>summary>a:hover{text-decoration:underline}
   details.ejercicio>summary{font-size:1.4em;font-weight:bold;cursor:pointer;padding:.3em 0}
   details.ejercicio[open]>summary{border-bottom:1px solid #ccc;margin-bottom:.8em}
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
