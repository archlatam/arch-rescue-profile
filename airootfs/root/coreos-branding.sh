#!/usr/bin/env bash
# Ejecutado por el hook 10-coreos-branding.hook durante la construcción.
# Cambia el nombre que muestra dracut al arrancar y el saludo de getty.

set -euo pipefail

for f in /usr/lib/os-release /etc/os-release; do
    [[ -f "$f" ]] || continue
    sed -i \
        -e 's/^NAME="Arch Linux"/NAME="Core Linux"/' \
        -e 's/^PRETTY_NAME="Arch Linux"/PRETTY_NAME="Core Linux"/' \
        "$f"
done

printf 'Welcome to Core Linux \\r (\\l)\n\n' > /etc/issue

rm -f /root/coreos-branding.sh
