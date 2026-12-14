**********************************
Casos prácticos : Active Directory
**********************************

En este caso práctico vamos a montar el dominio **tunombre.local** con un controlador de dominio (**SRV-tunombre**), un cliente Windows 11 y un cliente Ubuntu. Antes de empezar repasa la teoría de :doc:`07_AD_DS`.

Al final de cada apartado tienes desplegada la **entrega** que tienes que subir al curso. Las imágenes de ejemplo de las entregas pueden ser de una versión anterior del caso (Windows Server 2022 y otros nombres de equipo): fíjate en lo que dice el texto de cada entrega.

Crea los siguientes clones enlazados, con el adaptador conectado a la **Red NAT** de VirtualBox (``NatNetwork``, 10.0.2.0/24):

* Clon enlazado 1 de :ref:`Windows Server 2025 <Caso práctico: Windows Server 2025>` llamado **SRV-tunombre** con IP 10.0.2.10/24, puerta de enlace 10.0.2.1 y DNS 8.8.8.8
* Clon enlazado 2 de :ref:`Windows 11 <Caso práctico: Windows 11>` llamado **WC1-tunombre** con IP 10.0.2.11/24, puerta de enlace 10.0.2.1 y DNS 10.0.2.10 (el servidor)
* Clon enlazado 3 de **MV Ubuntu 26.04** llamado **ubuntu01** con IP 10.0.2.20/24, puerta de enlace 10.0.2.1 y DNS 10.0.2.10 (lo usaremos en el último apartado)

El servidor debe tener **IP fija**: va a ser el controlador de dominio y el DNS de la red, y los clientes lo tienen que localizar siempre en la misma dirección.

Instalación y configuración de Active Directory y DNS
-----------------------------------------------------

Puedes ver la instalación de Active Directory y la creación del dominio en el siguiente `vídeo <https://mediateca.educa.madrid.org/video/wwsk6ic84fyqa2iz>`__

* En **SRV-tunombre** vamos a **Administrador del servidor/Panel/Agregar roles y características/Instalación basada en características o en roles** Seleccionar un servidor del grupo de servidores, escoger **SRV-tunombre/Marcar la casilla Servicios de dominio de Active Directory**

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

      **Paso 11:** La instalación tarda unos minutos. Cuando termina pone *Instalación correcta* y aparece el enlace **Promover este servidor a controlador de dominio**: es el siguiente apartado. Si cierras esta ventana, el enlace sigue en la banderita amarilla (notificaciones) del Administrador del servidor.



Creación de un dominio
----------------------

* Partiendo de la ventana Resultados de la instalación de Active Directory, pulsar en Promover este servidor a controlador de dominio. (Si se había cerrado la ventana anterior es posible acceder a ella pulsando en el icono de advertencia de la barra de herramientas del Administrador del servidor)

  .. image:: imagenes/WS_promoverservidorCD.png

* De momento, el servidor SRV-tunombre no pertenece a ningún dominio. Tampoco existe un bosque al que agregar un nuevo dominio. Por lo tanto, el primer paso para formar el dominio **tunombre.local** es crear un nuevo bosque. Para ello seleccionar la opción **Agregar un nuevo bosque**. Tras escribir el nombre del dominio: tunombre.local, pulsar Siguiente. En capacidades del controlador del dominio, el Servidor de Sistema de nombres de dominio (DNS) y el Catálogo global (GC) deben estar marcados. Como contraseña de **restauración de servicios de directorio (DSRM)** [#DSRM]_ pondremos @lumn0

Verificar el nombre NetBIOS [#NetBIOS]_ TUNOMBRE y pulsar Siguiente

Sigue los pasos en el siguiente visor:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_dom_paso1.png
         :alt: Paso 1: Configuración de implementación: Agregar un nuevo bosque

      **Paso 1:** En **Configuración de implementación**, marca **Agregar un nuevo bosque**, escribe el **Nombre de dominio raíz** ``tunombre.local`` y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_dom_paso2.png
         :alt: Paso 2: Opciones del controlador de dominio: DNS, GC y DSRM

      **Paso 2:** En **Opciones del controlador de dominio** deja los niveles funcionales en **Windows Server 2025** y marcados **Servidor de Sistema de nombres de dominio (DNS)** y **Catálogo global (GC)**. Escribe dos veces la contraseña DSRM ``@lumn0`` y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_dom_paso3.png
         :alt: Paso 3: Opciones de DNS: aviso de la delegación

      **Paso 3:** En **Opciones de DNS** sale el aviso amarillo *No se puede crear una delegación para este servidor DNS…*. Es normal (mira la nota de abajo). Deja sin marcar **Crear delegación DNS** y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_dom_paso4.png
         :alt: Paso 4: Opciones adicionales: nombre NetBIOS

      **Paso 4:** En **Opciones adicionales** comprueba que el nombre NetBIOS es **TUNOMBRE** y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_dom_paso5.png
         :alt: Paso 5: Rutas de acceso

      **Paso 5:** En **Rutas de acceso** se ve dónde se guardan la base de datos de AD (``C:\WINDOWS\NTDS``) y la carpeta **SYSVOL**. Déjalas como están y pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_dom_paso6.png
         :alt: Paso 6: Revisar opciones

      **Paso 6:** En **Revisar opciones** se resume lo elegido: nuevo bosque **tunombre.local**, NetBIOS **TUNOMBRE**, catálogo global y servidor DNS. Pulsa **Siguiente**.

   .. container:: paso

      .. image:: imagenes/ad_dom_paso7.png
         :alt: Paso 7: Comprobación de requisitos previos: Instalar

      **Paso 7:** En **Comprobación de requisitos previos** tiene que salir la marca verde *Todas las comprobaciones de requisitos previos se realizaron correctamente*. Pulsa **Instalar**.

   .. container:: paso

      .. image:: imagenes/ad_dom_paso8.png
         :alt: Paso 8: Instalación

      **Paso 8:** Empieza la instalación (DNS, base de datos de AD…). Al terminar, **el servidor se reinicia solo**.

   .. container:: paso

      .. image:: imagenes/ad_dom_paso9.png
         :alt: Paso 9: Inicio de sesión TUNOMBRE\Administrador

      **Paso 9:** Tras el reinicio, al pulsar Ctrl+Alt+Supr ya aparece **TUNOMBRE\\Administrador**: el servidor es el controlador del dominio. Entra con la contraseña de siempre (``@lumn0``).

.. note::

   En **Opciones de DNS** y en **Comprobación de requisitos previos** aparece la advertencia "No se puede crear una delegación para este servidor DNS…". Es normal: tunombre.local es un bosque nuevo y no hay ninguna zona superior (de la que seamos dueños) en la que delegar. Deja sin marcar **Crear delegación DNS** y continúa. Otra advertencia habitual es la de los algoritmos criptográficos compatibles con Windows NT 4.0; también es normal.

Si todo ha sido configurado correctamente, hacer clic en Instalar. El servidor se reiniciará.

Cuando se reinicie:

* Comprueba que el DNS de la tarjeta del servidor es ahora él mismo (127.0.0.1): el servidor es el DNS del dominio. Si no resolviera nombres de internet, en **Administrador del servidor/Herramientas/DNS**, botón derecho del ratón sobre **SRV-TUNOMBRE/Propiedades/Reenviadores**, añade 8.8.8.8.
* Abre **Administrador del servidor/Herramientas/DNS**, expande **SRV-TUNOMBRE/Zonas de búsqueda directa** y mira la zona **tunombre.local**: el asistente la ha creado integrada en Active Directory, con las carpetas **_msdcs**, **_sites**, **_tcp** y **_udp**, donde están los registros SRV con los que los clientes encuentran al controlador de dominio.
* En la misma consola, clic con el botón derecho del ratón sobre la zona **tunombre.local**, dentro de **Zonas de búsqueda directa** (no sobre las carpetas que tiene dentro) → **Propiedades**: en la pestaña **General**, asegúrate de que la lista **Actualizaciones dinámicas** está en **Solo con seguridad**.

Sigue los pasos en el siguiente visor:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_dns_paso1.png
         :alt: Paso 1: Herramientas: DNS

      **Paso 1:** En el **Administrador del servidor**, abre **Herramientas** y pulsa **DNS**. (También se abre con Win+R → ``dnsmgmt.msc``).

   .. container:: paso

      .. image:: imagenes/ad_dns_paso2.png
         :alt: Paso 2: Zona tunombre.local

      **Paso 2:** Despliega **SRV-TUNOMBRE/Zonas de búsqueda directa** y pulsa en **tunombre.local**: se ven las carpetas **_msdcs**, **_sites**, **_tcp** y **_udp** y los registros del servidor (**srv-tunombre**, 10.0.2.10).

   .. container:: paso

      .. image:: imagenes/ad_dns_paso3.png
         :alt: Paso 3: Propiedades de la zona

      **Paso 3:** Clic con el botón derecho del ratón sobre **tunombre.local** → **Propiedades**.

   .. container:: paso

      .. image:: imagenes/AD_entrega_dns_1.png
         :alt: Paso 4: General: Solo con seguridad

      **Paso 4:** En la pestaña **General**: **Tipo** *Integrado en Active Directory* y **Actualizaciones dinámicas** en **Solo con seguridad**. Este es el pantallazo¹ de la entrega.

.. raw:: html

   <details class="entrega" id="entrega-ad-y-dns"><summary>Entrega: Ejercicio AD: AD y DNS</summary>

Sube el **pantallazo**\ :sup:`1` con las propiedades de la zona tunombre.local, como este:

.. image:: imagenes/AD_entrega_dns_1.png

Tiene que verse:

* La zona **tunombre.local** con sus carpetas _msdcs, _sites, _tcp y _udp.
* **Tipo**: Integrado en Active Directory.
* **Actualizaciones dinámicas**: Solo con seguridad.

Sube el **pantallazo**\ :sup:`2` con la salida del comando ``sconfig``, como este:

.. image:: imagenes/AD_entrega_dns_2.png

Tiene que verse el dominio **tunombre.local** y el nombre de equipo **SRV-TUNOMBRE**.

.. raw:: html

   </details>

Unidades Organizativas, usuarios y grupos
-----------------------------------------

Puedes ver cómo se crean las unidades organizativas, los usuarios y los grupos en el siguiente `vídeo <https://mediateca.educa.madrid.org/video/ouk6j8emy9zoq1x9>`__

La estructura lógica de Windows Server se basa en la utilización de dominios y unidades organizativas. En un dominio se puede crear una jerarquía de unidades organizativas, las cuales pueden contener usuarios, grupos, equipos, impresoras y carpetas compartidas, además de otras unidades organizativas.

Para crear las unidades organizativas, en **Administrador del servidor/Herramientas/Usuarios y equipos de Active Directory**, dentro del dominio **tunombre.local** crea las unidades organizativas **Usuarios** y **Grupos** (clic con el botón derecho del ratón -> Nuevo -> Unidad Organizativa)

.. image:: imagenes/WS_UO.png

Dentro de la UO Grupos, crea los grupos de seguridad de ámbito global **A** y **B**

Dentro de la UO Usuarios, crea los usuarios:

* tunombreA1

  * Nombre completo: tunombreA1 tuapellidoA1.
  * Contraseña @lumn0A1
  * Nombre de inicio de sesión del usuario: tunombreA1@tunombre.local
  * La contraseña nunca expira
  * Hazle miembro del grupo A

* tunombreA2

  * Nombre completo: tunombreA2 tuapellidoA2
  * Contraseña @lumn0A2
  * Nombre de inicio de sesión del usuario: tunombreA2@tunombre.local
  * La contraseña nunca expira
  * Hazle miembro del grupo A

* tunombreB1

  * Nombre completo: tunombreB1 tuapellidoB1.
  * Contraseña @lumn0B1
  * Nombre de inicio de sesión del usuario: tunombreB1@tunombre.local
  * La contraseña nunca expira
  * Hazle miembro del grupo B

* tunombreB2

  * Nombre completo: tunombreB2 tuapellidoB2
  * Contraseña @lumn0B2
  * Nombre de inicio de sesión del usuario: tunombreB2@tunombre.local
  * La contraseña nunca expira
  * Hazle miembro del grupo B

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

   <details class="entrega" id="entrega-uo-usuarios-y-grupos"><summary>Entrega: Ejercicio AD: UO, usuarios y grupos</summary>

Sube el **pantallazo**\ :sup:`1` con los usuarios de la UO Usuarios, como este:

.. image:: imagenes/AD_entrega_uo_1.png

Tiene que verse el dominio **tunombre.local**, las UO **Usuarios** y **Grupos**, y dentro de Usuarios los cuatro usuarios con tu nombre y tu apellido.

Sube el **pantallazo**\ :sup:`2` con los miembros del grupo A, como este:

.. image:: imagenes/AD_entrega_uo_2.png

Tiene que verse la UO **Grupos** con los grupos **A** y **B**, y en las propiedades de A, pestaña **Miembros**, los usuarios tunombreA1 y tunombreA2.

.. raw:: html

   </details>

Unir un equipo al dominio
-------------------------

Puedes ver cómo se une un equipo al dominio en el siguiente `vídeo <https://mediateca.educa.madrid.org/video/trzsz9sxr4xexhh4>`__

Vamos a unir **WC1-tunombre** al dominio tunombre.local, para ello:

1. Cambiamos el nombre de la máquina a **WC1-tunombre**.

#. Ponemos como servidor DNS la IP de **SRV-tunombre** (10.0.2.10): es el requisito imprescindible, porque el cliente localiza el controlador de dominio preguntando a ese DNS.

#. En **Configuración/Sistema/Información**, pulsa el enlace **Dominio o grupo de trabajo** (no el botón *Cambiar el nombre de este equipo*, que solo cambia el nombre). Se abre la pestaña **Nombre de equipo** de *Propiedades del sistema*: pulsa **Cambiar...** y, en **Miembro de**, marca **Dominio** en lugar de Grupo de trabajo y escribe el nombre del dominio **tunombre.local**. Sigue los pasos en el siguiente visor:

   .. container:: visor-pasos

      .. container:: paso

         .. image:: imagenes/ad_unir_paso1.png
            :alt: Paso 1: Configuración, Sistema, Información: Dominio o grupo de trabajo

         **Paso 1:** En **WC1-tunombre**, con la IP 10.0.2.11, la puerta de enlace 10.0.2.1 y el DNS 10.0.2.10 ya puestos, abre **Configuración/Sistema/Información** (también con botón derecho del ratón en Inicio → **Sistema**). Baja hasta **Vínculos relacionados** y pulsa **Dominio o grupo de trabajo**.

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

         **Paso 8:** Tras el reinicio, en la pantalla de inicio de sesión pulsa **Otro usuario**: debajo pone *Iniciar sesión en TUNOMBRE*. Entra con **tunombreA1@tunombre.local** y su contraseña ``@lumn0A1``.

      .. container:: paso

         .. image:: imagenes/ad_unir_paso9.png
            :alt: Paso 9: Sesión de tunombreA1

         **Paso 9:** La primera vez tarda un poco (crea el perfil). En el menú Inicio se ve que estás dentro con **tunombreA1 tuapellidoA1**, un usuario del dominio.

      .. container:: paso

         .. image:: imagenes/ad_unir_paso10.png
            :alt: Paso 10: Computers en el servidor

         **Paso 10:** En **SRV-tunombre**, abre **Administrador del servidor/Herramientas/Usuarios y equipos de Active Directory**, despliega **tunombre.local** y pulsa **Computers**: ahí está el equipo **WC1-TUNOMBRE**, ya dentro del dominio.


#. Al aceptar te pedirá las credenciales de un usuario del dominio con permisos para unir equipos (por ejemplo **Administrador**). Después reinicia el equipo.

#. Para comprobarlo, en la pantalla de inicio de sesión elige "Otro usuario" y entra con una cuenta del dominio, por ejemplo **tunombreA1@tunombre.local** (también vale **TUNOMBRE\\tunombreA1**). En el servidor, el equipo aparecerá en el contenedor **Computers** de *Usuarios y equipos de Active Directory*. Además, al unirse al dominio el cliente ha registrado su nombre en el DNS él mismo (actualización dinámica segura): en **Administrador del servidor/Herramientas/DNS**, en la zona **tunombre.local** (pulsa F5 para actualizar), tiene que aparecer el registro **WC1-tunombre** con la IP 10.0.2.11. Compruébalo también desde PowerShell en el servidor:

   .. code-block:: powershell

     nslookup wc1-tunombre
     Resolve-DnsName wc1-tunombre.tunombre.local

   .. image:: imagenes/ad_unir_comprobar.png

.. raw:: html

   <details class="entrega" id="entrega-unir-equipo-al-dominio"><summary>Entrega: Ejercicio AD: Unir equipo al Dominio</summary>

Sube el **pantallazo**\ :sup:`1` del servidor, como el que se ve arriba en el punto 5.

Tiene que verse:

* La salida de ``nslookup wc1-tunombre`` y de ``Resolve-DnsName wc1-tunombre.tunombre.local`` con la IP 10.0.2.11.
* En *Usuarios y equipos de Active Directory*, el equipo **WC1-TUNOMBRE** dentro de **Computers**.

.. raw:: html

   </details>

Quitar el equipo del dominio
----------------------------

Puedes ver cómo se saca un equipo del dominio y se vuelve a meter en el siguiente `vídeo <https://mediateca.educa.madrid.org/video/k1eqdns24fe4d8s3>`__

1. Accede a **WC1-tunombre**. Hay dos formas:

   * Con un usuario del dominio (por ejemplo **tunombreA1**): al hacer el cambio, Windows te pedirá las credenciales de un administrador para hacerte administrador en ese momento: puedes poner las del administrador local (**WC1-tunombre\\tunombre**) o las del administrador del dominio (**TUNOMBRE\\Administrador**).
   * Directamente con la cuenta de administrador local: en la pantalla de inicio de sesión elige "Otro usuario" y escribe **WC1-tunombre\\tunombre**. El nombre del equipo delante de la barra indica que es una cuenta local del equipo y no del dominio (también vale **.\\tunombre**).

#. Igual que al unirlo: en **Configuración/Sistema/Información**, pulsa el enlace **Dominio o grupo de trabajo**, luego **Cambiar...** y, en **Miembro de**, marca **Grupo de trabajo** en lugar de Dominio y escribe **WORKGROUP**.

   .. image:: imagenes/quitar_dominio_grupo_trabajo.png

#. Te pedirá las credenciales de un usuario del dominio con permisos (por ejemplo **Administrador**). Después reinicia el equipo.

#. En el servidor **Administrador del servidor/Herramientas/Usuarios y equipos de Active Directory**

#. Selecciona **tunombre.local**, y elimina del contenedor **Computers** las cuentas de los equipos que has sacado del dominio (quitar el equipo del dominio no borra su cuenta en el servidor).

#. En **Administrador del servidor/Herramientas/DNS**, en la zona **tunombre.local**, borra también el registro **WC1-tunombre**: pertenece a la cuenta antigua, y la nueva podría no poder actualizarlo.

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

      **Paso 12:** Vuelve a unir **WC1-tunombre** al dominio con el mismo nombre, como en :ref:`Unir un equipo al dominio`, con **TUNOMBRE\\Administrador**. En el servidor, en **Computers** (F5 para actualizar), vuelve a aparecer **WC1-TUNOMBRE**, ahora sin la flecha de deshabilitada: es una cuenta nueva.

Para volver a unir el equipo con el **mismo nombre** no hace falta cambiárselo: basta con haber borrado la cuenta de **Computers** y el registro DNS, y unirlo otra vez como en :ref:`Unir un equipo al dominio` con **TUNOMBRE\\Administrador**.

Vuelve a unir **WC1-tunombre** al dominio con el mismo nombre. Para comprobar que has sacado el equipo y lo has vuelto a meter, Windows apunta cada salida y entrada del dominio, con fecha y hora, en ``C:\Windows\debug\NetSetup.LOG``. En **WC1-tunombre**, con la sesión de **tunombreA1** y PowerShell (no hace falta abrirlo como administrador; si lo abres como administrador con otra cuenta, ``whoami`` ya no mostrará tunombreA1):

.. code-block:: powershell

  whoami
  Select-String C:\Windows\debug\NetSetup.LOG -Pattern "(NetpUnJoinDomain|NetpDoDomainJoin): status"

Cada línea es el resultado de una operación: **NetpUnJoinDomain** es una salida del dominio y **NetpDoDomainJoin** una entrada; **status: 0x0** significa que salió bien. Al volver a unir el equipo puede aparecer antes un **status: 0x534**: Windows busca primero la cuenta antigua del equipo y, como la has borrado, la crea de nuevo; no es un error si la siguiente línea es **0x0**.

Y en **SRV-tunombre** (como la cuenta antigua se borró, ``whenCreated`` es la fecha de la segunda unión):

.. code-block:: powershell

  Get-ADComputer WC1-tunombre -Properties whenCreated | Select-Object Name, whenCreated

.. raw:: html

   <details class="entrega" id="entrega-quitar-el-equipo-del-dominio"><summary>Entrega: Ejercicio AD: Quitar el equipo del dominio</summary>

Sube el **pantallazo**\ :sup:`2` en el que se vean las dos máquinas virtuales con la salida de los comandos anteriores, como este:

.. image:: imagenes/AD_entrega_quitar.png

Tiene que verse:

* En **WC1-tunombre**, ``whoami`` con el usuario **tunombre\\tunombrea1** y las líneas de ``NetSetup.LOG``: una de **NetpUnJoinDomain** (la salida del dominio) y, después, una de **NetpDoDomainJoin** (la vuelta a entrar), las dos con **status: 0x0** y sus fechas.
* En **SRV-tunombre**, ``Get-ADComputer`` con **WC1-TUNOMBRE** y su fecha **whenCreated**, posterior a la salida del dominio.

.. raw:: html

   </details>

Las carpetas compartidas, la instalación de programas por GPO y el resto de la administración del dominio los veremos en el :doc:`08_Caso_practico_AD_rednat`.

Unir un cliente Ubuntu al dominio
---------------------------------

Un cliente GNU/Linux también puede formar parte del dominio y validar a sus usuarios contra Active Directory. Para ello utilizaremos **realmd** (une la máquina al dominio), **SSSD** (consulta los usuarios y grupos del dominio) y **Kerberos** (autenticación).

Puedes ver la configuración en el siguiente `vídeo <https://mediateca.educa.madrid.org/video/rc3ogoh99gwnkmbh>`_

* Comprueba que **ubuntu01** tiene la IP 10.0.2.20/24 con puerta de enlace 10.0.2.1 y DNS 10.0.2.10 (en **Configuración/Red**), y que su nombre es ubuntu01 (``sudo hostnamectl set-hostname ubuntu01``).

  Si la conexión se queda en *Conectando* y no coge la IP fija, es porque la máquina trae del instalador el fichero ``/etc/netplan/00-installer-config.yaml`` con ``dhcp4: true``, que se impone a lo que pones en Configuración. Apártalo y aplica la red:

  .. code-block:: bash

    sudo mv /etc/netplan/00-installer-config.yaml /root/
    sudo netplan apply

* Añade el servidor en ``/etc/hosts``:

  .. code-block:: bash

    10.0.2.10  srv-tunombre.tunombre.local  srv-tunombre

  .. note::

     En Ubuntu los nombres que terminan en **.local** se buscan primero por **mDNS** (Avahi, la resolución de nombres sin servidor de las redes domésticas) y no en el DNS, así que el nombre del controlador de dominio puede no resolverse aunque el DNS sea el servidor. Ponerlo en ``/etc/hosts``, que se consulta antes, lo evita. Por esto Microsoft desaconseja usar ``.local`` en los dominios reales: lo habitual es un subdominio de un dominio propio (por ejemplo ``ad.empresa.es``) o ``.internal``, reservado para redes privadas.

* Pon **tunombre.local** como dominio de búsqueda de la conexión. Por el mismo motivo que en la nota anterior, Ubuntu no pregunta al DNS por los nombres ``.local``, y ``realm`` necesita preguntarle por el registro ``_ldap._tcp.tunombre.local`` para encontrar el controlador de dominio (sin esto, ``realm discover tunombre.local`` dice *No se ha encontrado el reino*):

  .. code-block:: bash

    sudo nmcli con mod netplan-enp0s3 ipv4.dns-search tunombre.local
    sudo nmcli con up netplan-enp0s3
    resolvectl query -t SRV _ldap._tcp.tunombre.local   # tiene que responder srv-tunombre.tunombre.local

* Sincroniza la hora de los dos ordenadores: Kerberos rechaza la autenticación si los relojes difieren más de unos minutos.

Instala los paquetes necesarios:

.. code-block:: bash

  apt install sssd-ad sssd-tools realmd adcli

  apt install krb5-user
  #Reino predeterminado de la versión 5 de Kerberos:
  Reino de Kerberos: TUNOMBRE.LOCAL
  Servidores : srv-tunombre.tunombre.local
  Servidor administrativo: srv-tunombre.tunombre.local

Deshabilitamos la resolución inversa de DNS (rdns = false) en ``/etc/krb5.conf``:

.. code-block:: bash

  grep -A2 "\[libdefaults\]" /etc/krb5.conf
  [libdefaults]
        default_realm = TUNOMBRE.LOCAL
        rdns = false

Añadimos nuestro Ubuntu al dominio:

.. code-block:: bash

  realm discover tunombre.local   # comprobamos que encuentra el dominio
  sudo realm join --user=Administrador -v tunombre.local
  realm list   # comprobamos que estamos en el dominio

Para que se cree el home de forma automática cuando el usuario inicia sesión (marcar la opción *Create home directory on login*):

.. code-block:: bash

  pam-auth-update

En el servidor, el equipo **UBUNTU01** aparecerá en el contenedor **Computers** de *Usuarios y equipos de Active Directory*.

Para entrar con un usuario del dominio, en la pantalla de inicio selecciona "¿No está en la lista?" y escribe el usuario con el dominio, por ejemplo **tunombreA1@tunombre.local**. También puedes conectarte por ssh desde otra máquina, por ejemplo desde PowerShell en WC1-tunombre: ``ssh tunombrea1@tunombre.local@10.0.2.20`` (desde bash también vale ``ssh 'tunombrea1@tunombre.local'@10.0.2.20``, pero en PowerShell las comillas dan error). Antes tienes que instalar el servidor ssh en ubuntu01, que Ubuntu Desktop no lo trae: ``sudo apt install openssh-server``.

Ayuda: usa ``kinit Administrador@TUNOMBRE.LOCAL`` para comprobar que Kerberos funciona y ``id tunombreA1@tunombre.local`` para comprobar que el cliente ve los usuarios del dominio. Puedes verificar la configuración DNS en ``/etc/resolv.conf``.

Sigue los pasos en el siguiente visor:

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso1.png
         :alt: Paso 1: Configuración, Red, IPv4

      **Paso 1:** En **Configuración/Red**, en la rueda de la conexión cableada, pestaña **IPv4**: método **Manual**, dirección **10.0.2.20**, máscara **255.255.255.0**, puerta de enlace **10.0.2.1** y DNS **10.0.2.10**. Pulsa **Aplicar** y apaga y enciende la conexión.

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso2.png
         :alt: Paso 2: Nombre y /etc/hosts

      **Paso 2:** Cambia el nombre con ``sudo hostnamectl set-hostname ubuntu01`` (cambia también ``Ubuntu16`` por ``ubuntu01`` en la línea ``127.0.1.1`` de ``/etc/hosts``) y añade el servidor al final de ``/etc/hosts``. El ``ping`` a **srv-tunombre.tunombre.local** tiene que responder.

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso3.png
         :alt: Paso 3: Instalar sssd, realmd y adcli

      **Paso 3:** ``sudo apt install sssd-ad sssd-tools realmd adcli``. Si se queda *Esperando el bloqueo de la caché*, es que Ubuntu se está actualizando solo: espera a que termine.

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso4.png
         :alt: Paso 4: krb5-user: reino

      **Paso 4:** ``sudo apt install krb5-user`` pregunta tres cosas. La primera, el reino: **TUNOMBRE.LOCAL**, en mayúsculas.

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

      **Paso 7:** Añade ``rdns = false`` en la sección ``[libdefaults]`` de ``/etc/krb5.conf`` (por ejemplo con ``sudo nano /etc/krb5.conf``) y compruébalo con ``grep``.

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso8.png
         :alt: Paso 8: Dominio de búsqueda

      **Paso 8:** Con el dominio de búsqueda **tunombre.local** puesto, ``resolvectl`` encuentra el registro ``_ldap._tcp.tunombre.local``, que apunta al controlador de dominio.

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso9.png
         :alt: Paso 9: realm discover

      **Paso 9:** ``realm discover tunombre.local`` encuentra el dominio: es un **active-directory** y todavía no estamos dentro (*configured: no*).

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso10.png
         :alt: Paso 10: realm join

      **Paso 10:** ``sudo realm join --user=Administrador -v tunombre.local`` pide la contraseña de Administrador del dominio (``@lumn0``). Crea la cuenta **UBUNTU01** en **Computers** y termina con *Successfully enrolled machine in realm*.

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso11.png
         :alt: Paso 11: realm list e id

      **Paso 11:** ``realm list`` ya dice *configured: kerberos-member*, y ``id tunombreA1@tunombre.local`` muestra el usuario del dominio y sus grupos (*usuarios del dominio* y *a*).

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso12.png
         :alt: Paso 12: kinit

      **Paso 12:** ``kinit Administrador@TUNOMBRE.LOCAL`` pide la contraseña y ``klist`` muestra el ticket de Kerberos: Kerberos funciona.

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso13.png
         :alt: Paso 13: pam-auth-update

      **Paso 13:** En ``sudo pam-auth-update`` baja con las flechas hasta **Create home directory on login**, márcala con la barra espaciadora y pulsa **Aceptar** (tabulador e Intro).

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso14.png
         :alt: Paso 14: Computers en el servidor

      **Paso 14:** En **SRV-tunombre**, en **Usuarios y equipos de Active Directory/Computers** (F5 para actualizar), aparece **UBUNTU01** junto a WC1-TUNOMBRE.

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

      **Paso 17:** Ya estás dentro con el usuario del dominio. Su home, ``/home/tunombrea1@tunombre.local``, se ha creado al entrar.

   .. container:: paso

      .. image:: imagenes/ad_ubuntu_paso18.png
         :alt: Paso 18: ssh desde WC1

      **Paso 18:** Desde PowerShell en **WC1-tunombre**: ``ssh tunombrea1@tunombre.local@10.0.2.20``, acepta la huella con **yes** y escribe la contraseña.

.. raw:: html

   <details class="entrega" id="entrega-unir-un-cliente-ubuntu-al-dominio"><summary>Entrega: Ejercicio: Unir un cliente Ubuntu al dominio Windows Server</summary>

Sube el **pantallazo**\ :sup:`1` de *Usuarios y equipos de Active Directory*, como este:

.. image:: imagenes/ubuntuADSRV.png

Tiene que verse el equipo **UBUNTU01** dentro de **Computers**.

Sube el **pantallazo**\ :sup:`2` del escritorio de Ubuntu con la sesión iniciada con un usuario del dominio, como este:

.. image:: imagenes/ubuntuAD.png
    :scale: 50%

Sube el **pantallazo**\ :sup:`3` de una conexión por ssh con un usuario del dominio, como este:

.. image:: imagenes/ubuntuADssh.png
    :scale: 50%

.. raw:: html

   </details>

Relación de confianza con otro dominio
--------------------------------------

Hasta ahora solo tenemos un dominio. Vamos a montar un segundo dominio, **tuapellido.local**, en otro servidor y a unir los dos con una **relación de confianza**: así un usuario de tuapellido.local podrá iniciar sesión en **WC1-tunombre**, que es un equipo de tunombre.local. Para este apartado solo necesitas encendidos **SRV-tunombre**, **SRV-tuapellido** y **WC1-tunombre** (ubuntu01 puede estar apagado).

Segundo servidor: tuapellido.local
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

* Crea un clon enlazado de :ref:`Windows Server 2025 <Caso práctico: Windows Server 2025>` llamado **SRV-tuapellido**, conectado a la misma **Red NAT**. Antes de arrancarlo, en **Configuración/Red** de VirtualBox desmarca **Cable conectado**: el clon arranca con el mismo nombre y la misma IP que la plantilla y chocaría con SRV-tunombre.
* **Generaliza** el clon con **Sysprep**. Como SRV-tunombre y SRV-tuapellido salen de la misma plantilla, los dos tienen el mismo SID de equipo, y al promoverlos los dos dominios tendrían el mismo SID de dominio: con SIDs repetidos el asistente de la confianza falla con **Acceso denegado**. Ejecuta ``C:\Windows\System32\Sysprep\sysprep.exe``, elige **Iniciar la Configuración rápida (OOBE) del sistema**, marca **Generalizar** y en **Opciones de apagado** elige **Reiniciar**:

  .. image:: imagenes/ad_confianza_sysprep.png
     :scale: 50%

  Al arrancar, completa la configuración inicial (región, licencia y contraseña del **Administrador**). Sysprep le pone un nombre aleatorio (WIN-...) y la red por DHCP: cámbiale el nombre a **SRV-tuapellido** y ponle la IP 10.0.2.30/24, puerta de enlace 10.0.2.1 y DNS 8.8.8.8. Después vuelve a marcar **Cable conectado**.
* Instala el rol **Servicios de dominio de Active Directory** y promuévelo a controlador de dominio igual que hiciste con SRV-tunombre (ver el apartado **Creación de un dominio** de este caso), pero con **Agregar un nuevo bosque** llamado **tuapellido.local** (nombre NetBIOS **TUAPELLIDO**).
* Cuando se reinicie, en **Usuarios y equipos de Active Directory** crea en **Users** el usuario **tuapellido1** con contraseña @lumn0T1 (la contraseña nunca expira).

Comprueba en los dos servidores que tienen la misma hora (``Get-Date``): la confianza usa **Kerberos**, que rechaza la autenticación si los relojes difieren más de 5 minutos.

Reenviadores condicionales
~~~~~~~~~~~~~~~~~~~~~~~~~~

Para crear la confianza, cada servidor tiene que encontrar al otro dominio **por su nombre**, y ahora no puede: SRV-tunombre es el DNS de tunombre.local y no sabe nada de tuapellido.local (y al revés). Compruébalo en SRV-tunombre:

.. code-block:: powershell

  nslookup tuapellido.local    # falla: no existe el dominio

La solución es un **reenviador condicional**: una regla del DNS que dice "las preguntas sobre el dominio X, pásaselas al servidor Y".

1. En **SRV-tunombre**, en **Administrador del servidor/Herramientas/DNS**, botón derecho del ratón sobre **Reenviadores condicionales/Nuevo reenviador condicional**: dominio DNS **tuapellido.local** y dirección IP del servidor maestro **10.0.2.30**.
#. En **SRV-tuapellido**, lo mismo al revés: dominio DNS **tunombre.local** y servidor maestro **10.0.2.10**.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_confianza_dns0.png
         :alt: Paso 1: nslookup falla

      **Paso 1:** En **SRV-tunombre**, ``nslookup tuapellido.local`` falla: su DNS no sabe nada de ese dominio.

   .. container:: paso

      .. image:: imagenes/ad_confianza_dns1.png
         :alt: Paso 2: Nuevo reenviador condicional

      **Paso 2:** En **Herramientas/DNS**, botón derecho del ratón sobre **Reenviadores condicionales/Nuevo reenviador condicional**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_dns2.png
         :alt: Paso 3: tuapellido.local y 10.0.2.30

      **Paso 3:** Dominio DNS **tuapellido.local** y dirección IP **10.0.2.30**. Puede salir una cruz roja con «El servidor con esta dirección IP no es autoritativo para la zona requerida»: no pasa nada, acepta igualmente.

   .. container:: paso

      .. image:: imagenes/ad_confianza_dns3.png
         :alt: Paso 4: Reenviador creado

      **Paso 4:** El reenviador **tuapellido.local** aparece dentro de **Reenviadores condicionales**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_dns4.png
         :alt: Paso 5: Reenviador en SRV-tuapellido

      **Paso 5:** En **SRV-tuapellido**, lo mismo al revés: **tunombre.local** con **10.0.2.10**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_dns5.png
         :alt: Paso 6: nslookup desde SRV-tunombre

      **Paso 6:** En **SRV-tunombre**, ``nslookup tuapellido.local`` ya responde con **10.0.2.30**. Con ``Get-Date`` comprueba también la hora.

   .. container:: paso

      .. image:: imagenes/ad_confianza_dns6.png
         :alt: Paso 7: nslookup desde SRV-tuapellido

      **Paso 7:** En **SRV-tuapellido**, ``nslookup tunombre.local`` responde con **10.0.2.10**, y la hora coincide con la de SRV-tunombre.

También se puede hacer con PowerShell:

.. code-block:: powershell

  # en SRV-tunombre
  Add-DnsServerConditionalForwarderZone -Name "tuapellido.local" -MasterServers 10.0.2.30
  # en SRV-tuapellido
  Add-DnsServerConditionalForwarderZone -Name "tunombre.local" -MasterServers 10.0.2.10

Comprueba que ahora resuelve: en SRV-tunombre ``nslookup tuapellido.local`` y en SRV-tuapellido ``nslookup tunombre.local``.

Crear la confianza
~~~~~~~~~~~~~~~~~~

1. En **SRV-tunombre**, abre **Administrador del servidor/Herramientas/Dominios y confianzas de Active Directory**.

#. Botón derecho del ratón sobre **tunombre.local/Propiedades**, pestaña **Confianzas**, botón **Nueva confianza**. En el asistente:

   * **Nombre de la confianza**: **tuapellido.local**.
   * **Tipo de confianza**: **Confianza de bosque**.
   * **Dirección de la confianza**: **Bidireccional**.
   * **Partes de la relación de confianza**: **Ambos, este dominio y el dominio especificado**. Te pedirá un usuario del otro dominio: **Administrador@tuapellido.local** y su contraseña.
   * **Nivel de autenticación de confianza saliente**: **Autenticación en todo el bosque**. Sale dos veces, una para el bosque local y otra para el bosque especificado.
   * **Confirmar confianza saliente** y **Confirmar confianza entrante**: **Sí, confirmar**.

#. Al terminar, en la pestaña **Confianzas** aparece **tuapellido.local** en las confianzas salientes y en las entrantes. Selecciónala, pulsa **Propiedades** y luego **Validar**. Te preguntará si quieres validar también la confianza entrante (**Sí**, con **Administrador@tuapellido.local**) y si quieres actualizar el enrutamiento de sufijos de nombre (**Sí**).

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf1.png
         :alt: Paso 1: Propiedades de tunombre.local

      **Paso 1:** En **Dominios y confianzas de Active Directory**, botón derecho del ratón sobre **tunombre.local/Propiedades**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf2.png
         :alt: Paso 2: Nueva confianza

      **Paso 2:** Pestaña **Confianzas**, botón **Nueva confianza**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf3.png
         :alt: Paso 3: Nombre de la confianza

      **Paso 3:** Nombre de la confianza: **tuapellido.local**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf4.png
         :alt: Paso 4: Confianza de bosque

      **Paso 4:** Tipo de confianza: **Confianza de bosque**.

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
         :alt: Paso 7: Credenciales del otro dominio

      **Paso 7:** Usuario del otro dominio: **Administrador@tuapellido.local** y su contraseña.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf8.png
         :alt: Paso 8: Autenticación bosque local

      **Paso 8:** Nivel de autenticación de confianza saliente del **bosque local**: **Autenticación en todo el bosque**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf9.png
         :alt: Paso 9: Autenticación bosque especificado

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
         :alt: Paso 14: Finalización

      **Paso 14:** «Se estableció y confirmó correctamente la relación de confianza». Pulsa **Finalizar**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf15.png
         :alt: Paso 15: Confianzas salientes y entrantes

      **Paso 15:** **tuapellido.local** aparece en las confianzas salientes y en las entrantes, de tipo **Bosque** y transitiva.

   .. container:: paso

      .. image:: imagenes/ad_confianza_cf16.png
         :alt: Paso 16: Validar

      **Paso 16:** Selecciona la saliente, pulsa **Propiedades** y luego **Validar**.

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

Iniciar sesión con un usuario del otro dominio
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

En **WC1-tunombre** (equipo de tunombre.local), en la pantalla de inicio elige **Otro usuario** y entra como **TUAPELLIDO\\tuapellido1** (o **tuapellido1@tuapellido.local**). Abre una terminal y ejecuta:

.. code-block:: powershell

  whoami
  hostname
  echo $env:LOGONSERVER

``whoami`` muestra el usuario de **tuapellido**, ``hostname`` el equipo de **tunombre**, y ``LOGONSERVER`` el controlador de dominio que ha validado al usuario: **SRV-TUAPELLIDO**, el de su dominio. WC1-tunombre solo tiene como DNS a SRV-tunombre, que gracias al reenviador condicional le ha dicho dónde está el controlador de tuapellido.local.

Carpeta compartida para usuarios del otro dominio
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

El uso más habitual de una confianza es dar acceso a recursos a usuarios del otro dominio. Vamos a crear en **SRV-tunombre** una carpeta compartida en la que puedan escribir los usuarios de tuapellido.local. Lo haremos como recomienda Microsoft con la estrategia **AGDLP**: las **cuentas** (A) van en un grupo **global** (G) de su dominio; ese grupo global se mete en un grupo de **dominio local** (DL) del dominio que tiene el recurso, y es a este grupo al que se le dan los **permisos** (P). Los grupos de dominio local son los únicos que pueden tener miembros de otros bosques.

1. En **SRV-tuapellido**, en **Usuarios y equipos de Active Directory**, crea en **Users** el grupo **G_Proyecto** (seguridad, ámbito **Global**) y mete en él a **tuapellido1**.

#. En **SRV-tunombre**, crea en la UO **Grupos** el grupo **DL_Proyecto** (seguridad, ámbito **Dominio local**). En sus propiedades, pestaña **Miembros**, pulsa **Agregar** y luego **Ubicaciones**: elige **tuapellido.local** (puede que te pida las credenciales de **TUAPELLIDO\\Administrador**). Escribe **G_Proyecto**, pulsa **Comprobar nombres** y acepta.

#. En **Usuarios y equipos de Active Directory** de SRV-tunombre, activa **Ver/Características avanzadas** y abre el contenedor **ForeignSecurityPrincipals**: aparece un objeto que representa a G_Proyecto. Es la forma que tiene un dominio de "apuntar" a un grupo o usuario de otro bosque.

#. En **SRV-tunombre** crea la carpeta **C:\\Proyecto** y compártela como **Proyecto**:

   * Permisos del recurso compartido (**Uso compartido avanzado/Permisos**): **Todos** con **Control total**.
   * Permisos NTFS (pestaña **Seguridad**): añade **DL_Proyecto** con **Modificar**.

#. En **WC1-tunombre**, cierra la sesión de tuapellido1 y vuelve a entrar (los grupos se cargan al iniciar sesión). Abre ``\\srv-tunombre\Proyecto`` en el Explorador de archivos y crea el fichero **tuapellido1.txt** (si el Explorador oculta las extensiones, escribe solo **tuapellido1**, o acabará llamándose tuapellido1.txt.txt). Comprueba en una terminal a qué grupos pertenece:

   .. code-block:: powershell

     whoami /groups | findstr Proyecto

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag1.png
         :alt: Paso 1: Grupo DL_Proyecto

      **Paso 1:** En **SRV-tunombre**, en la UO **Grupos**, nuevo grupo **DL_Proyecto**: ámbito **Dominio local**, tipo **Seguridad**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag2.png
         :alt: Paso 2: Ubicación tuapellido.local

      **Paso 2:** En **DL_Proyecto/Propiedades/Miembros/Agregar/Ubicaciones**, elige **tuapellido.local**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag3.png
         :alt: Paso 3: G_Proyecto

      **Paso 3:** Escribe **G_Proyecto** y pulsa **Comprobar nombres**: queda subrayado.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag4.png
         :alt: Paso 4: Miembros de DL_Proyecto

      **Paso 4:** En **Miembros** aparece **G_Proyecto** de **tuapellido.local/Users**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag5.png
         :alt: Paso 5: ForeignSecurityPrincipals

      **Paso 5:** Con **Ver/Características avanzadas**, en **ForeignSecurityPrincipals** aparece un objeto con el SID de G_Proyecto (**TUAPELLIDO\\G_Proyecto**).

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag6.png
         :alt: Paso 6: Carpeta C:\\Proyecto

      **Paso 6:** En **SRV-tunombre** crea la carpeta **C:\\Proyecto** y abre sus **Propiedades**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag7.png
         :alt: Paso 7: Pestaña Compartir

      **Paso 7:** Pestaña **Compartir**, botón **Uso compartido avanzado**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag8.png
         :alt: Paso 8: Compartir esta carpeta

      **Paso 8:** Marca **Compartir esta carpeta** (nombre **Proyecto**) y pulsa **Permisos**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag9.png
         :alt: Paso 9: Todos: Control total

      **Paso 9:** Permisos del recurso compartido: **Todos** con **Control total**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag10.png
         :alt: Paso 10: DL_Proyecto: Modificar

      **Paso 10:** Pestaña **Seguridad/Editar/Agregar**: **DL_Proyecto** con **Modificar**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag11.png
         :alt: Paso 11: Abrir el recurso

      **Paso 11:** En **WC1-tunombre**, con la sesión de tuapellido1, abre ``\\srv-tunombre\Proyecto``.

   .. container:: paso

      .. image:: imagenes/ad_confianza_ag12.png
         :alt: Paso 12: Fichero creado

      **Paso 12:** Crea el fichero **tuapellido1.txt**: tuapellido1 puede escribir gracias a DL_Proyecto.

.. raw:: html

   <details class="entrega" id="entrega-relacion-de-confianza"><summary>Entrega: Ejercicio AD: Relación de confianza</summary>

Sube el **pantallazo**\ :sup:`1` de **SRV-tunombre**, como este:

.. image:: imagenes/ad_confianza_entrega1.png
    :scale: 50%

en el que se vea:

* la pestaña **Confianzas** de tunombre.local con **tuapellido.local** en las confianzas salientes y en las entrantes,
* la salida de ``Get-ADTrust -Filter * | Format-List Name, Direction, ForestTransitive``.

Sube el **pantallazo**\ :sup:`2` de **WC1-tunombre** con la sesión iniciada como **TUAPELLIDO\\tuapellido1** y la salida de ``whoami``, ``hostname`` y ``echo $env:LOGONSERVER``, como este:

.. image:: imagenes/ad_confianza_entrega2.png
    :scale: 50%

Sube el **pantallazo**\ :sup:`3` de **WC1-tunombre** con la sesión de **TUAPELLIDO\\tuapellido1** en el que se vea la carpeta ``\\srv-tunombre\Proyecto`` con el fichero **tuapellido1.txt** y la salida de ``whoami /groups | findstr Proyecto``, como este:

.. image:: imagenes/ad_confianza_entrega3.png
    :scale: 50%

.. raw:: html

   </details>

Ejercicio voluntario: autenticación selectiva
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Con **Autenticación en todo el bosque**, cualquier usuario de tuapellido.local puede validarse en cualquier equipo de tunombre.local (otra cosa es que luego tenga permisos). Con **autenticación selectiva** solo puede hacerlo en los equipos que le indiquemos.

1. En **SRV-tunombre**, en **Dominios y confianzas de Active Directory**, abre **tunombre.local/Propiedades/Confianzas**, selecciona **tuapellido.local** en las **confianzas salientes** y pulsa **Propiedades**. En la pestaña **Autenticación** elige **Autenticación selectiva**.

#. En **WC1-tunombre**, con la sesión de **TUAPELLIDO\\tuapellido1**, intenta conectarte a la carpeta compartida:

   .. code-block:: powershell

     klist purge
     net use \\srv-tunombre\Proyecto

   Falla con el **error 1935**: el equipo está protegido por un **firewall de autenticación**. Si cierras la sesión y vuelves a entrar, puede que WC1-tunombre te deje entrar igualmente porque guarda en caché las credenciales del último inicio de sesión; el acceso por red, en cambio, sí se corta.

#. En **Usuarios y equipos de Active Directory** de SRV-tunombre (con **Ver/Características avanzadas** activado), abre **Domain Controllers**, propiedades de **SRV-TUNOMBRE**, pestaña **Seguridad**, **Agregar** (ubicación **tuapellido.local**) a **tuapellido1** y márcale el permiso **Permiso para autenticar**.

#. Repite en WC1-tunombre el ``klist purge`` y el ``net use``: ahora sí se conecta y ``dir \\srv-tunombre\Proyecto`` muestra el fichero.

.. container:: visor-pasos

   .. container:: paso

      .. image:: imagenes/ad_confianza_sel1.png
         :alt: Paso 1: Autenticación selectiva

      **Paso 1:** En las propiedades de la confianza saliente, pestaña **Autenticación**, elige **Autenticación selectiva**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_sel2.png
         :alt: Paso 2: Error 1935

      **Paso 2:** Desde WC1-tunombre, ``net use \\srv-tunombre\Proyecto`` da el **error 1935** (firewall de autenticación).

   .. container:: paso

      .. image:: imagenes/ad_confianza_sel3.png
         :alt: Paso 3: Permiso para autenticar

      **Paso 3:** En la pestaña **Seguridad** de **SRV-TUNOMBRE**, **tuapellido1** con **Permiso para autenticar**.

   .. container:: paso

      .. image:: imagenes/ad_confianza_sel4.png
         :alt: Paso 4: Acceso permitido

      **Paso 4:** Tras ``klist purge``, ``net use`` se conecta y ``dir`` muestra **tuapellido1.txt**.

Cuando termines, vuelve a poner **Autenticación en todo el bosque** (o, en PowerShell, ``netdom trust tunombre.local /domain:tuapellido.local /SelectiveAuth:No``).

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

.. raw:: html

   <style>
   details.entrega{border:1px solid #ddd;border-left:4px solid #2a7ab0;border-radius:6px;margin:1em 0;padding:.3em 1em}
   details.entrega>summary{cursor:pointer;padding:.2em 0;font-weight:bold;color:#2a7ab0}
   details.entrega[open]>summary{border-bottom:1px solid #ddd;margin-bottom:.8em}
   </style>
   <script>
   function abrirEntrega(){var e=location.hash&&document.getElementById(decodeURIComponent(location.hash.slice(1)));if(e&&e.tagName==='DETAILS'){e.open=true;e.scrollIntoView();}}
   window.addEventListener('hashchange',abrirEntrega);document.addEventListener('DOMContentLoaded',abrirEntrega);
   </script>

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
