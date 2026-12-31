*********************************
Instalación de distribuciones
*********************************

En estos ejercicios vamos a instalar en máquinas virtuales varias distribuciones de GNU/Linux. En cada una veremos cómo se hace la instalación y las particiones, cómo se instalan programas (con el entorno gráfico y con la línea de comandos) y cómo se gestionan los usuarios y los permisos desde el entorno gráfico.

.. _ubuntu:

Ejercicio: Ubuntu
=================

.. image:: imagenes/instalaciones/ubuntu_01.png

https://ubuntu.com/

Ubuntu saca una versión **LTS** (*Long Term Support*) cada dos años, en abril de los años pares: 20.04, 22.04, 24.04, 26.04… (el número es *año.mes*). Las LTS tienen 5 años de actualizaciones gratuitas, ampliables a 10 con Ubuntu Pro (gratis para uso personal, hasta 5 equipos). Entre medias salen cada 6 meses versiones intermedias (26.10, 27.04…), que solo tienen 9 meses de soporte.

Unos meses después de cada LTS sale la primera *point release*, por ejemplo la **26.04.1**: es la misma versión, pero con la ISO regenerada con las actualizaciones acumuladas, así que al instalar hay menos que descargar. A quien tiene la LTS anterior no se le ofrece actualizar hasta que sale la .1, y en producción se suele esperar a ella. Las siguientes (.2, .3…) salen más o menos cada 6 meses y, desde la .2, traen además un núcleo y una pila gráfica más nuevos (HWE).

.. raw:: html

   <details class="enunciado" id="enunciado-ubuntu"><summary>Ver el enunciado</summary>

.. rubric:: Ejercicio 01

* Responde a las siguientes preguntas:

  #. Para instalar Ubuntu es necesario disponer de un ordenador con una serie de características mínimas. ¿Cuáles son?
  #. ¿Qué distribuciones basadas en Ubuntu están preparadas para equipos con pocos recursos? ¿Qué requisitos mínimos tienen **Xubuntu** y **Lubuntu** y qué escritorio usa cada una?
  #. ¿En qué otra distribución está basada Ubuntu?

.. rubric:: Ejercicio 02. Instalación

* Descárgate el sistema operativo Ubuntu 26.04 LTS en formato ISO de su página oficial
* Crea una máquina virtual llamada **MV Ubuntu 26.04** con 6 GB de RAM, 4 procesadores, una memoria de vídeo de 128 MB, un adaptador de red en modo puente y un disco duro de 400 GB reservado dinámicamente. Al ser dinámico, el archivo ``.vdi`` solo ocupa en el anfitrión lo que se va escribiendo (unos 10-15 GB después de instalar), pero puede crecer hasta los 400 GB: si llenas el disco de la máquina virtual, puedes llenar también el del anfitrión
* Deja **desactivado EFI** (Configuración / Sistema / Placa base / [  ] Habilitar EFI), para que todos tengamos la misma instalación
* Sigue los pasos en el siguiente visor (mueve la barra o usa los botones):

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst01.png
         :alt: Paso 1: GRUB: Try or Install Ubuntu

      **Paso 1:** Inicia la máquina con la ISO. En el menú de arranque (GRUB) elige **Try or Install Ubuntu** (si no tocas nada, se elige sola al acabar la cuenta atrás). Ubuntu arranca en **modo live** (*en vivo*): se ejecuta directamente desde la ISO cargándose en la memoria RAM, sin instalar nada ni tocar el disco duro. Sirve para probar la distribución y comprobar que el hardware funciona antes de instalarla, o para rescatar un equipo que no arranca. Todo lo que hagas en modo live se pierde al apagar.

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst02.png
         :alt: Paso 2: Idioma: Español

      **Paso 2:** Elige el idioma **Español** y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst03.png
         :alt: Paso 3: Accesibilidad

      **Paso 3:** En **Accesibilidad** no cambies nada y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst04.png
         :alt: Paso 4: Teclado: Español

      **Paso 4:** Elige la disposición de teclado **Español**, con la variante **Español**, y pulsa **Siguiente**. En el cuadro de abajo puedes probar que salen bien la ñ y los acentos.

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst05.png
         :alt: Paso 5: Conectarse a una red: Utilizar conexión por cable

      **Paso 5:** En **Conectarse a una red** deja **Utilizar conexión por cable**. Aquí solo se decide si el instalador tiene Internet (para buscar actualizaciones y descargar paquetes); la IP fija la pondremos después de instalar.

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst06.png
         :alt: Paso 6: Actualización disponible para el instalador: Omitir

      **Paso 6:** Si sale **Existe una actualización disponible para el instalador**, pulsa **Omitir**, para que todos hagamos la instalación con la misma versión.

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst07.png
         :alt: Paso 7: Instalar Ubuntu

      **Paso 7:** En **¿Qué quiere hacer con Ubuntu?** elige **Instalar Ubuntu** (si eliges *Probar Ubuntu*, puedes instalarlo después con el icono de instalación del escritorio).

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst08.png
         :alt: Paso 8: Instalación interactiva

      **Paso 8:** Elige **Instalación interactiva**.

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst09.png
         :alt: Paso 9: Selección predeterminada

      **Paso 9:** Elige la **Selección predeterminada** de aplicaciones (lo esencial).

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst10.png
         :alt: Paso 10: Programas privativos: marca las dos casillas

      **Paso 10:** Marca las dos casillas: **Instalar software de terceros para gráficos y dispositivos de Wi-Fi** y **Descargar e instalar compatibilidad para más formatos multimedia**.

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst11.png
         :alt: Paso 11: Instalación manual

      **Paso 11:** En **¿Cómo quieres instalar Ubuntu?** elige **Instalación manual**, para hacer nosotros las particiones (con *Borrar disco e instalar Ubuntu* el instalador las hace él solo).

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst12.png
         :alt: Paso 12: Espacio libre y botón +

      **Paso 12:** Selecciona el **Espacio libre** y pulsa **+** para crear una partición.

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst13.png
         :alt: Paso 13: Partición / de 60000 MB

      **Paso 13:** Pon **60000** MB, **Ext4** y punto de montaje **/**, y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst14.png
         :alt: Paso 14: sda1 y sda2, cargador de arranque en sda

      **Paso 14:** Ya está **sda1**. Fíjate en que también ha aparecido **sda2** y en que en *Dispositivo donde instalar el cargador de arranque* se ha elegido **sda** (más abajo se explica por qué).

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst15.png
         :alt: Paso 15: Partición /home con el resto

      **Paso 15:** Selecciona otra vez el **Espacio libre**, pulsa **+**, deja el tamaño que propone (el resto del disco), **Ext4** y punto de montaje **/home**, y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst16.png
         :alt: Paso 16: Particiones terminadas

      **Paso 16:** Comprueba que te ha quedado así y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst17.png
         :alt: Paso 17: Cree su cuenta

      **Paso 17:** Crea la cuenta con estos datos y deja marcado **Solicitar mi contraseña para acceder**: nombre y nombre de usuario **tunombre**, nombre del equipo **Ubuntu26** y contraseña **alumno** (avisa de que es una contraseña débil, pero deja continuar).

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst18.png
         :alt: Paso 18: Zona horaria Europe/Madrid

      **Paso 18:** Escribe **Madrid** en **Ubicación** y elige **Madrid, Spain**: el huso horario queda en **Europe/Madrid**.

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst19.png
         :alt: Paso 19: Listo para instalar

      **Paso 19:** Revisa el resumen (instalación manual, sin cifrado, ``/`` en sda1 y ``/home`` en sda3) y pulsa **Instalar**.

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst20.png
         :alt: Paso 20: Copiando archivos

      **Paso 20:** Espera a que termine la instalación. Si tiene Internet, al final descarga e instala las actualizaciones, y puede tardar más de media hora. Con el icono de la derecha puedes ver lo que va haciendo el instalador.

   .. container:: paso

      .. image:: imagenes/instalaciones/ubuntu_inst21.png
         :alt: Paso 21: Finalizó la instalación: Reiniciar ahora

      **Paso 21:** Pulsa **Reiniciar ahora**. Hasta ahora estabas en el modo live: si pulsas *Continuar probando*, lo que hagas no se guarda. Si al reiniciar te pide que retires el medio de instalación, pulsa **Intro**.

* Las particiones que hemos hecho:

  ===========  ===========  ===================
  Tamaño       Formato      Punto de montaje
  ===========  ===========  ===================
  60 GB        ext4         ``/``
  El resto     ext4         ``/home``
  ===========  ===========  ===================

  Fíjate en estos detalles:

  * La partición **sda2**, de 1 MB, sin tipo ni punto de montaje, **no la hemos creado nosotros**: la añade el instalador automáticamente al elegir el disco en *Dispositivo donde instalar el cargador de arranque*. Es una partición *bios_grub*, sin sistema de archivos, donde GRUB guarda parte de su código para poder arrancar en una máquina sin EFI.
  * Aunque sda2 está físicamente al principio del disco, se llama sda2 porque los números se asignan por orden de creación, y el instalador la ha creado después de sda1.
  * El disco aparece con 429,50 GB, aunque en VirtualBox pusimos 400 GB. VirtualBox cuenta en GiB (1 GiB = 2³⁰ bytes) y el instalador en GB (1 GB = 10⁹ bytes): 400 GiB son 429,5 GB.

  .. note::

     Si hubiéramos elegido *Borrar disco e instalar Ubuntu*, el instalador nos preguntaría además si queremos **cifrar el disco** (con LUKS). Cifrar significa que todo lo que se guarda en el disco se escribe codificado, y para poder leerlo hay que meter una contraseña cada vez que arranca el equipo (o guardar la clave en el chip TPM de la placa base). Así, si alguien roba el ordenador o saca el disco, no puede leer los datos. Es muy recomendable en un portátil, pero en una máquina virtual de prácticas solo añade una contraseña más al arrancar, y si se olvida se pierde todo lo que hay en el disco.

* En el instalador no se pone la IP. Cuando termines, inicia Ubuntu y configura la red como siempre: pon la IP **10.4.X.Y/8** (máscara 255.0.0.0), puerta de enlace **10.0.0.2** y DNS **8.8.8.8**. Si haces los ejercicios con un portátil, deja la IP por **DHCP**.

* Fíjate en que no hemos hecho partición de intercambio (swap). Antes era obligatorio reservar una partición para la swap, pero desde hace años Ubuntu crea en su lugar un **archivo de intercambio** (``/swap.img``) dentro de ``/``. Un archivo es más cómodo que una partición: se puede agrandar, encoger o quitar sin tocar las particiones del disco. Abre una terminal y ejecuta:

  .. code-block:: bash

     swapon --show

  ¿Dónde está el área de intercambio? ¿Es una partición? (ayuda: :ref:`El área de intercambio (swap) <area-de-intercambio>`)

* Sube el **pantallazo**\ :sup:`1`, donde se vean la salida de ``swapon --show``, la IP que has puesto (10.4.X.Y), las particiones del disco duro y la memoria. Para ello abre una terminal, la configuración de red (desde Configuración o directamente desde |ubuntu_red|, en la parte derecha de la barra superior del escritorio), **Discos** y **Recursos** (el monitor del sistema). Si no te cabe todo en uno, sube los que necesites (**pantallazo**\ :sup:`1a`, **pantallazo**\ :sup:`1b`…).

  Ejemplo de pantallazo:

  .. image:: imagenes/instalaciones/ubuntu_03.png
     :width: 600

* Comprueba que tienes internet. En una terminal ejecuta:

  .. code-block:: bash

     ip a
     ping -c2 8.8.8.8

  y sube el **pantallazo**\ :sup:`2`, donde se vean la IP de la tarjeta de red y la respuesta del ping

.. important::

   Antes de seguir, apaga la máquina y exporta **MV Ubuntu 26.04** a un archivo **OVA** (Archivo / Exportar servicio virtualizado) y guárdalo en un **USB externo**, no en el ordenador de clase, para no llenar su disco duro. Así tendrás la máquina recién instalada y podrás importarla cuando la necesites.

   Después crea una clonación enlazada de **MV Ubuntu 26.04** y continúa los ejercicios con el clon enlazado. Una clonación enlazada no copia el disco: lo comparte con la máquina original y solo guarda los cambios, así que ocupa muy poco, pero no funciona sin la original.

.. rubric:: Ejercicio 03. Programas

**Cambiar el fondo de escritorio**

Inicia sesión con el usuario **tunombre** (en el clon enlazado) y cambia el fondo de escritorio. Se puede hacer de dos formas:

* Con el botón derecho del ratón sobre el escritorio, eligiendo **Cambiar fondo…**
* Desde **Configuración / Apariencia**, en el apartado del fondo, donde puedes elegir una de las imágenes que trae Ubuntu o añadir una tuya

El fondo es una preferencia de cada usuario: si entras con otro usuario, verás que mantiene el fondo por defecto. El fondo nuevo se tiene que ver en los **pantallazos**\ :sup:`3` y :sup:`4`.

**Instalar programas utilizando el entorno gráfico**

Desde el **App Center** (en versiones anteriores, *Ubuntu Software*) es posible buscar, instalar, desinstalar y actualizar las aplicaciones de los repositorios de Ubuntu. Estos repositorios son sitios web donde se almacenan los paquetes que, una vez descargados, instalan el software en el ordenador. Inicialmente Ubuntu tiene una serie de repositorios oficiales, mantenidos por el equipo de Ubuntu.

Crea una carpeta en el escritorio con tu nombre. Busca en el App Center un programa llamado **VLC**, instálalo, ábrelo y sube el **pantallazo**\ :sup:`3`, en el que se vean el programa y la carpeta con tu nombre.

**Instalar programas usando la línea de comandos**

Para instalar paquetes desde la terminal en Ubuntu usaremos **APT** (*Advanced Packaging Tool*), un conjunto de herramientas para la gestión de paquetes que facilita la actualización, instalación y eliminación de programas. La orden que usaremos es ``apt``; también existe ``apt-get``, la orden antigua, que hace lo mismo y se sigue usando en los scripts porque su salida no cambia entre versiones.

* Lo primero es actualizar la **lista de paquetes** de los repositorios. ``apt update`` no instala ni actualiza ningún programa: solo descarga de los repositorios la lista de paquetes disponibles y sus versiones, para que el sistema sepa qué hay de nuevo:

  .. code-block:: bash

     sudo apt update

* Para ver qué paquetes tienen versiones nuevas:

  .. code-block:: bash

     apt list --upgradable

* Después aplica las actualizaciones. ``apt upgrade`` sí **instala las versiones nuevas** de los programas que ya tienes, comparando lo que hay instalado con la lista que ha descargado ``apt update`` (por eso siempre se ejecuta primero ``update`` y después ``upgrade``). Solo actualiza los paquetes dentro de la misma versión de Ubuntu y nunca desinstala nada:

  .. code-block:: bash

     sudo apt upgrade

  .. note::

     Si aparece el error ``Could not get lock /var/lib/dpkg/lock-frontend``, es que Ubuntu está instalando actualizaciones automáticas en segundo plano: espera unos minutos y vuelve a intentarlo.

* Para instalar un programa se indica el paquete principal y APT busca sus dependencias y pide confirmación. Se pueden instalar varios paquetes a la vez separando sus nombres con espacios:

  .. code-block:: bash

     sudo apt install tree

Los repositorios que usa APT están en el directorio ``/etc/apt/sources.list.d/`` (en Ubuntu, en el archivo ``ubuntu.sources``). En versiones antiguas se usaba el archivo ``/etc/apt/sources.list``.

Cuando termines, ejecuta desde la terminal el comando ``tree`` sobre tu Escritorio y sube el **pantallazo**\ :sup:`4`.

.. rubric:: Ejercicio 04. Usuarios con entorno gráfico

Para añadir usuarios con el entorno gráfico ve a **Configuración / Sistema / Usuarios**, desbloquea con tu contraseña si te lo pide (crear usuarios necesita permisos de administrador), pulsa **Añadir usuario** y crea los usuarios:

* **grafico_tu_nombre_01**
* **grafico_tu_nombre_02**
* **grafico_tu_nombre_03**
* **grafico_tu_nombre_04**

Si el ejercicio se hace entre dos personas, usa el nombre de las dos.

Al crearlos:

* **Solo grafico_tu_nombre_02 será administrador**: actívale la opción *Administrador* y a los demás déjala desactivada. Un usuario administrador puede usar ``sudo`` y cambiar todo el sistema, así que solo se le da a quien de verdad lo necesita. Al resto se le dejan los permisos mínimos para trabajar.
* En la contraseña, elige que **el usuario la establezca en su primer inicio de sesión**: así no tienes que inventarte una contraseña y decírsela, sino que la primera vez que entre cada usuario el sistema le pedirá que ponga la suya.

Cuando termines, sube el **pantallazo**\ :sup:`5`, con los cuatro usuarios que aparecen en la configuración del sistema, como se ve a continuación (hazlo antes de seguir, porque luego borraremos dos de ellos):

.. image:: imagenes/instalaciones/ubuntu_usuarios.png
   :width: 600

Ahora vamos a ver para qué sirve cada tipo de cuenta. A cada usuario le toca un papel:

==========================  ==================================================
Usuario                     Para qué lo usamos
==========================  ==================================================
grafico_tu_nombre_01        Usuario estándar (sin permisos de administrador)
grafico_tu_nombre_02        Administrador
grafico_tu_nombre_03        Lo borraremos conservando sus archivos
grafico_tu_nombre_04        Lo borraremos eliminando sus archivos
==========================  ==================================================

**Usuario estándar**

* Cierra la sesión y entra con **grafico_tu_nombre_01**. Como es la primera vez, el sistema te pedirá que le pongas una contraseña. Tiene que tener **al menos 8 caracteres** (a diferencia del instalador, aquí no deja poner una contraseña débil como *alumno*): usa, por ejemplo, **@lumn001**
* Ve a Configuración / Sistema / Usuarios e intenta crear un usuario nuevo. ¿Puedes?
* Abre una terminal y ejecuta:

  .. code-block:: bash

     sudo apt install cowsay

  ¿Qué mensaje aparece? ¿Por qué?

* Sube el **pantallazo**\ :sup:`6`, donde se vean el intento de crear un usuario y el mensaje de ``sudo``

**Usuario administrador**

* Cierra la sesión y entra con **grafico_tu_nombre_02** (ponle la contraseña **@lumn002**) y repite lo mismo: intenta crear un usuario y ejecuta ``sudo apt install cowsay``. ¿Qué cambia?
* Ejecuta en la terminal:

  .. code-block:: bash

     groups grafico_tu_nombre_01
     groups grafico_tu_nombre_02

  ¿Qué grupo tiene grafico_tu_nombre_02 que no tiene grafico_tu_nombre_01? Hacer administrador a un usuario, en realidad, es meterlo en ese grupo.

* Sube el **pantallazo**\ :sup:`7`, donde se vean la instalación con ``sudo`` y la salida de los dos ``groups``

**Borrar usuarios**

* Vuelve a entrar con **tunombre**. En Configuración / Sistema / Usuarios, entra en **grafico_tu_nombre_03**, pulsa **Eliminar usuario** y elige **conservar sus archivos**
* Haz lo mismo con **grafico_tu_nombre_04**, pero esta vez elige **eliminar sus archivos**
* Abre el administrador de archivos y ve a ``/home``. ¿Qué carpetas de usuario quedan? ¿Qué diferencia hay entre conservar y eliminar los archivos? ¿Cuándo te interesaría conservarlos?
* Sube el **pantallazo**\ :sup:`8`, donde se vea el contenido de ``/home`` en el administrador de archivos

.. rubric:: Ejercicio 05. Permisos con entorno gráfico

Podemos ver los permisos de un archivo o una carpeta en sus propiedades (botón derecho del ratón / **Propiedades** / **Permisos**). Para cada carpeta se indica qué puede hacer su **propietario**, su **grupo** y los **otros usuarios** (el resto).

**La carpeta personal**

* Entra con **grafico_tu_nombre_01**, abre el administrador de archivos e intenta entrar en ``/home/tunombre``. ¿Qué sucede?

* Vuelve a entrar con **tunombre** y mira los permisos de tu **Carpeta personal** (``/home/tunombre``). ¿Qué acceso tienen los **Otros usuarios**? ¿Por qué crees que Ubuntu cierra por defecto la carpeta personal al resto de usuarios?
* Para poder hacer el resto del ejercicio, tunombre tiene que abrir su carpeta a los demás. En las propiedades de tu Carpeta personal (``/home/tunombre``), en **Otros usuarios**, cambia el acceso a **Acceder a archivos**. Así el resto de usuarios podrá entrar en ella y ver lo que hay, pero no crear ni borrar nada:

  .. image:: imagenes/instalaciones/ubuntu_permisos_otros.png
     :width: 350

* Crea en el escritorio una carpeta llamada **compartida** y dale a **Otros usuarios** el acceso **Crear y eliminar archivos**. En la carpeta **tunombre** que creaste en el escritorio en el ejercicio 03, pon para **Otros usuarios** el acceso **Ninguno**

  .. image:: imagenes/instalaciones/ubuntu_permisos_compartida.png
     :width: 600

.. note::

   Imagina que grafico_tu_nombre_01 es otra persona que usa el mismo ordenador: **no conoce la contraseña de tunombre**, así que no puede entrar con su cuenta ni cambiar los permisos de sus carpetas (solo el propietario o un administrador puede cambiarlos). Solo podrá hacer lo que tunombre le haya permitido.

* Entra con **grafico_tu_nombre_01**, abre el administrador de archivos, ve a ``/home/tunombre/Escritorio`` y responde a las siguientes preguntas:

  * Intenta entrar en la carpeta **tunombre**. ¿Qué sucede?
  * Intenta crear una carpeta dentro de la carpeta **tunombre**. ¿Qué sucede?
  * Intenta entrar en la carpeta **compartida**. ¿Qué sucede?
  * Intenta crear una carpeta dentro de la carpeta **compartida**. ¿Qué sucede?

* Haz las pruebas anteriores con el entorno gráfico y después compruébalo con la línea de comandos. Con **grafico_tu_nombre_01**, abre una terminal e intenta crear una carpeta dentro de cada una:

  .. code-block:: bash

     mkdir /home/tunombre/Escritorio/tunombre/hola
     mkdir /home/tunombre/Escritorio/compartida/hola
     ls /home/tunombre/Escritorio/compartida/

  Sube el **pantallazo**\ :sup:`9`, donde se vean las órdenes y lo que responde el sistema, por ejemplo:

  .. image:: imagenes/instalaciones/ubuntu_permisos_terminal.png
     :width: 600

Cuando termines los ejercicios y los haya corregido el profesor, borra las dos máquinas virtuales, la original y la clonada, para no llenar el disco duro del ordenador de clase (la copia la tienes en el OVA del USB).

.. |ubuntu_red| image:: imagenes/instalaciones/ubuntu_02.png

.. raw:: html

   </details>

.. _fedora:

Ejercicio: Fedora
=================

.. image:: imagenes/instalaciones/fedora_01.png
   :width: 67

https://fedoraproject.org/

Fedora viene de **Red Hat Linux**. En 2003, Red Hat dejó de sacar su distribución gratuita y la dividió en dos: **Red Hat Enterprise Linux (RHEL)**, de pago y con soporte para empresas, y **Fedora** (al principio *Fedora Core*), gratuita, hecha por la comunidad y patrocinada por Red Hat (que desde 2019 es de IBM).

Fedora funciona como el «laboratorio» de RHEL: las novedades aparecen primero en Fedora, después pasan a **CentOS Stream** y por último llegan a RHEL. Por eso Fedora trae siempre software muy reciente. Sale una versión nueva cada 6 meses (en abril y en octubre) y cada una tiene unos 13 meses de soporte: a diferencia de Ubuntu, no hay versiones LTS. Para instalar programas usa paquetes **RPM** y el gestor **dnf**, en lugar de los paquetes ``.deb`` y APT de Ubuntu.

Fedora tiene varias ediciones. La de escritorio es **Fedora Workstation**, con el escritorio GNOME, y es la que vamos a instalar. Desde Fedora 42 también hay una edición oficial con KDE Plasma (*Fedora KDE Plasma Desktop*).

.. raw:: html

   <details class="enunciado" id="enunciado-fedora"><summary>Ver el enunciado</summary>

.. rubric:: Ejercicio 01

* Desde https://fedoraproject.org/workstation/download/ descárgate **Fedora Workstation 45** para la arquitectura x86_64
* Crea una máquina virtual llamada **MV Fedora 45** con las mismas características que la de Ubuntu: 6 GB de RAM, 4 procesadores, una memoria de vídeo de 128 MB, un adaptador de red en modo puente y un disco duro de 400 GB reservado dinámicamente
* Deja **desactivado EFI** (Configuración / Sistema / Placa base / [  ] Habilitar EFI), igual que en Ubuntu
* Sigue los pasos en el siguiente visor (mueve la barra o usa los botones):

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/instalaciones/fedora_inst01.png
         :alt: Paso 1: GRUB: Start Fedora-Workstation-Live

      **Paso 1:** Inicia la máquina con la ISO. En el menú de arranque (GRUB) elige **Start Fedora-Workstation-Live** para arrancar en **modo live**, como en Ubuntu. La opción que sale marcada, *Test this media & start*, comprueba antes que la ISO no está dañada y tarda un poco más; si no tocas nada, se elige sola.

   .. container:: paso

      .. image:: imagenes/instalaciones/fedora_inst02.png
         :alt: Paso 2: Welcome to Fedora Linux: Install Fedora Linux

      **Paso 2:** Al arrancar el escritorio live sale **Welcome to Fedora Linux**: pulsa **Install Fedora Linux…** (con *Not Now* te quedas en el escritorio live, y puedes abrir el instalador después desde su icono).

   .. container:: paso

      .. image:: imagenes/instalaciones/fedora_inst03.png
         :alt: Paso 3: Bienvenido/a: Español (España) y Modificar distribución de teclado

      **Paso 3:** El instalador tiene cuatro pasos: **Bienvenido/a**, **Método de instalación**, **Configuración de almacenamiento** y **Revisar e instalar**. En **Bienvenido/a** elige el idioma **Español (España)**. Fíjate en que el teclado sigue siendo **us** (estadounidense): si no lo cambias, no te saldrán bien la ñ, los acentos ni algunos símbolos. Pulsa **Modificar distribución de teclado del sistema**.

   .. container:: paso

      .. image:: imagenes/instalaciones/fedora_inst04.png
         :alt: Paso 4: Keyboard: Add Input Source

      **Paso 4:** Se abre la configuración del teclado del modo live, en inglés. En **Input Sources** pulsa **+ Add Input Source**.

   .. container:: paso

      .. image:: imagenes/instalaciones/fedora_inst05.png
         :alt: Paso 5: Add Input Source: Spanish (Spain)

      **Paso 5:** Elige **Spanish (Spain)**.

   .. container:: paso

      .. image:: imagenes/instalaciones/fedora_inst06.png
         :alt: Paso 6: Spanish y Add

      **Paso 6:** Elige **Spanish** y pulsa **Add**.

   .. container:: paso

      .. image:: imagenes/instalaciones/fedora_inst07.png
         :alt: Paso 7: English (US): Remove

      **Paso 7:** En el menú de tres puntos de **English (US)** pulsa **Remove**, para que solo quede el español.

   .. container:: paso

      .. image:: imagenes/instalaciones/fedora_inst08.png
         :alt: Paso 8: Solo Spanish: cerrar

      **Paso 8:** Ya solo queda **Spanish**. Cierra la ventana con la **X**.

   .. container:: paso

      .. image:: imagenes/instalaciones/fedora_inst09.png
         :alt: Paso 9: Método de instalación: Utilizar todo el disco

      **Paso 9:** Vuelve al instalador, que ahora pone **es** en el teclado, y pulsa **Siguiente**. En **Método de instalación** deja **Utilizar todo el disco** y pulsa **Siguiente**: esta vez no haremos las particiones a mano, sino que dejaremos que el instalador decida, para compararlo después con lo que hicimos en Ubuntu.

   .. container:: paso

      .. image:: imagenes/instalaciones/fedora_inst10.png
         :alt: Paso 10: Configuración de almacenamiento: sin cifrar

      **Paso 10:** En **Configuración de almacenamiento** deja sin marcar **Cifrar mis datos** y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/instalaciones/fedora_inst11.png
         :alt: Paso 11: Revisar e instalar

      **Paso 11:** En **Revisar e instalar** verás las particiones que va a crear el instalador. Fíjate bien, porque luego te preguntaremos por ellas. Pulsa **Borrar los datos e instalar**.

   .. container:: paso

      .. image:: imagenes/instalaciones/fedora_inst12.png
         :alt: Paso 12: Instalando

      **Paso 12:** Espera a que termine la instalación (unos 10 minutos).

   .. container:: paso

      .. image:: imagenes/instalaciones/fedora_inst13.png
         :alt: Paso 13: Instalado correctamente: Reiniciar

      **Paso 13:** Antes de pulsar **Reiniciar**, **quita la ISO de la unidad de CD virtual** (en el menú de la máquina virtual, Dispositivos / Unidades ópticas, quitando el disco de la unidad). Si no la quitas, la máquina volverá a arrancar desde la ISO y te encontrarás otra vez en el modo live en lugar de en el Fedora que acabas de instalar. Hasta que reinicies sigues en el **modo live**: todo lo que hagas ahí (crear carpetas, configurar la red, instalar programas…) **se pierde al apagar**. Los ejercicios se hacen en el sistema instalado en el disco.

   .. container:: paso

      .. image:: imagenes/instalaciones/fedora_inst14.png
         :alt: Paso 14: Configuración: Iniciar configuración

      **Paso 14:** Al arrancar por primera vez, Fedora te pide que termines la configuración. Pulsa **Iniciar configuración**.

   .. container:: paso

      .. image:: imagenes/instalaciones/fedora_inst15.png
         :alt: Paso 15: Privacidad: desactiva los servicios de ubicación

      **Paso 15:** En **Privacidad** desactiva **Servicios de ubicación** y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/instalaciones/fedora_inst16.png
         :alt: Paso 16: Zona horaria: Madrid, España

      **Paso 16:** En **Zona horaria** busca **Madrid** y elige **Madrid, España**. Pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/instalaciones/fedora_inst17.png
         :alt: Paso 17: Repositorios de terceros: Activar repositorios de terceros

      **Paso 17:** En **Repositorios de terceros** pulsa **Activar repositorios de terceros** y después **Siguiente**. Así se activa, entre otros, **Flathub**, que nos hará falta más adelante para instalar el Gestor de extensiones.

   .. container:: paso

      .. image:: imagenes/instalaciones/fedora_inst18.png
         :alt: Paso 18: Acerca de usted: tunombre

      **Paso 18:** En **Acerca de usted** se crea la cuenta: pon **tunombre** como nombre completo; el nombre de usuario se rellena solo con **tunombre**. Pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/instalaciones/fedora_inst19.png
         :alt: Paso 19: Contraseña: alumno

      **Paso 19:** Pon la contraseña **alumno** dos veces. Avisa de que es una contraseña débil, pero deja continuar. Pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/instalaciones/fedora_inst20.png
         :alt: Paso 20: Terminado: Empezar a usar Fedora Linux

      **Paso 20:** Pulsa **Empezar a usar Fedora Linux**.

* Cambia el **fondo de escritorio**, como hiciste en Ubuntu: con el botón derecho del ratón sobre el escritorio (**Cambiar fondo…**) o desde **Configuración / Apariencia**
* Crea una carpeta en el escritorio con tu nombre. Verás que **no aparece en el escritorio**: el GNOME de Fedora no muestra iconos en el escritorio (Ubuntu sí, porque trae activada una extensión que lo hace). La carpeta existe, pero solo la puedes ver con el navegador de archivos, en **Archivos / Escritorio** (``/home/tunombre/Escritorio``)
* Para que aparezcan los iconos en el escritorio, instala una **extensión de GNOME**. Las extensiones son pequeños complementos que añaden funciones al escritorio, y son la razón por la que Ubuntu y Fedora se ven distintas aunque las dos usen GNOME:

  * Abre **Software** e instala **Gestor de extensiones** (*Extension Manager*). Viene de **Flathub** (un repositorio de aplicaciones que Fedora no trae activado), que ya activaste en la configuración inicial al pulsar **Activar repositorios de terceros**. Si no lo hiciste, **antes de buscarlo hay que activar Flathub**: pulsa **Activar** en el aviso de repositorios de terceros que sale al abrir Software, o actívalo desde el menú de Software (**☰ / Repositorios de software**). También puedes hacerlo desde una terminal:

    .. code-block:: bash

       flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo


    .. image:: imagenes/instalaciones/fedora_software_extensiones.png
       :width: 600

  * En el Gestor de extensiones, ve a la pestaña **Explorar**, busca **Desktop Icons NG (DING)** e instálala
  * Comprueba que ahora sí aparece en el escritorio la carpeta con tu nombre (si no aparece, cierra la sesión y vuelve a entrar)
* Añade a favoritos el Monitor del sistema
* Configura la red como en Ubuntu: IP **10.4.X.Y/8** (máscara 255.0.0.0), puerta de enlace **10.0.0.2** y DNS **8.8.8.8**. Si haces los ejercicios con un portátil, deja la IP por **DHCP**
* Abre una terminal y ejecuta:

  .. code-block:: bash

     lsblk -f
     swapon --show

  Responde a las siguientes preguntas, comparando con la instalación de Ubuntu:

  * ¿Qué particiones ha creado el instalador? ¿De qué tamaño son?
  * ¿Qué sistema de archivos usa para ``/``? ¿Y para ``/home``? ¿Están ``/`` y ``/home`` en particiones distintas, como en Ubuntu?
  * ¿Dónde está el área de intercambio? ¿Es una partición, un archivo como en Ubuntu o otra cosa? Busca qué es **zram** (ayuda: :ref:`El área de intercambio (swap) <area-de-intercambio>`)

* Comprueba que tienes internet con ``ip a`` y ``ping -c2 8.8.8.8``

* Sube el **pantallazo**\ :sup:`1`, donde se vean el fondo nuevo, la carpeta con tu nombre en el escritorio, el Gestor de extensiones con *Desktop Icons NG (DING)* instalada, el Monitor del sistema, la IP que has puesto (10.4.X.Y) y la terminal con ``lsblk -f``, ``swapon --show``, ``ip a`` y el ``ping``. Si no te cabe todo en uno, sube los que necesites (**pantallazo**\ :sup:`1a`, **pantallazo**\ :sup:`1b`…). Por ejemplo:

  .. image:: imagenes/instalaciones/fedora_04.png
     :width: 600

.. rubric:: Ejercicio 02

**Instalar programas utilizando el entorno gráfico**

Desde *Software*, la aplicación de GNOME para gestionar los programas con el entorno gráfico, instala el programa **Scratch**. Abre un proyecto de ejemplo, ejecútalo y sube el **pantallazo**\ :sup:`2`.

**Instalar programas usando la línea de comandos**

En Fedora los paquetes se gestionan con **dnf** (antes se usaba **yum**), un gestor de paquetes para sistemas basados en RPM que instala, actualiza y elimina programas y calcula automáticamente sus dependencias. Responde a las siguientes preguntas:

* ¿Cómo instalarías con la línea de comandos el programa gedit?
* ¿Cómo actualizarías el sistema con la línea de comandos?

Instala **gedit** con la línea de comandos y sube el **pantallazo**\ :sup:`3`, donde se vean la orden que has usado y el final de la instalación.

.. rubric:: Ejercicio 03. Usuarios con entorno gráfico

Para añadir usuarios con el entorno gráfico ve a **Configuración / Sistema / Usuarios**, pulsa **Desbloquear…** (crear usuarios necesita permisos de administrador), después **Añadir usuario** y crea los usuarios **grafico_tu_nombre_01**, **grafico_tu_nombre_02**, **grafico_tu_nombre_03** y **grafico_tu_nombre_04**. Si el ejercicio se hace entre dos personas, usa el nombre de las dos.

Cuando termines, sube el **pantallazo**\ :sup:`4`, con los usuarios que aparecen en la configuración del sistema:

.. image:: imagenes/instalaciones/fedora_usuarios.png
   :width: 600

Cuando termines los ejercicios y los haya corregido el profesor, borra la máquina virtual para dejar espacio en el disco duro.

.. raw:: html

   </details>

.. _opensuse:

Ejercicio: openSUSE
===================

.. image:: imagenes/instalaciones/opensuse_01.png

https://www.opensuse.org/

openSUSE viene de **SUSE**, una empresa fundada en 1992 en Núremberg (Alemania), que sacó una de las primeras distribuciones de GNU/Linux. En 2003 la compró Novell, y en 2005 se creó el proyecto **openSUSE**: la versión gratuita y hecha por la comunidad, patrocinada por SUSE, que sigue vendiendo su versión para empresas, **SUSE Linux Enterprise (SLE)**. Su mascota es un camaleón verde, *Geeko*.

openSUSE tiene dos versiones:

* **Leap**: estable, con versiones regulares, construida sobre la misma base que SUSE Linux Enterprise. Es la que vamos a instalar. La Leap 16 cambió mucho respecto a las anteriores: estrena el instalador **Agama** y sustituye casi todo **YaST**, la herramienta clásica de administración de openSUSE, por **Cockpit** (administración desde el navegador) y **Myrlyn** (gestión de paquetes).
* **Tumbleweed**: de actualización continua (*rolling release*), es decir, no tiene versiones, sino que se va actualizando siempre a lo último.

Igual que Fedora, usa paquetes **RPM**, pero los gestiona con **zypper** en lugar de dnf.

.. raw:: html

   <details class="enunciado" id="enunciado-opensuse"><summary>Ver el enunciado</summary>

.. rubric:: Ejercicio 01

* Desde https://get.opensuse.org/leap/ descárgate **openSUSE Leap 16.1** (el *Offline Image*) para la arquitectura x86_64
* Crea una máquina virtual llamada **MV openSUSE 16.1** con las mismas características que la de Ubuntu: 6 GB de RAM, 4 procesadores, una memoria de vídeo de 128 MB, un adaptador de red en modo puente y un disco duro de 400 GB reservado dinámicamente
* Deja **desactivado EFI** (Configuración / Sistema / Placa base / [  ] Habilitar EFI), igual que en Ubuntu
* Sigue los pasos en el siguiente visor (mueve la barra o usa los botones):

  .. container:: visor-pasos

     .. container:: paso

        .. image:: imagenes/instalaciones/suse_inst01.png
           :alt: Paso 1: Install Leap 16.1

        **Paso 1:** En el menú de arranque de la ISO, baja con las flechas a **Install Leap 16.1 (x86_64)** y pulsa Intro. Si no haces nada, a los pocos segundos arranca **Boot from Hard Disk**, que en un disco vacío da error: pulsa Intro para volver al menú.

     .. container:: paso

        .. image:: imagenes/instalaciones/suse_inst02.png
           :alt: Paso 2: Idioma del instalador

        **Paso 2:** Arranca **Agama**, el nuevo instalador, que funciona como una página web. Arriba a la derecha pulsa **English us** para cambiar el idioma.

     .. container:: paso

        .. image:: imagenes/instalaciones/suse_inst03.png
           :alt: Paso 3: Español y teclado Spanish

        **Paso 3:** Idioma **Español** y teclado **Spanish** (escribe *Spanish* para filtrar la lista). Pulsa **Accept**.

     .. container:: paso

        .. image:: imagenes/instalaciones/suse_inst04.png
           :alt: Paso 4: Modo Estándar y licencia

        **Paso 4:** Selecciona **Leap 16.1** y el modo **Estándar** (el modo *Inmutable* es un sistema de solo lectura que se actualiza entero de una vez). Marca que aceptas la licencia y pulsa **Seleccionar Estándar Leap 16.1**.

     .. container:: paso

        .. image:: imagenes/instalaciones/suse_inst05.png
           :alt: Paso 5: Resumen de la instalación

        **Paso 5:** Agama no va pantalla a pantalla: muestra un **resumen** con todo lo que va a hacer, y entras en cada apartado para cambiarlo. Entra en **Idioma y región**.

     .. container:: paso

        .. image:: imagenes/instalaciones/suse_inst06.png
           :alt: Paso 6: Zona horaria Madrid

        **Paso 6:** Zona horaria **Europa / Madrid** (escribe *Madrid* para filtrar) y **Aceptar**. Vuelve al resumen pulsando **Instalación**, arriba.

     .. container:: paso

        .. image:: imagenes/instalaciones/suse_inst07.png
           :alt: Paso 7: Software: seleccionar escritorio

        **Paso 7:** En **Software**, por defecto no hay ningún escritorio: pulsa **Seleccione un escritorio**.

     .. container:: paso

        .. image:: imagenes/instalaciones/suse_inst08.png
           :alt: Paso 8: KDE Plasma

        **Paso 8:** Marca **KDE Applications and Plasma Desktop** y **Aceptar**. Se añaden solos los patrones de ofimática y multimedia.

     .. container:: paso

        .. image:: imagenes/instalaciones/suse_inst09.png
           :alt: Paso 9: Autenticación

        **Paso 9:** En el resumen, **Autenticación** sale en rojo porque todavía no hay ningún usuario: entra.

     .. container:: paso

        .. image:: imagenes/instalaciones/suse_inst10.png
           :alt: Paso 10: Usuario tunombre

        **Paso 10:** Marca **Definir un usuario administrador**: nombre completo y nombre de usuario **tunombre** y contraseña **alumno**.

     .. container:: paso

        .. image:: imagenes/instalaciones/suse_inst11.png
           :alt: Paso 11: Root inhabilitado

        **Paso 11:** Avisa de que la contraseña tiene menos de 8 caracteres, pero deja seguir. La cuenta de **root** queda **inhabilitada**: se administra con ``sudo`` desde tunombre, como en Ubuntu. Pulsa **Aceptar**.

     .. container:: paso

        .. image:: imagenes/instalaciones/suse_inst12.png
           :alt: Paso 12: Almacenamiento: acciones

        **Paso 12:** Entra en **Almacenamiento**: deja la propuesta de openSUSE, que usa todo el disco **sda**. En **Acciones** se ve lo que va a hacer.

     .. container:: paso

        .. image:: imagenes/instalaciones/suse_inst13.png
           :alt: Paso 13: Almacenamiento: diseño final

        **Paso 13:** En la pestaña **Diseño final** se ve la tabla de particiones que quedará en el disco.

* Mirando tus particiones, responde a las siguientes preguntas:

  * ¿Dónde va a montar ``/``? ¿Qué espacio ocupa?
  * ¿Va a dejar una partición diferente para los datos de los usuarios?
  * ¿Qué sistema de archivos utiliza para ``/``?
  * Busca en internet qué características tiene ese sistema de archivos

.. rubric:: Ejercicio 02

* Una vez hayas respondido a las preguntas, vuelve al resumen de la instalación y sigue con el visor:

  .. container:: visor-pasos

     .. container:: paso

        .. image:: imagenes/instalaciones/suse_inst14.png
           :alt: Paso 1: Instalar ahora

        **Paso 1:** Con todo configurado, el resumen ya no tiene nada en rojo: pulsa **Instalar ahora**.

     .. container:: paso

        .. image:: imagenes/instalaciones/suse_inst15.png
           :alt: Paso 2: Confirmar e instalar

        **Paso 2:** Pulsa **Confirmar e instalar**.

     .. container:: paso

        .. image:: imagenes/instalaciones/suse_inst16.png
           :alt: Paso 3: Instalación en progreso

        **Paso 3:** Empieza la instalación: prepara el sistema, instala los paquetes (unos 5000) y lo configura.

     .. container:: paso

        .. image:: imagenes/instalaciones/suse_inst17.png
           :alt: Paso 4: Instalación completada

        **Paso 4:** Cuando termine, pulsa **Reiniciar**. No quites la ISO antes de pulsarlo: el instalador se ejecuta desde ella.

     .. container:: paso

        .. image:: imagenes/instalaciones/suse_inst18.png
           :alt: Paso 5: GRUB de openSUSE

        **Paso 5:** Arranca el GRUB del sistema instalado (si vuelve a salir el menú de la ISO, elige **Boot from Hard Disk** y quita la ISO de la unidad óptica). La opción **Start bootloader from a read-only snapshot** permite arrancar una instantánea anterior de btrfs.

     .. container:: paso

        .. image:: imagenes/instalaciones/suse_inst19.png
           :alt: Paso 6: Inicio de sesión

        **Paso 6:** Entra como **tunombre** con la contraseña **alumno**: no hay inicio de sesión automático.

     .. container:: paso

        .. image:: imagenes/instalaciones/suse_inst20.png
           :alt: Paso 7: Bienvenida

        **Paso 7:** Sale la bienvenida de openSUSE: ciérrala.

* Cambia el fondo del escritorio y crea una carpeta llamada tu_nombre
* Crea un acceso directo del Monitor del sistema en el escritorio
* Añade un acceso directo de Firefox en el panel
* Sube el **pantallazo**\ :sup:`1`, en el que se vean la carpeta que has creado y un ping a 8.8.8.8:

  .. image:: imagenes/instalaciones/opensuse_03.jpg
     :width: 460

.. rubric:: Ejercicio 03

* Responde a las siguientes preguntas:

  * ¿Qué es Myrlyn?
  * ¿Para qué sirve?
  * Busca la forma de abrirlo. ¿Cómo lo has abierto?

  .. image:: imagenes/instalaciones/opensuse_04.png
     :width: 500

.. rubric:: Ejercicio 04

**Instalar programas utilizando el entorno gráfico**

Desde Myrlyn busca el programa **kicad** e instálalo. Abre el programa, abre un proyecto desde una plantilla, selecciona el *Arduino UNO* y sube el **pantallazo**\ :sup:`2`, en el que aparezca la carpeta con tu nombre, por ejemplo:

.. image:: imagenes/instalaciones/opensuse_05.jpg
   :width: 590

**Instalar programas usando la línea de comandos**

Para instalar programas desde la línea de comandos utilizaremos **zypper**. Igual que en Ubuntu, lo primero es actualizar:

.. code-block:: bash

   sudo zypper update

Y para instalar un programa se indica el paquete principal y zypper busca sus dependencias:

.. code-block:: bash

   sudo zypper install tree

Actualiza el sistema e instala el programa **blender** con la línea de comandos. Cuando termines, sube el **pantallazo**\ :sup:`3`, en el que se vean el programa, la carpeta con tu nombre y un poco de la instalación:

.. image:: imagenes/instalaciones/opensuse_06.jpg
   :width: 590

**Instalar programas usando Discover**

Discover es una tienda de aplicaciones que da acceso a varias categorías de aplicaciones, complementos de aplicaciones y complementos de Plasma: desde aplicaciones de accesibilidad y accesorios hasta herramientas para desarrolladores y aplicaciones educativas. También muestra las aplicaciones instaladas y es configurable. Ábrelo, busca una aplicación e instálala; por último, ábrela y sube el **pantallazo**\ :sup:`4`.

.. rubric:: Ejercicio 05. Usuarios con entorno gráfico

* Abre el gestor de usuarios de openSUSE y crea los siguientes usuarios:

  * **grafico_tu_nombre_a1**
  * **grafico_tu_nombre_a2**
  * **grafico_tu_nombre_b1**
  * **grafico_tu_nombre_b2**

* Instala y configura **Cockpit**:

  .. code-block:: bash

     sudo zypper in cockpit
     sudo systemctl enable --now cockpit.socket
     sudo firewall-cmd --permanent --add-service=cockpit
     sudo firewall-cmd --reload

* Abre en el navegador https://localhost:9090
* Crea un grupo llamado **grupoA** y otro llamado **grupoB**, y mete los usuarios en los grupos
* Sube el **pantallazo**\ :sup:`5`, como el siguiente:

  .. image:: imagenes/instalaciones/opensuse_07.png
     :width: 700

.. rubric:: Ejercicio 06. Permisos con entorno gráfico

Podemos ver los permisos de un archivo o una carpeta en sus propiedades (botón derecho del ratón). Entra con el usuario grafico_tu_nombre_a2, crea una carpeta con ese nombre en el escritorio y dale los siguientes permisos:

.. image:: imagenes/instalaciones/opensuse_08.jpg
   :width: 420

Responde a las siguientes preguntas:

* Entra con el usuario grafico_tu_nombre_a1 en la carpeta que has creado e intenta hacer una carpeta nueva. ¿Puedes entrar? ¿Puedes crear una carpeta?
* Entra con el usuario grafico_tu_nombre_b1 en la carpeta que has creado e intenta hacer una carpeta nueva. ¿Puedes entrar? ¿Puedes crear una carpeta?
* ¿Por qué sucede esto? ¿Está todo bien?
* Si quisieras que el usuario grafico_tu_nombre_a1 pudiese modificar el contenido de la carpeta, ¿qué tendrías que hacer?

Cuando termines los ejercicios y los haya corregido el profesor, borra la máquina virtual para dejar espacio en el disco duro.

.. raw:: html

   </details>

.. _linux-mint:

Ejercicio: Linux Mint
=====================

.. image:: imagenes/instalaciones/mint_01.png

https://linuxmint.com/

Linux Mint nació en 2006 en Irlanda como una distribución **basada en Ubuntu**, con la idea de ser más sencilla y más parecida a Windows para quien viene de él: un menú de inicio, una barra de tareas abajo y los programas habituales ya instalados. Cada versión de Mint se construye sobre una versión LTS de Ubuntu, así que comparte con ella los repositorios y APT, y tiene soporte hasta 2029 o más. También existe **LMDE** (*Linux Mint Debian Edition*), una variante basada directamente en Debian, por si algún día Ubuntu dejara de servirles de base.

Mint ha desarrollado su propio escritorio, **Cinnamon**, que es el principal, y también ofrece **MATE** (la continuación del antiguo GNOME 2) y **Xfce** (el más ligero, para equipos con pocos recursos).

.. raw:: html

   <details class="enunciado" id="enunciado-linux-mint"><summary>Ver el enunciado</summary>

.. rubric:: Ejercicio 01

* Desde https://linuxmint.com/download.php descárgate Linux Mint de 64 bits con el escritorio que prefieras: **Cinnamon**, **MATE** o **Xfce**
* Crea una máquina virtual llamada **MV Linux Mint** con 6 GB de RAM, 4 procesadores, una memoria de vídeo de 128 MB y un disco duro de 400 GB reservado dinámicamente. Esta vez, deja el adaptador de red en modo **NAT**: la máquina recibe la IP automáticamente por DHCP (la 10.0.2.15) y tiene internet sin tener que configurar nada
* Deja **desactivado EFI** (Configuración / Sistema / Placa base / [  ] Habilitar EFI), igual que en Ubuntu
* Sigue los pasos en el siguiente visor (mueve la barra o usa los botones):

  .. container:: visor-pasos

     .. container:: paso

        .. image:: imagenes/instalaciones/mint_inst01.png
           :alt: Paso 1: Start Linux Mint

        **Paso 1:** En el menú de arranque de la ISO, elige la primera opción, **Start Linux Mint**, que arranca el modo live. La opción *OEM install* es para los fabricantes que venden ordenadores con Mint ya instalado: no la uses.

     .. container:: paso

        .. image:: imagenes/instalaciones/mint_inst02.png
           :alt: Paso 2: Install Linux Mint

        **Paso 2:** En el escritorio live, abre **Install Linux Mint**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mint_inst03.png
           :alt: Paso 3: Español

        **Paso 3:** Elige **Español** y pulsa **Continuar**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mint_inst04.png
           :alt: Paso 4: Teclado

        **Paso 4:** Distribución de teclado **Spanish**, variante **Spanish**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mint_inst05.png
           :alt: Paso 5: Códecs multimedia

        **Paso 5:** Marca **Instalar los códecs multimedia**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mint_inst06.png
           :alt: Paso 6: Más opciones

        **Paso 6:** En el tipo de instalación, elige **Más opciones** para hacer las particiones a mano.

     .. container:: paso

        .. image:: imagenes/instalaciones/mint_inst07.png
           :alt: Paso 7: Nueva tabla de particiones

        **Paso 7:** Selecciona **/dev/sda**, pulsa **Nueva tabla de particiones…** y, en el aviso, **Continuar**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mint_inst08.png
           :alt: Paso 8: Espacio libre

        **Paso 8:** Selecciona el **espacio libre** y pulsa **+**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mint_inst09.png
           :alt: Paso 9: Partición /

        **Paso 9:** Primera partición: **80000** MB, **ext4**, punto de montaje ``/``.

     .. container:: paso

        .. image:: imagenes/instalaciones/mint_inst10.png
           :alt: Paso 10: Swap

        **Paso 10:** De nuevo sobre el espacio libre, **+**: **2000** MB como **área de intercambio**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mint_inst11.png
           :alt: Paso 11: Partición /home

        **Paso 11:** Con el resto del espacio libre: **ext4**, punto de montaje ``/home``.

     .. container:: paso

        .. image:: imagenes/instalaciones/mint_inst12.png
           :alt: Paso 12: Tabla final

        **Paso 12:** Comprueba la tabla: ``/``, swap y ``/home``, con el cargador de arranque en **/dev/sda**. Pulsa **Instalar ahora**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mint_inst13.png
           :alt: Paso 13: Aviso EFI

        **Paso 13:** Aviso de que no encuentra una *partición del sistema EFI*: nuestra máquina virtual arranca sin EFI, así que no hace falta. Pulsa **Continuar**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mint_inst14.png
           :alt: Paso 14: Aviso BIOS boot

        **Paso 14:** Aviso de que falta un *área reservada de la BIOS de arranque* de 1 MB: pulsa **Continuar**. GRUB se instala igualmente y el sistema arranca.

     .. container:: paso

        .. image:: imagenes/instalaciones/mint_inst15.png
           :alt: Paso 15: Escribir los cambios

        **Paso 15:** Confirma que quieres escribir los cambios en el disco: **Continuar**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mint_inst16.png
           :alt: Paso 16: Madrid

        **Paso 16:** Zona horaria **Madrid**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mint_inst17.png
           :alt: Paso 17: Cuenta

        **Paso 17:** Crea la cuenta: nombre y nombre de usuario **tunombre**, nombre del equipo **Mint22**, contraseña **alumno** y **Solicitar contraseña para iniciar sesión**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mint_inst18.png
           :alt: Paso 18: Copiando archivos

        **Paso 18:** Empieza la instalación. Con Internet descarga los paquetes de idioma y las actualizaciones, y puede tardar cerca de una hora.

     .. container:: paso

        .. image:: imagenes/instalaciones/mint_inst19.png
           :alt: Paso 19: Reiniciar ahora

        **Paso 19:** Cuando termine, pulsa **Reiniciar ahora**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mint_inst20.png
           :alt: Paso 20: Quitar la ISO

        **Paso 20:** Quita la ISO de la unidad óptica (en VirtualBox, **Dispositivos / Unidades ópticas / Eliminar disco de la unidad virtual**) y pulsa **Intro**. Arrancará el sistema instalado con la pantalla de inicio de sesión de **tunombre**.

* Una vez instalado, abre una terminal y ejecuta:

  .. code-block:: bash

     swapon --show

  ¿Dónde está ahora el área de intercambio? Compara las tres distribuciones que llevamos: ¿cómo es la swap en Ubuntu, en Fedora y en Linux Mint? ¿Qué ventajas tiene cada forma? (ayuda: :ref:`El área de intercambio (swap) <area-de-intercambio>`)

* Cambia el fondo del escritorio y crea una carpeta llamada tu_nombre
* Abre el Analizador de uso de disco, que está en Inicio / Administración / Analizador de uso de disco, y analiza ``/``
* Sube el **pantallazo**\ :sup:`1`, en el que se vean la carpeta que has creado, un análisis de ``/`` y la salida de ``swapon --show``:

  .. image:: imagenes/instalaciones/mint_disco.png
     :width: 600

.. rubric:: Ejercicio 02

**Instalar programas utilizando el entorno gráfico**

Ve a Inicio / Administración / Gestor de software, instala **Stellarium**, ábrelo y sube el **pantallazo**\ :sup:`2`. Sin entorno gráfico se puede instalar con APT, como vimos en Ubuntu.

.. image:: imagenes/instalaciones/mint_stellarium.png
   :width: 600

**Instalar miniaplicaciones**

En Inicio / Preferencias / Miniaplicaciones del escritorio, instala al menos 4 miniaplicaciones.

Si alguna miniaplicación muestra un **error** (por ejemplo, en la temperatura), actualiza el sistema, reinicia y vuelve a comprobarlo:

.. code-block:: bash

   sudo apt update
   sudo apt upgrade

Sube el **pantallazo**\ :sup:`3`, en el que se vean las miniaplicaciones del escritorio y la carpeta con tu nombre, por ejemplo:

.. image:: imagenes/instalaciones/mint_miniaplicaciones.png
   :width: 600

.. rubric:: Ejercicio 03. Usuarios con entorno gráfico

* Abre el gestor de usuarios, que está en Inicio / Administración / Usuarios y grupos
* Crea un grupo llamado **grupoa** y otro llamado **grupob**
* Dentro del grupoa crea los usuarios **grafico_tu_nombre_01** y **grafico_tu_nombre_02**
* Dentro del grupob crea los usuarios **grafico_tu_nombre_03** y **grafico_tu_nombre_04**
* Comprueba en una terminal qué usuarios tiene cada grupo:

  .. code-block:: bash

     getent group grupoa
     getent group grupob

* Sube el **pantallazo**\ :sup:`4`, como el siguiente:

  .. image:: imagenes/instalaciones/mint_usuarios.png
     :width: 450

Cuando termines los ejercicios y los haya corregido el profesor, borra la máquina virtual para dejar espacio en el disco duro.

.. raw:: html

   </details>

.. _mx-linux:

Ejercicio: MX Linux
===================

.. image:: imagenes/instalaciones/mx_01.png

https://mxlinux.org/

MX Linux nació en 2014 de la colaboración entre dos distribuciones: **antiX**, una distribución muy ligera, y la comunidad de **MEPIS**, una distribución que se había dejado de desarrollar. Está basada en **Debian estable** (la versión actual, MX-25, se basa en Debian 13 *Trixie*), es ligera y rápida incluso en equipos antiguos, y trae sus propias herramientas de configuración, las **MX Herramientas**. Desde hace años es una de las distribuciones más visitadas en DistroWatch. Tiene ediciones con los escritorios Xfce (la principal), KDE Plasma y Fluxbox.

Una de sus particularidades es el sistema de inicio (*init*), el primer programa que arranca el núcleo y que se encarga de poner en marcha todos los demás servicios del sistema. Casi todas las distribuciones actuales usan **systemd**, pero MX se hizo conocida por seguir usando el clásico **SysVinit**. Desde MX-25 usa systemd por defecto, aunque sigue habiendo imágenes con SysVinit para quien lo prefiera.

.. raw:: html

   <details class="enunciado" id="enunciado-mx-linux"><summary>Ver el enunciado</summary>

.. rubric:: Ejercicio 01

* Desde https://mxlinux.org/download-links/ descárgate **MX-25.3** con el escritorio **Xfce** para 64 bits
* Crea una máquina virtual llamada **MV MX Linux** con 6 GB de RAM, 4 procesadores, una memoria de vídeo de 128 MB y un disco duro de 400 GB reservado dinámicamente. Deja el adaptador de red en modo **NAT**, como en Linux Mint
* Deja **desactivado EFI** (Configuración / Sistema / Placa base / [  ] Habilitar EFI), igual que en el resto de distribuciones
* Sigue los pasos en el siguiente visor (mueve la barra o usa los botones). Las particiones que vas a hacer son estas:

  ===========  ===========  ===================
  Tamaño       Formato      Usar para
  ===========  ===========  ===================
  80 GB        ext4         ``/``
  2 GB         swap         SWAP
  El resto     ext4         ``/home``
  ===========  ===========  ===================

  .. container:: visor-pasos

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst01.png
           :alt: Paso 1: Menú de arranque

        **Paso 1:** En el menú de arranque de la ISO pulsa **F2** para cambiar el idioma.

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst02.png
           :alt: Paso 2: Español

        **Paso 2:** Baja con las flechas hasta **Español** y pulsa Intro. Así el sistema live, el instalador y el teclado quedan en español.

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst03.png
           :alt: Paso 3: Arrancar el modo live

        **Paso 3:** Con el menú ya en español, deja seleccionada la primera opción y pulsa Intro (arranca con **SysVinit**; la segunda opción arranca con **systemd**). Se inicia el **modo live** con el usuario **demo**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst04.png
           :alt: Paso 4: Instalar MX Linux

        **Paso 4:** En la ventana **Bienvenido a MX** pulsa **Instalar MX Linux**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst05.png
           :alt: Paso 5: Teclado

        **Paso 5:** Comprueba que en **Distribución** pone **es,us**: el teclado en español sale solo porque elegiste Español con F2. Si no fuera así, pulsa **Cambiar la Configuración del Teclado** y pon **es Spanish** la primera. Pulsa **Siguiente**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst06.png
           :alt: Paso 6: Personaliza el diseño del disco

        **Paso 6:** Marca **Personaliza el diseño del disco**, para hacer las particiones a mano, y pulsa **Siguiente**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst07.png
           :alt: Paso 7: Primera partición

        **Paso 7:** Selecciona el disco **sda** y pulsa el botón **+**: se crea la tabla de particiones (**MBR**) y la partición **sda1**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst08.png
           :alt: Paso 8: Raíz de 80 GB

        **Paso 8:** Haz doble clic en el tamaño de **sda1** y escribe **81920** (el tamaño va en MB: 80 GB). En **Usar para** escribe o elige **/**. El formato **ext4** y la etiqueta salen solos.

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst09.png
           :alt: Paso 9: Swap de 2 GB

        **Paso 9:** Selecciona **sda1** y pulsa **+** para crear **sda2** a continuación. Pon **2048** MB y en **Usar para** elige **SWAP**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst10.png
           :alt: Paso 10: /home con el resto

        **Paso 10:** Selecciona **sda2**, pulsa **+** y crea **sda3** con el resto del disco: escribe **325630** (unos 318 GB). Cuando ya no queda espacio libre, el botón **+** se queda gris. En **Usar para** elige **/home**, deja **ext4** y pulsa **Siguiente**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst11.png
           :alt: Paso 11: Confirmación

        **Paso 11:** Revisa la lista de acciones (la tabla DOS/MBR y las tres particiones) y pulsa **Inicio**. A partir de aquí se borra el disco.

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst12.png
           :alt: Paso 12: GRUB

        **Paso 12:** La copia empieza mientras sigues contestando. Deja el gestor de arranque **GRUB** en el **MBR** del disco **sda** y pulsa **Siguiente**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst13.png
           :alt: Paso 13: Swap: archivo y zram

        **Paso 13:** El instalador ofrece crear un **archivo de intercambio** (*swap file*) o usar **zram**: son las otras dos formas de swap que vimos en Ubuntu y en Fedora. Como ya tienes una partición swap, **no marques ninguna de las dos** y pulsa **Siguiente**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst14.png
           :alt: Paso 14: Nombre del equipo

        **Paso 14:** En **Nombre del ordenador** deja **mx** y en **Dominio del ordenador** pon **tunombre.dom**. Pulsa **Siguiente**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst15.png
           :alt: Paso 15: Localización y reloj

        **Paso 15:** Comprueba que la localización es **España - español de España** y la zona horaria **Europe / Madrid**. Pulsa **Siguiente**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst16.png
           :alt: Paso 16: Usuario

        **Paso 16:** Crea el usuario **tunombre** con la contraseña **alumno** y **no** marques **Cuenta de Root (administrador)**: en MX las tareas de administración se hacen con ``sudo`` desde el usuario normal. Pulsa **Siguiente**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst17.png
           :alt: Paso 17: Instalación completada

        **Paso 17:** Mientras termina la copia se muestran consejos. Cuando salga **Instalación completada**, pulsa **Finalizar**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst18.png
           :alt: Paso 18: Apagar

        **Paso 18:** Pulsa el botón verde de arriba a la izquierda y elige **Apagar**. Al apagarse, MX expulsa la ISO de la unidad de CD virtual (compruébalo en Configuración / Almacenamiento: tiene que estar **Vacío**). Después arranca la máquina.

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst19.png
           :alt: Paso 19: GRUB del sistema instalado

        **Paso 19:** Ya arranca desde el disco: el menú de GRUB muestra **MX 25.3 Infinity**. Pulsa Intro o espera unos segundos.

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst20.png
           :alt: Paso 20: Inicio de sesión

        **Paso 20:** Entra con el usuario **tunombre** y la contraseña **alumno**.

     .. container:: paso

        .. image:: imagenes/instalaciones/mx_inst21.png
           :alt: Paso 21: Escritorio

        **Paso 21:** Se abre el escritorio Xfce con la ventana **Bienvenido a MX**, desde la que tienes acceso al manual, las MX Herramientas y las aplicaciones populares.

* Una vez instalado, cambia el fondo del escritorio y crea una carpeta con tu_nombre
* Crea un acceso directo de la Información rápida del sistema: en Inicio / MX Herramientas / Información rápida del sistema, botón derecho del ratón y **Añadir al escritorio**
* Sube el **pantallazo**\ :sup:`1`, en el que se vean la carpeta que has creado y un informe rápido del sistema:

  .. image:: imagenes/instalaciones/mx_info.png
     :width: 600

.. rubric:: Ejercicio 02

**Instalar programas**

Para instalar programas con el entorno gráfico ve a Inicio / MX Herramientas / **MX Instalador de paquetes** y, en la pestaña **Aplicaciones Populares**, instala **Kdenlive**. Con la línea de comandos se utiliza APT, igual que en Ubuntu: instala **GIMP**.

Sube el **pantallazo**\ :sup:`2`, en el que se vean los dos programas instalados y la carpeta con tu nombre en el escritorio:

.. image:: imagenes/instalaciones/mx_programas.png
   :width: 600

.. rubric:: Ejercicio 03

**Conky** es un programa que muestra en el escritorio información del sistema: la hora, el uso de la CPU, la memoria, la red, el disco… Actívalo con **Conky Toggle** y configúralo con **MX Conky** (los dos están en Inicio / MX Herramientas), donde puedes elegir el aspecto entre varios modelos. Sube el **pantallazo**\ :sup:`3`, como este:

.. image:: imagenes/instalaciones/mx_conky.png
   :width: 600

Cuando termines los ejercicios y los haya corregido el profesor, borra la máquina virtual para dejar espacio en el disco duro.

.. raw:: html

   </details>

.. _distrowatch:

Ejercicio: Distrowatch
======================

https://distrowatch.com/ es una web que recoge información de cientos de distribuciones de GNU/Linux (y de otros sistemas libres, como los BSD): en qué distribución se basa cada una, qué escritorios ofrece, qué gestor de paquetes y qué sistema de inicio usa, cada cuánto saca versiones… y publica las novedades de cada una. Es muy conocida por su **clasificación** (*Page Hit Ranking*), pero hay que tener en cuenta que cuenta las **visitas a la página de cada distribución en DistroWatch**, no los usuarios reales que la usan.

.. raw:: html

   <details class="enunciado" id="enunciado-distrowatch"><summary>Ver el enunciado</summary>

.. rubric:: Ejercicio 01

* Ve a https://distrowatch.com/ y elige una distribución de GNU/Linux que no hayamos instalado

  .. note::

     Ten cuidado con distribuciones como **Arch Linux** o **Gentoo**: se instalan casi enteras a mano desde la terminal, así que solo son recomendables si quieres un reto.

* Crea una máquina virtual con las mismas características que en el resto de distribuciones: 6 GB de RAM, 4 procesadores, una memoria de vídeo de 128 MB, un adaptador de red en modo **NAT** y un disco duro de 400 GB reservado dinámicamente. Deja EFI desactivado, salvo que la distribución lo necesite para arrancar
* Instálala y, cuando termine la instalación, iníciala y rellena la siguiente tabla con la información de DistroWatch y de tu instalación:

  ===================================================================  ======================
  Pregunta                                                             Tu distribución
  ===================================================================  ======================
  ¿En qué se basa? (Debian, Ubuntu, Fedora, Arch, independiente…)
  Gestor de paquetes (APT, dnf, zypper, pacman…)
  Escritorio que has elegido
  Sistema de inicio (systemd, SysVinit, OpenRC…)
  ¿Tiene versiones fijas, versiones LTS o es *rolling release*?
  ¿Qué swap usa? (``swapon --show``)
  ===================================================================  ======================

* Sube el **pantallazo**\ :sup:`1`, donde se vean las particiones que has hecho y la salida de ``swapon --show``

.. rubric:: Ejercicio 02

Instala un programa, con el entorno gráfico o con la línea de comandos, e indica qué gestor de paquetes has usado. Sube el **pantallazo**\ :sup:`2`, donde se vea el programa instalado.

.. rubric:: Ejercicio 03

Crea dos usuarios llamados **tunombre_01** y **tunombre_02** y sube el **pantallazo**\ :sup:`3`, donde se vean los dos usuarios.

Cuando termines los ejercicios y los haya corregido el profesor, borra la máquina virtual para dejar espacio en el disco duro.

.. raw:: html

   </details>

Vídeos de instalación
=====================

* `Ubuntu 26.04 <https://mediateca.educa.madrid.org/video/c7t44r5l635cmax9>`__
* `openSUSE Leap 16.0 <https://mediateca.educa.madrid.org/video/tacs4pwtd47zyrc7>`__ (con la Leap 16.1 cambian algunas pantallas: sigue el visor del ejercicio)

Cuestionario de instalaciones
=============================

Para repasar lo que has visto en las instalaciones, haz el :doc:`00_cuestionario_instalaciones`.

.. toctree::
   :hidden:

   00_cuestionario_instalaciones.rst

.. raw:: html

   <style>
   details.enunciado{border:1px solid #ddd;border-radius:6px;margin:0 0 1em;padding:.3em 1em}
   details.enunciado>summary>a{color:inherit;text-decoration:none}
   details.enunciado>summary>a:hover{text-decoration:underline}
   details.enunciado>summary{cursor:pointer;padding:.2em 0;color:#666}
   details.enunciado[open]>summary{border-bottom:1px solid #ddd;margin-bottom:.8em}
   </style>

.. raw:: html

   <style>
   .pasos-control { display: flex; align-items: center; gap: .6em; flex-wrap: wrap; margin: .6em 0; }
   .pasos-control input[type=range] { flex: 1; min-width: 12em; }
   .pasos-control button { padding: 3px 12px; border-radius: 5px; border: 1px solid rgba(128,128,128,.6);
                           background: transparent; color: inherit; cursor: pointer; }
   .pasos-control button:hover { background: rgba(128,128,128,.15); }
   .pasos-control span { font-weight: bold; min-width: 7em; }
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
   // el título de cada enunciado es su propio enlace: al abrirlo, la dirección del navegador apunta a él
   document.querySelectorAll('details.enunciado[id] > summary').forEach(function (s) {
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
