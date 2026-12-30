#!/bin/bash
archivo=${1:-equipos.txt}

if ! test -f "$archivo"
then
  echo "No existe el archivo $archivo"
  exit 1
fi

caidos=0
while read -r nombre ip
do
  if [ -z "$nombre" ]; then continue; fi     # saltamos las líneas vacías

  # un solo ping y, como mucho, 1 segundo de espera
  if ping -c 1 -W 1 $ip > /dev/null 2>&1
  then
    printf "%-15s %-15s responde\n" "$nombre" "$ip"
  else
    printf "%-15s %-15s NO responde\n" "$nombre" "$ip"
    caidos=$((caidos+1))
  fi
done < "$archivo"

echo "Equipos que no responden: $caidos"
