****************************************
Ejercicios de administración de sistemas
****************************************

Administración y seguridad
==========================

auditoria.sh
""""""""""""

.. tabs::

    .. tab:: auditoria.sh

        Crea un script llamado **auditoria.sh** que haga un chequeo de seguridad básico del sistema, imprimiendo por cada comprobación si está bien (``[ OK ]`` en verde) o mal (``[FALLO]`` en rojo), y al final cuántos problemas ha encontrado. Ejecútalo como root para poder leer ``/etc/shadow``.

        Comprobaciones:

        1) Que solo **root** tenga UID 0 (campo 3 de ``/etc/passwd``).
        #) Que no haya cuentas **sin contraseña** (campo 2 de ``/etc/shadow`` vacío).
        #) Que ``/etc/shadow`` tenga permisos ``640`` o más restrictivos.
        #) Quién puede usar ``sudo`` (miembros del grupo sudo).
        #) Qué puertos están a la escucha (``ss -tlnp``).

        .. code-block:: bash

           sudo ./auditoria.sh
           === Auditoría de seguridad de servidor1 ===
           --- Usuarios con UID 0 ---
           [ OK ] Solo root tiene UID 0
           ...
           === 0 problemas encontrados ===

        Consejo: haz que el script termine con ``exit $problemas``, así el número de fallos queda como código de salida y se puede usar desde otro script o herramienta de monitorización.

    .. tab:: Solución

        .. literalinclude:: scripts/auditoria.sh
           :language: shell

cuentas_inactivas.sh
""""""""""""""""""""

.. tabs::

    .. tab:: cuentas_inactivas.sh

        Crea un script llamado **cuentas_inactivas.sh** que detecte los usuarios reales (UID >= 1000) que no acceden al sistema desde hace más de N días (por defecto 90), y que con la opción ``-bloquear`` además los bloquee. Ejecútalo como root.

        .. code-block:: bash

           sudo ./cuentas_inactivas.sh 90
           === Usuarios sin acceso en los últimos 90 días ===
           antiguo1 (inactivo, usa -bloquear para bloquearlo)

           sudo ./cuentas_inactivas.sh 90 -bloquear
           antiguo1 bloqueado

        Es la versión "de administrador" de **lastlog.sh**: ``lastlog -b N`` lista quién no entra desde hace más de N días, y ``usermod -L`` bloquea una cuenta. Ten cuidado de no bloquear cuentas del sistema (por eso filtramos por UID >= 1000).

    .. tab:: Solución

        .. literalinclude:: scripts/cuentas_inactivas.sh
           :language: shell

vigila_fotos.sh
"""""""""""""""

.. tabs::

    .. tab:: vigila_fotos.sh

        En la empresa no se permite que los usuarios guarden fotos grandes en el servidor. Crea un script llamado **vigila_fotos.sh** que busque las fotos (``.jpg``, ``.jpeg`` o ``.png``, en mayúsculas o minúsculas) de más de un tamaño dentro de una carpeta y retire las que no sean de **root**:

        1) La carpeta y el tamaño se pasan como parámetros; por defecto, ``/home`` y ``1M``.
        #) Cada foto se mueve a ``/root/fotos_retiradas/<usuario>/``, donde ``<usuario>`` es su propietario.
        #) Por cada foto se añade una línea a ``/root/fotos_retiradas/fotos.log`` con la fecha, el usuario y el nombre de la foto.
        #) Tiene que funcionar con nombres que tengan espacios.

        .. code-block:: bash

           sudo ./vigila_fotos.sh /home 1M
           Retirada /home/tunombre/viaje/playa 1.jpg de tunombre
           Registro en /root/fotos_retiradas/fotos.log

           sudo cat /root/fotos_retiradas/fotos.log
           20/12/2026 14:40 usuario:tunombre foto:playa 1.jpg

        Pista: ``find`` con ``-printf "%u:%p\n"`` escribe el propietario y la ruta de cada fichero; léelo con ``while IFS=: read usuario foto``. Para crear fotos de prueba sin buscar imágenes: ``truncate -s 2M "playa 1.jpg"``.

    .. tab:: Solución

        .. literalinclude:: scripts/vigila_fotos.sh
           :language: shell


control_host.sh
"""""""""""""""

.. tabs::

    .. tab:: control_host.sh

        Crea un script llamado **control_host.sh** que lea un archivo con el nombre y la IP de varios equipos, les haga ping y diga cuáles responden. Si no se le pasa ningún archivo, usa **equipos.txt**.

        .. code-block:: bash

           $ cat equipos.txt
           router 192.168.1.1
           servidor 192.168.1.2
           pc-01 192.168.1.10

           $ ./control_host.sh
           router          192.168.1.1     responde
           servidor        192.168.1.2     responde
           pc-01           192.168.1.10    NO responde
           Equipos que no responden: 1

        Pista: ``ping -c 1 -W 1`` envía un solo ping y espera como mucho un segundo. Se puede usar directamente en un ``if``, y su salida se descarta con ``> /dev/null 2>&1``.

    .. tab:: Solución

        .. literalinclude:: scripts/control_host.sh
           :language: shell

papelera.sh
"""""""""""

.. tabs::

    .. tab:: papelera.sh

        Crea un script llamado **papelera.sh** que mueva los archivos a la carpeta **~/.papelera** en vez de borrarlos:

        * Añade la fecha y la hora al nombre, para no pisar otro archivo que se llame igual.
        * Con ``-l`` muestra lo que hay en la papelera.
        * Con ``-v`` borra lo que lleva en la papelera más de 7 días.
        * Sin argumentos muestra cómo se usa.

        .. code-block:: bash

           $ ./papelera.sh notas.txt noexiste
           notas.txt movido a la papelera
           noexiste no existe

           $ ls ~/.papelera
           notas.txt_20261230_225841_490757334

        Pista: ``mv`` conserva la fecha del archivo, así que después de moverlo usa ``touch`` para ponerle la de hoy. Los antiguos se buscan con ``find -mtime +7``. Para probar ``-v`` puedes envejecer un archivo de la papelera con ``touch -d "10 days ago"``.

    .. tab:: Solución

        .. literalinclude:: scripts/papelera.sh
           :language: shell

Gestión de usuarios locales
===========================

usuarios_WSL.sh
"""""""""""""""

.. tabs::

    .. tab:: usuarios_WSL.sh

        Crea un script llamado **usuarios_WSL.sh**, que cumpla las siguientes condiciones:

        .. code-block:: bash

           ./usuarios_WSL.sh -help  
             -help               Mostrar esta ayuda.
             -crear <N>          Crear N usuarios de forma aleatoria dentro de los grupos X, Y o Z.
             -borrar             Borrar todos los usuarios creados por este script.
             -listar             Mostrar los usuarios por grupo creados por este script.
       
        Opción ``-crear <N>``: Creará N usuarios con nombres generados automáticamente con el siguiente formato: uX01, uY23, uZ15, etc., 

        * La letra (X, Y o Z) corresponde a un grupo al que se asignará el usuario.
        * El número es un sufijo aleatorio de dos cifras (01 a 99).
        * Si no tenemos <N> creará por defecto 10 usuarios

    .. tab:: Solución

        .. literalinclude:: scripts/usuarios_WSL.sh
           :language: shell

usuarios.sh
"""""""""""

.. tabs::

    .. tab:: usuarios.sh

        Crea un script llamado **usuarios.sh**, utiliza para ello un clon enlazado de la "MV Ubuntu Server 24.04"

        .. code-block:: bash

           ./usuarios.sh -help  
             usuarios.sh -addgroup <grupo>         : Crea un grupo si no existe
             usuarios.sh -delgroup <grupo>         : Elimina un grupo si existe
             usuarios.sh -adduser <usuario> [grupo]: Crea un usuario en el grupo especificado
                                                   : Si el grupo no existe lo crea primero
                                                   : Si no damos grupo usa por defecto el grupo usuario1 
             usuarios.sh -deluser <usuario>        : Elimina un usuario si existe
             usuarios.sh -lista                    : Lista todos los grupos y sus usuarios

           En el caso de ejecutar ./usuarios.sh sin argumentos obtendremos el mensaje de ayuda.
       
        Chequea tu script con las siguientes características:

        .. code-block:: bash

           cat usuarios.sh
           for g in GA GB GC GD
           do
             ./usuarios.sh -addgroup $g
             for u in 01 02 03 04
               do
               usuario=usuario_${g}_${u}
               ./usuarios.sh -adduser ${usuario} ${g}
             done
           done
           ./usuarios.sh -lista

           ./usuarios.sh -help
           El script muestra una ayuda con las opciones que puede tiene

    .. tab:: Solución

        .. literalinclude:: scripts/usuarios.sh
           :language: shell

rsync_usuarios.sh
"""""""""""""""""

.. tabs::

    .. tab:: rsync_usuarios.sh

        Crea tres máquinas virtuales con Ubuntu Server:

        * Servidor principal llamado compute-0-0 
        * Clientes compute-0-1 y compute-0-2.

        Permite la conexión desde compute-0-0 al usuario root de compute-0-1 y compute-0-2 sin utilizar contraseña, mediante la exportación de claves SSH públicas.

        Escribe un script para clonar usuarios, el script deberá copiar los usuarios del sistema desde compute-0-0 a compute-0-1 y compute-0-2 utilizando el comando rsync para transferir los siguientes archivos:

        * /etc/passwd
        * /etc/shadow
        * /etc/group

        El script debe comprobar que los directorios /home/usuario existen en los clientes. Si no existen, deberá crearlos y configurar el acceso SSH de los usuarios.

        En los clientes, el script creará el directorio /home/usuario/.ssh para cada usuario (si no existe) y copiará su clave pública desde el servidor compute-0-0, de modo que los usuarios puedan iniciar sesión por SSH sin contraseña."

    .. tab:: Solución

        .. literalinclude:: scripts/sinc.sh
           :language: shell

        Necesitamos los siguientes archivos auxiliares

        .. code-block:: bash 

            root@compute-0-0:~# ls -la  home_usuario_cliente/
            total 32
            drwxr-xr-x 4 root root 4096 may 28 08:05 .
            drwx------ 6 root root 4096 jun  3 09:55 ..
            -rw------- 1 root root   68 may 28 08:05 .bash_history
            -rw-r--r-- 1 root root  220 may 28 08:05 .bash_logout
            -rw-r--r-- 1 root root 3771 may 28 08:05 .bashrc
            drwx------ 2 root root 4096 may 28 08:05 .cache
            -rw-r--r-- 1 root root  807 may 28 08:05 .profile
            drwxr-xr-x 2 root root 4096 may 28 08:15 .ssh
            root@compute-0-0:~# ls -la  home_usuario_server/
            total 28
            drwxr-x--- 3 root root 4096 may 28 08:04 .
            drwx------ 6 root root 4096 jun  3 09:55 ..
            -rw------- 1 root root  163 may 28 08:04 .bash_history
            -rw-r--r-- 1 root root  220 may 28 08:04 .bash_logout
            -rw-r--r-- 1 root root 3771 may 28 08:04 .bashrc
            -rw-r--r-- 1 root root  807 may 28 08:04 .profile
            drwx------ 2 root root 4096 may 28 08:11 .ssh


crear_usuarios_lista.sh
"""""""""""""""""""""""

.. tabs::

    .. tab:: crear_usuarios_lista.sh

        Genera la siguiente lista de usuarios en el archivo **lista.dat**

        .. code-block:: bash
      
           for((i=0;i<40;i++))
           do
             R=$RANDOM
             echo tunombre_$R G$(($R%4))
           done > lista.dat

        1) Crea un script llamado **crear_usuarios_lista.sh** que genere por defecto los usuarios que encuentra en el archivo **lista.dat**, con la contraseña ``cambiame``, haz que si recibe el nombre de otro archivo como lista lo utilice. En el caso de que el grupo no exista haz que lo cree en el sistema

        2) Crea otro script llamado **borrar_usuarios_lista.sh** que borre los usuarios que aparecen en el archivo **lista.dat**, haz que utilice este archivo por defecto en el caso de no recibir ningun archivo.

        3) Crea otro script llamado **crear_usuarios_grupo_lista.sh** que lea solo la primera columna de un archivo llamado **nombre_grupo.dat**, creará todos los usuarios dentro del grupo llamado **nombre_grupo**, en el caso de que no exista creara primero el grupo.

        4) Crea otro script llamdo **borrar_usuarios_grupo_lista.sh** que lea solo la primera columna de un archivo llamado **nombre_grupo.dat**, borrará todos los usuarios que encuentre en la lista, al final y sólo en el caso de que el grupo se haya quedado vacío se borrará tambien el grupo.

    .. tab:: crear_usuarios_lista.sh

        .. literalinclude:: scripts/crear_usuarios_lista.sh
           :language: shell

    .. tab:: borrar_usuarios_lista.sh

        .. literalinclude:: scripts/borrar_usuarios_lista.sh
           :language: shell

    .. tab:: crear_usuarios_grupo_lista.sh

        .. literalinclude:: scripts/crear_usuarios_grupo_lista.sh
           :language: shell

    .. tab:: borrar_usuarios_grupo_lista.sh

        .. literalinclude:: scripts/borrar_usuarios_grupo_lista.sh
           :language: shell




Gestión de usuarios LDAP
========================

usuarios_ldap.sh
""""""""""""""""

.. tabs::

    .. tab:: usuarios_ldap.sh

        Crea un script llamado **usuarios_ldap.sh**, utiliza para ello un clon enlazado de la 'MV Ubuntu Server 24.04' con un ldap configurado `aqui <https://dgtrabada.github.io/so/GNULinux/13_ldap.html#instalacion-del-servidor-ldap>`_

        .. code-block:: bash

           Uso del script:
           ./usuarios_ldap.sh -addgroup <grupo>         : Crea un grupo si no existe
           ./usuarios_ldap.sh -delgroup <grupo>         : Elimina un grupo si existe
           ./usuarios_ldap.sh -lsgroup                  : Elimina un grupo si existe
           ./usuarios_ldap.sh -adduser <usuario> [grupo]: Crea un usuario en el grupo especificado 
           ./usuarios_ldap.sh -deluser <usuario>        : Elimina un usuario si existe
           ./usuarios_ldap.sh -lista                    : Lista todos los grupos y sus usuarios
           ./usuarios_ldap.sh -lsuser                   : Elimina un grupo si existe

    .. tab:: Solución

        .. literalinclude:: scripts/crear_usuarios_ldap.sh
           :language: shell


    .. tab:: lista.dat

        .. code-block:: bash

         $ head -4 lista.dat
         tunombre_73 GA
         tunombre_36 GC
         tunombre_82 GC
         tunombre_07 GC

         for((i=0;i<$(wc -l lista.dat | cut -d' ' -f1);i++))
         do 
           ./usuarios_ldap.sh -adduser $(head -$i lista.dat | tail -1)
         done


usuarios_lista_ldap.sh
""""""""""""""""""""""

.. tabs::

    .. tab:: usuarios_lista_ldap.sh

        Crea un script llamado **usuarios_lista_ldap.sh**, haz que todos los usuarios se lean de un archivo llamado grupo.dat. Haz que todos los usuarios pertenezcan al grupo con el mismo nombre que el archivo sin la extensión .dat. En el caso de que no exista el grupo haz que se cree.

        En el archivo grupo.dat, hay una lista de emails, haz que se cree el usuario correspondiente al email, es decir usuario1@gmail.com creara el usuario usuario1. En el caso de -borrar borrara todos los usuarios del archivo, finalmente si no quedan usuarios en el grupo borra el grupo

        .. code-block:: bash

           ./usuarios_lista_ldap.sh -help
           ./usuarios_lista_ldap.sh -crear <archivo.dat> 
           ./usuarios_lista_ldap.sh -borrar <archivo.dat>

           #head -2 grupo.dat
           usuario1@gmail.com
           usuario2@gmail.com

    .. tab:: Solución

        .. literalinclude:: scripts/crear_usuarios_lista_ldap.sh
           :language: shell

.. raw:: html

   <details class="ejercicio" id="ejercicio-servicio-de-directorio-ldap"><summary>Ejercicio: Servicio de directorio LDAP</summary>

.. _ej_adm_ldap:

Parte de las cuatro máquinas del :ref:`Caso práctico: clúster Ubuntu Server con NAT y red interna`, con la red ya funcionando, compute-0-0 haciendo de router y root entrando por ssh sin contraseña desde compute-0-0 a los demás nodos (``ssh root@compute-0-2`` tiene que entrar directo, sin preguntas). Cada máquina tendrá este papel:

* **compute-0-0**: servidor y cliente LDAP
* **compute-0-1**: cliente LDAP
* **compute-0-2**: cliente LDAP
* **compute-0-3**: cliente LDAP

Antes de instalar nada más, agrupa las cuatro máquinas en un grupo de VirtualBox llamado **maquinas limpias** y clona el grupo completo. Esa copia limpia es tu punto de partida y te ahorra repetir toda la instalación y la configuración de red.

**(1 punto) Configuración de LDAP**

Instala el servidor LDAP (slapd) en compute-0-0 con el dominio ``dc=ldap,dc=tunombre,dc=local``, como en :ref:`Instalación del servidor LDAP`. Crea dos unidades organizativas: **usuarios** y **grupos**.

**(1 punto) Pantallazo**\ :sup:`1`\ **: los nodos como clientes del directorio**

Haz que los nodos sean clientes del LDAP, como en :ref:`Configuración de los clientes: Autenticación con OpenLDAP`. compute-0-0 también tiene que ser cliente de sí mismo: es el que aplica las cuotas y necesita traducir los nombres de usuario.

Sube el **pantallazo**\ :sup:`1` desde compute-0-0 en el que se vea que los clientes ven el directorio (usa un usuario que exista):

.. code-block:: bash

  for i in 1 2 3; do ssh root@compute-0-$i "hostname; getent passwd tunombre_01; id tunombre_01"; done

**(1 punto) generar_usuarios.sh**

Escribe en bash un script llamado **generar_usuarios.sh** que genere usuarios aleatorios y los guarde en un archivo. Tiene que admitir estas opciones:

.. code-block:: bash

  ./generar_usuarios.sh -help
  ./generar_usuarios.sh -crear <N> -archivo <nombre_archivo>

* **-help**: muestra una breve explicación del funcionamiento del programa y de las opciones disponibles.
* **-crear <N> -archivo <nombre_archivo>**: comprueba si existe el archivo; si no existe, lo crea y genera N usuarios aleatorios con el formato ``tunombre_X GRUPO CUOTA``. Por ejemplo:

  .. code-block:: text

    tunombre_01 A 1
    tunombre_05 B 5
    tunombre_22 B 8
    tunombre_47 C 1

Las condiciones para generar los usuarios son:

* El nombre tendrá el formato ``tunombre_X``, donde X es un número entre 01 y 99, siempre con dos dígitos (01, 02, ..., 09, 10, ..., 99).
* El grupo se elige al azar entre A, B y C.
* La cuota es un número entero aleatorio entre 1 y 10 MB.
* No puede haber usuarios duplicados: ``tunombre_01`` no puede aparecer dos veces, aunque sea en grupos diferentes.

Si el archivo ya existe, el script leerá los usuarios que ya contiene:

* Si tiene **más** usuarios que N, no crea ninguno y el archivo no se modifica. Por ejemplo, con 30 usuarios en el archivo, ``./generar_usuarios.sh -crear 20 -archivo usuarios.dat`` mostrará un mensaje parecido a ``No se crean 20 usuarios porque ya hay 30 usuarios.``
* Si tiene **menos** usuarios que N, crea solo los que faltan hasta llegar exactamente a N. Por ejemplo, si hay 30 y pedimos 34, genera 4 nuevos, que cumplirán las mismas condiciones y no podrán coincidir con ningún usuario que ya exista.

Restricciones:

* No se pueden generar más de 99 usuarios diferentes, ya que solo existen los identificadores 01 a 99.
* El programa tiene que comprobar que N es un número válido.
* Tiene que controlar situaciones incorrectas, como ejecutar el script sin argumentos o usar una opción desconocida.

Sube el script **generar_usuarios.sh**. Su funcionamiento se enseña al profesor junto con el de **usuarios_ldap.sh**.

**(1 punto) Pantallazo**\ :sup:`2`\ **: usuarios_ldap.sh**

Escribe un script en bash llamado **usuarios_ldap.sh** que gestione usuarios, grupos y cuotas LDAP con estas opciones:

.. code-block:: bash

  ./usuarios_ldap.sh -help
  ./usuarios_ldap.sh -addgroup <grupo>
  ./usuarios_ldap.sh -delgroup <grupo>
  ./usuarios_ldap.sh -lsgroup
  ./usuarios_ldap.sh -adduser <usuario> [grupo] [quota]
  ./usuarios_ldap.sh -deluser <usuario>
  ./usuarios_ldap.sh -lista
  ./usuarios_ldap.sh -lsuser
  ./usuarios_ldap.sh -addfileuser <archivo>
  ./usuarios_ldap.sh -delfileuser <archivo>

La cuota de cada usuario se guarda en el propio directorio LDAP. Para ello crea un esquema propio que defina el atributo **quotaMB** (valor entero en MB), como en :ref:`Ampliar el esquema: crear un atributo nuevo (quota)`, y una clase de objeto auxiliar que permita añadirlo a las entradas de usuario. La cuota sale de la tercera columna del archivo de usuarios y queda en el atributo quotaMB de su entrada, de forma que ``-lsuser`` y ``-lista`` puedan mostrarla consultando solo el LDAP, sin depender del archivo.

* **-help**: muestra la ayuda del programa, con todas las opciones y su funcionamiento.
* **-addgroup <grupo>**: crea el grupo LDAP si todavía no existe y muestra un mensaje de que se ha creado. Si ya existe, lo indica y no crea un grupo duplicado.
* **-delgroup <grupo>**: elimina el grupo si existe; si no, muestra un mensaje indicando que no existe. Antes de eliminarlo hay que gestionar correctamente los usuarios que pertenezcan a él.
* **-lsgroup**: muestra todos los grupos de forma clara, como mínimo con el nombre de cada uno.
* **-adduser <usuario> [grupo] [quota]**: crea un usuario LDAP, por ejemplo ``./usuarios_ldap.sh -adduser juan alumnos 250``.

  * Si el grupo no existe, se crea automáticamente.
  * Si el usuario no existe, se crea con el grupo y la cuota indicados, y con su home creado a partir de ``/etc/skel`` y con los permisos adecuados.
  * Si el usuario ya existe, no se crea de nuevo: se comprueba que pertenece al grupo indicado y que tiene la cuota indicada, y si no, se corrige.
  * El script informa de las modificaciones realizadas.

* **-deluser <usuario>**: si el usuario existe, lo elimina junto con todos sus datos asociados y muestra un mensaje de que se ha eliminado; si no existe, lo indica.
* **-lista**: muestra todos los grupos y los usuarios de cada uno, de forma que se vea fácilmente quién está en cada grupo:

  .. code-block:: text

    Grupo: alumnos
    - juan
    - maria
    - pedro

    Grupo: profesores
    - ana
    - luis

* **-lsuser**: muestra los usuarios LDAP con, como mínimo, su nombre, su grupo y su cuota:

  .. code-block:: text

    Usuario: juan    Grupo: alumnos    Quota: 2  MB
    Usuario: maria   Grupo: alumnos    Quota: 5  MB
    Usuario: ana     Grupo: profesores Quota: 10 MB

* **-addfileuser <archivo>**: crea o actualiza los usuarios de un archivo de tres columnas, ``usuario grupo quota``, que se lee línea a línea:

  .. code-block:: text

    juan alumnos 2
    maria alumnos 5
    pedro profesores 10

  * Si el grupo no existe, lo crea.
  * Si el usuario no existe, lo crea con el grupo y la cuota indicados, y con su home a partir de ``/etc/skel`` y los permisos adecuados.
  * Si el usuario ya existe, no lo crea de nuevo: si pertenece a otro grupo, le cambia el grupo, y si la cuota es diferente, la modifica.
  * Informa de las operaciones realizadas con cada usuario.

* **-delfileuser <archivo>**: elimina los usuarios de un archivo. El archivo puede tener varias columnas, pero solo se usa la primera, el nombre del usuario. Si el usuario no existe, lo indica; si existe, lo elimina con todos sus datos asociados y muestra un mensaje de que se ha eliminado.

Control de errores, como mínimo:

* Ejecutar el script sin argumentos.
* Usar una opción que no existe.
* No dar los parámetros obligatorios.
* Trabajar con un archivo que no existe.
* Crear un usuario sin indicar correctamente los datos necesarios.
* Usar valores de cuota no válidos.

En todos estos casos se mostrará un mensaje de error apropiado y el script terminará correctamente.

.. admonition:: Importante: mostrar al profesor
   :class: important

   Sube el **pantallazo**\ :sup:`2` de los siguientes comandos (sin el ``head``) y después **enséñale al profesor** **generar_usuarios.sh** y **usuarios_ldap.sh** seguidos:

   .. code-block:: bash

     # Pon aquí tu nombre, el mismo que usaste en el dominio LDAP
     X=tunombre
     # Primero borramos del LDAP los usuarios creados
     ./usuarios_ldap.sh -delfileuser usuarios.dat | head
     # Comprobamos que están todos borrados
     ldapsearch -xLLL -b "dc=ldap,dc=$X,dc=local" | grep -c uidNumber
     # Generamos de nuevo el fichero de usuarios
     rm -fr usuarios.dat
     ./generar_usuarios.sh -crear 10 -archivo usuarios.dat
     ./generar_usuarios.sh -crear 10 -archivo usuarios.dat
     ./generar_usuarios.sh -crear 30 -archivo usuarios.dat
     tail -5 usuarios.dat
     wc usuarios.dat
     cat usuarios.dat | cut -d' ' -f1 | sort | uniq | wc
     # Los creamos en el LDAP
     ./usuarios_ldap.sh -addfileuser usuarios.dat | head
     # Volvemos a crearlos y comprobamos que no se crean
     ./usuarios_ldap.sh -addfileuser usuarios.dat | head
     # Listamos los usuarios por grupo
     ./usuarios_ldap.sh -lista

   **Sube primero los pantallazos y después enséñaselo al profesor. Aunque hayas subido los pantallazos, si no se lo enseñas al profesor, todo el ejercicio vale 0.**

**(1 punto) Pantallazo**\ :sup:`3`\ **: add_quota.sh**

Habilita las cuotas de disco en el sistema y crea un script en bash llamado **add_quota.sh** que asigne las cuotas a los usuarios generados antes, usando el atributo **quotaMB** del LDAP como cuota máxima (cuota dura) en MB:

.. code-block:: bash

  ./add_quota.sh

Además, a cada usuario le pondrá una cuota blanda igual a la mitad de la dura, y mostrará por pantalla las cuotas asignadas a cada usuario.

.. note::

   Dos cosas que hay que saber al usar las cuotas en un script:

   * ``quotaon -p`` contesta **con lo que escribe**, no con su código de salida: aunque estén activas (``is on``), ``$?`` vale 1. Para saber si lo están: ``quotaon -pu /home | grep -qi 'is on'``. Si el script usa ``set -o pipefail``, esa tubería también falla: guarda antes la salida en una variable y busca en ella.
   * ``quotacheck`` **no funciona si las cuotas ya están activas**. Solo hace falta la primera vez, así que el script tiene que comprobarlo antes y saltárselo.

**test_quota.sh**

Crea un segundo script en bash llamado **test_quota.sh** que compruebe el funcionamiento de las cuotas. Se ejecuta así, donde N es el número de usuarios que participan en la prueba:

.. code-block:: bash

  ./test_quota.sh -test <N>

El script tiene que:

* Sacar los usuarios disponibles del LDAP.
* Elegir N usuarios al azar; no importa que se repitan.
* Crear con ``dd`` un archivo de prueba en el home de cada usuario elegido. El nombre incluirá la fecha, la hora y un índice i que va de 01 a N, por ejemplo ``datos_20260906_083015_i.dat``. El archivo será del usuario, estará en su home y tendrá los permisos adecuados. Su tamaño tiene que permitir comprobar el funcionamiento de las cuotas.
* Mostrar la ocupación del home de cada usuario después de la prueba.
* Mostrar las cuotas asignadas a cada usuario.
* Detectar e informar cuando un usuario alcance o supere alguno de los límites.

Al final mostrará un informe de ocupación por usuario con, como mínimo:

.. code-block:: text

  USUARIO          OCUPACIÓN       CUOTA BLANDA       CUOTA DURA
  ----------------------------------------------------------------
  tunombre_04      8 MB            25 MB              50 MB
  tunombre_17      1 MB             5 MB              10 MB
  tunombre_23      5 MB            25 MB              50 MB

El script tiene que controlar los posibles errores, como:

* Usuario inexistente.
* Directorio personal inexistente.
* Error al crear el archivo con ``dd``.
* No poder escribir por la cuota.

Ejecuta ``./test_quota.sh -test 20`` hasta que algún usuario llegue a 9 MB de ocupación. Ejemplo de salida:

.. code-block:: text

  ======================================================================
  INFORME DE OCUPACION DE ESPACIO POR USUARIO

  USUARIO          OCUPACION       CUOTA BLANDA       CUOTA DURA
  ----------------------------------------------------------------------
  tunombre_05      9 MB            5 MB               10 MB
  tunombre_09      2 MB            1 MB               3 MB
  tunombre_23      1 MB            1 MB               1 MB
  tunombre_26      7 MB            4 MB               8 MB
  tunombre_35      4 MB            2 MB               5 MB
  tunombre_48      6 MB            3 MB               7 MB
  tunombre_52      1 MB            1 MB               2 MB
  tunombre_56      1 MB            1 MB               1 MB
  tunombre_57      1 MB            1 MB               1 MB
  tunombre_69      3 MB            2 MB               4 MB
  tunombre_80      8 MB            4 MB               9 MB
  tunombre_81      1 MB            1 MB               2 MB
  tunombre_91      7 MB            4 MB               8 MB
  tunombre_93      9 MB            5 MB               10 MB
  tunombre_98      9 MB            5 MB               10 MB
  ----------------------------------------------------------------------

  Usuarios que han alcanzado algun limite:
   - tunombre_05 : cuota BLANDA alcanzada (9/5 MB)
   - tunombre_09 : cuota BLANDA alcanzada (2/1 MB)
   - tunombre_26 : cuota BLANDA alcanzada (7/4 MB)
   - tunombre_35 : cuota BLANDA alcanzada (4/2 MB)
   - tunombre_48 : cuota BLANDA alcanzada (6/3 MB)
   - tunombre_52 : cuota BLANDA alcanzada (1/1 MB)
   - tunombre_69 : cuota BLANDA alcanzada (3/2 MB)
   - tunombre_80 : cuota BLANDA alcanzada (8/4 MB)
   - tunombre_81 : cuota BLANDA alcanzada (1/1 MB)
   - tunombre_91 : cuota BLANDA alcanzada (7/4 MB)
   - tunombre_93 : cuota BLANDA alcanzada (9/5 MB)
   - tunombre_98 : cuota BLANDA alcanzada (9/5 MB)

.. admonition:: Importante: mostrar al profesor
   :class: important

   Sube el **pantallazo**\ :sup:`3` de estos comandos y después **enséñaselos al profesor**. Se trata de comprobar que lo que dice tu **test_quota.sh** es lo mismo que dice el sistema de cuotas:

   .. code-block:: bash

     # Elige un usuario que todavía no haya llegado a su cuota dura
     U=tunombre_XX
     # /home tiene que ser su propia partición, no estar dentro de /
     df -h /home
     # Cuotas de todos los usuarios
     repquota --human-readable=m,k /home
     # Repite este comando hasta que le toque a ese usuario y aumente su ocupación
     ./test_quota.sh -test 20 | grep $U
     # Su línea en el sistema de cuotas tiene que cuadrar con lo que dice tu script
     repquota --human-readable=m,k /home | grep $U

   **Sube primero los pantallazos y después enséñaselo al profesor. Aunque hayas subido los pantallazos, si no se lo enseñas al profesor, todo el ejercicio vale 0.**

En esa salida aparecen, para cada usuario, el espacio ocupado, la cuota blanda y la dura en MB, el indicador ``+-`` de qué límite ha rebasado y el plazo de gracia que le queda. Los valores se redondean al MB hacia arriba: 9232 KB salen como 10 MB y parece que el usuario está lleno. Para ver el dato exacto en KB usa ``repquota -s /home``. El informe con el formato de más arriba es el que tiene que generar tu **test_quota.sh**.

.. raw:: html

   </details>

Procesos: control y seguimiento
===============================

.. raw:: html

   <details class="ejercicio" id="ejercicio-procesos-del-sistema"><summary>Ejercicio: Procesos del sistema</summary>

.. _ej_adm_procesos:

Se hace en compute-0-0, con los usuarios del LDAP del :ref:`Ejercicio: Servicio de directorio LDAP <ej_adm_ldap>`.

**(1 punto) Pantallazo**\ :sup:`1`\ **: ciclo de vida**

Lanza ``sleep 1000 &`` tres veces. Con ``ps``, ``pgrep`` y ``/proc/<pid>/status`` identifica el PID, el PPID y el estado de cada uno.

Envía a uno **SIGSTOP**, a otro **SIGCONT** y a otro **SIGTERM**, y comprueba el estado después de cada señal.

**(1 punto) Pantallazo**\ :sup:`2`\ **: monitor.sh**

Escribe **monitor.sh**, que reciba un nombre de proceso como argumento y muestre cada 5 segundos su PID, estado, %CPU, %MEM y número de hilos (usa ``ps`` y AWK).

Si el proceso consume más CPU que el umbral que se le pasa como segundo argumento, escribe una línea de alerta con la fecha en ``/var/log/monitor.log``.

Sube el script y el **pantallazo**\ :sup:`2` de:

.. code-block:: bash

  ./monitor.sh sleep 50

Fíjate en que un ``sleep`` no consume CPU, así que la tabla se ve pero no se genera ninguna alerta. Lanza ahora un proceso que sí la consuma y vuelve a vigilarlo:

.. code-block:: bash

  sha256sum /dev/zero &
  ./monitor.sh sha256sum 50
  cat /var/log/monitor.log

En el log tienen que aparecer las alertas del ``sha256sum`` y ninguna del ``sleep``. Acuérdate de terminar el ``sha256sum`` al acabar (``pkill -x sha256sum``).

**(1 punto) Pantallazo**\ :sup:`3`\ **: un top propio con AWK**

Escribe **minitop.sh**: muestra los 10 procesos que más memoria consumen, formateados con AWK en columnas (PID USUARIO %MEM %CPU COMANDO), y una línea final con el total de %MEM sumado.

Añade una opción ``-k <pid>`` que pida confirmación y termine el proceso indicado, registrando quién lo ha hecho y cuándo en el log anterior.

Sube el script y el **pantallazo**\ :sup:`3` de su ejecución.

**(1 punto) Pantallazo**\ :sup:`4`\ **: carga.sh**

Crea el script **carga.sh** para poner la máquina a trabajar: lanza procesos en nombre de usuarios del directorio elegidos al azar, para tener actividad de verdad que vigilar con los scripts anteriores. Se ejecuta como root.

.. code-block:: bash

  ./carga.sh -help
  ./carga.sh -n <N> -t <cpu|mem|sleep|mixto> -d <segundos>
  ./carga.sh -lista
  ./carga.sh -mata

* **-n <N>**: cuántos procesos lanzar. Los usuarios se eligen al azar entre los del LDAP y pueden repetirse.
* **-t <tipo>**: ``cpu`` (un proceso que consuma CPU de verdad), ``mem`` (que reserve memoria y la mantenga), ``sleep`` (que solo duerma) o ``mixto``, que reparte los tres.
* **-d <segundos>**: cuánto vive cada proceso. Cada proceso tiene que terminar solo al agotarse ese tiempo, sin depender de que nadie lo mate.
* Cada proceso se ejecuta con el usuario elegido, no con root, y en segundo plano, sin bloquear la terminal.
* **-lista**: los procesos lanzados que siguen vivos, con PID, usuario, %CPU, %MEM y comando. El nombre del usuario no debe salir truncado.
* **-mata**: termina los que queden vivos.
* Cada lanzamiento se registra en ``/var/log/carga.log`` con la fecha, el usuario, el tipo y el PID.

Control de errores, como mínimo: ejecutarlo sin ser root, sin argumentos, con una opción que no existe, con N no numérico, con un tipo desconocido y con un usuario que el sistema no resuelva.

.. admonition:: Ayuda
   :class: hint

   Para generar cada tipo de carga puedes usar:

   .. code-block:: bash

     # Uso de la CPU
     sha256sum /dev/zero
     # Uso de la memoria: reserva 64 MB y los mantiene 60 segundos
     python3 -c "import time; a=bytearray(64*1024*1024); time.sleep(60)"
     # Uso del tiempo
     sleep 60

.. admonition:: Importante: mostrar al profesor
   :class: important

   Sube el script y el **pantallazo**\ :sup:`4` y después **enséñale al profesor** el funcionamiento:

   .. code-block:: bash

     ./carga.sh -n 6 -t mixto -d 120
     ./carga.sh -lista
     ./minitop.sh
     sha256sum /dev/zero &
     ./monitor.sh sha256sum 40
     cat /var/log/monitor.log

   **Sube primero los pantallazos y después enséñaselo al profesor. Aunque hayas subido los pantallazos, si no se lo enseñas al profesor, todo el ejercicio vale 0.**

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-ldap-nfs-y-slurm"><summary>Ejercicio: LDAP, NFS y Slurm</summary>

.. _ej_adm_slurm:

Parte de las cuatro máquinas del :ref:`Caso práctico: clúster Ubuntu Server con NAT y red interna` y móntalas así:

* **compute-0-0**

  * Servidor y cliente LDAP con 30 usuarios aleatorios con formato ``tunombre_X`` en los grupos A, B y C (los de **generar_usuarios.sh** y **usuarios_ldap.sh** del :ref:`Ejercicio: Servicio de directorio LDAP <ej_adm_ldap>`).
  * Exporta por NFS el home de los usuarios.
  * Los usuarios y root pueden entrar por ssh en los nodos sin contraseña.

* **compute-0-1**, **compute-0-2** y **compute-0-3**

  * Clientes LDAP.
  * Montan el home de los usuarios con autofs, como en :ref:`Montar un sistema de archivos NFS usando autofs`.

**(1 punto) Pantallazo**\ :sup:`1`\ **: Slurm**

Instala el gestor de colas Slurm, como en :doc:`10_slurm`, de forma que compute-0-1 esté en la cola **tuapellido1** y compute-0-[2-3] en la cola **tuapellido2**. Quedaría como:

.. parsed-literal::

  **root@compute-0-0:~#** sinfo
  PARTITION     AVAIL  TIMELIMIT  NODES  STATE NODELIST
  tuapellido1      up   infinite      1   idle compute-0-1
  tuapellido2\*     up   infinite      1   idle compute-0-2

Sube el **pantallazo**\ :sup:`1` del comando ``sinfo``.

**(1 punto) Pantallazo**\ :sup:`2`\ **: Environment Modules**

Instala Environment Modules, como en :doc:`11_modules`, y lanza un ``script.sh`` que use el programa ``test.x`` del módulo ``test``.

Sube el **pantallazo**\ :sup:`2` de los siguientes comandos:

.. code-block:: bash

  cat script.sh
  cat /export/apps/test/bin/test.x
  sbatch script.sh
  cat salida

Tiene que quedar como este:

.. parsed-literal::

  **tunombre1@compute-0-0:~$** cat script.sh
  #!/bin/bash
  #SBATCH --job-name=serial\_job\_test    # Job name
  #SBATCH --ntasks=1                    # Run on a single CPU
  #SBATCH --mem=10mb                     # Job memory request
  #SBATCH --partition=tuapellido1
  #SBATCH --time=00:05:00               # Time limit hrs:min:sec
  #SBATCH --output=serial\_test\_%j.log   # Standard output and error log
  #SBATCH --cpus-per-task=1
  module load test
  pwd > salida
  hostname >> salida
  test.x >> salida

  **tunombre1@compute-0-0:~$** cat /export/apps/test/bin/test.x
  echo hola $(whoami)
  echo hoy es $(date)
  echo $SLURM\_CPUS\_PER\_TASK =Number of CPUs requested with -c
  echo $SLURM\_JOB\_ID = The job ID
  echo $SLURM\_JOB\_NAME = The name of the job defined with -J
  echo $SLURM\_SUBMIT\_DIR = The working directory defied with -D
  echo $SLURM\_ARRAY\_TASK\_ID

  **tunombre1@compute-0-0:~$** sbatch script.sh
  Submitted batch job 29

  **tunombre1@compute-0-0:~$** cat salida
  /home/tunombre1
  compute-0-1
  hola tunombre1
  hoy es jue 25 ago 2022 06:31:11 UTC
  1 =Number of CPUs requested with -c
  29 = The job ID
  serial\_job\_test = The name of the job defined with -J
  /home/tunombre1 = The working directory defied with -D

**(2 puntos) Pantallazo**\ :sup:`3`\ **: carga.sh con Slurm**

Añade a tu **carga.sh** del :ref:`Ejercicio: Procesos del sistema <ej_adm_procesos>` la opción ``-slurm``, que en lugar de lanzar los procesos en local los encole con ``sbatch`` repartidos entre tus dos colas:

.. code-block:: text

  ./carga.sh --help
  carga.sh - procesos de usuarios aleatorios del directorio

  Uso:
     ./carga.sh [-n N] [-t cpu|mem|sleep|mixto] [-d segundos] [-m MB]
     ./carga.sh -slurm [-n N] [-d segundos]
     ./carga.sh -lista
     ./carga.sh -mata
     ./carga.sh -help

  Opciones:
     -n <N>          Numero de procesos o trabajos (por omision 5).
     -t <tipo>       cpu   = quema CPU (sha256sum sobre /dev/zero)
                     mem   = reserva memoria y espera
                     sleep = duerme, solo para ver estados y senales
                     mixto = una mezcla de los tres (por omision)
     -d <segundos>   Cuanto vive cada proceso (por omision 60).
     -m <MB>         Memoria que reserva cada proceso 'mem' (por omision 64).
     -slurm          En vez de procesos locales, encola trabajos con sbatch
                     repartidos entre las colas: tuapellido1 tuapellido2
     -lista          Muestra lo lanzado que sigue vivo.
     -mata           Termina todo lo que se lanzo desde aqui.

  Los usuarios se eligen al azar entre los del directorio y pueden repetirse.

Lanza ocho trabajos y sube el **pantallazo**\ :sup:`3` de ``squeue``, donde tienen que verse unos en ejecución y otros esperando. Explica qué significa el motivo que aparece entre paréntesis (``Resources``, ``Priority``) y por qué solo se ejecutan tres a la vez.

Ojo con dos cosas al hacer el pantallazo:

* ``squeue`` recorta el nombre de usuario a ocho caracteres, así que con usuarios ``tunombre_XX`` se ven todos iguales: busca cómo darle un formato propio.
* Conviene que los trabajos duren lo suficiente para que se aprecie la cola.

.. admonition:: Importante: mostrar al profesor
   :class: important

   Al terminar el ejercicio, sube los pantallazos y después **enséñale al profesor** de una vez:

   #. Environment Modules, con los mismos comandos del pantallazo\ :sup:`2`:

      .. code-block:: bash

        cat script.sh
        cat /export/apps/test/bin/test.x
        sbatch script.sh
        cat salida

   #. La ejecución de ``carga.sh -slurm`` con ocho trabajos y su ``squeue``.

   **Sube primero los pantallazos y después enséñaselo al profesor. Aunque hayas subido los pantallazos, si no se lo enseñas al profesor, todo el ejercicio vale 0.**

.. raw:: html

   </details>

Copias de seguridad, cron y systemd
===================================

.. raw:: html

   <details class="ejercicio" id="ejercicio-automatizacion-de-tareas"><summary>Ejercicio: Automatización de tareas</summary>

.. _ej_adm_automatizacion:

Se usan las máquinas virtuales de los ejercicios anteriores. No se usan contenedores, porque hace falta systemd para el temporizador. La teoría está en :doc:`06_automatizacion_tareas`.

**(1 punto) backup.sh**

Las copias de seguridad se configuran en **compute-0-0**. Escribe un script en bash llamado **backup.sh** que haga copias de seguridad de la configuración y de los datos del servidor, comprimiendo los directorios ``/etc`` y ``/home``.

En compute-0-0 añade desde VirtualBox un **disco duro virtual nuevo** para las copias. Particiónalo, formatéalo con un sistema de archivos adecuado y móntalo en ``/backup`` (como en :ref:`Gestión de particiones`). Configura ``/etc/fstab`` para que se monte solo en ``/backup`` cada vez que arranque la máquina y comprueba, después de reiniciar, que se monta bien. Las copias de **backup.sh** se guardan en este disco.

* El nombre de la copia tendrá el formato ``backup_TUNOMBRE_AAAAMMDD_HHMM.tar.gz``, por ejemplo ``backup_tunombre_20260829_2230.tar.gz``.
* El script comprobará que la copia se ha hecho correctamente.
* Conservará solo las **5 copias más recientes**: las más antiguas se borran solas cuando se pase de ese número.
* Cada ejecución se registra en ``/var/log/backup.log`` con, como mínimo, la fecha y hora, el nombre del fichero generado, el tamaño de la copia, el resultado y, si hay error, su descripción. Por ejemplo:

  .. code-block:: text

    [2026-08-29 22:30:00] backup_garcia_20260829_2230.tar.gz | 125M | OK

El script controlará posibles errores, como:

* No poder acceder al directorio ``/backup``.
* No poder acceder a ``/etc`` o ``/home``.
* No poder crear la copia.
* No poder escribir en el fichero de log.

Sube el **pantallazo**\ :sup:`1` de:

.. code-block:: bash

  cat /var/log/backup.log
  df -h /backup
  ls /backup

**(1 punto) cron**

Configura cron en compute-0-0 para que ejecute **backup.sh** con dos tareas programadas:

* **Copia diaria**: todos los días a las 22:30.
* **Copia de demostración**: para poder ver el funcionamiento en clase, otra tarea que ejecute **backup.sh** cada 13 minutos.

.. admonition:: Ayuda
   :class: hint

   ``*/13`` son los minutos 0, 13, 26, 39 y 52 de cada hora. Como 13 no divide a 60, el último salto (del 52 al 0 de la hora siguiente) es de 8 minutos y no de 13; a cambio nunca cae en el minuto 30, así que esta tarea y la copia diaria de las 22:30 no se lanzan a la vez. Si coincidieran en el mismo minuto, escribirían el mismo nombre de fichero.

Sube el **pantallazo**\ :sup:`2` de ``crontab -l``.

**(1 punto) vigila.sh**

Vamos a vigilar el espacio en disco con systemd. Crea un script en bash llamado **vigila.sh** que compruebe el porcentaje de uso del sistema de archivos raíz (``/``). Si pasa del **80 %**, escribirá una alerta en ``/var/log/vigila.log`` con la fecha y hora y el porcentaje de uso. Por ejemplo:

.. code-block:: text

  [2026-08-29 10:15:00] ALERTA: uso del disco al 83 %

Además del registro, la alerta tiene que avisar a root por la consola: cuando root inicie sesión en la máquina tiene que ver en pantalla que el disco está lleno.

.. admonition:: Ayuda
   :class: hint

   Los ficheros de ``/etc/profile.d/`` se leen en cada inicio de sesión, así que el script puede dejar la alerta en un fichero (por ejemplo ``/run/vigila_tunombre.aviso``) y un ``/etc/profile.d/vigila_tunombre.sh`` mostrarla solo si ``id -u`` es 0. Ojo con tres cosas:

   * En ``/etc/profile.d/`` se usa ``return`` y nunca ``exit``: un ``exit`` cerraría la sesión del que acaba de entrar.
   * El aviso tiene que desaparecer cuando el disco baje del umbral, para que lo que vea root al entrar sea la situación de ahora y no la de la semana pasada.
   * Con ``wall`` se avisa solo a quien ya está conectado en ese momento, no al que entra después; se puede añadir, pero no sustituye a lo anterior.

**(1 punto) Servicio y temporizador de systemd**

Crea un servicio systemd llamado **vigila_tunombre.service** que ejecute **vigila.sh**, y un **temporizador** systemd (ayuda: la sección ``[Timer]``) que:

* Ejecute **vigila.sh** cada minuto.
* Se inicie automáticamente.
* Permita consultar su estado.
* Genere las alertas cuando el disco pase del 80 %.

El raíz de la máquina está muy por debajo del 80 %, así que la alerta nunca saltaría y el registro se quedaría vacío. Para probarlo se usa un **umbral del 2 %**: el script tiene que permitir cambiar el umbral sin editar el código (con una variable de entorno o una variable al principio del script) y el servicio tiene que pasárselo. Hecha la demostración, se vuelve a dejar en el 80 %.

Comprueba el funcionamiento con comandos como:

.. code-block:: bash

  systemctl status vigila_tunombre.timer
  systemctl list-timers
  journalctl

Sube el **pantallazo**\ :sup:`3` de los siguientes comandos y del aviso que ve root al iniciar sesión con el disco por encima del umbral:

.. code-block:: bash

  crontab -l
  ls -lh /backup | tail
  tail /var/log/backup.log
  systemctl list-timers
  cat /var/log/vigila.log

Sube también el script **vigila.sh** y el servicio.

**(1 punto) caduca.sh**

Con el LDAP de los ejercicios anteriores, escribe un script en bash llamado **caduca.sh** que compruebe la antigüedad de las contraseñas de los usuarios y bloquee las cuentas cuya contraseña lleve demasiado tiempo sin cambiarse. Recibe como argumento el número máximo de días permitido:

.. code-block:: text

  ./caduca.sh -help
  caduca.sh - bloquea las cuentas cuya contraseña lleva demasiado sin cambiar

  Uso:
     ./caduca.sh -N <dias>
     ./caduca.sh -list [-N <dias>]
     ./caduca.sh -N <dias> -u <usuario>
     ./caduca.sh -help

  Opciones:
     -N <dias>    Dias máximos que puede llevar una contraseña sin cambiarse.
                  Las cuentas que se pasen se bloquean.
     -list        Solo informa, no bloquea nada. Estados:
                    OK         la contraseña esta dentro del plazo
                    AVISO      le quedan 7 días o menos
                    CADUCADA   paso del limite pero aun no esta bloqueada
                    BLOQUEADA  la cuenta ya esta bloqueada
                    SIN DATOS  la cuenta no tiene shadowLastChange
     -u <usuario> Actuar sobre una sola cuenta en vez de sobre todas.
     -metodo <m>  Como se bloquea: ppolicy (pwdAccountLockedTime), shadow
                  (shadowExpire) o auto, que usa ppolicy si el servidor tiene
                  el overlay cargado y shadow si no (por omision: auto).

  Para levantar los bloqueos:
     ./desbloquea.sh

Por ejemplo, ``./caduca.sh -N 90`` bloqueará las cuentas cuya contraseña lleve más de 90 días sin cambiarse. Además, el script tiene que:

* Comprobar que se han dado exactamente dos argumentos: la opción ``-N`` y el número de días. Como el script admite además ``-list``, hay que mirar qué opción llega y no solo cuántos argumentos hay.
* Comprobar que N es un número entero positivo.
* Recorrer los usuarios del LDAP.
* Obtener la información del último cambio de contraseña.
* Calcular cuántos días han pasado desde ese cambio.
* Bloquear las cuentas que hayan superado el número máximo de días.
* Mostrar por pantalla las operaciones realizadas.
* Registrar las cuentas bloqueadas en ``/var/log/caduca.log``. Por ejemplo:

  .. code-block:: text

    [2026-08-29 11:00:00] Usuario: tunombre_05 | contraseña sin cambiar: 125 días | CUENTA BLOQUEADA

  Para los usuarios que no pasen del límite se puede registrar, por ejemplo:

  .. code-block:: text

    [2026-08-29 11:00:00] Usuario: tunombre_12 | contraseña sin cambiar: 35 días | OK

.. admonition:: Ayuda para bloquear la cuenta
   :class: hint

   Usa la política de contraseñas (ppolicy) del directorio, la que se explica en :ref:`El overlay ppolicy`. El bloqueo se escribe en el atributo ``pwdAccountLockedTime`` de la cuenta, con un ``ldapmodify`` como este:

   .. code-block:: text

     dn: uid=tunombre_05,ou=usuarios,dc=ldap,dc=tunombre,dc=local
     changetype: modify
     replace: pwdAccountLockedTime
     pwdAccountLockedTime: 000001010000Z

   Y para levantarlo, borrando el atributo:

   .. code-block:: text

     delete: pwdAccountLockedTime

   Ojo: ``pwdAccountLockedTime`` es un atributo operacional, así que en un ``ldapsearch`` no sale si no se pide con ``"*" "+"``, y solo funciona si el overlay ppolicy está cargado en el servidor. Comprueba si lo está con:

   .. code-block:: bash

     ldapsearch -Y EXTERNAL -H ldapi:/// -b cn=config -LLL "(objectClass=olcPPolicyConfig)" dn

.. admonition:: Ayuda para cargar la política, si el servidor todavía no la tiene
   :class: hint

   Son los tres pasos de :ref:`El overlay ppolicy`, y hay que hacerlos como root en el propio servidor:

   #. **El módulo**, con ``ldapmodify -Y EXTERNAL -H ldapi:///``: un ``add: olcModuleLoad`` con ``olcModuleLoad: ppolicy`` sobre ``cn=module{0},cn=config``.
   #. **La política** ``cn=default,ou=policies,dc=ldap,dc=tunombre,dc=local``, que es una entrada normal del árbol (clases ``top``, ``device`` y ``pwdPolicy``), con ``ldapadd -x -D cn=admin,...``. Los atributos que importan aquí son ``pwdLockout: TRUE`` y ``pwdMaxFailure``.
   #. **El overlay** sobre la base de datos: ``dn: olcOverlay=ppolicy,olcDatabase={1}mdb,cn=config``, con ``olcPPolicyDefault`` apuntando a la política anterior y ``olcPPolicyUseLockout: TRUE``, con ``ldapadd -Y EXTERNAL -H ldapi:///``.

   Después comprueba que no has roto el acceso de los usuarios: ``getent passwd tunombre_01`` y un inicio de sesión normal.

.. admonition:: Ayuda para comprobar que la cuenta queda bloqueada
   :class: hint

   No vale ``su - usuario`` desde root, porque root no tiene que autenticarse y entra igual. Usa un *bind* contra el directorio, que es lo que mira la política:

   .. code-block:: text

     ldapwhoami -x -D "uid=tunombre_05,ou=usuarios,dc=ldap,dc=tunombre,dc=local" -w <contraseña>
     ldap_bind: Invalid credentials (49)

   O entra de verdad con la contraseña, por ssh, y comprueba que te la rechaza.

El script tiene que controlar situaciones incorrectas como:

* Ejecutarlo sin argumentos.
* Dar más argumentos de los necesarios, o repetir ``-N``.
* Dar un número negativo.
* Dar un valor que no sea numérico.
* No poder obtener la información de una cuenta.
* Intentar bloquear una cuenta que no existe.

Haz que cron ejecute el script todos los días y bloquee las cuentas cuya contraseña lleve más de 90 días sin cambiarse. Crea también otro script, **desbloquea.sh**, que desbloquee todas las cuentas.

.. admonition:: Ayuda para la demostración
   :class: hint

   Los usuarios del directorio se crearon todos el mismo día, así que todas las contraseñas tienen la misma antigüedad y con ``-N 90`` no se bloquearía ninguna. Para tener algo que ver, envejece unas cuantas contraseñas a mano cambiando su ``shadowLastChange``, que son los días transcurridos desde el 1/1/1970:

   .. code-block:: bash

     # Días de hoy; réstale los que quieras
     echo $(( $(date +%s) / 86400 ))

   .. code-block:: text

     dn: uid=tunombre_05,ou=usuarios,dc=ldap,dc=tunombre,dc=local
     changetype: modify
     replace: shadowLastChange
     shadowLastChange: 20582

   Con tres o cuatro cuentas envejecidas, otra con pocos días de margen y alguna a la que le borres el ``shadowLastChange``, se ven de una vez todos los estados de ``-list``. Acuérdate de dejarlas como estaban al terminar.

Los estados que puede mostrar ``-list`` son: **OK**, **AVISO** (le quedan pocos días), **CADUCADA** (pasó el límite pero aún no se ha bloqueado), **BLOQUEADA** y **SIN DATOS** (la cuenta no tiene ``shadowLastChange``, que es justo el caso de no poder obtener la información de una cuenta).

La demostración se hace con un número de días que permita ver claramente el funcionamiento. Sube el script **caduca.sh** y el **pantallazo**\ :sup:`4` de:

.. code-block:: bash

  # Pon aquí tu nombre, el mismo que usaste en el dominio LDAP
  X=tunombre
  ./caduca.sh -list
  # Cuentas bloqueadas en tu directorio
  ldapsearch -Y EXTERNAL -H ldapi:/// -LLL -b "dc=ldap,dc=$X,dc=local" "(pwdAccountLockedTime=*)" uid shadowLastChange pwdAccountLockedTime

En la salida del ``ldapsearch`` tienen que salir las cuentas que ha bloqueado **caduca.sh**, con tu nombre en su ``dn``.

.. admonition:: Importante: mostrar al profesor
   :class: important

   Al terminar el ejercicio, sube los pantallazos y después **enséñale al profesor** de una vez:

   #. **backup.sh**: una ejecución y los comandos del pantallazo\ :sup:`1`.
   #. El temporizador de **vigila.sh**: los comandos del pantallazo\ :sup:`3` y el aviso que ve root al iniciar sesión con el umbral bajado.
   #. **caduca.sh**: la demostración con los comandos del pantallazo\ :sup:`4`.

   **Sube primero los pantallazos y después enséñaselo al profesor. Aunque hayas subido los pantallazos, si no se lo enseñas al profesor, todo el ejercicio vale 0.**

.. raw:: html

   </details>

Administración remota con SSH y rsync
=====================================

.. raw:: html

   <details class="ejercicio" id="ejercicio-administracion-remota-con-ssh"><summary>Ejercicio: Administración remota con SSH</summary>

.. _ej_adm_ssh:

Se usan las máquinas virtuales de los ejercicios anteriores. La teoría está en :doc:`04_ssh` (sobre todo :ref:`Ejercicio 1: SSH sin contraseña <ej_ssh_1>`) y en :ref:`rsync`.

**(1 punto) rsync_backup.sh**

Vamos a montar un servidor de copias de seguridad con rsync. Crea una máquina virtual nueva llamada **backup-tunombre**, que hará de servidor de copias. Configúrala para que se comunique por SSH con compute-0-0 y prepara un directorio para guardar las copias, ``/copias``.

Crea un script en bash llamado **rsync_backup.sh** que, ejecutado desde backup-tunombre, copie con rsync el ``/backup/`` de compute-0-0 en el servidor de copias. El script:

* Usará SSH con claves públicas, sin pedir contraseña.
* Conservará en el servidor la estructura y los permisos de los archivos.
* Registrará en ``/var/log/rsync_backup.log`` la fecha y hora de cada sincronización, el resultado y cualquier error.
* Comprobará que compute-0-0 está disponible antes de empezar y mostrará un mensaje apropiado si no puede conectar.

Configura cron para que el script se ejecute solo y la sincronización se haga periódicamente.

Sube **rsync_backup.sh**, la configuración de SSH que haga falta y la de cron.

**(1 punto) Administración masiva**

* Escribe **ejecuta_en_todos.sh**: recibe un comando como argumento y lo ejecuta desde compute-0-0 por SSH en todos los nodos de ``nodos.txt``, mostrando la salida precedida del nombre del nodo y guardando un log por nodo.
* Escribe **inventario.sh**: recoge de cada nodo el hostname, la IP, el kernel, el uso de disco y la memoria, y genera ``inventario_tunombre.csv`` (una fila por nodo, con AWK).

Sube los dos scripts y el CSV.

**(1 punto) instala_en_todos.sh**

Vamos a instalar software en todo el clúster de una vez. Escribe un script en bash llamado **instala_en_todos.sh** que, ejecutado desde compute-0-0 y como root, instale con apt los paquetes que se le pasen como argumento en todos los nodos de ``nodos.txt``. El script tiene que:

* Aceptar uno o varios paquetes:

  .. code-block:: bash

    ./instala_en_todos.sh htop
    ./instala_en_todos.sh htop tree

* Guardar un log por nodo con la salida de apt, la orden que se ejecutó y su código de salida, por ejemplo en ``/var/log/instala/<nodo>.log``.
* Mostrar en pantalla una línea por nodo con el resultado y, al final, un resumen: en cuántos nodos se ha instalado, en cuántos ya estaba y en cuántos ha dado error.
* No hacer nada si el paquete ya está instalado en ese nodo: el script se tiene que poder ejecutar dos veces seguidas sin que la segunda cambie nada.
* Comprobar al terminar qué versión ha quedado instalada en cada nodo, y tener una opción para consultarlo sin instalar nada:

  .. code-block:: bash

    ./instala_en_todos.sh -estado htop

* Tener también una opción para desinstalar:

  .. code-block:: bash

    ./instala_en_todos.sh -quita tree

* Controlar los errores, distinguiendo unos de otros:

  * Un paquete que no existe en los repositorios.
  * Un nodo apagado o que no responde: se anota el error y se sigue con los demás nodos.
  * Un nodo donde apt está ocupado (el candado de dpkg).
  * Un nodo que no llega a los repositorios.

Sube el script.

.. admonition:: Importante: mostrar al profesor
   :class: important

   Sube el **pantallazo** de estos comandos, con las dos terminales a la vista, y después **enséñale al profesor** el funcionamiento de los tres apartados.

   En **backup-tunombre**:

   .. code-block:: bash

     # SSH sin contraseña: tiene que entrar sin preguntar nada
     ssh root@compute-0-0 hostname
     # Lo que hay ahora en el servidor de copias
     ls -l /copias | tail -3

   En **compute-0-0**, una copia nueva:

   .. code-block:: bash

     ./backup.sh
     ls -l /backup | tail -3

   Otra vez en **backup-tunombre**, la copia nueva tiene que aparecer:

   .. code-block:: bash

     ./rsync_backup.sh
     ls -l /copias | tail -3
     tail -3 /var/log/rsync_backup.log
     crontab -l

   En **compute-0-0**, la administración masiva y la instalación:

   .. code-block:: bash

     ./ejecuta_en_todos.sh "uptime"
     cat inventario_tunombre.csv
     ./instala_en_todos.sh htop
     # La segunda vez no tiene que repetir el trabajo
     ./instala_en_todos.sh htop
     ./instala_en_todos.sh -estado htop
     tail /var/log/instala/compute-0-1.log
     # Apaga compute-0-3: tiene que anotar el error y seguir con los demás
     ./instala_en_todos.sh tree

   **Sube primero los pantallazos y después enséñaselo al profesor. Aunque hayas subido los pantallazos, si no se lo enseñas al profesor, todo el ejercicio vale 0.**

.. raw:: html

   </details>

Servidor de impresión
=====================

.. raw:: html

   <details class="ejercicio" id="ejercicio-servidor-de-impresion-cups"><summary>Ejercicio: Servidor de impresión CUPS</summary>

.. _ej_adm_cups:

**compute-0-0** hace de servidor de impresión, y **compute-0-1**, **compute-0-2** y **compute-0-3** de clientes, por la red interna. Todo se hace como root. La teoría está en :doc:`05_cups`.

Hacen falta las claves SSH del :ref:`Ejercicio: LDAP, NFS y Slurm <ej_adm_slurm>`, para configurar los nodos desde compute-0-0, y los usuarios del directorio del :ref:`Ejercicio: Servicio de directorio LDAP <ej_adm_ldap>`, que se usan en la demostración. En el enunciado, **tuapellido** es tu apellido y **tunombre** tu nombre.

**(1 punto) El servidor de impresión y los clientes**

Instala y configura CUPS en compute-0-0 y crea con ``lpadmin`` una impresora virtual PDF llamada **pdf-tuapellido**, configurada como impresora predeterminada.

Configura CUPS para que la impresora se pueda usar desde compute-0-1, compute-0-2 y compute-0-3 por la red interna, configura los tres nodos como clientes de impresión y comprueba que pueden usar la impresora compartida del servidor.

Haz una prueba de impresión desde uno de los nodos clientes:

.. code-block:: bash

  echo "hola tunombre" | lp

Y comprueba en compute-0-0 que el trabajo ha llegado y que se ha generado el PDF:

.. code-block:: bash

  lpstat -W completed -o
  ls /var/spool/cups-pdf

Sube el **pantallazo**\ :sup:`1` con la configuración de la impresora y esta primera impresión.

**(1 punto) gestiona_cola.sh**

Crea en compute-0-0 un script llamado **gestiona_cola.sh** que administre la cola de impresión con estas cuatro opciones:

.. code-block:: text

  ./gestiona_cola.sh -l        lista los trabajos de la cola, con lpstat
  ./gestiona_cola.sh -c <id>   cancela el trabajo indicado, con cancel
  ./gestiona_cola.sh -p        pausa (deshabilita) la impresora, con cupsdisable
  ./gestiona_cola.sh -r        reanuda (habilita) la impresora, con cupsenable

El script comprobará los argumentos y mostrará mensajes de error apropiados. Como mínimo controlará:

* Ejecutarlo sin ninguna opción, o con una opción que no existe.
* ``-c`` sin identificador de trabajo.
* Un identificador que no está en la cola.
* Que no exista la impresora, o que CUPS no esté funcionando.

**(1 punto) informe_impresion.sh**

Crea un script llamado **informe_impresion.sh** que analice con AWK el registro ``/var/log/cups/page_log`` y genere un informe con, como mínimo, para cada usuario:

* Nombre del usuario.
* Número de trabajos de impresión.
* Número total de páginas impresas.

El procesamiento de la información tiene que hacerse con ``awk``.

Sube **gestiona_cola.sh** e **informe_impresion.sh**.

.. admonition:: Importante: mostrar al profesor
   :class: important

   Sube los pantallazos que se piden al final y después **enséñale al profesor** el funcionamiento completo siguiendo este orden:

   #. Desde compute-0-0, pon la impresora en pausa:

      .. code-block:: bash

        ./gestiona_cola.sh -p

   #. Desde los tres nodos clientes, lanza trabajos de impresión:

      .. code-block:: bash

        echo "Trabajo 1 desde compute-0-1" | lp
        echo "Trabajo 2 desde compute-0-2" | lp
        echo "Trabajo 3 desde compute-0-3" | lp

      y al menos dos más como usuarios del directorio, para que el informe tenga varios usuarios:

      .. code-block:: bash

        runuser -u tunombre_01 -- bash -lc 'echo "Trabajo de tunombre_01" | lp'

   #. Desde compute-0-0, comprueba que los trabajos siguen en la cola, cancela uno con su identificador y vuelve a consultar la cola para ver que ha desaparecido:

      .. code-block:: bash

        ./gestiona_cola.sh -l
        ./gestiona_cola.sh -c <id>
        ./gestiona_cola.sh -l

   #. Reanuda la impresora y comprueba que los trabajos pendientes se procesan: la cola se vacía y los PDF aparecen en ``/var/spool/cups-pdf``, todos menos el del trabajo cancelado:

      .. code-block:: bash

        ./gestiona_cola.sh -r
        ./gestiona_cola.sh -l
        ls /var/spool/cups-pdf

   #. Genera el informe:

      .. code-block:: bash

        ./informe_impresion.sh

   Sube el **pantallazo**\ :sup:`2` de la gestión de la cola (la cola con todo esperando, el trabajo cancelado y la cola después de reanudar) y el **pantallazo**\ :sup:`3` del informe.

   **Sube primero los pantallazos y después enséñaselo al profesor. Aunque hayas subido los pantallazos, si no se lo enseñas al profesor, todo el ejercicio vale 0.**

.. raw:: html

   </details>

Gestión automatizada con Ansible
================================

.. raw:: html

   <details class="ejercicio" id="ejercicio-despliegue-del-cluster-con-ansible"><summary>Ejercicio: Despliegue del clúster con Ansible</summary>

.. _ej_adm_ansible:

Vamos a desplegar con Ansible todo el clúster del :ref:`Ejercicio: LDAP, NFS y Slurm <ej_adm_slurm>`, usando un **rol creado por ti** y publicado en tu repositorio de GitHub. La teoría está en :doc:`12_ansible`, sobre todo en :ref:`Creación de un rol` y en el caso práctico del final, que instala un rol desde Ansible Galaxy.

Parte de las cuatro máquinas del :ref:`Caso práctico: clúster Ubuntu Server con NAT y red interna`, **sin nada instalado**: sin LDAP, NFS, autofs, Slurm ni Environment Modules. Son las del grupo **maquinas limpias** que clonaste en el :ref:`Ejercicio: Servicio de directorio LDAP <ej_adm_ldap>`.

Todo lo que sigue se despliega con Ansible, con compute-0-0 como servidor y compute-0-1, compute-0-2 y compute-0-3 como clientes:

**(1 punto) LDAP**

compute-0-0 es servidor y cliente LDAP, y los tres nodos son clientes LDAP.

**(1 punto) NFS y autofs**

compute-0-0 exporta por NFS los home de los usuarios, y los tres nodos los montan con autofs.

**(1 punto) Slurm**

Slurm instalado y configurado en compute-0-0, con los tres nodos integrados en las colas.

**(1 punto) Environment Modules**

Environment Modules instalado en el clúster.

**(1 punto) GitHub y Ansible Galaxy**

* Sube el rol a tu repositorio de **GitHub**.
* Indéxalo en `Ansible Galaxy <https://galaxy.ansible.com/>`_, para poder instalarlo después con ``ansible-galaxy role install``.

.. admonition:: Importante: mostrar al profesor
   :class: important

   Sube los pantallazos y después **enséñale al profesor** el despliegue completo sobre cuatro máquinas limpias, sin LDAP, NFS, autofs, Slurm ni Environment Modules, instalando el rol desde Ansible Galaxy.

   **Sube primero los pantallazos y después enséñaselo al profesor. Aunque hayas subido los pantallazos, si no se lo enseñas al profesor, todo el ejercicio vale 0.**

.. raw:: html

   </details>

.. raw:: html

   <style>
   details.ejercicio{border:1px solid #ccc;border-radius:6px;margin:0 0 1em;padding:.4em 1em}
   details.ejercicio>summary>a{color:inherit;text-decoration:none}
   details.ejercicio>summary>a:hover{text-decoration:underline}
   details.ejercicio>summary{font-size:1.2em;font-weight:bold;cursor:pointer;padding:.3em 0}
   details.ejercicio[open]>summary{border-bottom:1px solid #ccc;margin-bottom:.8em}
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
