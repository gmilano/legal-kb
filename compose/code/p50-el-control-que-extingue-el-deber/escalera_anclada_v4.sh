#!/bin/bash
# Escalera anclada v4 (pase 50 de `legal`).
#
# Herencia:
#   v2   (gaming c62): salta blancos, ancla en el TITULO, cae al GRANT, publica la VIA.
#   v3   (legal p49):  SUPRIME el veredicto por debajo de 900 B (ficheros PUNTERO).
#   v2.1 (gaming c63): discrimina la VERSION, que vive en la LINEA 2 y no en el titulo.
#
# v4 = v3 + v2.1, y es la primera que lleva las dos correcciones a la vez.
# Defecto que v3 TODAVIA tenia, medido sobre dato real en este pase:
#   fit2cloud/riskscanner@master -> v3 decia "GPL-3.0 (via titulo)" sobre un fichero
#   cuya LINEA 2 dice "Version 2, June 1991" y cuyo badge dice GPL-2.0.
#   El titulo de GPL-2 y GPL-3 es LA MISMA CADENA: "GNU GENERAL PUBLIC LICENSE".
#   => Anclar en el titulo NO PUEDE distinguir la version. Hay que leer la linea 2.
NAMES="LICENSE LICENSE.md LICENSE.txt LICENCE COPYING LICENSE-MIT license.txt LICENSE.rst COPYING.txt"

ver_de_linea2(){  # $1 = fichero; imprime "2" | "3" | "2.1" | "" leyendo la LINEA 2 no blanca.
  # Captura el DECIMAL: "Version 2.1" debe dar 2.1 y no 2 (LGPL-2.1 existe y LGPL-2.0 tambien).
  v=$(grep -v '^[[:space:]]*$' "$1" | sed -n '2p' | grep -oiE 'version[[:space:]]+[0-9]+(\.[0-9]+)?' \
      | grep -oE '[0-9]+(\.[0-9]+)?')
  case "$v" in *.*) echo "$v";; "") echo "";; *) echo "$v.0";; esac
}

for spec in "$@"; do
  # ESTADO REINICIADO EN CADA VUELTA. El defecto que esto corrige lo encontro el USO y no la
  # suite: con `found` heredado de la vuelta anterior, el bucle de nombres se saltaba entero y
  # TODOS los repos salian con el slug y los bytes del PRIMERO. Los 11 tests daban verde porque
  # CADA UNO PASABA UN SOLO ARGUMENTO. => Una suite de un solo argumento no puede ver fuga de
  # estado entre vueltas; el caso 12 la prueba con TRES.
  found=""; slug=""; br=""; bytes=""; sha=""; shan=""; bytesn=""; title=""; v2l=""
  # Modo local: "local:/ruta/fichero" clasifica un fichero del disco con la MISMA logica.
  # Existe para poder ENSENAR LA PUERTA EN ROJO sobre un defecto FABRICADO antes de
  # contarla verde (regla de los pases 46, 48 y 49 de esta KB).
  case "$spec" in
    local:*) f="${spec#local:}"
             cp "$f" /tmp/lic4.$$ 2>/dev/null || { echo "$f | 🔴 NO LEIBLE"; continue; }
             slug="$f"; br="local"; found="$(basename "$f")" ;;
  esac
  if [ -z "$found" ]; then
  slug="${spec%%@*}"; br="${spec##*@}"
  for n in $NAMES; do
    url="https://raw.githubusercontent.com/$slug/$br/$n"
    code=$(curl -sS -o /tmp/lic4.$$ -w '%{http_code}' --max-time 25 "$url" 2>/dev/null)
    if [ "$code" = "200" ]; then found="$n"; break; fi
  done
  if [ -z "$found" ]; then
    echo "$slug@$br | 🔴 SIN FICHERO DE LICENCIA (sondeados $(echo $NAMES|wc -w) nombres)"; continue
  fi
  fi
  bytes=$(wc -c < /tmp/lic4.$$ | tr -d ' ')
  sha=$(sha256sum /tmp/lic4.$$ | cut -c1-12)
  # sha normalizado (nominacion 2 de gaming c63: todo hash viaja con su normalizado)
  shan=$(tr -s ' \t\n' ' ' < /tmp/lic4.$$ | sed 's/^ //; s/ $//' | sha256sum | cut -c1-12)
  bytesn=$(tr -s ' \t\n' ' ' < /tmp/lic4.$$ | sed 's/^ //; s/ $//' | wc -c | tr -d ' ')
  title=$(grep -m1 -v '^[[:space:]]*$' /tmp/lic4.$$ | sed 's/^[[:space:]]*//' | cut -c1-70)
  verdict="INDETERMINADO"; via="titulo"
  # --- v4.1: DETECTOR DE MANIFIESTO MULTI-LICENCIA (clase de fallo nueva, pase 50).
  # La encontro el USO sobre ceph/ceph, con la suite YA EN VERDE sobre 12 casos:
  # `COPYING` de ceph declara 29 licencias (Boost x5, BSD-3 x4, AGPL-3 x2, LGPL, GPL3, CC0...)
  # y la clausula MIT que engañaba a la escalera esta en la LINEA 106, dentro de UN componente
  # empaquetado. Toda escalera de veredicto UNICO (v2, v2.1, v3 y la v4 sin este parche)
  # devuelve UNA, y la respuesta correcta NO ES UNA LICENCIA: es "MULTIPLE, lease el manifiesto".
  ndecl=$(grep -cE '^[[:space:]]*License:' /tmp/lic4.$$)
  dep5=$(grep -ciE '^(Format|Format-Specification):' /tmp/lic4.$$)
  if [ "$ndecl" -ge 2 ] || [ "$dep5" -ge 1 ]; then
    printf '%s@%s | %s | %s B | sha %s | norm %s B/%s | 🔶 MANIFIESTO MULTI-LICENCIA: %s declaraciones `License:` (veredicto UNICO SUPRIMIDO) | via=manifiesto | L1="%s"\n' \
      "$slug" "$br" "$found" "$bytes" "$sha" "$bytesn" "$shan" "$ndecl" "$title"
    rm -f /tmp/lic4.$$; continue
  fi
  t=$(echo "$title" | tr 'A-Z' 'a-z')
  v2l=$(ver_de_linea2 /tmp/lic4.$$)
  case "$t" in
    *"mit license"*)        verdict="MIT";;
    *"apache license"*)     verdict="Apache-2.0";;
    *"mozilla public"*)     verdict="MPL-2.0";;
    *"unlicense"*|*"this is free and unencumbered"*) verdict="Unlicense";;
    *"zlib"*)               verdict="Zlib";;
    *"isc license"*)        verdict="ISC";;
    *"gnu affero"*)         verdict="AGPL-${v2l:-3.0}"; via="titulo+linea2";;
    *"gnu lesser"*)         verdict="LGPL-${v2l:-3.0}"; via="titulo+linea2";;
    *"gnu general public"*) verdict="GPL-${v2l:-?}"; via="titulo+linea2"
                            [ -z "$v2l" ] && verdict="GPL-VERSION-NO-LEIDA";;
    *"bsd"*)                verdict="BSD(variante sin fijar)";;
  esac
  if [ "$verdict" = "INDETERMINADO" ]; then
    via="grant"
    if   grep -qi 'Permission is hereby granted, free of charge' /tmp/lic4.$$; then verdict="MIT"
    elif grep -qi 'Licensed under the Apache License' /tmp/lic4.$$; then verdict="Apache-2.0"
    elif grep -qi 'Permission to use, copy, modify, and/or distribute' /tmp/lic4.$$; then verdict="ISC"
    elif grep -qi 'This software is provided .as-is., without any express' /tmp/lic4.$$; then verdict="Zlib"
    elif grep -qi 'Redistribution and use in source and binary forms' /tmp/lic4.$$; then
            n=$(grep -cE '^[[:space:]]*[0-9]\.' /tmp/lic4.$$); verdict="BSD-${n}-Clause(por clausulas)"
    elif grep -qi 'GNU AFFERO GENERAL PUBLIC LICENSE' /tmp/lic4.$$; then verdict="AGPL-${v2l:-3.0}"
    elif grep -qi 'GNU GENERAL PUBLIC LICENSE' /tmp/lic4.$$; then verdict="GPL-${v2l:-?}"
    elif grep -qi 'free and unencumbered software released into the public domain' /tmp/lic4.$$; then verdict="Unlicense"
    fi
  fi
  full="si"
  if [ "$bytes" -lt 900 ] && [ "$verdict" != "MIT" ] && [ "$verdict" != "Unlicense" ] && [ "$verdict" != "ISC" ]; then
    full="PUNTERO/PARCIAL(<900B)"; verdict="INDETERMINADO(no es texto completo)"; via="suprimido"
  fi
  printf '%s@%s | %s | %s B | sha %s | norm %s B/%s | %s (via %s) | texto_completo=%s | L1="%s"\n' \
    "$slug" "$br" "$found" "$bytes" "$sha" "$bytesn" "$shan" "$verdict" "$via" "$full" "$title"
  rm -f /tmp/lic4.$$
done
