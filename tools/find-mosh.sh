#!/bin/bash
# Checks the Mosh given (version 0.2.9) and writes its full path in .mosh , where the scripts find it (make does it) :
# tools/find-mosh.sh mosh
D=$(cd "$(dirname "$0")/.." && pwd)
P=$(command -v "$1") || { echo "$1 not found ; give the path of Mosh : make MOSH=/path/to/mosh" >&2; exit 1; }
V=$("$P" -v < /dev/null 2>&1 | grep -ao '[0-9]*\.[0-9]*\.[0-9]*' | head -1)
if [ -z "$V" ] || ! printf '0.2.9\n%s\n' "$V" | sort -V -C; then
  echo "Scheme+ for Mosh needs Mosh 0.2.9-rc1 or later : $P gives the version '$V'" >&2
  exit 1
fi
P=$(cd "$(dirname "$P")" && pwd)/$(basename "$P")
# on Ubuntu a Mosh built with the default options stops here (see README.md , how to build it)
T=$(mktemp) || exit 1
echo '(import (rnrs)) (display (number->string -5))' > "$T"
R=$("$P" "$T" < /dev/null 2>/dev/null)
[ "$R" = "-5" ] || { rm -f "$T"; echo "this Mosh stops on (number->string -5) : build it with CXXFLAGS=-U_FORTIFY_SOURCE (see README.md)" >&2; exit 1; }
# a continuation called after the stack has grown : without tools/mosh-stack.patch its argument is lost
cat > "$T" <<'EOF'
(import (rnrs))
(define k #f)
(define again #t)
(define (f a) (call/cc (lambda (c) (set! k c))) a)
(define (deep n) (if (= n 0) 0 (+ 1 (deep (- n 1)))))
(define (main) (display (f 'good)) (when again (set! again #f) (deep 100000) (k #f)))
(main)
EOF
R=$("$P" "$T" < /dev/null 2>/dev/null | tr -d '\0'); rm -f "$T"
[ "$R" = "goodgood" ] || { echo "this Mosh loses the calls when its stack grows : build it with tools/mosh-stack.patch (see README.md)" >&2; exit 1; }
[ "$(cat "$D/.mosh" 2> /dev/null)" = "$P" ] || echo "$P" > "$D/.mosh"
