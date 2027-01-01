************************************
Automatización de tareas y servicios
************************************

Comando at
==========

Permite indicar el momento en que se quiere ejecutar un trabajo ``at [opciones ] TIME`` , para ver los trabajos utilizamos ``at -l`` y para borrarlos ``at -d`` como se puede ver en el siguiente ejemplo:

.. code-block:: bash

  $ at 5:00 PM
  at> ls
  at> <EOT>
  job 16 at Tue Nov 14 17:00:00 2023
  $ at 7:00 PM
  at> ls
  at> <EOT>
  job 17 at Tue Nov 14 19:00:00 2023
  $ at -l
  16      Tue Nov 14 17:00:00 2023 a dani
  17      Tue Nov 14 19:00:00 2023 a dani
  $ at -d 16
  $ at -l
  17      Tue Nov 14 19:00:00 2023 a dani


Al ejecutar at pasamos a un nuevo prompt, que nos permite introducir comandos que se ejecutarán a la hora indicada. Para guardar trabajo y salir: **CTRL+D** (guarda el entorno), el trabajo no para aunque se cierre la sesión.

Más opciones:

.. code-block:: bash

 -f FILE  # indica un fichero donde se encuentran las acciones a realizar.

 HH:MM -> 12:54
 HH:MMAM/PM, -> 1:35PM
 HH:MM MMDDYY -> 1:35PM 122505
 now + num -> at now+2hours
 num puede ser minutos, horas, días, semanas, ...
 today, tomorrow -> 22:44tomorrow

Control de acceso: /etc/at.allow, /etc/at.deny

Crontab
=======

Cron se emplea para ejecución de trabajos periódicos, utilizamos el comando crontab para configurar los procesos a ejecutar , para modificarlo utilizaremos:

.. code-block:: bash

 crontab -e    #edita el fichero crontab
 crontab -l    #muestra el fichero crontab
 crontab -r    #borra el fichero crontab 

Ejemplo de lineas en el crontab:

.. code-block:: bash

 01 * * * *  date > ~/log
 02 4 * * *  /ruta/al/script.sh

Formato de Configuración: El formato general para programar tareas en crontab sigue este patrón: ``minuto hora díaDelMes mes díaDeLaSemana comando``.

* **minuto**: Minuto en el que se ejecutará la tarea (0-59).
* **hora**: Hora en la que se ejecutará la tarea (0-23).
* **díaDelMes**: Día del mes en el que se ejecutará la tarea (1-31).
* **mes**: Mes en el que se ejecutará la tarea (1-12).
* **díaDeLaSemana**: Día de la semana en el que se ejecutará la tarea (0-6, donde 0 es domingo).
* **comando**: Comando o script que se ejecutará.

Ejemplos:

.. code-block:: bash

 01 * * * *       Se ejecuta al minuto 1 de cada hora de todos los días
 15 8 * * *       A las 8:15 a.m. de cada día
 15 20 * * *      A las 8:15 p.m. de cada día
 00 5 * * 0       A las 5 a.m. todos los domingos
 * 5 * * Sun      Cada minuto de 5:00a.m. a 5:59a.m. todos los domingos
 45 19 1 * *      A las 7:45 p.m. del primero de cada mes
 01 * 20 7 *      Al minuto 1 de cada hora del 20 de julio
 10 1 * 12 1      A la 1:10 a.m. todos los lunes de diciembre
 00 12 16 * Wed   Al mediodía de los días 16 de cada mes y también todos los miércoles
 30 9 20 7 4      A las 9:30 a.m. del día 20 de julio y también todos los jueves de julio
 30 9 20 7 *      A las 9:30 a.m. del día 20 de julio sin importar el día de la semana
 20 * * * 6       Al minuto 20 de cada hora de los sábados
 20 * * 1 6       Al minuto 20 de cada hora de los sábados de enero

.. warning::

   Cuando se especifican a la vez el **día del mes** y el **día de la semana** (ninguno de los dos es \*), cron ejecuta la tarea cuando se cumple **uno u otro** (unión), no los dos a la vez. Por eso ``00 12 16 * Wed`` se ejecuta los días 16 **y además** todos los miércoles.

Ejemplo que se ejecute cada minuto:

.. code-block:: bash

 crontab -l
 * * * * * /root/encendido.sh

El programa cron se invoca cada minuto y ejecuta las tareas que sus campos se cumplan en ese preciso minuto.

Ejemplo de la utilización de rsync para hacer copias de seguridad

.. code-block:: bash

 rsync -av --delete /home/dani /media/dani/Backup/
 rsync -av --delete -e 'ssh -p22' dani@IP:/home/dani/ /media/dani/Backup/

Systemd
=======

**systemd** es el primer proceso que arranca el kernel, por eso tiene el **PID 1**, y se encarga de poner en marcha todos los demás. También los vigila mientras el equipo está encendido y los para al apagar.

.. image:: imagenes/systemd_arranque.png
   :alt: El kernel arranca systemd, systemd sigue un target y el target arranca los servicios

Cada cosa que maneja systemd es una **unidad** y se define en un archivo de texto. La extensión dice de qué tipo es:

* **.service**: un servicio, un programa que trabaja en segundo plano, como ``ssh`` o ``cron``.
* **.target**: un grupo de unidades que se arrancan juntas.
* **.timer**, **.mount**, **.socket**...: tareas programadas, puntos de montaje, conexiones...

.. raw:: html

   <details class="mas" id="systemd-antes"><summary>Qué había antes de systemd</summary>

Antes se usaba **init**, que arrancaba los servicios de uno en uno, con los scripts de ``/etc/init.d``. systemd arranca a la vez todo lo que puede y sabe qué servicio depende de otro. Ubuntu lo usa desde la versión 15.04 y hoy lo usan casi todas las distribuciones. Por eso ``/sbin/init`` es ahora un enlace a systemd:

.. code-block:: bash

   ls -l /sbin/init

.. raw:: html

   </details>

Los Targets
===========

Un **target** es un grupo de servicios: dice todo lo que tiene que estar en marcha. Los dos que más se usan son:

* **multi-user.target**: el sistema completo sin entorno gráfico, lo normal en un servidor.
* **graphical.target**: lo mismo, más el entorno gráfico.

.. code-block:: bash

   systemctl get-default                          # con qué target arranca el equipo
   sudo systemctl set-default multi-user.target   # desde el próximo arranque, sin gráfico
   sudo systemctl isolate multi-user.target       # cambia ahora mismo, sin reiniciar

.. raw:: html

   <details class="mas" id="systemd-runlevels"><summary>Los otros targets y los runlevels antiguos</summary>

Con init, los targets eran números, los *runlevels*. Todavía se usan en órdenes como ``init 6``:

.. list-table::
   :header-rows: 1
   :widths: 20 35 45

   * - Runlevel
     - Target
     - Qué es
   * - **0**
     - ``poweroff.target``
     - apagar
   * - **1**
     - ``rescue.target``
     - un solo usuario, para reparar el sistema
   * - **3** (y 2, 4)
     - ``multi-user.target``
     - multiusuario sin entorno gráfico
   * - **5**
     - ``graphical.target``
     - multiusuario con entorno gráfico
   * - **6**
     - ``reboot.target``
     - reiniciar

.. raw:: html

   </details>

Systemctl
=========

Los servicios se manejan con ``systemctl``, una orden y el nombre del servicio. Lo importante es distinguir lo que pasa **ahora** de lo que pasará **en cada arranque**:

.. image:: imagenes/systemd_systemctl.png
   :alt: start, stop, restart y reload actúan ahora; enable, disable, mask y unmask actúan en cada arranque

Son cosas independientes: un servicio puede estar en marcha y no arrancar solo mañana, o al revés. Para hacer las dos a la vez se añade ``--now``. Por ejemplo, con ``cron``:

.. code-block:: bash

   systemctl status cron                 # cómo está
   sudo systemctl stop cron              # lo para ahora; al reiniciar, vuelve
   sudo systemctl start cron             # lo arranca ahora
   sudo systemctl disable --now cron     # lo para ahora y ya no arrancará solo
   sudo systemctl enable --now cron      # lo arranca ahora y en cada arranque

En la salida de ``systemctl status`` hay que mirar dos líneas:

.. list-table::
   :header-rows: 1
   :widths: 20 30 50

   * - Línea
     - Qué pone
     - Qué significa
   * - **Loaded**
     - ``enabled`` / ``disabled``
     - si arrancará solo con el equipo
   * - **Active**
     - ``active (running)``
     - está en marcha
   * -
     - ``inactive (dead)``
     - está parado, o ya ha terminado su trabajo
   * -
     - ``failed``
     - ha fallado: el motivo se busca con ``journalctl``

.. raw:: html

   <details class="mas" id="systemctl-mas"><summary>Más opciones de systemctl</summary>

.. code-block:: bash

   systemctl list-units --type=service      # los servicios cargados
   systemctl list-unit-files                # todas las unidades y si están habilitadas
   systemctl --failed                       # las que han fallado
   systemctl is-active cron                 # solo dice si está en marcha
   systemctl is-enabled cron                # solo dice si arranca solo
   systemctl list-dependencies cron         # de qué depende
   systemctl show cron                      # todas sus propiedades
   systemctl cat cron                       # el contenido de su archivo

.. raw:: html

   </details>

El archivo de un servicio
^^^^^^^^^^^^^^^^^^^^^^^^^

Para crear un servicio propio se escribe un archivo ``.service`` en ``/etc/systemd/system/``. Tiene tres partes, y cada una contesta a una pregunta:

.. image:: imagenes/systemd_unidad.png
   :alt: Las tres partes de un archivo .service: Unit dice qué es, Service qué hace e Install cuándo arranca solo

Después de crear o cambiar el archivo hay que decirle a systemd que lo vuelva a leer:

.. code-block:: bash

   sudo systemctl daemon-reload

Las opciones que más se usan son:

.. list-table::
   :header-rows: 1
   :widths: 18 30 52

   * - Parte
     - Opción
     - Para qué sirve
   * - **[Unit]**
     - ``Description=``
     - el texto que sale en ``systemctl status``
   * -
     - ``After=``
     - arranca **después** de esa unidad; solo es el orden, no la arranca
   * -
     - ``Wants=``
     - arranca también esa unidad; si falla, este servicio sigue adelante
   * -
     - ``Requires=``
     - arranca también esa unidad y la necesita; se pone junto con ``After=``, y así, si falla, este servicio no arranca
   * - **[Service]**
     - ``ExecStart=``
     - el programa que se ejecuta, con la ruta completa
   * -
     - ``Type=``
     - ``simple`` (si no se pone nada): un programa que se queda en marcha. ``oneshot``: un script que hace su trabajo y termina
   * -
     - ``Restart=always``
     - si el programa termina, lo vuelve a arrancar
   * -
     - ``User=``
     - el usuario que lo ejecuta; si no se pone, root
   * - **[Install]**
     - ``WantedBy=``
     - el target que lo arranca cuando está habilitado, casi siempre ``multi-user.target``

.. raw:: html

   <details class="mas" id="systemd-unidad-mas"><summary>Más opciones y dónde están los archivos</summary>

* ``Before=``: lo contrario de ``After=``, arranca antes que esa unidad.
* ``Conflicts=``: no pueden estar en marcha las dos a la vez; al arrancar una, se para la otra.
* ``TimeoutStartSec=``: los segundos que espera a que arranque antes de darlo por fallado.
* ``RemainAfterExit=yes``: con ``oneshot``, el servicio sigue saliendo como activo aunque el script haya terminado.
* ``Type=forking``: para programas antiguos que se pasan ellos solos a segundo plano.
* ``Type=notify``: el programa avisa a systemd cuando está listo.

Los archivos pueden estar en tres sitios. Si el mismo archivo está en varios, gana el primero de esta lista:

#. **/etc/systemd/system/**: los que crea el administrador.
#. **/run/systemd/system/**: temporales, desaparecen al apagar.
#. **/usr/lib/systemd/system/**: los que traen los paquetes. No se tocan, porque al actualizar se pierden los cambios.

.. raw:: html

   </details>

Ejemplo de encadenamiento de servicios
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Queremos que el servicio **B** se ejecute cuando **A** haya terminado. El servicio A es un script que hace su trabajo y acaba, por eso es ``oneshot``:

.. code-block:: ini

   # /etc/systemd/system/servicioA.service
   [Unit]
   Description=Servicio A

   [Service]
   Type=oneshot
   ExecStart=/root/servicioA.sh

B dice que necesita a A y que va detrás:

.. code-block:: ini

   # /etc/systemd/system/servicioB.service
   [Unit]
   Description=Servicio B
   Requires=servicioA.service
   After=servicioA.service

   [Service]
   Type=oneshot
   ExecStart=/root/servicioB.sh

   [Install]
   WantedBy=multi-user.target

Solo hay que habilitar B con ``systemctl enable servicioB``: al arrancar, systemd ve que necesita a A, lo ejecuta primero, espera a que termine y después ejecuta B. Si A falla, B no se ejecuta.

Acceder a los registros del sistema
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

systemd guarda en el **journal** todo lo que escriben los servicios, y se lee con ``journalctl``. Si un servicio no arranca, el motivo está ahí:

.. code-block:: bash

   journalctl -u ssh                   # solo los mensajes de ese servicio
   journalctl -u ssh -n 20             # los 20 últimos
   journalctl -f                       # en directo, según van llegando (Ctrl + c para salir)
   journalctl -b                       # desde el último arranque
   journalctl -p err                   # solo los errores
   journalctl --since '30 min ago'     # la última media hora

Se pueden juntar: ``journalctl -u ssh -b -p err`` muestra los errores de ssh desde el último arranque.

.. raw:: html

   <details class="mas" id="journalctl-mas"><summary>Más opciones de journalctl</summary>

.. code-block:: bash

   journalctl --list-boots                                # los arranques que hay guardados
   journalctl -b -1                                       # el arranque anterior
   journalctl -k                                          # los mensajes del kernel
   journalctl _UID=1001                                   # los de un usuario
   journalctl _PID=2527                                   # los de un proceso
   journalctl /usr/sbin/NetworkManager                    # los de un programa
   journalctl --since yesterday --until '02:00'           # entre dos momentos
   journalctl --since '2026-12-01 08:00' --until '2026-12-01 14:30'
   journalctl --disk-usage                                # lo que ocupan en el disco

.. raw:: html

   </details>

Mantenimiento del servidor
==========================

Un servidor no se puede dejar solo: hay que ponerle los parches de seguridad, quitar lo que sobra y mirar los logs. Casi todo se puede automatizar.

Actualizaciones automáticas
^^^^^^^^^^^^^^^^^^^^^^^^^^^

A mano se actualiza con ``apt update`` y ``apt upgrade``. El paquete ``unattended-upgrades`` instala **solo**, cada día, los parches de seguridad. En Ubuntu Server ya viene activado, y lo ponen en marcha dos **temporizadores** de systemd:

.. image:: imagenes/actualizaciones_auto.png
   :alt: apt-daily.timer descarga la lista, apt-daily-upgrade.timer instala los parches y, si hace falta, se reinicia a las 04:00

.. code-block:: bash

   cat /etc/apt/apt.conf.d/20auto-upgrades     # los dos valores a "1": activado
   systemctl list-timers 'apt-daily*'          # cuándo toca y cuándo fue la última vez

Para cambiar algo se crea un archivo propio en ``/etc/apt/apt.conf.d/``, por ejemplo ``52tunombre``:

.. code-block:: text

   Unattended-Upgrade::Automatic-Reboot "true";              // reinicia si algún parche lo necesita
   Unattended-Upgrade::Automatic-Reboot-Time "04:00";        // a esa hora
   Unattended-Upgrade::Remove-Unused-Dependencies "true";    // quita lo que ya no hace falta

Y se comprueba con una simulación, que dice lo que haría sin hacerlo:

.. code-block:: bash

   sudo unattended-upgrade --dry-run -v

.. raw:: html

   <details class="mas" id="actualizaciones-mas"><summary>Más sobre las actualizaciones automáticas</summary>

* **Por qué el 52:** los archivos se leen en orden y, si una opción se repite, vale la última. Así el tuyo manda sobre ``50unattended-upgrades``, que es el del paquete y no se toca.
* **Ver la configuración que vale**, juntando todos los archivos: ``apt-config dump | grep Unattended-Upgrade``
* **Ver lo que ha hecho cada día:** ``/var/log/unattended-upgrades/unattended-upgrades.log``
* **Saber si falta reiniciar:** si existe el archivo ``/var/run/reboot-required``, hay un reinicio pendiente.
* **Si apt dice que no puede bloquear** ``/var/lib/dpkg/lock-frontend``, es que se está actualizando solo en ese momento. Espera a que termine; no borres ese archivo.

.. raw:: html

   </details>

Congelar un paquete
^^^^^^^^^^^^^^^^^^^

Si una aplicación solo funciona con una versión concreta de un programa, ese programa se **congela**: no lo actualiza ni ``apt upgrade`` ni el sistema solo. Por ejemplo, con ``wget``:

.. code-block:: bash

   apt policy wget                  # la versión instalada y las que hay disponibles
   sudo apt install wget=VERSION    # instala una de esas versiones
   sudo apt-mark hold wget          # lo congela
   apt-mark showhold                # los que están congelados
   sudo apt-mark unhold wget        # lo descongela

.. warning::

   Un paquete congelado tampoco recibe los **parches de seguridad**. Descongélalo en cuanto puedas.

Quitar lo que sobra
^^^^^^^^^^^^^^^^^^^

.. code-block:: bash

   sudo apt autoremove    # dependencias que ya no usa nadie y kernels viejos
   sudo apt clean         # los .deb descargados, que están en /var/cache/apt/archives

Los archivos de /var/log
^^^^^^^^^^^^^^^^^^^^^^^^

Además del journal (:ref:`Acceder a los registros del sistema`), en ``/var/log`` hay logs en archivos de texto, que se leen con ``less``, ``tail`` o ``grep``:

.. list-table::
   :header-rows: 1
   :widths: 50 50

   * - Qué quieres saber
     - Archivo
   * - Quién ha entrado, por SSH o con ``sudo``
     - ``auth.log``
   * - Qué paquetes se han instalado o actualizado
     - ``dpkg.log``
   * - Qué órdenes de ``apt`` se han dado
     - ``apt/history.log``
   * - Qué dice el kernel (discos, red, USB...)
     - ``kern.log``
   * - Casi todo lo que pasa en el sistema, junto
     - ``syslog``

Para que no llenen el disco, **logrotate** los va **rotando**: cada cierto tiempo cambia el nombre al archivo y empieza uno nuevo:

.. image:: imagenes/logrotate.png
   :alt: auth.log pasa a auth.log.1, después a auth.log.2.gz y al final se borra

Los ``.gz`` están comprimidos y se leen con ``zcat`` o ``zgrep``.

Analizar un log con tuberías
^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Un log tiene miles de líneas y no se lee entero: se filtra y se cuenta con los comandos de :doc:`07_comandos_avanzados`. La tubería se monta **poco a poco**, mirando lo que sale en cada paso antes de añadir el siguiente:

.. code-block:: bash

 grep " install " /var/log/dpkg.log | head -3                                # 1. las líneas que interesan
 grep " install " /var/log/dpkg.log | head -3 | cut -d" " -f1                # 2. solo la columna de la fecha
 grep " install " /var/log/dpkg.log | cut -d" " -f1 | sort | uniq -c         # 3. cuántas hay de cada día

Casi siempre se repite el mismo esquema:

* ``grep`` se queda con las líneas que interesan. Con ``-o`` saca solo el trozo que coincide, no la línea entera.
* ``cut -d" " -f1`` se queda con una columna, separando por espacios.
* ``sort | uniq -c`` cuenta cuántas veces sale cada cosa. Hay que ordenar antes, porque ``uniq`` solo junta líneas seguidas.
* ``sort -nr | head -5`` deja las cinco que más se repiten.

Ejercicios de automatización de tareas
======================================

En los ejercicios 1 a 4 usamos el mismo script, que añade la fecha y la hora a un fichero de registro cada vez que se ejecuta. Créalo como root y dale permisos de ejecución (sin ellos, ni cron ni systemd pueden ejecutarlo):

.. code-block:: bash

 # cat /root/encendido.sh
 #!/bin/bash
 date >> /root/encendido.log

 # chmod +x /root/encendido.sh

.. raw:: html

   <details class="ejercicio" id="ejercicio-1-crontab-diario"><summary>Ejercicio 1: crontab diario</summary>

Con ``crontab -e`` (como root), haz que ``/root/encendido.sh`` se ejecute todos los días (consulta :ref:`Crontab`).

.. raw:: html

   <details class="entrega" id="entrega-automatizacion-1"><summary>Entrega: Ejercicio 1: crontab diario</summary>

Sube el **pantallazo**\ :sup:`1` en el que se vea:

* La salida de ``crontab -l`` con la línea que ejecuta ``/root/encendido.sh`` todos los días.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-2-crontab-semanal"><summary>Ejercicio 2: crontab semanal</summary>

Añade otra línea para que ``/root/encendido.sh`` se ejecute también todos los domingos a las 0:00 h.

.. raw:: html

   <details class="entrega" id="entrega-automatizacion-2"><summary>Entrega: Ejercicio 2: crontab semanal</summary>

Sube el **pantallazo**\ :sup:`2` en el que se vea:

* La salida de ``crontab -l`` con la línea que lo ejecuta los domingos a las 0:00 h.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-3-servicio-con-systemd"><summary>Ejercicio 3: servicio con systemd</summary>

Ahora haremos que el script se ejecute cada vez que arranca el sistema, con un servicio de systemd. Crea el archivo ``/etc/systemd/system/encendido.service``:

.. code-block:: bash

 # cat /etc/systemd/system/encendido.service
 [Unit]
 Description=Inicia registro encendido
 After=syslog.target

 [Service]
 ExecStart=/root/encendido.sh
 User=root

 [Install]
 WantedBy=multi-user.target

* **ExecStart** es el programa que ejecuta el servicio.
* **WantedBy=multi-user.target** hace que, al habilitarlo, se ejecute en cada arranque (ver :ref:`Los Targets`).

Recarga systemd para que lea la unidad nueva, habilita el servicio y arráncalo:

.. code-block:: bash

 # systemctl daemon-reload           # recarga los archivos de unidades tras crear uno nuevo
 # systemctl enable encendido.service
 # systemctl start encendido.service
 # systemctl list-unit-files | grep encendido

Cada vez que se ejecuta el servicio (al arrancar o con ``systemctl restart``) se añade una línea a ``/root/encendido.log``.

.. raw:: html

   <details class="entrega" id="entrega-automatizacion-3"><summary>Entrega: Ejercicio 3: servicio con systemd</summary>

Sube el **pantallazo**\ :sup:`3` en el que se vea la salida de estos comandos:

.. code-block:: bash

   systemctl status encendido.service
   tail /root/encendido.log
   systemctl restart encendido.service
   tail /root/encendido.log

Tiene que verse:

* El servicio **encendido.service** cargado y **enabled**.
* En el segundo ``tail``, una línea más en ``/root/encendido.log`` que en el primero, la del ``restart``.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-4-tarea-programada-una-sola-vez-con-at"><summary>Ejercicio 4: tarea programada una sola vez con at</summary>

Con :ref:`Comando at` ejecutaremos el script **una sola vez**, dentro de 2 minutos. Si no está instalado, instálalo con ``apt install at``.

.. code-block:: bash

 # at now + 2 minutes
 at> /root/encendido.sh
 at> <EOT>                  # pulsa CTRL+D para terminar
 # atq                      # el trabajo está en la cola (equivale a at -l)

Espera a que pasen los 2 minutos y comprueba que el trabajo ya no está en la cola y que se ha añadido una línea al registro:

.. code-block:: bash

 # atq
 # tail /root/encendido.log

.. raw:: html

   <details class="entrega" id="entrega-automatizacion-4"><summary>Entrega: Ejercicio 4: tarea programada una sola vez con at</summary>

Sube el **pantallazo**\ :sup:`4` en el que se vea:

* El ``at now + 2 minutes`` con ``/root/encendido.sh`` y el ``atq`` con el trabajo en la cola.
* Pasados los 2 minutos, el ``atq`` vacío y el ``tail /root/encendido.log`` con una línea nueva a la hora programada.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-5-servicio-que-se-reinicia-solo"><summary>Ejercicio 5: servicio que se reinicia solo</summary>

El servicio del ejercicio 3 se ejecuta y termina en un momento, por eso queda *inactive*. Los servicios como ``ssh`` o ``apache2`` están siempre en marcha (*active (running)*) y, si se caen, systemd los vuelve a arrancar. Vamos a crear uno así.

Crea el script ``/root/reloj.sh``, que escribe la hora cada 10 segundos sin terminar nunca, y dale permisos de ejecución. Cambia **tunombre** por tu nombre:

.. code-block:: bash

 # cat /root/reloj.sh
 #!/bin/bash
 while true
 do
   echo "reloj de tunombre: $(date +%T)"
   sleep 10
 done

 # chmod +x /root/reloj.sh

Crea la unidad ``/etc/systemd/system/reloj.service``:

.. code-block:: bash

 # cat /etc/systemd/system/reloj.service
 [Unit]
 Description=Reloj de tunombre

 [Service]
 ExecStart=/root/reloj.sh
 Restart=always
 RestartSec=5

 [Install]
 WantedBy=multi-user.target

* **Restart=always** hace que systemd vuelva a arrancar el servicio siempre que el proceso termine (salvo que lo pares con ``systemctl stop``).
* **RestartSec=5** espera 5 segundos antes de volver a arrancarlo.
* Lo que el script escribe con ``echo`` no va a un fichero: lo guarda el journal y se lee con :ref:`journalctl <Acceder a los registros del sistema>`.

Recarga systemd, habilita el servicio y arráncalo (``--now`` hace el ``enable`` y el ``start`` a la vez):

.. code-block:: bash

 # systemctl daemon-reload
 # systemctl enable --now reloj.service
 # systemctl status reloj.service

Fíjate en que está **active (running)** y en su **Main PID**. Ahora mata el proceso, como si el programa se hubiera caído, y comprueba que a los 5 segundos vuelve a estar en marcha con **otro PID**:

.. code-block:: bash

 # systemctl show -p MainPID reloj.service   # PID del proceso del servicio
 # kill PID                                   # cambia PID por el número anterior
 # sleep 6
 # systemctl status reloj.service

Por último, mira en el journal lo que ha pasado:

.. code-block:: bash

 # journalctl -u reloj.service -n 15

Salen las líneas ``reloj de tunombre: ...`` y, en medio, que el proceso terminó y que systemd lo volvió a arrancar (``Scheduled restart job``).


.. raw:: html

   <details class="entrega" id="entrega-automatizacion-5"><summary>Entrega: Ejercicio 5: servicio que se reinicia solo</summary>

Sube el **pantallazo**\ :sup:`5` en el que se vea la salida de estos comandos:

.. code-block:: bash

   systemctl status reloj.service
   kill PID
   sleep 6
   systemctl status reloj.service
   journalctl -u reloj.service -n 15

Tiene que verse:

* El servicio **active (running)** antes y después del ``kill``, con un **Main PID distinto**.
* En el journal, las líneas ``reloj de tunombre: ...`` y el ``Scheduled restart job`` del reinicio.

.. raw:: html

   </details>

Cuando termines, para y deshabilita el servicio:

.. code-block:: bash

 # systemctl disable --now reloj.service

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
   details.mas{margin:0 0 1em}
   details.mas>summary{cursor:pointer;font-weight:bold;padding:.2em 0}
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
