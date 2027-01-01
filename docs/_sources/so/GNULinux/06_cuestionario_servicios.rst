**************************
Cuestionario de servicios
**************************

Repaso de :doc:`06_automatizacion_tareas`, :doc:`04_ssh` (con rsync), :doc:`05_samba`, :doc:`05_apache`, :doc:`05_dhcp_dns` y :doc:`05_cups`.

.. cuestionario::

   1. El comando at:
      - 1. ¿Qué comando utilizamos para programar un trabajo que se ejecute una sola vez a una hora concreta?
        (x) at
        ( ) cron
        ( ) sleep
        ( ) systemctl
      - 2. ¿Cómo vemos la lista de trabajos pendientes?
        (x) at -l
        ( ) at -d
        ( ) crontab -l
        ( ) at -r
      - 3. ¿Cómo borramos el trabajo número 16?
        ( ) at -l 16
        (x) at -d 16
        ( ) kill 16
        ( ) crontab -r 16
      - 4. Una vez escritos los comandos en el prompt de at, ¿cómo guardamos el trabajo y salimos?
        (x) Ctrl+D
        ( ) Ctrl+C
        ( ) Escribiendo exit
        ( ) Ctrl+Z
      - 5. ¿Se cancela el trabajo si cerramos la sesión antes de la hora programada?
        ( ) Sí
        (x) No
      - 6. ¿Qué otro comando muestra, igual que at -l, los trabajos pendientes de at?
        (x) atq
        ( ) atrm
        ( ) at -q
        ( ) crontab -l
      - 7. ¿Cómo programamos un trabajo para que se ejecute dentro de 2 minutos?
        ( ) at +2
        (x) at now + 2 minutes
        ( ) at 2 minutes
        ( ) crontab now + 2
      - 8. ¿En qué ficheros se controla qué usuarios pueden usar at?
        (x) /etc/at.allow y /etc/at.deny
        ( ) /etc/at.conf
        ( ) /etc/security/at.conf
        ( ) /etc/sudoers

   2. El comando crontab:
      - 1. ¿Cómo editamos nuestro fichero crontab?
        (x) crontab -e
        ( ) crontab -l
        ( ) crontab -r
        ( ) vi /etc/cron
      - 2. ¿Cómo mostramos nuestro fichero crontab?
        ( ) crontab -e
        (x) crontab -l
        ( ) crontab -s
        ( ) at -l
      - 3. ¿Cómo borramos nuestro fichero crontab?
        ( ) crontab -d
        ( ) crontab -e
        (x) crontab -r
        ( ) rm crontab
      - 4. ¿Cuál es el orden correcto de los campos de una línea del crontab?
        (x) minuto hora díaDelMes mes díaDeLaSemana comando
        ( ) hora minuto díaDelMes mes díaDeLaSemana comando
        ( ) comando minuto hora díaDelMes mes díaDeLaSemana
        ( ) díaDeLaSemana mes díaDelMes hora minuto comando
      - 5. ¿Cada cuánto tiempo revisa cron si tiene tareas que ejecutar?
        (x) Cada minuto
        ( ) Cada segundo
        ( ) Cada hora
        ( ) Cada día

   3. Interpreta las siguientes líneas del crontab:
      - 1. ¿Cuándo se ejecuta **00 5 * * 0 comando**?
        (x) A las 5:00 todos los domingos
        ( ) A las 5:00 todos los días
        ( ) Cada minuto de 5:00 a 5:59 los domingos
      - 2. ¿Cuándo se ejecuta *** 5 * * Sun comando**?
        ( ) A las 5:00 todos los domingos
        (x) Cada minuto de 5:00 a 5:59 todos los domingos
        ( ) Cada 5 minutos los domingos
      - 3. ¿Cuándo se ejecuta **45 19 1 * * comando**?
        (x) A las 19:45 del día 1 de cada mes
        ( ) A las 19:45 todos los días de enero
        ( ) El 19 de cada mes a la 1:45
      - 4. ¿Cuándo se ejecuta **00 12 16 * Wed comando**?
        ( ) Al mediodía de los días 16 solo si caen en miércoles
        (x) Al mediodía de los días 16 y además todos los miércoles
        ( ) Solo al mediodía de los miércoles
      - 5. ¿Cuándo se ejecuta *** * * * * comando**?
        (x) Cada minuto
        ( ) Cada hora
        ( ) Nunca
      - 6. ¿Qué línea del crontab ejecuta /root/b.sh todos los días a las 8:15?
        ( ) 8 15 * * * /root/b.sh
        (x) 15 8 * * * /root/b.sh
        ( ) * * 15 8 * /root/b.sh
        ( ) 15 8 * * 1 /root/b.sh

   4. Systemd y las unidades:
      - 1. ¿Qué proceso tiene el PID 1 en un sistema con systemd?
        (x) systemd
        ( ) init.d
        ( ) bash
        ( ) cron
      - 2. ¿Qué extensión tienen los archivos de unidad de los servicios?
        ( ) .unit
        (x) .service
        ( ) .conf
        ( ) .target
      - 3. ¿En qué directorio crea el administrador sus propias unidades?
        (x) /etc/systemd/system/
        ( ) /usr/lib/systemd/system/
        ( ) /run/systemd/system/
      - 4. ¿En qué sección del archivo de unidad se pone ExecStart?
        ( ) [Unit]
        (x) [Service]
        ( ) [Install]
      - 5. ¿En qué sección se pone WantedBy=multi-user.target?
        ( ) [Unit]
        ( ) [Service]
        (x) [Install]
      - 6. ¿Qué opción de [Unit] define solo el orden de arranque, sin activar la otra unidad?
        (x) After
        ( ) Requires
        ( ) Wants
      - 7. ¿Qué Type usamos para un script que hace un trabajo sencillo y termina?
        ( ) simple
        ( ) forking
        (x) oneshot
      - 8. ¿Qué comando hay que ejecutar después de crear un archivo de unidad nuevo para que systemd lo lea?
        ( ) systemctl restart systemd
        (x) systemctl daemon-reload
        ( ) systemctl reload
        ( ) reboot
      - 9. El servicio encendido.service ejecuta un script que añade una línea a un fichero y termina. ¿Cómo aparece en systemctl status después de arrancarlo?
        ( ) active (running)
        (x) inactive (dead), porque el proceso ya ha terminado
        ( ) failed
        ( ) masked
      - 10. ¿Qué hace Restart=always en la sección [Service]?
        ( ) Reinicia el equipo si el servicio falla
        (x) Vuelve a arrancar el servicio siempre que su proceso termine
        ( ) Arranca el servicio en cada arranque del sistema
        ( ) Reinicia el servicio cada minuto
      - 11. ¿Para qué sirve RestartSec=5?
        ( ) Reinicia el servicio cada 5 segundos
        (x) Espera 5 segundos antes de volver a arrancar el servicio
        ( ) Permite como máximo 5 reinicios
        ( ) Para el servicio a los 5 segundos
      - 12. Un servicio tiene Restart=always y matamos su proceso con kill. ¿Qué vemos al rato en systemctl status?
        ( ) inactive (dead)
        ( ) failed
        (x) active (running) con otro Main PID
        ( ) active (running) con el mismo Main PID
      - 13. ¿Cómo paramos un servicio con Restart=always sin que systemd lo vuelva a arrancar?
        ( ) Con kill -9
        (x) Con systemctl stop
        ( ) No se puede parar
        ( ) Borrando el script
      - 14. ¿Dónde queda lo que un servicio escribe por la salida estándar (por ejemplo, con echo)?
        ( ) En /var/log/servicio.log
        (x) En el journal, y se ve con journalctl -u servicio
        ( ) En ningún sitio
        ( ) En /root/nohup.out
      - 15. El servicio B tiene que ejecutarse cuando A haya terminado, y no ejecutarse si A falla. ¿Qué ponemos en la sección [Unit] de B?
        ( ) Solo After=A.service
        ( ) WantedBy=A.service
        (x) Requires=A.service y After=A.service
        ( ) Conflicts=A.service

   5. Targets:
      - 1. ¿A qué target corresponde el runlevel 3 (multiusuario sin gráfico)?
        (x) multi-user.target
        ( ) graphical.target
        ( ) rescue.target
        ( ) default.target
      - 2. ¿A qué target corresponde el runlevel 5 (multiusuario con entorno gráfico)?
        ( ) multi-user.target
        (x) graphical.target
        ( ) desktop.target
        ( ) rescue.target
      - 3. ¿Cómo vemos el target con el que arranca el sistema?
        ( ) systemctl isolate
        (x) systemctl get-default
        ( ) systemctl set-default
        ( ) runlevel --show
      - 4. ¿Qué comando cambia de target en caliente, sin reiniciar?
        (x) systemctl isolate
        ( ) systemctl set-default
        ( ) systemctl switch

   6. Systemctl y journalctl:
      - 1. ¿Cómo habilitamos el servicio ssh para que arranque automáticamente con el sistema?
        ( ) systemctl start ssh
        (x) systemctl enable ssh
        ( ) systemctl unmask ssh
        ( ) systemctl restart ssh
      - 2. ¿Qué orden recarga la configuración de un servicio sin reiniciarlo?
        ( ) restart
        (x) reload
        ( ) refresh
      - 3. ¿Qué opción marca un servicio como completamente inarrancable?
        ( ) disable
        (x) mask
        ( ) stop
      - 4. ¿Cómo vemos los registros del sistema en tiempo real (como tail -f)?
        (x) journalctl -f
        ( ) journalctl -b
        ( ) journalctl -u
        ( ) systemctl status
      - 5. ¿Cómo vemos solo los registros del servicio ssh?
        ( ) journalctl ssh
        (x) journalctl -u ssh
        ( ) journalctl -f ssh
        ( ) systemctl log ssh
      - 6. ¿Cómo vemos los registros del arranque actual?
        ( ) journalctl -f
        ( ) journalctl -u boot
        (x) journalctl -b
        ( ) dmesg -u
      - 7. ¿Qué hace systemctl enable --now reloj.service?
        ( ) Lo arranca ahora, pero no en los siguientes arranques
        (x) Lo habilita para los siguientes arranques y además lo arranca ya
        ( ) Lo habilita, pero no lo arranca hasta reiniciar
        ( ) Lo reinicia ahora
      - 8. Un servicio está disabled y lo arrancamos con systemctl start. ¿Qué pasa al reiniciar el equipo?
        ( ) Arranca solo, porque estaba en marcha
        (x) No arranca: start solo lo pone en marcha ahora
        ( ) Da un error, porque disabled no deja arrancarlo
      - 9. En systemctl status un servicio sale como failed. ¿Cómo buscamos el motivo?
        (x) Con journalctl -u y el nombre del servicio
        ( ) Con systemctl enable y el nombre del servicio
        ( ) Con crontab -l
        ( ) Con systemctl mask y el nombre del servicio

   7. Mantenimiento del servidor:
      - 1. ¿Qué hace el paquete unattended-upgrades?
        (x) Instala solo, cada día, los parches de seguridad
        ( ) Avisa por correo de que hay actualizaciones
        ( ) Pasa a la siguiente versión de Ubuntu cuando sale
        ( ) Quita los programas que no se usan
      - 2. ¿Para qué sirve sudo unattended-upgrade --dry-run -v?
        ( ) Para actualizar sin reiniciar
        ( ) Para borrar los paquetes descargados
        (x) Para ver lo que actualizaría, sin instalar nada
        ( ) Para desactivar las actualizaciones automáticas
      - 3. Una aplicación solo funciona con una versión concreta de un programa. ¿Cómo evitamos que se actualice?
        ( ) apt autoremove programa
        (x) apt-mark hold programa
        ( ) systemctl mask programa
        ( ) apt clean programa
      - 4. ¿Qué riesgo tiene dejar congelado un paquete?
        (x) Que tampoco recibe los parches de seguridad
        ( ) Que deja de funcionar a los 7 días
        ( ) Que se desinstala con apt autoremove
        ( ) Ninguno
      - 5. ¿En qué archivo miramos quién ha entrado por SSH o ha usado sudo?
        ( ) /var/log/dpkg.log
        ( ) /var/log/kern.log
        (x) /var/log/auth.log
        ( ) /var/log/apt/history.log
      - 6. En /var/log hay un archivo auth.log.2.gz. ¿Qué es?
        ( ) Una copia de seguridad de las contraseñas
        (x) Un auth.log antiguo que logrotate ha comprimido
        ( ) El auth.log que se está usando ahora
        ( ) Un paquete descargado por apt

   8. SSH:
      - 1. ¿En qué puerto escucha por defecto el servidor SSH?
        ( ) 21
        (x) 22
        ( ) 23
        ( ) 443
      - 2. ¿Cómo se llama el programa servidor de SSH?
        ( ) ssh
        (x) sshd
        ( ) sshserver
        ( ) openssh
      - 3. ¿Qué tipo de criptografía usa SSH para cifrar la comunicación una vez establecida la conexión?
        ( ) Asimétrica
        (x) Simétrica
        ( ) Ninguna, solo cifra la contraseña
        ( ) Hash
      - 4. ¿A qué protocolos antiguos sin cifrar sustituye SSH?
        (x) telnet, rlogin o ftp
        ( ) http y smtp
        ( ) dhcp y dns
        ( ) smb y nfs
      - 5. ¿Cómo nos conectamos a un servidor SSH que escucha en el puerto 2222?
        ( ) ssh usuario@servidor:2222
        (x) ssh -p 2222 usuario@servidor
        ( ) ssh -P 2222 usuario@servidor
        ( ) ssh --port=2222 servidor usuario
      - 6. ¿En qué fichero guarda el cliente la huella de los servidores a los que ya se ha conectado?
        ( ) ~/.ssh/authorized_keys
        (x) ~/.ssh/known_hosts
        ( ) ~/.ssh/id_ed25519.pub
        ( ) /etc/ssh/sshd_config
      - 7. Al conectar, el cliente avisa de que la huella del servidor ha cambiado. ¿Qué puede significar?
        ( ) Que la contraseña ha caducado
        (x) Que se ha reinstalado el servidor o que alguien se hace pasar por él
        ( ) Que el servidor ha cambiado de puerto
        ( ) Que la clave privada del cliente se ha borrado
      - 8. ¿Qué comando copia un archivo al servidor a través de SSH?
        ( ) cp archivo.txt usuario@IP:/tmp/
        (x) scp archivo.txt usuario@IP:/tmp/
        ( ) ssh-copy-id archivo.txt
        ( ) rsync -ssh archivo.txt
      - 9. ¿Qué comando genera el par de claves pública y privada?
        (x) ssh-keygen
        ( ) ssh-copy-id
        ( ) ssh-agent
        ( ) passwd
      - 10. ¿Qué clave se exporta al servidor para entrar sin contraseña?
        ( ) La privada
        (x) La pública
        ( ) Las dos
        ( ) Ninguna, se exporta la contraseña cifrada
      - 11. ¿En qué fichero del servidor añade ssh-copy-id la clave pública del cliente?
        ( ) ~/.ssh/known_hosts
        (x) ~/.ssh/authorized_keys
        ( ) /etc/ssh/sshd_config
        ( ) ~/.ssh/id_ed25519
      - 12. ¿Cómo comprueba el servidor que el cliente tiene la clave privada sin que esta viaje por la red?
        ( ) Le pide la contraseña de la clave
        (x) Le lanza un reto que solo puede resolver quien tiene la clave privada
        ( ) Compara las direcciones IP
        ( ) Compara las huellas de known_hosts
      - 13. ¿Qué línea de sshd_config permite solo la autenticación con clave pública?
        ( ) PermitRootLogin no
        (x) PasswordAuthentication no
        ( ) PubkeyOnly yes
        ( ) AllowUsers root
      - 14. ¿Qué hay que hacer después de cambiar /etc/ssh/sshd_config?
        ( ) Reiniciar el equipo obligatoriamente
        (x) Reiniciar el servicio ssh
        ( ) Volver a generar las claves
        ( ) Nada, se aplica solo
      - 15. ¿Qué consigue cambiar el puerto de SSH a 2222?
        ( ) Hace el servidor inmune a los ataques
        (x) No aporta seguridad real, pero reduce el ruido de los escaneos automáticos
        ( ) Cifra mejor la conexión
        ( ) Impide entrar a root
      - 16. ¿Por qué es mala práctica permitir el login de root por SSH con contraseña?
        ( ) Porque root no puede usar SSH
        (x) Porque es la primera cuenta que atacan los bots por fuerza bruta
        ( ) Porque la contraseña viaja sin cifrar
        ( ) Porque bloquea al resto de usuarios
      - 17. En ssh compute-0-1 cat /etc/passwd | grep bash, ¿dónde se ejecuta **grep**?
        ( ) En compute-0-1, porque va detrás de ssh
        (x) En la máquina local: la tubería queda fuera de ssh
        ( ) En las dos máquinas
        ( ) En ninguna, da error
      - 18. ¿Cómo haces que una tubería se ejecute entera en la máquina remota?
        ( ) Poniendo el comando detrás de -p
        (x) Poniendo el comando remoto entre comillas: ssh compute-0-1 "ps aux | wc -l"
        ( ) Con dos tuberías seguidas
        ( ) No se puede
      - 19. En tar czf - DOC | ssh compute-0-1 "cat > DOC.tar.gz", ¿qué significa el **-** de tar?
        ( ) Que no comprima
        (x) Que escriba el archivo en la salida estándar, para mandarlo por la tubería
        ( ) Que borre DOC al terminar
        ( ) Que lea la lista de archivos del teclado
      - 20. Tras tar czf - DOC | ssh compute-0-1 "cat > DOC.tar.gz", ¿dónde queda **DOC.tar.gz**?
        ( ) En la máquina local
        (x) En compute-0-1
        ( ) En las dos máquinas
        ( ) En ninguna, solo se muestra en pantalla
      - 21. ¿Qué hace **fail2ban**?
        ( ) Cifra las contraseñas de SSH
        (x) Vigila los registros y bloquea en el cortafuegos las IP que fallan demasiadas veces al iniciar sesión
        ( ) Obliga a usar clave pública
        ( ) Cambia el puerto de SSH cuando detecta un ataque
      - 22. ¿En qué fichero se pone la configuración propia de fail2ban?
        ( ) /etc/fail2ban/jail.conf, editándolo directamente
        (x) /etc/fail2ban/jail.local, que tiene prioridad y no se sobrescribe al actualizar
        ( ) /etc/ssh/sshd_config
        ( ) /etc/nftables.conf
      - 23. Con maxretry = 3, findtime = 10m y bantime = 5m, ¿qué ocurre?
        ( ) Se bloquea la IP 3 minutos tras 10 fallos
        (x) Si una IP falla 3 veces en 10 minutos, se bloquea durante 5 minutos
        ( ) Se bloquea para siempre al tercer fallo
        ( ) Se permiten 5 intentos cada 10 minutos
      - 24. ¿Qué comando desbloquea la IP 172.16.0.11 en la jaula sshd?
        ( ) fail2ban-client status sshd
        (x) fail2ban-client set sshd unbanip 172.16.0.11
        ( ) systemctl restart ssh
        ( ) nft delete 172.16.0.11
      - 25. Con ssh -L 9000:127.0.0.1:8000 compute-0-0, ¿dónde se abre el puerto **9000**?
        (x) En nuestra máquina, la que lanza el ssh
        ( ) En compute-0-0
        ( ) En las dos máquinas
      - 26. En ese mismo túnel, ¿a qué máquina se refiere **127.0.0.1:8000**?
        ( ) A nuestra máquina
        (x) A compute-0-0, el otro extremo del túnel
        ( ) A cualquier máquina de la red
      - 27. ¿Para qué sirven las opciones **-f -N** al abrir un túnel?
        (x) Para que no ejecute ningún comando y se quede en segundo plano
        ( ) Para forzar la conexión sin contraseña
        ( ) Para que el túnel use IPv4
      - 28. ¿Qué hace **sshfs** compute-0-1:/root/compartida c01?
        ( ) Copia la carpeta de compute-0-1 en c01
        (x) Monta la carpeta de compute-0-1 en c01: lo que se escribe en c01 queda en compute-0-1
        ( ) Sincroniza las dos carpetas como rsync
      - 29. ¿Cómo se desmonta la carpeta c01 montada con sshfs?
        ( ) rm -r c01
        ( ) sshfs -u c01
        (x) umount c01
        ( ) exit
      - 30. En Ubuntu, ¿cómo viene el cortafuegos **ufw** recién instalado el sistema?
        (x) Instalado, pero desactivado
        ( ) Activado, con todos los puertos cerrados
        ( ) Activado, con todos los puertos abiertos
      - 31. Estamos conectados por SSH a un servidor y queremos activar ufw. ¿Qué hay que hacer antes?
        ( ) Parar el servicio ssh
        (x) Permitir SSH con ufw allow ssh, para no quedarnos sin acceso
        ( ) Abrir el puerto 80
        ( ) Nada, SSH nunca se bloquea

   9. rsync:
      - 1. ¿Qué hace la opción --delete de rsync?
        ( ) Borra el origen después de copiarlo
        (x) Borra en el destino los archivos que ya no están en el origen
        ( ) Borra el destino entero antes de copiar
        ( ) Pide confirmación antes de borrar
      - 2. ¿Para qué sirve la opción -n de rsync?
        ( ) Para no copiar los archivos ocultos
        (x) Para simular la sincronización y ver qué se copiaría, sin cambiar nada
        ( ) Para no conservar los permisos
        ( ) Para copiar solo los archivos nuevos
      - 3. ¿Qué conserva la opción -a (archive) de rsync?
        ( ) Solo el contenido de los archivos
        (x) Los permisos, propietarios y fechas, y copia las carpetas de forma recursiva
        ( ) Las versiones anteriores de los archivos
        ( ) Los archivos borrados del origen
      - 4. Si ya hemos sincronizado DOC y cambiamos una sola factura, ¿qué envía rsync al volver a sincronizar?
        ( ) Toda la carpeta otra vez
        (x) Solo lo que ha cambiado
        ( ) Nada, hay que borrar antes el destino
        ( ) Solo los archivos nuevos, no los modificados
      - 5. ¿Cómo se conecta a compute-0-1 el comando rsync -av --delete DOC/ compute-0-1:DOC_copy?
        ( ) Por Samba
        (x) Por SSH: al poner máquina: rsync usa SSH por defecto, sin necesidad de -e ssh
        ( ) No se conecta, hay que añadir -e ssh
        ( ) Por FTP
      - 6. ¿Por qué ese rsync a compute-0-1 no pide contraseña?
        ( ) Porque rsync nunca pide contraseña
        (x) Porque con ssh-copy-id ya copiamos la clave pública de compute-0-0 en compute-0-1
        ( ) Porque las dos máquinas tienen la misma contraseña de root
        ( ) Porque --delete se salta la autenticación
      - 7. ¿Qué ventaja tiene guardar la copia en otra máquina en vez de en la misma?
        ( ) Que la copia es más rápida
        (x) Que si se rompe el disco de la primera máquina no se pierden a la vez los datos y la copia
        ( ) Que no hace falta la opción -a
        ( ) Ninguna

   10. Samba:
      - 1. ¿Qué protocolo implementa Samba?
        ( ) NFS
        (x) SMB, el de las carpetas compartidas de Windows
        ( ) FTP
        ( ) IPP
      - 2. ¿Qué servicio de Samba sirve los archivos y las impresoras?
        (x) smbd
        ( ) nmbd
        ( ) sambad
        ( ) cupsd
      - 3. ¿En qué puerto sirve smbd los recursos compartidos?
        ( ) 22
        ( ) 80
        (x) 445
        ( ) 631
      - 4. ¿Dónde está la configuración de Samba?
        ( ) /etc/samba.conf
        (x) /etc/samba/smb.conf
        ( ) /etc/smb/samba.conf
        ( ) /srv/samba/smb.conf
      - 5. ¿Qué opción de un recurso compartido permite entrar sin usuario ni contraseña?
        ( ) read only = no
        (x) guest ok = yes
        ( ) browseable = yes
        ( ) valid users = nobody
      - 6. ¿Qué opción permite escribir en el recurso?
        (x) read only = no
        ( ) writable = no
        ( ) guest ok = yes
        ( ) create mask = 0755
      - 7. ¿Para qué sirve create mask = 0755?
        ( ) Para dar permisos a la carpeta compartida
        (x) Para fijar los permisos con los que se crean los archivos nuevos
        ( ) Para limitar el tamaño de los archivos
        ( ) Para ocultar el recurso
      - 8. ¿Qué comando comprueba que no hay errores en smb.conf?
        ( ) smbclient -L
        (x) testparm
        ( ) smbpasswd -c
        ( ) samba --check
      - 9. ¿Qué comando lista los recursos que comparte un servidor?
        (x) smbclient -L //IP
        ( ) ls smb://IP
        ( ) testparm //IP
        ( ) mount -t cifs -l //IP
      - 10. ¿Cómo se accede al recurso share desde Windows?
        ( ) smb://IP/share
        (x) \\IP\share
        ( ) //IP:445/share
        ( ) http://IP/share
      - 11. ¿Por qué hay que usar smbpasswd -a para un usuario que ya existe en Linux?
        ( ) Para crearle el home
        (x) Porque Samba tiene su propia base de datos de contraseñas, separada de la del sistema
        ( ) Para darle permisos de administrador
        ( ) Para que pueda entrar por SSH
      - 12. ¿Qué opción de un recurso hace que solo pueda entrar un usuario concreto?
        ( ) guest ok = usuario
        ( ) browseable = usuario
        (x) valid users = usuario
        ( ) read only = usuario

   11. Apache:
      - 1. ¿En qué puertos escucha Apache por defecto?
        ( ) 22 y 443
        (x) 80 para HTTP y 443 para HTTPS
        ( ) 8080 y 8443
        ( ) 631 y 445
      - 2. ¿Cómo se llama el paquete de Apache en Debian y Ubuntu?
        ( ) httpd
        (x) apache2
        ( ) apache
        ( ) nginx
      - 3. ¿Dónde está el contenido web por defecto?
        ( ) /etc/apache2/html
        (x) /var/www/html
        ( ) /srv/www
        ( ) /home/www
      - 4. ¿Qué hay en /etc/apache2/sites-enabled?
        ( ) Copias de los sitios de sites-available
        (x) Enlaces simbólicos a los sitios de sites-available que están activos
        ( ) Las páginas web de cada sitio
        ( ) Los módulos activos
      - 5. ¿Qué comando activa un sitio?
        (x) a2ensite
        ( ) a2enmod
        ( ) systemctl enable sitio
        ( ) apache2ctl start
      - 6. ¿Qué comando desactiva el sitio por defecto?
        ( ) a2dismod 000-default.conf
        (x) a2dissite 000-default.conf
        ( ) rm /var/www/html
        ( ) apache2ctl stop
      - 7. ¿Para qué sirve un VirtualHost?
        ( ) Para crear una máquina virtual
        (x) Para servir varios sitios web desde el mismo servidor según el nombre con el que se pide la página
        ( ) Para cifrar la conexión
        ( ) Para redirigir el puerto 80 al 443
      - 8. ¿Qué indica DocumentRoot?
        ( ) El nombre del sitio
        (x) La carpeta donde está el contenido del sitio
        ( ) El fichero de registro
        ( ) El usuario administrador
      - 9. ¿Qué directivas indican los nombres con los que se pide el sitio?
        (x) ServerName y ServerAlias
        ( ) DocumentRoot y Directory
        ( ) ServerAdmin y ErrorLog
        ( ) Require y AllowOverride
      - 10. ¿Qué comando comprueba que la configuración no tiene errores?
        ( ) testparm
        (x) apache2ctl configtest
        ( ) a2ensite --check
        ( ) systemctl check apache2
      - 11. El nombre tunombre.com no está en ningún DNS. ¿Cómo se prueba el sitio por su nombre?
        ( ) No se puede probar
        ( ) Escribiendo http://tunombre.com:80
        (x) Añadiendo la IP del servidor y el nombre al /etc/hosts del equipo desde el que se abre el navegador
        ( ) Cambiando el ServerName por la IP
      - 12. ¿Qué diferencia hay entre systemctl reload apache2 y restart?
        (x) reload vuelve a leer la configuración sin parar el servicio; restart lo para y lo arranca
        ( ) Ninguna
        ( ) reload solo funciona después de reiniciar el equipo
        ( ) restart no lee la configuración nueva

   12. DHCP y DNS:
      - 1. ¿En qué orden se intercambian los mensajes cuando un cliente pide una IP por DHCP?
        (x) Discover, Offer, Request, Ack
        ( ) Request, Offer, Discover, Ack
        ( ) Offer, Discover, Ack, Request
        ( ) Discover, Request, Offer, Ack
      - 2. ¿Cómo envía el cliente el primer mensaje DHCP, si todavía no tiene IP?
        ( ) A la IP del servidor DHCP
        (x) Por difusión (broadcast)
        ( ) A la puerta de enlace
        ( ) Al servidor DNS
      - 3. ¿Qué es una reserva en un servidor DHCP?
        ( ) Las IP que el servidor no puede repartir nunca
        (x) Una IP que se da siempre al mismo equipo, identificado por su MAC
        ( ) El tiempo que dura la concesión
        ( ) Una IP guardada para el propio servidor
      - 4. ¿Qué opción de DHCP le da al cliente la puerta de enlace?
        ( ) domain-name-servers
        (x) routers
        ( ) gateway-address
        ( ) subnet4
      - 5. ¿Cuál es el servidor DHCP que se usa hoy en Ubuntu Server en lugar de isc-dhcp-server?
        ( ) bind9
        (x) Kea
        ( ) dnsmasq
        ( ) named
      - 6. ¿Qué registro DNS traduce un nombre a una dirección IPv4?
        (x) A
        ( ) PTR
        ( ) MX
        ( ) NS
      - 7. ¿Qué registro DNS indica el servidor de correo de un dominio?
        ( ) A
        ( ) CNAME
        (x) MX
        ( ) SOA
      - 8. ¿Para qué sirve un registro CNAME?
        ( ) Para indicar el servidor DNS de la zona
        (x) Para crear un alias de otro nombre
        ( ) Para traducir una IP a un nombre
        ( ) Para indicar el correo del responsable de la zona
      - 9. ¿Qué es la zona inversa?
        (x) La que traduce direcciones IP a nombres, con registros PTR
        ( ) Una copia de la zona directa en otro servidor
        ( ) La zona de los dominios que no existen
        ( ) La zona que reenvía las consultas a internet
      - 10. ¿Cómo se llama la zona inversa de la red 172.16.0.0/16?
        ( ) 172.16.in-addr.arpa
        (x) 16.172.in-addr.arpa
        ( ) 0.0.16.172.arpa
        ( ) 172.16.0.0.in-addr.arpa
      - 11. ¿Qué hay que hacer cada vez que se cambia un fichero de zona de BIND9?
        ( ) Reiniciar el equipo
        (x) Aumentar el número de serie del SOA y recargar la zona con rndc reload
        ( ) Borrar la caché de los clientes
        ( ) Nada, BIND9 lo detecta solo
      - 12. ¿Qué hace forwarders { 8.8.8.8; }; en la configuración de BIND9?
        ( ) Hace que solo pueda consultar el 8.8.8.8
        (x) Reenvía al 8.8.8.8 las consultas de nombres que no son de sus zonas
        ( ) Copia las zonas al 8.8.8.8
        ( ) Redirige el tráfico web al 8.8.8.8
      - 13. ¿Qué comando hace una consulta inversa de la IP 172.16.0.11?
        ( ) dig 172.16.0.11 PTR
        (x) dig -x 172.16.0.11
        ( ) nslookup -r 172.16.0.11
        ( ) named-checkzone 172.16.0.11

   13. CUPS:
      - 1. ¿Qué es CUPS?
        ( ) Un servidor de archivos
        (x) El sistema de impresión de GNU/Linux y macOS
        ( ) Un gestor de paquetes
        ( ) Un servidor web
      - 2. ¿Qué protocolo y puerto usan los clientes para hablar con CUPS?
        ( ) SMB, puerto 445
        (x) IPP, puerto 631
        ( ) HTTP, puerto 80
        ( ) LPD, puerto 22
      - 3. ¿Qué hacen los filtros de CUPS?
        ( ) Bloquean a los usuarios que no pueden imprimir
        (x) Convierten el trabajo al formato que entiende cada impresora
        ( ) Borran los trabajos antiguos
        ( ) Mandan el trabajo por USB o por red
      - 4. ¿Dónde esperan los trabajos de impresión?
        (x) /var/spool/cups
        ( ) /var/log/cups
        ( ) /etc/cups
        ( ) /tmp/cups
      - 5. ¿Qué comando da de alta, cambia y borra impresoras?
        ( ) lp
        ( ) lpstat
        (x) lpadmin
        ( ) cupsctl
      - 6. ¿Qué comando manda un trabajo a imprimir?
        (x) lp
        ( ) lpstat
        ( ) lpinfo
        ( ) cancel
      - 7. ¿Qué muestra lpstat -o?
        ( ) Las impresoras y cuál es la predeterminada
        (x) Los trabajos que hay en la cola
        ( ) Los controladores disponibles
        ( ) El registro de páginas
      - 8. ¿Qué diferencia hay entre cupsdisable y cupsreject?
        (x) Con cupsdisable los trabajos siguen entrando en la cola pero no se imprimen; con cupsreject no se aceptan trabajos nuevos
        ( ) Ninguna
        ( ) cupsdisable borra la impresora y cupsreject la pausa
        ( ) cupsreject cancela los trabajos que ya hay en la cola
      - 9. ¿Qué hace la opción -E de lpadmin -p pdf-tuapellido -v cups-pdf:/ -m controlador -E?
        ( ) La hace predeterminada
        (x) Habilita la impresora y hace que acepte trabajos
        ( ) La comparte por la red
        ( ) Borra los trabajos anteriores
      - 10. ¿Qué hay que hacer en el servidor para que los clientes puedan usar su impresora?
        ( ) Instalar Samba
        (x) Que CUPS escuche por la red y que la impresora esté compartida (cupsctl --share-printers --remote-any)
        ( ) Abrir el puerto 22
        ( ) Copiar printers.conf a los clientes
      - 11. ¿Cómo se le indica a un cliente cuál es su servidor de impresión?
        ( ) En /etc/hosts
        (x) Con ServerName en /etc/cups/client.conf
        ( ) Con lpadmin -d
        ( ) En /etc/cups/printers.conf
      - 12. ¿En qué fichero queda una línea por cada trabajo impreso, con el usuario y las páginas?
        ( ) /var/log/cups/access_log
        ( ) /var/log/cups/error_log
        (x) /var/log/cups/page_log
        ( ) /etc/cups/printers.conf
