****
CUPS
****

**CUPS** (*Common Unix Printing System*) es el sistema de impresión de GNU/Linux y de macOS. Un servidor CUPS recibe los trabajos de impresión, los guarda en una **cola**, los convierte al formato que entiende cada impresora (con unos programas llamados **filtros**) y se los manda (con los **backends**: USB, red, o un fichero PDF). Los clientes hablan con él por el protocolo **IPP** (*Internet Printing Protocol*), en el puerto **631**.

Las piezas que vamos a usar:

* **cupsd**: el servicio, que se gestiona con ``systemctl``.
* ``/etc/cups/cupsd.conf``: la configuración del servidor (en qué direcciones escucha y quién puede usarlo).
* ``/etc/cups/printers.conf``: las impresoras dadas de alta. No se edita a mano: se cambia con ``lpadmin``.
* ``/var/spool/cups``: la cola, donde esperan los trabajos.
* ``/var/log/cups``: los registros: ``access_log`` (peticiones), ``error_log`` (errores) y ``page_log`` (una línea por cada trabajo impreso, con el usuario y las páginas).
* Una interfaz web en ``http://localhost:631``.

Los comandos
============

.. list-table::
   :header-rows: 1

   * - Comando
     - Para qué sirve
   * - ``lpinfo -v`` / ``lpinfo -m``
     - Lista los backends (por dónde puede imprimir) y los controladores (modelos de impresora)
   * - ``lpadmin``
     - Da de alta, cambia y borra impresoras
   * - ``lp`` / ``lpr``
     - Manda un trabajo a imprimir
   * - ``lpstat``
     - Consulta las impresoras y la cola
   * - ``cancel``
     - Cancela un trabajo
   * - ``cupsdisable`` / ``cupsenable``
     - Pausa y reanuda una impresora: los trabajos siguen entrando en la cola, pero no se imprimen
   * - ``cupsreject`` / ``cupsaccept``
     - Rechaza y vuelve a aceptar trabajos nuevos
   * - ``cupsctl``
     - Cambia las opciones generales del servidor, como compartir las impresoras

Algunos ejemplos de ``lpstat`` y ``lp``:

.. code-block:: bash

  lpstat -p -d                  # impresoras, su estado y cuál es la predeterminada
  lpstat -o                     # trabajos en la cola
  lpstat -W completed -o        # trabajos ya terminados
  lp -d pdf-tuapellido fichero.txt   # imprimir en una impresora concreta
  echo "hola" | lp              # imprimir en la predeterminada lo que llega por la tubería
  cancel pdf-tuapellido-7       # cancelar el trabajo 7

El registro de páginas
======================

Cada trabajo impreso deja una línea en ``/var/log/cups/page_log``. Los primeros campos son siempre la impresora, el usuario y el número de trabajo, seguidos de la fecha entre corchetes y el número de páginas. Mira el tuyo con ``cat`` antes de procesarlo con AWK, porque el formato exacto depende de la versión de CUPS (se configura con ``PageLogFormat`` en ``/etc/cups/cups-files.conf``):

.. code-block:: bash

  cat /var/log/cups/page_log
  # usuarios y número de trabajos
  awk '{print $2}' /var/log/cups/page_log | sort | uniq -c

.. raw:: html

   <details class="ejercicio" id="ejercicio-1-una-impresora-pdf-compartida"><summary>Ejercicio 1: Una impresora PDF compartida</summary>

No tenemos impresoras de verdad, así que usamos una **impresora virtual** que, en lugar de imprimir, genera un PDF. Usamos las dos máquinas del :ref:`Ejercicio 1: SSH sin contraseña <ej_ssh_1>`, que ya están en la red interna y se conocen por su nombre: **compute-0-0** será el servidor de impresión y **compute-0-1** el cliente. Todo se hace como root y **tuapellido** es tu apellido.

.. _configurar-el-servidor-de-impresion:

**Configurar el servidor de impresión**

En compute-0-0, instala CUPS y el backend que genera PDF:

.. code-block:: bash

  apt install cups printer-driver-cups-pdf

Al instalarlo, Ubuntu ya crea una impresora llamada ``PDF``. Nosotros vamos a dar de alta la nuestra. Busca el controlador de la impresora PDF y crea la impresora con ``lpadmin``. ``-p`` es el nombre, ``-v`` el backend, ``-m`` el controlador y ``-E`` la habilita y hace que acepte trabajos:

.. code-block:: bash

  lpinfo -m | grep -i pdf
  lpadmin -p pdf-tuapellido -v cups-pdf:/ -m <el controlador que haya salido> -E
  # la hacemos predeterminada
  lpadmin -d pdf-tuapellido
  lpstat -p -d

Los PDF se guardan donde diga la línea ``Out`` de ``/etc/cups/cups-pdf.conf``. Para tenerlos todos juntos en el servidor, la cambiamos y reiniciamos CUPS:

.. code-block:: bash

  # en /etc/cups/cups-pdf.conf
  Out /var/spool/cups-pdf/${USER}

  systemctl restart cups

Para que el cliente pueda usarla hay que hacer dos cosas: que el servidor escuche por la red, no solo en ``localhost``, y que la impresora esté **compartida**:

.. code-block:: bash

  cupsctl --share-printers --remote-any
  lpadmin -p pdf-tuapellido -o printer-is-shared=true
  # comprobamos que escucha en el 631 de todas las direcciones
  ss -tlnp | grep 631

.. _configurar-el-cliente:

**Configurar el cliente**

En compute-0-1 basta con el cliente de CUPS y decirle cuál es el servidor en ``/etc/cups/client.conf``. Así ``lp`` manda los trabajos directamente a compute-0-0 y usa su impresora predeterminada:

.. code-block:: bash

  apt install cups-client
  echo "ServerName compute-0-0" > /etc/cups/client.conf
  lpstat -p -d
  echo "hola tunombre" | lp

En el servidor, comprueba que el trabajo ha llegado y que se ha generado el PDF:

.. code-block:: bash

  lpstat -W completed -o
  ls -R /var/spool/cups-pdf

Si el usuario que imprime en el cliente no existe en el servidor, cups-pdf guarda el PDF en ``/var/spool/cups-pdf/ANONYMOUS``.

.. raw:: html

   <details class="entrega" id="entrega-cups-impresora-compartida"><summary>Entrega: Ejercicio 1: Una impresora PDF compartida</summary>

Sube el **pantallazo**\ :sup:`1` en el que se vea la salida de estos comandos en **compute-0-1**:

.. code-block:: bash

   hostname
   lpstat -p -d
   echo "hola tunombre" | lp

Tiene que verse:

* Que estás en compute-0-1.
* La impresora **pdf-tuapellido** como predeterminada (es la del servidor).
* El identificador del trabajo que devuelve ``lp`` (``pdf-tuapellido-N``).

Sube el **pantallazo**\ :sup:`2` en el que se vea la salida de estos comandos en **compute-0-0**:

.. code-block:: bash

   hostname
   lpstat -W completed -o
   ls -R /var/spool/cups-pdf

Tiene que verse:

* Que estás en compute-0-0.
* El trabajo de compute-0-1 entre los terminados, con el mismo identificador.
* El PDF generado.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-2-gestionar-la-cola-de-impresion"><summary>Ejercicio 2: Gestionar la cola de impresión</summary>

Con la impresora del ejercicio 1, vamos a parar la impresora, dejar trabajos esperando en la cola, cancelar uno y reanudarla (consulta :ref:`Los comandos`).

En **compute-0-0**, pausa la impresora. Los trabajos siguen entrando en la cola, pero no se imprimen:

.. code-block:: bash

  cupsdisable pdf-tuapellido
  lpstat -p

En **compute-0-1**, manda tres trabajos:

.. code-block:: bash

  echo "Trabajo 1 de tunombre" | lp
  echo "Trabajo 2 de tunombre" | lp
  echo "Trabajo 3 de tunombre" | lp

En **compute-0-0**, comprueba que los tres están esperando, cancela el segundo con su identificador y comprueba que ha desaparecido de la cola:

.. code-block:: bash

  lpstat -o
  cancel pdf-tuapellido-N       # cambia N por el número del trabajo 2
  lpstat -o

Reanuda la impresora y comprueba que la cola se vacía y que aparecen dos PDF nuevos, los de los trabajos 1 y 3:

.. code-block:: bash

  cupsenable pdf-tuapellido
  lpstat -o
  ls -R /var/spool/cups-pdf

.. raw:: html

   <details class="entrega" id="entrega-cups-cola"><summary>Entrega: Ejercicio 2: Gestionar la cola de impresión</summary>

Sube el **pantallazo**\ :sup:`3` en el que se vean los comandos de **compute-0-0**, desde el ``cupsdisable`` hasta el último ``ls``.

Tiene que verse:

* La impresora **pdf-tuapellido** deshabilitada (*disabled*) en ``lpstat -p``.
* Los tres trabajos esperando en ``lpstat -o``.
* El ``cancel`` y la cola ya sin el trabajo 2.
* Después del ``cupsenable``, la cola vacía y dos PDF nuevos.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <style>
   details.ejercicio{border:1px solid #ccc;border-radius:6px;margin:0 0 1em;padding:.4em 1em}
   details.ejercicio>summary>a,details.entrega>summary>a{color:inherit;text-decoration:none}
   details.ejercicio>summary>a:hover,details.entrega>summary>a:hover{text-decoration:underline}
   details.ejercicio>summary{font-size:1.2em;font-weight:bold;cursor:pointer;padding:.3em 0}
   details.ejercicio[open]>summary{border-bottom:1px solid #ccc;margin-bottom:.8em}
   details.entrega{border:1px solid #ddd;border-left:4px solid #2a7ab0;border-radius:6px;margin:1em 0;padding:.3em 1em}
   details.entrega>summary{cursor:pointer;padding:.2em 0;font-weight:bold;color:#2a7ab0}
   details.entrega[open]>summary{border-bottom:1px solid #ddd;margin-bottom:.8em}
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
