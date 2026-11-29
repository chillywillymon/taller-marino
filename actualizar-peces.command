#!/bin/bash
# Doble clic para volver a cargar las fotos de img/ en el cuento (si cambias alguna foto).
cd "$(dirname "$0")"
{ echo "window.FISH_DATA={"
  for f in linterna murcielago cofre unicornio loro luna vela; do
    for ext in png jpg jpeg; do
      if [ -f "img/$f.$ext" ]; then
        mime=$([ "$ext" = png ] && echo png || echo jpeg)
        printf '%s:"data:image/%s;base64,' "$f" "$mime"; base64 -i "img/$f.$ext" | tr -d '\n'; printf '",\n'; break
      fi
    done
  done
  echo "};"; } > fish-data.js
echo "Listo: fotos de los peces actualizadas."
