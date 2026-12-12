#!/bin/bash
# Obtener resolución actual (Ancho Alto)
read WIDTH HEIGHT <<<$(xdotool getdisplaygeometry | head -n1)
# WIDTH=1366
# HEIGHT=768

# Calcular centros
CENTER_X=$((WIDTH / 2))
CENTER_Y=$((HEIGHT / 2))

# Coordenadas de bordes (ajustando -1 para no salir de pantalla)
TOP="$CENTER_X 0"
BOTTOM="$CENTER_X $((HEIGHT - 5))"
LEFT="0 $CENTER_Y"
RIGHT="$((WIDTH - 5)) $CENTER_Y"
MIDDLE="$CENTER_X $CENTER_Y"

# Console log
# notify-send "something" "xdotool mousemove --sync $TOP"

case "$1" in
top)
  xdotool mousemove --sync $TOP
  ;;
bottom)
  xdotool mousemove --sync $BOTTOM
  ;;
left)
  xdotool mousemove --sync $LEFT
  ;;
right)
  xdotool mousemove --sync $RIGHT
  ;;
middle)
  xdotool mousemove --sync $MIDDLE
  ;;
esac
