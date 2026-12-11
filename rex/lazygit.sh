#!/bin/sh
# On narrow terminals (Rex on a phone), the focused panel takes the top half so the on-screen keyboard doesn't squash it.
[ "$(tput cols)" -gt 84 ] || set -- --screen-mode half "$@"
exec lazygit "$@"
