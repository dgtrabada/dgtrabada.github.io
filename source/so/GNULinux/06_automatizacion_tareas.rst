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

Antiguamente se utilizaba el proceso init,  este es el proceso “padre”, es el primer proceso que se ejecuta al iniciar el sistema(es lanzado directamente por el kernel), y se encarga de lanzar todos los demás procesos.

El demonio init tradicional es estrictamente síncrono: bloquea las tareas siguientes hasta que la actual se haya completado, y sus tareas deben definirse por adelantado y solo se ejecutan cuando init cambia de estado (cuando la máquina se arranca o se apaga). Para superar estas limitaciones Ubuntu lo sustituyó primero por Upstart y, desde Ubuntu 15.04, por Systemd, que es lo que usan hoy prácticamente todas las distribuciones.

Systemd está hecho para proveer un mejor framework para expresar las dependencias del servicio, permite hacer más trabajo paralelamente al inicio del sistema y reducir la sobrecarga del shell. El nombre viene del sufijo system daemon (procesos en segundo plano) con la letra “d”.
Lo podemos comprobar:

.. code-block:: bash
 
 $ ls /sbin/init -l
 lrwxrwxrwx 1 root root 20 sep 17 10:35 /sbin/init -> /lib/systemd/systemd

Systemd reemplaza a la secuencia de arranque de Linux y los niveles de ejecución controlados por el demonio de inicio tradicional , junto con la ejecución de los scripts bajo su control.

En systemd el primer demonio de ejecución se llama precisamente systemd y es el que tiene PID 1.

En systemd los servicios se denominan units. Cada unit se define en un archivo donde se especifica un proceso para arrancar por systemd. Evidentemente el arranque de un unit puede estar supeditado a determinadas circunstancias como la dependencia de otros units.

Existen varios tipos de **units**, no sólo servicios, cuyos archivos se nombran con la extensión correspondiente:

* servicios (.service)
* puntos de montaje (.mount)
* dispositivos (.device)
* sockets (.socket)

Los archivos que definen los units (y los targets) se pueden encontrar básicamente en tres ubicaciones distintas:

* **/usr/lib/systemd/system/**: unidades distribuidas con los paquetes instalados (en Debian/Ubuntu, /lib/systemd/system/).
* **/run/systemd/system/**: unidades creadas en tiempo de ejecución. Tiene precedencia sobre el directorio anterior.
* **/etc/systemd/system/**: unidades creadas y administradas por el administrador del sistema. Este directorio tiene precedencia sobre el directorio anterior.

El formato de un archivo unit sigue unas reglas y nomenclatura específicas. Básicamente se divide en varias secciones se las cuales las principales son:

* **[Unit]**
* **[Service]**
* **[Install]**

A continuación se indican esquemáticamente las opciones más importantes dentro de cada sección.

[Unit]
^^^^^^

**Description=<descripción del unit>**

Una descripción del servicio que se muestra al consultar el status del servicio.

**After=<units>**

Define el orden en el cual los units se inician. El unit se inicia sólo después de que los units especificados en esta línea estén activos. La diferencia con Require es que After no activa explícitamente los units indicados aquí. La opción Before tiene la funcionalidad opuesta a After.

**Requires=<units>**

Configuras las dependencias sobre otras units. Los units listados aquí serán activados junto con este unit. Si alguno de los units requeridos falla en el arranque, este unit tampoco se activa.

**Wants=<units>**

Activa los units indicados aquí. Wants configura dependencias de manera más débil que Require. Si alguno de los units indicados por Wants no se inician correctamente no tienen ningún efecto en el estado de este unit. Wants es la manera recomendada para establecer dependencias personalizadas.

**Conflicts=<units>**

Configura dependencias negativas, es decir, es un opuesto a Requires. El servicio no se inicia si el servicio indicado en esta línea está activo.

[Service]
^^^^^^^^^

**TimeoutStartSec=<n>**

Tiempo tras el cuál, si el servicio no ha arrancado, se considera fallo y se detiene.

**ExecStart=<ejecutable>**

comando a ejecutar.

**Type=<opción>**

Configura el tipo de arranque del procesos de la unidad la cual afecta a la funcionalidad ExecStart. Las opciones son:

* **simple** – Es el valor por defecto. El proceso arrancado con ExecStart es el proceso principal del servicio. Este proceso se arranca inmediatamente. El proceso no debe desencadenar otros procesos que requieran ejecución en el algún orden. No utilizar este tipo si otros servicios necesitan ejecutarse en orden con él.
* **forking** – El proceso iniciado con ExecStart genera un proceso hijo que se convierte en el proceso principal del servicio. Se sale del proceso padre cuando el arranque se completa. El uso de esta opción es importante cuando ejecutamos un script que a su vez ejecuta otros procesos. Sin la opción forking estos subprocesos podrían salir inesperadamente al concluir el proceso principal.
* **oneshot** – Similar a simple, pero se sale del proceso antes de que se arranquen los subsiguientes units. Es útil para la ejecución de scripts que hacen un trabajo sencillo y luego salen. Con la opción RemainAfterExit=yes systemd considerará su proceso como activo después de que el proceso haya salido.
* **dbus** – Similar a simple, pero los subsiguientes units sólo son arrancados después de que el proceso principal adquiera un nombre D-Bus.
* **notify** – Similar a simple, pero los subsiguientes units sólo son arrancados después de que un mensaje de notificación se haya enviado mediante una función sd_notify().
* **idle** – Similar a simple, la ejecución actual del binario del servicio se retrasa hasta que todos los trabajos se terminan, lo que evita la mezcla de la salida de estados con las salidas de los servicios por la Shell.

[Install]
^^^^^^^^^^

**WantedBy=multi-user.target**

Indica el target al que pertenece este unit. Esto provoca que el comando systemctl enable <servicio>.service cree los enlaces simbólicos necesarios dentro del target multi-user.target.wants sin necesidad de hacerlo manualmente.

Lo que se consigue con esto es que el servicio se ejecute automáticamente al arrancar ese target.

Los Targets
===========

Un conjunto de units definen un target. El target es el equivalente al concepto de runlevel, es decir, un conjunto de servicios que se ejecutan en determinadas circunstancias. Los runlevels clásicos de System V y su target equivalente son:

* **0** Apagado del sistema → poweroff.target
* **1** Monousuario (mantenimiento) → rescue.target
* **2, 4** Modo definido por el usuario/sistema, por defecto idéntico al 3
* **3** Multiusuario, sin entorno gráfico → multi-user.target
* **5** Multiusuario con entorno gráfico (todos los servicios del nivel 3 más el gráfico) → graphical.target
* **6** Reinicio → reboot.target

A diferencia de los runlevels, los targets se pueden ejecutar a la vez. Comandos útiles:

.. code-block:: bash

 systemctl get-default            # target con el que arranca el sistema
 sudo systemctl set-default multi-user.target
 sudo systemctl isolate graphical.target   # cambiar de target en caliente

Systemctl
=========

En Systemd la forma de controlar los servicios del sistema cambia. Los servicios ya no se controlan a través de /etc/init.d y tampoco se utiliza el comando “service”. Aquí se utiliza el gestor de servicios llamado **systemctl**.

La principal orden para controlar systemd es systemctl. systemctl sustituye a chkconfig de System V.

systemctl es una herramienta potente con muchas opciones. A continuación se listan los más importantes atendiendo su funcionalidad.

.. code-block:: bash

 systemctl                              #Lista servicios y unidades disponibles en el sistema.
 systemctl list-unit-files              #Lista ficheros de unidades
 systemctl list-units                   #Lista las unidades cargadas
 systemctl list-dependencies <servicio> #Lista las dependencias de un servicio
 systemctl show <service>               # Visualizar las propiedades del unit.
 systemctl start <servicio>             # Arrancar servicios.
 systemctl stop <servicio>              # Parar servicios.
 systemctl status <service>             # Visualiza el estado e información de un servicio.
 systemctl is-active <service>          # Muestra simplemente si el servicio está activo
 systemctl enable <servicio>            # Habilita un servicio en el arranque.
 systemctl disable <servicio>           # Deshabilita un servicio en el arranque.
 systemctl restart <servicio>           # Reinicia un servicio.
 systemctl reload <servicio>            # Recarga la configuración de un servicio sin reiniciarlo
 systemctl mask <servicio>              # Marca un servicio como completamente inarrancable
 
Ejemplo :

.. code-block:: bash

 $ service --status-all | grep ssh
  [ + ]  ssh
  
 $ systemctl stop ssh
 
 $ service --status-all | grep ssh
 [ - ]  ssh
 
 $ systemctl start ssh
 $ service --status-all | grep ssh
 [ + ]  ssh


Ejemplo de encadenamiento de servicios
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Servicio A personalizado se ejecuta automáticamente en el arranque con el target multi-user.target:

.. code-block:: bash

 [Unit]
 Description=Servicio A
 Requires=multi-user.target
 [Service]
 Type=simple
 ExecStart=/bin/servicioA.sh
 [Install]
 WantedBy=multi-user.target

Servicio A se ejecuta automáticamente con el arranque en el target multi-user.target. El servicio A una vez iniciado, lanza al servicio B:

.. code-block:: bash

 [Unit]
 Description=Servicio A
 Requires=multi-user.target
 Wants=ServicioB.service
 [Service]
 Type=simple
 ExecStart=/bin/servicioA.sh
 [Install]
 WantedBy=multi-user.target

servicio B

.. code-block:: bash

 [Unit]
 Description=Servicio B
 [Service]
 Type=simple
 ExecStart=/bin/servicioB.sh
 [Install]

Servicio A se ejecuta automáticamente con el arranque en el target multi-user.target. Una vez iniciado el servicio A, éste lanza al servicio B cuando el servicio A concluye:

.. code-block:: bash

 [Unit]
 Description=Servicio A
 Requires=multi-user.target
 [Service]
 Type=simple
 ExecStart=/bin/servicioA.sh
 ExecStop=/usr/bin/systemctl start ServicioB.service
 [Install]
 WantedBy=multi-user.target

servicio B

.. code-block:: bash

 [Unit]
 Description=Servicio B
 [Service]
 Type=simple
 ExecStart=/bin/servicioB.sh
 [Install]


Acceder a los registros del sistema
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

La forma básica de acceder a los registros del sistema es:

.. code-block:: bash

 journalctl                             # cat /var/log/messages
 journalctl -f                          # tail -f /var/log/messages
 journalctl --list-boots                # Filtrar la salida de logs por boots
 journalctl -b                          # Logs del boot actual
 journalctl -b -1                       # Anteriores
 journalctl -k                          # Ver los mensajes del kernel
 journalctl -n                          # Filtrar por número de entradas
 journalctl _COMM=NetworkManager        # Filtras por ejecutables o programas
 journalctl /usr/sbin/NetworkManager    # Filtrar por especificando la ruta
 journalctl _PID=2527                   # Mostrar la salida por PID
 journalctl _UID=1001                   # id de los usuarios
 journalctl --since '30 min ago'        # Última media hora:
 journalctl /dev/sda                    # Funcionamiento en nuestras unidades de discos duros
 journalctl --disk-usage                # Ver el espacio que están ocupando 
 systemctl list-units -t service --all  # Filtrar la salida por servicios de systemd
 journalctl -u dbus.service             # Si nos interesa uno en particular
 
 #Filtrar por intervalos de tiempo
 journalctl --since 'yesterday' --until '02:00'
 journalctl --since='2015-02-29 00:01' --until='2015-03-29 00:01' 
 #Filtrar por programas e intervalos
 journalctl _COMM=firefox --since='2015-02-29 00:01' --until='2015-03-29 00:01'
 journalctl -u sshd.service --since='2015-02-29 00:01' --until='2015-03-29 00:01'

Mantenimiento del servidor
==========================

Un servidor instalado no se puede dejar solo: hay que ponerle los parches de seguridad y vigilar que las actualizaciones no rompan lo que ya funciona. En Ubuntu casi todo esto se puede automatizar.

Actualizaciones automáticas
^^^^^^^^^^^^^^^^^^^^^^^^^^^

Con ``apt update`` y ``apt upgrade`` actualizamos **a mano**. El paquete ``unattended-upgrades`` lo hace **solo**, todos los días, y sin tocar nada más que los parches de seguridad. En Ubuntu Server ya viene instalado y activado:

.. code-block:: bash

 $ cat /etc/apt/apt.conf.d/20auto-upgrades
 APT::Periodic::Update-Package-Lists "1";     # apt update cada día
 APT::Periodic::Unattended-Upgrade "1";       # instala los parches cada día (0 = nunca)

Quien lo pone en marcha no es cron, sino dos **temporizadores** de systemd, unidades ``.timer`` que arrancan un servicio a una hora:

.. code-block:: bash

 systemctl list-timers 'apt-daily*'     # cuándo toca la próxima vez y cuándo fue la última

* **apt-daily.timer**: descarga la lista de paquetes (como ``apt update``).
* **apt-daily-upgrade.timer**: instala los parches de seguridad.

La configuración está en ``/etc/apt/apt.conf.d/``. Los archivos se leen por orden alfabético y, si una opción se repite, vale la última. Por eso no se modifica ``50unattended-upgrades``, que es el del paquete: se crea uno propio con un número mayor, por ejemplo ``52tunombre``. Las opciones más útiles son:

.. code-block:: bash

 Unattended-Upgrade::Automatic-Reboot "true";              # reinicia si algún parche lo necesita (el kernel, por ejemplo)
 Unattended-Upgrade::Automatic-Reboot-Time "04:00";        # a esa hora, no en mitad de la mañana
 Unattended-Upgrade::Remove-Unused-Dependencies "true";    # quita lo que ya no hace falta

Si no dejamos que reinicie solo, el sistema avisa de que hay un reinicio pendiente creando el archivo ``/var/run/reboot-required``.

Para comprobarlo:

.. code-block:: bash

 apt-config dump | grep Unattended-Upgrade           # la configuración que vale, juntando todos los archivos
 sudo unattended-upgrade --dry-run -v                # simula: dice qué actualizaría, pero no lo instala
 cat /var/log/unattended-upgrades/unattended-upgrades.log   # lo que ha hecho cada día

.. note::

   Si al usar ``apt`` sale que no se pudo bloquear ``/var/lib/dpkg/lock-frontend``, es que las actualizaciones automáticas están trabajando en ese momento. Espera a que terminen; no borres el archivo de bloqueo.

Congelar un paquete
^^^^^^^^^^^^^^^^^^^

A veces **no** queremos que un programa se actualice: por ejemplo, una aplicación que solo funciona con una versión concreta de la base de datos. ``apt-mark hold`` lo congela, y ni ``apt upgrade`` ni las actualizaciones automáticas lo tocan:

.. code-block:: bash

 apt policy wget                     # versión instalada, la candidata y todas las disponibles
 sudo apt install wget=VERSION       # instala una versión concreta de las que salen en apt policy
 sudo apt-mark hold wget             # congela el paquete
 apt-mark showhold                   # lista los paquetes congelados
 sudo apt-mark unhold wget           # lo descongela

.. warning::

   Un paquete congelado tampoco recibe los **parches de seguridad**. Congela solo lo imprescindible y descongélalo en cuanto puedas.

Quitar lo que sobra
^^^^^^^^^^^^^^^^^^^

Al actualizar o desinstalar programas quedan dependencias que ya nadie usa, y los paquetes descargados se guardan en ``/var/cache/apt/archives``:

.. code-block:: bash

 sudo apt autoremove            # quita las dependencias que ya no necesita ningún programa y los kernels viejos
 sudo apt clean                 # borra los paquetes .deb descargados
 sudo du -sh /var/cache/apt/archives   # lo que ocupan

Los archivos de /var/log
^^^^^^^^^^^^^^^^^^^^^^^^

Todo lo que pasa en un servidor queda apuntado en los **logs**. Además del journal, que se lee con ``journalctl`` (:ref:`Acceder a los registros del sistema`), en ``/var/log`` hay archivos de texto, que se leen con ``less``, ``tail`` o ``grep``:

* **/var/log/syslog**: casi todo lo que pasa en el sistema.
* **/var/log/auth.log**: inicios de sesión, ``sudo`` y SSH.
* **/var/log/kern.log**: mensajes del kernel.
* **/var/log/dpkg.log**: cada paquete que se instala, se actualiza o se quita.
* **/var/log/apt/history.log**: las órdenes de ``apt`` que se han dado y cuándo.

Para que no llenen el disco, el programa **logrotate** los **rota**: cada cierto tiempo guarda el archivo con otro nombre, lo comprime, empieza uno nuevo y borra los más viejos. Por eso encontrarás archivos como ``auth.log.1`` (el anterior) o ``auth.log.2.gz`` (más antiguo y comprimido, que se lee con ``zcat`` o ``zgrep``).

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

Vídeo de ayuda: `automatización de tareas <https://mediateca.educa.madrid.org/video/df391snkbvi1zqz1>`__.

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
