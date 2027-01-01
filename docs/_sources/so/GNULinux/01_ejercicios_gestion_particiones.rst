***********************************
Ejercicios gestión de particiones
***********************************

Vídeo de ayuda: `particiones <https://mediateca.educa.madrid.org/video/3ehvjqglgqchzd3j>`__.

Vamos a crear cuatro particiones, montarlas y ver qué pasa cuando se monta una encima de otra. Haz los tres ejercicios seguidos, **sin apagar la máquina**: las particiones se guardan en el disco, pero las carpetas de ``/media`` y el teclado en español se pierden al apagar, porque es un live CD.

.. raw:: html

   <details class="ejercicio" id="ejercicio-1-crear-las-particiones-con-gparted"><summary>Ejercicio 1: crear las particiones con GParted</summary>

Crea cuatro particiones primarias con formato ext4 que ocupen cada una el 25% del disco duro.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/part_crear_paso1.png
         :alt: Paso 1: abrir GParted

      **Paso 1:** arranca una máquina virtual con un disco duro vacío (aquí, de 20 GB) y la ISO de drbl-live. Si no sabes cómo, está paso a paso en :ref:`Iniciar un live CD (drbl-live)`. En el escritorio, abre **GParted** con doble clic.

   .. container:: paso

      .. image:: imagenes/part_crear_paso2.png
         :alt: Paso 2: el disco vacío

      **Paso 2:** arriba a la derecha se ve en qué disco estamos: ``/dev/sda``, el primer disco. Está todo sin asignar (*unallocated*). El triángulo avisa de que al disco le falta hasta la tabla de particiones.

   .. container:: paso

      .. image:: imagenes/part_crear_paso3.png
         :alt: Paso 3: crear la tabla de particiones

      **Paso 3:** antes de hacer particiones hay que crear la tabla donde se apuntan: menú **Device / Create Partition Table...**

   .. container:: paso

      .. image:: imagenes/part_crear_paso4.png
         :alt: Paso 4: tipo msdos

      **Paso 4:** deja **msdos** (MBR), que admite como máximo 4 particiones primarias, justo las que necesitamos. Avisa de que se borra todo el disco: en este no hay nada. Pulsa **Apply**.

   .. container:: paso

      .. image:: imagenes/part_crear_paso5.png
         :alt: Paso 5: partición nueva

      **Paso 5:** el triángulo ya no está. Selecciona la línea del espacio sin asignar y pulsa el primer icono, **New** (partición nueva).

   .. container:: paso

      .. image:: imagenes/part_crear_paso6.png
         :alt: Paso 6: tamaño, tipo y formato

      **Paso 6:** en **New size** pon la cuarta parte del disco: 20 GB son 20480 MB, y entre 4 salen **5120**. Comprueba que pone **Primary Partition** y **ext4**, y pulsa **Add**.

   .. container:: paso

      .. image:: imagenes/part_crear_paso7.png
         :alt: Paso 7: la primera, pendiente

      **Paso 7:** ya se ve la primera, pero abajo aparece como operación **pendiente**: todavía no se ha escrito nada en el disco. Repite los pasos 5 y 6 con las demás.

   .. container:: paso

      .. image:: imagenes/part_crear_paso8.png
         :alt: Paso 8: las cuatro, pendientes

      **Paso 8:** en la última deja el tamaño que propone, que es lo que queda. Con las cuatro en la lista, pulsa el icono verde, **Apply**, para hacer los cambios de verdad.

   .. container:: paso

      .. image:: imagenes/part_crear_paso9.png
         :alt: Paso 9: confirmar

      **Paso 9:** pide confirmación, porque a partir de aquí no hay vuelta atrás. Pulsa **Apply**.

   .. container:: paso

      .. image:: imagenes/part_crear_paso10.png
         :alt: Paso 10: operaciones terminadas

      **Paso 10:** GParted crea cada partición y le da formato. Cuando ponga *All operations successfully completed*, pulsa **Close**.

   .. container:: paso

      .. image:: imagenes/part_crear_paso11.png
         :alt: Paso 11: las cuatro particiones

      **Paso 11:** las particiones ya tienen nombre: ``sda1``, ``sda2``, ``sda3`` y ``sda4``. ``sda`` es el disco y el número, la partición. Este es el **pantallazo 0**.


.. raw:: html

   <details class="entrega" id="entrega-particiones-1"><summary>Entrega: Ejercicio 1: crear las particiones con GParted</summary>

Sube el **pantallazo**\ :sup:`0` de cómo se ven las particiones en GParted, como este:

.. image:: imagenes/part_crear_paso11.png
   :scale: 50%

Tiene que verse:

* Las cuatro particiones, de ``sda1`` a ``sda4``, en ``ext4`` y del mismo tamaño.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-2-montar-las-particiones"><summary>Ejercicio 2: montar las particiones</summary>

Monta las cuatro particiones en cuatro carpetas de ``/media``, llamadas **carpeta1**, **carpeta2**, **carpeta3** y **carpeta4**, y crea una carpeta dentro de cada partición.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/part_montar_paso1.png
         :alt: Paso 1: hacerse root

      **Paso 1:** cierra GParted, abre una terminal y pon el teclado en español con ``setxkbmap -layout es``. Para montar hay que ser administrador, así que entramos como root con ``sudo su``. ``lsblk /dev/sda`` muestra las cuatro particiones; la columna *MOUNTPOINT* está vacía: ninguna está montada.

   .. container:: paso

      .. image:: imagenes/part_montar_paso2.png
         :alt: Paso 2: crear los puntos de montaje

      **Paso 2:** una partición no se puede usar hasta que se **monta**, es decir, hasta que se engancha a una carpeta. Esa carpeta es el punto de montaje y tiene que existir antes: creamos las cuatro con ``mkdir``.

   .. container:: paso

      .. image:: imagenes/part_montar_paso3.png
         :alt: Paso 3: montar las particiones

      **Paso 3:** ``mount`` necesita dos cosas: qué se monta (``/dev/sda1``) y dónde (``/media/carpeta1``). Si todo va bien, no dice nada. Con ``lsblk`` se comprueba: ahora cada partición tiene su carpeta.

   .. container:: paso

      .. image:: imagenes/part_montar_paso4.png
         :alt: Paso 4: comprobarlo con tree

      **Paso 4:** ``cd /media ; tree`` ejecuta los dos comandos seguidos. La carpeta ``lost+found`` no la hemos creado nosotros: la pone ext4 en cada partición para guardar lo que recupere después de un fallo. Si la ves, es que estás dentro de la partición. Este es el **pantallazo 1**.

   .. container:: paso

      .. image:: imagenes/part_montar_paso5.png
         :alt: Paso 5: una carpeta en cada partición

      **Paso 5:** creamos ``1PAR``, ``2PAR``, ``3PAR`` y ``4PAR``. Como las particiones están montadas, cada una se guarda **dentro de su partición**, no en el disco del sistema. Fíjate en esto, que es la clave del ejercicio siguiente.

   .. container:: paso

      .. image:: imagenes/part_montar_paso6.png
         :alt: Paso 6: df -h

      **Paso 6:** ``df -h`` muestra lo que está montado y el espacio que queda. Al final salen nuestras cuatro particiones, de 4,9 GB; las demás líneas son del propio live CD. Este es el **pantallazo 2**.

   .. container:: paso

      .. image:: imagenes/part_montar_paso7.png
         :alt: Paso 7: desmontar

      **Paso 7:** ``umount`` (sin la primera n) las suelta, y basta con decir la carpeta. Mira el ``tree``: las carpetas han quedado vacías. ``1PAR`` y las demás **no se han borrado**, siguen dentro de sus particiones. Si dice *target is busy*, es que tienes una terminal dentro de la carpeta: sal con ``cd /media``.


.. raw:: html

   <details class="entrega" id="entrega-particiones-2"><summary>Entrega: Ejercicio 2: montar las particiones</summary>

* **Pantallazo**\ :sup:`1`, como el paso 4. Tiene que verse el comando ``cd /media ; tree`` y las cuatro carpetas, cada una con su ``lost+found``.
* **Pantallazo**\ :sup:`2`, como el paso 6. Tiene que verse el comando ``df -h`` y las cuatro particiones montadas, cada una en su carpeta.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-3-montar-una-particion-encima-de-otra"><summary>Ejercicio 3: montar una partición encima de otra</summary>

Con todo desmontado, crea una carpeta con tu nombre dentro de ``/media/carpeta1`` y monta encima las cuatro particiones, una detrás de otra.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/part_encima_paso1.png
         :alt: Paso 1: una carpeta con tu nombre

      **Paso 1:** ahora no hay nada montado en ``carpeta1``. Crea dentro una carpeta con **tu nombre**: se guarda en la propia ``carpeta1``, no en ninguna partición.

   .. container:: paso

      .. image:: imagenes/part_encima_paso2.png
         :alt: Paso 2: montar sda1 encima

      **Paso 2:** montamos la primera partición en ``carpeta1``. Al hacer ``ls`` sale ``1PAR``, que estaba en ``sda1``, y tu carpeta ya no se ve. **No se ha borrado**: está tapada por la partición que acabas de montar encima. Este es el **pantallazo 3**.

   .. container:: paso

      .. image:: imagenes/part_encima_paso3.png
         :alt: Paso 3: montar sda2 encima

      **Paso 3:** montamos la segunda en el mismo sitio, sin desmontar la primera. Linux lo permite: ``sda2`` tapa a ``sda1`` y se ve ``2PAR``. Este es el **pantallazo 4**.

   .. container:: paso

      .. image:: imagenes/part_encima_paso4.png
         :alt: Paso 4: montar sda3 encima

      **Paso 4:** lo mismo con la tercera: se ve ``3PAR``. Siempre se ve **lo último que se ha montado**. Este es el **pantallazo 5**.

   .. container:: paso

      .. image:: imagenes/part_encima_paso5.png
         :alt: Paso 5: montar sda4 encima

      **Paso 5:** y con la cuarta, ``4PAR``. Este es el **pantallazo 6**.

   .. container:: paso

      .. image:: imagenes/part_encima_paso6.png
         :alt: Paso 6: las cuatro en la misma carpeta

      **Paso 6:** ``mount | grep carpeta1`` lo deja claro: las cuatro están montadas a la vez en ``/media/carpeta1``, una encima de otra, como cuatro hojas apiladas de las que solo ves la de arriba.

   .. container:: paso

      .. image:: imagenes/part_encima_paso7.png
         :alt: Paso 7: desmontar la de arriba

      **Paso 7:** cada ``umount`` quita solo la última. Al quitar ``sda4``, vuelve a verse ``3PAR``, que estaba debajo.

   .. container:: paso

      .. image:: imagenes/part_encima_paso8.png
         :alt: Paso 8: desmontar las demás

      **Paso 8:** faltan otras tres: en total hay que desmontar ``carpeta1`` **cuatro veces**. Al quitar la última, vuelve a aparecer la carpeta con tu nombre, que había estado ahí todo el tiempo. Este es el **pantallazo 7**.


.. raw:: html

   <details class="entrega" id="entrega-particiones-3"><summary>Entrega: Ejercicio 3: montar una partición encima de otra</summary>

Donde pone **tunombre** tiene que salir el tuyo.

* **Pantallazo**\ :sup:`3`, como el paso 2. Tiene que verse cómo creas la carpeta con **tu nombre** y que, al montar ``sda1``, sale ``1PAR`` en su lugar.
* **Pantallazo**\ :sup:`4`, como el paso 3. Tiene que verse ``2PAR``.
* **Pantallazo**\ :sup:`5`, como el paso 4. Tiene que verse ``3PAR``.
* **Pantallazo**\ :sup:`6`, como el paso 5. Tiene que verse ``4PAR``.
* **Pantallazo**\ :sup:`7`, como el paso 8. Tienen que verse los ``umount`` y, al final, la carpeta con **tu nombre**.

.. raw:: html

   </details>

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
