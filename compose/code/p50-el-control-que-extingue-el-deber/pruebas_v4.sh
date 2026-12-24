#!/bin/bash
# Suite de la escalera v4. REGLA DE ESTA KB (pases 46, 48, 49): una puerta nueva se ensena
# en ROJO sobre un defecto FABRICADO antes de contar como verde.
# Los casos 1-3 son DEFECTOS FABRICADOS que la v3 clasifica MAL: si la v4 no los corrige, ROJO.
# La suite resuelve SU PROPIO directorio: correrla desde otro sitio daba ROJO 14 sobre
# ROJO 0 real, porque `E` era una ruta relativa. Un resultado que solo se reproduce desde
# una carpeta concreta NO es un resultado.
HERE=$(cd "$(dirname "$0")" && pwd)
E="$HERE/escalera_anclada_v4.sh"; D=$(mktemp -d); OK=0; KO=0
t(){ # t <nombre> <fichero> <subcadena esperada>
  out=$($E "local:$2" 2>&1)
  if echo "$out" | grep -qF "$3"; then OK=$((OK+1)); printf '  ✅ %-46s => %s\n' "$1" "$3"
  else KO=$((KO+1)); printf '  🔴 %-46s esperaba %s | DIO: %s\n' "$1" "$3" "$out"; fi
}
# ---- 1. GPL-2.0 FABRICADA (el defecto exacto de la v2 de gaming y de la v3 de legal)
printf '                    GNU GENERAL PUBLIC LICENSE\n                       Version 2, June 1991\n\n Copyright (C) 1989, 1991 Free Software Foundation, Inc.\n%s\n' "$(head -c 18000 /dev/zero | tr '\0' 'x')" > $D/gpl2
t "GPL-2.0 fabricada (v3 decia GPL-3.0)" "$D/gpl2" "GPL-2.0"
# ---- 2. GPL-3.0 FABRICADA (no-regresion: la v4 no debe romper el caso que la v3 SI acertaba)
printf '                    GNU GENERAL PUBLIC LICENSE\n                       Version 3, 29 June 2007\n\n Copyright (C) 2007 Free Software Foundation, Inc.\n%s\n' "$(head -c 18000 /dev/zero | tr '\0' 'x')" > $D/gpl3
t "GPL-3.0 fabricada (no-regresion)" "$D/gpl3" "GPL-3.0"
# ---- 3. LGPL-2.1 FABRICADA (el decimal: la v4 sin parchear daba 2.0)
printf '                   GNU LESSER GENERAL PUBLIC LICENSE\n                       Version 2.1, February 1999\n\n Copyright (C) 1991, 1999 Free Software Foundation, Inc.\n%s\n' "$(head -c 18000 /dev/zero | tr '\0' 'x')" > $D/lgpl21
t "LGPL-2.1 fabricada (captura del DECIMAL)" "$D/lgpl21" "LGPL-2.1"
# ---- 4. AGPL-3.0 FABRICADA
printf '                    GNU AFFERO GENERAL PUBLIC LICENSE\n                       Version 3, 19 November 2007\n\n%s\n' "$(head -c 18000 /dev/zero | tr '\0' 'x')" > $D/agpl3
t "AGPL-3.0 fabricada" "$D/agpl3" "AGPL-3.0"
# ---- 5. PUNTERO de 496 B (no-regresion de la correccion PROPIA de la v3)
printf 'The Linux Kernel is provided under:\n\n\tSPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note\n\nmore text to pad this pointer file a little bit further along\n' > $D/puntero
t "PUNTERO <900B: veredicto SUPRIMIDO (v3)" "$D/puntero" "INDETERMINADO(no es texto completo)"
# ---- 6. MIT corta SI vale (no se suprime por tamano)
printf 'MIT License\n\nCopyright (c) 2026 X\n\nPermission is hereby granted, free of charge, to any person obtaining a copy\n' > $D/mit
t "MIT corta: NO se suprime" "$D/mit" "MIT"
# ---- 7. Zlib (la que la v2 daba INDETERMINADO)
printf 'zlib License\n\nCopyright (c) 2026 X\n\nThis software is provided "as-is", without any express or implied warranty.\n%s\n' "$(head -c 1000 /dev/zero | tr '\0' 'x')" > $D/zlib
t "Zlib (v2 daba INDETERMINADO)" "$D/zlib" "Zlib"
# ---- 8. GPL SIN linea de version: debe DECLARARLO, no inventar
printf '                    GNU GENERAL PUBLIC LICENSE\n\n Copyright (C) 1989 Free Software Foundation, Inc.\n%s\n' "$(head -c 18000 /dev/zero | tr '\0' 'x')" > $D/gplsinver
t "GPL sin version: lo DECLARA, no inventa" "$D/gplsinver" "GPL-VERSION-NO-LEIDA"
# ---- 9. Apache-2.0 (no-regresion)
printf '                                 Apache License\n                           Version 2.0, January 2004\n%s\n' "$(head -c 11000 /dev/zero | tr '\0' 'x')" > $D/apache
t "Apache-2.0 (no-regresion)" "$D/apache" "Apache-2.0"
# ---- 10. ISC corta (no se suprime)
printf 'ISC License\n\nPermission to use, copy, modify, and/or distribute this software for any purpose\n' > $D/isc
t "ISC corta: NO se suprime" "$D/isc" "ISC"
# ---- 11. Normalizado: MISMOS bytes con un salto de linea de mas => sha distinto, NORMALIZADO igual
cp $D/apache $D/apache_b; printf '\n' >> $D/apache_b
a=$($E "local:$D/apache"   | grep -oE 'norm [0-9]+ B/[0-9a-f]+')
b=$($E "local:$D/apache_b" | grep -oE 'norm [0-9]+ B/[0-9a-f]+')
sa=$($E "local:$D/apache"   | grep -oE 'sha [0-9a-f]+')
sb=$($E "local:$D/apache_b" | grep -oE 'sha [0-9a-f]+')
if [ "$a" = "$b" ] && [ "$sa" != "$sb" ]; then OK=$((OK+1))
  printf '  ✅ %-46s => sha DISTINTO, normalizado IGUAL\n' "ley de N bytes (gaming c63, nominacion 2)"
else KO=$((KO+1)); printf '  🔴 %-46s sha:%s/%s norm:%s/%s\n' "ley de N bytes" "$sa" "$sb" "$a" "$b"; fi
# ---- 12. FUGA DE ESTADO ENTRE VUELTAS. Lo encontro el USO, no la suite: los 11 casos de
# arriba pasan UN SOLO argumento cada uno y por eso NINGUNO podia verla. Con `found` heredado,
# el 2.o y el 3.er repo salian con el slug y los bytes del PRIMERO.
printf 'MIT License\n\nPermission is hereby granted, free of charge, to any person obtaining a copy\n' > $D/a_mit
printf '                                 Apache License\n                           Version 2.0, January 2004\n%s\n' "$(head -c 11000 /dev/zero | tr '\0' 'x')" > $D/b_apache
printf '                    GNU GENERAL PUBLIC LICENSE\n                       Version 2, June 1991\n%s\n' "$(head -c 18000 /dev/zero | tr '\0' 'x')" > $D/c_gpl2
out3=$($E "local:$D/a_mit" "local:$D/b_apache" "local:$D/c_gpl2" 2>&1)
n_ok=0
echo "$out3" | sed -n '1p' | grep -q 'a_mit.*MIT'          && n_ok=$((n_ok+1))
echo "$out3" | sed -n '2p' | grep -q 'b_apache.*Apache-2.0' && n_ok=$((n_ok+1))
echo "$out3" | sed -n '3p' | grep -q 'c_gpl2.*GPL-2.0'      && n_ok=$((n_ok+1))
if [ $n_ok -eq 3 ]; then OK=$((OK+1)); printf '  ✅ %-46s => 3 argumentos, 3 veredictos propios\n' "SIN fuga de estado entre vueltas"
else KO=$((KO+1)); printf '  🔴 %-46s solo %s de 3 correctos:\n%s\n' "fuga de estado entre vueltas" "$n_ok" "$out3"; fi

# ---- 13. MANIFIESTO MULTI-LICENCIA (DEP-5). Clase de fallo NUEVA del pase 50, y la encontro
# el USO sobre ceph/ceph con la suite YA EN VERDE sobre 12 casos: un COPYING que declara 29
# licencias y lleva una clausula MIT en la linea 106. Veredicto correcto: NINGUNO.
printf 'Format-Specification: http://anonscm.debian.org/viewvc/dep/web/deps/dep5\nName: fabricado\n\nFiles: *\nLicense: LGPL-2.1 or LGPL-3\n\nFiles: src/a/*\nLicense: Boost Software License, Version 1.0\n\nFiles: src/b/*\nLicense: BSD 3-clause\n  Permission is hereby granted, free of charge, to any person\n%s\n' "$(head -c 9000 /dev/zero | tr '\0' 'x')" > $D/dep5
t "MANIFIESTO DEP-5: veredicto UNICO suprimido" "$D/dep5" "MANIFIESTO MULTI-LICENCIA"
# ---- 14. NO-REGRESION del detector: una licencia NORMAL no debe confundirse con manifiesto
t "MIT normal NO es manifiesto (no-regresion)" "$D/a_mit" "MIT"

echo; echo "RESULTADO: VERDE $OK · ROJO $KO"; rm -rf $D; [ $KO -eq 0 ]
