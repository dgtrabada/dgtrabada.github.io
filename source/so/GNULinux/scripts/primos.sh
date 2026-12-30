#!/bin/bash

function EsPrimo(){
  if [ $1 -lt 2 ]; then return 1; fi

  # si no hay ningún divisor hasta la raíz cuadrada, es primo
  for ((i=2;i*i<=$1;i++))
  do
    if [ $(($1%i)) -eq 0 ]; then return 1; fi
  done

  return 0
}

if [ $# -ne 2 ]
then
  echo "Uso: $0 A B"
  exit 1
fi

for ((n=$1;n<=$2;n++))
do
  if EsPrimo $n
  then
    echo -n "$n "
  fi
done
echo
