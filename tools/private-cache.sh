#!/bin/bash
# Runs a command with its own cache of Mosh : tools/private-cache.sh DIRECTORY command [arguments]
# At each start Mosh 0.2.9-rc1 reads and writes again the file .mosh/prefix.txt of HOME : two Mosh that start at the same time can
# stop (symbol->string : symbol required , but got #<eof-object>). Here HOME is a new directory , with links to the compiled
# libraries of DIRECTORY/.mosh , removed at the end : several commands can run at the same time.
C=$1; shift
H=$(mktemp -d) && mkdir "$H/.mosh" || exit 1
trap 'rm -rf "$H"' EXIT
shopt -s nullglob
F=("$C"/.mosh/*.mosh-fasl)
[ ${#F[@]} = 0 ] || ln -s "${F[@]}" "$H/.mosh/"
cp "$C/.mosh/prefix.txt" "$H/.mosh/" 2>/dev/null
HOME=$H "$@"
