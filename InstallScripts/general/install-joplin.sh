#!/usr/bin/env bash

# This is the link where I download the appImage
# https://release-assets.githubusercontent.com/github-production-release-asset/79162682/67002587-6d4c-4b59-b24f-996d491e2a08?sp=r&sv=2018-11-09&sr=b&spr=https&se=2026-06-04T19%3A48%3A51Z&rscd=attachment%3B+filename%3DJoplin-3.6.13.AppImage&rsct=application%2Foctet-stream&skoid=96c2d410-5711-43a1-aedd-ab1947aa7ab0&sktid=398a6654-997b-47e9-b12b-9515b896b4de&skt=2026-06-04T18%3A48%3A03Z&ske=2026-06-04T19%3A48%3A51Z&sks=b&skv=2018-11-09&sig=3QtZbrHcJVeJm2dAl9ItAF26I8TJptl8ikV0ik1zIJQ%3D&jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmVsZWFzZS1hc3NldHMuZ2l0aHVidXNlcmNvbnRlbnQuY29tIiwia2V5Ijoia2V5MSIsImV4cCI6MTc4MDYwMjkzOSwibmJmIjoxNzgwNTk5MzM5LCJwYXRoIjoicmVsZWFzZWFzc2V0cHJvZHVjdGlvbi5ibG9iLmNvcmUud2luZG93cy5uZXQifQ.zoFOOz-Nnzx-hfkaUGIg3Au-UYUpiScc1LWabnCT1_I&response-content-disposition=attachment%3B%20filename%3DJoplin-3.6.13.AppImage&response-content-type=application%2Foctet-stream
#
# La mejor forma de instalar Joplin en tu Fedora con i3 es usando el script oficial de instalación, que descarga el AppImage y configura el lanzador automáticamente.
# ✅ Recomendación: Usar el script oficial
#
# wget -O - https://raw.githubusercontent.com/laurent22/joplin/dev/Joplin_install_and_update.sh | bash
#
#
# Este método es:
#
#     Oficial y recomendado por el equipo de Joplin.
#
#     Más rápido y actualizado que Flatpak o Snap.
#
#     Ideal para entornos minimalistas como i3.
#
#     Fácil de actualizar: solo vuelve a ejecutar el mismo comando.
#
# Requisito previo (para Fedora 39+)
#
# Instala libfuse2t64:
#
# sudo dnf install libfuse2t64 -y
#
#
# ¿Por qué no Flatpak?
#
#     El Flatpak de Joplin no es oficial y suele estar desactualizado.
#
#     Corre en sandbox, lo que puede causar problemas de acceso a archivos.
#
#     Usa más recursos, lo cual no es ideal con 6 GB de RAM.
#
# Una vez instalado, puedes lanzar Joplin desde tu menú o con:
#
# ~/.joplin/Joplin.AppImage
