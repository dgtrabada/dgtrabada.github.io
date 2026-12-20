#!/bin/bash

# vigila_fotos.sh - retira las fotos grandes que guardan los usuarios
# Uso: sudo ./vigila_fotos.sh [carpeta] [tamaño]   (por defecto /home y 1M)

carpeta=${1:-/home}
tam=${2:-1M}
D=/root/fotos_retiradas      # aquí se guardan las fotos retiradas y el registro

mkdir -p $D

# -printf "%u:%p\n" escribe propietario:ruta de cada foto
# -path $D -prune evita volver a buscar en las fotos ya retiradas
find "$carpeta" -path $D -prune -o -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" \) \
     -size +$tam -printf "%u:%p\n" 2>/dev/null |
grep -v "^root:" |                       # root sí puede tener fotos
while IFS=: read usuario foto
do
  mkdir -p "$D/$usuario"
  mv --backup=numbered "$foto" "$D/$usuario/"     # si ya hay una con ese nombre, no la pisa
  echo "$(date '+%d/%m/%Y %H:%M') usuario:$usuario foto:$(basename "$foto")" >> $D/fotos.log
  echo "Retirada $foto de $usuario"
done

echo "Registro en $D/fotos.log"
