#!/bin/bash

set -e
# Detectar el directorio de cache de pub automáticamente
PUB_CACHE_DIR="${PUB_CACHE:-$HOME/.pub-cache}"

# Validar existencia del directorio
if [ ! -d "$PUB_CACHE_DIR" ]; then
  echo "❌ No se encontró el directorio de cache de pub en: $PUB_CACHE_DIR"
  echo "Verifica que Flutter esté correctamente instalado y hayas corrido 'flutter pub get'."
  exit 1
fi

echo "🧩 Parcheando librerías en: $PUB_CACHE_DIR"

# Buscar todos los build.gradle dentro del cache
find "$PUB_CACHE_DIR/hosted/pub.dev" -name "build.gradle" | while read -r gradle; do
  if grep -q "com.android.library" "$gradle"; then
    manifest_dir="$(dirname "$gradle")/src/main/AndroidManifest.xml"
    if [ -f "$manifest_dir" ]; then
      ns=$(grep -oP 'package="\K[^"]+' "$manifest_dir" || true)
      if ! grep -q "namespace" "$gradle"; then
        echo "⚡ Parcheando $gradle con namespace: $ns"
        if grep -q "android {" "$gradle"; then
          sed -i "/android {/a \    namespace \"$ns\"" "$gradle"
        else
          sed -i "1i android {\n    namespace \"$ns\"\n}\n" "$gradle"
        fi
      fi
    fi
  fi
done

echo "✅ Parcheo completado correctamente."
