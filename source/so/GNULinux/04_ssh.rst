***
SSH
***

SSH (Secure Shell) es un protocolo de red seguro que utiliza criptografía asimétrica para la autenticación y el intercambio de claves, y criptografía simétrica para cifrar la comunicación. Sustituye a protocolos antiguos sin cifrar como telnet, rlogin o ftp.

Intervienen dos programas distintos:

* **ssh** el cliente, con el que nos conectamos.
* **sshd** el servidor (daemon), que escucha por defecto en el **puerto 22** esperando conexiones. En Debian/Ubuntu el servicio se llama ``ssh``.

Conexión básica con contraseña
==============================

.. code-block:: bash

  [user2@client ~]$ ssh usuario@IP_servidor        # conectarse
  [user2@client ~]$ ssh -p 2222 usuario@servidor   # si el servidor no escucha en el puerto 22

La primera vez que nos conectamos a un servidor, el cliente nos muestra la **huella (fingerprint) de la clave pública del servidor** y nos pide confirmar; al aceptar, se guarda en ``~/.ssh/known_hosts``. En conexiones posteriores el cliente comprueba que la clave del servidor coincide con la guardada: si algún día no coincide, avisa de una posible suplantación (o de que el servidor se ha reinstalado).

Para copiar archivos a través de ssh podemos usar **scp** (o **sftp** de forma interactiva):

.. code-block:: bash

  scp archivo.txt usuario@IP_servidor:/tmp/       # de local al servidor
  scp usuario@IP_servidor:/tmp/archivo.txt .      # del servidor a local
  scp -r carpeta usuario@IP_servidor:~            # carpetas, recursivo

Endurecer la configuración del servidor
=======================================

Algunas opciones típicas de ``/etc/ssh/sshd_config`` para asegurar un servidor (tras cambiarlas hay que reiniciar el servicio):

* ``PermitRootLogin no`` no permite el login directo de root (se entra con un usuario normal y se usa sudo).
* ``PasswordAuthentication no`` solo se permite la autenticación con clave pública; los ataques de fuerza bruta dejan de tener sentido.
* ``Port 2222`` cambiar el puerto por defecto no aporta seguridad real, pero reduce el ruido de los escaneos automáticos.
* ``AllowUsers user1 user2`` lista de usuarios que pueden conectarse.

.. raw:: html

   <details class="ejercicio" id="ejercicio-1-ssh-sin-contrasena"><summary>Ejercicio 1: SSH sin contraseña</summary>

.. _ej_ssh_1:

Vídeo de ayuda: `ssh y rsync <https://mediateca.educa.madrid.org/video/6h8aqs9h2qu2bw6d>`__.

Vamos a hacer que el usuario **root** de cada máquina pueda entrar en la otra por ssh sin contraseña, exportando la clave pública.

.. _preparar-las-maquinas:

**Preparar las máquinas**

Haz dos clones enlazados de **MV Ubuntu Server 26.04**, generando nuevas direcciones MAC, y conéctalos entre sí con una **red interna**:

* Clon enlazado 1: **compute-0-0**

  * Tarjeta de red modo "NAT" : 10.0.2.10/24, tal como viene en **MV Ubuntu Server 26.04**
  * Añade una segunda tarjeta de red en modo "Red interna" : 172.16.0.10/16

* Clon enlazado 2: **compute-0-1**

  * Cambia su tarjeta de red a modo "Red interna" : 172.16.0.11/16

Las dos máquinas se ven por la red interna (172.16.0.10 y 172.16.0.11). Solo compute-0-0 tiene salida a internet.

Configura las dos máquinas:

* Cambia el nombre de compute-0-1 en ``/etc/hostname``.
* Pon la IP de cada máquina en su archivo de ``/etc/netplan/``.
* Añade los nombres y las IPs de las dos máquinas en el ``/etc/hosts`` de ambas:

  .. image:: imagenes/ssh_ej_hosts.png

.. _acceso-sin-contrasena-con-clave-publica:

**Acceso sin contraseña con clave pública**

Haz estos pasos **en las dos máquinas**, porque cada una tiene que poder entrar en la otra.

Si no lo has hecho durante la instalación, instala el servidor de ssh:

.. code-block:: bash

  alumno@compute-0-0:~$ sudo su
  root@compute-0-0:~# apt install openssh-server

Para poder entrar por ssh con el usuario root, primero hay que asignarle una contraseña:

.. code-block:: bash

  root@compute-0-0:~# passwd

En el archivo ``/etc/ssh/sshd_config`` descomenta o incluye la línea ``PermitRootLogin yes`` y reinicia el servicio ssh:

.. code-block:: bash

  root@compute-0-0:~# systemctl restart ssh.service

.. note::

   Permitir el login de root por ssh con contraseña es útil para esta práctica, pero en un servidor real es **mala práctica**: es la primera cuenta que atacan los bots por fuerza bruta. Al terminar, vuelve a dejar ``PermitRootLogin prohibit-password`` (o ``no``).

Genera un par de claves, una privada y otra pública, en el home de root (pulsa Intro en todas las preguntas):

.. code-block:: bash

  root@compute-0-0:~# ssh-keygen

Puedes comprobar que se han generado con ``ls .ssh/``: tendrán que aparecer las dos claves, ``id_ed25519`` (privada) e ``id_ed25519.pub`` (pública). En versiones antiguas de OpenSSH el tipo por defecto era rsa (``id_rsa`` e ``id_rsa.pub``), como en la imagen; puedes forzarlo con ``ssh-keygen -t rsa``.

La **clave privada no sale nunca de su máquina**; lo que exportamos a la otra es la pública:

.. code-block:: bash

  root@compute-0-0:~# ssh-copy-id compute-0-1

``ssh-copy-id`` añade nuestra clave pública al final del archivo ``~/.ssh/authorized_keys`` del usuario en la **otra máquina** (podríamos hacerlo a mano copiando el contenido de ``id_ed25519.pub``). Te pide la contraseña de root de la otra máquina por última vez; después ya puedes conectarte sin ella:

.. code-block:: bash

  root@compute-0-0:~# ssh compute-0-1 ls

En compute-0-0 queda así: (1) ``ssh-keygen``, (2) ``ssh-copy-id compute-0-1`` y, a la derecha, la clave pública de compute-0-0 en el ``authorized_keys`` de compute-0-1:

.. image:: imagenes/ssh_ej_keygen.png

Y lo mismo desde compute-0-1, exportando su clave a compute-0-0:

.. image:: imagenes/ssh_ej_copy_id.png

¿Cómo funciona? Al conectar, el servidor comprueba si nuestra clave pública está en ``authorized_keys`` y lanza un **reto** que solo puede resolver quien tenga la **clave privada** correspondiente; el cliente lo resuelve y quedamos autenticados sin enviar ninguna contraseña por la red.

.. raw:: html

   <details class="entrega" id="entrega-ssh-sin-contrasena"><summary>Entrega: Ejercicio SSH 1: SSH sin contraseña</summary>

Sube el **pantallazo**\ :sup:`1` en el que se vea la salida de estos comandos, cada uno desde su máquina:

.. code-block:: bash

   root@compute-0-0:~# ssh compute-0-1 ip a
   root@compute-0-1:~# ssh compute-0-0 ip a

Tiene que verse:

* Que ninguno de los dos pide contraseña.
* En cada caso, la IP de la **otra** máquina (172.16.0.11 desde compute-0-0 y 172.16.0.10 desde compute-0-1).

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-2-sincronizar-carpetas-con-rsync"><summary>Ejercicio 2: Sincronizar carpetas con rsync</summary>

.. _ej_ssh_2:

Crea la siguiente estructura de carpetas en compute-0-0, cambiando **tunombre** por tu nombre:

.. image:: imagenes/rsync_ej_tree.png

Cada factura solo tiene tu nombre dentro:

.. image:: imagenes/rsync_ej_facturas.png

Sincroniza las dos carpetas con :ref:`rsync`:

.. code-block:: bash

   rsync -av --delete DOC/ DOC_copy

Comprueba que se ha creado la carpeta ``DOC_copy`` y que es igual que ``DOC``:

.. code-block:: bash

   diff -r DOC DOC_copy

Escribe tu apellido en la factura ``DOC/DIC_tunombre/1-15/factura_DIC_tunombre_11.dat``, compara con ``diff``, vuelve a sincronizar y compara otra vez.

.. raw:: html

   <details class="entrega" id="entrega-rsync"><summary>Entrega: Ejercicio SSH 2: Sincronizar carpetas con rsync</summary>

Sube el **pantallazo**\ :sup:`2`, como este:

.. image:: imagenes/rsync_ej_diff.png

Tiene que verse:

* El ``diff`` que muestra el cambio en ``factura_DIC_tunombre_11.dat``.
* La sincronización con ``rsync``.
* Otra vez el ``diff``, ya sin diferencias.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-3-copia-de-seguridad-en-otra-maquina-con-rsync-y-ssh"><summary>Ejercicio 3: Copia de seguridad en otra máquina con rsync y SSH</summary>

En el ejercicio 2 la copia estaba en la misma máquina: si se rompe el disco de compute-0-0, se pierden ``DOC`` y ``DOC_copy`` a la vez. Ahora vamos a guardar la copia en compute-0-1. ``rsync`` usa SSH para conectarse a la otra máquina y, como en el :ref:`Ejercicio 1: SSH sin contraseña <ej_ssh_1>` ya copiamos la clave pública, no pedirá contraseña (así se podría automatizar, por ejemplo con :ref:`Crontab`).

Desde compute-0-0, sincroniza ``DOC`` con la carpeta ``DOC_copy`` del home de root en compute-0-1:

.. code-block:: bash

   rsync -av --delete DOC/ compute-0-1:DOC_copy

No hace falta poner ``-e ssh``: cuando el origen o el destino lleva ``máquina:``, ``rsync`` usa SSH por defecto. Escribir ``rsync -av -e ssh --delete DOC/ compute-0-1:DOC_copy`` hace exactamente lo mismo.

Comprueba, sin salir de compute-0-0, que la copia está en compute-0-1:

.. code-block:: bash

   ssh compute-0-1 ls -R DOC_copy

Escribe tu apellido en la factura ``DOC/SEP_tunombre/1-15/factura_SEP_tunombre_11.dat``. Antes de sincronizar, simula con ``-n`` para ver qué se va a copiar: solo tiene que salir esa factura, porque ``rsync`` únicamente envía lo que ha cambiado.

.. code-block:: bash

   rsync -avn --delete DOC/ compute-0-1:DOC_copy
   rsync -av --delete DOC/ compute-0-1:DOC_copy
   ssh compute-0-1 cat DOC_copy/SEP_tunombre/1-15/factura_SEP_tunombre_11.dat

.. raw:: html

   <details class="entrega" id="entrega-rsync-ssh"><summary>Entrega: Ejercicio SSH 3: Copia de seguridad en otra máquina con rsync y SSH</summary>

Sube el **pantallazo**\ :sup:`3` en el que se vean estos comandos, ejecutados en compute-0-0:

.. code-block:: bash

   rsync -avn --delete DOC/ compute-0-1:DOC_copy
   rsync -av --delete DOC/ compute-0-1:DOC_copy
   ssh compute-0-1 cat DOC_copy/SEP_tunombre/1-15/factura_SEP_tunombre_11.dat

Tiene que verse:

* Que el ``rsync -avn`` solo muestra ``factura_SEP_tunombre_11.dat``.
* Que el ``rsync`` no pide contraseña.
* Que el ``cat`` muestra la factura de compute-0-1 con tu nombre y tu apellido.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-4-tuberias-a-traves-de-ssh"><summary>Ejercicio 4: Tuberías a través de SSH</summary>

Cuando ejecutamos ``ssh máquina comando``, la entrada y la salida estándar del comando remoto quedan conectadas con nuestra terminal. Por eso podemos usar tuberías (``|``) y redirecciones (``>``) entre dos máquinas, igual que entre dos comandos de la misma máquina.

Lo importante es saber **dónde se ejecuta cada parte**. Lo que va entre comillas se ejecuta en la máquina remota; lo que queda fuera, en la nuestra:

.. code-block:: bash

   ssh compute-0-1 cat /etc/hostname > nombre.txt     # cat en compute-0-1, el archivo se crea en compute-0-0
   ssh compute-0-1 "cat /etc/hostname > nombre.txt"   # todo en compute-0-1, el archivo se crea allí

Las tuberías funcionan en los dos sentidos:

* **De la otra máquina a la nuestra**: el comando remoto escribe en su salida y un comando local la lee.

  .. code-block:: bash

     ssh compute-0-1 cat /etc/passwd | grep bash   # cat en compute-0-1, grep en compute-0-0

* **De la nuestra a la otra máquina**: un comando local escribe en su salida y el comando remoto la lee por su entrada. Con ``tar``, el ``-`` en lugar del nombre del archivo significa «la salida estándar» (al crear, ``c``) o «la entrada estándar» (al extraer, ``x``). Así podemos copiar una carpeta comprimida sin crear ningún archivo intermedio:

  .. code-block:: bash

     tar czf - DOC | ssh compute-0-1 "mkdir -p DOC_tar && tar xzf - -C DOC_tar"

  ``tar czf - DOC`` comprime ``DOC`` en compute-0-0 y lo envía por la tubería; ``ssh`` lo transmite cifrado y, en compute-0-1, ``tar xzf - -C DOC_tar`` lo lee de su entrada y lo descomprime dentro de ``DOC_tar``.

Haz lo siguiente desde compute-0-0, como root, con la carpeta ``DOC`` del :ref:`Ejercicio 2: Sincronizar carpetas con rsync <ej_ssh_2>`:

* Busca en ``/etc/passwd`` de compute-0-1 los usuarios que usan ``bash``, filtrando en compute-0-0:

  .. code-block:: bash

     ssh compute-0-1 cat /etc/passwd | grep bash

* Copia ``DOC`` a compute-0-1 con una tubería y comprueba que tiene los mismos archivos en las dos máquinas:

  .. code-block:: bash

     tar czf - DOC | ssh compute-0-1 "mkdir -p DOC_tar && tar xzf - -C DOC_tar"
     find DOC -type f | wc -l
     ssh compute-0-1 "find DOC_tar -type f | wc -l"

* Guarda una copia de seguridad comprimida de ``DOC`` en compute-0-1, sin crearla antes en compute-0-0, y comprueba cuántas facturas tiene. Fíjate en que ``grep -c`` se ejecuta en compute-0-0:

  .. code-block:: bash

     tar czf - DOC | ssh compute-0-1 "cat > DOC_tunombre.tar.gz"
     ssh compute-0-1 "ls -l DOC_tunombre.tar.gz"
     ssh compute-0-1 "tar tzf DOC_tunombre.tar.gz" | grep -c dat

.. raw:: html

   <details class="entrega" id="entrega-ssh-tuberias"><summary>Entrega: Ejercicio SSH 4: Tuberías a través de SSH</summary>

Sube el **pantallazo**\ :sup:`4`, como este:

.. image:: imagenes/ssh_ej_tuberia.png

Tiene que verse, ejecutado en compute-0-0:

* El usuario **tunombre** de compute-0-1 en la salida del ``grep bash``.
* El mismo número de archivos en ``DOC`` y en ``DOC_tar`` de compute-0-1.
* El archivo **DOC_tunombre.tar.gz** en compute-0-1.
* El número de facturas dentro de ``DOC_tunombre.tar.gz``, el mismo que en ``DOC``.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-5-voluntario-bloquear-ataques-de-fuerza-bruta-con-fail2ban"><summary>Ejercicio 5 (voluntario): Bloquear ataques de fuerza bruta con fail2ban</summary>

Cualquier servidor SSH abierto a internet recibe cada día miles de intentos de bots que prueban usuarios y contraseñas (ataques de **fuerza bruta**). **fail2ban** es un servicio que vigila los registros del sistema y, cuando una IP falla demasiadas veces al iniciar sesión, añade una regla al cortafuegos (nftables) que la **bloquea** durante un tiempo. Pasado ese tiempo, la desbloquea sola.

La defensa definitiva es ``PasswordAuthentication no`` (ver :ref:`Endurecer la configuración del servidor`): sin contraseñas no hay nada que adivinar. fail2ban es útil cuando hay que dejar el acceso con contraseña, y además reduce el ruido de los ataques en los registros.

En compute-0-0, instala fail2ban:

.. code-block:: bash

   apt install fail2ban
   fail2ban-client status   # en Ubuntu ya viene activada la «jaula» sshd

Cada servicio vigilado es una **jaula** (*jail*). La configuración por defecto está en ``/etc/fail2ban/jail.conf``, pero no se edita: los cambios se ponen en ``/etc/fail2ban/jail.local``, que tiene prioridad y no se sobrescribe al actualizar. Crea ``/etc/fail2ban/jail.local`` con este contenido:

.. code-block:: ini

   [sshd]
   enabled  = true
   maxretry = 3
   findtime = 10m
   bantime  = 5m

Si una IP falla **3** veces (``maxretry``) en **10 minutos** (``findtime``), se bloquea durante **5 minutos** (``bantime``). No pongas comentarios al final de estas líneas: fail2ban no los admite y el servicio no arrancaría.

Y reinicia el servicio:

.. code-block:: bash

   systemctl restart fail2ban

Desde compute-0-1, intenta entrar en compute-0-0 con el usuario **tunombre** escribiendo **mal** la contraseña tres veces (no uses root, que entra con la clave pública y no pide contraseña). Después vuelve a intentarlo: la conexión se rechaza aunque la contraseña sea buena, porque compute-0-0 ya no acepta nada de la IP de compute-0-1.

.. code-block:: bash

   ssh tunombre@compute-0-0   # tres contraseñas malas
   ssh tunombre@compute-0-0   # Connection refused

En compute-0-0, mira la IP bloqueada y los fallos que ha detectado fail2ban en el registro de SSH, y desbloquéala sin esperar los 5 minutos:

.. code-block:: bash

   cat /etc/fail2ban/jail.local
   fail2ban-client status sshd                     # IP bloqueadas
   journalctl -u ssh -n 3 -o cat | grep Failed     # los fallos que ha contado
   fail2ban-client set sshd unbanip 172.16.0.11    # desbloquear
   fail2ban-client status sshd | tail -3

Si te interesa, ``nft list ruleset`` muestra la regla que ha añadido fail2ban al cortafuegos.

.. raw:: html

   <details class="entrega" id="entrega-fail2ban"><summary>Entrega: Ejercicio SSH 5: Bloquear ataques de fuerza bruta con fail2ban</summary>

Sube el **pantallazo**\ :sup:`5`, como este:

.. image:: imagenes/ssh_ej_f2b_cliente.png

Tiene que verse, en compute-0-1:

* Los tres intentos fallidos de contraseña.
* El ``Connection refused`` del intento siguiente.

Sube el **pantallazo**\ :sup:`6`, como este:

.. image:: imagenes/ssh_ej_f2b_servidor.png

Tiene que verse, en compute-0-0:

* ``maxretry``, ``findtime`` y ``bantime`` en ``jail.local``.
* La IP de compute-0-1 en **Banned IP list**.
* Los ``Failed password`` de tunombre desde compute-0-1.
* ``Currently banned: 0`` después de desbloquearla.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-6-tuneles-ssh-y-sshfs"><summary>Ejercicio 6: Túneles SSH y sshfs</summary>

Además de comandos y archivos, por una conexión SSH pueden viajar **conexiones de red**: es un **túnel SSH**. También podemos **montar** una carpeta de otra máquina por SSH y trabajar con ella como si fuera local: es **sshfs**.

.. _tunel-local-con-l:

**Túnel local con -L**

Muchos servicios solo escuchan en ``127.0.0.1`` (localhost), por seguridad: un panel de administración, una base de datos… Desde otra máquina no se puede llegar a ellos. Con un túnel SSH sí, porque la conexión entra por el puerto 22, cifrada, y sale **dentro** del servidor:

.. code-block:: bash

   ssh -f -N -L 9000:127.0.0.1:8000 compute-0-0

* ``-L 9000:127.0.0.1:8000``: abre el puerto **9000** en nuestra máquina; lo que llegue ahí sale por el otro extremo hacia ``127.0.0.1:8000``, visto **desde compute-0-0**.
* ``-N``: no ejecuta ningún comando, solo mantiene el túnel.
* ``-f``: se queda en segundo plano y nos devuelve la terminal.

En **compute-0-0**, crea una página web y sírvela con el servidor web de Python, escuchando **solo en localhost**:

.. code-block:: bash

   mkdir /root/web
   echo "<h1>Web de tunombre en compute-0-0</h1>" > /root/web/index.html
   cd /root/web
   python3 -m http.server 8000 --bind 127.0.0.1 &
   ss -ltn | grep 8000       # escucha en 127.0.0.1:8000, no en todas las IPs

En **compute-0-1**, intenta ver la web directamente: no se puede. Después abre el túnel y pide la web a tu propio puerto 9000:

.. code-block:: bash

   curl http://compute-0-0:8000      # falla: el servidor solo escucha en localhost
   ssh -f -N -L 9000:127.0.0.1:8000 compute-0-0
   ss -ltn | grep 9000               # el puerto 9000 lo ha abierto ssh en compute-0-1
   curl http://localhost:9000        # la web de compute-0-0, a través del túnel

.. note::

   Ponemos ``127.0.0.1`` y no ``localhost`` en el ``-L``: en compute-0-0, ``localhost`` puede resolverse a la dirección IPv6 ``::1``, donde el servidor web no escucha, y la conexión se cortaría (``Connection reset by peer``).

   Si al hacer ``ssh compute-0-0`` desde compute-0-1 entras en la propia compute-0-1, revisa ``/etc/hosts``: la línea ``127.0.1.1`` tiene que tener el nombre de **esa** máquina.

.. _montar-una-carpeta-remota-con-sshfs:

**Montar una carpeta remota con sshfs**

En **compute-0-1**, crea una carpeta con un archivo:

.. code-block:: bash

   mkdir /root/compartida
   echo "creado en compute-0-1 por tunombre" > /root/compartida/hola.txt

En **compute-0-0** (es la que tiene internet), instala ``sshfs`` y monta esa carpeta en ``c01``. A partir de ahí, ``c01`` es la carpeta de compute-0-1: lo que leas o escribas en ella, lo lees o escribes allí:

.. code-block:: bash

   apt install sshfs
   mkdir c01
   sshfs compute-0-1:/root/compartida c01
   df -h c01                                  # el sistema de archivos es compute-0-1:/root/compartida
   cat c01/hola.txt
   echo 'creado en compute-0-0 por tunombre' > c01/adios.txt
   ssh compute-0-1 ls /root/compartida        # adios.txt está en compute-0-1
   umount c01
   ls c01                                     # vacía: ya no está montada

.. raw:: html

   <details class="entrega" id="entrega-ssh-tuneles"><summary>Entrega: Ejercicio SSH 6: Túneles SSH y sshfs</summary>

Sube el **pantallazo**\ :sup:`7`, en compute-0-1, como este:

.. image:: imagenes/ssh_ej_tunel.png

Tiene que verse:

* El ``curl`` directo a ``compute-0-0:8000`` que falla.
* El ``ssh -L`` que abre el túnel.
* La web con *tunombre* a través de ``localhost:9000``.

Sube el **pantallazo**\ :sup:`8`, en compute-0-0, como este:

.. image:: imagenes/ssh_ej_sshfs.png

Tiene que verse:

* ``c01`` montada desde ``compute-0-1:/root/compartida``.
* El contenido de ``hola.txt``, creado en compute-0-1, con *tunombre*.
* ``adios.txt`` en compute-0-1, escrito desde compute-0-0.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-7-cortafuegos-con-ufw"><summary>Ejercicio 7: Cortafuegos con ufw</summary>

**ufw** es el cortafuegos sencillo de Ubuntu. Viene instalado, pero **desactivado**: por eso los servicios que montamos funcionan sin abrir ningún puerto. Al activarlo bloquea todo lo que entra, salvo lo que permitamos, y deja salir todo.

.. code-block:: bash

   ufw status                # ver si está activo y sus reglas
   ufw allow ssh             # permitir SSH
   ufw enable                # activar
   ufw allow 80/tcp          # abrir un puerto
   ufw delete allow 80/tcp   # quitar la regla
   ufw disable               # desactivar

.. important::

   Permite SSH **antes** de activarlo: si no, no podrás volver a entrar en remoto.

En **compute-0-0**, instala Apache, pon tu nombre en la web y activa el cortafuegos dejando pasar solo SSH:

.. code-block:: bash

   apt install apache2
   echo "Web de tunombre" > /var/www/html/index.html
   ufw allow ssh
   ufw enable

Desde **compute-0-1**, comprueba que la web no responde. Después abre el puerto 80 de compute-0-0 por SSH y vuelve a probar:

.. code-block:: bash

   curl -m 5 http://compute-0-0      # no responde: se rinde a los 5 segundos
   ssh compute-0-0 ufw allow 80/tcp
   curl -m 5 http://compute-0-0      # Web de tunombre
   ssh compute-0-0 ufw status

.. raw:: html

   <details class="entrega" id="entrega-ssh-ufw"><summary>Entrega: Ejercicio SSH 7: Cortafuegos con ufw</summary>

Sube el **pantallazo**\ :sup:`9`, en compute-0-1, como este:

.. image:: imagenes/ssh_ej_ufw.png

Tiene que verse:

* El primer ``curl``, que no responde.
* La web con *tunombre* después de abrir el puerto.
* Las reglas de ``ufw status``, con el **22** y el **80** permitidos.

.. raw:: html

   </details>

Al terminar, desactiva el cortafuegos en compute-0-0 con ``ufw disable``, para que no bloquee los servicios de las prácticas siguientes.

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
