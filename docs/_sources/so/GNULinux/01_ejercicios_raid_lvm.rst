*************************
Ejercicios RAID y LVM
*************************

.. raw:: html

   <details class="ejercicio" id="ejercicio-1-raid-0"><summary>Ejercicio 1: RAID 0</summary>

Vídeo de ayuda: `RAID 0 <https://mediateca.educa.madrid.org/video/e6i7h1y9rpbmsgd8>`__.

* Crea una máquina virtual con cinco discos duros nuevos, del mismo tamaño (con 2 GB cada uno es suficiente), y arráncala con drbl-live (ver :ref:`Iniciar un live CD (drbl-live)`):

  .. image:: imagenes/raid_ej01_discos.png

* Los RAID se crean con ``mdadm``. Así se haría un RAID 0 con **dos** discos; tú tienes que hacerlo con los **cinco**:

  .. code-block:: bash

     sudo su
     cat /proc/mdstat           # por si ya hay algún RAID
     mdadm --create /dev/md0 --level=raid0 --raid-devices=2 /dev/sda /dev/sdb
     mdadm --detail /dev/md0    # estado del RAID y de cada disco

* Formatéalo con la etiqueta **tunombre** (opción ``-L``), móntalo y ábrelo con gparted:

  .. code-block:: bash

     mkfs.ext4 -L tunombre /dev/md0
     mount /dev/md0 /mnt
     gparted /dev/md0 &

  Con cinco discos de 2 GB tienes un RAID de 10 GB: en un RAID 0 se suma todo el espacio, pero si falla un disco se pierde todo.

.. raw:: html

   <details class="entrega" id="entrega-raid0"><summary>Entrega: Ejercicio 1: RAID 0</summary>

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/raid0_entrega.png
   :scale: 50%

Tiene que verse:

* El RAID ``/dev/md0`` en gparted con la etiqueta **tunombre**.
* La salida de ``cat /proc/mdstat``, con el RAID 0 y los cinco discos.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-2-raid-1-con-disco-de-reserva"><summary>Ejercicio 2: RAID 1 con disco de reserva</summary>

Un RAID 1 es un **espejo**: los dos discos tienen lo mismo. Si añadimos un disco de **reserva** (*hot spare*), cuando falla uno la reconstrucción empieza sola, sin que nadie tenga que cambiar el disco.

* Crea otra máquina virtual con cuatro discos duros nuevos de 2 GB y arráncala con drbl-live (ver :ref:`Iniciar un live CD (drbl-live)`).

* Crea el espejo con ``/dev/sda`` y ``/dev/sdb``, y ``/dev/sdc`` de reserva. ``/dev/sdd`` lo dejamos para después. Cuando pregunte si quieres continuar, contesta ``y``:

  .. code-block:: bash

     sudo su
     mdadm --create /dev/md0 --level=raid1 --raid-devices=2 --spare-devices=1 /dev/sda /dev/sdb /dev/sdc
     mkfs.ext4 -L tunombre /dev/md0
     mount /dev/md0 /mnt
     mkdir /mnt/tuapellido

* Espera a que ``cat /proc/mdstat`` ponga ``[UU]``, una **U** por cada disco que funciona, sin barra de progreso. La ``(S)`` marca el disco de reserva (*spare*).

* Simula la avería de ``/dev/sda``. La ``(F)`` marca el disco averiado (*failed*) y el de reserva ocupa su sitio solo. La carpeta sigue ahí mientras tanto:

  .. code-block:: bash

     clear
     cat /proc/mdstat
     mdadm /dev/md0 --fail /dev/sda
     cat /proc/mdstat
     ls /mnt

  Haz ahora el **pantallazo 2**.

* Cuando termine la reconstrucción, saca el disco averiado y añade ``/dev/sdd``, que queda como nueva reserva:

  .. code-block:: bash

     clear
     mdadm /dev/md0 --remove /dev/sda
     mdadm /dev/md0 --add /dev/sdd
     cat /proc/mdstat
     ls /mnt
     lsblk -o NAME,SIZE,LABEL /dev/md0

.. raw:: html

   <details class="entrega" id="entrega-raid1"><summary>Entrega: Ejercicio 2: RAID 1 con disco de reserva</summary>

Sube el **pantallazo**\ :sup:`2`, como este:

.. image:: imagenes/raid1_fallo.png
   :scale: 50%

Tiene que verse:

* El RAID antes del fallo, con ``sdc`` de reserva ``(S)``.
* ``sda`` averiado ``(F)`` después del ``--fail``. Si la barra de reconstrucción ya ha terminado, no pasa nada.
* La carpeta **tuapellido**.

Sube el **pantallazo**\ :sup:`3`, como este:

.. image:: imagenes/raid1_reserva.png
   :scale: 50%

Tiene que verse:

* ``sda`` fuera del RAID y ``sdd`` como nueva reserva ``(S)``.
* ``[UU]``, con los dos discos del espejo funcionando.
* La carpeta **tuapellido** y la etiqueta **tunombre**.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-3-raid-5"><summary>Ejercicio 3: RAID 5</summary>

Vídeo de ayuda: `RAID 5 <https://mediateca.educa.madrid.org/video/49jooqeigvolxbtn>`__.

Vamos a crear un RAID 5, quitarle un disco como si se hubiera averiado y recuperarlo con uno nuevo **sin perder los datos**.

Los pantallazos de la entrega se hacen por el camino: cada paso indica cuándo toca.

Sigue los pasos en el siguiente visor (mueve la barra o usa los botones):

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/raid5_p1.png
         :alt: Paso 1: cinco discos duros virtuales

      **Paso 1:** crea otra máquina virtual con cinco discos duros nuevos del mismo tamaño y arráncala con drbl-live (ver :ref:`Iniciar un live CD (drbl-live)`). Con 2 GB por disco es suficiente: cuanto más pequeños, menos tarda la recuperación.

   .. container:: paso

      .. image:: imagenes/raid5_p2.png
         :alt: Paso 2: crear el RAID 5

      **Paso 2:** abre una terminal y crea el RAID 5 con los cinco discos:

      .. code-block:: bash

         sudo su
         cd /
         mdadm --create /dev/md0 --level=raid5 --raid-devices=5 /dev/sda /dev/sdb /dev/sdc /dev/sdd /dev/sde
         cat /proc/mdstat

      Mientras se construye verás ``[UUUU_]`` y una barra de progreso. Es normal: ya se puede usar. Al terminar pone ``[UUUUU]``, una **U** por cada disco que funciona.

   .. container:: paso

      .. image:: imagenes/raid5_p3.png
         :alt: Paso 3: formatear con la etiqueta tunombre

      **Paso 3:** formatea el RAID con la etiqueta **tunombre**, móntalo en ``/media`` y ábrelo con gparted:

      .. code-block:: bash

         mkfs.ext4 -L tunombre /dev/md0
         mount /dev/md0 /media
         gparted /dev/md0 &

      Con cinco discos de 2 GB quedan 8 GB: el espacio de un disco se dedica a la **paridad**. Haz ahora el **pantallazo 4**.

   .. container:: paso

      .. image:: imagenes/raid5_p4.png
         :alt: Paso 4: crear la carpeta tuapellido

      **Paso 4:** cierra gparted y crea una carpeta llamada **tuapellido**. Haz ahora el **pantallazo 5**:

      .. code-block:: bash

         mkdir /media/tuapellido
         ls /media
         df -h /media

   .. container:: paso

      .. image:: imagenes/raid5_p5.png
         :alt: Paso 5: quitar un disco

      **Paso 5:** simula la avería de un disco: apaga la máquina virtual y quita uno, por ejemplo ``raid_3.vdi``.

   .. container:: paso

      .. image:: imagenes/raid5_p6.png
         :alt: Paso 6: activar el RAID con un disco menos

      **Paso 6:** arranca otra vez con drbl-live. El RAID ya no se llama ``md0``, sino ``md127``, y como le falta un disco aparece **inactive**. Actívalo con los cuatro que quedan y comprueba que los datos siguen ahí:

      .. code-block:: bash

         sudo su
         cd /
         cat /proc/mdstat            # md127 : inactive
         mdadm --run /dev/md127      # lo activa aunque falte un disco
         cat /proc/mdstat
         mount /dev/md127 /media
         ls /media

      El hueco de ``[UU_UU]`` es el disco que falta: el RAID está **degradado**. Funciona, pero si falla otro disco se pierde todo. Haz ahora el **pantallazo 6**.

   .. container:: paso

      .. image:: imagenes/raid5_p7.png
         :alt: Paso 7: añadir un disco nuevo

      **Paso 7:** apaga la máquina virtual y añade un disco nuevo, con la misma capacidad que los otros, llamado **tuapellido**.

   .. container:: paso

      .. image:: imagenes/raid5_p8.png
         :alt: Paso 8: buscar el disco nuevo

      **Paso 8:** arranca y busca cuál es el disco nuevo: es el único que sale **sin etiqueta**, porque los otros cuatro ya son del RAID. Aquí es ``/dev/sdc``:

      .. code-block:: bash

         sudo su
         cd /
         lsblk -d -o NAME,SIZE,LABEL
         cat /proc/mdstat

      Si ``md127`` sale **inactive**, actívalo como en el paso 6.

   .. container:: paso

      .. image:: imagenes/raid5_p9.png
         :alt: Paso 9: añadir el disco al RAID

      **Paso 9:** añade el disco nuevo al RAID. La recuperación empieza sola: lo que había en el disco perdido se calcula con los datos y la paridad de los otros cuatro.

      .. code-block:: bash

         mdadm /dev/md127 --add /dev/sdc
         watch cat /proc/mdstat      # para salir, Ctrl+C

   .. container:: paso

      .. image:: imagenes/raid5_p10.png
         :alt: Paso 10: el RAID recuperado

      **Paso 10:** cuando vuelva a poner ``[UUUUU]``, el RAID está recuperado. Móntalo y comprueba que la carpeta sigue ahí. Haz ahora el **pantallazo 7**:

      .. code-block:: bash

         cat /proc/mdstat
         mount /dev/md127 /media
         ls /media
         df -h /media

.. raw:: html

   <details class="entrega" id="entrega-raid5"><summary>Entrega: Ejercicio 3: RAID 5</summary>

Sube el **pantallazo**\ :sup:`4`, como este:

.. image:: imagenes/raid5_p3.png
   :scale: 50%

Tiene que verse:

* El RAID ``/dev/md0`` en gparted.
* La etiqueta **tunombre**.

Sube el **pantallazo**\ :sup:`5`, como este:

.. image:: imagenes/raid5_p4.png
   :scale: 50%

Tiene que verse:

* La carpeta **tuapellido**.
* ``/dev/md0`` montado en ``/media``.

Sube el **pantallazo**\ :sup:`6`, como este:

.. image:: imagenes/raid5_p6.png
   :scale: 50%

Tiene que verse:

* El RAID activado con ``mdadm --run``.
* ``[UU_UU]``, con un disco menos.
* La carpeta **tuapellido**.

Sube el **pantallazo**\ :sup:`7`, como este:

.. image:: imagenes/raid5_p10.png
   :scale: 50%

Tiene que verse:

* ``[UUUUU]``, con los cinco discos.
* La carpeta **tuapellido**.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-4-lvm"><summary>Ejercicio 4: LVM</summary>

Vamos a juntar el espacio de cuatro discos en un solo volumen (la teoría está en :doc:`/hardware/raid`). Crea una máquina virtual con cuatro discos duros nuevos de 2 GB, arráncala con drbl-live (ver :ref:`Iniciar un live CD (drbl-live)`). En la terminal, hazte root con ``sudo su``.

**1. Preparar los discos.** Crea en cada disco una partición de 1 GB de tipo ``8e`` (Linux LVM). Empieza por ``/dev/sda``:

.. code-block:: bash

   fdisk /dev/sda

Dentro de ``fdisk``, escribe estas respuestas, cada una seguida de Intro:

.. code-block:: text

   n        partición nueva
   p        primaria
   1        número de partición
   2048     primer sector
   +1G      tamaño
   t        cambiar el tipo
   8e       Linux LVM
   w        guardar y salir

Repítelo con ``/dev/sdb``, ``/dev/sdc`` y ``/dev/sdd``, y comprueba con ``lsblk`` que los cuatro discos tienen su partición.

**2. Volúmenes físicos (PV).** Marca las cuatro particiones para que LVM pueda usarlas:

.. code-block:: bash

   pvcreate /dev/sda1 /dev/sdb1 /dev/sdc1 /dev/sdd1
   pvs        # tienen que salir los cuatro; con pvdisplay se ven más detalles

**3. Grupo de volúmenes (VG).** Junta los cuatro volúmenes físicos en un grupo, que es de donde se reparte el espacio. Lo creamos como **GrupoLVM** y después lo renombramos a **DatosLVM**:

.. code-block:: bash

   vgcreate GrupoLVM /dev/sda1 /dev/sdb1 /dev/sdc1 /dev/sdd1
   vgrename GrupoLVM DatosLVM
   vgs        # 4 PV y casi 4 GB libres (VFree)

**4. Volumen lógico (LV).** Crea en el grupo el volumen **imagenes**. A partir de ahí se usa como una partición normal: se formatea, con la etiqueta **tunombre**, y se monta:

.. code-block:: bash

   lvcreate --name imagenes --size 3.9G DatosLVM
   lvs
   mkfs.ext4 -L tunombre /dev/DatosLVM/imagenes
   mount /dev/DatosLVM/imagenes /mnt

Comprueba el resultado: un volumen de 3,9 GB, más grande que cualquiera de los cuatro discos:

.. code-block:: bash

   vgs
   lsblk -o NAME,SIZE,LABEL /dev/DatosLVM/imagenes
   df -h /mnt

.. raw:: html

   <details class="entrega" id="entrega-lvm"><summary>Entrega: Ejercicio 4: LVM</summary>

Sube el **pantallazo**\ :sup:`8`, como este:

.. image:: imagenes/lvm_entrega.png
   :scale: 50%

Tiene que verse:

* El grupo **DatosLVM** con 4 volúmenes físicos.
* El volumen **imagenes** con la etiqueta **tunombre**.
* ``/dev/mapper/DatosLVM-imagenes`` montado en ``/mnt``.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-5-ampliar-el-lvm-y-hacer-una-instantanea"><summary>Ejercicio 5: Ampliar el LVM y hacer una instantánea</summary>

Seguimos con la máquina del Ejercicio 4: la gran ventaja de LVM es que un volumen lógico puede crecer añadiendo discos, y que podemos hacer **instantáneas** (*snapshots*) para volver atrás si algo sale mal.

.. _ampliar-el-volumen-logico:

**Ampliar el volumen lógico**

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

Sube el **pantallazo**\ :sup:`9`, como este:

.. image:: imagenes/lvm_ej04_ampliar.png

Tiene que verse:

* El grupo **DatosLVM** con 5 volúmenes físicos y espacio libre.
* El mensaje de ``lvextend`` de que el volumen lógico se ha ampliado.
* ``df -h`` con el nuevo tamaño de ``/dev/mapper/DatosLVM-imagenes``.
* La carpeta **tuapellido**.

.. _hacer-una-instantanea-y-volver-atras:

**Hacer una instantánea y volver atrás**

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

Sube el **pantallazo**\ :sup:`10`, como este:

.. image:: imagenes/lvm_ej04_instantanea.png

Tiene que verse:

* La instantánea **imagenes_snap** con origen **imagenes**.
* ``ls /mnt`` sin la carpeta **tuapellido** después de borrarla.
* La fusión de la instantánea al 100 %.
* La carpeta **tuapellido** recuperada.

Para borrar un LVM se va al revés de como se creó, primero el volumen lógico, luego el grupo y al final los volúmenes físicos: ``umount /mnt``, ``lvremove /dev/DatosLVM/imagenes``, ``vgremove DatosLVM`` y ``pvremove`` con cada partición (``/dev/sda1``, ``/dev/sdb1``…).

.. raw:: html

   </details>

Otras órdenes de mdadm
======================

.. raw:: html

   <details class="ejercicio" id="mdadm-montar-cambiar-disco-borrar"><summary>Montarlo al arrancar, cambiar un disco y borrar el RAID</summary>

**Montarlo al arrancar.** En un sistema instalado (en drbl-live no se guarda), guarda la configuración del RAID para que conserve el nombre ``md0``; si no, al reiniciar aparecerá como ``md127``:

.. code-block:: bash

   mdadm --detail --scan >> /etc/mdadm/mdadm.conf
   update-initramfs -u

Y añade a ``/etc/fstab`` una línea como esta:

.. code-block:: text

   /dev/md0  /punto_de_montaje  ext4  defaults  0  0

**Cambiar un disco defectuoso.** Primero se marca como averiado, después se saca y por último se añade el nuevo. Solo sirve en los RAID con redundancia (1, 5, 6…), no en el RAID 0:

.. code-block:: bash

   mdadm /dev/md0 --fail /dev/sdb
   mdadm /dev/md0 --remove /dev/sdb
   mdadm /dev/md0 --add /dev/sdf

**Borrar el RAID.** Se desmonta, se para y se borra de cada disco la información del RAID, para que no se vuelva a montar al reiniciar:

.. code-block:: bash

   umount /dev/md0
   mdadm --stop /dev/md0
   mdadm --zero-superblock /dev/sda /dev/sdb

.. raw:: html

   </details>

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
   details.ejercicio>summary{font-size:1.2em;font-weight:bold;cursor:pointer;padding:.3em 0}
   details.ejercicio[open]>summary{border-bottom:1px solid #ccc;margin-bottom:.8em}
   details.entrega{border:1px solid #ddd;border-left:4px solid #2a7ab0;border-radius:6px;margin:1em 0;padding:.3em 1em}
   details.entrega>summary>a{color:inherit;text-decoration:none}
   details.entrega>summary>a:hover{text-decoration:underline}
   details.entrega>summary{cursor:pointer;padding:.2em 0;font-weight:bold;color:#2a7ab0}
   details.entrega[open]>summary{border-bottom:1px solid #ddd;margin-bottom:.8em}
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
