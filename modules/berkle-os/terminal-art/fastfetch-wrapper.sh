#!@SHELL@
# SPDX-License-Identifier: AGPL-3.0-or-later
# Keep explicit user configuration authoritative.
real='@REAL@'
config=${XDG_CONFIG_HOME:-${HOME:-/nonexistent}/.config}/fastfetch
if [ -f "$config/config.jsonc" ] || [ -f "$config/config.json" ]; then
    exec "$real" "$@"
fi
for arg do
    case "$arg" in
        -c|--config|--config=*|--gen-config*|--help|-h|--version|-v|--list-*)
            exec "$real" "$@" ;;
    esac
done
logo='@ART@/berkle'
size=$( ('@STTY@' size < /dev/tty) 2>/dev/null) || size='0 120'
if [ "${TERM:-}" = linux ]; then
    logo=$logo-tty.txt
elif [ "${size#* }" -lt 90 ]; then
    logo=$logo-small.txt
    exec "$real" --config '@ART@/config.json' --logo-type file --logo "$logo" --key-width 0 "$@"
else
    logo=$logo.txt
fi
exec "$real" --config '@ART@/config.json' --logo-type file --logo "$logo" "$@"
