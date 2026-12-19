#!/usr/bin/env bash
# Respaldo: crear swap si el usuario no eligió ninguna opción de swap.
# Se ejecuta dentro del sistema instalado (dontChroot: false).
set -euo pipefail

# Si ya existe una entrada de swap en fstab, no hacer nada.
if grep -Eiq '^[^#[:space:]]+[[:space:]]+(none|swap)[[:space:]]+swap([[:space:]]|$)' /etc/fstab 2>/dev/null; then
    exit 0
fi

# Tamaño: RAM del equipo, limitado entre 512 MiB y 8 GiB.
size_mb=$(awk '/MemTotal/ { n=int($2/1024); if (n<512) n=512; if (n>8192) n=8192; print n }' /proc/meminfo)

root_fstype=$(findmnt -no FSTYPE / 2>/dev/null || true)

if [[ "$root_fstype" == "btrfs" ]]; then
    # Un swapfile activo impide crear snapshots del subvolumen que lo contiene
    # (snapper falla con "Creating snapshot failed"). Por eso /swap debe ser un
    # subvolumen propio: los snapshots de @ no lo incluyen.
    if ! btrfs subvolume show /swap >/dev/null 2>&1; then
        rmdir /swap 2>/dev/null || true
        btrfs subvolume create /swap >/dev/null
    fi
    swapfile=/swap/swapfile
    # mkswapfile crea el archivo sin CoW ni compresión y ya lo formatea como swap.
    btrfs filesystem mkswapfile --size "${size_mb}m" "$swapfile" >/dev/null
    fstab_line="$swapfile none swap defaults,noatime 0 0"
else
    swapfile=/swapfile
    : > "$swapfile"
    fallocate -l "${size_mb}M" "$swapfile"
    fstab_line="$swapfile none swap defaults 0 0"
fi

chmod 600 "$swapfile"
mkswap "$swapfile" >/dev/null
printf '%s\n' "$fstab_line" >> /etc/fstab
swapon "$swapfile" 2>/dev/null || true
