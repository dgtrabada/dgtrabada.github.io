#!/bin/bash

# el resto de dividir el año entre 12 es la posición en el array
animales=(mono gallo perro cerdo rata buey tigre conejo dragón serpiente caballo cabra)

read -p "¿En qué año naciste? " anio

if [[ "$anio" =~ ^[1-9][0-9]{3}$ ]]
then
  echo "Tu animal es: ${animales[$((anio%12))]}"
else
  echo "Escribe un año de cuatro cifras"
  exit 1
fi
