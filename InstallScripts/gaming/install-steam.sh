#!/usr/bin/env bash

sudo dnf install --assumeyes steam

# Nuevo yaping de leo porque lo borre el anterior

# 3. Configuración Permanente en Steam (Sin scripts)
#
# Si prefieres no usar un script externo cada vez, puedes configurar esto directamente en el cliente de Steam para que siempre se aplique a Brawlhalla:
#
#     Abre Steam y ve a tu Biblioteca.
#
#     Haz clic derecho sobre Brawlhalla > Propiedades.
#
#     En el campo Parámetros de lanzamiento, pega lo siguiente:
#
#     env __NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia %command%
#
#
#     Cierra la ventana. Ahora, cada vez que le des a "Jugar" desde Steam, usará la NVIDIA automáticamente.
#
# Verificación
#
# Para confirmar que el juego está usando la GT 525M y no la integrada:
#
#     Abre una terminal mientras el juego está corriendo.
#
#     Ejecuta:
#
#     nvidia-smi
#
#
#     Deberías ver el proceso brawlhalla o steam listado en la tabla de procesos activos. Si la lista está vacía o da error, no se está usando la dedicada.
#
# Nota importante sobre la GT 525M: Al ser una tarjeta de la serie 500M, asegúrate de no estar usando los controladores nvidia-new o versiones superiores a la 470, ya que NVIDIA dejó de dar soporte a esta arquitectura (Fermi) en versiones recientes. Usa la versión estable nvidia-470 o nvidia-390 según recomiende tu distribución.
