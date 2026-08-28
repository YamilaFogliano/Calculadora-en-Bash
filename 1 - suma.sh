#!/bin/bash

#---------------------------------------------------------------------------------------------
#Ejercicio: Práctica 2, Ejercicio 1 (suma)
#Algoritmo: Este script realiza la suma de dos numeros decimales dados como parametros.
#---------------------------------------------------------------------------------------------

set -o errexit # Finaliza si un comando genera error
set -o pipefail #Finaliza si un comando con pipe falla
set -o nounset #Finaliza si el script usa una variable no declarada

#Funcion de ayuda
#Este script realiza la suma de dos numeros dados como parametros
function ayuda () {
  cat << DESCRIPCION_AYUDA
SYNOPSIS
  $0 NUM1 NUM2

DESCRIPCION
  Realiza la suma de dos numeros decimales dados como parametros

CODIGOS DE RETORNO
  1 Si el numero de parametro de incorrecto
  2 si uno o ambos parametros no son numeros validos

DESCRIPCION_AYUDA
}

# ----- PROGRAMA PRINCIPAL -------

#Verificacion de parametros
if [ $# -ne 2 ]; then
  echo "Se deben proporcionar exactamente dos numeros."
  ayuda
  exit 1
fi

NUM1=$1
NUM2=$2

#Verificar que los parametros sean numeros validos
if ! [[ "$NUM1" =~ ^-?[0-9]+(\.[0-9]+)?$ ]] || ! [[ "$NUM2" =~ ^-?[0-9]+(\.[0-9]+)?$ ]]; then
  echo "Los parametros deben ser numeros validos."
  ayuda
  exit 2
fi

resultado=$(echo "$NUM1+$NUM2" | bc)

echo "El resultado de la suma es: $resultado"

