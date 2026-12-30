#!@SHELL@
# SPDX-License-Identifier: AGPL-3.0-or-later
: "${PF_SOURCE:=@ART@/pfetch.sh}"
export PF_SOURCE
exec '@REAL@' "$@"
