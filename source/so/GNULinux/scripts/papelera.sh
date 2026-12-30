#!/bin/bash
papelera=~/.papelera
dias=7
mkdir -p $papelera

case $1 in
  ""|--help)
    echo "Uso: $0 archivo [archivo ...]   mueve los archivos a la papelera"
    echo "     $0 -l                      muestra lo que hay en la papelera"
    echo "     $0 -v                      borra lo que lleva más de $dias días"
    ;;
  -l)
    ls -l $papelera
    ;;
  -v)
    find $papelera -mindepth 1 -maxdepth 1 -mtime +$dias -print -exec rm -r {} +
    ;;
  *)
    for archivo in "$@"
    do
      if ! test -e "$archivo"
      then
        echo "$archivo no existe"
        continue
      fi
      # añadimos la fecha al nombre para no pisar otro que se llame igual
      destino=$papelera/$(basename "$archivo")_$(date +%Y%m%d_%H%M%S_%N)
      # touch pone la fecha de hoy: así -v cuenta los días en la papelera
      mv "$archivo" "$destino" && touch "$destino" && echo "$archivo movido a la papelera"
    done
    ;;
esac
