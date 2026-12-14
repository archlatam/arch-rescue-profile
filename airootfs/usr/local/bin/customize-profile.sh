#!/bin/bash

# autor: archlatam Core Linux

systemctl enable NetworkManager
systemctl enable bluetooth
#systemctl enable plasmalogin
#systemctl enable remove-nvidia
#systemctl enable load-nouveau
#systemctl enable pacman-sync

xdg-user-dirs-update || true

# La configuración propia de CoreOS sobrescribe la que trae el paquete.
if [[ -d /root/calamares-config ]]; then
   cp -rf /root/calamares-config/. /etc/calamares/
   rm -rf /root/calamares-config
fi

# Este script solo se usa durante el build.
rm -f /usr/local/bin/customize-profile.sh
