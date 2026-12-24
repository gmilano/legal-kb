#!/bin/bash
# Escalera anclada v2 (gaming c62): salta blancos, ancla en el TITULO, cae al GRANT.
NAMES="LICENSE LICENSE.md LICENSE.txt LICENCE COPYING LICENSE-MIT license.txt LICENSE.rst"
for spec in "$@"; do
  slug="${spec%%@*}"; br="${spec##*@}"
  found=""
  for n in $NAMES; do
    url="https://raw.githubusercontent.com/$slug/$br/$n"
    code=$(curl -sS -o /tmp/lic.$$ -w '%{http_code}' "$url" 2>/dev/null)
    if [ "$code" = "200" ]; then found="$n"; break; fi
  done
  if [ -z "$found" ]; then echo "$slug@$br | 🔴 NO LICENSE FILE (probed $(echo $NAMES|wc -w) names)"; continue; fi
  bytes=$(wc -c < /tmp/lic.$$ | tr -d ' ')
  sha=$(sha256sum /tmp/lic.$$ | cut -c1-12)
  title=$(grep -m1 -v '^[[:space:]]*$' /tmp/lic.$$ | cut -c1-70)
  verdict="INDETERMINADO"; via="titulo"
  t=$(echo "$title" | tr 'A-Z' 'a-z')
  case "$t" in
    *"mit license"*) verdict="MIT";;
    *"apache license"*) verdict="Apache-2.0";;
    *"bsd"*) verdict="BSD";;
    *"gnu affero"*) verdict="AGPL-3.0";;
    *"gnu general public"*) verdict="GPL-3.0";;
    *"gnu lesser"*) verdict="LGPL";;
    *"mozilla public"*) verdict="MPL-2.0";;
    *"unlicense"*|*"this is free and unencumbered"*) verdict="Unlicense";;
  esac
  if [ "$verdict" = "INDETERMINADO" ]; then
    via="grant"
    if grep -qi 'Permission is hereby granted, free of charge' /tmp/lic.$$; then verdict="MIT"
    elif grep -qi 'Licensed under the Apache License' /tmp/lic.$$; then verdict="Apache-2.0"
    elif grep -qi 'GNU AFFERO GENERAL PUBLIC LICENSE' /tmp/lic.$$; then verdict="AGPL-3.0"
    elif grep -qi 'GNU GENERAL PUBLIC LICENSE' /tmp/lic.$$; then verdict="GPL"
    elif grep -qi 'free and unencumbered software released into the public domain' /tmp/lic.$$; then verdict="Unlicense"
    fi
  fi
  full="si"
  if [ "$bytes" -lt 900 ] && [ "$verdict" != "MIT" ] && [ "$verdict" != "Unlicense" ]; then
    full="PUNTERO/PARCIAL(<900B)"; verdict="INDETERMINADO(no es texto completo)"; via="suprimido"
  fi
  printf '%s@%s | %s | %s B | sha256_12 %s | %s (via %s) | texto_completo=%s | L1="%s"\n' \
    "$slug" "$br" "$found" "$bytes" "$sha" "$verdict" "$via" "$full" "$title"
  rm -f /tmp/lic.$$
done
