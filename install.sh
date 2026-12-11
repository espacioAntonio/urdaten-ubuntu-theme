#!/usr/bin/env bash
# Instala el tema Plymouth "urdaten_spinner".
# Funciona en Ubuntu de escritorio y en NVIDIA Jetson (Orin Nano, Ubuntu 24.04).
# Uso: sudo ./install.sh [--yes]     (--yes = no interactivo, activa el tema sin preguntar)
set -euo pipefail

THEME=urdaten_spinner
SRC="$(cd "$(dirname "$0")" && pwd)/${THEME}"
DEST=/usr/share/plymouth/themes
NONINTERACTIVE=false
[[ "${1:-}" == "--yes" || "${1:-}" == "-y" ]] && NONINTERACTIVE=true

[[ $EUID -eq 0 ]] || { echo "Ejecuta con sudo: sudo $0" >&2; exit 1; }
[[ -d "$SRC" ]]   || { echo "No encuentro $SRC" >&2; exit 1; }

IS_JETSON=false
if [[ -f /etc/nv_tegra_release ]] || grep -qi 'jetson\|tegra' /proc/device-tree/model 2>/dev/null; then
  IS_JETSON=true
  echo ">> Jetson detectada: $(tr -d '\0' </proc/device-tree/model 2>/dev/null)"
fi

# Plymouth no siempre viene en imágenes de Jetson
if ! command -v plymouth >/dev/null || [[ ! -d "$DEST" ]]; then
  echo ">> Instalando plymouth..."
  apt-get update
  apt-get install -y plymouth plymouth-themes
fi

echo ">> Copiando tema a $DEST/$THEME"
rm -rf "${DEST:?}/${THEME}"
cp -r "$SRC" "$DEST/"

echo ">> Registrando con update-alternatives"
update-alternatives --install "$DEST/default.plymouth" default.plymouth \
  "$DEST/$THEME/$THEME.plymouth" 100

if $NONINTERACTIVE; then
  update-alternatives --set default.plymouth "$DEST/$THEME/$THEME.plymouth"
else
  update-alternatives --config default.plymouth
fi

echo ">> Reconstruyendo initramfs"
update-initramfs -u

if $IS_JETSON; then
  EXT=/boot/extlinux/extlinux.conf
  echo
  echo "NOTA Jetson: Plymouth solo se muestra si el kernel arranca con 'splash'."
  if [[ -f $EXT ]] && ! grep -q 'splash' "$EXT"; then
    echo "  Edita $EXT y agrega 'quiet splash' a la línea APPEND (haz copia antes:"
    echo "  sudo cp $EXT $EXT.bak)."
  fi
  echo "  Verifica que la línea INITRD de $EXT apunte al initrd recién generado (/boot/initrd)."
  echo "  El logo previo (UEFI/NVIDIA) no lo controla Plymouth."
fi
echo ">> Listo. Reinicia para verlo."
