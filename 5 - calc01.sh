#!/bin/bash

#-----------------------------------------------------------------------------------------------------------------------------------------------
# Ejercicio: Practica 2, Ejercicio 5 (calc01.sh)
# Algoritmo: Este script llama a los scripts de suma, resta, multiplicacion y division para realizar determinadas operaciones entre dos numeros.
#-----------------------------------------------------------------------------------------------------------------------------------------------

set -o errexit # Finaliza si un comando genera error
set -o pipefail #Finaliza si un comando con pipe falla
set -o nounset #Finaliza si el script usa una variable no declarada

#-------------- programa principal --------------

NUM1=$1
NUM2=$2

#Llamar a las funciones

sh ./suma.sh $NUM1 $NUM2
sh ./resta.sh $NUM1 $NUM2
sh ./multiplicacion.sh $NUM1 $NUM2
sh ./division.sh $NUM1 $NUM2