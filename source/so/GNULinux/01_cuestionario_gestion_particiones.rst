************************************
Cuestionario gestión de particiones
************************************

.. cuestionario::

   1. Conceptos de montaje:
      - 1. ¿Qué es un punto de montaje?
        ( ) Un lugar donde se almacenan archivos temporales
        ( ) Una ubicación donde se guarda la información de inicio del sistema
        (x) Una ubicación en el sistema de archivos donde se adjunta otro sistema de archivos
        ( ) Una carpeta oculta en el directorio raíz del sistema
      - 2. ¿Qué es el punto de montaje raíz en Linux?
        ( ) Un punto de montaje donde se almacenan archivos de arranque
        ( ) Una ubicación temporal para guardar archivos temporales
        ( ) Una carpeta donde se montan dispositivos USB
        (x) El punto de inicio del sistema de archivos, marcado como /
      - 3. ¿Cuál es el propósito del directorio /mnt?
        ( ) Almacenar archivos temporales del sistema
        (x) Servir de lugar para montar temporalmente sistemas de archivos adicionales
        ( ) Almacenar archivos multimedia
        ( ) Guardar copias de seguridad del sistema
      - 4. ¿Qué sucede si intentas desmontar un punto de montaje que está en uso?
        ( ) El proceso se completa sin problemas
        (x) Recibirás un mensaje de error indicando que el dispositivo está ocupado
        ( ) El sistema se reiniciará automáticamente
        ( ) El punto de montaje se desmontará automáticamente
      - 5. ¿Cuál es el propósito del directorio /lost+found?
        ( ) Guardar los archivos borrados, como una papelera
        ( ) Almacenar copias de seguridad del sistema
        ( ) Guardar archivos temporales de la shell
        (x) Almacenar archivos recuperados después de un fallo del sistema de archivos

   2. Nombres de particiones:
      - 1. ¿Cómo se llama la primera partición del primer disco duro SATA?
        (x) /dev/sda1
        ( ) /part/1
        ( ) No tiene nombre hasta que se monta
      - 2. ¿Cómo se llama la primera partición del segundo disco duro SATA?
        (x) /dev/sdb1
        ( ) /part/2
        ( ) No tiene nombre hasta que se monta
      - 3. ¿Cómo averiguarías si se encuentra montada en estos momentos?
        (x) df -h
        ( ) cat /etc/fstab
        ( ) du
      - 4. ¿Cómo se llama la primera partición del primer disco NVMe?
        (x) /dev/nvme0n1p1
        ( ) /dev/nvme1
        ( ) /dev/sda1

   3. Fíjate en el siguiente pantallazo de GParted:
      imagen: imagenes/quiz_gparted_home.png 600
      - 1. ¿Dónde está montado el sistema operativo?
        (x) En /
        ( ) En /home
        ( ) En linux-swap
      - 2. ¿Qué sistema de archivos tiene?
        (x) ext4
        ( ) linux-swap
        ( ) ntfs

   4. Fíjate en el siguiente pantallazo de GParted:
      imagen: imagenes/quiz_gparted_ntfs.png 600
      - 1. ¿Qué comando utilizarías para montar la 2ª partición en /media?
        (x) sudo mount /dev/sda2 /media
        ( ) sudo mount nfs /media
        ( ) sudo mount 2par /media

   5. Ejecutamos el comando **df -h** y obtenemos:
      imagen: imagenes/quiz_df_servidor.png
      - 1. Si quisiéramos desmontar la 1ª partición del 2º disco duro, ¿qué comando ejecutaríamos?
        (x) sudo umount /boot
        ( ) sudo umount /state/partition1
        ( ) sudo mount /dev/sdb1
        ( ) sudo umount /dev/sda2
      - 2. Queremos montar la 2ª partición del 2º disco duro en /media/a, ¿qué comando ejecutamos?
        (x) sudo mount /dev/sdb2 /media/a
        ( ) sudo mount /media/a /dev/sdb2
        ( ) sudo mount /dev/sda2 /media/a
        ( ) sudo mount /dev/sdb2

   6. Montar y desmontar a mano:
      - 1. ¿Cómo montarías la 1ª partición del 1º disco duro en /mnt?
        (x) sudo mount /dev/sda1 /mnt
        ( ) sudo mount /dev/sda1
        ( ) sudo mount /mnt /dev/sda1
      - 2. ¿Cómo la desmontarías?
        (x) sudo umount /mnt
        ( ) sudo unmount /mnt
        ( ) sudo mount -d /mnt

   7. Ejecutamos el siguiente comando:
      imagen: imagenes/quiz_df_usb.png
      - 1. ¿Cuántas particiones están montadas?
        (x) 3
        ( ) 1
        ( ) 9
      - 2. Si quisiéramos desmontar la memoria USB que está montada en /media/dani/5638-6DD4, ¿qué comando ejecutaríamos?
        (x) sudo umount /media/dani/5638-6DD4
        ( ) sudo umount 5638-6DD4
        ( ) sudo umount /dev/sda6
        ( ) sudo rm /media/dani/5638-6DD4

   8. Ejecutamos los siguientes comandos:
      imagen: imagenes/quiz_fdisk_df.png 500
      - 1. ¿Cuántas particiones con sistema de archivos (que se puedan montar) no están montadas?
        (x) 2
        ( ) 1
        ( ) 4
      - 2. ¿Cuántos discos duros reconoce el sistema?
        (x) 2
        ( ) 1
        ( ) 6
      - 3. Queremos desmontar la primera partición del disco sdf, ¿qué comando ejecutaríamos?
        (x) sudo umount /media/DANI
        ( ) sudo umount /dev/sdf
        ( ) sudo umount /dev/sda1

   9. Formatear y swap:
      - 1. ¿Qué comando da formato ext4 a la partición /dev/sdb1?
        (x) mkfs.ext4 /dev/sdb1
        ( ) mount -t ext4 /dev/sdb1
        ( ) fdisk ext4 /dev/sdb1
      - 2. ¿Qué comando convierte la partición /dev/sdb2 al formato swap?
        (x) mkswap /dev/sdb2
        ( ) mkfs.swap /dev/sdb2
        ( ) swapon /dev/sdb2
      - 3. ¿Cómo activamos esa partición de swap?
        (x) swapon /dev/sdb2
        ( ) mkswap /dev/sdb2
        ( ) mount /dev/sdb2 /swap
      - 4. ¿Y cómo la desactivamos?
        (x) swapoff /dev/sdb2
        ( ) umount /dev/sdb2
        ( ) swapon -d /dev/sdb2
      - 5. ¿Qué utilidad detecta, verifica y corrige los errores del sistema de archivos?
        (x) fsck
        ( ) fdisk
        ( ) df
        ( ) mkfs
      - 6. Para usar el archivo /swapfile como swap, después de crearlo con fallocate, ¿qué permisos le damos?
        (x) 600, para que solo root pueda leerlo
        ( ) 755, como un programa
        ( ) 644, para que todos puedan leerlo
      - 7. ¿Qué comando muestra las swap activas, tanto particiones como archivos?
        (x) swapon --show
        ( ) mkswap --show
        ( ) df -h

   10. fdisk y otras utilidades:
      - 1. ¿Qué comando muestra los discos y particiones que hay en el sistema?
        (x) fdisk -l
        ( ) fdisk --show
        ( ) ls /dev/discos
      - 2. Dentro de fdisk, ¿qué tecla crea una partición nueva?
        (x) n
        ( ) c
        ( ) p
        ( ) w
      - 3. ¿Y cuál escribe los cambios en el disco?
        (x) w
        ( ) q
        ( ) s
        ( ) p
      - 4. ¿Qué comando muestra información de todos los dispositivos de bloque?
        (x) lsblk -a
        ( ) du -skh
        ( ) mount -a
      - 5. ¿Qué comando sirve para determinar el tipo de un archivo?
        (x) file
        ( ) stat
        ( ) type
      - 6. ¿Qué hace dd if=/dev/zero of=/dev/sda bs=512 count=1?
        (x) Borra el MBR y su tabla de particiones (escribe ceros en el primer sector)
        ( ) Borra todo el contenido del disco
        ( ) Crea una copia de seguridad del primer disco
      - 7. ¿Qué comando muestra lo que ocupa un directorio?
        (x) du -sh
        ( ) df -h
        ( ) free
      - 8. Dentro de fdisk, ¿qué tecla sale sin guardar los cambios?
        (x) q
        ( ) w
        ( ) d
        ( ) x

   11. El archivo /etc/fstab. Fíjate en esta línea:
      fichero: /etc/fstab
         /dev/sdb1   /datos   ext4   defaults   0   2
      - 1. ¿Qué indica la segunda columna (/datos)?
        (x) El punto de montaje
        ( ) El dispositivo
        ( ) La etiqueta del disco
      - 2. ¿Qué indica la tercera columna (ext4)?
        (x) El sistema de archivos
        ( ) Las opciones de montaje
        ( ) El tipo de disco
      - 3. ¿A qué equivale la opción defaults?
        (x) rw, suid, dev, exec, auto, nouser y async
        ( ) Solo lectura y sin ejecución
        ( ) A no usar ninguna opción
      - 4. ¿Qué opción monta el dispositivo en solo lectura?
        (x) ro
        ( ) rw
        ( ) noauto
        ( ) read
      - 5. ¿Qué opción impide ejecutar los binarios almacenados en el dispositivo?
        (x) noexec
        ( ) nosuid
        ( ) ro
        ( ) nodev
      - 6. ¿Qué indica el último campo (el 2)?
        (x) El orden en que fsck revisará la partición durante el arranque
        ( ) El número de copias de seguridad
        ( ) La prioridad de montaje
      - 7. Si ese campo es 0...
        (x) La partición no se revisa
        ( ) La partición se revisa la primera
        ( ) No se monta
      - 8. ¿Qué comando monta todo lo que está pendiente en el fstab (útil para probarlo sin reiniciar)?
        (x) mount -a
        ( ) fsck -a
        ( ) mount --fstab
      - 9. Hoy en el fstab se suele poner UUID=... en lugar de /dev/sdb1. ¿Por qué?
        (x) Porque el nombre /dev/sdb1 puede cambiar si se conecta o se quita otro disco, y el UUID no
        ( ) Porque así el disco se monta más rápido
        ( ) Porque /dev/sdb1 solo vale para discos SATA
      - 10. ¿Qué comando muestra el UUID de cada partición?
        (x) blkid
        ( ) df -h
        ( ) fdisk -l
      - 11. ¿Qué comando comprueba que /etc/fstab no tiene errores antes de reiniciar?
        (x) findmnt --verify
        ( ) mount -a --test
        ( ) fsck /etc/fstab
      - 12. ¿Qué opción hace que el equipo arranque aunque falte ese disco?
        (x) nofail
        ( ) noauto
        ( ) defaults
        ( ) ro
