*************************
Cuestionario Windows (AD)
*************************

Repaso de :doc:`07_AD_DS` y de los casos prácticos :doc:`08_Caso_practico_AD`, :doc:`08_Caso_practico_AD_rednat` y :doc:`09_Caso_practico_AD_sin_GUI`.

.. cuestionario::

   1. Estructura de Active Directory:
      - 1. ¿Cuál es el nivel más alto de la estructura de Active Directory y el verdadero límite de seguridad?
        ( ) El dominio
        ( ) El árbol
        (x) El bosque
        ( ) La unidad organizativa
      - 2. ¿Qué comparten todos los dominios de un mismo bosque?
        ( ) Las mismas contraseñas de los usuarios
        (x) El esquema, la configuración y el catálogo global
        ( ) El mismo nombre NetBIOS
        ( ) Las mismas unidades organizativas
      - 3. ventas.empresa.local es un subdominio de empresa.local. ¿Cómo se llama el conjunto de dominios con nombres contiguos como estos?
        ( ) Bosque
        (x) Árbol
        ( ) Sitio
        ( ) Contenedor
      - 4. ¿Qué diferencia práctica hay entre una unidad organizativa y un contenedor como Users o Computers?
        ( ) En un contenedor no puede haber usuarios
        ( ) Los contenedores solo existen en los controladores de dominio
        (x) A un contenedor no se le puede vincular una GPO ni delegar su administración; a una OU, sí
        ( ) No hay ninguna diferencia
      - 5. ¿En qué contenedor aparecen los equipos recién unidos al dominio?
        ( ) Users
        (x) Computers
        ( ) Builtin
        ( ) Domain Controllers
      - 6. ¿Cuál es el nombre LDAP (DN) de la UO Administración de Barcelona en el caso de red NAT?
        ( ) DC=Administración,DC=Barcelona,DC=Oficinas,DC=tunombre,DC=empresa,DC=local
        ( ) OU=Oficinas,OU=Barcelona,OU=Administración,DC=tunombre,DC=empresa,DC=local
        (x) OU=Administración,OU=Barcelona,OU=Oficinas,DC=tunombre,DC=empresa,DC=local
        ( ) CN=Administración,CN=Barcelona,DC=tunombre.empresa.local
      - 7. En un nombre LDAP, ¿qué significa DC?
        ( ) Domain Controller
        (x) Domain Component, cada parte del nombre del dominio
        ( ) Directory Container
        ( ) Default Computer
      - 8. ¿Cuál de estos es el formato UPN para iniciar sesión?
        ( ) TUNOMBRE\E01_tunombre
        (x) E01_tunombre@tunombre.empresa.local
        ( ) CN=E01_tunombre,OU=Empleados
        ( ) \\tunombre.empresa.local\E01_tunombre
      - 9. ¿Cuántos caracteres puede tener como mucho el nombre NetBIOS del dominio?
        ( ) 8
        (x) 15
        ( ) 20
        ( ) 63
      - 10. ¿Qué hay que activar en Usuarios y equipos de Active Directory para ver la pestaña **Objeto** y contenedores como LostAndFound?
        ( ) Ver/Filtrar opciones
        (x) Ver/Características avanzadas
        ( ) Ver/Usuarios, contactos, grupos y equipos como contenedores
        ( ) Acción/Actualizar

   2. Controladores de dominio, DNS y DHCP:
      - 1. ¿Qué protocolo usa el controlador de dominio para autenticar a los usuarios con tickets?
        ( ) NTLM
        ( ) LDAP
        (x) Kerberos
        ( ) RADIUS
      - 2. ¿Cuántos minutos de diferencia de hora admite como mucho Kerberos entre un equipo y el controlador de dominio?
        ( ) 1
        (x) 5
        ( ) 15
        ( ) 60
      - 3. ¿Cómo localizan los clientes a su controlador de dominio?
        ( ) Por difusión NetBIOS
        (x) Con registros SRV del DNS, por eso el DNS de los clientes tiene que ser el servidor
        ( ) Con el DHCP
        ( ) Escribiendo la IP del controlador en el archivo hosts
      - 4. Con la opción por defecto **Solo con seguridad** de la zona DNS del dominio, ¿quién puede registrar su nombre en el DNS?
        ( ) Cualquier equipo de la red
        ( ) Solo el administrador
        (x) Solo los equipos miembros del dominio
        ( ) Nadie: hay que crear los registros a mano
      - 5. ¿Qué es el catálogo global?
        ( ) La lista de GPO del dominio
        (x) Un controlador de dominio que guarda además una copia parcial de todos los objetos del bosque
        ( ) El contenedor donde se guardan los objetos borrados
        ( ) La carpeta SYSVOL
      - 6. ¿Qué representa un sitio en Active Directory?
        ( ) Una página web del dominio
        ( ) Un dominio dentro de un bosque
        (x) Una ubicación física con buena conexión entre sus equipos
        ( ) Un grupo de unidades organizativas
      - 7. ¿Por qué hay que **autorizar** el servidor DHCP en Active Directory?
        ( ) Para que el DHCP pueda dar IP fuera de la red interna
        (x) Porque en un dominio un DHCP sin autorizar no reparte direcciones, y así nadie puede montar un DHCP pirata
        ( ) Para que los clientes se unan solos al dominio
        ( ) Para crear las reservas
      - 8. ¿A qué asocia una reserva de DHCP la dirección IP?
        ( ) Al nombre del equipo
        ( ) Al usuario que inicia sesión
        (x) A la dirección MAC de la tarjeta de red
        ( ) A la cuenta de equipo del dominio
      - 9. En el caso de red NAT, ¿por qué se desmarca **RedNAT** en los enlaces del servidor DHCP?
        ( ) Porque esa tarjeta no tiene IP fija
        (x) Porque en la red NAT ya reparte IP VirtualBox y nuestro DHCP solo debe dar servicio en la red interna
        ( ) Porque el DHCP no funciona con dos tarjetas
        ( ) Para que el servidor salga a internet
      - 10. Después de promover el servidor, ¿cómo resuelve los nombres de internet su DNS?
        ( ) Con las sugerencias de raíz, únicamente
        (x) Con los reenviadores, donde el asistente puso el DNS que tenía la tarjeta (8.8.8.8)
        ( ) Preguntando al DHCP
        ( ) No los resuelve: hay que poner 8.8.8.8 en los clientes

   3. Roles FSMO y controlador adicional:
      - 1. ¿Cuál de estos roles FSMO es la hora de referencia del dominio y gestiona los bloqueos de cuenta?
        ( ) Maestro RID
        ( ) Maestro de infraestructura
        (x) Emulador de PDC
        ( ) Maestro de esquema
      - 2. ¿Qué rol FSMO reparte bloques de números para que dos controladores nunca den el mismo SID?
        (x) Maestro RID
        ( ) Emulador de PDC
        ( ) Maestro de nomenclatura de dominios
        ( ) Maestro de infraestructura
      - 3. ¿Cuáles son los dos roles FSMO cuyo ámbito es el bosque?
        ( ) Emulador de PDC y maestro RID
        (x) Maestro de esquema y maestro de nomenclatura de dominios
        ( ) Maestro de infraestructura y maestro RID
        ( ) Catálogo global y maestro de esquema
      - 4. ¿Qué comando muestra qué controlador tiene cada rol FSMO?
        ( ) dcdiag /fsmo
        (x) netdom query fsmo
        ( ) Get-ADUser -fsmo
        ( ) nltest /fsmo
      - 5. El controlador que tiene los roles se ha estropeado para siempre. ¿Qué se hace con sus roles?
        ( ) Se transfieren desde él
        (x) Se toman a la fuerza (seize) desde otro controlador
        ( ) Se pierden y hay que reinstalar el dominio
        ( ) Se reparten solos entre los demás controladores
      - 6. ¿Por qué hay que pasar Sysprep con **Generalizar** a un clon antes de hacerlo controlador de dominio o de crear con él otro dominio?
        ( ) Para activar la licencia
        (x) Porque los clones de la misma plantilla tienen el mismo SID de equipo
        ( ) Para que se una solo al dominio
        ( ) Para borrar los usuarios locales
      - 7. Al promover un controlador adicional, la contraseña DSRM @lumn0 no vale. ¿Por qué?
        ( ) Porque tiene una arroba
        ( ) Porque ya se usó en el primer controlador
        (x) Porque el dominio ya existe y su directiva pide al menos 7 caracteres
        ( ) Porque la DSRM no admite números
      - 8. Se crea un usuario en SRV2-tunombre. ¿Qué pasa en SRV-tunombre?
        ( ) Nada: cada controlador tiene sus usuarios
        ( ) Hay que exportarlo e importarlo
        (x) Aparece en unos segundos, porque los controladores replican el directorio
        ( ) Aparece solo si SRV2 tiene el rol de maestro RID
      - 9. Tras pasar el emulador de PDC a SRV2, ¿qué hay que configurar en él?
        ( ) El DHCP
        (x) La sincronización de hora con un servidor NTP externo (w32tm)
        ( ) El catálogo global
        ( ) Las reservas del DHCP

   4. Usuarios, grupos y equipos:
      - 1. ¿Qué tipo de grupo no se puede usar para dar permisos porque no tiene habilitada la seguridad?
        ( ) Seguridad
        (x) Distribución
        ( ) Global
        ( ) Dominio local
      - 2. ¿Qué ámbito de grupo solo puede tener permisos sobre recursos de su propio dominio, pero admite miembros de cualquier dominio?
        ( ) Global
        ( ) Universal
        (x) Dominio local
        ( ) Distribución
      - 3. ¿Qué significa AGDLP?
        ( ) Los permisos se dan a las cuentas y las cuentas se meten en grupos locales
        (x) Las cuentas van en grupos globales, estos en grupos de dominio local, y a estos se les dan los permisos
        ( ) Los grupos de dominio local van dentro de los globales
        ( ) Todos los usuarios van en un grupo universal con los permisos
      - 4. En la confianza entre bosques, ¿por qué el grupo **G_Proyecto** de tuapellido.local tiene que ser global?
        ( ) Porque los grupos globales no necesitan contraseña
        (x) Porque desde el otro bosque no se encuentran los grupos de dominio local
        ( ) Porque los grupos universales no existen en Windows Server 2025
        ( ) Porque solo los grupos globales pueden tener usuarios
      - 5. ¿Por qué la contraseña @lumn0E01 no vale para E01_tunombre?
        ( ) Porque es demasiado corta
        ( ) Porque no tiene mayúsculas
        (x) Porque contiene un trozo de 3 o más caracteres del nombre del usuario (E01)
        ( ) Porque empieza por un símbolo
      - 6. Al crear un usuario con **Copiar…** a partir de **_Modelo_Contratista**, ¿qué **no** se copia?
        ( ) Los grupos
        ( ) El departamento
        (x) El puesto
        ( ) La organización
      - 7. ¿Por qué hay que desmarcar **La cuenta está deshabilitada** al copiar la plantilla?
        ( ) Porque si no, no se copia
        (x) Porque la plantilla está deshabilitada y la copia hereda esa opción: el usuario no podría entrar
        ( ) Porque si no, la contraseña caduca
        ( ) No hace falta, se habilita sola
      - 8. Una UO tiene marcado **Proteger contenedor contra eliminación accidental**. ¿Cómo se puede borrar?
        ( ) No se puede borrar nunca
        ( ) Con Mayús+Supr
        (x) Desmarcando la protección en la pestaña **Objeto** (con Características avanzadas) y borrándola después
        ( ) Vaciándola primero
      - 9. Al sacar un equipo del dominio, ¿qué le pasa a su cuenta en Active Directory?
        ( ) Se borra
        (x) Sigue ahí, deshabilitada; hay que borrarla a mano
        ( ) Se mueve a la papelera de reciclaje de AD
        ( ) Se renombra
      - 10. ¿Qué requisito es imprescindible para unir un cliente al dominio?
        ( ) Que tenga la misma contraseña de administrador que el servidor
        (x) Que su DNS sea el servidor, para que encuentre el dominio (ping tunombre.empresa.local)
        ( ) Que esté en la UO Computers
        ( ) Que tenga IP por DHCP
      - 11. Sale «No se pudo establecer una relación de confianza entre esta estación de trabajo y el dominio principal». ¿Qué comando lo repara?
        ( ) gpupdate /force
        ( ) ipconfig /renew
        (x) Test-ComputerSecureChannel -Repair
        ( ) netdom query fsmo
      - 12. ¿Dónde se limita **desde qué equipos** puede iniciar sesión un usuario?
        ( ) En la pestaña Perfil, Script de inicio de sesión
        (x) En la pestaña Cuenta, botón **Iniciar sesión en…**
        ( ) En la pestaña Miembro de
        ( ) En la Default Domain Policy
      - 13. Con **Delegar control…** sobre la UO Contratistas, E02_tunombre puede restablecer contraseñas. ¿Qué pasa si lo intenta con un usuario de Empleados?
        ( ) Funciona, porque es del mismo dominio
        (x) Acceso denegado, porque la delegación es solo sobre Contratistas
        ( ) Funciona, pero pide la contraseña del administrador
        ( ) Se bloquea la cuenta de E02

   5. Directivas de grupo (GPO):
      - 1. ¿En qué orden se aplican las GPO?
        ( ) OU → Dominio → Sitio → Local
        (x) Local → Sitio → Dominio → OU
        ( ) Dominio → Local → OU → Sitio
        ( ) Sitio → Local → OU → Dominio
      - 2. Si dos GPO configuran lo mismo con valores distintos, ¿cuál gana normalmente?
        ( ) La del dominio
        ( ) La que se creó primero
        (x) La última en aplicarse, la más cercana al objeto (la de la OU)
        ( ) La local
      - 3. ¿Qué consigue marcar una GPO como **Exigido**?
        ( ) Que se aplique solo a los administradores
        (x) Que se aplique aunque la OU de abajo bloquee la herencia, y que sus valores ganen
        ( ) Que se aplique sin reiniciar
        ( ) Que no se pueda borrar
      - 4. ¿Cómo se consigue que una GPO solo se aplique a los miembros de un grupo?
        ( ) Vinculándola al grupo
        (x) Con el filtrado de seguridad: quitando Usuarios autentificados y añadiendo el grupo
        ( ) Con Bloquear herencia
        ( ) Metiendo la GPO en el grupo
      - 5. ¿Qué comando muestra qué GPO se han aplicado al equipo y al usuario?
        ( ) gpupdate /force
        (x) gpresult /r
        ( ) gpmc.msc
        ( ) auditpol /get
      - 6. La GPO **FondoPantalla** (configuración de usuario) está vinculada a una UO en la que solo hay equipos. ¿Qué hace falta para que se aplique a quien inicia sesión en ellos?
        ( ) Mover los usuarios a esa UO
        (x) Habilitar el procesamiento de bucle invertido (loopback)
        ( ) Marcarla como Exigido
        ( ) Nada, se aplica sola
      - 7. ¿Qué formato de instalador admite la instalación de software por GPO?
        ( ) .exe
        (x) .msi
        ( ) .zip
        ( ) .appx
      - 8. Un paquete **Asignado** en Configuración del equipo, ¿cuándo se instala?
        ( ) Cuando el usuario lo elige en el Panel de control
        ( ) Al ejecutar gpupdate /force
        (x) Al arrancar el equipo, antes de iniciar sesión
        ( ) Al apagar el equipo
      - 9. ¿Qué herramienta de GPO se usa para impedir que los contratistas ejecuten notepad.exe?
        ( ) Asignación de derechos de usuario
        (x) Directivas de restricción de software (regla de ruta de acceso, No permitido)
        ( ) Acceso de almacenamiento extraíble
        ( ) Redirección de carpetas
      - 10. ¿Qué derecho de usuario se configura para que los contratistas no puedan entrar en los equipos de una UO?
        ( ) Permitir el inicio de sesión local
        (x) Denegar el inicio de sesión local
        ( ) Apagar el sistema
        ( ) Tener acceso a este equipo desde la red
      - 11. La GPO **Bloquear USB y CD** está en Configuración de usuario y vinculada a Contratistas. Un empleado mete un CD en el mismo equipo. ¿Qué pasa?
        ( ) Tampoco puede leerlo
        (x) Puede leerlo, porque la GPO solo afecta a los usuarios de Contratistas
        ( ) El CD se expulsa
        ( ) Se bloquea su cuenta
      - 12. ¿Qué GPO se crean al crear el dominio?
        ( ) Default User Policy y Default Computer Policy
        (x) Default Domain Policy y Default Domain Controllers Policy
        ( ) Local Policy y Site Policy
        ( ) Ninguna
      - 13. ¿Con qué parte de la GPO se mapean las unidades F: y G: en el caso de red NAT?
        ( ) Configuración del equipo/Directivas/Scripts
        (x) Configuración de usuario/Preferencias/Configuración de Windows/Asignaciones de unidades
        ( ) Configuración de usuario/Directivas/Redirección de carpetas
        ( ) Plantillas administrativas/Red

   6. Contraseñas y cuentas:
      - 1. ¿En qué GPO está la directiva de contraseñas y de bloqueo de todo el dominio?
        (x) Default Domain Policy
        ( ) Default Domain Controllers Policy
        ( ) En una GPO vinculada a la UO Usuarios
        ( ) En la directiva local del servidor
      - 2. ¿Qué se usa para que un grupo tenga una directiva de contraseñas distinta de la del dominio?
        ( ) Una GPO vinculada a la UO del grupo
        (x) Una directiva de contraseña específica (PSO)
        ( ) La pestaña Cuenta del grupo
        ( ) Un perfil obligatorio
      - 3. ¿Desde qué consola se crean las PSO?
        ( ) Usuarios y equipos de Active Directory
        ( ) Administración de directivas de grupo
        (x) Centro de administración de Active Directory
        ( ) Dominios y confianzas de Active Directory
      - 4. A un usuario le afectan dos PSO, una con precedencia 1 y otra con precedencia 10. ¿Cuál se le aplica?
        (x) La de precedencia 1
        ( ) La de precedencia 10
        ( ) Las dos a la vez
        ( ) Ninguna, se aplica la del dominio
      - 5. ¿Qué comando de PowerShell muestra la directiva de contraseñas que se le aplica de verdad a un usuario?
        (x) Get-ADUserResultantPasswordPolicy
        ( ) Get-ADDefaultDomainPasswordPolicy
        ( ) gpresult /r
        ( ) Get-ADUser -Properties PasswordPolicy
      - 6. ¿Para qué sirve la **vigencia mínima** de la contraseña?
        ( ) Para que caduque pronto
        (x) Para que el usuario no la cambie varias veces seguidas y vuelva a la de siempre
        ( ) Para obligar a cambiarla el primer día
        ( ) Para bloquear la cuenta
      - 7. Una cuenta está bloqueada por intentos fallidos. ¿Puede el usuario entrar con la contraseña correcta?
        ( ) Sí, el bloqueo solo afecta a las contraseñas incorrectas
        (x) No, hasta que pase el tiempo de bloqueo o un administrador la desbloquee
        ( ) Sí, pero solo desde el servidor
        ( ) No, nunca más
      - 8. ¿Dónde desbloquea el administrador una cuenta?
        ( ) En la pestaña General del usuario
        (x) En la pestaña Cuenta, marcando **Desbloquear cuenta**
        ( ) Borrando y creando el usuario de nuevo
        ( ) Con gpupdate /force

   7. Carpetas compartidas, perfiles y almacenamiento:
      - 1. Al compartir una carpeta, ¿qué permisos se aplican a quien accede por red?
        ( ) Solo los del recurso compartido
        ( ) Solo los NTFS
        (x) Los dos, y gana el más restrictivo
        ( ) El más permisivo de los dos
      - 2. ¿Qué tres permisos tiene un recurso compartido?
        (x) Control total, Cambiar y Leer
        ( ) Lectura, Escritura y Ejecución
        ( ) Modificar, Leer y Listar
        ( ) Propietario, Grupo y Otros
      - 3. ¿Por qué se quita el grupo **Usuarios** de las carpetas personales en el controlador de dominio?
        ( ) Porque no existe en un dominio
        (x) Porque en un controlador de dominio incluye a todos los usuarios del dominio, que podrían leer y crear carpetas
        ( ) Porque solo los administradores pueden ser propietarios
        ( ) Porque impide compartir la carpeta
      - 4. ¿Qué carpeta del servidor se comparte como **NETLOGON** y guarda los scripts de inicio de sesión?
        ( ) C:\Windows\System32\Scripts
        (x) C:\Windows\SYSVOL\sysvol\tunombre.empresa.local\scripts
        ( ) C:\compartida\scripts
        ( ) C:\Perfiles
      - 5. En net use h: \\SRV-tunombre\E02_tunombre /persistent:no, ¿para qué sirve /persistent:no?
        ( ) Para que la unidad sea de solo lectura
        (x) Para que la unidad no se recuerde al cerrar la sesión y el script no dé error al volver a entrar
        ( ) Para que se monte para todos los usuarios
        ( ) Para que no pida contraseña
      - 6. ¿Qué ventaja tiene la redirección de **Documentos** a una carpeta del servidor?
        ( ) Que los documentos ocupan menos
        (x) Que los documentos están en el servidor, se incluyen en sus copias y el usuario los tiene desde cualquier equipo
        ( ) Que no hace falta perfil
        ( ) Que se cifran
      - 7. Para auditar quién borra archivos de una carpeta hacen falta dos cosas. ¿Cuáles?
        ( ) Compartir la carpeta y quitar la herencia
        (x) Activar la auditoría del sistema de archivos con una GPO y configurar la pestaña Auditoría de la carpeta
        ( ) Instalar FSRM y crear una cuota
        ( ) Activar la papelera de reciclaje de AD y el Visor de eventos
      - 8. ¿Qué número de evento del registro de Seguridad indica un intento de acceso a un objeto?
        (x) 4663
        ( ) 4624
        ( ) 4625
        ( ) 4740
      - 9. En el perfil móvil, ¿qué ruta se pone a la vez para varios usuarios?
        ( ) \\SRV-tunombre\Perfiles
        (x) \\SRV-tunombre\Perfiles\%username%
        ( ) C:\Perfiles\%username%
        ( ) \\SRV-tunombre\NETLOGON\%username%
      - 10. ¿Qué sufijo añade Windows a la carpeta del perfil móvil en el servidor?
        ( ) .PRF
        ( ) .MAN
        (x) .V6
        ( ) .DAT
      - 11. ¿Cómo se convierte un perfil en obligatorio?
        ( ) Quitando el permiso de escritura a la carpeta Perfiles
        (x) Renombrando NTUSER.DAT a NTUSER.MAN
        ( ) Marcando la casilla Perfil obligatorio en la pestaña Perfil
        ( ) Con una GPO de bucle invertido
      - 12. ¿Qué pasa si no se puede cargar un perfil **super-obligatorio**?
        ( ) Se carga un perfil temporal
        ( ) Se carga el perfil local
        (x) El usuario no puede iniciar sesión
        ( ) Se crea un perfil nuevo
      - 13. ¿Con qué herramienta se limita a 10 MB el espacio de cada perfil en el caso de red NAT?
        ( ) Cuotas de disco NTFS en las propiedades de C:
        (x) Administrador de recursos del servidor de archivos (FSRM)
        ( ) Una GPO de perfiles
        ( ) wbadmin
      - 14. ¿Qué consigue un **espacio de nombres DFS**?
        ( ) Copiar una carpeta entre servidores
        (x) Una ruta única, como \\tunombre.empresa.local\Comun, que agrupa carpetas de distintos servidores
        ( ) Cifrar los recursos compartidos
        ( ) Limitar el espacio de las carpetas
      - 15. Una carpeta DFS tiene dos destinos y replicación DFS. Un usuario crea un fichero estando conectado a SRV2. ¿Qué pasa?
        ( ) Solo está en SRV2
        ( ) Se copia a SRV cuando se apague SRV2
        (x) La replicación DFS lo copia también a SRV
        ( ) Hay que copiarlo a mano
      - 16. ¿Qué comando hace que un servidor lea ya la nueva configuración de replicación DFS de Active Directory?
        ( ) gpupdate /force
        ( ) netdom query fsmo
        (x) dfsrdiag pollad
        ( ) ipconfig /flushdns

   8. Copias, papelera, confianzas y clientes GNU/Linux:
      - 1. ¿Qué incluye el **estado del sistema** de una copia de un controlador de dominio?
        ( ) Solo los documentos de los usuarios
        (x) El registro, los ficheros de arranque, la base de datos de AD (NTDS.dit) y SYSVOL
        ( ) Solo los programas instalados
        ( ) Las cuentas locales
      - 2. ¿Dónde se puede guardar una copia de Copias de seguridad de Windows Server?
        ( ) En el mismo volumen que se copia
        (x) En otro disco o en una carpeta compartida de otro equipo
        ( ) Solo en un DVD
        ( ) En la papelera de reciclaje
      - 3. ¿En qué modo hay que arrancar un controlador de dominio para restaurar Active Directory desde el estado del sistema?
        ( ) Modo seguro con funciones de red
        (x) Modo de restauración de servicios de directorio (DSRM)
        ( ) Modo de depuración
        ( ) Última configuración válida conocida
      - 4. ¿Desde qué consola se habilita y se usa la papelera de reciclaje de Active Directory?
        ( ) Usuarios y equipos de Active Directory
        (x) Centro de administración de Active Directory
        ( ) Administración de directivas de grupo
        ( ) Dominios y confianzas de Active Directory
      - 5. Una vez habilitada, ¿se puede deshabilitar la papelera de reciclaje de AD?
        ( ) Sí, desde la misma consola
        ( ) Sí, reiniciando el servidor
        (x) No
        ( ) Solo si está vacía
      - 6. Al restaurar **C03_tunombre** desde **Deleted Objects**, ¿qué conserva?
        ( ) Solo el nombre
        ( ) El nombre y la contraseña, pero no los grupos
        (x) Sus atributos, sus grupos y su contraseña
        ( ) Nada: hay que configurarlo de nuevo
      - 7. Para crear una confianza, SRV-tunombre tiene que encontrar tuapellido.local por su nombre. ¿Qué se configura en su DNS?
        ( ) Un registro A con la IP de SRV-tuapellido
        (x) Un reenviador condicional para tuapellido.local
        ( ) Una zona secundaria vacía
        ( ) Un reenviador a 8.8.8.8
      - 8. ¿Qué tipo de confianza se crea entre tunombre.local y tuapellido.local?
        ( ) Confianza externa unidireccional
        ( ) Confianza de acceso directo
        (x) Confianza de bosque bidireccional
        ( ) Confianza de territorio
      - 9. El asistente de la confianza da **Acceso denegado**. ¿Cuál es la causa más probable en el caso práctico?
        ( ) Falta el DHCP
        (x) Que no se hizo Sysprep a SRV-tuapellido y los dos dominios tienen el mismo SID
        ( ) Que los dos servidores tienen la misma contraseña
        ( ) Que falta el catálogo global
      - 10. ¿En qué contenedor aparece un grupo del otro bosque metido en un grupo de nuestro dominio?
        ( ) Users
        ( ) Builtin
        (x) ForeignSecurityPrincipals
        ( ) Deleted Objects
      - 11. ¿Qué comando une un cliente Ubuntu al dominio?
        ( ) sudo net ads join tunombre.local
        (x) sudo realm join --user=Administrador tunombre.local
        ( ) sudo adduser --domain tunombre.local
        ( ) sudo sssd join tunombre.local
      - 12. En Ubuntu, ¿qué comando muestra el ticket de Kerberos después de kinit?
        (x) klist
        ( ) kinit
        ( ) realm list
        ( ) id

   9. Active Directory sin entorno gráfico:
      - 1. ¿Qué cmdlet crea el bosque y promueve el servidor a controlador de dominio?
        ( ) New-ADDomain
        (x) Install-ADDSForest
        ( ) Add-ADDSDomainController
        ( ) Install-WindowsFeature AD-Domain-Services
      - 2. ¿Qué cmdlet crea una unidad organizativa?
        (x) New-ADOrganizationalUnit
        ( ) New-ADGroup
        ( ) New-Item -ItemType OU
        ( ) Add-ADOrganizationalUnit
      - 3. ¿Qué hace falta antes de poder borrar con Remove-ADOrganizationalUnit una UO creada con PowerShell?
        ( ) Vaciarla con Remove-ADUser
        (x) Quitarle la protección con Set-ADOrganizationalUnit ... -ProtectedFromAccidentalDeletion $False
        ( ) Desvincular sus GPO
        ( ) Reiniciar el servidor
      - 4. ¿Qué cmdlet mete un usuario en un grupo?
        ( ) New-ADGroup
        ( ) Set-ADUser -Group
        (x) Add-ADGroupMember
        ( ) Add-LocalGroupMember
      - 5. ¿Qué cmdlet une el cliente al dominio?
        (x) Add-Computer -DomainName tunombre.local
        ( ) Join-Domain tunombre.local
        ( ) Rename-Computer -Domain tunombre.local
        ( ) New-ADComputer
      - 6. ¿Qué cmdlet mueve un equipo de Computers a una UO?
        ( ) Move-Item
        (x) Move-ADObject
        ( ) Set-ADComputer -OU
        ( ) Copy-ADObject
      - 7. ¿Qué comando hay que ejecutar en el cliente para permitir su administración remota con PowerShell?
        ( ) gpupdate /force
        ( ) Enter-PSSession
        ( ) Set-ExecutionPolicy Unrestricted
        (x) winrm quickconfig
      - 8. ¿Qué cmdlet abre una sesión interactiva en un equipo remoto?
        ( ) Invoke-Command
        (x) Enter-PSSession
        ( ) New-PSDrive
        ( ) Connect-Computer
      - 9. ¿Qué ventaja tiene crear la sesión con New-PSSession y usarla en Invoke-Command -Session?
        ( ) Que no pide credenciales nunca
        (x) Que la conexión se reutiliza y el estado (las variables) se conserva entre llamadas
        ( ) Que funciona sin red
        ( ) Que se puede usar desde GNU/Linux
      - 10. ¿Qué autenticación hace falta para acceder a un recurso compartido de un tercer equipo desde una sesión remota (el problema del doble salto)?
        ( ) NTLM
        ( ) Basic
        (x) CredSSP
        ( ) Anónima
      - 11. ¿Qué cmdlet vincula una GPO a una UO?
        ( ) New-GPO
        (x) New-GPLink
        ( ) Set-GPRegistryValue
        ( ) Add-GPO
      - 12. ¿Qué comando da permisos de lectura y escritura a un usuario sobre una carpeta, heredables por subcarpetas y archivos?
        ( ) Get-Acl A -grant RW
        (x) icacls A /grant "tunombre\tunombreX1:(OI)(CI)RW"
        ( ) net share A /grant:RW
        ( ) attrib +rw A
      - 13. ¿Qué cmdlet crea un recurso compartido?
        ( ) New-PSDrive
        ( ) net use
        (x) New-SmbShare
        ( ) New-Item -ItemType Share
