# Sourced by pfetch through PF_SOURCE: draws the Security Ops logo.
# The art files are shared with fastfetch. Width includes a 3-cell gutter.
get_ascii() {
    logo=@ART@/berkle
    size=$( ('@STTY@' size < /dev/tty) 2>/dev/null) || size='0 120'
    # The Linux console font only has half blocks; narrow windows get the
    # small logo.
    if [ "${TERM:-}" = linux ]; then
        logo=$logo-tty.txt ascii_width=47
    elif [ "${size#* }" -lt 90 ]; then
        logo=$logo-small.txt ascii_width=32
    else
        logo=$logo.txt ascii_width=47
    fi
    ascii_height=0
    PF_COL1=${PF_COL1:-6} PF_COL3=${PF_COL3:-6}
    while IFS= read -r line; do
        ascii_height=$((ascii_height + 1))
        printf '%s\n' "$line"
    done < "$logo" >&6
    esc_p CUU "$ascii_height" >&6
}

# Distribution identity only; upstream pfetch reports the actual kernel.
get_os() {
    # pfetch calls this twice; only the second call prints.
    [ "$distro" ] && { log os "$distro $arch" >&6; return; }
    distro='Berkle OS Gnu+Linux System'
}
