***************************
Usuarios y grupos GNU/Linux
***************************

**Tipos de usuarios:**

* Usuario **Normal**: alumno, juan, pepe, etc ..
* Usuarios de **Sistema**: mail, man, proxy, tty, etc
* **root**: administrador del sistema

Los usuarios están definidos en los siguientes archivos:

* .. raw:: html

     <details class="mas linea" id="ejemplo-passwd"><summary><strong>/etc/passwd</strong> - Información básica de usuarios (ID, shell, directorio personal)</summary>

  Cada línea es un usuario, con siete datos separados por ``:``

  .. image:: imagenes/passwd_linea.png
     :alt: Los siete datos de una línea de /etc/passwd: usuario, contraseña, UID, GID, comentario, carpeta personal y shell

  .. code-block:: text

     root:x:0:0:root:/root:/bin/bash
     www-data:x:33:33:www-data:/var/www:/usr/sbin/nologin
     alumno:x:1000:1000:alumno:/home/alumno:/bin/bash
     tunombre1:x:1001:1001::/home/tunombre1:/bin/bash

  * **root** tiene siempre el UID 0.
  * **www-data** es un usuario de sistema, el de Apache: con ``nologin`` nadie puede iniciar sesión con él.
  * Los usuarios normales empiezan en el UID 1000.

  .. raw:: html

     </details>

* .. raw:: html

     <details class="mas linea" id="ejemplo-shadow"><summary><strong>/etc/shadow</strong> - Contraseñas encriptadas (acceso restringido)</summary>

  Tiene una línea por usuario, con la contraseña cifrada y su caducidad. Solo la puede leer root: ``sudo cat /etc/shadow``

  .. image:: imagenes/shadow_linea.png
     :alt: Los datos de una línea de /etc/shadow: usuario, contraseña cifrada, último cambio, mínimo, máximo, aviso y caducidad

  .. code-block:: text

     root:*:20819:0:99999:7:::
     www-data:*:20819:0:99999:7:::
     tunombre1:$y$j9T$Kx7bQ2mVn4...:20819:0:99999:7:::
     tunombre2:!$y$j9T$Rt5cW8pLs1...:20819:0:99999:7:::

  * ``$y$`` dice cómo está cifrada: yescrypt, el que usa Ubuntu. ``$6$`` es SHA-512.
  * ``*`` o ``!`` en lugar de la contraseña: no se puede entrar con contraseña. Así está root en Ubuntu, por eso se usa ``sudo``.
  * ``!`` delante de la contraseña: la cuenta está bloqueada con ``passwd -l``.
  * ``99999`` días es como decir que no caduca nunca. Se cambia con ``chage``.

  .. raw:: html

     </details>

* .. raw:: html

     <details class="mas linea" id="ejemplo-group"><summary><strong>/etc/group</strong> - Miembros de grupos secundarios, el grupo principal en /etc/passwd.</summary>

  Cada línea es un grupo, con cuatro datos:

  .. image:: imagenes/group_linea.png
     :alt: Los cuatro datos de una línea de /etc/group: grupo, contraseña, GID y miembros

  .. code-block:: text

     sudo:x:27:alumno
     alumno:x:1000:
     GA:x:1001:tunombre3,tunombre4

  En **Miembros** solo salen los que tienen el grupo como **secundario**. Por eso tunombre1 no aparece en GA, aunque es su grupo principal: eso está en ``/etc/passwd``, en el GID **1001**.

  .. raw:: html

     </details>

* **/etc/skel/**  - Plantilla para archivos iniciales del directorio personal ($HOME)
* **/etc/adduser.conf** - Configuración del comando ``adduser``
* **/etc/login.defs** - Valores por defecto de ``useradd``: primer UID (1000), días que dura la contraseña (99999)...
* **/etc/sudoers** - Quién puede usar ``sudo``; se edita con ``visudo`` (ver :ref:`visudo`)
* **/etc/pam.d/** - Módulos de autenticación (PAM) (LDAP, Kerberos, biométrica)
* **~/.bashrc**   - Configuración personal de Bash por usuario (``/etc/bash.bashrc`` Configuración Bash global)

Gestión de grupos
=================

En Linux, los grupos permiten gestionar permisos de forma colectiva, asignando accesos a varios usuarios al mismo tiempo. Cada usuario tiene:

* **Grupo principal** se asigna al crear el usuario (normalmente un grupo con su mismo nombre).

* **Grupos secundarios** grupos adicionales a los que pertenece.

Podemos consultar los grupos con ``groups usuario`` y ``id usuario``

Algunos grupos predefinidos son:

* **adm**: permite leer ficheros de log y monitorizar tareas
* **cdrom**, floppy, audio, video: dan acceso a estos dispositivos
* **sudo**: sus miembros pueden ejecutar comandos como administrador con sudo (introduciendo su propia contraseña)
* **shadow**: permite acceso al fichero de contraseñas /etc/shadow
* **usuario**: cuando se crea un usuario es habitual que el sistema le asigne como grupo principal uno con el nombre del propio usuario

Para gestionar los grupos podemos utilizar los siguientes comandos:

* **groupadd** añade un grupo al sistema.
  
  .. code-block:: bash
    
   groupadd GA
   groupadd -g 1020 GA # crea el grupo con un GID específico

* **groupdel** para eliminar grupos del sistema

* **groupmod** permite modificar el nombre o GID de un grupo.
  
  .. code-block:: bash
    
   groupmod -g 1021 GA
   groupmod -n GA GB # cambia el nombre del grupo

* **gpasswd** permite administrar los grupos.
  
  .. code-block:: bash

   gpasswd -A usuario GA # señala como administrador del grupo GA al usuario
   gpasswd GA            # cambia la contraseña del grupo GA
   gpasswd -a usuario GA # añade el usuario al grupo GA
   gpasswd -d usuario GA # saca al usuario del grupo GA


Gestión de usuarios
===================

* **adduser / deluser** son los asistentes interactivos de Debian/Ubuntu para crear y borrar usuarios (piden la contraseña, crean el home a partir de /etc/skel...). Se configuran en /etc/adduser.conf.

* **useradd** añade nuevos usuarios al sistema (comando de bajo nivel, no pregunta nada).

  * -g Grupo principal que queremos tenga el usuario (debe existir previamente)
  * -d Carpeta home del usuario. Suele ser /home/nombre-usuario
  * -m Crear carpeta home si es que no existe.
  * -s Intérprete de comandos (shell) del usuario. Suele ser /bin/bash
  
  .. code-block:: bash
    
   sudo useradd -g grupo -d /home/usuario -m -s /bin/bash usuario
 
  * Para asignar una contraseña al usuario podemos ingresarla después de crearlo con ``sudo passwd usuario``, o durante la creación con la opción ``-p $(mkpasswd -m sha-512 cambiame)`` (la opción -p espera la contraseña ya cifrada). Podemos instalar mkpasswd con ``apt install whois``

* **passwd usuario** establecer la contraseña del usuario o cambiarla

  .. code-block:: bash
  
   passwd -d usuario # elimina la contraseña (la deja vacía)
   passwd -l usuario # bloquea la cuenta (añade ! a la contraseña en /etc/shadow)
   passwd -u usuario # desbloquea

* **userdel usuario** elimina el usuario. (-r elimina y borra su home)

* **usermod** modifica las propiedades de usuarios

  .. code-block:: bash
  
   usermod -s /bin/csh usuario       # cambia shell
   usermod -G cdrom,audio usuario    # establece los grupos secundarios (sustituye la lista actual)
   usermod -e 2010-1-1 usuario       # expira la cuenta en esa fecha
   usermod -g grupo usuario          # cambia el grupo principal
   usermod -aG sudo usuario          # añade (-a) el usuario a un grupo secundario sin quitar los demás

  Si el usuario tiene la sesión abierta, el cambio de grupos no se nota hasta que **sale y vuelve a entrar**.

* **chfn** cambia la información de contacto de un usuario.

* **chsh** cambia el shell del usuario especificado.

* **chage** gestiona la caducidad de la contraseña y de la cuenta del usuario.

  .. code-block:: bash

   chage -l usuario           # muestra la información de caducidad
   chage -E 2011-1-11 usuario # la cuenta expira en esa fecha
   chage -W 7 usuario         # avisa 7 días antes de que caduque la contraseña
   chage -M 7 usuario         # la contraseña dura 7 días como máximo,
                              # después deberá cambiarla de forma obligatoria


Cambiar de usuario
==================

Hay dos formas de trabajar como otro usuario, y cada una pide una contraseña distinta:

* **su** pide la contraseña **del otro usuario**. A root no se la pide.
* **sudo** pide **la tuya**, y solo te deja si tienes permiso (ver :ref:`visudo`).

.. code-block:: bash

   su - tunombre1               # entra como tunombre1, en su carpeta y con su configuración
   su tunombre1                 # cambia de usuario, pero sigue en la misma carpeta
   su - tunombre1 -c 'orden'    # ejecuta una sola orden como tunombre1
   sudo orden                   # ejecuta una sola orden como root
   sudo -i                      # entra como root
   exit                         # vuelve al usuario anterior

En Ubuntu root no tiene contraseña, por eso ``su -`` a secas, que es entrar como root, no funciona y se usa ``sudo -i``.

Comandos adicionales
====================

visudo
^^^^^^

Tradicionalmente, **visudo** abre el archivo **/etc/sudoers** con el editor de texto vi (comprobando la sintaxis antes de guardar, por eso nunca se edita el archivo directamente). Sin embargo, Ubuntu ha configurado visudo para utilizar el editor de texto nano en su lugar.
Para cambiarlo de nuevo a vi, ejecuta el siguiente comando: ``sudo update-alternatives --config editor``.
En una regla de sudoers encontramos los siguientes campos:

.. code-block:: bash

  usuario ALL=(ALL:ALL) ALL 

* El **primer campo** indica el nombre de usuario al que se aplicará la regla.

* El primer "**ALL**" indica que esta regla se aplica a todos los hosts.

* **(ALL:ALL)** Esta parte de la regla especifica el usuario y el grupo al que se puede cambiar mediante sudo. En este caso, "ALL" significa que el usuario puede cambiar a cualquier usuario y grupo. Podrías restringirlo a un usuario y grupo específico si lo deseas.

* El último **ALL** indica los comandos específicos que un usuario puede ejecutar con privilegios de administrador. Por ejemplo ``usuario ALL=(ALL:ALL) /bin/ls, /usr/bin/apt-get``

Más comandos
^^^^^^^^^^^^

.. code-block:: bash

 $ whoami                   # con qué usuario estoy
 alumno

 $ groups                   # a qué grupos pertenezco
 alumno adm dialout cdrom sudo plugdev lpadmin sambashare

 $ id                       # mi UID y mis grupos, con sus números
 uid=1000(alumno) gid=1000(alumno) grupos=4(adm),20(dialout),24(cdrom),
 27(sudo),46(plugdev),105(lpadmin),122(sambashare),1000(alumno)

 $ who                      # quién está conectado, desde cuándo y desde dónde
 alumno tty7 2011-02-09 09:52 (:0)
 alumno pts/0 2011-02-09 10:05 (:0.0)
 alumno pts/1 2011-02-09 10:10 (:0.0)
 alumno pts/2 2011-02-09 10:19 (:0.0)
 alumno pts/4 2011-02-09 11:10 (:0.0)
 profesor pts/5 2011-02-09 11:12
 profesor pts/6 2011-02-09 11:19 (192.168.248.1)
 
 $ w                        # quién está conectado y qué está haciendo
 11:19:52 up 1:29, 7 users, load average: 1.47, 1.03, 0.97
 USER TTY FROM LOGIN@ IDLE JCPU PCPU WHAT
 alumno tty7 :0 09:52 1:28m 6:56 1.42s gnome-session
 alumno pts/0 :0.0 10:05 9.00s 0.47s 0.47s bash
 alumno pts/1 :0.0 10:10 4:11 1.06s 1.06s bash
 alumno pts/2 :0.0 10:19 31:30 1:26 1:25 texmacs.bin
 alumno pts/4 :0.0 11:10 6:19 0.62s 17.92s gnome-terminal
 profesor pts/5 - 11:12 1:18 1.36s 0.56s -bash
 profesor pts/6 192.168.248.1 11:19 19.00s 0.34s 0.34s -bash

 $ last                     # los últimos accesos al sistema
 profesor pts/6 192.168.248.1 Wed Feb 9 11:19 still logged in
 profesor pts/5 Wed Feb 9 11:12 still logged in
 profesor pts/5 Wed Feb 9 11:12 - 11:12 (00:00)
 alumno pts/5 :0.0 Wed Feb 9 11:10 - 11:12 (00:01)
 alumno pts/4 :0.0 Wed Feb 9 11:10 still logged in

 $ finger dani              # información de un usuario (hay que instalarlo: apt install finger)
 Login: dani                             Name: (null)
 Directory: /home/dani                   Shell: /bin/bash
 On since Sun Feb 27 19:12 (CET) on pts/18 from 74.125.230.178
 No mail.
 No Plan.

 # getent pregunta al sistema, venga el dato de los archivos de /etc o de la red (LDAP, NIS...)
 $ getent passwd            # todos los usuarios
 $ getent passwd usuario    # un usuario concreto
 $ getent group             # todos los grupos
 $ getent hosts google.com  # la IP de un equipo
 $ getent services ssh      # el puerto de un servicio

 # mensajes entre usuarios conectados
 $ write usuario            # escribe a un usuario
 $ wall "mensaje"           # escribe a todos
 $ mesg n                   # no recibir mensajes (mesg y: recibirlos)

 $ newgrp GA                # abre una shell con GA como grupo principal

Añadir Quotas a los usuarios
============================

Las cuotas limitan lo que puede ocupar un usuario o un grupo en un sistema de archivos, por ejemplo en ``/home``. Hay dos límites:

* **Cuota blanda**: es un aviso. Se puede pasar, pero solo durante un **periodo de gracia**, 7 días si no se cambia. Si en ese tiempo no se baja, empieza a funcionar como la dura.
* **Cuota dura**: es el tope. No se puede pasar nunca: la escritura se corta con ``Disk quota exceeded``.

Se activan en la línea de ``/home`` del ``/etc/fstab``, con las opciones ``usrquota,grpquota``, y se manejan con estos comandos:

.. code-block:: bash

   quotacheck -cugm /home                        # la primera vez: calcula lo que ocupa cada uno
   quotaon -ugv /home                            # las activa
   setquota -u usuario 5M 10M 0 0 /home          # blanda de 5 MB y dura de 10 MB
   setquota -g grupo 5M 10M 0 0 /home            # lo mismo para un grupo
   edquota usuario                               # lo mismo, editándolo con vi
   quota -s -u usuario                           # cómo va un usuario
   repquota -vu /home                            # informe de todos los usuarios; con -vg, de los grupos

Los dos ceros de ``setquota`` son los límites de **número de archivos**: ``0`` es sin límite. Está paso a paso en el ejercicio 5 de :doc:`03_ejercicios_ubuntu_server`.

.. raw:: html

   <style>
   details.mas{margin:0 0 1em}
   details.mas>summary{cursor:pointer;font-weight:bold;padding:.2em 0}
   details.linea{margin:0}
   details.linea>summary{font-weight:normal;padding:0}
   details.linea[open]{margin-bottom:1em}
   </style>

.. toctree::
   :hidden:

   03_ejercicios_ubuntu_server.rst
   03_cuestionario_permisos_usuarios_grupos.rst
