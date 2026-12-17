#!/usr/bin/env bash
# shellcheck disable=SC2034

iso_name="coreos"
iso_label="COREOS_LINUX"
iso_publisher="ArchLatam <https://archlatam.github.io>"
iso_application="CoreOS Live KDE Plasma"
iso_version="1.2"
install_dir="arch"
buildmodes=('iso')
bootmodes=('bios.syslinux'
           'uefi.grub')
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'xz' '-Xbcj' 'x86' '-b' '1M' '-Xdict-size' '1M')
bootstrap_tarball_compression=(xz -9e)
file_permissions=(
  ["/etc/shadow"]="0:0:400"
  ["/etc/gshadow"]="0:0:400"
  ["/etc/sudoers.d"]="0:0:750"
  ["/etc/sudoers.d/g_wheel"]="0:0:440"
  ["/root"]="0:0:750"
  ["/etc/polkit-1/rules.d"]="0:0:750"
  ["/root/.automated_script.sh"]="0:0:755"
  ["/usr/local/bin/choose-mirror"]="0:0:755"
  ["/usr/local/bin/Installation_guide"]="0:0:755"
  ["/usr/local/bin/livecd-sound"]="0:0:755"
  ["/usr/local/bin/customize-profile.sh"]="0:0:755"
  ["/usr/local/bin/calamares-dracut-nvidia.sh"]="0:0:755"
  ["/usr/local/bin/calamares-ensure-swap.sh"]="0:0:755"
  ["/usr/local/bin/xdg-open"]="0:0:755"
)
