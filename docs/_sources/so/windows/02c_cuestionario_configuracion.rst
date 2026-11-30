************************************
Cuestionario configuración Windows
************************************

.. cuestionario::

   1. Información del sistema y rendimiento:
      - 1. ¿Con qué combinación de teclas se abre directamente el Administrador de tareas?
        ( ) Ctrl+Alt+Supr
        (x) Ctrl+Mayús+Esc
        ( ) Win+R
        ( ) Alt+F4
      - 2. ¿En qué pestaña del Administrador de tareas ves el uso de la CPU, la memoria, el disco y la red durante el último minuto?
        ( ) Procesos
        (x) Rendimiento
        ( ) Usuarios
        ( ) Servicios
      - 3. ¿Qué comando abre la información del sistema, donde aparecen el procesador, la versión de la BIOS y la memoria física?
        = msinfo32
      - 4. ¿Qué comando abre la herramienta de diagnóstico de DirectX?
        = dxdiag
      - 5. ¿Para qué sirve WinDirStat?
        ( ) Para medir la velocidad del procesador
        (x) Para ver qué es lo que más ocupa en las unidades de disco
        ( ) Para desfragmentar el disco
        ( ) Para hacer copias de seguridad

   2. Escritorio y explorador:
      - 1. ¿Qué comando abre la calculadora?
        = calc.exe | calc
      - 2. En el explorador, ¿qué búsqueda encuentra los archivos de más de 100 MB?
        (x) System.Size: > 100 MB
        ( ) size > 100
        ( ) *.100MB
        ( ) dir /s 100MB
      - 3. En el explorador, ¿qué búsqueda encuentra los archivos que empiezan por An y acaban por dat?
        ( ) An?dat
        (x) "An*dat"
        ( ) An+dat
        ( ) System.Name: An dat
      - 4. ¿Qué pasa si borras una carpeta con Mayús+Supr?
        ( ) Va a la papelera, como con Supr
        (x) Se borra sin pasar por la papelera, así que no se puede restaurar desde ella
        ( ) Se mueve a la unidad E:
        ( ) Se oculta, pero no se borra

   3. Equipo y red:
      - 1. ¿Qué comando muestra el nombre del equipo?
        = hostname
      - 2. ¿Qué hay que hacer después de cambiar el nombre del equipo para que se aplique?
        ( ) Cerrar la sesión
        (x) Reiniciar el equipo
        ( ) Nada, se aplica al momento
        ( ) Ejecutar ipconfig
      - 3. En los grupos de trabajo, ¿cómo se gestionan los usuarios y los permisos?
        ( ) De forma centralizada, en un servidor
        (x) De forma local, en cada uno de los equipos del grupo
        ( ) Desde el router
        ( ) No hay usuarios en un grupo de trabajo
      - 4. ¿Qué modo de red tiene que tener la máquina virtual para estar en la misma red que los ordenadores de clase?
        ( ) NAT
        (x) Adaptador puente
        ( ) Red interna
        ( ) No conectado
      - 5. ¿Qué comando muestra las sesiones abiertas en el equipo, por ejemplo la del escritorio remoto?
        = query session
      - 6. ¿Qué comando abre el cortafuegos de Windows con seguridad avanzada?
        = wf.msc
      - 7. ¿Qué comando abre la Conexión a Escritorio remoto?
        = mstsc | mstsc.exe
      - 8. ¿En qué puerto escucha el escritorio remoto?
        = 3389
      - 9. ¿Qué comando vacía la caché DNS del equipo?
        = ipconfig /flushdns
      - 10. Con la máquina virtual en NAT, ¿qué hay que configurar en VirtualBox para conectarse a ella desde el anfitrión?
        ( ) Un adaptador puente
        (x) Un reenvío de puertos
        ( ) Una IP estática en el anfitrión
        ( ) Nada, el anfitrión llega directamente

   4. Discos y copias de seguridad:
      - 1. ¿Qué comando abre la Administración de discos?
        = diskmgmt.msc
      - 2. ¿Qué herramienta de línea de comandos se usa para crear y formatear particiones?
        = diskpart
      - 3. ¿Qué hace el Historial de archivos?
        ( ) Copia todo el sistema operativo en una imagen
        (x) Hace copias de los archivos personales en otra unidad para poder recuperarlos
        ( ) Guarda el historial de navegación
        ( ) Crea puntos de restauración
      - 4. ¿Qué controladores exporta DISM con /export-driver?
        ( ) Todos los controladores del sistema
        ( ) Solo los de Microsoft
        (x) Solo los de terceros, no los de Microsoft
        ( ) Solo los de la tarjeta gráfica
      - 5. ¿Qué diferencia hay entre una imagen del sistema y el Historial de archivos?
        (x) La imagen copia la unidad entera para recuperarla completa; el Historial guarda versiones de los archivos personales
        ( ) Ninguna, las dos copian solo los archivos personales
        ( ) La imagen solo guarda el registro
        ( ) El Historial copia también los programas instalados
      - 6. ¿Qué comando instala los controladores que se exportaron con DISM?
        = pnputil
      - 7. ¿Cuál de estas cosas NO mejora al instalar las Guest Additions?
        ( ) La resolución de la pantalla se ajusta al tamaño de la ventana
        ( ) Se puede compartir el portapapeles con el anfitrión
        ( ) El ratón pasa entre el anfitrión y la máquina virtual sin capturarlo
        (x) Windows queda activado
      - 8. Si olvidas la contraseña de una unidad cifrada con BitLocker, ¿cómo la desbloqueas?
        ( ) No se puede desbloquear de ninguna forma
        (x) Con la clave de recuperación de 48 dígitos
        ( ) Sacando el disco y conectándolo a otro equipo
        ( ) Con la contraseña del usuario de Windows
      - 9. ¿Qué comando gestiona BitLocker desde la línea de comandos?
        = manage-bde | manage-bde.exe

   5. Recuperación y registro:
      - 1. ¿Los puntos de restauración afectan a los archivos personales?
        ( ) Sí, los borran
        ( ) Sí, los devuelven a la fecha del punto
        (x) No, solo devuelven el sistema (programas, controladores y registro) a la fecha del punto
      - 2. ¿Qué comando abre el asistente para restaurar el sistema a un punto anterior?
        = rstrui | rstrui.exe
      - 3. ¿Qué rama del registro guarda la configuración del usuario que tiene la sesión iniciada?
        ( ) HKEY_LOCAL_MACHINE
        (x) HKEY_CURRENT_USER
        ( ) HKEY_CLASSES_ROOT
        ( ) HKEY_CURRENT_CONFIG
      - 4. ¿Qué rama del registro guarda la configuración del equipo, para todos los usuarios?
        (x) HKEY_LOCAL_MACHINE
        ( ) HKEY_CURRENT_USER
        ( ) HKEY_USERS
        ( ) HKEY_CLASSES_ROOT
      - 5. ¿Cómo se hace una copia de seguridad del registro en regedit?
        ( ) Archivo / Importar
        (x) Archivo / Exportar
        ( ) Edición / Buscar
        ( ) Ver / Actualizar
      - 6. ¿Qué hay que activar en la unidad C: la primera vez para poder crear puntos de restauración?
        ( ) BitLocker
        (x) La protección del sistema
        ( ) El Historial de archivos
        ( ) La imagen del sistema
      - 7. ¿Por qué un programa instalado solo para tu usuario no desaparece al restaurar un punto de restauración?
        ( ) Porque los programas nunca se ven afectados
        (x) Porque se instala en tu carpeta personal, y la restauración no toca los archivos personales
        ( ) Porque se instala en otra unidad
        ( ) Porque no modifica el registro
      - 8. En el registro, cada opción del menú contextual tiene una subclave command. ¿Qué indica su valor?
        ( ) El nombre que aparece en el menú
        (x) El programa que se ejecuta al elegir esa opción
        ( ) El icono de la opción
        ( ) El usuario que puede usarla
      - 9. ¿Qué comando exporta una clave del registro a un archivo .reg?
        = reg export
      - 10. ¿Cómo se llama en el disco la carpeta que el explorador muestra como Descargas?
        = Downloads
