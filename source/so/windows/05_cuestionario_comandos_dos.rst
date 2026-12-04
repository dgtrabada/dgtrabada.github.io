****************************
Cuestionario comandos MS-DOS
****************************

.. cuestionario::

   1. Navegación:
      - 1. ¿Qué comando muestra la ruta en la que te encuentras?
        (x) cd
        ( ) pwd
        ( ) dir
        ( ) path
      - 2. ¿Cómo subes al directorio padre?
        (x) cd ..
        ( ) cd /
        ( ) cd -
        ( ) cd ~
      - 3. ¿Qué comando limpia la pantalla?
        (x) cls
        ( ) clear
        ( ) del
        ( ) reset
      - 4. ¿Cómo cambias a la unidad E:?
        (x) Escribiendo E: (o cd /d E:)
        ( ) cd E:
        ( ) unidad E:
      - 5. ¿Cuál es el equivalente en Windows del ls de GNU/Linux?
        (x) dir
        ( ) list
        ( ) type
        ( ) tree

   2. dir y atributos:
      - 1. ¿Cómo listas los archivos ocultos?
        (x) dir /ah
        ( ) dir /h
        ( ) dir /a
        ( ) dir /s
      - 2. ¿Cómo listas los archivos ordenados por tamaño, el más pequeño primero?
        (x) dir /os
        ( ) dir /o-s
        ( ) dir /s
        ( ) dir /od
      - 3. ¿Y ordenados por fecha, el más antiguo primero?
        (x) dir /od
        ( ) dir /o-d
        ( ) dir /d
        ( ) dir /os
      - 4. ¿Qué comando hace oculta la carpeta A?
        (x) attrib +h A
        ( ) attrib -h A
        ( ) attrib +r A
        ( ) hide A
      - 5. ¿Qué atributo activa attrib +r sobre un archivo?
        (x) Solo lectura
        ( ) Archivo listo para copia de seguridad
        ( ) Archivo de sistema
      - 6. ¿Cómo le quitas el atributo de oculto a la carpeta A?
        (x) attrib -h A
        ( ) attrib +h A
        ( ) attrib -r A
        ( ) unhide A

   3. Carpetas y archivos:
      - 1. ¿Qué comando crea un directorio?
        (x) md
        ( ) rd
        ( ) cd
        ( ) new
      - 2. ¿Qué hace mkdir A B C?
        (x) Crea tres directorios: A, B y C
        ( ) Crea el directorio C dentro de B, dentro de A
        ( ) Da un error
      - 3. ¿Cómo borras el directorio A con todos sus subdirectorios y sin que pregunte?
        (x) rd /S /Q A
        ( ) rd A
        ( ) del /S A
        ( ) rd /Q A
      - 4. ¿Qué comando cambia el nombre de un archivo o directorio?
        (x) ren
        ( ) move
        ( ) copy
        ( ) mv
      - 5. ¿Cómo copias el directorio A al directorio B con todas sus subcarpetas (incluso vacías) y archivos ocultos?
        (x) xcopy A B /E /H /C /K
        ( ) copy A B
        ( ) move A B /E
      - 6. ¿Qué comando muestra el árbol de directorios?
        (x) tree
        ( ) dir /s
        ( ) ls -R
        ( ) path
      - 7. ¿Qué comando muestra el contenido de un fichero de texto?
        (x) type
        ( ) cat
        ( ) more
        ( ) echo
      - 8. ¿Qué comando compara dos archivos?
        (x) fc
        ( ) diff
        ( ) comp
        ( ) find

   4. Redirección y variables:
      - 1. ¿Cómo añades la palabra adios al final de salida.txt sin borrar su contenido?
        (x) echo adios >> salida.txt
        ( ) echo adios > salida.txt
        ( ) type adios >> salida.txt
        ( ) echo adios < salida.txt
      - 2. ¿Qué muestra echo %COMPUTERNAME%?
        (x) El nombre del equipo
        ( ) El nombre del usuario
        ( ) El dominio
      - 3. ¿Qué variable contiene el nombre del usuario actual?
        (x) %USERNAME%
        ( ) %USER%
        ( ) %HOMEPATH%
        ( ) %COMPUTERNAME%
      - 4. Con a=1 y b=3, ¿qué muestra set /a sum=a+b seguido de echo %sum%?
        (x) 4
        ( ) a+b
        ( ) 13
        ( ) 1+3
      - 5. ¿Y set str=%a%+%b% seguido de echo %str%?
        (x) 1+3
        ( ) 4
        ( ) a+b
        ( ) 13
      - 6. ¿Qué opción de find muestra solo el número de líneas que contienen la cadena?
        (x) /C
        ( ) /N
        ( ) /V
        ( ) /I
      - 7. ¿Y cuál ignora mayúsculas y minúsculas?
        (x) /I
        ( ) /C
        ( ) /V
        ( ) /N
      - 8. ¿Qué comando ordena el contenido de un archivo?
        (x) sort
        ( ) find
        ( ) order
        ( ) fc

   5. Red y sistema:
      - 1. ¿Cómo compruebas la conectividad con 8.8.8.8?
        (x) ping 8.8.8.8
        ( ) tracert 8.8.8.8
        ( ) ipconfig 8.8.8.8
        ( ) netstat 8.8.8.8
      - 2. ¿Qué comando muestra la configuración de red TCP/IP?
        (x) ipconfig
        ( ) ifconfig
        ( ) netstat
        ( ) ver
      - 3. ¿Qué comando muestra la versión del sistema operativo?
        (x) ver
        ( ) winver /c
        ( ) systeminfo /ver
        ( ) version
      - 4. ¿Qué comando lista los procesos en ejecución?
        (x) tasklist
        ( ) ps
        ( ) taskkill
        ( ) top
      - 5. ¿Cómo matas el proceso bloc.exe por su nombre?
        (x) taskkill /IM bloc.exe
        ( ) taskkill /PID bloc.exe
        ( ) kill bloc.exe
        ( ) tasklist /IM bloc.exe
      - 6. ¿Qué comando comprueba y repara los archivos del sistema?
        (x) sfc /scannow
        ( ) chkdsk /f
        ( ) dism /scan
        ( ) defrag C:
      - 7. ¿Cómo reinicias el equipo inmediatamente desde la terminal?
        (x) shutdown /r /t 0
        ( ) shutdown /s /t 0
        ( ) shutdown /r /t 60
        ( ) restart now
      - 8. ¿Qué comando muestra la ruta que siguen los paquetes hasta un destino?
        (x) tracert
        ( ) ping
        ( ) netstat
        ( ) route
