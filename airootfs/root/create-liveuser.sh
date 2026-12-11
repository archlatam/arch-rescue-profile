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

# Sobrescribe el /etc/skel de bash con la plantilla de esta ISO.
cp -a /root/liveuser-skel/. /home/liveuser/
chown -R liveuser:users /home/liveuser

# Limpieza: estos ficheros solo se usan durante el build.
rm -rf /root/liveuser-skel /root/create-liveuser.sh
