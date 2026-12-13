#!/usr/bin/env bash
# Ejecutado por el hook 10-coreos-branding.hook durante la construcción.
# Cambia el nombre que muestra dracut al arrancar y el saludo de getty.

set -euo pipefail

cat > /usr/lib/os-release <<'EOF'
NAME="CoreOS Linux"
PRETTY_NAME="CoreOS Linux"
ID="coreos"
ID_LIKE="arch"
BUILD_ID=rolling
VERSION_CODENAME=Pampa
ANSI_COLOR="38;2;23;147;209"
HOME_URL="https://archlatam.github.io/"
DOCUMENTATION_URL="https://archlatam.github.io/"
SUPPORT_URL="https://archlatam.github.io/"
BUG_REPORT_URL="https://archlatam.github.io/"
PRIVACY_POLICY_URL="https://archlatam.github.io/"
LOGO="corelinux"
EOF

printf 'Welcome to CoreOS Linux \\r (\\l)\n\n' > /etc/issue

rm -f /root/coreos-branding.sh
