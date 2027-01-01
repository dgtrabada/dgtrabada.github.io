****************************************
Cuestionario permisos, usuarios y grupos
****************************************

.. cuestionario::

   1. Comandos de permisos:
      - 1. ¿Cuál es el propósito del comando chmod?
        ( ) Cambiar el nombre de un archivo o directorio
        (x) Cambiar los permisos de un archivo o directorio
        ( ) Mostrar el contenido de un archivo
        ( ) Copiar archivos y directorios
      - 2. ¿Qué opción se utiliza con el comando chmod para agregar permisos de ejecución a un archivo?
        (x) +x
        ( ) -x
        ( ) e
        ( ) execute
      - 3. ¿Qué opción se utiliza con el comando chmod para cambiar los permisos de forma recursiva?
        ( ) -r
        ( ) -f
        (x) -R
        ( ) -d
      - 4. ¿Cuál es el propósito del comando chown?
        ( ) Cambiar los permisos de un archivo o directorio
        (x) Cambiar el propietario de un archivo o directorio
        ( ) Cambiar la contraseña de un usuario
        ( ) Copiar archivos y directorios
      - 5. Para cambiar el propietario y el grupo del archivo o directorio usamos:
        (x) chown
        ( ) chgrp
        ( ) chmod
      - 6. ¿Cuál es el propósito del comando umask?
        ( ) Cambiar los permisos de un archivo o directorio
        (x) Establecer los permisos predeterminados para nuevos archivos y directorios
        ( ) Copiar archivos y directorios
        ( ) Cambiar el propietario de un archivo o directorio

   2. Usuarios y grupos:
      - 1. ¿Cuál es el propósito del comando passwd?
        ( ) Cambiar el propietario de un archivo o directorio
        (x) Cambiar la contraseña de un usuario
        ( ) Cambiar los permisos de un archivo o directorio
        ( ) Copiar archivos y directorios
      - 2. ¿Cuál es el propósito del archivo /etc/passwd?
        ( ) Almacenar contraseñas de usuarios
        ( ) Almacenar información sobre los permisos de los archivos
        (x) Almacenar información sobre los usuarios del sistema
        ( ) Almacenar información sobre los grupos del sistema
      - 3. Podemos encontrar la información de las contraseñas encriptadas en:
        (x) /etc/shadow
        ( ) /proc/group
        ( ) /etc/passwd
      - 4. ¿Cuál es el propósito del archivo /etc/group?
        ( ) Almacenar contraseñas de usuarios
        (x) Almacenar información sobre los grupos del sistema
        ( ) Almacenar información sobre los permisos de los archivos
        ( ) Almacenar información sobre los usuarios del sistema
      - 5. ¿Dónde está la plantilla de ficheros iniciales que se copian en el $HOME del nuevo usuario cuando se crea?
        (x) /etc/skel
        ( ) /etc/default
        ( ) /etc/template
      - 6. ¿Qué hace el comando **useradd -g alumnos -d /home/alumno -m -s /bin/bash alumno**?
        (x) Crea el usuario alumno con el home en /home/alumno y en el grupo alumnos
        ( ) El comando es adduser
        ( ) Ninguna es correcta
      - 7. Queremos añadir el grupo smr1 con ID = 501, ¿qué comando utilizamos?
        (x) groupadd -g 501 smr1
        ( ) groupadd -g smr1 -n 501
        ( ) groupadd -g smr1 -uid 501
      - 8. ¿Qué opción se utiliza con el comando groupadd para especificar el GID (Group ID) de un nuevo grupo?
        (x) -g
        ( ) -n
        ( ) -d
        ( ) -id
      - 9. ¿Qué opción se utiliza con el comando useradd para establecer el directorio de inicio de un nuevo usuario?
        ( ) -h
        (x) -d
        ( ) -m
        ( ) -u

   3. Interpretando los permisos:
      - 1. Ejecutamos ls -la y obtenemos:
        fichero:
           $ ls -la
           -rw-rw-r-- 1 alumno alumno 5 ene 4 19:02 fecha.sh
        (x) Todos pueden leer el archivo
        ( ) Sólo el propietario puede leer el archivo
        ( ) Los usuarios del grupo pueden ejecutar el archivo
      - 2. Quiero dar permisos de ejecución al archivo run.sh solo a los miembros de mi grupo:
        (x) chmod g+x run.sh
        ( ) chmod a+x run.sh
        ( ) chmod 777 run.sh
      - 3. Ejecutar los siguientes comandos es igual que:
        fichero:
           $ chmod a-rwx test
           $ chmod a+r test
           $ chmod u+x test
        (x) chmod 544 test
        ( ) chmod 744 test
        ( ) chmod 577 test
      - 4. Ejecutamos ls -la /usr/bin/passwd, ¿qué es la **s** que vemos en los permisos?
        fichero:
           $ ls -la /usr/bin/passwd
           -rwsr-xr-x 1 root root 54256 mar 29 11:25 /usr/bin/passwd
        (x) Es el bit setuid
        ( ) Es un error, debería ser x
        ( ) Es un error, debería ser r

   4. Práctica: crea una carpeta llamada carpeta y dentro de ella un archivo fecha.sh que contenga la línea date (puedes escribirlo con vi, nano...). Al terminar tiene que quedar así:
      fichero:
         $ mkdir carpeta
         $ cd carpeta
         $ vi fecha.sh          # escribe dentro la línea: date
         $ ls -la
         -rw-rw-r-- 1 alumno alumno 5 ene 4 19:02 fecha.sh
         $ cd ..
      texto: Ahora quítate **todos** los permisos del directorio carpeta; al listarlo tienes que obtener:
      fichero:
         $ ls -la
         d--------- 2 alumno alumno 4096 ene 4 19:02 carpeta
      texto: A partir de aquí irás dando permisos al usuario (u) del directorio poco a poco, y después de cada cambio probarás tres cosas: **entrar** (cd carpeta), **listar** (ls carpeta) y **crear** algo dentro (touch carpeta/prueba). Responde qué comando usaste y qué se puede hacer en cada paso.
      - 1. ¿Qué comando has utilizado para quitarte todos los permisos?
        ( ) chmod 777 carpeta
        (x) chmod 000 carpeta
        ( ) chmod u-x carpeta
        ( ) chown 0 carpeta
      - 2. Intenta entrar en el directorio carpeta, ¿se puede?
        ( ) Sí
        (x) No
      - 3. Dale solo permisos de ejecución al usuario del directorio carpeta. ¿Qué comando has utilizado?
        (x) chmod u+x carpeta
        ( ) chmod 001 carpeta
        ( ) chmod a+r carpeta
        ( ) chmod 400 carpeta
      - 4. Intenta entrar en el directorio carpeta, ¿se puede?
        (x) Sí
        ( ) No
      - 5. Intenta listar los archivos del directorio carpeta, ¿se puede?
        ( ) Sí
        (x) No
      - 6. Intenta crear un archivo o directorio dentro del directorio carpeta, ¿se puede?
        ( ) Sí
        (x) No
      - 7. Dale solo permisos de escritura y ejecución al usuario del directorio carpeta. ¿Qué comando has utilizado?
        ( ) chmod 600 carpeta
        ( ) chmod 030 carpeta
        (x) chmod 300 carpeta
        ( ) chmod 500 carpeta
      - 8. Intenta entrar en el directorio carpeta, ¿se puede?
        (x) Sí
        ( ) No
      - 9. Intenta listar los archivos del directorio carpeta, ¿se puede?
        ( ) Sí
        (x) No
      - 10. Intenta crear un archivo o directorio dentro del directorio carpeta, ¿se puede?
        (x) Sí
        ( ) No
      - 11. Dale permisos de lectura, escritura y ejecución al usuario del directorio carpeta. ¿Qué comando has utilizado?
        ( ) chmod 007 carpeta
        ( ) chmod 070 carpeta
        ( ) chmod 600 carpeta
        (x) chmod 700 carpeta
      - 12. Intenta entrar en el directorio carpeta, ¿se puede?
        (x) Sí
        ( ) No
      - 13. Intenta listar los archivos del directorio carpeta, ¿se puede?
        (x) Sí
        ( ) No
      - 14. Intenta crear un archivo o directorio dentro del directorio carpeta, ¿se puede?
        (x) Sí
        ( ) No
      - 15. Haz pruebas similares con el archivo fecha.sh, teniendo en cuenta que se ejecuta escribiendo ./fecha.sh en la terminal. ¿Qué comando ejecutas para darle permisos de ejecución? (cuando lo ejecutes deberías obtener la fecha actual)
        ( ) chmod u+r fecha.sh
        (x) chmod u+x fecha.sh
        ( ) chmod u+w fecha.sh
        ( ) chown +x fecha.sh

   5. Qué permite cada permiso:
      - 1. ¿Qué permite el permiso r (lectura) sobre un directorio?
        (x) Listar los recursos almacenados en él
        ( ) Entrar en él
        ( ) Crear archivos en su interior
        ( ) Borrarlo
      - 2. ¿Qué permite el permiso r (lectura) sobre un archivo?
        (x) Ver su contenido
        ( ) Modificar su contenido
        ( ) Ejecutarlo
        ( ) Cambiarle el nombre
      - 3. ¿Qué permite el permiso w (escritura) sobre un directorio?
        (x) Crear y borrar archivos en su interior
        ( ) Listar su contenido
        ( ) Entrar en él
        ( ) Cambiar su propietario
      - 4. ¿Qué permite el permiso w (escritura) sobre un archivo?
        (x) Escribir o modificar su contenido
        ( ) Ejecutarlo
        ( ) Ver su contenido
        ( ) Cambiar sus permisos
      - 5. ¿Qué permite el permiso x (ejecución) sobre un directorio?
        (x) Entrar en él
        ( ) Listar su contenido
        ( ) Crear archivos en su interior
        ( ) Ejecutar todos los programas que contiene
      - 6. ¿Qué permite el permiso x (ejecución) sobre un archivo?
        (x) Ejecutarlo
        ( ) Verlo
        ( ) Modificarlo
        ( ) Copiarlo
      - 7. Un archivo tiene los permisos ---rwxrwx. Somos su dueño y además estamos en su grupo. ¿Podemos leerlo?
        ( ) Sí, porque estamos en el grupo
        (x) No: al dueño solo se le aplican los permisos del dueño
        ( ) Sí, porque lo puede leer cualquiera
      - 8. ¿De qué depende que podamos borrar un archivo que no es nuestro?
        ( ) De los permisos del archivo
        ( ) De que el archivo esté vacío
        (x) De los permisos de la carpeta en la que está
        ( ) De que tengamos permiso de ejecución sobre el archivo

   6. Notación octal y umask:
      - 1. chmod a+rwx equivale a chmod...
        (x) 777
        ( ) 666
        ( ) 755
        ( ) 111
      - 2. chmod a+rw equivale a chmod...
        ( ) 777
        (x) 666
        ( ) 644
        ( ) 222
      - 3. ¿Qué número corresponde a rwxr-x---?
        (x) 750
        ( ) 740
        ( ) 751
        ( ) 570
      - 4. ¿Qué permisos da chmod 640 a un archivo?
        (x) rw-r-----
        ( ) rw-r--r--
        ( ) rwxr-----
      - 5. Con umask 022, ¿con qué permisos se crean los directorios nuevos?
        (x) 755
        ( ) 777
        ( ) 644
        ( ) 022
      - 6. ¿Y los archivos nuevos?
        ( ) 755
        (x) 644
        ( ) 666
        ( ) 600
      - 7. ¿Qué comando cambia solo el grupo de un archivo o directorio?
        (x) chgrp
        ( ) chown
        ( ) chmod
        ( ) groupmod

   7. Permisos especiales:
      - 1. ¿Qué bit corresponde al valor octal 4000?
        (x) setuid
        ( ) setgid
        ( ) sticky
      - 2. En un directorio con el bit setgid, lo que se crea dentro...
        (x) Hereda el grupo del directorio
        ( ) Hereda el propietario del directorio
        ( ) No se puede borrar
      - 3. ¿Qué hace el sticky bit en un directorio como /tmp?
        (x) Impide borrar o renombrar los archivos de otros usuarios
        ( ) Impide leer los archivos de otros usuarios
        ( ) Hace que el directorio no se pueda borrar nunca
      - 4. /tmp tiene permisos 777, ¿cómo le asignamos además el sticky bit?
        ( ) chmod 2777 /tmp
        ( ) chmod 4777 /tmp
        (x) chmod 1777 /tmp
        ( ) chmod 7777 /tmp

   8. Listas de control de acceso (ACL):
      - 1. ¿Qué permiten las ACL que no se puede hacer con los permisos normales?
        ( ) Dar permisos a root
        (x) Dar permisos a más usuarios y grupos además del propietario y el grupo del fichero
        ( ) Cifrar los ficheros
        ( ) Impedir que root lea un fichero
      - 2. ¿Qué hace setfacl -m g:GB:rx carpeta?
        (x) Añade permisos de lectura y ejecución al grupo GB, sin cambiar los permisos normales
        ( ) Cambia el grupo de la carpeta a GB
        ( ) Quita al grupo GB los permisos de lectura y ejecución
        ( ) Mete a los usuarios de GB en el grupo de la carpeta
      - 3. ¿Qué indica el + en drwxrwx---+?
        ( ) Que la carpeta tiene el sticky bit
        ( ) Que la carpeta tiene el bit setgid
        (x) Que la carpeta tiene ACL
        ( ) Que la carpeta tiene más de un enlace
      - 4. ¿Para qué sirve la opción -d de setfacl?
        ( ) Para borrar la ACL
        (x) Para poner una ACL por defecto, que heredan los ficheros y carpetas que se crean dentro
        ( ) Para ver las ACL
        ( ) Para aplicar la ACL a todos los discos
      - 5. ¿Qué comando muestra las ACL de un fichero?
        ( ) ls -acl fichero
        (x) getfacl fichero
        ( ) setfacl -l fichero
        ( ) chmod --acl fichero
      - 6. ¿Cómo quitamos la entrada del usuario alumno2 de la ACL de un fichero, dejando las demás?
        ( ) setfacl -b fichero
        (x) setfacl -x u:alumno2 fichero
        ( ) setfacl -m u:alumno2:--- fichero
        ( ) chmod -acl alumno2 fichero

   9. Más gestión de usuarios y grupos:
      - 1. ¿Cómo añadimos el usuario al grupo sudo sin sacarlo de sus otros grupos?
        ( ) usermod -G sudo usuario
        (x) usermod -aG sudo usuario
        ( ) useradd -G sudo usuario
        ( ) groupadd sudo usuario
      - 2. ¿Cómo eliminamos un usuario borrando también su home?
        (x) userdel -r usuario
        ( ) userdel usuario
        ( ) rm -r /home/usuario
        ( ) deluser --keep-home usuario
      - 3. ¿Qué comando muestra la información de caducidad de la contraseña de un usuario?
        (x) chage -l usuario
        ( ) passwd usuario
        ( ) id usuario
        ( ) chage -d 0 usuario
      - 4. ¿Con qué comandos podemos consultar los grupos de un usuario?
        (x) groups usuario e id usuario
        ( ) lsgroups usuario
        ( ) cat /etc/usuarios
      - 5. ¿En qué archivo está definido el grupo principal de cada usuario?
        (x) /etc/passwd
        ( ) /etc/group
        ( ) /etc/shadow
      - 6. ¿Qué grupo predefinido permite leer los ficheros de log?
        (x) adm
        ( ) sudo
        ( ) root
        ( ) log
      - 7. ¿Con qué comando se edita de forma segura el archivo /etc/sudoers?
        (x) visudo
        ( ) nano /etc/sudoers
        ( ) vi /etc/sudoers
        ( ) sudoedit /etc/passwd
      - 8. En la regla usuario ALL=(ALL:ALL) ALL de sudoers, ¿qué indica el primer ALL?
        (x) Que la regla se aplica a todos los hosts
        ( ) Que puede ejecutar todos los comandos
        ( ) Que se aplica a todos los usuarios
      - 9. Somos alumno, que puede usar sudo, y ejecutamos sudo -i. ¿Qué contraseña nos pide?
        (x) La de alumno
        ( ) La de root
        ( ) Ninguna, sudo nunca pide contraseña
      - 10. ¿Qué diferencia hay entre su tunombre1 y su - tunombre1?
        (x) Con el guion entramos en su carpeta personal y con su configuración
        ( ) Con el guion no pide la contraseña
        ( ) Con el guion entramos como root
        ( ) Ninguna, son iguales
      - 11. Añadimos un usuario a un grupo con usermod -aG, pero en su terminal abierta todavía no tiene los permisos del grupo. ¿Qué tiene que hacer?
        (x) Salir y volver a entrar
        ( ) Cambiar su contraseña
        ( ) Ejecutar chmod 777 en su carpeta

   10. Sesiones y quotas:
      - 1. ¿Qué comando muestra quién está conectado y qué está ejecutando cada uno?
        (x) w
        ( ) whoami
        ( ) groups
      - 2. ¿Qué comando muestra el historial de los últimos accesos al sistema?
        (x) last
        ( ) w
        ( ) who
        ( ) history
      - 3. ¿Para qué sirve getent (por ejemplo getent passwd)?
        (x) Consultar las bases de datos del sistema usando NSS (usuarios locales, LDAP, NIS...)
        ( ) Generar usuarios nuevos
        ( ) Encriptar contraseñas
      - 4. Para activar las quotas en /home, ¿qué opciones añadimos a su línea del fstab?
        (x) usrquota,grpquota
        ( ) quotas=on
        ( ) userlimit,grouplimit
      - 5. ¿Qué comando edita la quota de un usuario?
        (x) edquota
        ( ) quota
        ( ) repquota
        ( ) quotacheck
      - 6. ¿Qué comando crea un informe del uso de disco y quotas?
        ( ) quota
        ( ) edquota
        (x) repquota
        ( ) du -sh
      - 7. ¿Qué diferencia hay entre la cuota blanda y la cuota dura?
        ( ) La blanda es para usuarios y la dura para grupos
        (x) La blanda se puede pasar durante un periodo de gracia; la dura, nunca
        ( ) La blanda limita el número de archivos y la dura el espacio
        ( ) Ninguna
      - 8. ¿Qué hace setquota -u tunombre1 5M 10M 0 0 /home?
        (x) Pone a tunombre1 una cuota blanda de 5 MB y una dura de 10 MB
        ( ) Pone a tunombre1 una cuota blanda de 10 MB y una dura de 5 MB
        ( ) Da a tunombre1 entre 5 y 10 archivos como máximo
        ( ) Pone la cuota a todos los usuarios de /home menos a tunombre1
