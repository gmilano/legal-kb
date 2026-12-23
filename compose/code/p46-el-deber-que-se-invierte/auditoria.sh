#!/usr/bin/env bash
# Puerta 42 — pase 46 de `legal` (2026-12-23). 21 controles.
# Escrita y corrida ANTES del commit. Verde obligatorio para commitear.
# Regla de oro de la flota: si un control falla, SE INSPECCIONAN LOS DATOS ANTES
# DE TOCAR EL CONTROL. La puerta se ha corregido a sí misma 6 pases seguidos.
set -uo pipefail
R="${1:-/tmp/legal-kb}"
PRE="${2:-/tmp/claude-0/-home-user-globant-kb/92e09988-2d93-518e-9666-a65eb07b0544/scratchpad/pre_sizes.txt}"
SELLO="${3:-/tmp/claude-0/-home-user-globant-kb/92e09988-2d93-518e-9666-a65eb07b0544/scratchpad/sello46.txt}"
# BASE = la revisión contra la que se mide «lo que este pase añade». Por defecto
# HEAD, que es lo correcto ANTES del commit. 🔴 Si el pase YA está commiteado
# (p. ej. al reauditar tras una corrección), hay que pasar HEAD~1: si no, `C15` y
# `C17` se miden contra el propio commit y dan un rojo FALSO (C15 «ya existían»)
# y un verde VACÍO (C17 «0/0 URLs»), que es peor que el rojo. Medido en vivo.
BASE="${4:-HEAD}"
cd "$R" || exit 2
FILES="agents/top.md agents/trending.md repos/foundations.md repos/trending.md verticals/solutions.md intel/market.md intel/trends.md compose/patterns.md"
PASS=0; FAIL=0
ok(){ echo "  ✅ $1"; PASS=$((PASS+1)); }
ko(){ echo "  ❌ $1"; FAIL=$((FAIL+1)); }

echo "== C1: frontmatter abre con --- en los 8 =="
n=0; for f in $FILES; do [ "$(head -1 "$f")" = "---" ] && n=$((n+1)); done
[ "$n" -eq 8 ] && ok "C1 frontmatter 8/8" || ko "C1 frontmatter $n/8"

echo "== C2: industry: legal en los 8 =="
n=0; for f in $FILES; do head -5 "$f" | grep -q '^industry: legal$' && n=$((n+1)); done
[ "$n" -eq 8 ] && ok "C2 industry 8/8" || ko "C2 industry $n/8"

echo "== C3: region en VOCABULARIO CERRADO (5 valores exactos) =="
bad=0; for f in $FILES; do
  v=$(head -5 "$f" | grep '^region: ' | sed 's/^region: //')
  case "$v" in "North America"|"EMEA"|"APAC"|"LATAM"|"Global") ;; *) echo "     región inválida en $f: [$v]"; bad=1;; esac
done
[ "$bad" -eq 0 ] && ok "C3 region en set cerrado" || ko "C3 region fuera del set cerrado"

echo "== C4: updated: 2026-12-23 en los 8 =="
n=0; for f in $FILES; do head -5 "$f" | grep -q '^updated: 2026-12-23$' && n=$((n+1)); done
[ "$n" -eq 8 ] && ok "C4 updated 8/8" || ko "C4 updated $n/8"

echo "== C5: NINGÚN fichero encoge (append-only de facto) =="
bad=0; while read -r f pre; do
  now=$(wc -c < "$f")
  if [ "$now" -lt "$pre" ]; then echo "     ENCOGIÓ $f: $pre -> $now"; bad=1
  else echo "     $f: $pre -> $now (+$((now-pre)))"; fi
done < "$PRE"
[ "$bad" -eq 0 ] && ok "C5 ningún fichero encoge" || ko "C5 algún fichero encogió"

echo "== C6: newline final en los 8 =="
n=0; for f in $FILES; do [ -z "$(tail -c1 "$f")" ] && n=$((n+1)); done
[ "$n" -eq 8 ] && ok "C6 newline final 8/8" || ko "C6 newline final $n/8"

echo "== C7: UN SOLO '## Opportunities by region' en market.md =="
c=$(grep -c '^## Opportunities by region$' intel/market.md)
[ "$c" -eq 1 ] && ok "C7 un solo heading de oportunidades" || ko "C7 hay $c headings"

echo "== C8: las 4 regiones aparecen EXACTAMENTE una vez como '### ' =="
bad=0; for r in "North America" "EMEA" "APAC" "LATAM"; do
  c=$(grep -c "^### $r\$" intel/market.md)
  [ "$c" -eq 1 ] || { echo "     ### $r aparece $c veces"; bad=1; }
done
[ "$bad" -eq 0 ] && ok "C8 las 4 regiones x1" || ko "C8 reparto regional roto"

echo "== C9: NINGUNA sección regional exclusiva de LATAM (las 4 llevan bloque del pase 46) =="
# 🔴 CORRECCIÓN DEL CONTROL, NO DE LOS DATOS (pase 46). La primera versión hacía
#    `awk ... | grep -q` bajo `set -o pipefail`. `grep -q` cierra la tubería al
#    primer acierto, awk muere de SIGPIPE (141) y pipefail propaga el fallo.
#    Sólo se manifestaba en las regiones GRANDES (North America 1.945 líneas y
#    APAC 2.033 dan rojo; EMEA 47 y LATAM 62 dan verde), es decir: un control
#    cuyo resultado dependía del TAMAÑO del dato. Falso rojo, probado con
#    `echo $?` = 141. Se elimina la tubería.
bad=0; for r in "North America" "EMEA" "APAC" "LATAM"; do
  sec=$(awk -v reg="### $r" 'index($0,reg)==1{f=1;next} f&&/^### /{exit} f' intel/market.md)
  case "$sec" in *'#### 🆕 Pase 46 (2026-12-23)'*) ;; *) echo "     falta bloque p46 en $r"; bad=1;; esac
done
[ "$bad" -eq 0 ] && ok "C9 bloque del pase 46 en las 4 regiones" || ko "C9 falta en alguna región"

echo "== C10: la sección del pase 46 va ARRIBA (antes que la del 45) en los 7 ficheros con '## ' =="
bad=0; for f in agents/top.md agents/trending.md repos/foundations.md repos/trending.md verticals/solutions.md intel/trends.md compose/patterns.md; do
  a=$(grep -n 'pase 46\|Pase 46\|(pase 46)' "$f" | head -1 | cut -d: -f1)
  b=$(grep -n 'pase 45\|Pase 45' "$f" | head -1 | cut -d: -f1)
  if [ -z "$a" ] || [ -z "$b" ] || [ "$a" -ge "$b" ]; then echo "     orden malo en $f (46@${a:-?} 45@${b:-?})"; bad=1; fi
done
[ "$bad" -eq 0 ] && ok "C10 prepend correcto 7/7" || ko "C10 orden de prepend roto"

echo "== C11: serie de ruido ASCENDENTE y contigua #463-#472 =="
got=$(grep -ohE '#4[67][0-9]' agents/trending.md | grep -oE '[0-9]+' | sort -n | uniq | awk '$1>=463 && $1<=472' | tr '\n' ' ')
[ "$got" = "463 464 465 466 467 468 469 470 471 472 " ] && ok "C11 censo #463-#472 completo" || ko "C11 censo incompleto: [$got]"

echo "== C12: serie T ASCENDENTE y nueva (T236-T239) =="
got=$(grep -ohE 'T23[6-9]-legal' intel/trends.md | sort -u | tr '\n' ' ')
[ "$got" = "T236-legal T237-legal T238-legal T239-legal " ] && ok "C12 T236-T239" || ko "C12 serie T mala: [$got]"
echo "== C13: contadores 174-177 presentes y no reutilizados =="
bad=0; for c in 174 175 176 177; do grep -qE "^### ⚖️ $c\. " intel/trends.md || { echo "     falta contador $c"; bad=1; }; done
for c in 174 175 176 177; do n=$(grep -cE "^### ⚖️ $c\. " intel/trends.md); [ "$n" -eq 1 ] || { echo "     contador $c x$n"; bad=1; }; done
[ "$bad" -eq 0 ] && ok "C13 contadores 174-177 x1" || ko "C13 contadores mal"

echo "== C14: recetas P190-P195 presentes y no colisionan =="
bad=0; for p in 190 191 192 193 194 195; do n=$(grep -cE "^### 🆕 Receta \`P$p\`" compose/patterns.md); [ "$n" -eq 1 ] || { echo "     Receta P$p x$n"; bad=1; }; done
[ "$bad" -eq 0 ] && ok "C14 recetas P190-P195 x1" || ko "C14 recetas mal"
echo "== C15: P190-P195 NO existían antes del pase 46 =="
dup=$(git -C "$R" show "$BASE":compose/patterns.md 2>/dev/null | grep -cE 'Receta `P19[0-5]`')
[ "${dup:-0}" -eq 0 ] && ok "C15 recetas nuevas, 0 colisiones con HEAD" || ko "C15 $dup recetas ya existían"

echo "== C16: sobre sellado byte-idéntico al cierre =="
if [ -f "$SELLO" ]; then
  read -r B SHA TS < "$SELLO"
  nb=$(wc -c < compose/predicciones_pase46.md); ns=$(sha256sum compose/predicciones_pase46.md | cut -c1-12)
  if [ "$nb" = "$B" ] && [ "$ns" = "$SHA" ]; then ok "C16 sobre intacto ($B B, $SHA, $TS)"; else ko "C16 sobre ALTERADO: $B/$SHA -> $nb/$ns"; fi
else ko "C16 falta el fichero de sello"; fi

echo "== C17: TODAS las URLs de github citadas en las secciones del pase 46 están VIVAS =="
urls=$(git -C "$R" diff -U0 "$BASE" -- $FILES | grep '^+' | grep -ohE 'https://github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' | sed 's#)$##' | sort -u)
tot=0; dead=0
for u in $urls; do tot=$((tot+1)); n=$(timeout 25 git ls-remote "$u" 2>/dev/null | wc -l); [ "$n" -gt 0 ] || { echo "     MUERTA: $u"; dead=$((dead+1)); }; done
if [ "$tot" -eq 0 ]; then ko "C17 VERDE VACÍO: 0 URLs en el diff contra $BASE — pasa BASE=HEAD~1 si el pase ya está commiteado"
elif [ "$dead" -eq 0 ]; then ok "C17 $tot/$tot URLs citadas vivas"; else ko "C17 $dead de $tot URLs muertas"; fi

echo "== C18: controles negativos MUERTOS (si alguno vive, el método miente) =="
bad=0; for u in https://github.com/gmilano/control-inventado-pase46 https://github.com/open-legal-products/harvey; do
  n=$(timeout 25 git ls-remote "$u" 2>/dev/null | wc -l); [ "$n" -eq 0 ] || { echo "     VIVO el control negativo: $u"; bad=1; }; done
[ "$bad" -eq 0 ] && ok "C18 2 controles negativos muertos" || ko "C18 un control negativo vive"

echo "== C19: 0 FILAS HUÉRFANAS (cabecera = seguida de separador; marcador = NO) =="
# lección de gaming c59: una cabecera legítima va seguida de |---|. Sólo cuenta
# como huérfana la fila marcador SIN separador debajo.
# 🔴 SEGUNDA CORRECCIÓN DEL CONTROL (pase 46). La 1.ª versión marcó una
#    FILA-ETIQUETA preexistente (`compose/patterns.md:3324`, `| Base | ... |`,
#    bajo su propia cabecera `| | Camino A | Camino B |` + separador, hermana de
#    `| Licencia |` y `| Qué se obtiene |`; 0 apariciones en el diff de este
#    pase). La 2.ª se pasó de frenada: al ceñirse al diff PERDIÓ el discriminador
#    y marcó las 6 cabeceras legítimas que este pase añade. 🔴 Tercera vez en la
#    flota que este mismo control se rompe de las dos maneras seguidas.
#    Test correcto, el de `gaming` c59: UNA CABECERA ES LEGÍTIMA SI Y SÓLO SI LA
#    LÍNEA SIGUIENTE ES SEPARADOR. Huérfana = fila marcador SIN separador debajo.
#    Se aplica sobre el fichero real (adyacencia fiable) y se acota a lo que este
#    commit añade, que es lo que la puerta existe para frenar.
orph=$(git -C "$R" diff -U0 "$BASE" -- $FILES | grep '^+' | sed 's/^+//' > /tmp/p46_added.txt; python3 -I - "$R" /tmp/p46_added.txt <<'PYEOF'
import io, re, sys
root, addedf = sys.argv[1], sys.argv[2]
added = set(l.rstrip("\n") for l in io.open(addedf, encoding="utf-8"))
MARK = re.compile(r"^\| *(Nombre|Name|Repo|Agente|Plataforma|Base|Sonda|Licencia|License|Descripci\u00f3n|Description|T\u00e9rmino) *\|")
SEP  = re.compile(r"^\| *:?-{2,}")
files = "agents/top.md agents/trending.md repos/foundations.md repos/trending.md verticals/solutions.md intel/market.md intel/trends.md compose/patterns.md".split()
bad = 0
for f in files:
    lines = io.open(root + "/" + f, encoding="utf-8").read().split("\n")
    for i, l in enumerate(lines):
        if not MARK.match(l):
            continue
        nxt = lines[i+1] if i+1 < len(lines) else ""
        if SEP.match(nxt):
            continue                      # cabecera legitima: lleva separador
        if l not in added:
            continue                      # fila-etiqueta ajena, no es de este commit
        print("     HUERFANA %s:%d: %s" % (f, i+1, l[:90])); bad += 1
sys.exit(0)
PYEOF
)
[ -z "$orph" ] && ok "C19 0 filas huérfanas" || { echo "$orph"; ko "C19 hay filas marcador sin separador"; }

echo "== C20: ningún PLACEHOLDER en una fila añadida (relleno compilable) =="
# 🔴 CUARTA CORRECCIÓN, Y LA PRUEBA NEGATIVA LA FORZÓ. Este control nació mal
#    planteado: buscaba `| Licencia |` como PRIMERA celda, de modo que (a) marcaba
#    prosa que cita filas y (b) **NO cazaba** la fila de relleno real que el encargo
#    prohíbe, `| Nombre | Repo | Licencia |`, porque ahí «Licencia» es la TERCERA
#    celda. Se descubrió inyectándola: C20 la dio por buena. 🥇 Y la causa de fondo
#    es que su trabajo se SOLAPABA con `C19`: una cabecera genérica CON separador es
#    legítima, y sin separador ya la caza C19. ⇒ C20 se redefine a lo que `C19` NO
#    cubre: celdas PLACEHOLDER («por completar», guion solo, TBD/TODO/N/A) en
#    cualquier posición de una fila añadida. Es el defecto histórico de este repo
#    (`verticals/solutions.md` llevó una fila de guiones con «por completar»).
#    🔴 Y una quinta vuelta, también forzada por la prueba negativa: la
#    alternativa `-{1,3}`, puesta para cazar una celda `| - |`, cazaba además las
#    12 FILAS SEPARADORAS legítimas (`| --- | --- |`) de este mismo pase. Se
#    excluyen primero las separadoras (toda celda de guiones/dos puntos) y después
#    se buscan los placeholders.
junk=$(git -C "$R" diff -U0 "$BASE" -- $FILES | grep '^+' | sed 's/^+//' \
  | grep -E '^\|' \
  | grep -vE '^\|[ :|-]*$' \
  | grep -icE '\| *(por completar|pendiente|TBD|TODO|N/?A|-{1,3}|\?+) *\|' || true)
[ "${junk:-0}" -eq 0 ] && ok "C20 0 celdas placeholder en filas añadidas" || ko "C20 $junk filas con celda placeholder"

echo "== C21: el pase declara su grado de fuente en market.md =="
grep -q 'GRADO DE FUENTE — PASE 46' intel/market.md && ok "C21 grado de fuente declarado" || ko "C21 falta grado de fuente"

echo
echo "================ PUERTA 42: $PASS verdes / $FAIL rojos ================"
[ "$FAIL" -eq 0 ] && { echo "VERDE $PASS/$((PASS+FAIL)) — se puede commitear"; exit 0; } || { echo "ROJO — NO COMMITEAR. Inspeccionar DATOS antes que el control."; exit 1; }
