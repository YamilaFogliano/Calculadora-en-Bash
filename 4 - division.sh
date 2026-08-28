#!/bin/bash

#---------------------------------------------------------------------------------------------
# Ejercicio: Practica 2, ejercicio 4 (division)
# Algoritmo: Este script realiza la division de dos numeros decimales dados  como parametros
#---------------------------------------------------------------------------------------------

set -o errexit  # Finaliza si un comando genera error
set -o pipefail # Finaliza si un comando con pipe falla
set -o nounset  # Finaliza si el script usa una variable no declarada

# Funcion de ayuda
function ayuda_division () {
  cat << DESCRIPCION_AYUDA

SYNOPSIS
  $0 NUM1 NUM2

DESCRIPCION
  Realizar la division de dos numeros decimales dados como parametros

CODIGO DE RETORNO
 1 Si el numero de parametros es incorrecto
 2 Si uno o ambos parametros no son numeros validos
 3 Si se intenta dividir por cero

DESCRIPCION_AYUDA
}

#-------------PROGRAMA PRINCIPAL ----------------

if [ $# -ne 2 ]; then
  echo "Se deben proporcionar exactamente dos numeros."
  ayuda_division
  exit 1
fi

NUM1=$1
NUM2=$2

if ! [[ "$NUM1" =~ ^-?[0-9]+(\.[0-9]+)?$ ]] || ! [[ "$NUM2" =~ ^-?[0-9]+(\.[0-9]+)?$ ]] || [[ "$NUM2" == "0" ]]; then
  echo "Los parametros deben ser numeros validos."
  ayuda_division
  exit 2
fi

resultado_division=$(echo "$NUM1/$NUM2" | bc)
echo "El resultado de la division es: $resultado_division"