*****************************
Cuestionario Windows (local)
*****************************

Repaso de :doc:`02_configuracion`, :doc:`03_usuarios_grupos`, :doc:`03b_permisos_ntfs` y :doc:`04_arranque`, y de sus ejercicios.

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
        (x) msinfo32
        ( ) dxdiag
        ( ) taskmgr
        ( ) winver
      - 4. ¿Qué comando abre la herramienta de diagnóstico de DirectX?
        (x) dxdiag
        ( ) msinfo32
        ( ) devmgmt.msc
        ( ) perfmon
      - 5. ¿Para qué sirve WinDirStat?
        ( ) Para medir la velocidad del procesador
        (x) Para ver qué es lo que más ocupa en las unidades de disco
        ( ) Para desfragmentar el disco
        ( ) Para hacer copias de seguridad

   2. Escritorio y explorador:
      - 1. ¿Qué comando abre la calculadora?
        (x) calc.exe
        ( ) notepad.exe
        ( ) mspaint.exe
        ( ) charmap.exe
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
        (x) hostname
        ( ) whoami
        ( ) ipconfig
        ( ) net user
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
        (x) query session
        ( ) whoami /groups
        ( ) net session list
        ( ) tasklist
      - 6. ¿Qué comando abre el cortafuegos de Windows con seguridad avanzada?
        (x) wf.msc
        ( ) firewall.cpl
        ( ) secpol.msc
        ( ) services.msc
      - 7. ¿Qué comando abre la Conexión a Escritorio remoto?
        (x) mstsc
        ( ) mmc
        ( ) msra
        ( ) rdp.exe
      - 8. ¿En qué puerto escucha el escritorio remoto?
        (x) 3389
        ( ) 22
        ( ) 445
        ( ) 80
      - 9. ¿Qué comando vacía la caché DNS del equipo?
        (x) ipconfig /flushdns
        ( ) ipconfig /release
        ( ) ipconfig /renew
        ( ) ipconfig /all
      - 10. Con la máquina virtual en NAT, ¿qué hay que configurar en VirtualBox para conectarse a ella desde el anfitrión?
        ( ) Un adaptador puente
        (x) Un reenvío de puertos
        ( ) Una IP estática en el anfitrión
        ( ) Nada, el anfitrión llega directamente

   4. Discos y copias de seguridad:
      - 1. ¿Qué comando abre la Administración de discos?
        (x) diskmgmt.msc
        ( ) diskpart.msc
        ( ) compmgmt.cpl
        ( ) devmgmt.msc
      - 2. ¿Qué herramienta de línea de comandos se usa para crear y formatear particiones?
        (x) diskpart
        ( ) format
        ( ) chkdsk
        ( ) fdisk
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
        (x) pnputil
        ( ) dism /online
        ( ) devmgmt.msc
        ( ) sfc /scannow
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
        (x) manage-bde
        ( ) bitlocker.exe
        ( ) cipher
        ( ) diskpart

   5. Recuperación y registro:
      - 1. ¿Los puntos de restauración afectan a los archivos personales?
        ( ) Sí, los borran
        ( ) Sí, los devuelven a la fecha del punto
        (x) No, solo devuelven el sistema (programas, controladores y registro) a la fecha del punto
      - 2. ¿Qué comando abre el asistente para restaurar el sistema a un punto anterior?
        (x) rstrui
        ( ) regedit
        ( ) msconfig
        ( ) sysdm.cpl /restore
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
        (x) reg export
        ( ) reg save
        ( ) reg query
        ( ) reg import
      - 10. ¿Cómo se llama en el disco la carpeta que el explorador muestra como Descargas?
        (x) Downloads
        ( ) Descargas
        ( ) Download
        ( ) My Downloads

   6. Usuarios y grupos:
      - 1. ¿Qué comando abre la consola Usuarios y grupos locales?
        (x) lusrmgr.msc
        ( ) compmgmt.cpl
        ( ) secpol.msc
        ( ) netplwiz.msc
      - 2. ¿Qué no se puede hacer desde Configuración / Cuentas y sí desde lusrmgr.msc?
        ( ) Crear un usuario local
        (x) Crear un grupo
        ( ) Cambiar un usuario a administrador
        ( ) Quitar un usuario
      - 3. ¿Qué dos cuentas predefinidas trae Windows, deshabilitadas por defecto?
        ( ) root y guest
        (x) Administrador e Invitado
        ( ) SYSTEM y Todos
        ( ) Usuarios y Administradores
      - 4. Un usuario del grupo Administradores abre un programa que necesita privilegios de administrador. ¿Qué pasa?
        ( ) Se ejecuta sin preguntar, porque es administrador
        ( ) No se puede ejecutar si no inicia sesión como Administrador
        (x) El control de cuentas de usuario (UAC) oscurece la pantalla y pide confirmación
        ( ) Le pide la contraseña de otro administrador
      - 5. ¿Qué comando mete al usuario maria en el grupo profes?
        (x) net localgroup profes maria /add
        ( ) net user maria profes /add
        ( ) net group maria profes /add
        ( ) net localgroup maria profes /add
      - 6. ¿Qué comando muestra los grupos a los que pertenece el usuario que tiene la sesión iniciada?
        (x) whoami /groups
        ( ) whoami
        ( ) net localgroup
        ( ) net user /groups
      - 7. Metes en un grupo a un usuario que tiene la sesión iniciada. ¿Cuándo tiene los permisos del grupo?
        ( ) En ese mismo momento
        (x) Cuando cierra la sesión y vuelve a entrar
        ( ) Cuando cambia la contraseña
        ( ) Nunca, hay que borrarlo y volver a crearlo
      - 8. ¿En qué carpeta se guardan los perfiles de los usuarios (el explorador la muestra como Usuarios)?
        (x) C:\Users
        ( ) C:\Windows\Users
        ( ) C:\Documents and Settings
        ( ) C:\ProgramData\Users
      - 9. ¿Qué tipo de perfil pierde los cambios del usuario al cerrar la sesión, y se usa por ejemplo en las aulas?
        ( ) Local
        ( ) Móvil
        (x) Obligatorio
        ( ) Temporal
      - 10. ¿Qué consola configura las directivas de contraseñas y de bloqueo de cuenta?
        (x) secpol.msc
        ( ) lusrmgr.msc
        ( ) gpedit.cpl
        ( ) services.msc
      - 11. Con la longitud mínima en 8 caracteres y los requisitos de complejidad habilitados, ¿por qué no se acepta @lumn0 como contraseña nueva?
        ( ) Porque no tiene mayúsculas
        ( ) Porque tiene un símbolo
        (x) Porque solo tiene 6 caracteres
        ( ) Porque contiene el nombre del usuario
      - 12. Activas una longitud mínima de 8 caracteres. ¿Qué pasa con un usuario que ya tenía una contraseña de 6?
        ( ) Su cuenta se bloquea
        ( ) Windows le borra la contraseña
        (x) Sigue entrando con ella hasta que la cambie
        ( ) No puede volver a iniciar sesión
      - 13. ¿Cómo desbloquea un administrador una cuenta bloqueada por demasiados intentos fallidos?
        ( ) Borrando y creando de nuevo la cuenta
        (x) En lusrmgr.msc, desmarcando La cuenta está bloqueada en las propiedades del usuario
        ( ) Reiniciando el equipo
        ( ) Con net accounts /lockoutthreshold:0

   7. Permisos NTFS y carpetas compartidas:
      - 1. ¿En qué pestaña de las propiedades de una carpeta se configuran los permisos NTFS?
        ( ) General
        ( ) Compartir
        (x) Seguridad
        ( ) Personalizar
      - 2. Ana está en el grupo A, con Lectura sobre una carpeta, y en el grupo B, con Modificar. ¿Qué puede hacer en la carpeta?
        ( ) Solo leer, porque se aplica el permiso más restrictivo
        (x) Modificar, porque los permisos de sus grupos se suman
        ( ) Nada, porque los permisos se anulan
        ( ) Depende del grupo que se creó primero
      - 3. Ana está en un grupo con Lectura y escritura, pero su usuario tiene Denegar en Escritura. ¿Qué puede hacer?
        ( ) Leer y escribir, porque el grupo se lo permite
        (x) Solo leer, porque Denegar tiene prioridad sobre Permitir
        ( ) Nada, porque Denegar quita todos los permisos
        ( ) Escribir, pero no leer
      - 4. Un recurso compartido da Leer a Todos y los permisos NTFS dan Modificar a Ana. ¿Qué puede hacer Ana entrando por red?
        (x) Solo leer, porque por red se aplica el más restrictivo de los dos
        ( ) Modificar, porque los permisos NTFS ganan
        ( ) Modificar, porque los permisos se suman
        ( ) Nada
      - 5. Con los mismos permisos (Leer en el recurso compartido y Modificar en NTFS), ¿qué puede hacer Ana sentada en el equipo?
        ( ) Solo leer
        (x) Modificar, porque los permisos del recurso compartido solo cuentan por red
        ( ) Nada, porque no ha entrado por red
        ( ) Control total
      - 6. ¿Qué permisos tiene por defecto un archivo nuevo que creas dentro de una carpeta?
        ( ) Ninguno, hay que ponérselos
        ( ) Control total para Todos
        (x) Los que hereda de la carpeta que lo contiene
        ( ) Solo los del propietario
      - 7. Un usuario estándar intenta abrir la carpeta personal de otro usuario, en C:\Users. ¿Qué pasa?
        ( ) Entra, porque todos los usuarios son del grupo Usuarios
        (x) Le sale que no tiene permiso: la carpeta personal solo es accesible para su dueño, los administradores y SYSTEM
        ( ) Entra, pero solo puede leer
        ( ) La carpeta no aparece
      - 8. ¿Dónde se comprueba lo que puede hacer realmente un usuario con un archivo o carpeta, sumando sus grupos y las denegaciones?
        ( ) En lusrmgr.msc, en las propiedades del usuario
        ( ) En la pestaña Compartir
        (x) En Seguridad / Opciones avanzadas / Acceso efectivo
        ( ) Con whoami /groups
      - 9. ¿Cómo se escribe la ruta de red de un recurso compartido?
        ( ) //equipo/recurso
        (x) \\equipo\recurso
        ( ) smb:equipo:recurso
        ( ) C:\equipo\recurso
      - 10. ¿Qué tienen en común los recursos compartidos C$ y ADMIN$?
        ( ) Son los que crea el usuario
        (x) Son recursos administrativos ocultos: el $ hace que no aparezcan al explorar la red
        ( ) Solo funcionan en Linux
        ( ) Son unidades de red de otro equipo
      - 11. ¿Qué comando lista los recursos compartidos del equipo?
        (x) net share
        ( ) net use
        ( ) net view
        ( ) net localgroup
      - 12. Te conectas a una carpeta compartida y marcas Recordar mis credenciales. ¿Qué pasa la próxima vez?
        (x) Windows entra con el mismo usuario sin preguntar, así que para probar otro usuario hay que borrar las credenciales guardadas
        ( ) Pide otra vez el usuario y la contraseña
        ( ) Entra como Invitado
        ( ) La carpeta deja de estar compartida
      - 13. En icacls, ¿qué letra corresponde al permiso Control total?
        (x) F
        ( ) C
        ( ) M
        ( ) T

   8. Servicios y arranque:
      - 1. ¿Qué comando abre la consola de servicios?
        (x) services.msc
        ( ) msconfig
        ( ) taskmgr
        ( ) compmgmt.cpl
      - 2. ¿Qué diferencia hay entre un servicio y un programa de inicio?
        (x) El servicio arranca con el equipo, sin ventana y antes de que nadie inicie sesión; el programa de inicio se abre cuando el usuario inicia sesión
        ( ) Ninguna, son lo mismo
        ( ) El servicio solo se ejecuta como administrador
        ( ) El programa de inicio arranca antes que los servicios
      - 3. La Cola de impresión tiene el tipo de inicio Automático. La paras con Detener y reinicias el equipo. ¿En qué estado queda?
        ( ) Detenida, porque la paraste
        (x) En ejecución, porque su tipo de inicio sigue siendo Automático
        ( ) Deshabilitada
        ( ) Pausada
      - 4. Un servicio tiene el tipo de inicio Deshabilitado. ¿Qué pasa si pulsas Iniciar en sus propiedades?
        ( ) Arranca y se queda en ejecución hasta reiniciar
        (x) No se puede: el botón Iniciar está desactivado hasta que cambies el tipo de inicio
        ( ) Arranca y cambia solo a Automático
        ( ) Se borra el servicio
      - 5. Detienes un servicio del que dependen otros. ¿Qué pasa con los que dependen de él?
        ( ) Siguen funcionando igual
        (x) Windows avisa de que también se van a detener
        ( ) Se deshabilitan para siempre
        ( ) Se reinicia el equipo
      - 6. ¿Qué abre shell:startup en el cuadro Ejecutar?
        ( ) La carpeta de programas instalados
        (x) La carpeta de inicio del usuario: los accesos directos que hay en ella se abren al iniciar sesión
        ( ) El Administrador de tareas
        ( ) msconfig
      - 7. ¿En qué clave del registro se ponen los programas que se abren al iniciar sesión el usuario actual?
        ( ) HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services
        (x) HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run
        ( ) HKEY_CLASSES_ROOT\Directory\Background\shell
        ( ) HKEY_CURRENT_USER\Control Panel\Desktop
      - 8. ¿En qué orden pasa el arranque de Windows?
        ( ) bootmgr, firmware, winload, inicio del sistema
        (x) Firmware (BIOS/UEFI), bootmgr, winload, inicio del sistema
        ( ) Firmware, winload, bootmgr, inicio del sistema
        ( ) winload, firmware, bootmgr, inicio del sistema
      - 9. ¿Qué hace el Administrador de arranque de Windows (bootmgr)?
        ( ) Comprueba el hardware (POST)
        (x) Lee el BCD y, si hay varios sistemas, muestra el menú para elegir
        ( ) Carga el núcleo y los controladores
        ( ) Muestra la pantalla de inicio de sesión
      - 10. ¿Cómo se llama el cargador de Windows en un equipo con UEFI, el que carga el núcleo?
        (x) winload.efi
        ( ) winload.exe
        ( ) bootmgr.exe
        ( ) ntoskrnl.efi
      - 11. ¿Qué comando muestra y modifica el BCD?
        (x) bcdedit
        ( ) msconfig
        ( ) bootrec
        ( ) diskpart
      - 12. ¿Qué comprueba el arranque seguro (Secure Boot)?
        ( ) Que la contraseña del usuario sea segura
        ( ) Que no haya virus en el disco
        (x) Que el gestor de arranque esté firmado digitalmente antes de ejecutarlo
        ( ) Que la BIOS esté actualizada
      - 13. ¿Qué opción de Arranque a prueba de errores de msconfig arranca con una consola en lugar del escritorio?
        ( ) Mínimo
        (x) Shell alterno
        ( ) Red
        ( ) Reparar Active Directory
      - 14. Marcas Arranque a prueba de errores en msconfig y reinicias. ¿Qué pasa en los siguientes reinicios?
        ( ) Vuelve al arranque normal
        (x) Sigue arrancando en modo seguro hasta que desmarques la opción
        ( ) Arranca en modo seguro una sola vez más
        ( ) Arranca en el entorno de recuperación
      - 15. ¿Cómo se llega a Configuración de inicio, desde donde se elige el modo seguro con F4, aunque Windows no arranque bien?
        ( ) Con msconfig
        (x) Desde el entorno de recuperación (WinRE), por ejemplo pulsando Mayús mientras se pulsa Reiniciar
        ( ) Con services.msc
        ( ) Pulsando Ctrl+Alt+Supr en el inicio de sesión
      - 16. ¿En qué archivo guarda Windows la lista de controladores cargados cuando activas Registro de arranque en msconfig?
        (x) ntbtlog.txt
        ( ) boot.ini
        ( ) setupact.log
        ( ) bootlog.dat
