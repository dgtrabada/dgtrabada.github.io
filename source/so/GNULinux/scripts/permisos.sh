#!/bin/bash

# rwxr-x--- -> 750
function ANumero(){
  local total=""
  for i in 0 3 6                  # dueño, grupo y otros
  do
    local n=0
    if [ "${1:$i:1}" == "r" ];       then n=$((n+4)); fi
    if [ "${1:$((i+1)):1}" == "w" ]; then n=$((n+2)); fi
    if [ "${1:$((i+2)):1}" == "x" ]; then n=$((n+1)); fi
    total=$total$n
  done
  echo $total
}

# 750 -> rwxr-x---
function ALetras(){
  local letras=(--- --x -w- -wx r-- r-x rw- rwx)     # de 0 a 7
  echo "${letras[${1:0:1}]}${letras[${1:1:1}]}${letras[${1:2:1}]}"
}

if [[ "$1" =~ ^[0-7]{3}$ ]]
then
  ALetras $1
elif [[ "$1" =~ ^([r-][w-][x-]){3}$ ]]
then
  ANumero $1
else
  echo "Uso: $0 750   o   $0 rwxr-x---"
  exit 1
fi
