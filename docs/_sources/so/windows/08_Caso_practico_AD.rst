**********************************
Casos prácticos : Active Directory
**********************************

En este caso práctico vamos a montar el dominio **tunombre.local** con un controlador de dominio (**SRV-tunombre**), un cliente Windows 11 y un cliente Ubuntu. Antes de empezar repasa la teoría de :doc:`07_AD_DS`.

El caso está dividido en 8 ejercicios. Pulsa sobre un ejercicio para abrirlo; casi todos terminan con la **entrega** que tienes que subir al curso. Las imágenes de ejemplo de las entregas pueden ser de una versión anterior del caso (Windows Server 2022 y otros nombres de equipo): fíjate en lo que dice el texto de cada entrega.

.. important::

   Todos los ejercicios se hacen sobre las mismas máquinas y unos dependen de otros: cada uno dice al principio cuáles necesitas tener hechos.

Las carpetas compartidas, la instalación de programas por GPO y el resto de la administración del dominio los veremos en el :doc:`08_Caso_practico_AD_rednat`.

.. _clones-enlazados-del-dominio-tunombre-local:

**Las máquinas del caso**

Vamos a trabajar con tres clones enlazados, con el adaptador conectado a la **Red NAT** de VirtualBox (``NatNetwork``, 10.0.2.0/24). No te preocupes si ahora te parecen muchos datos: no hay que hacerlo todo de golpe, las máquinas se van creando y configurando a lo largo de los ejercicios. Esta lista es para que sepas qué vamos a montar y para consultarla cuando te haga falta:

* Clon enlazado 1 de **Windows Server 2025** llamado **SRV-tunombre** con IP 10.0.2.10/24, puerta de enlace 10.0.2.1 y DNS 8.8.8.8. La máquina de la que sale la instalas en el ejercicio 1
* Clon enlazado 2 de :ref:`Windows 11 <instalacion_windows_11>` llamado **WC1-tunombre** con IP 10.0.2.11/24, puerta de enlace 10.0.2.1 y DNS 10.0.2.10 (el servidor)
* Clon enlazado 3 de **MV Ubuntu 26.04** llamado **ubuntu01** con IP 10.0.2.20/24, puerta de enlace 10.0.2.1 y DNS 10.0.2.10 (lo usaremos en el ejercicio 6)

El servidor debe tener **IP fija**: va a ser el controlador de dominio y el DNS de la red, y los clientes lo tienen que localizar siempre en la misma dirección.

Montar el dominio tunombre.local
--------------------------------

.. raw:: html

   <details class="ejercicio" id="caso-practico-windows-server-2025"><summary>Ejercicio 1: Instalar y configurar Windows Server 2025</summary>

.. _ad_caso_ws2025:

Sigue los pasos en el siguiente visor (mueve la barra o usa los botones): del 1 al 10 se crea la máquina en VirtualBox, del 11 al 23 se instala Windows Server 2025 y del 24 al 33 se configura.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ws2025_mv01.png
         :alt: Paso 1: Nueva máquina virtual

      **Paso 1:** Descarga la ISO de Windows Server 2025. Si no tienes licencia, hay una versión de evaluación gratuita, que funciona completa durante 180 días, en https://www.microsoft.com/es-es/evalcenter/download-windows-server-2025 (las fechas de soporte están en su `página de ciclo de vida <https://learn.microsoft.com/es-es/lifecycle/products/windows-server-2025>`__). Después, en VirtualBox, pulsa **Nueva**.

   .. container:: paso

      .. image:: imagenes/ws2025_mv02.png
         :alt: Paso 2: Nombre e imagen ISO

      **Paso 2:** Escribe el nombre, **Windows Server 2025**. Despliega **ISO Image** y elige **Otro...**

   .. container:: paso

      .. image:: imagenes/ws2025_mv03.png
         :alt: Paso 3: Elegir la ISO

      **Paso 3:** Busca en **Descargas** la ISO que has bajado, selecciónala y pulsa **Abrir**.

   .. container:: paso

      .. image:: imagenes/ws2025_mv04.png
         :alt: Paso 4: Sin instalación desatendida

      **Paso 4:** Al elegir la ISO, VirtualBox marca solo **Proceed with Unattended Installation**: **desmárcalo**, porque instalaría la edición sin escritorio. Comprueba también **OS Version**: si pone *Windows Server 2022*, cámbialo a **Windows Server 2025 (64-bit)**. Pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ws2025_mv05.png
         :alt: Paso 5: Memoria, CPU y disco

      **Paso 5:** Pon **8192 MB** de memoria, **4** CPU y **100 GB** de disco, y pulsa **Siguiente**. El disco se reserva dinámicamente: el archivo empieza ocupando muy poco y crece según se usa.

   .. container:: paso

      .. image:: imagenes/ws2025_mv06.png
         :alt: Paso 6: Resumen

      **Paso 6:** Comprueba los datos en el resumen y pulsa **Terminar**.

   .. container:: paso

      .. image:: imagenes/ws2025_mv07.png
         :alt: Paso 7: Modo experto

      **Paso 7:** Para ver las redes de VirtualBox hace falta el modo experto. En la pantalla de inicio (el primer icono de la izquierda) pulsa **Preferencias**, elige **Expert** y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ws2025_mv08.png
         :alt: Paso 8: Crear la Red NAT

      **Paso 8:** Abre la herramienta **Red** (el icono recuadrado de la izquierda) y la pestaña **Redes NAT**. Si no hay ninguna, pulsa **Crear**: aparece ``NatNetwork``, con la red 10.0.2.0/24. Si ya la tienes, no crees otra.

   .. container:: paso

      .. image:: imagenes/ws2025_mv09.png
         :alt: Paso 9: Conectar el adaptador a la Red NAT

      **Paso 9:** Vuelve a la máquina, pulsa **Configuración** y entra en **Red**. En **Conectar a** elige **Red NAT**, comprueba que el nombre es **NatNetwork** y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ws2025_mv10.png
         :alt: Paso 10: Iniciar la máquina

      **Paso 10:** Repasa los datos: 8192 MB, 4 procesadores, 128 MB de memoria de vídeo (es lo que viene puesto), disco de 100 GB, la ISO en la unidad óptica y **Red NAT**. Pulsa **Iniciar**.

   .. container:: paso

      .. image:: imagenes/ws2025_inst01.png
         :alt: Paso 11: Idioma

      **Paso 11:** La máquina arranca desde la ISO y empieza la instalación. Deja **Español (España, internacional)** en el idioma y en el formato de hora y moneda, y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ws2025_inst02.png
         :alt: Paso 12: Teclado

      **Paso 12:** Comprueba que el teclado es **Español** y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ws2025_inst03.png
         :alt: Paso 13: Instalar Windows Server

      **Paso 13:** Elige **Instalar Windows Server**, marca **Acepto que se elimine todo** (el disco de la máquina virtual está vacío, así que no se pierde nada) y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ws2025_inst04.png
         :alt: Paso 14: Edición con experiencia de escritorio

      **Paso 14:** Elige **Windows Server 2025 Standard Evaluation (experiencia de escritorio)** y pulsa **Siguiente**. Cuidado: la que sale marcada es la primera, **Server Core**, que no tiene entorno gráfico, y después de instalar ya no se puede cambiar.

      * **Server Core** o **experiencia de escritorio:** Server Core ocupa menos disco, se reinicia menos y tiene menos superficie expuesta a ataques; la experiencia de escritorio añade la interfaz gráfica y las herramientas de administración gráficas, que son las que usamos en este caso.
      * **Standard** o **Datacenter:** la licencia Standard da derecho a ejecutar como máximo dos máquinas virtuales, así que es para entornos poco virtualizados; Datacenter permite un número ilimitado y añade más funciones de alta disponibilidad.

   .. container:: paso

      .. image:: imagenes/ws2025_inst05.png
         :alt: Paso 15: Términos de licencia

      **Paso 15:** Lee los términos de licencia y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ws2025_inst06.png
         :alt: Paso 16: Disco

      **Paso 16:** Selecciona **Disco 0 Espacio sin asignar**, de 100 GB, y pulsa **Siguiente**. No hace falta crear particiones: las crea el instalador.

   .. container:: paso

      .. image:: imagenes/ws2025_inst07.png
         :alt: Paso 17: Listo para instalar

      **Paso 17:** Comprueba en el resumen que pone **experiencia de escritorio** y pulsa **Instalar**. Si no lo pone, vuelve con **Atrás** y elige bien la edición.

   .. container:: paso

      .. image:: imagenes/ws2025_inst08.png
         :alt: Paso 18: Instalación en marcha

      **Paso 18:** Espera a que termine. La máquina se reinicia sola varias veces: si vuelve a salir el mensaje para arrancar desde el CD o DVD, **no pulses ninguna tecla**, o empezará otra vez la instalación.

   .. container:: paso

      .. image:: imagenes/ws2025_inst09.png
         :alt: Paso 19: Contraseña del Administrador

      **Paso 19:** Escribe dos veces la contraseña del **Administrador**, ``@lumn0``, y pulsa **Finalizar**. Con el icono del ojo puedes comprobar que la has escrito bien.

   .. container:: paso

      .. image:: imagenes/ws2025_inst10.png
         :alt: Paso 20: Pantalla de bloqueo

      **Paso 20:** Para desbloquear, el servidor pide **Ctrl+Alt+Supr**. En la máquina virtual usa el menú **Entrada/Teclado/Insertar Ctrl-Alt-Supr** de VirtualBox, o **Ctrl derecho+Supr**: si pulsas Ctrl+Alt+Supr, lo recibe también tu equipo.

   .. container:: paso

      .. image:: imagenes/ws2025_inst11.png
         :alt: Paso 21: Iniciar sesión

      **Paso 21:** Escribe la contraseña ``@lumn0`` y pulsa Intro.

   .. container:: paso

      .. image:: imagenes/ws2025_inst12.png
         :alt: Paso 22: Datos de diagnóstico

      **Paso 22:** En **Enviar datos de diagnóstico a Microsoft**, baja en la lista, elige **Solo obligatorios** y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ws2025_inst13.png
         :alt: Paso 23: Administrador del servidor

      **Paso 23:** Al iniciar sesión se abre solo el **Administrador del servidor**. En el aviso de Windows Admin Center, marca **No volver a mostrar este mensaje** y ciérralo. Ya tienes Windows Server 2025 instalado.

   .. container:: paso

      .. image:: imagenes/ws2025_cfg01.png
         :alt: Paso 24: Servidor local

      **Paso 24:** En el **Administrador del servidor**, entra en **Servidor local**. Aquí se ve y se cambia casi todo lo que vamos a configurar. En **Ethernet** pone que la IP la asigna un **DHCP**: pulsa en ese enlace para ponerle una fija.

   .. container:: paso

      .. image:: imagenes/ws2025_cfg02.png
         :alt: Paso 25: Propiedades de IPv4

      **Paso 25:** Botón derecho del ratón sobre **Ethernet**/**Propiedades**. Selecciona **Protocolo de Internet versión 4 (TCP/IPv4)** y pulsa **Propiedades**.

   .. container:: paso

      .. image:: imagenes/ws2025_cfg03.png
         :alt: Paso 26: IP fija

      **Paso 26:** Marca **Usar la siguiente dirección IP** y escribe la **IP** 10.0.2.10, la **máscara** 255.255.255.0, la **puerta de enlace** 10.0.2.1 y el **DNS** 8.8.8.8. Cuidado con la máscara: Windows la rellena sola con 255.0.0.0 y hay que cambiarla. Pulsa **Aceptar** en las dos ventanas.

      En una Red NAT la puerta de enlace es la 10.0.2.1, no la 10.0.2.2 del modo NAT, y las máquinas conectadas a ella se ven entre sí, así que los clientes del dominio podrán llegar al servidor.

   .. container:: paso

      .. image:: imagenes/ws2025_cfg04.png
         :alt: Paso 27: Cambiar el nombre

      **Paso 27:** El instalador le ha puesto al servidor un nombre aleatorio (WIN-...). En **Servidor local**, pulsa sobre el **Nombre de equipo** y luego en **Cambiar...**

   .. container:: paso

      .. image:: imagenes/ws2025_cfg05.png
         :alt: Paso 28: SRV-tunombre

      **Paso 28:** Escribe **SRV-tunombre** (con tu nombre) y pulsa **Aceptar**. Deja el grupo de trabajo **WORKGROUP**: el dominio todavía no existe. El nombre se pone ahora porque cambiarlo cuando ya es controlador de dominio es más delicado. No puede pasar de 15 caracteres.

   .. container:: paso

      .. image:: imagenes/ws2025_cfg06.png
         :alt: Paso 29: Reiniciar

      **Paso 29:** Acepta el aviso, pulsa **Cerrar** y después **Reiniciar ahora**. Vuelve a entrar como **Administrador**.

   .. container:: paso

      .. image:: imagenes/ws2025_cfg07.png
         :alt: Paso 30: Zona horaria

      **Paso 30:** En **Servidor local**, mueve la barra de las propiedades a la derecha y comprueba que la **Zona horaria** es la de **Madrid** (UTC+01:00). Si no lo es, pulsa en ella y cámbiala: en un dominio, los equipos con la hora mal no pueden iniciar sesión.

   .. container:: paso

      .. image:: imagenes/ws2025_cfg08.png
         :alt: Paso 31: Abrir el firewall

      **Paso 31:** El firewall no deja que otros equipos hagan ``ping`` al servidor, y nos hará falta para comprobar la red. Abre **Herramientas/Windows Defender Firewall con seguridad avanzada**.

   .. container:: paso

      .. image:: imagenes/ws2025_cfg09.png
         :alt: Paso 32: Habilitar el ping

      **Paso 32:** En **Reglas de entrada**, busca **Archivos e impresoras compartidos (petición eco: ICMPv4 de entrada)** y, con el botón derecho del ratón, elige **Habilitar regla**. Tiene que quedar con la marca verde.

   .. container:: paso

      .. image:: imagenes/ws2025_cfg10.png
         :alt: Paso 33: Comprobación

      **Paso 33:** Abre **Herramientas/Windows PowerShell** y comprueba el nombre, la edición, la red, la regla del ping y la salida a internet. Este es el pantallazo¹ de la entrega.

      .. code-block:: powershell

         hostname
         (Get-CimInstance Win32_OperatingSystem).Caption
         ipconfig
         Get-NetFirewallRule -DisplayName "*eco: ICMPv4 de entrada*" | ft DisplayName, Enabled
         ping -n 2 www.google.com

Apaga la máquina cuando termines: es la plantilla de la que sale el clon **SRV-tunombre**. Haz ahora ese clon enlazado; los de los clientes los crearás en sus ejercicios.

.. raw:: html

   <details class="entrega" id="entrega-windows-server-2025"><summary>Entrega: Ejercicio 1: Windows Server 2025</summary>

Sube el **pantallazo**\ :sup:`1` con los comandos del paso 33 y su salida, como este:

.. image:: imagenes/ws2025_cfg10.png
   :scale: 50%

Tiene que verse:

* El nombre del servidor, **SRV-tunombre**, y la edición **Windows Server 2025 Standard Evaluation**.
* La IP **10.0.2.10**, la máscara **255.255.255.0** y la puerta de enlace **10.0.2.1**.
* La regla **ICMPv4 de entrada** con **Enabled** en **True**.
* La respuesta del ``ping`` a www.google.com.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="instalacion-de-active-directory-y-creacion-del-dominio"><summary>Ejercicio 2: Instalación de Active Directory y creación del dominio</summary>

**Necesitas tener hecho:** el ejercicio 1, con el clon enlazado **SRV-tunombre** ya creado.

Puedes ver la instalación de Active Directory y la creación del dominio en el siguiente `vídeo <https://mediateca.educa.madrid.org/video/wwsk6ic84fyqa2iz>`__

Sigue los pasos en el siguiente visor (mueve la barra o usa los botones):

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_rol_paso1.png
         :alt: Paso 1: Administrador del servidor: Agregar roles y características

      **Paso 1:** En **SRV-tunombre**, en el **Panel** del **Administrador del servidor**, pulsa **Agregar roles y características**. Si sale el aviso de que está *recopilando datos del inventario*, acéptalo, pulsa **Actualizar** (la flecha circular de arriba) y vuelve a intentarlo.

   .. container:: paso

      .. image:: imagenes/ad_rol_paso2.png
         :alt: Paso 2: Antes de comenzar: Siguiente

      **Paso 2:** En **Antes de comenzar**, pulsa **Siguiente**. Arriba a la derecha se ve el servidor de destino: **SRV-tunombre**.

   .. container:: paso

      .. image:: imagenes/ad_rol_paso3.png
         :alt: Paso 3: Tipo de instalación basada en características o en roles

      **Paso 3:** En **Tipo de instalación**, deja marcada **Instalación basada en características o en roles** y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_rol_paso4.png
         :alt: Paso 4: Selección de servidor: SRV-tunombre

      **Paso 4:** En **Selección de servidor**, deja marcado **Seleccionar un servidor del grupo de servidores**, escoge **SRV-tunombre** (10.0.2.10) y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_rol_paso5.png
         :alt: Paso 5: Roles de servidor: Servicios de dominio de Active Directory

      **Paso 5:** En **Roles de servidor**, marca la casilla **Servicios de dominio de Active Directory**.

   .. container:: paso

      .. image:: imagenes/ad_rol_paso6.png
         :alt: Paso 6: Agregar las características requeridas

      **Paso 6:** Se abre una ventana con las herramientas que necesita el rol (administración de directivas de grupo, módulo de Active Directory para PowerShell…). Deja marcado **Incluir herramientas de administración** y pulsa **Agregar características**.

   .. container:: paso

      .. image:: imagenes/ad_rol_paso7.png
         :alt: Paso 7: Casilla de Servicios de dominio de Active Directory marcada

      **Paso 7:** La casilla queda marcada y en la izquierda aparece un paso nuevo, **AD DS**. Pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_rol_paso8.png
         :alt: Paso 8: Características

      **Paso 8:** En **Características** no hay que marcar nada más: las que necesita el rol ya se han añadido. Pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_rol_paso9.png
         :alt: Paso 9: AD DS

      **Paso 9:** La página **AD DS** solo informa: recomienda tener al menos dos controladores de dominio y avisa de que hace falta un servidor DNS (lo instalaremos al promover el servidor). Pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_rol_paso10.png
         :alt: Paso 10: Confirmación: Instalar

      **Paso 10:** En **Confirmación** se ve la lista de lo que se va a instalar. No hace falta marcar *Reiniciar automáticamente*: pulsa **Instalar**.

   .. container:: paso

      .. image:: imagenes/ad_rol_paso11.png
         :alt: Paso 11: Resultados: Promover este servidor a controlador de dominio

      **Paso 11:** La instalación tarda unos minutos. Cuando termina pone *Instalación correcta* y aparece el enlace **Promover este servidor a controlador de dominio**: púlsalo. Si cierras esta ventana, el enlace sigue en la banderita amarilla (notificaciones) del Administrador del servidor.

   .. container:: paso

      .. image:: imagenes/ad_dom_paso1.png
         :alt: Paso 12: Configuración de implementación: Agregar un nuevo bosque

      **Paso 12:** En **Configuración de implementación**, marca **Agregar un nuevo bosque**, escribe el **Nombre de dominio raíz** ``tunombre.local`` y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_dom_paso2.png
         :alt: Paso 13: Opciones del controlador de dominio: DNS, GC y DSRM

      **Paso 13:** En **Opciones del controlador de dominio** deja los niveles funcionales en **Windows Server 2025** y marcados **Servidor de Sistema de nombres de dominio (DNS)** y **Catálogo global (GC)**. Escribe dos veces la contraseña DSRM [#DSRM]_ ``@lumn0`` y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_dom_paso3.png
         :alt: Paso 14: Opciones de DNS: aviso de la delegación

      **Paso 14:** En **Opciones de DNS** sale el aviso amarillo *No se puede crear una delegación para este servidor DNS…*. Es normal (mira la nota de abajo). Deja sin marcar **Crear delegación DNS** y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_dom_paso4.png
         :alt: Paso 15: Opciones adicionales: nombre NetBIOS

      **Paso 15:** En **Opciones adicionales** comprueba que el nombre NetBIOS [#NetBIOS]_ es **TUNOMBRE** y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_dom_paso5.png
         :alt: Paso 16: Rutas de acceso

      **Paso 16:** En **Rutas de acceso** se ve dónde se guardan la base de datos de AD (``C:\WINDOWS\NTDS``) y la carpeta **SYSVOL**. Déjalas como están y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_dom_paso6.png
         :alt: Paso 17: Revisar opciones

      **Paso 17:** En **Revisar opciones** se resume lo elegido: nuevo bosque **tunombre.local**, NetBIOS **TUNOMBRE**, catálogo global y servidor DNS. Pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_dom_paso7.png
         :alt: Paso 18: Comprobación de requisitos previos: Instalar

      **Paso 18:** En **Comprobación de requisitos previos** tiene que salir la marca verde *Todas las comprobaciones de requisitos previos se realizaron correctamente*. Pulsa **Instalar**.

   .. container:: paso

      .. image:: imagenes/ad_dom_paso8.png
         :alt: Paso 19: Instalación

      **Paso 19:** Empieza la instalación (DNS, base de datos de AD…). Al terminar, **el servidor se reinicia solo**.

   .. container:: paso

      .. image:: imagenes/ad_dom_paso9.png
         :alt: Paso 20: Inicio de sesión TUNOMBRE\Administrador

      **Paso 20:** Tras el reinicio, al pulsar Ctrl+Alt+Supr ya aparece **TUNOMBRE\\Administrador**: el servidor es el controlador del dominio. Entra con la contraseña de siempre (``@lumn0``).

.. note::

   En **Opciones de DNS** y en **Comprobación de requisitos previos** aparece la advertencia "No se puede crear una delegación para este servidor DNS…". Es normal: tunombre.local es un bosque nuevo y no hay ninguna zona superior (de la que seamos dueños) en la que delegar. Deja sin marcar **Crear delegación DNS** y continúa. Otra advertencia habitual es la de los algoritmos criptográficos compatibles con Windows NT 4.0; también es normal.

Cuando se reinicie, comprueba que el servidor es el DNS del dominio. Sigue los pasos en el siguiente visor:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_dns_red1.png
         :alt: Paso 1: Conexiones de red: Propiedades

      **Paso 1:** Abre las conexiones de red (Win+R → ``ncpa.cpl``), clic con el botón derecho del ratón sobre **Ethernet** → **Propiedades**. Debajo del nombre ya pone el dominio, **tunombre.local**.

   .. container:: paso

      .. image:: imagenes/ad_dns_red2.png
         :alt: Paso 2: DNS 127.0.0.1

      **Paso 2:** Doble clic en **Protocolo de Internet versión 4 (TCP/IPv4)**: el **Servidor DNS preferido** es ahora **127.0.0.1**, el propio servidor. Lo ha cambiado el asistente al promoverlo: el servidor es el DNS del dominio. Pulsa **Cancelar**.

   .. container:: paso

      .. image:: imagenes/ad_dns_paso1.png
         :alt: Paso 3: Herramientas: DNS

      **Paso 3:** En el **Administrador del servidor**, abre **Herramientas** y pulsa **DNS**. (También se abre con Win+R → ``dnsmgmt.msc``).

   .. container:: paso

      .. image:: imagenes/ad_dns_reen1.png
         :alt: Paso 4: Propiedades del servidor DNS

      **Paso 4:** El servidor DNS resuelve él mismo los nombres de internet. Si no los resolviera (por ejemplo, ``ping www.google.es`` no encuentra el nombre), dale un reenviador: clic con el botón derecho del ratón sobre **SRV-TUNOMBRE** → **Propiedades**.

   .. container:: paso

      .. image:: imagenes/ad_dns_reen2.png
         :alt: Paso 5: Reenviadores

      **Paso 5:** En la pestaña **Reenviadores** están los servidores DNS a los que pregunta lo que no sabe resolver. Pulsa **Editar...**.

   .. container:: paso

      .. image:: imagenes/ad_dns_reen3.png
         :alt: Paso 6: Editar reenviadores: 8.8.8.8

      **Paso 6:** Haz clic en *<Haga clic aquí para agregar una dirección IP o un nombre DNS>*, escribe **8.8.8.8** y pulsa Intro: aparece validado (**dns.google**). Pulsa **Aceptar** dos veces.

   .. container:: paso

      .. image:: imagenes/ad_dns_paso2.png
         :alt: Paso 7: Zona tunombre.local

      **Paso 7:** Despliega **SRV-TUNOMBRE/Zonas de búsqueda directa** y pulsa en **tunombre.local**: el asistente la ha creado integrada en Active Directory, con las carpetas **_msdcs**, **_sites**, **_tcp** y **_udp**, donde están los registros SRV con los que los clientes encuentran al controlador de dominio, y los registros del servidor (**srv-tunombre**, 10.0.2.10).

   .. container:: paso

      .. image:: imagenes/ad_dns_paso3.png
         :alt: Paso 8: Propiedades de la zona

      **Paso 8:** Clic con el botón derecho del ratón sobre la zona **tunombre.local** (no sobre las carpetas que tiene dentro) → **Propiedades**.

   .. container:: paso

      .. image:: imagenes/AD_entrega_dns_1.png
         :alt: Paso 9: General: Solo con seguridad

      **Paso 9:** En la pestaña **General**: **Tipo** *Integrado en Active Directory* y **Actualizaciones dinámicas** en **Solo con seguridad**, que es lo que deja el asistente. Las actualizaciones dinámicas permiten que los equipos del dominio registren solos su nombre en el DNS (lo verás al unir WC1-tunombre); *solo con seguridad* impide que lo haga un equipo que no sea del dominio. Este es el pantallazo¹ de la entrega.

.. raw:: html

   <details class="entrega" id="entrega-ad-y-dns"><summary>Entrega: Ejercicio 2: AD y DNS</summary>

Sube el **pantallazo**\ :sup:`1` con las propiedades de la zona tunombre.local, como el del paso 9 del visor del DNS.

Tiene que verse:

* La zona **tunombre.local** con sus carpetas _msdcs, _sites, _tcp y _udp.
* **Tipo**: Integrado en Active Directory.
* **Actualizaciones dinámicas**: Solo con seguridad.

Sube el **pantallazo**\ :sup:`2` con la salida del comando ``sconfig``, como este:

.. image:: imagenes/AD_entrega_dns_2.png

Tiene que verse el dominio **tunombre.local** y el nombre de equipo **SRV-TUNOMBRE**.

.. raw:: html

   </details>

.. raw:: html

   </details>

Usuarios y equipos de tunombre.local
------------------------------------

.. raw:: html

   <details class="ejercicio" id="unidades-organizativas-usuarios-y-grupos"><summary>Ejercicio 3: Unidades organizativas, usuarios y grupos</summary>

**Necesitas tener hechos:** los ejercicios 1 y 2.

Puedes ver cómo se crean las unidades organizativas, los usuarios y los grupos en el siguiente `vídeo <https://mediateca.educa.madrid.org/video/ouk6j8emy9zoq1x9>`__

La estructura lógica de Windows Server se basa en la utilización de dominios y unidades organizativas. En un dominio se puede crear una jerarquía de unidades organizativas, las cuales pueden contener usuarios, grupos, equipos, impresoras y carpetas compartidas, además de otras unidades organizativas.

Dentro del dominio **tunombre.local** crea las unidades organizativas **Usuarios** y **Grupos**, y dentro de la UO Grupos, los grupos de seguridad de ámbito global **A** y **B**.

Dentro de la UO Usuarios, crea los usuarios siguientes. En todos, desmarca **El usuario debe cambiar la contraseña en el siguiente inicio de sesión** y marca **La contraseña nunca expira**.

* Miembros del grupo **A**:

  * **tunombreA1**: apellidos tuapellidoA1, contraseña @lumn0A1, nombre de inicio de sesión tunombreA1@tunombre.local
  * **tunombreA2**: apellidos tuapellidoA2, contraseña @lumn0A2, nombre de inicio de sesión tunombreA2@tunombre.local

* Miembros del grupo **B**:

  * **tunombreB1**: apellidos tuapellidoB1, contraseña @lumn0B1, nombre de inicio de sesión tunombreB1@tunombre.local
  * **tunombreB2**: apellidos tuapellidoB2, contraseña @lumn0B2, nombre de inicio de sesión tunombreB2@tunombre.local

Sigue los pasos en el siguiente visor:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_uo_paso1.png
         :alt: Paso 1: Herramientas: Usuarios y equipos de Active Directory

      **Paso 1:** En el **Administrador del servidor**, abre **Herramientas → Usuarios y equipos de Active Directory** (o Win+R → ``dsa.msc``).

   .. container:: paso

      .. image:: imagenes/ad_uo_paso2.png
         :alt: Paso 2: Nuevo: Unidad organizativa

      **Paso 2:** Clic con el botón derecho del ratón sobre **tunombre.local** → **Nuevo** → **Unidad organizativa**.

   .. container:: paso

      .. image:: imagenes/ad_uo_paso3.png
         :alt: Paso 3: Nombre de la UO: Usuarios

      **Paso 3:** Escribe el nombre **Usuarios** y pulsa **Aceptar**. Deja marcado *Proteger contenedor contra eliminación accidental*. Repite lo mismo para crear la UO **Grupos**.

   .. container:: paso

      .. image:: imagenes/ad_uo_paso4.png
         :alt: Paso 4: Nuevo: Grupo

      **Paso 4:** Clic con el botón derecho del ratón sobre la UO **Grupos** → **Nuevo** → **Grupo**.

   .. container:: paso

      .. image:: imagenes/ad_uo_paso5.png
         :alt: Paso 5: Grupo A: Global y Seguridad

      **Paso 5:** Escribe el nombre **A**; deja **Ámbito de grupo: Global** y **Tipo de grupo: Seguridad** y pulsa **Aceptar**. Repite lo mismo para el grupo **B**.

   .. container:: paso

      .. image:: imagenes/ad_uo_paso6.png
         :alt: Paso 6: Nuevo: Usuario

      **Paso 6:** Clic con el botón derecho del ratón sobre la UO **Usuarios** → **Nuevo** → **Usuario**.

   .. container:: paso

      .. image:: imagenes/ad_uo_paso7.png
         :alt: Paso 7: Datos del usuario

      **Paso 7:** Rellena **Nombre de pila** (tunombreA1) y **Apellidos** (tuapellidoA1): el **Nombre completo** se rellena solo. En **Nombre de inicio de sesión de usuario** escribe tunombreA1 (queda tunombreA1@tunombre.local). Pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_uo_paso8.png
         :alt: Paso 8: Contraseña

      **Paso 8:** Escribe dos veces la contraseña ``@lumn0A1``. Desmarca **El usuario debe cambiar la contraseña en el siguiente inicio de sesión** y marca **La contraseña nunca expira**. Pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_uo_paso9.png
         :alt: Paso 9: Resumen: Finalizar

      **Paso 9:** Revisa el resumen y pulsa **Finalizar**.

   .. container:: paso

      .. image:: imagenes/ad_uo_paso10.png
         :alt: Paso 10: Agregar a un grupo

      **Paso 10:** Para meterlo en el grupo A: clic con el botón derecho del ratón sobre el usuario → **Agregar a un grupo…**.

   .. container:: paso

      .. image:: imagenes/ad_uo_paso11.png
         :alt: Paso 11: Nombres múltiples encontrados

      **Paso 11:** Escribe **A** y pulsa **Comprobar nombres**. Como hay muchos grupos que empiezan por A, sale **Nombres múltiples encontrados**: elige el **A** de la carpeta *tunombre.local/Grupos* y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_uo_paso12.png
         :alt: Paso 12: Nombre comprobado

      **Paso 12:** El nombre aparece subrayado: está comprobado. Pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_uo_paso13.png
         :alt: Paso 13: Operación completada

      **Paso 13:** *Se ha completado con éxito la operación Agregar a grupo*. Pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_uo_paso14.png
         :alt: Paso 14: Los cuatro usuarios

      **Paso 14:** Repite los pasos 6 a 13 con tunombreA2, tunombreB1 y tunombreB2 (con sus contraseñas). Al final, en la UO **Usuarios** están los cuatro. Este es el pantallazo¹ de la entrega.

   .. container:: paso

      .. image:: imagenes/ad_uo_paso15.png
         :alt: Paso 15: Otra forma: Propiedades del grupo, Miembros, Agregar

      **Paso 15:** Otra forma de meter usuarios en un grupo: doble clic sobre el grupo → pestaña **Miembros** → **Agregar…**.

   .. container:: paso

      .. image:: imagenes/ad_uo_paso16.png
         :alt: Paso 16: Comprobar nombres

      **Paso 16:** Escribe el nombre del usuario (por ejemplo tunombreA2; si son varios, sepáralos con ``;``), pulsa **Comprobar nombres** y después **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_uo_paso17.png
         :alt: Paso 17: Miembros del grupo A

      **Paso 17:** En la pestaña **Miembros** del grupo **A** aparecen tunombreA1 y tunombreA2. Este es el pantallazo² de la entrega.

.. raw:: html

   <details class="entrega" id="entrega-uo-usuarios-y-grupos"><summary>Entrega: Ejercicio 3: UO, usuarios y grupos</summary>

Sube el **pantallazo**\ :sup:`1` con los usuarios de la UO Usuarios, como el del paso 14 del visor.

Tiene que verse el dominio **tunombre.local**, las UO **Usuarios** y **Grupos**, y dentro de Usuarios los cuatro usuarios con tu nombre y tu apellido.

Sube el **pantallazo**\ :sup:`2` con los miembros del grupo A, como el del paso 17 del visor.

Tiene que verse la UO **Grupos** con los grupos **A** y **B**, y en las propiedades de A, pestaña **Miembros**, los usuarios tunombreA1 y tunombreA2.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="unir-un-equipo-al-dominio"><summary>Ejercicio 4: Unir un equipo al dominio</summary>

.. _ad_caso_unir_equipo:

**Necesitas tener hechos:** los ejercicios 1 al 3.

Puedes ver cómo se une un equipo al dominio en el siguiente `vídeo <https://mediateca.educa.madrid.org/video/trzsz9sxr4xexhh4>`__

Vamos a unir **WC1-tunombre** al dominio tunombre.local. Si todavía no lo tienes, crea el clon enlazado de :ref:`Windows 11 <instalacion_windows_11>`, conectado a la **Red NAT**. Antes de unirlo, ponle el nombre **WC1-tunombre** y comprueba que tiene la IP 10.0.2.11, la puerta de enlace 10.0.2.1 y, como servidor DNS, la IP de **SRV-tunombre** (10.0.2.10): es el requisito imprescindible, porque el cliente localiza el controlador de dominio preguntando a ese DNS.

Sigue los pasos en el siguiente visor:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_unir_paso1.png
         :alt: Paso 1: Configuración, Sistema, Información: Dominio o grupo de trabajo

      **Paso 1:** En **WC1-tunombre**, abre **Configuración/Sistema/Información** (también con botón derecho del ratón en Inicio → **Sistema**). Baja hasta **Vínculos relacionados** y pulsa el enlace **Dominio o grupo de trabajo** (no el botón *Cambiar el nombre de este equipo*, que solo cambia el nombre).

   .. container:: paso

      .. image:: imagenes/ad_unir_paso2.png
         :alt: Paso 2: Propiedades del sistema: Cambiar

      **Paso 2:** Se abre **Propiedades del sistema**, pestaña **Nombre de equipo**: el equipo ya se llama **WC1-tunombre** y está en el grupo de trabajo WORKGROUP. Pulsa **Cambiar...**.

   .. container:: paso

      .. image:: imagenes/ad_unir_paso3.png
         :alt: Paso 3: Miembro del Dominio tunombre.local

      **Paso 3:** En **Miembro del**, marca **Dominio**, escribe **tunombre.local** y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_unir_paso4.png
         :alt: Paso 4: Credenciales

      **Paso 4:** Pide una cuenta con permiso para unir equipos al dominio: escribe **Administrador** y su contraseña (``@lumn0``) y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_unir_paso5.png
         :alt: Paso 5: Se unió correctamente

      **Paso 5:** Sale *Se unió correctamente al dominio tunombre.local*. Pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_unir_paso6.png
         :alt: Paso 6: Debe reiniciar

      **Paso 6:** Avisa de que hay que reiniciar. Pulsa **Aceptar** y cierra **Propiedades del sistema**.

   .. container:: paso

      .. image:: imagenes/ad_unir_paso7.png
         :alt: Paso 7: Reiniciar ahora

      **Paso 7:** Pulsa **Reiniciar ahora**.

   .. container:: paso

      .. image:: imagenes/ad_unir_paso8.png
         :alt: Paso 8: Otro usuario

      **Paso 8:** Tras el reinicio, en la pantalla de inicio de sesión pulsa **Otro usuario**: debajo pone *Iniciar sesión en TUNOMBRE*. Entra con **tunombreA1@tunombre.local** (también vale **TUNOMBRE\\tunombreA1**) y su contraseña ``@lumn0A1``.

   .. container:: paso

      .. image:: imagenes/ad_unir_paso9.png
         :alt: Paso 9: Sesión de tunombreA1

      **Paso 9:** La primera vez tarda un poco (crea el perfil). En el menú Inicio se ve que estás dentro con **tunombreA1 tuapellidoA1**, un usuario del dominio.

   .. container:: paso

      .. image:: imagenes/ad_unir_paso10.png
         :alt: Paso 10: Computers en el servidor

      **Paso 10:** En **SRV-tunombre**, abre **Administrador del servidor/Herramientas/Usuarios y equipos de Active Directory**, despliega **tunombre.local** y pulsa **Computers**: ahí está el equipo **WC1-TUNOMBRE**, ya dentro del dominio.

   .. container:: paso

      .. image:: imagenes/ad_unir_comprobar.png
         :alt: Paso 11: Registro DNS de WC1-tunombre

      **Paso 11:** Al unirse al dominio, el cliente ha registrado su nombre en el DNS él mismo (actualización dinámica segura): en **Administrador del servidor/Herramientas/DNS**, en la zona **tunombre.local** (F5 para actualizar), aparece el registro **WC1-tunombre** con la IP 10.0.2.11. Compruébalo desde PowerShell en el servidor. Este es el pantallazo¹ de la entrega.

      .. code-block:: powershell

         nslookup wc1-tunombre
         Resolve-DnsName wc1-tunombre.tunombre.local

.. raw:: html

   <details class="entrega" id="entrega-unir-equipo-al-dominio"><summary>Entrega: Ejercicio 4: Unir equipo al dominio</summary>

Sube el **pantallazo**\ :sup:`1` del servidor, como el del paso 11.

Tiene que verse:

* La salida de ``nslookup wc1-tunombre`` y de ``Resolve-DnsName wc1-tunombre.tunombre.local`` con la IP 10.0.2.11.
* En *Usuarios y equipos de Active Directory*, el equipo **WC1-TUNOMBRE** dentro de **Computers**.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="quitar-el-equipo-del-dominio"><summary>Ejercicio 5: Quitar el equipo del dominio</summary>

**Necesitas tener hechos:** los ejercicios 1 al 4.

Puedes ver cómo se saca un equipo del dominio y se vuelve a meter en el siguiente `vídeo <https://mediateca.educa.madrid.org/video/k1eqdns24fe4d8s3>`__

Puedes hacerlo con un usuario del dominio, como en el visor (Windows te pedirá las credenciales de un administrador), o entrando directamente con la cuenta local **WC1-tunombre\\tunombre**: en la pantalla de inicio de sesión elige "Otro usuario". El nombre del equipo delante de la barra indica que es una cuenta local del equipo y no del dominio (también vale **.\\tunombre**).

Sigue los pasos en el siguiente visor:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_quitar_paso1.png
         :alt: Paso 1: Dominio o grupo de trabajo

      **Paso 1:** En **WC1-tunombre**, con la sesión de **tunombreA1**, abre **Configuración/Sistema/Información** y pulsa **Dominio o grupo de trabajo**. Arriba a la izquierda se ve que estás con un usuario del dominio.

   .. container:: paso

      .. image:: imagenes/ad_quitar_paso2.png
         :alt: Paso 2: UAC: credenciales de un administrador

      **Paso 2:** Como tunombreA1 no es administrador, sale el **Control de cuentas de usuario**: escribe **Administrador** y ``@lumn0`` (debajo pone *Dominio: TUNOMBRE*, así que es el administrador del dominio) y pulsa **Sí**.

   .. container:: paso

      .. image:: imagenes/ad_quitar_paso3.png
         :alt: Paso 3: Cambiar

      **Paso 3:** En **Propiedades del sistema** se ve que el equipo está en el dominio **tunombre.local**. Pulsa **Cambiar...**.

   .. container:: paso

      .. image:: imagenes/ad_quitar_paso4.png
         :alt: Paso 4: Grupo de trabajo WORKGROUP

      **Paso 4:** En **Miembro del**, marca **Grupo de trabajo**, escribe **WORKGROUP** y pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_quitar_paso5.png
         :alt: Paso 5: Aviso: cuenta de administrador local

      **Paso 5:** Avisa de que, fuera del dominio, para entrar en el equipo hará falta la contraseña del **administrador local** (tunombre). Pulsa **Aceptar**.

   .. container:: paso

      .. image:: imagenes/ad_quitar_paso6.png
         :alt: Paso 6: Se unió al grupo de trabajo

      **Paso 6:** *Se unió correctamente al grupo de trabajo WORKGROUP*. Esta vez no ha pedido las credenciales del dominio porque ya las diste en el UAC. Pulsa **Aceptar**, **Cerrar** y **Reiniciar ahora**.

   .. container:: paso

      .. image:: imagenes/ad_quitar_paso7.png
         :alt: Paso 7: Servidor: eliminar la cuenta del equipo

      **Paso 7:** En **SRV-tunombre**, en **Usuarios y equipos de Active Directory/Computers**, la cuenta **WC1-TUNOMBRE** sigue ahí, pero **deshabilitada** (por eso el menú ofrece *Habilitar cuenta*). Clic con el botón derecho del ratón → **Eliminar**.

   .. container:: paso

      .. image:: imagenes/ad_quitar_eliminar_confirmar.png
         :alt: Paso 8: Confirmar la eliminación

      **Paso 8:** Pregunta si quieres eliminar el equipo **WC1-TUNOMBRE**. Pulsa **Sí**.

   .. container:: paso

      .. image:: imagenes/ad_quitar_eliminar_vacio.png
         :alt: Paso 9: Computers vacío

      **Paso 9:** **Computers** se queda vacío: *No hay elementos disponibles en esta vista*.

   .. container:: paso

      .. image:: imagenes/ad_quitar_paso8.png
         :alt: Paso 10: Servidor: registro DNS

      **Paso 10:** En **DNS**, zona **tunombre.local** (F5 para actualizar), comprueba el registro **WC1-tunombre**: normalmente el propio equipo lo borra al salir del dominio. Si sigue ahí, bórralo.

   .. container:: paso

      .. image:: imagenes/ad_quitar_paso9.png
         :alt: Paso 11: Solo la cuenta local

      **Paso 11:** Tras el reinicio, en **WC1-tunombre** solo se puede entrar con la cuenta local **tunombre**: el equipo ya no es del dominio.

   .. container:: paso

      .. image:: imagenes/ad_quitar_vuelve.png
         :alt: Paso 12: El equipo vuelve a aparecer en Computers

      **Paso 12:** Vuelve a unir **WC1-tunombre** al dominio con el mismo nombre, como en :ref:`el ejercicio 4 <ad_caso_unir_equipo>`, con **TUNOMBRE\\Administrador**. En el servidor, en **Computers** (F5 para actualizar), vuelve a aparecer **WC1-TUNOMBRE**, ahora sin la flecha de deshabilitada: es una cuenta nueva.

Vuelve a unir **WC1-tunombre** al dominio con el mismo nombre. Para comprobar que has sacado el equipo y lo has vuelto a meter, Windows apunta cada salida y entrada del dominio, con fecha y hora, en ``C:\Windows\debug\NetSetup.LOG``. En **WC1-tunombre**, con la sesión de **tunombreA1** y PowerShell (no hace falta abrirlo como administrador; si lo abres como administrador con otra cuenta, ``whoami`` ya no mostrará tunombreA1):

.. code-block:: powershell

  whoami
  Select-String C:\Windows\debug\NetSetup.LOG -Pattern "(NetpUnJoinDomain|NetpDoDomainJoin): status"

Cada línea es el resultado de una operación: **NetpUnJoinDomain** es una salida del dominio y **NetpDoDomainJoin** una entrada; **status: 0x0** significa que salió bien. Al volver a unir el equipo puede aparecer antes un **status: 0x534**: Windows busca primero la cuenta antigua del equipo y, como la has borrado, la crea de nuevo; no es un error si la siguiente línea es **0x0**.

Y en **SRV-tunombre** (como la cuenta antigua se borró, ``whenCreated`` es la fecha de la segunda unión):

.. code-block:: powershell

  Get-ADComputer WC1-tunombre -Properties whenCreated | Select-Object Name, whenCreated

.. raw:: html

   <details class="entrega" id="entrega-quitar-el-equipo-del-dominio"><summary>Entrega: Ejercicio 5: Quitar el equipo del dominio</summary>

Sube el **pantallazo**\ :sup:`2` en el que se vean las dos máquinas virtuales con la salida de los comandos anteriores, como este:

.. image:: imagenes/AD_entrega_quitar.png

Tiene que verse:

* En **WC1-tunombre**, ``whoami`` con el usuario **tunombre\\tunombrea1** y las líneas de ``NetSetup.LOG``: una de **NetpUnJoinDomain** (la salida del dominio) y, después, una de **NetpDoDomainJoin** (la vuelta a entrar), las dos con **status: 0x0** y sus fechas.
* En **SRV-tunombre**, ``Get-ADComputer`` con **WC1-TUNOMBRE** y su fecha **whenCreated**, posterior a la salida del dominio.

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="unir-un-cliente-ubuntu-al-dominio"><summary>Ejercicio 6: Unir un cliente Ubuntu al dominio</summary>

**Necesitas tener hechos:** los ejercicios 1 al 3.

Un cliente GNU/Linux también puede formar parte del dominio y validar a sus usuarios contra Active Directory. Para ello utilizaremos **realmd** (une la máquina al dominio), **SSSD** (consulta los usuarios y grupos del dominio) y **Kerberos** (autenticación).

Si todavía no lo tienes, crea el clon enlazado **ubuntu01** de **MV Ubuntu 26.04**, conectado a la **Red NAT**; el nombre y la IP se ponen en los primeros pasos.

Sigue los pasos en el siguiente visor:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso1.png
         :alt: Paso 1: Configuración, Red, IPv4

      **Paso 1:** En **Configuración/Red**, en la rueda de la conexión cableada, pestaña **IPv4**: método **Manual**, dirección **10.0.2.20**, máscara **255.255.255.0**, puerta de enlace **10.0.2.1** y DNS **10.0.2.10**. Pulsa **Aplicar** y apaga y enciende la conexión.

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso2.png
         :alt: Paso 2: Nombre y /etc/hosts

      **Paso 2:** Cambia el nombre a **ubuntu01** en **Configuración/Sistema/Acerca de/Nombre del dispositivo**. Después, con ``sudo nano /etc/hosts``, cambia el nombre antiguo por ``ubuntu01`` en la línea ``127.0.1.1`` y añade al final la línea del servidor:

      .. code-block:: bash

         10.0.2.10  srv-tunombre.tunombre.local  srv-tunombre

      Comprueba el nombre y que el servidor responde:

      .. code-block:: bash

         hostname
         ping -c2 srv-tunombre.tunombre.local

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso3.png
         :alt: Paso 3: Instalar sssd, realmd y adcli

      **Paso 3:** Instala los paquetes. Si se queda *Esperando el bloqueo de la caché*, es que Ubuntu se está actualizando solo: espera a que termine.

      .. code-block:: bash

         sudo apt install sssd-ad sssd-tools realmd adcli

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso4.png
         :alt: Paso 4: krb5-user: reino

      **Paso 4:** Instala Kerberos, que pregunta tres cosas. La primera, el reino: **TUNOMBRE.LOCAL**, en mayúsculas.

      .. code-block:: bash

         sudo apt install krb5-user

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso5.png
         :alt: Paso 5: krb5-user: servidores

      **Paso 5:** Los servidores de Kerberos del reino: **srv-tunombre.tunombre.local**.

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso6.png
         :alt: Paso 6: krb5-user: servidor administrativo

      **Paso 6:** El servidor administrativo: otra vez **srv-tunombre.tunombre.local**.

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso7.png
         :alt: Paso 7: rdns = false

      **Paso 7:** Deshabilita la resolución inversa de DNS: abre el fichero con ``sudo nano /etc/krb5.conf`` y añade la línea ``rdns = false`` en la sección ``[libdefaults]``. Compruébalo:

      .. code-block:: bash
         :emphasize-lines: 4

         grep -A2 "\[libdefaults\]" /etc/krb5.conf
         [libdefaults]
               default_realm = TUNOMBRE.LOCAL
               rdns = false

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso8.png
         :alt: Paso 8: Dominio de búsqueda

      **Paso 8:** Pon **tunombre.local** como dominio de búsqueda de la conexión. Ubuntu no pregunta al DNS por los nombres ``.local`` (los busca por mDNS), y ``realm`` necesita preguntarle por el registro ``_ldap._tcp.tunombre.local`` para encontrar el controlador de dominio (sin esto, ``realm discover`` dice *No se ha encontrado el reino*):

      .. code-block:: bash

         sudo nmcli con mod netplan-enp0s3 ipv4.dns-search tunombre.local
         sudo nmcli con up netplan-enp0s3

      Comprueba que encuentra el registro, que apunta al controlador de dominio:

      .. code-block:: bash

         nmcli -f ipv4.dns-search con show netplan-enp0s3
         resolvectl query -t SRV _ldap._tcp.tunombre.local

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso9.png
         :alt: Paso 9: realm discover

      **Paso 9:** Comprueba que encuentra el dominio: es un **active-directory** y todavía no estamos dentro (*configured: no*).

      .. code-block:: bash

         realm discover tunombre.local

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso10.png
         :alt: Paso 10: realm join

      **Paso 10:** Une Ubuntu al dominio. Pide la contraseña de Administrador del dominio (``@lumn0``), crea la cuenta **UBUNTU01** en **Computers** y termina con *Successfully enrolled machine in realm*. Si falla con *SASL(-1)*, revisa el ``rdns = false`` del paso 7 y la hora: Kerberos rechaza la autenticación si los relojes de ubuntu01 y SRV-tunombre difieren más de 5 minutos. En el servidor, Configuración no deja cambiarla por ser controlador de dominio; cámbiala a mano con ``timedate.cpl`` (Win+R).

      .. code-block:: bash

         sudo realm join --user=Administrador -v tunombre.local

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso11.png
         :alt: Paso 11: realm list e id

      **Paso 11:** ``realm list`` ya dice *configured: kerberos-member*, e ``id`` muestra el usuario del dominio y sus grupos (*usuarios del dominio* y *a*).

      .. code-block:: bash

         realm list
         id tunombreA1@tunombre.local

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso12.png
         :alt: Paso 12: kinit

      **Paso 12:** ``kinit`` pide la contraseña y ``klist`` muestra el ticket de Kerberos: Kerberos funciona.

      .. code-block:: bash

         kinit Administrador@TUNOMBRE.LOCAL
         klist

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso13.png
         :alt: Paso 13: pam-auth-update

      **Paso 13:** Para que se cree el home del usuario al iniciar sesión, baja con las flechas hasta **Create home directory on login**, márcala con la barra espaciadora y pulsa **Aceptar** (tabulador e Intro).

      .. code-block:: bash

         sudo pam-auth-update

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso14.png
         :alt: Paso 14: Computers en el servidor

      **Paso 14:** En **SRV-tunombre**, en **Usuarios y equipos de Active Directory/Computers** (F5 para actualizar), aparece **UBUNTU01** junto a WC1-TUNOMBRE. Este es el pantallazo¹ de la entrega.

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso15.png
         :alt: Paso 15: ¿No está en la lista?

      **Paso 15:** Cierra la sesión. En la pantalla de inicio pulsa **¿No está en la lista?**.

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso16.png
         :alt: Paso 16: Usuario del dominio

      **Paso 16:** Escribe **tunombreA1@tunombre.local**, pulsa Intro y luego su contraseña ``@lumn0A1``.

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso17.png
         :alt: Paso 17: Sesión del usuario del dominio

      **Paso 17:** Ya estás dentro con el usuario del dominio. Su home, ``/home/tunombrea1@tunombre.local``, se ha creado al entrar. Este es el pantallazo² de la entrega.

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso18.png
         :alt: Paso 18: ssh desde WC1

      **Paso 18:** Para conectarte por ssh, instala antes el servidor ssh en ubuntu01 (Ubuntu Desktop no lo trae):

      .. code-block:: bash

         sudo apt install openssh-server

      Desde PowerShell en **WC1-tunombre**, acepta la huella con **yes** y escribe la contraseña (desde bash también vale ``ssh 'tunombrea1@tunombre.local'@10.0.2.20``, pero en PowerShell las comillas dan error):

      .. code-block:: powershell

         ssh tunombrea1@tunombre.local@10.0.2.20

      Este es el pantallazo³ de la entrega.

.. raw:: html

   <details class="entrega" id="entrega-unir-un-cliente-ubuntu-al-dominio"><summary>Entrega: Ejercicio 6: Unir un cliente Ubuntu al dominio</summary>

Sube el **pantallazo**\ :sup:`1` de *Usuarios y equipos de Active Directory*, como el del paso 14 del visor.

Tiene que verse el equipo **UBUNTU01** dentro de **Computers**.

Sube el **pantallazo**\ :sup:`2` del escritorio de Ubuntu con la sesión iniciada con un usuario del dominio, como el del paso 17 del visor.

Sube el **pantallazo**\ :sup:`3` de una conexión por ssh con un usuario del dominio, como el del paso 18 del visor.

.. raw:: html

   </details>

.. raw:: html

   </details>

Confianza entre dominios
------------------------

.. raw:: html

   <details class="ejercicio" id="relacion-de-confianza-con-otro-dominio"><summary>Ejercicio 7: Relación de confianza con otro dominio</summary>

**Necesitas tener hechos:** los ejercicios 1 al 4.

Hasta ahora solo tenemos un dominio. Vamos a montar un segundo dominio, **tuapellido.local**, en otro servidor y a unir los dos con una **relación de confianza**: así un usuario de tuapellido.local podrá iniciar sesión en **WC1-tunombre**, que es un equipo de tunombre.local. Para este ejercicio solo necesitas encendidos **SRV-tunombre**, **SRV-tuapellido** y **WC1-tunombre** (ubuntu01 puede estar apagado).

.. _segundo-servidor-tuapellido-local:

**Segundo servidor: tuapellido.local**

* Crea un clon enlazado de :ref:`Windows Server 2025 <ad_caso_ws2025>` llamado **SRV-tuapellido**, conectado a la misma **Red NAT**. Antes de arrancarlo, en **Configuración/Red** de VirtualBox desmarca **Cable conectado**: el clon arranca con el mismo nombre y la misma IP que la plantilla y chocaría con SRV-tunombre. También vale, en lugar de desconectar el cable, apagar o poner en pausa SRV-tunombre (en VirtualBox, **Máquina/Pausa**) hasta que el clon tenga su nombre y su IP.
* **Generaliza** el clon con **Sysprep**. Como SRV-tunombre y SRV-tuapellido salen de la misma plantilla, los dos tienen el mismo SID de equipo, y al promoverlos los dos dominios tendrían el mismo SID de dominio: con SIDs repetidos el asistente de la confianza falla con **Acceso denegado**. Ejecuta ``C:\Windows\System32\Sysprep\sysprep.exe``, elige **Iniciar la Configuración rápida (OOBE) del sistema**, marca **Generalizar** y en **Opciones de apagado** elige **Reiniciar**:

  .. image:: imagenes/ad_confianza_sysprep.png
     :scale: 50%

  Al arrancar, completa la configuración inicial (región, licencia y contraseña del **Administrador**). Sysprep le pone un nombre aleatorio (WIN-...) y la red por DHCP: cámbiale el nombre a **SRV-tuapellido** y ponle la IP 10.0.2.30/24, puerta de enlace 10.0.2.1 y DNS 8.8.8.8. Después vuelve a marcar **Cable conectado** (o enciende o reanuda SRV-tunombre).
* Instala el rol **Servicios de dominio de Active Directory** y promuévelo a controlador de dominio igual que hiciste con SRV-tunombre (ver el ejercicio 2), pero con **Agregar un nuevo bosque** llamado **tuapellido.local** (nombre NetBIOS **TUAPELLIDO**). En **Opciones de DNS** deja también sin marcar **Crear delegación DNS**: igual que tunombre.local, es un bosque nuevo y no hay ninguna zona superior en la que delegar.
* Cuando se reinicie, en **Usuarios y equipos de Active Directory** crea en **Users** el usuario **tuapellido1** con contraseña @lumn0T1 (la contraseña nunca expira).

Comprueba en los dos servidores que tienen la misma hora (``Get-Date``): la confianza usa **Kerberos**, que rechaza la autenticación si los relojes difieren más de 5 minutos.

.. _reenviadores-condicionales:

**Reenviadores condicionales**

Para crear la confianza, cada servidor tiene que encontrar al otro dominio **por su nombre**, y ahora no puede: SRV-tunombre es el DNS de tunombre.local y no sabe nada de tuapellido.local (y al revés). La solución es un **reenviador condicional**: una regla del DNS que dice "las preguntas sobre el dominio X, pásaselas al servidor Y". Sigue los pasos en el siguiente visor:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_confianza_dns0.png
         :alt: Paso 1: SRV-tunombre: nslookup falla

      **Paso 1:** En **SRV-tunombre**, comprueba que no encuentra el otro dominio: ``nslookup`` falla porque su DNS no sabe nada de tuapellido.local.

      .. code-block:: powershell

         nslookup tuapellido.local

   .. container:: paso

      .. image:: imagenes/ad_confianza_dns1.png
         :alt: Paso 2: SRV-tunombre: Nuevo reenviador condicional

      **Paso 2:** En **SRV-tunombre**, en **Administrador del servidor/Herramientas/DNS**, botón derecho del ratón sobre **Reenviadores condicionales/Nuevo reenviador condicional**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_dns2.png
         :alt: Paso 3: SRV-tunombre: tuapellido.local y 10.0.2.30

      **Paso 3:** En **SRV-tunombre**, dominio DNS **tuapellido.local** y dirección IP del servidor maestro **10.0.2.30**. Puede salir una cruz roja con «El servidor con esta dirección IP no es autoritativo para la zona requerida»: no pasa nada, acepta igualmente.

   .. container:: paso

      .. image:: imagenes/ad_confianza_dns3.png
         :alt: Paso 4: SRV-tunombre: reenviador creado

      **Paso 4:** En **SRV-tunombre**, el reenviador **tuapellido.local** aparece dentro de **Reenviadores condicionales**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_dns4.png
         :alt: Paso 5: SRV-tuapellido: tunombre.local y 10.0.2.10

      **Paso 5:** En **SRV-tuapellido**, lo mismo al revés: dominio DNS **tunombre.local** y servidor maestro **10.0.2.10**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_dns5.png
         :alt: Paso 6: SRV-tunombre: nslookup responde

      **Paso 6:** En **SRV-tunombre**, ``nslookup`` ya responde con **10.0.2.30**. Comprueba también la hora con ``Get-Date``.

      .. code-block:: powershell

         nslookup tuapellido.local
         Get-Date

   .. container:: paso

      .. image:: imagenes/ad_confianza_dns6.png
         :alt: Paso 7: SRV-tuapellido: nslookup responde

      **Paso 7:** En **SRV-tuapellido**, ``nslookup`` responde con **10.0.2.10**, y la hora coincide con la de SRV-tunombre.

      .. code-block:: powershell

         nslookup tunombre.local
         Get-Date

También se puede hacer con PowerShell:

.. code-block:: powershell

  # en SRV-tunombre
  Add-DnsServerConditionalForwarderZone -Name "tuapellido.local" -MasterServers 10.0.2.30
  # en SRV-tuapellido
  Add-DnsServerConditionalForwarderZone -Name "tunombre.local" -MasterServers 10.0.2.10

.. _crear-la-confianza:

**Crear la confianza**

En **SRV-tunombre** vamos a crear una **confianza de bosque bidireccional**: los usuarios de cada dominio podrán validarse en los equipos del otro. El asistente puede crear a la vez las dos mitades, la de tunombre.local y la de tuapellido.local. Sigue los pasos en el siguiente visor:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf1.png
         :alt: Paso 1: Propiedades de tunombre.local

      **Paso 1:** Abre **Administrador del servidor/Herramientas/Dominios y confianzas de Active Directory** y haz clic con el botón derecho del ratón sobre **tunombre.local/Propiedades**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf2.png
         :alt: Paso 2: Nueva confianza

      **Paso 2:** Pestaña **Confianzas**, botón **Nueva confianza**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf3.png
         :alt: Paso 3: Nombre de la confianza

      **Paso 3:** Nombre de la confianza: **tuapellido.local**. Lo encuentra gracias al reenviador condicional.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf4.png
         :alt: Paso 4: Confianza de bosque

      **Paso 4:** Tipo de confianza: **Confianza de bosque**. Cada dominio es la raíz de su propio bosque, así que la confianza es entre los dos bosques.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf5.png
         :alt: Paso 5: Bidireccional

      **Paso 5:** Dirección de la confianza: **Bidireccional**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf6.png
         :alt: Paso 6: Ambos dominios

      **Paso 6:** Partes de la relación de confianza: **Ambos, este dominio y el dominio especificado**. Así el asistente crea también la otra mitad en SRV-tuapellido.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf7.png
         :alt: Paso 7: Administrador del otro dominio

      **Paso 7:** Te pide un usuario del otro dominio con permisos: **Administrador@tuapellido.local** y su contraseña.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf8.png
         :alt: Paso 8: Autenticación del bosque local

      **Paso 8:** Nivel de autenticación de confianza saliente: **Autenticación en todo el bosque**. Sale dos veces; esta es la del **bosque local**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf9.png
         :alt: Paso 9: Autenticación del bosque especificado

      **Paso 9:** Lo mismo para el **bosque especificado**: **Autenticación en todo el bosque**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf10.png
         :alt: Paso 10: Resumen

      **Paso 10:** Resumen de la configuración. Pulsa **Siguiente** para crear la confianza.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf11.png
         :alt: Paso 11: Confianza creada

      **Paso 11:** Se creó correctamente la relación de confianza.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf12.png
         :alt: Paso 12: Confirmar saliente

      **Paso 12:** **Sí, confirmar la confianza saliente**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf13.png
         :alt: Paso 13: Confirmar entrante

      **Paso 13:** **Sí, confirmar la confianza entrante**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf14.png
         :alt: Paso 14: Confianza confirmada

      **Paso 14:** «Se estableció y confirmó correctamente la relación de confianza». Pulsa **Finalizar**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf15.png
         :alt: Paso 15: Confianzas salientes y entrantes

      **Paso 15:** **tuapellido.local** aparece en las confianzas salientes y en las entrantes, de tipo **Bosque** y transitiva.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf16.png
         :alt: Paso 16: Validar

      **Paso 16:** Selecciona la saliente, pulsa **Propiedades** y luego **Validar**. Si has cerrado la ventana y no encuentras **Validar**: en **Dominios y confianzas de Active Directory**, botón derecho del ratón sobre **tunombre.local/Propiedades/Confianzas**, selecciona **tuapellido.local** en **Dominios en los que confía este dominio (confianzas salientes)** y pulsa el botón **Propiedades** de debajo de esa lista. **Validar** está abajo, en la pestaña **General** de la ventana **Propiedades de tuapellido.local** (no en la de tunombre.local).

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf17.png
         :alt: Paso 17: Validar la entrante

      **Paso 17:** **Sí, validar la confianza entrante**, con **Administrador@tuapellido.local** y su contraseña.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf18.png
         :alt: Paso 18: Confianza validada

      **Paso 18:** «Se ha validado la confianza. Está en su lugar y activa». Después pregunta si quieres actualizar el enrutamiento de sufijos de nombre: **Sí**.

Si el asistente da error, casi siempre es por el DNS (los reenviadores condicionales) o por la hora. Si da **Acceso denegado**, revisa que hiciste el **Sysprep** de SRV-tuapellido: con el mismo SID de dominio en los dos lados no se puede crear la confianza.

Compruébalo también con PowerShell en los dos servidores:

.. code-block:: powershell

  Get-ADTrust -Filter * | Format-List Name, Direction, ForestTransitive

.. _iniciar-sesion-con-un-usuario-del-otro-dominio:

**Iniciar sesión con un usuario del otro dominio**

En **WC1-tunombre** (equipo de tunombre.local), en la pantalla de inicio elige **Otro usuario** y entra como **TUAPELLIDO\\tuapellido1** (o **tuapellido1@tuapellido.local**). Abre una terminal y ejecuta:

.. code-block:: powershell

  whoami
  hostname
  echo $env:LOGONSERVER
  $env:USERDNSDOMAIN
  (Get-CimInstance Win32_ComputerSystem).Domain

``whoami`` muestra el usuario de **tuapellido**, ``hostname`` el equipo de **tunombre**, y ``LOGONSERVER`` el controlador de dominio que ha validado al usuario: **SRV-TUAPELLIDO**, el de su dominio. WC1-tunombre solo tiene como DNS a SRV-tunombre, que gracias al reenviador condicional le ha dicho dónde está el controlador de tuapellido.local.

Las dos últimas líneas muestran la diferencia entre el usuario y el equipo: ``USERDNSDOMAIN`` es el dominio del **usuario** (**TUAPELLIDO.LOCAL**) y ``Win32_ComputerSystem`` el dominio al que pertenece el **equipo** (**tunombre.local**). El equipo sigue siendo de tunombre.local; la confianza solo permite que un usuario de tuapellido.local inicie sesión en él.

.. _carpeta-compartida-para-usuarios-del-otro-dominio:

**Carpeta compartida para usuarios del otro dominio**

El uso más habitual de una confianza es dar acceso a recursos a usuarios del otro dominio. Vamos a crear en **SRV-tunombre** una carpeta compartida, **C:\\Proyecto** (lo veremos en el visor, a partir del paso 9), en la que puedan escribir los usuarios de tuapellido.local. Lo haremos como recomienda Microsoft con la estrategia **AGDLP**: las **cuentas** (A) van en un grupo **global** (G) de su dominio; ese grupo global se mete en un grupo de **dominio local** (DL) del dominio que tiene el recurso, y es a este grupo al que se le dan los **permisos** (P). Los grupos de dominio local son los únicos que pueden tener miembros de otros bosques.

Primero se crea el grupo global en **SRV-tuapellido** (pasos 1 a 3) y después el resto en **SRV-tunombre**. Sigue los pasos en el siguiente visor:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_confianza_gp1.png
         :alt: Paso 1: SRV-tuapellido: Nuevo grupo en Users

      **Paso 1:** En **SRV-tuapellido**, en **Usuarios y equipos de Active Directory**, botón derecho del ratón sobre **Users/Nuevo/Grupo**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_gp2.png
         :alt: Paso 2: SRV-tuapellido: G_Proyecto global

      **Paso 2:** En **SRV-tuapellido**, nombre **G_Proyecto**, ámbito **Global** y tipo **Seguridad**. Tiene que ser **Global**: desde el otro bosque no se encuentran los grupos de dominio local.

   .. container:: paso

      .. image:: imagenes/ad_confianza_gp3.png
         :alt: Paso 3: SRV-tuapellido: tuapellido1 en G_Proyecto

      **Paso 3:** En **SRV-tuapellido**, en **G_Proyecto/Propiedades**, pestaña **Miembros**, pulsa **Agregar** y añade a **tuapellido1**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag1.png
         :alt: Paso 4: DL_Proyecto

      **Paso 4:** En **SRV-tunombre**, en la UO **Grupos**, crea el grupo **DL_Proyecto**: ámbito **Dominio local**, tipo **Seguridad**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag2.png
         :alt: Paso 5: Ubicaciones: tuapellido.local

      **Paso 5:** En **DL_Proyecto/Propiedades**, pestaña **Miembros**, pulsa **Agregar** y luego **Ubicaciones**: elige **tuapellido.local** (puede que te pida las credenciales de **TUAPELLIDO\\Administrador**).

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag3.png
         :alt: Paso 6: G_Proyecto

      **Paso 6:** Escribe **G_Proyecto** y pulsa **Comprobar nombres**: queda subrayado. Acepta.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag4.png
         :alt: Paso 7: Miembros de DL_Proyecto

      **Paso 7:** En **Miembros** aparece **G_Proyecto** de **tuapellido.local/Users**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag5.png
         :alt: Paso 8: ForeignSecurityPrincipals

      **Paso 8:** Activa **Ver/Características avanzadas** y abre el contenedor **ForeignSecurityPrincipals**: aparece un objeto con el SID de G_Proyecto (**TUAPELLIDO\\G_Proyecto**). Es la forma que tiene un dominio de "apuntar" a un grupo o usuario de otro bosque. Si la consola ya estaba abierta, pulsa **F5** para actualizarla. Si aun así el contenedor sale vacío, no te preocupes: es solo para verlo, y lo que importa es que en el paso 15 tuapellido1 pueda escribir en la carpeta.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag6.png
         :alt: Paso 9: Carpeta C:\Proyecto

      **Paso 9:** En **SRV-tunombre** crea la carpeta **C:\\Proyecto** y abre sus **Propiedades**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag7.png
         :alt: Paso 10: Uso compartido avanzado

      **Paso 10:** Pestaña **Compartir**, botón **Uso compartido avanzado**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag8.png
         :alt: Paso 11: Compartir como Proyecto

      **Paso 11:** Marca **Compartir esta carpeta** (nombre **Proyecto**) y pulsa **Permisos**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag9.png
         :alt: Paso 12: Todos: Control total

      **Paso 12:** Permisos del recurso compartido: **Todos** con **Control total**. Quien puede hacer qué lo decide el permiso NTFS del paso siguiente.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag10.png
         :alt: Paso 13: DL_Proyecto: Modificar

      **Paso 13:** Pestaña **Seguridad/Editar/Agregar**: **DL_Proyecto** con **Modificar**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag11.png
         :alt: Paso 14: \\srv-tunombre\Proyecto

      **Paso 14:** En **WC1-tunombre**, cierra la sesión de tuapellido1 y vuelve a entrar (los grupos se cargan al iniciar sesión). Abre ``\\srv-tunombre\Proyecto`` en el Explorador de archivos.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag12.png
         :alt: Paso 15: tuapellido1.txt

      **Paso 15:** Crea el fichero **tuapellido1.txt** (si el Explorador oculta las extensiones, escribe solo **tuapellido1**, o acabará llamándose tuapellido1.txt.txt): tuapellido1 puede escribir gracias a DL_Proyecto. Comprueba en una terminal a qué grupos pertenece:

      .. code-block:: powershell

         whoami /groups | findstr Proyecto

.. raw:: html

   <details class="entrega" id="entrega-relacion-de-confianza"><summary>Entrega: Ejercicio 7: Relación de confianza</summary>

Sube el **pantallazo**\ :sup:`1` de **SRV-tunombre**, como este:

.. image:: imagenes/ad_confianza_entrega1.png
    :scale: 50%

en el que se vea:

* la pestaña **Confianzas** de tunombre.local con **tuapellido.local** en las confianzas salientes y en las entrantes (en el **Administrador del servidor**, **Herramientas/Dominios y confianzas de Active Directory**, botón derecho del ratón sobre **tunombre.local**/**Propiedades**/pestaña **Confianzas**),
* el comando y la salida de ``Get-ADTrust -Filter * | Format-List Name, Direction, ForestTransitive`` en PowerShell.

Sube el **pantallazo**\ :sup:`2` de **WC1-tunombre** con la sesión iniciada como **TUAPELLIDO\\tuapellido1** y la salida de ``whoami``, ``hostname``, ``echo $env:LOGONSERVER``, ``$env:USERDNSDOMAIN`` y ``(Get-CimInstance Win32_ComputerSystem).Domain``, como este:

.. image:: imagenes/ad_confianza_entrega2.png
    :scale: 50%

Sube el **pantallazo**\ :sup:`3` de **WC1-tunombre** con la sesión de **TUAPELLIDO\\tuapellido1** en el que se vea la carpeta ``\\srv-tunombre\Proyecto`` con el fichero **tuapellido1.txt** y la salida de ``whoami /groups | findstr Proyecto``, como este:

.. image:: imagenes/ad_confianza_entrega3.png
    :scale: 50%

.. raw:: html

   </details>

.. raw:: html

   </details>

.. raw:: html

   <details class="ejercicio" id="ejercicio-voluntario-autenticacion-selectiva"><summary>Ejercicio 8: Autenticación selectiva</summary>

**Necesitas tener hecho:** el ejercicio 7.

Con **Autenticación en todo el bosque**, cualquier usuario de tuapellido.local puede validarse en cualquier equipo de tunombre.local (otra cosa es que luego tenga permisos). Con **autenticación selectiva** solo puede hacerlo en los equipos que le indiquemos.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_confianza_sel1.png
         :alt: Paso 1: Autenticación selectiva

      **Paso 1:** En **SRV-tunombre**, en **Dominios y confianzas de Active Directory**, abre **tunombre.local/Propiedades/Confianzas**, selecciona **tuapellido.local** en las **confianzas salientes** y pulsa **Propiedades**. En la pestaña **Autenticación** elige **Autenticación selectiva**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_sel2.png
         :alt: Paso 2: Error 1935

      **Paso 2:** En **WC1-tunombre**, con la sesión de **TUAPELLIDO\\tuapellido1**, intenta conectarte a la carpeta compartida. Falla con el **error 1935**: el equipo está protegido por un **firewall de autenticación**. Si cierras la sesión y vuelves a entrar, puede que WC1-tunombre te deje entrar igualmente porque guarda en caché las credenciales del último inicio de sesión; el acceso por red, en cambio, sí se corta.

      .. code-block:: powershell

         klist purge
         net use \\srv-tunombre\Proyecto

   .. container:: paso

      .. image:: imagenes/ad_confianza_sel3.png
         :alt: Paso 3: Permiso para autenticar

      **Paso 3:** En **Usuarios y equipos de Active Directory** de SRV-tunombre (con **Ver/Características avanzadas** activado), abre **Domain Controllers**, propiedades de **SRV-TUNOMBRE**, pestaña **Seguridad**, **Agregar** (ubicación **tuapellido.local**) a **tuapellido1** y márcale el permiso **Permiso para autenticar**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_sel4.png
         :alt: Paso 4: net use funciona

      **Paso 4:** Repite en WC1-tunombre los comandos: ahora sí se conecta y ``dir`` muestra **tuapellido1.txt**.

      .. code-block:: powershell

         klist purge
         net use \\srv-tunombre\Proyecto
         dir \\srv-tunombre\Proyecto

Cuando termines, vuelve a poner **Autenticación en todo el bosque** (o, en PowerShell, ``netdom trust tunombre.local /domain:tuapellido.local /SelectiveAuth:No``).

.. raw:: html

   </details>

.. rubric:: Footnotes

.. [#NetBIOS] NetBIOS (Sistema Básico de Entrada/Salida de Red) es un protocolo de red desarrollado originalmente por IBM en los años 80. Es un protocolo de capa de aplicación que permite la comunicación entre dispositivos en una red local (LAN). Aunque es una tecnología más antigua, todavía se encuentra en uso en algunas redes, especialmente en entornos heredados y redes locales más pequeñas. Las características importantes de NetBIOS:

 * Identificación de nombres de red: NetBIOS proporciona un método para que los dispositivos en una red local se identifiquen entre sí mediante nombres de red. Estos nombres NetBIOS son de hasta 15 caracteres alfanuméricos y se utilizan para identificar recursos de red como impresoras, carpetas compartidas y otros dispositivos.

 * Resolución de nombres: NetBIOS también incluye un servicio de resolución de nombres que permite a los dispositivos de la red traducir nombres de recursos NetBIOS en direcciones IP que puedan ser utilizadas para la comunicación en la red.

 * Sesiones NetBIOS: NetBIOS permite establecer sesiones entre dispositivos en la red para la transferencia de datos. Estas sesiones pueden ser utilizadas para la comunicación entre aplicaciones en diferentes dispositivos.

 * Datagramas NetBIOS: Además de las sesiones, NetBIOS también admite la comunicación de datagramas, que son mensajes de longitud fija que pueden ser enviados a todos los dispositivos en la red o a dispositivos específicos.

 * Puertos NetBIOS: NetBIOS utiliza el puerto TCP/UDP 137 para la resolución de nombres, el puerto TCP 139 para las sesiones NetBIOS y el puerto UDP 138 para datagramas NetBIOS.

.. [#DSRM] La contraseña de **DSRM** (*Directory Services Restore Mode*, modo de restauración de servicios de directorio) es la del administrador local que se utiliza para arrancar el controlador de dominio en modo de recuperación cuando Active Directory no está disponible. No es la contraseña del administrador del dominio.

.. rubric:: Vídeos antiguos

* Caso práctico completo grabado con **Windows Server 2022** y adaptador puente (los pasos son los mismos): `vídeo con Windows Server 2022 <https://mediateca.educa.madrid.org/video/v7q1diqc4c9ldsg6>`__
* Unir un cliente Ubuntu al dominio: `vídeo de Ubuntu <https://mediateca.educa.madrid.org/video/rc3ogoh99gwnkmbh>`__

.. raw:: html

   <style>
   details.ejercicio{border:1px solid #ccc;border-radius:6px;margin:0 0 1em;padding:.4em 1em}
   details.ejercicio>summary>a,details.entrega>summary>a{color:inherit;text-decoration:none}
   details.ejercicio>summary>a:hover,details.entrega>summary>a:hover{text-decoration:underline}
   details.ejercicio>summary{font-size:1.2em;font-weight:bold;cursor:pointer;padding:.3em 0}
   details.ejercicio[open]>summary{border-bottom:1px solid #ccc;margin-bottom:.8em}
   details.entrega{border:1px solid #ddd;border-left:4px solid #2a7ab0;border-radius:6px;margin:1em 0;padding:.3em 1em}
   details.entrega>summary{cursor:pointer;padding:.2em 0;font-weight:bold;color:#2a7ab0}
   details.entrega[open]>summary{border-bottom:1px solid #ddd;margin-bottom:.8em}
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
