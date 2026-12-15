#!/bin/bash

# autor: archlatam Core Linux

systemctl enable NetworkManager
systemctl enable bluetooth
# Servicios de guest tools para máquinas virtuales
systemctl enable qemu-guest-agent spice-vdagent vboxservice vmtoolsd vmware-vmblock-fuse vgauth 2>/dev/null || true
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

# KPMcore informa "Btrfs": comparar sin distinguir mayúsculas
sed -i -E 's/partition\["fs"\] (==|in) (\(?"btrfs")/partition["fs"].lower() \1 \2/g; s/partition\.get\("fs"\) == "btrfs"/partition.get("fs", "").lower() == "btrfs"/g' \
    /usr/lib/calamares/modules/{fstab,bootloader,grubcfg,postcfg}/main.py

# Este script solo se usa durante el build.
rm -f /usr/local/bin/customize-profile.sh
