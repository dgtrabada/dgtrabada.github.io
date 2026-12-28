*****
Samba
*****

Samba es una implementación libre del protocolo de archivos compartidos de Microsoft Windows **SMB** (Server Message Block), también conocido por el nombre de su dialecto antiguo CIFS (hoy obsoleto; las versiones actuales del protocolo son SMB2 y SMB3). De esta forma, es posible que computadoras con GNU/Linux, macOS o Unix en general se vean como servidores o actúen como clientes en redes de Windows. Samba también permite validar usuarios haciendo de Controlador Principal de Dominio (PDC), como miembro de dominio e incluso como un dominio Active Directory para redes basadas en Windows; aparte de ser capaz de servir colas de impresión, directorios compartidos y autenticar con su propio archivo de usuarios.

El servidor son dos servicios: **smbd**, que sirve los archivos y las impresoras (puerto 445), y **nmbd**, que se encarga de la resolución de nombres NetBIOS en redes antiguas. La configuración está en ``/etc/samba/smb.conf``.

Ejercicio 1: Compartir una carpeta sin autenticación
====================================================

Podemos ver el `vídeo <https://mediateca.educa.madrid.org/video/hpxp95mqhnryu8v7>`_.

Preparar la máquina
-------------------

Haz un **nuevo clon enlazado** de **MV Ubuntu Server 26.04**, generando nuevas direcciones MAC. Para poder entrar en la carpeta compartida desde tu ordenador, la máquina tiene que estar en su misma red:

* En VirtualBox, en **Configuración/Red**, cambia el **Adaptador 1** a **Adaptador puente**.
* La MV viene con la IP fija 10.0.2.10, que es de la red NAT. En ``/etc/netplan/00-installer-config.yaml`` cámbiala para que tome la IP por DHCP de la red del aula:

  .. code-block:: yaml

    network:
      ethernets:
        enp0s3:
          dhcp4: true
      version: 2

* Aplica los cambios y apunta la IP que le ha dado el DHCP (la usarás en lugar de ``IP`` en el resto del ejercicio):

  .. code-block:: bash

    sudo netplan apply
    ip -4 a show enp0s3

Instalar y configurar Samba
---------------------------

Instalamos el servidor de samba:

.. code-block:: bash

 sudo apt install samba

Al final de ``/etc/samba/smb.conf`` añadimos el recurso:

.. code-block:: bash

 [share]
  comment = Ubuntu File Server Share
  path = /srv/samba/share
  browseable = yes
  guest ok = yes
  read only = no
  create mask = 0755

* **[share]** es el nombre con el que se verá el recurso en la red.
* **guest ok = yes** permite entrar sin usuario ni contraseña (invitado).
* **read only = no** permite escribir.
* **create mask** son los permisos con los que se crearán los archivos nuevos.

Creamos la carpeta:

.. code-block:: bash

 sudo mkdir -p /srv/samba/share

Le cambiamos el propietario al usuario invitado de Samba:

.. code-block:: bash

 sudo chown nobody:nogroup /srv/samba/share/

En el caso de tener problemas puedes probar con ``chmod a+rwx`` (vale para salir del paso en el laboratorio, pero en un servidor real hay que ajustar los permisos, no abrirlos del todo).

Comprobamos que no hay errores en la configuración y reiniciamos el servicio:

.. code-block:: bash

  testparm
  sudo systemctl restart smbd

Acceder al recurso
------------------

* Desde GNU/Linux, en el administrador de archivos: ``smb://IP/share/``
* Desde la terminal podemos listar los recursos que comparte un servidor y también montarlos:

  .. code-block:: bash

   smbclient -L //IP                                    # listar los recursos compartidos
   sudo apt install cifs-utils
   sudo mount -t cifs //IP/share /mnt -o guest          # montar el share como invitado

* Desde Windows: ``\\IP\share``

Desde el administrador de archivos de tu ordenador, entra en la carpeta compartida y crea dentro una carpeta con tu apellido.

.. raw:: html

   <details class="entrega" id="entrega-samba-sin-autenticacion"><summary>Entrega: Ejercicio Samba 1: Compartir una carpeta sin autenticación</summary>

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/samba_ej_carpeta.jpg

Tiene que verse:

* La carpeta con tu apellido en el administrador de archivos de tu ordenador, dentro del recurso compartido.
* En el servidor, la salida de ``ip a``, ``whoami`` y ``ls /srv/samba/share``, con la misma carpeta.

.. raw:: html

   </details>

Ejercicio 2: Compartir una carpeta con usuario y contraseña
===========================================================

En la misma máquina vamos a compartir otra carpeta a la que solo pueda entrar un usuario, con contraseña.

Samba tiene su **propia base de datos de contraseñas**, separada de la del sistema: el usuario debe existir en Linux y además hay que darlo de alta en Samba con ``smbpasswd``. Crea el usuario **tunombre** y dalo de alta en Samba:

.. code-block:: bash

 sudo adduser tunombre
 sudo smbpasswd -a tunombre     # da de alta el usuario en Samba y le asigna contraseña

Añadimos al final de ``/etc/samba/smb.conf`` un recurso que solo admite a ese usuario:

.. code-block:: bash

 [privado]
  comment = Carpeta privada
  path = /srv/samba/privado
  browseable = yes
  guest ok = no
  read only = no
  valid users = tunombre

Creamos la carpeta, se la asignamos al usuario y reiniciamos:

.. code-block:: bash

 sudo mkdir -p /srv/samba/privado
 sudo chown tunombre:tunombre /srv/samba/privado
 sudo systemctl restart smbd

Al acceder a ``smb://IP/privado/`` (o ``\\IP\privado`` desde Windows) nos pedirá el usuario y la contraseña **de Samba**. Entra con **tunombre** y crea dentro un archivo llamado **tuapellido.txt**.

.. raw:: html

   <details class="entrega" id="entrega-samba-usuario-contrasena"><summary>Entrega: Ejercicio Samba 2: Compartir una carpeta con usuario y contraseña</summary>

Sube el **pantallazo**\ :sup:`2` en el que se vea:

* La ventana del administrador de archivos de tu ordenador que pide el usuario y la contraseña al abrir ``smb://IP/privado/`` (o ``\\IP\privado``), con **tunombre** escrito en el usuario.

Sube el **pantallazo**\ :sup:`3` en el que se vea:

* El recurso **privado** abierto en el administrador de archivos de tu ordenador, con el archivo **tuapellido.txt**.
* En el servidor, la salida de ``ls -l /srv/samba/privado``: el propietario de **tuapellido.txt** es **tunombre**, porque Samba crea los archivos con el usuario que ha entrado.

.. raw:: html

   </details>

Cuando termines y lo haya corregido el profesor, borra el clon enlazado, pero deja la original **MV Ubuntu Server 26.04**.

.. raw:: html

   <style>
   details.entrega{border:1px solid #ddd;border-left:4px solid #2a7ab0;border-radius:6px;margin:1em 0;padding:.3em 1em}
   details.entrega>summary{cursor:pointer;padding:.2em 0;font-weight:bold;color:#2a7ab0}
   details.entrega[open]>summary{border-bottom:1px solid #ddd;margin-bottom:.8em}
   </style>
