# ~/.bash_profile del usuario live
[[ -f ~/.bashrc ]] && . ~/.bashrc

# Inicio automático de Plasma Wayland en tty1 tras el autologin de getty.
# Para X11, usa startx en lugar de este bloque (ver ~/.xinitrc).
if [[ -z "$WAYLAND_DISPLAY" && "$(tty)" == "/dev/tty1" ]]; then
    export XDG_SESSION_TYPE=wayland
    export XDG_CURRENT_DESKTOP=KDE
    export DESKTOP_SESSION=plasma
    exec startplasma-wayland
fi
