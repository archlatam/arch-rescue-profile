# arch-rescue-profile

Perfil mínimo de [archiso](https://github.com/archlinux/archiso) para generar una ISO **live CLI de rescate**: sin escritorio y basado únicamente en paquetes oficiales de Arch.

## Características

- Kernel `linux` oficial de Arch.
- initramfs generado con **dracut** usando el módulo `dmsquash-live`; no se usa `mkinitcpio` ni `mkinitcpio-archiso`.
- La imagen `airootfs.erofs` se monta como base y se crea un overlay `rw` sobre `/`.
- Arranque **BIOS Legacy** (syslinux) y **UEFI** (GRUB), ambos configurados en `profiledef.sh`.
- Usuario `root` sin contraseña y herramientas de rescate (clonezilla, testdisk, ddrescue, etc.).
- Archivos `airootfs/root/` y `airootfs/usr/local/` tomados del perfil `releng` de archiso.
- Etiqueta de volumen: `ARCH_RESCUE`.

## Parámetros de arranque

Los archivos de arranque pasan:

```
root=live:LABEL=ARCH_RESCUE rd.live.dir=arch/x86_64 rd.live.squashimg=airootfs.erofs
```

- `root=live:LABEL=...`: dracut localiza el medio por etiqueta.
- `rd.live.dir`: directorio de la imagen dentro del ISO (`install_dir` + arquitectura).
- `rd.live.squashimg`: nombre del archivo EROFS generado por `mkarchiso`.

Los servicios copiados de `releng` (`choose-mirror`, `livecd-talk`, `livecd-alsa-unmuter`) solo se activan si se pasan `mirror=`, `accessibility=on`, etc. en la línea del kernel.

## Compilar en otra máquina

Requisitos: una máquina con Arch Linux (o derivada), conexión a internet y espacio libre.

```sh
sudo pacman -S archiso erofs-utils grub
git clone https://github.com/archlatam/arch-rescue-profile.git
cd arch-rescue-profile
sudo mkarchiso -v -w ./work -o ./out .
```

La ISO queda en `out/arch-rescue-<fecha>-x86_64.iso`. No reutilices un directorio `work/` de otra versión: los marcadores `_run_once` impiden regenerar la imagen.

## Probar la ISO

```sh
sudo pacman -S qemu edk2-ovmf          # si falta
run_archiso -i out/arch-rescue-*.iso   # UEFI (por defecto)
run_archiso -b -i out/arch-rescue-*.iso # BIOS Legacy
```

Dentro del live, entra como `root` (contraseña vacía). Para comprobar el montaje:

```sh
cat /proc/cmdline
findmnt /
```

`findmnt /` debe mostrar un sistema `overlay` con `lowerdir=/run/rootfsbase`.

## Grabar en USB

```sh
sudo dd if=out/arch-rescue-*.iso of=/dev/sdX bs=4M status=progress conv=fsync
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
