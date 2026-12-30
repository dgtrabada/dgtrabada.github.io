#!/bin/bash

function ValidarIP(){
  # cuatro grupos de 1 a 3 cifras separados por puntos
  if ! [[ "$1" =~ ^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}$ ]]
  then
    return 1
  fi

  # cada número tiene que ser como mucho 255
  for n in $(echo $1 | tr '.' ' ')
  do
    if [ $n -gt 255 ]
    then
      return 1
    fi
  done

  return 0
}

if [ $# -eq 0 ]
then
  echo "Uso: $0 IP [IP ...]"
  exit 1
fi

for ip in "$@"
do
  if ValidarIP "$ip"
  then
    echo "$ip es correcta"
  else
    echo "$ip no es correcta"
  fi
done
