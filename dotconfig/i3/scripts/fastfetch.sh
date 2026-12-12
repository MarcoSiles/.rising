#!/bin/bash

while true; do
  clear
  fastfetch
  sleep 60
done

#
#echo "Presiona ENTER para actualizar o 'q' + ENTER para salir..."
#
#while true; do
#    clear
#    fastfetch
#    echo ""
#    echo "Presiona ENTER para actualizar o 'q' para salir:"
#
#    # Lee una línea de entrada
#    read -r input
#
#    # Si el usuario escribe 'q' o 'Q', sale del bucle
#    if [[ "$input" == "q" || "$input" == "Q" ]]; then
#        break
#    fi
#
#    # Si presiona solo Enter (input vacío), el bucle continúa y hace refresh
#    # No hace falta hacer nada, el bucle sigue automáticamente
#done
#
#echo "Saliendo..."
