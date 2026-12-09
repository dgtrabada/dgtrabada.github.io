#!/bin/bash

# Prueba todas las opciones de ssh.sh

function run() {
  echo ""
  echo -e "\033[33m### $* \033[0m"
  "$@"
}

run ./ssh.sh
run ./ssh.sh -help
run ./ssh.sh -file conexiones.dat 30
run head -5 conexiones.dat
run ./ssh.sh -file conexiones.dat
run ./ssh.sh -puerto ssh.dat
run ./ssh.sh -read ssh.dat
run ./ssh.sh -puerto noexiste.dat
run ./ssh.sh -read noexiste.dat
