#!/usr/bin/env bash
# Regenera el initramfs del sistema instalado incluyendo los módulos NVIDIA.
# Se ejecuta DESPUÉS de netinstall@nvidia (los módulos ya están instalados).
set -euo pipefail

# Si el usuario omitió la página Nvidia (o falló la instalación), no hacer nada.
if ! find /usr/lib/modules -type f -name 'nvidia.ko*' -print -quit | grep -q .; then
    exit 0
fi

mkdir -p /etc/dracut.conf.d
cat > /etc/dracut.conf.d/50-nvidia.conf <<'EOF'
add_drivers+=" nvidia nvidia_drm nvidia_modeset nvidia_uvm "
force_drivers+=" nvidia nvidia_drm nvidia_modeset nvidia_uvm "
EOF

# Evitar que nouveau se adelante al módulo propietario en el sistema instalado.
mkdir -p /etc/modprobe.d
cat > /etc/modprobe.d/blacklist-nouveau.conf <<'EOF'
blacklist nouveau
options nouveau modeset=0
EOF

dracut -f --omit dmsquash-live /boot/initramfs-linux.img
