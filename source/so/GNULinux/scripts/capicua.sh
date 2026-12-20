#!/bin/bash

# capicua.sh - dice si un número es capicúa; termina al escribir 0

read -p "Dime un número (0 para salir): " num
while [ "$num" != "0" ]
do
  # =~ compara con una expresión regular: ^[0-9]+$ = solo cifras, al menos una
  if [[ "$num" =~ ^[0-9]+$ ]]; then
    # rev le da la vuelta a la cadena
    if [ "$(echo $num | rev)" == "$num" ]; then
      echo "$num es capicúa"
    else
      echo "$num no es capicúa"
    fi
  else
    echo "Escribe solo números"
  fi
  read -p "Dime un número (0 para salir): " num
done
