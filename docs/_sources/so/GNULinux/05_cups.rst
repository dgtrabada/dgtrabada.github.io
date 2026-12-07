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

Caso práctico: una impresora PDF compartida
===========================================

No tenemos impresoras de verdad, así que usamos una **impresora virtual** que, en lugar de imprimir, genera un PDF. El servidor es **compute-0-0** y los clientes **compute-0-1**, **compute-0-2** y **compute-0-3**.

El servidor
-----------

Instalamos CUPS y el backend que genera PDF:

.. code-block:: bash

  apt install cups printer-driver-cups-pdf

Buscamos el controlador de la impresora PDF y damos de alta la nuestra con ``lpadmin``. ``-p`` es el nombre, ``-v`` el backend, ``-m`` el controlador y ``-E`` la habilita y hace que acepte trabajos:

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

Para que los clientes puedan usarla hay que hacer dos cosas: que el servidor escuche por la red, no solo en ``localhost``, y que la impresora esté **compartida**:

.. code-block:: bash

  cupsctl --share-printers --remote-any
  lpadmin -p pdf-tuapellido -o printer-is-shared=true
  # comprobamos que escucha en el 631 de todas las direcciones
  ss -tlnp | grep 631

Los clientes
------------

En cada nodo basta con el cliente de CUPS y decirle cuál es el servidor en ``/etc/cups/client.conf``. Así ``lp`` manda los trabajos directamente a compute-0-0 y usa su impresora predeterminada:

.. code-block:: bash

  apt install cups-client
  echo "ServerName compute-0-0" > /etc/cups/client.conf
  lpstat -p -d
  echo "hola tunombre" | lp

En el servidor comprobamos que el trabajo ha llegado y que se ha generado el PDF:

.. code-block:: bash

  lpstat -W completed -o
  ls -R /var/spool/cups-pdf

El registro de páginas
----------------------

Cada trabajo impreso deja una línea en ``/var/log/cups/page_log``. Los primeros campos son siempre la impresora, el usuario y el número de trabajo, seguidos de la fecha entre corchetes y el número de páginas. Mira el tuyo con ``cat`` antes de procesarlo con AWK, porque el formato exacto depende de la versión de CUPS (se configura con ``PageLogFormat`` en ``/etc/cups/cups-files.conf``):

.. code-block:: bash

  cat /var/log/cups/page_log
  # usuarios y número de trabajos
  awk '{print $2}' /var/log/cups/page_log | sort | uniq -c
