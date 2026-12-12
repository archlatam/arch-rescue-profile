#!/bin/bash

# autor: archlatam Core Linux

systemctl enable NetworkManager
systemctl enable bluetooth
#systemctl enable plasmalogin
#systemctl enable remove-nvidia
#systemctl enable load-nouveau
#systemctl enable pacman-sync

#pacman-key --init
#pacman-key --populate archlinux

xdg-user-dirs-update || true

# Instalar Calamares desde el paquete preconstruido incluido en el perfil.
if compgen -G "/root/packages/*.pkg.tar.zst" >/dev/null; then
    pacman -U --noconfirm --needed /root/packages/*.pkg.tar.zst
    rm -rf /root/packages
fi

# La configuración de Helix sobrescribe la que trae el paquete.
if [[ -d /root/calamares-config ]]; then
    cp -rf /root/calamares-config/. /etc/calamares/
    rm -rf /root/calamares-config
fi

# Este script solo se usa durante el build.
rm -f /usr/local/bin/customize-profile.sh
