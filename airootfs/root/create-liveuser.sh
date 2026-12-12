#!/usr/bin/env bash
# Ejecutado por el hook de pacman durante la construcción de la ISO.
# Crea el usuario de la sesión live y aplica el skel preparado.

set -euo pipefail

if id -u liveuser >/dev/null 2>&1; then
    exit 0
fi

useradd -m -p '' -g users \
    -G wheel,adm,uucp,audio,video,storage,network,power,rfkill \
    -s /usr/bin/bash liveuser

# Plantilla bash de esta ISO (incluye .bash_profile con el inicio de Plasma).
cp -a /root/liveuser-skel/. /home/liveuser/

# Configuración de escritorio desde /etc/skel (KDE Plasma).
# Se copia después para no sobrescribir .bash_profile/.bashrc propios.
if [[ -d /etc/skel/.config ]]; then
    cp -a /etc/skel/.config /home/liveuser/
fi
if [[ -d /etc/skel/.local ]]; then
    cp -a /etc/skel/.local /home/liveuser/
fi

chown -R liveuser:users /home/liveuser

# Limpieza: estos ficheros solo se usan durante el build.
rm -rf /root/liveuser-skel /root/create-liveuser.sh
