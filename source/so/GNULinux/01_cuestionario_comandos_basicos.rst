*****************************
Cuestionario comandos básicos
*****************************

.. cuestionario::

   1. Listar y comodines:
      - 1. ¿Cómo listarías todos los archivos que empiecen por t?
        (x) ls t*
        ( ) ls all t
        ( ) ls t
      - 2. ¿Cómo listarías todos los archivos que terminan en odt y odg?
        (x) ls *odt *odg
        ( ) ls odf odg
        ( ) ls od*
      - 3. ¿Qué comando ejecutarías para hacer la carpeta dir1 oculta?
        (x) mv dir1 .dir1
        ( ) hide dir1
        ( ) cover dir1
      - 4. ¿Cómo listarías las carpetas y archivos ocultos de la carpeta actual?
        (x) ls -la
        ( ) ls
        ( ) ls -hide
      - 5. ¿Cuál es el propósito del comando ls -l?
        ( ) Mostrar solo los nombres de los archivos en un directorio
        (x) Mostrar una lista detallada de archivos y directorios
        ( ) Mostrar los archivos ocultos en un directorio
        ( ) Mostrar el tamaño en bytes de los archivos en un directorio
      - 6. ¿Qué comando nos muestra la hora actual?
        (x) date
        ( ) clock
        ( ) hour
      - 7. ¿Qué comando nos muestra el calendario sin utilizar el entorno gráfico?
        (x) cal
        ( ) calendar
        ( ) day
      - 8. ¿Qué comando crea un archivo vacío o actualiza su fecha de modificación?
        (x) touch
        ( ) mkdir
        ( ) cat

   2. Enlaces e inodos:
      - 1. ¿Qué comando crea un enlace simbólico de A.dat llamado B.dat?
        (x) ln -s A.dat B.dat
        ( ) ln A.dat B.dat
        ( ) link -s B.dat A.dat
      - 2. Sin la opción -s, ln crea...
        (x) un enlace duro
        ( ) un enlace simbólico
        ( ) una copia del archivo
      - 3. ¿Comparten el mismo inodo un archivo y su enlace duro?
        (x) Sí
        ( ) No
      - 4. ¿Qué comando muestra la información del inodo de un archivo?
        (x) stat
        ( ) file
        ( ) cat -i
      - 5. ¿Con qué comando vemos los inodos al listar?
        (x) ls -ai
        ( ) ls -al
        ( ) ls -as
      - 6. Tenemos A.dat, su enlace duro B.dat y su enlace simbólico C.dat. Si borramos A.dat, ¿qué pasa?
        (x) B.dat sigue mostrando el contenido; C.dat queda roto
        ( ) B.dat queda roto; C.dat sigue mostrando el contenido
        ( ) Se borran también B.dat y C.dat
      - 7. ¿Se puede hacer un enlace duro a una carpeta?
        (x) No, a una carpeta solo se le puede hacer un enlace simbólico
        ( ) Sí, igual que a un archivo
        ( ) Sí, pero solo si la carpeta está vacía

   3. Copiar, mover, crear y borrar:
      - 1. Queremos copiar la carpeta B a una nueva carpeta llamada C, ¿qué comando ejecutamos?
        (x) cp -r B C
        ( ) cp B C
        ( ) copy B C
      - 2. Queremos renombrar la carpeta B a una nueva carpeta que no existe llamada C, ¿qué comando ejecutamos?
        (x) mv B C
        ( ) rename B C
        ( ) rm B C
      - 3. En el caso anterior, si la carpeta C existiese:
        (x) La carpeta B se mueve dentro de la carpeta C
        ( ) La carpeta B sobreescribe la carpeta C
        ( ) No se puede hacer, da un error ya que la carpeta C existe
      - 4. Ejecutamos los siguientes comandos, ¿qué obtenemos?
        fichero:
           $ tree A
           A
           ├── B
           └── C
           $ mv A/B/ A/C/
           $ ls A/C
        (x) B
        ( ) no se puede acceder
        ( ) C
      - 5. Ejecutamos los siguientes comandos, ¿qué obtenemos?
        fichero:
           $ mkdir A1
           $ cd A1
           $ mkdir B1
           $ cd B1
           $ mkdir C1
           $ mkdir ../B2
           $ mkdir ../B2/E1
           $ cd ..
           $ cd ..
           $ ls A1/B2
        (x) E1
        ( ) B2
        ( ) no se puede acceder
      - 6. ¿Qué opción se utiliza con el comando mkdir para crear varios directorios anidados en una sola ejecución?
        (x) -p
        ( ) -m
        ( ) -d
        ( ) -r
      - 7. ¿Cuál es el comando para mover el archivo "archivo.txt" al directorio "destino" y cambiar su nombre a "nuevo_archivo.txt"?
        (x) mv archivo.txt destino/nuevo_archivo.txt
        ( ) rename archivo.txt nuevo_archivo.txt destino
        ( ) cp archivo.txt destino/nuevo_archivo.txt
        ( ) move archivo.txt destino/nuevo_archivo.txt
      - 8. ¿Cuál es el propósito del comando cp -r?
        ( ) Cambiar la ubicación actual en el sistema de archivos
        (x) Copiar un directorio completo con todos sus contenidos
        ( ) Renombrar un archivo o directorio
        ( ) Mostrar una lista detallada de archivos y directorios
      - 9. ¿Qué opción se utiliza con el comando rm para eliminar un directorio y su contenido de forma recursiva?
        ( ) -f
        (x) -r
        ( ) -d

   4. Rutas y navegación:
      - 1. El comando pwd se utiliza para:
        (x) Imprimir el nombre del directorio actual
        ( ) Cambiar de directorio
        ( ) Salir del directorio actual
      - 2. Soy el usuario X y me encuentro en /bin, ¿cuál de los siguientes comandos NO nos llevaría a nuestro home?
        (x) cd X
        ( ) cd
        ( ) cd /home/X
        ( ) cd $HOME
      - 3. Tenemos el usuario X, ¿dónde se encontrará su home por defecto?
        (x) /home/X
        ( ) /home
        ( ) /X
      - 4. Una vez situados en nuestro $HOME, ¿cómo podríamos ver lo que ocupa?
        (x) du -skh
        ( ) free
        ( ) df -h
      - 5. Es una ruta absoluta:
        (x) /home/user1/Desktop
        ( ) ~/Desktop
        ( ) ../Desktop
      - 6. No es una ruta absoluta:
        ( ) /home/user1/Desktop
        ( ) /
        (x) ../Desktop
      - 7. ¿Cuál es el comando utilizado para cambiar el directorio actual?
        (x) cd
        ( ) change
        ( ) dir
        ( ) chdir
      - 8. ¿Cómo volvemos al directorio anterior?
        (x) cd -
        ( ) cd ..
        ( ) cd ~

   5. Buscar archivos:
      - 1. ¿Cuál es el propósito del comando find?
        ( ) Mostrar una lista detallada de archivos en un directorio
        (x) Buscar archivos y directorios en el sistema de archivos
        ( ) Cambiar el directorio actual
        ( ) Mostrar la ubicación actual en el sistema de archivos
      - 2. ¿Qué opción se utiliza con el comando find para buscar archivos con un nombre específico?
        ( ) -n
        (x) -name
        ( ) -f
        ( ) -file
      - 3. ¿Qué opción se utiliza con el comando find para buscar archivos según su tamaño?
        ( ) -s
        (x) -size
        ( ) -b
        ( ) -blocks
      - 4. ¿Qué comando se utiliza para encontrar la ubicación de un archivo binario y sus fuentes?
        ( ) find
        ( ) locate
        (x) whereis
        ( ) search
      - 5. ¿Por qué locate es mucho más rápido que find?
        (x) Porque busca en una base de datos preconstruida
        ( ) Porque busca solo en el home
        ( ) Porque no busca en los subdirectorios
      - 6. ¿Qué comando actualiza la base de datos de locate?
        (x) sudo updatedb
        ( ) sudo locate --update
        ( ) sudo apt update
      - 7. ¿find busca en tiempo real recorriendo el sistema de archivos?
        (x) Sí
        ( ) No

   6. Compresión:
      - 1. Tenemos el directorio casas, ¿cómo hacemos casas.tar?
        (x) tar -cf casas.tar casas
        ( ) tar -xvf casas.tar casas
        ( ) tar -cf casas casas.tar
      - 2. Tenemos casas.tar, ¿cómo obtenemos el directorio casas?
        (x) tar -xvf casas.tar
        ( ) tar -cf casas.tar
        ( ) tar -xvf casas
      - 3. ¿Cómo creamos casas.tar.gz, comprimido con gzip, a partir del directorio casas?
        (x) tar -czvf casas.tar.gz casas
        ( ) tar -xzvf casas.tar.gz casas
        ( ) gzip -r casas casas.tar.gz
      - 4. ¿Cómo lo extraemos?
        (x) tar -xzvf casas.tar.gz
        ( ) tar -czvf casas.tar.gz
        ( ) unzip casas.tar.gz
      - 5. ¿Cómo listamos su contenido sin descomprimirlo?
        (x) tar -tvzf casas.tar.gz
        ( ) tar -lvzf casas.tar.gz
        ( ) cat casas.tar.gz
      - 6. ¿Qué guarda una copia incremental?
        (x) Solo los archivos nuevos o modificados desde la copia anterior
        ( ) Todos los archivos, comprimidos
        ( ) Solo los archivos borrados desde la copia anterior
      - 7. ¿Qué opción de tar hace copias incrementales usando un archivo .snar?
        (x) -g
        ( ) -i
        ( ) -u
      - 8. ¿Cómo extraemos solo el archivo datos/a.txt de copia.tar.gz?
        (x) tar -xzvf copia.tar.gz datos/a.txt
        ( ) tar -czvf copia.tar.gz datos/a.txt
        ( ) tar -xzvf datos/a.txt copia.tar.gz
      - 9. ¿Qué hace tar -cvf A.tar A?
        (x) Junta la carpeta A en un solo archivo, sin comprimirla
        ( ) Junta la carpeta A en un solo archivo y la comprime
        ( ) Extrae la carpeta A del archivo A.tar

   7. Visualizadores de archivos:
      - 1. ¿Cuál es el propósito principal del comando cat?
        ( ) Mostrar una lista de archivos en un directorio
        (x) Mostrar el contenido de un archivo
        ( ) Copiar archivos y directorios
        ( ) Mover archivos y directorios
      - 2. ¿Qué opción se utiliza con el comando cat para numerar las líneas de un archivo?
        ( ) -l
        (x) -n
        ( ) -nl
        ( ) -c
      - 3. ¿Cuál es el propósito del comando more?
        (x) Mostrar el contenido de un archivo página por página
        ( ) Mostrar una lista de archivos en un directorio
        ( ) Editar el contenido de un archivo
        ( ) Buscar archivos y directorios en el sistema de archivos
      - 4. ¿Qué tecla se utiliza con more para avanzar una página?
        ( ) q
        ( ) exit
        ( ) next
        (x) espacio
      - 5. ¿Cuál es el propósito del comando more +n archivo?
        ( ) Mostrar el contenido de un archivo de manera interactiva
        (x) Mostrar el contenido de un archivo a partir de la línea n
        ( ) Mostrar el contenido de un archivo con números de línea
        ( ) Editar el contenido de un archivo
      - 6. ¿Qué visor permite moverse con las flechas, hacia delante y hacia atrás, por el archivo?
        ( ) cat
        ( ) more
        (x) less

   8. Editor vi:
      - 1. ¿Cuál es el propósito del comando vi?
        ( ) Mostrar el contenido de un archivo
        ( ) Copiar archivos y directorios
        ( ) Mover archivos y directorios
        (x) Editar el contenido de un archivo
      - 2. ¿Qué se utiliza en el modo de comandos para guardar los cambios y salir del editor?
        ( ) q
        ( ) exit
        (x) :wq
        ( ) save
      - 3. ¿Qué tecla se utiliza para cambiar al modo de inserción antes de la posición del cursor?
        (x) i
        ( ) a
        ( ) o
        ( ) r
      - 4. ¿Cuál es el propósito del comando :q!?
        ( ) Guardar los cambios y salir del editor
        (x) Salir del editor sin guardar los cambios
        ( ) Guardar los cambios y guardar una copia de seguridad
        ( ) Volver al modo de comandos después de editar
      - 5. ¿Cuál es el propósito del comando :w?
        (x) Guardar los cambios realizados en el archivo
        ( ) Salir del editor
        ( ) Buscar una palabra específica en el archivo
        ( ) Cambiar al modo de inserción
      - 6. ¿Cuál es el propósito del comando :set nu?
        ( ) Guardar los cambios y salir del editor
        ( ) Cambiar al modo de inserción
        (x) Mostrar los números de línea en el archivo
      - 7. ¿Qué tecla se utiliza en el modo de comandos para eliminar el carácter bajo el cursor?
        ( ) d
        (x) x
        ( ) dd
      - 8. ¿Qué tecla se utiliza en el modo de comandos para deshacer el último cambio realizado?
        (x) u
        ( ) x
        ( ) r
        ( ) d
      - 9. ¿Qué tecla se utiliza en el modo de comandos para copiar una línea completa?
        ( ) c
        ( ) v
        (x) yy
        ( ) cc
      - 10. ¿Qué comando se utiliza para buscar y reemplazar texto en todo el archivo?
        ( ) /replace/nuevo/g
        ( ) :replace/texto/nuevo
        (x) :%s/texto/nuevo/g
        ( ) replace
      - 11. ¿Cuál es el propósito del comando :e?
        ( ) Salir del editor
        ( ) Guardar los cambios realizados en el archivo
        ( ) Cambiar al modo de inserción
        (x) Abrir un nuevo archivo para edición
      - 12. Con vim instalado, hemos deshecho un cambio con u y queremos rehacerlo, ¿qué pulsamos?
        (x) Ctrl + r
        ( ) Shift + R
        ( ) Ctrl + z
        ( ) r
      - 13. ¿Para qué sirve la variable EDITOR?
        (x) Indica el editor que abren por defecto otros programas, como crontab -e
        ( ) Guarda la lista de archivos que hemos editado
        ( ) Cambia los colores del editor vi
        ( ) Instala el editor que le indiquemos

   9. Alias y la variable PATH:
      - 1. ¿Cómo creamos el alias ll para ls -l?
        (x) alias ll='ls -l'
        ( ) alias 'ls -l'=ll
        ( ) ll = alias ls -l
      - 2. ¿En qué archivo lo guardamos para que esté disponible cada vez que abrimos una terminal?
        (x) ~/.bashrc
        ( ) /etc/passwd
        ( ) ~/.alias
      - 3. ¿Qué contiene la variable PATH?
        (x) Las carpetas donde bash busca los comandos
        ( ) La carpeta en la que estamos
        ( ) La lista de comandos instalados
      - 4. El script hola.sh está en la carpeta actual y tiene permiso de ejecución. Al escribir hola.sh sale "command not found", ¿por qué?
        (x) Porque la carpeta actual no está en el PATH, hay que escribir ./hola.sh
        ( ) Porque los scripts solo los puede ejecutar root
        ( ) Porque el nombre no puede llevar .sh
      - 5. ¿Cómo añadimos la carpeta ~/bin al PATH sin perder las que ya tiene?
        (x) export PATH=$PATH:~/bin
        ( ) export PATH=~/bin
        ( ) export ~/bin=PATH
      - 6. ¿Qué comando nos dice en qué carpeta está el comando ls?
        (x) which ls
        ( ) pwd ls
        ( ) find ls

   10. Instalar software:
      - 1. ¿Qué hace apt update?
        (x) Actualiza la lista de paquetes disponibles
        ( ) Actualiza todos los paquetes instalados
        ( ) Instala un paquete
      - 2. ¿Qué hace apt upgrade?
        ( ) Actualiza la lista de paquetes disponibles
        (x) Actualiza todos los paquetes instalados
        ( ) Reinstala el sistema
      - 3. ¿Qué comando desinstala un paquete eliminando también sus ficheros de configuración?
        (x) apt purge
        ( ) apt remove
        ( ) apt clean
      - 4. ¿Cómo instalamos manualmente un paquete .deb ya descargado?
        (x) dpkg -i paquete.deb
        ( ) apt update paquete.deb
        ( ) install paquete.deb
      - 5. ¿Qué comando nos dice a qué paquete pertenece el archivo /usr/bin/scp?
        (x) dpkg -S /usr/bin/scp
        ( ) dpkg -L /usr/bin/scp
        ( ) dpkg -i /usr/bin/scp
      - 6. ¿Qué comando muestra los archivos que ha instalado el paquete openssh-client?
        (x) dpkg -L openssh-client
        ( ) dpkg -S openssh-client
        ( ) apt install openssh-client
      - 7. ¿Qué comando se usa en Fedora en lugar de apt?
        ( ) pacman
        (x) dnf
        ( ) zypper
        ( ) dpkg

   11. Red y copias de seguridad:
      - 1. ¿Qué comando muestra la IP local?
        (x) ip a
        ( ) ipconfig
        ( ) ifshow
      - 2. En un Ubuntu moderno, ¿dónde se configura la red con NetPlan?
        (x) En un archivo .yaml de /etc/netplan
        ( ) En /etc/network/interfaces
        ( ) En /etc/ip.conf
      - 3. ¿Cómo aplicamos la configuración de NetPlan?
        (x) sudo netplan apply
        ( ) sudo netplan start
        ( ) sudo systemctl reload netplan
      - 4. ¿Qué opción de rsync elimina en el destino los archivos que no existen en el origen?
        (x) --delete
        ( ) --exclude
        ( ) --remove
      - 5. ¿Qué opción de rsync simula la sincronización sin realizar cambios?
        (x) -n (dry-run)
        ( ) -s
        ( ) -x
      - 6. ¿Qué hace sudo netplan try?
        (x) Aplica los cambios y, si no los confirmamos, vuelve a la configuración anterior
        ( ) Comprueba que el archivo está bien escrito, sin aplicar los cambios
        ( ) Borra la configuración de la red
