*********************
Permisos en GNU/Linux
*********************

El sistema de permisos en Linux se basa en un esquema de usuarios/grupos. A estos usuarios y grupos se les asignan distintos derechos sobre los archivos y directorios. Todos los archivos y directorios en Linux tienen permisos que verifican quien puede hacer o no alguna acción con él. Copia en tu cuaderno el siguiente esquema de permisos:

* Existen **tres tipos** diferentes de **permisos**:

  * **r**: read (lectura)
  * **w**: write (escritura)
  * **x**: execute (ejecución)

* Existen **tres tipos** diferentes de **identidades** (y una abreviatura para referirse a todas):

  * **u**: usuario propietario del archivo
  * **g**: grupo al que pertenece
  * **o**: otros usuarios
  * **a**: todas las anteriores (a = ugo)

.. code-block:: bash
   
 $ ls -la fecha.sh
 
 - rw- r-- r-- 1 alumno GA     5 ene 4 19:02 fecha.sh
 ↑ ↑   ↑   ↑   ↑ ↑      ↑      ↑ ↑           ↑
 1 2   3   4   5 6      7      8 9           10
 1 : Tipo de archivo = - es un archivo regular [d = directorio; l = enlace simbólico; ...]
 2 : Permisos = los permisos para el propietario son de lectura y escritura
 3 : Permisos = el grupo tiene permiso de sólo lectura
 4 : Permisos = los otros usuarios tienen el permiso de sólo lectura
 5 : Enlaces = número de enlaces físicos (hard links) que apuntan al archivo
 6 : Propietario = el usuario alumno es el propietario de este archivo
 7 : Grupo = este archivo pertenece al grupo GA
 8 : Tamaño = su tamaño es de 5 bytes
 9 : Fecha = fecha de la última modificación
 10 : Nombre = el archivo se llama fecha.sh

Los permisos no significan lo mismo en un archivo que en una carpeta:

.. list-table::
   :header-rows: 1
   :widths: 14 32 54

   * - Permiso
     - En un archivo
     - En una carpeta
   * - **r**
     - ver su contenido
     - listar lo que hay dentro (``ls``)
   * - **w**
     - modificarlo
     - crear, borrar y renombrar lo que hay dentro; necesita también la **x**
   * - **x**
     - ejecutarlo
     - entrar en ella (``cd``)

Por eso, para **borrar un archivo** no cuentan los permisos del archivo, sino los de la carpeta en la que está.

* **Solo se aplica un grupo de permisos**, no se suman. Linux mira primero si eres el dueño; si no, si estás en el grupo; y si no, eres «otros». Con ``---rwxrwx`` el dueño no puede leer el archivo aunque esté en el grupo, pero sí cambiarle los permisos con ``chmod``.
* **Para ver los permisos de una carpeta** vale ``ls -la carpeta``: son los de la línea del punto (``.``), que es la propia carpeta; ``..`` es la que la contiene. Con ``ls -ld carpeta`` sale solo esa línea, sin lo que hay dentro.

* **chmod** cambia los permisos de lectura, escritura y ejecución del archivo o directorio

  .. code-block:: bash

   chmod a+x fecha.dat    # damos permisos de ejecución a todos
   chmod u+rw fecha.dat   # damos permisos de lectura y escritura al usuario propietario
   chmod o-r fecha.dat    # quitamos permisos de lectura a los otros usuarios
   chmod g+w fecha.dat    # damos permisos de escritura a los usuarios del grupo
   chmod -R a+rwx carpeta # -R cambiar los permisos de forma recursiva
   
* **Notación octal (numérica)**

  .. code-block:: bash
   
   Octal Binario Permisos efectivos
     0    0 0 0    - - -
     1    0 0 1    - - x
     2    0 1 0    - w -
     3    0 1 1    - w x
     4    1 0 0    r - -
     5    1 0 1    r - x
     6    1 1 0    r w -
     7    1 1 1    r w x
     
    r  : read = 4 = 100
    w  : write = 2 = 010
    x  : execute = 1 = 001
    
    rwx = 100 + 010 + 001 = 111 = 4+2+1 = 7
    r-x = 100 + 001 = 101 = 4+1 = 5
    
    chmod a+rwx = chmod 777
    chmod a-rwx = chmod 000
    chmod a+rw = chmod 666
    
    rwxr-x--- (750)
    r-xr--r-- (544)
    
* **chown** cambia el propietario y el grupo del archivo o directorio
  
  .. code-block:: bash
   
   chown alumno2:GB foto.jpg
   
* **chgrp** cambia el grupo del archivo o directorio

  .. code-block:: bash
   
   chgrp smr2 foto.jpg   
    
* **umask** cambia el valor por defecto de los permisos que se definen para un nuevo archivo. La máscara indica los permisos que se quitan: con ``umask 022`` los directorios nuevos se crean con 755 (777−022) y los archivos con 644 (666−022).

      



Permisos especiales (setuid, setgid, sticky bit)
================================================

| Bit setuid --> 4000
| Bit setgid --> 2000
| Sticky bit --> 1000

* **setuid** permite que un fichero ejecutable se ejecute con los permisos del propietario del fichero

  .. code-block:: bash
  
   $ chmod u+s /bin/su
   $ ls -l /bin/su
    -rwsr-xr-x 1 root root 40128 mar 29 11:25 /bin/su
    
   $ ls -la /usr/bin/passwd
    -rwsr-xr-x 1 root root 54256 mar 29 11:25 /usr/bin/passwd

* **setgid** permite que un fichero ejecutable se ejecute con los permisos del grupo al que pertenece el fichero. Aplicado a un directorio, hace que todo lo que se cree dentro **herede el grupo del directorio** en vez del grupo principal de quien lo crea; por eso se usa en carpetas compartidas. En el ejemplo, la carpeta carpetaGA tiene permisos 770 y le añadimos el bit setgid (2770); al crear root un archivo dentro, el archivo pertenece al grupo GA:

  .. code-block:: bash
  
   $ ls -la
   drwxrwx---  6 usuario1 GA      4096 sep 18 09:37 carpetaGA
   
   $ chmod g+s carpetaGA/
   drwxrws---  2 usuario1 GA      4096 sep 18 09:46 carpetaGA
   
   $ su
   $ cd carpetaGA/
   $ touch test
   $ ls -la
   -rw-r--r-- 1 root     GA      0 sep 18 09:47 test
   
   $ whoami
   root

* **sticky** en un directorio con permisos de escritura para todos, impide que un usuario borre o renombre los archivos de los demás: solo puede hacerlo el propietario del archivo (o root). Este bit se asigna siempre en /tmp y /var/tmp

  /tmp tiene permisos 777, el bit sticky se asignaría del siguiente modo:

  .. code-block:: bash
      
    chmod 1777 /tmp
    
    #otra forma:
    chmod o+t /tmp
    
    #Si hacemos un ls veremos la “t” asignada:
    $ls -la / | grep tmp
    drwxrwxrwt  13 root root  4096 2011-04-24 20:55 tmp

Listas de control de acceso (ACL)
=================================

Con los permisos normales, un fichero o directorio solo tiene **un** propietario y **un** grupo. Si otro grupo o un usuario concreto necesita acceder, habría que abrir los permisos a «otros» (y entonces entra todo el mundo) o meter a esos usuarios en el grupo (y entonces tienen todos sus permisos).

Las **ACL** (*Access Control Lists*) permiten añadir permisos para más usuarios y grupos, sin tocar los permisos normales. Es lo mismo que añadir varios usuarios y grupos en la pestaña *Seguridad* de una carpeta en Windows. Las herramientas están en el paquete ``acl`` (si no está instalado: ``apt install acl``).

* **getfacl** muestra las ACL de un fichero o directorio.
* **setfacl** las cambia:

  .. code-block:: bash

   setfacl -m g:GB:rx carpeta        # añade (-m, modificar) lectura y ejecución al grupo GB
   setfacl -m u:alumno2:rwx carpeta  # añade todos los permisos al usuario alumno2
   setfacl -x u:alumno2 carpeta      # quita (-x) la entrada de alumno2
   setfacl -b carpeta                # borra (-b) todas las ACL
   setfacl -d -m g:GB:rx carpeta     # ACL por defecto (-d): la heredan los ficheros y carpetas que se creen dentro

Cuando un fichero tiene ACL, ``ls -l`` muestra un **+** al final de los permisos:

.. code-block:: bash

   $ setfacl -m g:GB:rx carpetaGA
   $ ls -ld carpetaGA
   drwxrwx---+ 2 root GA 4096 sep 18 10:02 carpetaGA

   $ getfacl carpetaGA
   # file: carpetaGA
   # owner: root
   # group: GA
   user::rwx
   group::rwx
   group:GB:r-x
   mask::rwx
   other::---

Las líneas ``user::``, ``group::`` y ``other::`` son los permisos normales, y ``group:GB:r-x`` es la entrada que hemos añadido. La línea **mask** es el máximo de permisos que pueden tener las entradas añadidas y el grupo: ``setfacl`` la calcula sola y, con ACL, es lo que ``ls -l`` muestra en la parte del grupo. Si un permiso aparece en una entrada pero no en la máscara, ``getfacl`` lo marca como ``#effective:`` con los permisos que de verdad se aplican.
