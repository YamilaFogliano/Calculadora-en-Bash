#!/bin/bash

#---------------------------------------------------------------------------------------------
#Ejercicios: Practica 2, ejercicio 6
#Algoritmo: Este script realiza operaciones basicas entre dos numeros sin llamar a los scripts
#---------------------------------------------------------------------------------------------

set -o errexit # Finaliza si un comando genera error
set -o pipefail #Finaliza si un comando con pipe falla
set -o nounset #Finaliza si el script usa una variable no declarada

#-------------------------------------------------------
#Ejercicios: Practica 2, ejercicio 6
#Algoritmo: Este script realiza operaciones basicas entre dos numeros sin llamar a los scripts
#-------------------------------------------------------

# Funcion de ayuda
function ayuda () {
  cat << DESCRIPCION_AYUDA

SYNOPSIS
  $0 NUM1 NUM2

DESCRIPCION
  Realiza operaciones basicas como suma, resta, multilpicacion y division entre dos numeros decimales sin                                                                                                                                    llamaar a los acripst anteriores

CODIGO DE RETORNO
  1 Si el numero de parametros es incorrecto
  2 Si uno o ambos parametros no son numeros validos
  3 Si la division es por cero
DESCRIPCION_AYUDA
}

#-------------- PROGRAMA PRINCIPAL------------------

#Verificacion de parametros
if [ $# -ne 2 ]; then
  echo "Se deben proporcionar exactamente dos numeros."
  ayuda
  exit 1
fi

NUM1=$1
NUM2=$2

# Verificar que los parametros sean validos
if ! [[ "$NUM1" =~ ^-?[0-9]+(\.[0-9]+)?$ ]] || ! [[ "$NUM2" =~ ^-?[0-9]+(\.[0-9]+)?$ ]]; then
  echo "Los parametros deben ser numeros validos"
  ayuda
  exit 2
fi

# Realizar la suma
resultado_suma=$(echo "$NUM1+$NUM2" | bc)
echo "El resultado de la suma es: $resultado_suma"

#Realizar la resta
resultado_resta=$(echo "$NUM1-$NUM2" | bc)
echo "El resultado de la resta es: $resultado_resta"

#Realizar la multiplicacion
resultado_multiplicacion=$(echo "$NUM1*$NUM2" | bc)
echo "El resultado de la multiplicacion es: $resultado_multiplicacion"

#Realizar la division
if [ "$NUM2" == "0" ]; then
  echo "No se puede dividir por cero"
  ayuda
  exit 3
fi
resultado_division=$(echo "$NUM1/$NUM2" | bc -l)
echo "El resultado de la division es: $resultado_division"