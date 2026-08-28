#!/bin/bash

#---------------------------------------------------------------------------------------------
#Ejercicios: Practica 2, ejercicio 7
#Algoritmos:Este script evalua una expresion matematica como parametro
#---------------------------------------------------------------------------------------------

set -o errexit # Finaliza si un comando genera error
set -o pipefail #Finaliza si un comando con pipe falla
set -o nounset #Finaliza si el script usa una variable no declarada

#Funcion de ayuda
function ayuda () {
  cat << DESCRIPCION_AYUDA
SYNOPSIS
 $0 "EXPRESION"

DESCRIPCION
 Evalua una expresion matematica dada como parametro

CODIGO DE RETORNO
 1 Si no se proporiona una expresion
 2 Si la expresion no es valida
DESCRIPCION_AYUDA
}

#---------------- PROGRAMA PRINCIPAL -----------------------------

#Verificacion de parametros
if [ $# -ne 1]; then
  echo "Se debe proporcionar una expresion matematica."
  ayuda
  exit 1
fi

# La expresion es el primer parametro
expresion=$1

# Evaluar la expresion usando bc
resultado=$(echo "$expresion" | bc -l)

#Verificar si bc tuvo un error
if [ $? -ne 0 ]; then
  echo "La expresion no es valida"
  ayuda
  exit 2
fi

echo "El resultado de la expresion '$expresion' es: $resultado"