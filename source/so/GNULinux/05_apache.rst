******
Apache
******

Apache es un servidor web de código abierto y multiplataforma, uno de los más usados del mundo junto a nginx. Escucha por defecto en el **puerto 80** (HTTP) y en el **443** (HTTPS), funciona por módulos y es compatible con varios lenguajes de programación como PHP, Python, Perl, ...

En Debian/Ubuntu el paquete se llama **apache2**, el contenido web por defecto está en ``/var/www/html`` y la configuración en ``/etc/apache2/``:

* **sites-available/** los sitios configurados (disponibles).
* **sites-enabled/** los sitios activos: son enlaces simbólicos a los anteriores, que se crean y borran con ``a2ensite`` y ``a2dissite``.
* Los módulos se activan igual con ``a2enmod`` y ``a2dismod``.

.. raw:: html

   <details class="ejercicio" id="ejercicio-1-un-sitio-web-con-apache"><summary>Ejercicio 1: Un sitio web con Apache</summary>

Vamos a instalar Apache en un clon de **MV Ubuntu Server 26.04** y a publicar el sitio **tunombre.com**, que verás desde el navegador de tu ordenador. La máquina se queda en **NAT** y entraremos en ella con el **reenvío de puertos**, así que funciona igual en el aula, en un portátil y en casa.

Sigue los pasos en el visor (mueve la barra o usa los botones):

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/apache_v01.png
         :alt: Paso 1: clonar la máquina

      **Paso 1:** apaga **MV Ubuntu Server 26.04**, pulsa sobre ella con el botón derecho y elige **Clonar**. Trabajaremos en el clon y la original se queda como está.

   .. container:: paso

      .. image:: imagenes/apache_v02.png
         :alt: Paso 2: clon enlazado

      **Paso 2:** llama al clon **Apache-tunombre**, marca **Clonación enlazada** (ocupa muy poco, porque usa el disco de la original) y, en **Política de dirección MAC**, elige **Generar nuevas direcciones MAC para todos los adaptadores de red**. Pulsa **Terminar**.

   .. container:: paso

      .. image:: imagenes/apache_v03.png
         :alt: Paso 3: red NAT

      **Paso 3:** con **Apache-tunombre** seleccionada, entra en **Configuración / Red**. Deja el **Adaptador 1** en **NAT** y pulsa **Reenvío de puertos**. Si no ves ese botón, pulsa antes **Expert**.

   .. container:: paso

      .. image:: imagenes/apache_v04.png
         :alt: Paso 4: regla de reenvío

      **Paso 4:** ya está la regla del puerto 2222, que es la de SSH: no la toques. Añade otra con el botón **+** y rellénala así, haciendo doble clic en cada casilla:

      .. list-table::
         :header-rows: 1

         * - Nombre
           - Protocolo
           - IP anfitrión
           - Puerto anfitrión
           - IP invitado
           - Puerto invitado
         * - web
           - TCP
           - *(vacía)*
           - **8080**
           - 10.0.2.10
           - **80**

      Pulsa **Aceptar** en las dos ventanas.

   .. container:: paso

      .. image:: imagenes/apache_v05.png
         :alt: Paso 5: qué hace el reenvío

      **Paso 5:** con **NAT**, la máquina virtual sale a internet, pero desde fuera no se puede entrar en ella: la 10.0.2.10 solo existe dentro de VirtualBox. El **reenvío de puertos** abre una puerta: lo que llega al puerto **8080** de tu ordenador, VirtualBox se lo pasa al puerto **80** de la máquina, donde escucha Apache.

      * **Anfitrión** es tu ordenador; **invitado**, la máquina virtual.
      * Por eso en el navegador escribirás ``http://127.0.0.1:8080`` y no la IP de la máquina.
      * Usamos el 8080 porque el 80 de tu ordenador puede estar ocupado y, en GNU/Linux, los puertos por debajo del 1024 son solo para root.
      * No enciendas a la vez la máquina original y el clon: las dos usan el puerto 2222 de tu ordenador.

   .. container:: paso

      .. image:: imagenes/apache_v06.png
         :alt: Paso 6: comprobar la IP

      **Paso 6:** inicia **Apache-tunombre**, entra con tu usuario y comprueba que la IP es la **10.0.2.10**, la misma que has puesto en la regla:

      .. code-block:: bash

         ip -4 -br a

      Si sale la **10.0.2.15**, la configuración de red está atada a la MAC de la máquina original y el reenvío no llegará. Edita ``/etc/netplan/00-installer-config.yaml`` con ``sudo vi``, borra las líneas ``match:``, ``macaddress:`` y ``set-name:`` para que quede como en la imagen y aplica los cambios:

      .. code-block:: bash

         sudo netplan apply
         ip -4 -br a

      Desde aquí puedes trabajar en la ventana de la máquina o entrar por SSH desde una terminal de tu ordenador, donde es más fácil copiar y pegar: ``ssh -p2222 tunombre@127.0.0.1``.

   .. container:: paso

      .. image:: imagenes/apache_v07.png
         :alt: Paso 7: instalar Apache

      **Paso 7:** instala Apache y comprueba que está **active (running)**:

      .. code-block:: bash

         sudo apt update
         sudo apt install apache2
         systemctl status apache2

      El aviso ``Could not reliably determine the server's fully qualified domain name`` no es un error. Para salir de ``systemctl status``, pulsa **q**.

   .. container:: paso

      .. image:: imagenes/apache_v08.png
         :alt: Paso 8: la página por defecto

      **Paso 8:** abre un navegador en **tu ordenador** y visita ``http://127.0.0.1:8080``. Verás la página por defecto de Apache: es el sitio **000-default**, que sirve ``/var/www/html``. Si no aparece, revisa la regla del paso 4 y la IP del paso 6.

   .. container:: paso

      .. image:: imagenes/apache_v09.png
         :alt: Paso 9: el archivo del sitio

      **Paso 9:** crea el archivo de configuración de tu sitio con ``sudo vi /etc/apache2/sites-available/tunombre.conf``:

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

      Un **VirtualHost** permite servir varios sitios desde el mismo servidor: Apache elige uno u otro según el nombre con el que se le pide la página (**ServerName** o alguno de sus **ServerAlias**). Los registros quedan en ``/var/log/apache2/``. Aquí el puerto es el **80**, el de la máquina virtual: Apache no sabe nada del 8080.

   .. container:: paso

      .. image:: imagenes/apache_v10.png
         :alt: Paso 10: la página web

      **Paso 10:** crea la carpeta del sitio y, dentro, la página, con ``sudo vi /var/www/tunombre/index.html``:

      .. code-block:: bash

         sudo mkdir -p /var/www/tunombre
         sudo vi /var/www/tunombre/index.html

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

   .. container:: paso

      .. image:: imagenes/apache_v11.png
         :alt: Paso 11: activar el sitio

      **Paso 11:** activa tu sitio y desactiva el sitio por defecto. ``a2ensite`` solo crea un **enlace simbólico** en ``sites-enabled/`` que apunta a tu archivo, y ``a2dissite`` lo borra:

      .. code-block:: bash

         sudo a2ensite tunombre.conf
         sudo a2dissite 000-default.conf
         ls -l /etc/apache2/sites-enabled

   .. container:: paso

      .. image:: imagenes/apache_v12.png
         :alt: Paso 12: comprobar y recargar

      **Paso 12:** comprueba que la configuración no tiene errores (tiene que salir **Syntax OK**) y recarga Apache para que la lea:

      .. code-block:: bash

         sudo apache2ctl configtest
         sudo systemctl reload apache2

   .. container:: paso

      .. image:: imagenes/apache_v13.png
         :alt: Paso 13: el archivo hosts

      **Paso 13:** el nombre **tunombre.com** no está en ningún DNS, así que se lo decimos a **tu ordenador**, no a la máquina virtual. Añade esta línea al final de su archivo ``hosts``:

      .. code-block:: text

         127.0.0.1   tunombre.com www.tunombre.com

      * **Windows**: abre el **Bloc de notas** como administrador y, desde él, el archivo ``C:\Windows\System32\drivers\etc\hosts`` (elige *Todos los archivos* para verlo).
      * **GNU/Linux**: ``sudo vi /etc/hosts``.

      Ponemos **127.0.0.1** porque la puerta de entrada es tu propio ordenador. En ``hosts`` no se ponen puertos.

   .. container:: paso

      .. image:: imagenes/apache_v14.png
         :alt: Paso 14: ver el sitio

      **Paso 14:** visita ``http://tunombre.com:8080``. El puerto hay que escribirlo siempre, porque sin él el navegador iría al 80 de tu ordenador. Como has desactivado el sitio por defecto, ``http://127.0.0.1:8080`` también muestra ahora tu sitio.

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

.. image:: imagenes/apache_ej_web_8080.png

Tiene que verse:

* El navegador de tu ordenador mostrando **Sitio Web tunombre**, con ``http://tunombre.com:8080`` en la barra de direcciones.

.. raw:: html

   </details>

.. raw:: html

   </details>

Cuando termines y lo haya corregido el profesor, borra el clon enlazado, pero deja la original **MV Ubuntu Server 26.04**, y quita la línea de **tunombre.com** del archivo ``hosts`` de tu ordenador.

.. raw:: html

   <style>
   .pasos-control { display: flex; align-items: center; gap: .6em; flex-wrap: wrap; margin: .6em 0; }
   .pasos-control input[type=range] { flex: 1; min-width: 12em; }
   .pasos-control button { padding: 3px 12px; border-radius: 5px; border: 1px solid rgba(128,128,128,.6);
                           background: transparent; color: inherit; cursor: pointer; }
   .pasos-control button:hover { background: rgba(128,128,128,.15); }
   .pasos-control span { font-weight: bold; min-width: 7em; }
   details.ejercicio{border:1px solid #ccc;border-radius:6px;margin:0 0 1em;padding:.4em 1em}
   details.ejercicio>summary>a,details.entrega>summary>a{color:inherit;text-decoration:none}
   details.ejercicio>summary>a:hover,details.entrega>summary>a:hover{text-decoration:underline}
   details.ejercicio>summary{font-size:1.2em;font-weight:bold;cursor:pointer;padding:.3em 0}
   details.ejercicio[open]>summary{border-bottom:1px solid #ccc;margin-bottom:.8em}
   details.entrega{border:1px solid #ddd;border-left:4px solid #2a7ab0;border-radius:6px;margin:1em 0;padding:.3em 1em}
   details.entrega>summary{cursor:pointer;padding:.2em 0;font-weight:bold;color:#2a7ab0}
   details.entrega[open]>summary{border-bottom:1px solid #ddd;margin-bottom:.8em}
   </style>
   <script>
   // convierte cada bloque .visor-pasos en un visor con barra deslizante (sin JavaScript se ven todos los pasos)
   document.addEventListener('DOMContentLoaded', function () {
     document.querySelectorAll('.visor-pasos').forEach(function (cont) {
       var pasos = cont.querySelectorAll(':scope > .paso'), n = pasos.length;
       var ctrl = document.createElement('div');
       ctrl.className = 'pasos-control';
       ctrl.innerHTML = '<button type="button">&#9664; Anterior</button>' +
         '<input type="range" min="1" max="' + n + '" value="1">' +
         '<button type="button">Siguiente &#9654;</button><span></span>';
       cont.insertBefore(ctrl, cont.firstChild);
       var barra = ctrl.querySelector('input'), botones = ctrl.querySelectorAll('button'), etiqueta = ctrl.querySelector('span');
       function muestra(i) {
         i = Math.max(1, Math.min(n, i));
         barra.value = i;
         pasos.forEach(function (p, k) { p.style.display = k === i - 1 ? '' : 'none'; });
         etiqueta.textContent = 'Paso ' + i + ' de ' + n;
       }
       barra.addEventListener('input', function () { muestra(+barra.value); });
       botones[0].addEventListener('click', function () { muestra(+barra.value - 1); });
       botones[1].addEventListener('click', function () { muestra(+barra.value + 1); });
       muestra(1);
     });
   });
   </script>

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
