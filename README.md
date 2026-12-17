# arch-rescue-profile

Perfil de [archiso](https://github.com/archlinux/archiso) para generar una ISO **live de rescate con KDE Plasma**, basado únicamente en paquetes oficiales de Arch, y conserva las herramientas CLI de rescate.

## Características

- Kernel `linux` oficial de Arch; `linux-firmware`, `intel-ucode` y `amd-ucode` incluidos explícitamente (`base` no los trae como dependencia). dracut prepone el microcode al initramfs, así que no hacen falta líneas `initrd` adicionales en los menús.
- initramfs generado con **dracut** usando el módulo `dmsquash-live`; no se usa `mkinitcpio` ni `mkinitcpio-archiso`.
- La imagen `airootfs.sfs` (squashfs/xz, igual que EndeavourOS) se monta como base y se crea un overlay `rw` sobre `/`.
- Arranque **BIOS Legacy** (syslinux) y **UEFI** (GRUB), ambos configurados en `profiledef.sh`. El menú BIOS usa `vesamenu.c32` con `syslinux/splash.png` de Core Linux (estilo perfil `releng`); el menú GRUB también muestra `Core Linux`.
- El arranque ISO-desde-archivo (loopback) no está soportado con dracut: `grub/loopback.cfg.disabled` se conserva solo como referencia y no se copia a la ISO.
- Usuario `root` sin contraseña y herramientas de rescate (clonezilla, testdisk, ddrescue, etc.).
- Red gestionada por **NetworkManager** (con `plasma-nm` y DHCP automático); se deshabilitó `systemd-networkd` para evitar conflictos.
- Audio con **PipeWire + WirePlumber + pipewire-pulse**, firmware `sof-firmware`/`alsa-firmware` y applet `plasma-pa`. Los servicios de usuario `pipewire.service`, `pipewire-pulse.service` y `wireplumber.service` se habilitan en `default.target` del usuario live.
- Bluetooth con `bluez`/`bluez-utils` y `bluedevil`.
- Usuario `liveuser` (sin contraseña, grupo `wheel` con `sudo` sin contraseña) con autologin en `tty1`; el hook que lo crea se elimina del resultado.
- KDE Plasma se inicia automáticamente en Wayland desde `~/.bash_profile` del `liveuser`, sin SDDM y sin copiar la personalización de EndeavourOS. Hay un `~/.xinitrc` mínimo para `startx` como alternativa X11.
- Archivos `airootfs/root/` y `airootfs/usr/local/` tomados del perfil `releng` de archiso.
- Etiqueta de volumen: `ARCH_RESCUE`.
- Branding `Core Linux`: el hook `10-coreos-branding.hook` cambia `NAME`/`PRETTY_NAME` en `os-release` antes de que dracut genere el initramfs, y escribe `/etc/issue` con `Welcome to Core Linux`. Así el arranque muestra `Core Linux dracut-… (Initramfs)` en vez de `Arch Linux`.
- Instalador **Calamares** (`calamares-dev-v2`) instalado desde el repositorio `[archlatam]` mediante `packages.x86_64`; la configuración se basa en `helix-calamares-config` (instalación online con `pacstrap`; la lista de paquetes está en `modules/pacstrap.conf`).
- Con Plasma se recomiendan 2–4 GiB de RAM (el overlay de dracut vive en tmpfs).

## Parámetros de arranque

Los archivos de arranque pasan:

```
root=live:LABEL=ARCH_RESCUE rd.live.dir=arch/x86_64 rd.live.squashimg=airootfs.sfs
```

- `root=live:LABEL=...`: dracut localiza el medio por etiqueta.
- `rd.live.dir`: directorio de la imagen dentro del ISO (`install_dir` + arquitectura).
- `rd.live.squashimg`: nombre del archivo squashfs generado por `mkarchiso`.

Los servicios copiados de `releng` (`choose-mirror`, `livecd-talk`, `livecd-alsa-unmuter`) solo se activan si se pasan `mirror=`, `accessibility=on`, etc. en la línea del kernel.

## Compilar en otra máquina

Requisitos: una máquina con Arch Linux (o derivada), conexión a internet y espacio libre.

```sh
sudo pacman -S archiso erofs-utils grub
git clone https://github.com/archlatam/arch-rescue-profile.git
cd arch-rescue-profile
sudo mkarchiso -v -w ./work -o ./out .
```

La ISO queda en `out/coreos-1.0-x86_64.iso` (`iso_name="coreos"`, `iso_version="1.0"` en `profiledef.sh`). No reutilices un directorio `work/` de otra versión: los marcadores `_run_once` impiden regenerar la imagen.

## Probar la ISO

```sh
sudo pacman -S qemu edk2-ovmf          # si falta
run_archiso -i out/coreos-*.iso   # UEFI (por defecto)
run_archiso -b -i out/coreos-*.iso # BIOS Legacy
```

Dentro del live se entra automáticamente como `liveuser` en `tty1` (sin contraseña); `root` sigue disponible con contraseña vacía o vía `sudo`. Para comprobar el montaje:

```sh
cat /proc/cmdline
findmnt /
```

`findmnt /` debe mostrar un sistema `overlay` con `lowerdir=/run/rootfsbase`.

## Grabar en USB

```sh
sudo dd if=out/coreos-*.iso of=/dev/sdX bs=4M status=progress conv=fsync
```

Sustituye `/dev/sdX` por tu dispositivo ( comprueba con `lsblk` ).

## Seguridad

Esta ISO está pensada para **rescate local**. Incluye `root` sin contraseña y `sshd` habilitado, tal como el perfil `baseline` de archiso. Antes de usarla en una red, desactiva SSH eliminando:

```sh
rm airootfs/etc/systemd/system/multi-user.target.wants/sshd.service
```

y vuelve a compilar.

## Licencia

GPL-2.0-or-later. Los scripts en `airootfs/root/` y `airootfs/usr/local/bin/` provienen del perfil `releng` de archiso y conservan su SPDX original.
