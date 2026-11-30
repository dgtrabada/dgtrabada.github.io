@echo off
color F0
Title Menu - 
cls
 
:Menu
Title Menu -
cls
Echo.
Echo.
Echo Hola! Estas en el menu principal.
Echo.
Echo.
Echo 1. Apagar
Echo 2. Reiniciar
Echo 3. Cerrar Sesion
Echo 4. Apagar en ... (Segundos)
Echo 5. Reiniciar en ... (Segundos)
Echo 6. Cerrar Sesion en ... (Segundos)
Echo 7. Buscar en Internet
Echo 8. Salir del Programa
Echo.
 
set /p menup=Escribe el numero de la opcion elegida (Sin punto): 
if %menup%==1 goto Apagar
if %menup%==2 goto Reiniciar
if %menup%==3 goto CerrarSesion
if %menup%==4 goto Apagaren
if %menup%==5 goto Reiniciaren
if %menup%==6 goto CerrarSesionen...
if %menup%==7 goto Buscar
if %menup%==8 goto Salir
:Apagar
cls
shutdown -s
exit
 
:Reiniciar
cls
shutdown -r
exit
 
:CerrarSesion
cls
shutdown -f
 
exit
 
:Apagaren
cls
color F0
title Temporizador para apagar PC
echo Elija en cuanto tiempo quiere apagar su PC
set /p o1=En cuanto tiempo quiere apagar su PC? (En segundos) 
 
 
pause
shutdown -s -t %o1% -c "Su pc se apagara"
exit
 
:Reiniciaren
 
cls
color F0
title Temporizador para Reiniciar PC 
echo Elija en cuanto tiempo quiere Reiniciar su PC
set /p o2=En cuanto tiempo quiere Reiniciar su PC? (En segundos) 
 
pause
exit
shutdown -r -t %o2% -c "Su pc se Reiniciara"
exit
 
:Salir
 
Exit
 
:CerrarSesionen...
cls
@echo off 
color F0
title Temporizador para cerrar sesion
echo Elija en cuanto tiempo quiere serrar su sesion
set /p o1=En cuanto tiempo quiere serrar su sesion? (En segundos) 
 
pause
shutdown -f -t %o1% -c "Su pc se apagara"
 
:Buscar
 
exit
 
 
