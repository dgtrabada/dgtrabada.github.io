#!/bin/bash
ayuda(){
  echo "Uso:"
  echo "  ./ssh.sh -file <archivo> <N>  crea <archivo> con N intentos de conexión SSH"
  echo "  ./ssh.sh -puerto <archivo>    muestra los intentos aceptados y fallidos por puerto"
  echo "  ./ssh.sh -read <archivo>      muestra los intentos fallidos por usuario y el total"
}
if [ "$1" == "-file" ] && [ $# -eq 3 ]
then
  archivo=$2
  n=$3
  usuarios=(root admin alumno tunombre ubuntu invitado)
  puertos=(22 2222 2022 8022 22022)
  resultados=(Accepted Failed)
  for((i=0;i<$n;i++))
  do
    pid=$((RANDOM % 9000 + 1000))
    resultado=${resultados[$((RANDOM % 2))]}
    usuario=${usuarios[$((RANDOM % 6))]}
    ip=192.168.10.$((RANDOM % 14 + 1))
    puerto=${puertos[$((RANDOM % 5))]}
    echo "sshd[$pid]: $resultado password for $usuario from $ip port $puerto ssh2"
  done > $archivo
elif [ "$1" == "-puerto" ]
then
  if [ ! -f "$2" ]
  then
    echo "Error: el archivo no existe"
  else
    for resultado in Accepted Failed
    do
      echo "$resultado:"
      grep $resultado $2 | cut -d' ' -f9 | sort | uniq -c | sort -nr
    done
  fi
elif [ "$1" == "-read" ]
then
  if [ ! -f "$2" ]
  then
    echo "Error: el archivo no existe"
  else
    grep Failed $2 | cut -d' ' -f5 | sort | uniq -c | sort -nr
    echo "Accepted: $(grep -c Accepted $2)  Failed: $(grep -c Failed $2)"
  fi
else
  ayuda
fi
