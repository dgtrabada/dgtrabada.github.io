#!/bin/bash

# parking.sh - registra las entradas y salidas de un parking
# Termina al pulsar Intro sin escribir matrícula

fichero=parking.txt
touch $fichero

read -p "Matrícula: " mat
while [ -n "$mat" ]
do
  mat=${mat^^}                          # a mayúsculas: 1234abc -> 1234ABC
  # 4 cifras y 3 letras sin vocales (las matrículas españolas no llevan vocales, Ñ ni Q)
  if [[ "$mat" =~ ^[0-9]{4}[BCDFGHJKLMNPRSTVWXYZ]{3}$ ]]; then
    if grep -q "^$mat:" $fichero; then
      entrada=$(grep "^$mat:" $fichero | cut -d: -f2-)
      echo "$mat sale. Entró el $entrada"
      sed -i "/^$mat:/d" $fichero       # lo borramos: ya no está dentro
    else
      echo "$mat:$(date '+%d/%m/%Y a las %H:%M')" >> $fichero
      echo "$mat entra"
    fi
  else
    echo "Matrícula incorrecta (formato 1234BCD)"
  fi
  read -p "Matrícula: " mat
done

echo "Coches dentro: $(wc -l < $fichero)"
