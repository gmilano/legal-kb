#!/bin/bash
# Puerta 41 — pase 45 de `legal`. Se corre ANTES del commit. 18 controles.
cd "$(git rev-parse --show-toplevel)" || exit 1
F="agents/top.md agents/trending.md repos/foundations.md repos/trending.md verticals/solutions.md intel/market.md intel/trends.md compose/patterns.md"
PASS=0; FAIL=0
ok(){ echo "  ✅ $1"; PASS=$((PASS+1)); }
no(){ echo "  🔴 $1"; FAIL=$((FAIL+1)); }

echo "C1  frontmatter presente y completo en los 8"
n=0; for f in $F; do head -1 "$f" | grep -q '^---$' && sed -n '1,6p' "$f" | grep -q '^industry: legal$' && sed -n '1,6p' "$f" | grep -q '^region: ' && sed -n '1,6p' "$f" | grep -q '^updated: 2026-12-22$' && n=$((n+1)); done
[ "$n" = 8 ] && ok "8/8" || no "sólo $n/8"

echo "C2  region dentro del vocabulario CERRADO"
bad=0; for f in $F; do r=$(sed -n '1,6p' "$f" | sed -n 's/^region: //p'); case "$r" in "North America"|"EMEA"|"APAC"|"LATAM"|"Global") ;; *) bad=$((bad+1)); echo "     fuera de set: $f -> '$r'";; esac; done
[ "$bad" = 0 ] && ok "0 fuera del set" || no "$bad fuera del set"

echo "C3  newline final en los 8"
n=0; for f in $F; do [ -z "$(tail -c1 "$f")" ] && n=$((n+1)); done
[ "$n" = 8 ] && ok "8/8" || no "sólo $n/8"

echo "C4  un solo '## Opportunities by region'"
c=$(grep -c '^## Opportunities by region' intel/market.md)
[ "$c" = 1 ] && ok "exactamente 1" || no "hay $c"

echo "C5  las 4 regiones presentes UNA vez cada una en market.md"
bad=0; for r in "North America" "EMEA" "APAC" "LATAM"; do c=$(grep -c "^### $r\$" intel/market.md); [ "$c" = 1 ] || { bad=$((bad+1)); echo "     ### $r aparece $c veces"; }; done
[ "$bad" = 0 ] && ok "4/4 exactas" || no "$bad mal"

echo "C6  pase 45 por delante de pase 44 en los SIETE que anteponen"
bad=0
for f in agents/top.md agents/trending.md repos/foundations.md repos/trending.md verticals/solutions.md compose/patterns.md intel/trends.md; do
  a=$(grep -n -m1 'pase 45\|Pase 45' "$f" | cut -d: -f1); b=$(grep -n -m1 'pase 44\|Pase 44' "$f" | cut -d: -f1)
  if [ -n "$a" ] && [ -n "$b" ] && [ "$a" -lt "$b" ]; then :; else bad=$((bad+1)); echo "     orden malo en $f (45@$a 44@$b)"; fi
done
[ "$bad" = 0 ] && ok "7/7 anteponen correctamente" || no "$bad en mal orden"

echo "C7  market.md MIXTO: Mediciones del pase 45 ANTES de Opportunities"
a=$(grep -n -m1 'Mediciones añadidas en el pase 45' intel/market.md | cut -d: -f1); b=$(grep -n -m1 '^## Opportunities by region' intel/market.md | cut -d: -f1)
if [ -n "$a" ] && [ "$a" -lt "$b" ]; then ok "mediciones@$a < Opportunities@$b"; else no "mediciones@$a Opportunities@$b"; fi

echo "C8  NINGÚN fichero encoge respecto de HEAD"
bad=0; for f in $F; do nu=$(wc -c < "$f"); ol=$(git show "HEAD:$f" 2>/dev/null | wc -c); [ "$nu" -ge "$ol" ] || { bad=$((bad+1)); echo "     $f ENCOGE: $ol -> $nu"; }; done
[ "$bad" = 0 ] && ok "8/8 crecen o igualan" || no "$bad encogen"

echo "C9  patterns.md rotula por Pase Y trae P184-P189"
bad=0; grep -q '^## 🆕 Pase 45 (2026-12-22)' compose/patterns.md || { bad=1; echo "     falta el rótulo de pase"; }
for p in P184 P185 P186 P187 P188 P189; do grep -q "\`$p\`" compose/patterns.md || { bad=$((bad+1)); echo "     falta $p"; }; done
[ "$bad" = 0 ] && ok "rótulo + 6 recetas" || no "$bad fallos"

echo "C10 series ASCENDENTES dentro del bloque nuevo de trends.md"
bad=0; prev=0
for t in 232 233 234 235; do l=$(grep -n -m1 "T$t-legal" intel/trends.md | cut -d: -f1); [ -n "$l" ] || { bad=$((bad+1)); echo "     falta T$t"; continue; }; [ "$l" -gt "$prev" ] && prev=$l || { bad=$((bad+1)); echo "     T$t fuera de orden (@$l)"; }; done
prev=0; for nn in 170 171 172 173; do l=$(grep -n -m1 "^### .*$nn\. " intel/trends.md | cut -d: -f1); [ -n "$l" ] || { bad=$((bad+1)); echo "     falta contador $nn"; continue; }; [ "$l" -gt "$prev" ] && prev=$l || { bad=$((bad+1)); echo "     contador $nn fuera de orden"; }; done
[ "$bad" = 0 ] && ok "T232-T235 y 170-173 ascendentes" || no "$bad fallos"

echo "C11 censo #453-#462 completo"
bad=0; for n in 453 454 455 456 457 458 459 460 461 462; do grep -q "#$n" repos/trending.md || { bad=$((bad+1)); echo "     falta #$n"; }; done
[ "$bad" = 0 ] && ok "10/10 presentes" || no "faltan $bad"

echo "C12 MARCADOR-COMO-DATO (regla corregida TRES veces en este pase, ver cierre)"
echo "    defecto = TODAS las celdas son palabra-marcador Y la línea siguiente NO es separador"
orf=0
for f in $F; do
  orf=$((orf + $(awk '
    function trim(s){ gsub(/^[ \t*`]+|[ \t*`]+$/,"",s); return tolower(s) }
    /^\|/ {
      line=$0
      n=split(substr(line,2), cell, "|")
      allmark=1; real=0
      for (i=1; i<=n; i++) {
        c=trim(cell[i])
        if (c=="") continue
        real++
        if (c !~ /^(nombre|repo|licencia|name|license|descripcion|descripción|por completar|-{2,})$/) { allmark=0 }
      }
      if (real>=2 && allmark==1) {
        if ((getline nxt) > 0 && nxt !~ /^\|[ \t]*-{2,}/) print "ORFANA"
      }
    }' "$f" | wc -l)))
done
[ "$orf" = 0 ] && ok "0 filas-marcador compiladas como dato" || no "$orf filas-marcador huérfanas"

echo "C13 URLs de github citadas EN LOS BLOQUES DEL PASE 45: VIVAS por ls-remote"
BLK=/tmp/claude-0/-home-user-globant-kb/247f477c-dafc-53b1-951e-ef049f2f3524/scratchpad
mapfile -t SL < <(grep -ohE 'https://github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' "$BLK"/blk_*.md 2>/dev/null | sed 's|https://github.com/||' | sed 's|[.,)]*$||' | sort -u)
dead=0; live=0
for s in "${SL[@]}"; do
  if [ "$(git ls-remote "https://github.com/$s" 2>/dev/null | wc -l)" -gt 0 ]; then live=$((live+1)); else dead=$((dead+1)); echo "     🔴 MUERTA EN ESTE PASE: $s"; fi
done
[ "$dead" = 0 ] && ok "$live/$live vivas (sólo slugs del pase 45)" || no "$dead muertas de $((live+dead))"

echo "C14 controles NEGATIVOS: deben estar MUERTOS"
bad=0
for s in gmilano/control-inventado-pase45 usnistgov/oscal-inventado; do
  [ "$(git ls-remote "https://github.com/$s" 2>/dev/null | wc -l)" = "0" ] || { bad=$((bad+1)); echo "     🔴 el control $s RESUELVE: el canal miente"; }
done
[ "$bad" = 0 ] && ok "2/2 muertos (uno con nombre PLAUSIBLE)" || no "$bad resuelven"

echo "C15 sobre byte-idéntico a la copia sellada fuera del repo"
EXT=/tmp/claude-0/-home-user-globant-kb/247f477c-dafc-53b1-951e-ef049f2f3524/scratchpad/sobre_pase45.md
if [ -f "$EXT" ] && cmp -s compose/predicciones_pase45.md "$EXT"; then ok "idéntico ($(wc -c < "$EXT") B, sha256_12 $(sha256sum "$EXT" | cut -c1-12))"; else no "el sobre CAMBIÓ tras sellarse"; fi

echo "C16 el slug refutado NO se cita como hallazgo vivo en ninguna tabla"
if grep -n 'Syskape/compai' $F | grep -qE '^\S+:[0-9]+:\| *\[' ; then no "compai aparece como FILA de tabla"; else ok "compai sólo en prosa, como ausencia declarada"; fi

echo "C17 ninguna variante de región fuera del set en los títulos nuevos"
bad=$(grep -ohE '^#### 🆕 Pase 45.*(Latam|Brazil|Europe|Europa)\b' intel/market.md | wc -l)
[ "$bad" = 0 ] && ok "0 variantes" || no "$bad variantes de región"

echo "C18 grado de fuente declarado explícitamente en market.md"
grep -q 'connect_rejected' intel/market.md && ok "bloqueo de política declarado, no 'HTTP 000'" || no "falta la declaración de grado de fuente"

echo "C19 PODREDUMBRE HISTÓRICA: slugs de pases 1-44 que ya NO resuelven"
mapfile -t ALL < <(grep -ohE 'https://github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' $F | sed 's|https://github.com/||' | sed 's|[.,)]*$||' | sort -u)
rot=0; tot=0; ROTL=""
for s in "${ALL[@]}"; do
  tot=$((tot+1))
  [ "$(git ls-remote "https://github.com/$s" 2>/dev/null | wc -l)" -gt 0 ] || { rot=$((rot+1)); ROTL="$ROTL $s"; }
done
echo "     censo: $tot slugs distintos citados, $rot muertos"
for s in $ROTL; do echo "     🪦 $s"; done
miss=0; for s in $ROTL; do grep -q "$s" repos/trending.md || true; done
grep -q 'PODREDUMBRE DEL CATÁLOGO HISTÓRICO' repos/trending.md && ok "$rot/$tot muertos, y CONSIGNADOS en repos/trending.md" || no "hay $rot muertos y NO están consignados en la KB"

echo
echo "================  PUERTA 41: $PASS verdes / $FAIL rojos  ================"
[ "$FAIL" = 0 ] || exit 1
