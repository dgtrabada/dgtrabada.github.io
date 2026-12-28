******
Apache
******

Apache es un servidor web de código abierto y multiplataforma, uno de los más usados del mundo junto a nginx. Escucha por defecto en el **puerto 80** (HTTP) y en el **443** (HTTPS), funciona por módulos y es compatible con varios lenguajes de programación como PHP, Python, Perl, ...

En Debian/Ubuntu el paquete se llama **apache2**, el contenido web por defecto está en ``/var/www/html`` y la configuración en ``/etc/apache2/``:

* **sites-available/** los sitios configurados (disponibles).
* **sites-enabled/** los sitios activos: son enlaces simbólicos a los anteriores, que se crean y borran con ``a2ensite`` y ``a2dissite``.
* Los módulos se activan igual con ``a2enmod`` y ``a2dismod``.

Ejercicio 1: Un sitio web con Apache
====================================

Vamos a instalar Apache en un servidor y a publicar el sitio **tunombre.com**, que veremos desde el navegador de tu ordenador.

Preparar el servidor web
------------------------

Haz un **nuevo clon enlazado** de **MV Ubuntu Server 26.04**, generando nuevas direcciones MAC. Para poder ver la web desde tu ordenador, la máquina tiene que estar en su misma red:

* En VirtualBox, en **Configuración/Red**, cambia el **Adaptador 1** a **Adaptador puente**.
* La MV viene con la IP fija 10.0.2.10, que es de la red NAT. En ``/etc/netplan/00-installer-config.yaml`` cámbiala para que tome la IP por DHCP de la red del aula:

  .. code-block:: yaml

    network:
      ethernets:
        enp0s3:
          dhcp4: true
      version: 2

* Aplica los cambios y apunta la IP que le ha dado el DHCP (la usarás en lugar de ``IP_del_servidor``):

  .. code-block:: bash

    sudo netplan apply
    ip -4 a show enp0s3

Instalar Apache
---------------

.. code-block:: bash

 sudo apt update
 sudo apt install apache2
 systemctl status apache2      # comprobamos que está activo

Abre un navegador en tu ordenador y visita ``http://IP_del_servidor``. Verás la página por defecto (el sitio 000-default, que sirve /var/www/html):

.. image:: imagenes/apache2_0.png

Crear el sitio tunombre.com
---------------------------

Crea el archivo de configuración del sitio en ``sites-available/``, ``/etc/apache2/sites-available/tunombre.conf``:

.. code-block:: apache

  <VirtualHost *:80>
      ServerAdmin webmaster@tunombre.com
      ServerName tunombre.com
      ServerAlias www.tunombre.com
      DocumentRoot /var/www/tunombre

      <Directory /var/www/tunombre>
          Options Indexes FollowSymLinks
          AllowOverride All
          Require all granted
      </Directory>

      ErrorLog ${APACHE_LOG_DIR}/error.log
      CustomLog ${APACHE_LOG_DIR}/access.log combined
  </VirtualHost>

Un **VirtualHost** permite servir varios sitios web desde el mismo servidor: Apache elige uno u otro según el nombre con el que se le pide la página (**ServerName** o cualquiera de sus **ServerAlias**). **DocumentRoot** es la carpeta donde está el contenido del sitio, y los **logs** de accesos y errores quedan en ``/var/log/apache2/``.

Crea la carpeta del sitio y, dentro, la página ``/var/www/tunombre/index.html``:

.. code-block:: bash

  sudo mkdir -p /var/www/tunombre

.. code-block:: html

  <!DOCTYPE html>
  <html>
  <head>
      <title>Sitio Web tunombre</title>
  </head>
  <body>
      <h1>Sitio Web tunombre</h1>
      <p>Este es un sitio web de prueba.</p>
  </body>
  </html>

Habilita el sitio (crea el enlace simbólico en sites-enabled/) y deshabilita el sitio por defecto:

.. code-block:: bash

  sudo a2ensite tunombre.conf
  sudo a2dissite 000-default.conf

Comprueba que la configuración no tiene errores y recarga Apache:

.. code-block:: bash

  sudo apache2ctl configtest
  sudo systemctl reload apache2

Probar el sitio desde tu ordenador
----------------------------------

Como el nombre tunombre.com no existe en ningún DNS, para probar el sitio por su nombre añade esta línea al archivo de hosts de **tu ordenador**, la máquina desde la que abres el navegador (``/etc/hosts`` en GNU/Linux; ``C:\Windows\System32\drivers\etc\hosts`` en Windows, editándolo como administrador):

.. code-block:: bash

  IP_del_servidor   tunombre.com www.tunombre.com

Visitando ``http://tunombre.com`` obtendremos:

.. image:: imagenes/apache2_1.png

Como hemos deshabilitado el sitio por defecto, ``http://IP_del_servidor`` también muestra ahora el sitio tunombre.

.. raw:: html

   <details class="entrega" id="entrega-apache"><summary>Entrega: Ejercicio Apache 1: Un sitio web con Apache</summary>

Sube el **pantallazo**\ :sup:`1`, como este:

.. image:: imagenes/apache_ej_status.png

Tiene que verse:

* La salida de ``systemctl status apache2`` con el servicio **active (running)**.

Sube el **pantallazo**\ :sup:`2`, como este:

.. image:: imagenes/apache_ej_conf.png

Tiene que verse:

* La salida de ``cat /etc/apache2/sites-available/tunombre.conf``, con **ServerName tunombre.com** y **DocumentRoot /var/www/tunombre**.

Sube el **pantallazo**\ :sup:`3`, como este:

.. image:: imagenes/apache_ej_web.png

Tiene que verse:

* El navegador de tu ordenador mostrando **Sitio Web tunombre**, con ``http://tunombre.com`` o con la IP del servidor.

.. raw:: html

   </details>

Cuando termines y lo haya corregido el profesor, borra el clon enlazado, pero deja la original **MV Ubuntu Server 26.04**.

.. raw:: html

   <style>
   details.entrega{border:1px solid #ddd;border-left:4px solid #2a7ab0;border-radius:6px;margin:1em 0;padding:.3em 1em}
   details.entrega>summary{cursor:pointer;padding:.2em 0;font-weight:bold;color:#2a7ab0}
   details.entrega[open]>summary{border-bottom:1px solid #ddd;margin-bottom:.8em}
   </style>
