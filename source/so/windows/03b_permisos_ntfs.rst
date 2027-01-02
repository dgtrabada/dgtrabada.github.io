************************************
Permisos NTFS y carpetas compartidas
************************************

Permisos NTFS
=============

El sistema de archivos NTFS permite asignar permisos a archivos y carpetas mediante **listas de control de acceso (ACL)**: cada archivo o carpeta lleva una lista de entradas que indican qué usuarios y grupos pueden hacer qué. Se configuran desde **Propiedades → pestaña Seguridad**.

Los permisos básicos no significan exactamente lo mismo sobre un archivo que sobre una carpeta:

Permisos sobre archivos
^^^^^^^^^^^^^^^^^^^^^^^

* **Lectura**: leer el archivo y ver sus atributos, sus permisos y quién es el propietario.
* **Escritura**: sobrescribir el contenido del archivo y modificar sus atributos.
* **Lectura y ejecución**: ejecutar el archivo (programas y scripts); incluye el permiso de Lectura.
* **Modificar**: modificar o eliminar el archivo; incluye Escritura y Lectura y ejecución.
* **Control total**: cambiar los permisos y tomar posesión; incluye todos los anteriores.

Permisos sobre carpetas
^^^^^^^^^^^^^^^^^^^^^^^

* **Lectura**: ver los archivos y subcarpetas que contiene, y sus atributos, permisos y propietario.
* **Escritura**: crear archivos y subcarpetas dentro de la carpeta y modificar sus atributos.
* **Mostrar el contenido de la carpeta**: listar los nombres de los archivos y subcarpetas (es el único permiso que solo existe en carpetas).
* **Lectura y ejecución**: además de lo que permiten Lectura y Mostrar el contenido (que incluye), permite **atravesar** la carpeta, es decir, pasar por ella para llegar a un archivo aunque no se tengan permisos sobre las carpetas intermedias.
* **Modificar**: eliminar la carpeta; incluye Escritura y Lectura y ejecución.
* **Control total**: cambiar los permisos, tomar posesión y eliminar subcarpetas y archivos; incluye todos los anteriores.

Reglas de funcionamiento
^^^^^^^^^^^^^^^^^^^^^^^^

* **Los permisos se acumulan**: los permisos efectivos de un usuario son la suma de los suyos y los de todos los grupos a los que pertenece.
* **Denegar tiene prioridad sobre permitir**: si cualquiera de sus grupos tiene una denegación explícita, el usuario queda denegado.
* **Herencia**: las subcarpetas y archivos heredan por defecto los permisos de la carpeta que los contiene; se puede romper la herencia en Propiedades → Seguridad → Opciones avanzadas.
* El **propietario** de un archivo siempre puede cambiar sus permisos, y un administrador puede **tomar posesión** de cualquier archivo.
* Podemos comprobar qué puede hacer realmente un usuario en Propiedades → Seguridad → Opciones avanzadas → **Acceso efectivo**.

Desde la línea de comandos: icacls
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Las ACL se administran con **icacls**:

.. code-block:: powershell

 icacls C:\datos                            # ver los permisos
 icacls C:\datos /grant "maria:(OI)(CI)M"   # concede Modificar, heredable a archivos (OI) y carpetas (CI)
 icacls C:\datos /remove maria              # quita sus entradas
 icacls C:\datos /setowner maria            # cambia el propietario

En PowerShell las comillas son necesarias, porque si no intenta ejecutar lo que va entre paréntesis. En el Símbolo del sistema se pueden quitar.

Las letras de permiso más usadas en icacls son **F** (control total), **M** (modificar), **RX** (lectura y ejecución), **R** (lectura) y **W** (escritura).

Carpetas compartidas
====================

Para acceder a una carpeta desde otro equipo de la red hay que **compartirla**: Propiedades → pestaña **Compartir** → **Uso compartido avanzado**. El recurso queda accesible como ``\\equipo\recurso``, utilizando el protocolo SMB (el mismo que implementa Samba en GNU/Linux).

Los **permisos del recurso compartido** son solo tres — **Control total**, **Cambiar** y **Leer** — y se aplican únicamente cuando se accede **a través de la red** (no afectan al usuario sentado en el equipo).

.. important::

   Cuando un usuario accede por red, se combinan los permisos del recurso compartido y los permisos NTFS, y se aplica **el más restrictivo** de los dos. Por eso una configuración habitual es compartir el recurso con permisos amplios y afinar el control con los permisos NTFS.

Windows comparte automáticamente algunos recursos administrativos **ocultos**, cuyo nombre termina en ``$`` y no aparecen al explorar la red: ``C$`` (la unidad C:), ``ADMIN$`` (la carpeta de Windows)... Podemos crear los nuestros añadiendo ``$`` al nombre del recurso.

Desde la línea de comandos:

.. code-block:: powershell

 net share                                  # lista los recursos compartidos
 net share datos=C:\datos /grant:maria,change   # comparte C:\datos con permiso Cambiar para maria
 net share datos /delete                    # deja de compartir
 net use                                    # lista las conexiones de red
 net use Z: \\servidor\datos                # conecta el recurso como unidad Z:
 net use Z: /delete                         # desconecta la unidad

Ejercicio de permisos NTFS y carpetas compartidas
=================================================

.. raw:: html

   <details class="ejercicio" id="ejercicio-1-herencia-icacls-recurso-oculto"><summary>Ejercicio 1: Herencia, icacls y recurso oculto</summary>

Vamos a crear una carpeta en la que solo pueda entrar el grupo **GA** y a compartirla con un nombre oculto. Usamos la máquina de Windows 11 con los grupos **GA** y **GB** y los usuarios **tunombre_A01** (de GA) y **tunombre_B01** (de GB) del :doc:`ejercicio de usuarios y grupos <03_ejercicios_usuarios_grupos>`.

Abre el **Símbolo del sistema como administrador**: **Win + R**, escribe ``cmd`` y pulsa **Ctrl + Mayús + Intro**.

**Quitar la herencia**

Crea la carpeta y mira sus permisos:

.. code-block:: bat

   cd C:\
   cls
   mkdir C:\privada_tunombre
   icacls C:\privada_tunombre

No le hemos dado ningún permiso, pero ya tiene varios: son los de ``C:\``. La **(I)** indica que el permiso es **heredado**. Por culpa de ellos, cualquier usuario del equipo puede entrar y modificar lo que hay dentro.

Quita los heredados y da permiso solo a los administradores (control total) y a GA (modificar):

.. code-block:: bat

   icacls C:\privada_tunombre /inheritance:r /grant Administradores:(OI)(CI)F GA:(OI)(CI)M
   icacls C:\privada_tunombre

* ``/inheritance:r`` deja de heredar y borra los permisos heredados. Es lo mismo que **Seguridad / Opciones avanzadas / Deshabilitar herencia** y quitar todos los permisos.
* ``(OI)(CI)``: lo que se cree dentro de la carpeta, archivos y subcarpetas, tendrá estos permisos.

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/ntfs_icacls.png

Tiene que verse:

* Los permisos del principio, todos con la **(I)** de heredados.
* Los permisos del final: solo **GA** con ``(M)`` y **Administradores** con ``(F)``, sin ninguna **(I)**.

**Compartirla con un nombre oculto**

Comparte la carpeta como ``tunombre$``, con control total para todos:

.. code-block:: bat

   net share tunombre$=C:\privada_tunombre /grant:Todos,full
   net view \\localhost
   net view \\localhost /all

``net view`` muestra lo que se ve desde la red: por acabar en ``$``, el recurso no sale. Con ``/all`` sí aparece, junto a los que comparte Windows (``C$``, ``ADMIN$``…). Oculto no quiere decir protegido: quien sepa el nombre puede conectarse.

Ahora conéctalo como unidad ``Z:``, primero con tunombre_A01 y después con tunombre_B01. ``localhost`` es el propio equipo, pero la conexión se hace igual que desde otro:

.. code-block:: bat

   cls
   net use Z: \\localhost\tunombre$ /user:tunombre_A01 @lumn0
   echo hola > Z:\tunombre_A01.txt
   dir /b Z:
   net use Z: /delete
   net use Z: \\localhost\tunombre$ /user:tunombre_B01 @lumn0
   dir /b Z:

tunombre_B01 **se conecta**, porque el recurso está compartido para todos, pero no puede ver lo que hay dentro, porque los permisos **NTFS** solo dejan entrar a GA y a los administradores. Se aplica siempre el más restrictivo de los dos.

Sube el **pantallazo**\ :sup:`2`, como este:

.. image:: imagenes/ntfs_recurso_oculto.png

Tiene que verse:

* La conexión a ``tunombre$`` con tunombre_A01 y el archivo ``tunombre_A01.txt`` que ha creado.
* La conexión con tunombre_B01 y el **Acceso denegado** del ``dir``.

Cuando termines, desconecta la unidad y deja de compartir la carpeta:

.. code-block:: bat

   net use Z: /delete
   net share tunombre$ /delete

.. raw:: html

   </details>
