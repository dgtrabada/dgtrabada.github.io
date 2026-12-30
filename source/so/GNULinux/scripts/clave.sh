#!/bin/bash

read -s -p "Contraseña: " clave     # -s no muestra lo que se escribe
echo
fallos=0

if [ ${#clave} -lt 8 ]
then
  echo "Tiene que tener al menos 8 caracteres"
  fallos=$((fallos+1))
fi

if ! [[ "$clave" =~ [0-9] ]]
then
  echo "Tiene que tener algún número"
  fallos=$((fallos+1))
fi

if ! [[ "$clave" =~ [[:punct:]] ]]
then
  echo "Tiene que tener algún símbolo"
  fallos=$((fallos+1))
fi

if [ $fallos -eq 0 ]
then
  echo "La contraseña es segura"
else
  echo "La contraseña no es segura"
  exit 1
fi
