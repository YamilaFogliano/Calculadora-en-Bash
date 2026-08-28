#!/bin/bash

#---------------------------------------------------------------------------------------------
# Ejercicio: Practica 2, ejercicio 3 (multiplicacion)
# Algoritmo: Este script realiza la multiplicacion de dos numeros decimales dados como parametros
#---------------------------------------------------------------------------------------------

set -o errexit # Finaliza si un comando genera error
set -o pipefail #Finaliza si un comando con pipe falla
set -o nounset #Finaliza si el script usa una variable no declarada

#Funcion de ayuda
function ayuda_multiplicacion() {
  cat << DESCRIPCION_AYUDA
SYNOPSIS
  $0 NUM1 NUM2

DESCRIPCION
  Realiza la multiplicacion de dos numeros decimales dados como parametros

CODIGOS DE RETORNO
 1 Si el numero de pamarmetros es incorrecto
 2 Si uno o ambos parametros no son numeros validos
DESCRIPCION_AYUDA
}

# ----------- PROGRAMA PRINCIPAL ------------------

if [ $# -ne 2 ]; then
  echo "Se deben proporcionar exactamente dos numeros."
  ayuda_multiplicacion
  exit 1
fi

NUM1=$1
NUM2=$2

if ! [[ "$NUM1" =~ ^-?[0-9]+(\.[0-9]+)?$ ]] || ! [[ "$NUM2" =~ ^-?[0-9]+(\.[0-9]+)?$ ]]; then
  echo "Los parametros deben ser numeros validos."
  ayuda_multiplicacion
  exit 2
fi

resultado_multiplicacion=$(echo "$NUM1*$NUM2" | bc)
echo "El resultado de la multiplicacion es: $resultado_multiplicacion"
