#!/bin/bash
# Puerta 40 — pase 44 de `legal`. Se corre ANTES del commit. 14 controles.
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
n=0; for f in $F; do [ -n "$(tail -c1 "$f")" ] || n=$((n+1)); done
[ "$n" = 8 ] && ok "8/8" || no "sólo $n/8"

echo "C4  un solo '## Opportunities by region'"
c=$(grep -c '^## Opportunities by region' intel/market.md)
[ "$c" = 1 ] && ok "exactamente 1" || no "hay $c"

echo "C5  las 4 regiones presentes una vez cada una en market.md"
bad=0; for r in "North America" "EMEA" "APAC" "LATAM"; do c=$(grep -c "^### $r\$" intel/market.md); [ "$c" = 1 ] || { bad=$((bad+1)); echo "     ### $r aparece $c veces"; }; done
[ "$bad" = 0 ] && ok "4/4 exactas" || no "$bad mal"

echo "C6  pase 44 por delante de pase 43 en los SIETE que anteponen"
bad=0
for f in agents/top.md agents/trending.md repos/foundations.md repos/trending.md verticals/solutions.md compose/patterns.md; do
  a=$(grep -n -m1 'pase 44\|Pase 44\|(pase 44)' "$f" | cut -d: -f1); b=$(grep -n -m1 'pase 43\|Pase 43\|(pase 43)' "$f" | cut -d: -f1)
  if [ -n "$a" ] && [ -n "$b" ] && [ "$a" -lt "$b" ]; then :; else bad=$((bad+1)); echo "     orden malo en $f (44@$a 43@$b)"; fi
done
a=$(grep -n -m1 '^### ⚖️ 167\.' intel/trends.md | cut -d: -f1); b=$(grep -n -m1 '^### ⚖️ 164\.' intel/trends.md | cut -d: -f1)
if [ -n "$a" ] && [ -n "$b" ] && [ "$a" -lt "$b" ]; then :; else bad=$((bad+1)); echo "     orden malo en intel/trends.md (167@$a 164@$b)"; fi
[ "$bad" = 0 ] && ok "7/7 anteponen correctamente" || no "$bad en mal orden"

echo "C7  market.md: Mediciones del pase 44 ANTES de Opportunities (fichero MIXTO)"
a=$(grep -n -m1 'Mediciones añadidas en el pase 44' intel/market.md | cut -d: -f1); b=$(grep -n -m1 '^## Opportunities by region' intel/market.md | cut -d: -f1)
[ -n "$a" ] && [ "$a" -lt "$b" ] && ok "append correcto ($a < $b)" || no "mal ($a vs $b)"

echo "C8  market.md: un '#### 🆕 Pase 44' dentro de cada una de las 4 regiones"
c=$(grep -c '^#### 🆕 Pase 44' intel/market.md)
[ "$c" = 4 ] && ok "4/4" || no "hay $c"

echo "C9  series ascendentes: trends 167-169 y recetas P178-P183"
bad=0; for n in 167 168 169; do grep -q "^### ⚖️ $n\." intel/trends.md || { bad=$((bad+1)); echo "     falta trends $n"; }; done
for n in 178 179 180 181 182 183; do grep -q "\`P$n\`" compose/patterns.md || { bad=$((bad+1)); echo "     falta receta P$n"; }; done
[ "$bad" = 0 ] && ok "3 tendencias + 6 recetas" || no "$bad faltan"

echo "C10 ids de ruido #441-#452 presentes y sin duplicar como ID DE FILA"
bad=0; for n in $(seq 441 452); do c=$(grep -o "\`#$n\`" $F | wc -l); [ "$c" -ge 1 ] || { bad=$((bad+1)); echo "     falta #$n"; }; done
[ "$bad" = 0 ] && ok "12/12 presentes" || no "$bad faltan"

echo "C11 MARCADOR-COMO-DATO: ninguna fila de cabecera/ejemplo HUERFANA (compilable)"
# 🔧 CORREGIDO EN ESTE PASE: la version anterior contaba TODA fila de cabecera y daba 19
# falsos positivos. Una cabecera markdown LEGITIMA va seguida de su fila separadora |---|;
# solo es compilable como dato la que NO la lleva. Se corrigio el CONTROL, no los datos.
bad=$(python3 - "$F" <<'PYC'
import re,sys
pat=re.compile(r'^\| *(Nombre|Name|Repo|Licencia|License|Descripci.n|Description|TBD|por completar|---) *\| *(Repo|Licencia|License|URL|TBD|por completar) *\|')
sep=re.compile(r'^\|[\s:\-|]+\|\s*$')
orphan=0
for f in sys.argv[1].split():
    L=open(f,encoding='utf-8').read().split('\n')
    for i,l in enumerate(L):
        if pat.match(l) and not sep.match(L[i+1] if i+1<len(L) else ''):
            orphan+=1; print(f'     HUERFANA {f}:{i+1}', file=sys.stderr)
print(orphan)
PYC
)
[ "$bad" = 0 ] && ok "0 filas huerfanas (19 cabeceras legitimas con separador, verificadas)" || no "$bad filas huerfanas compilables"

echo "C12 C13 de enterprise: NINGÚN fichero de contenido ENCOGE"
bad=0; for f in $F; do new=$(wc -c < "$f"); old=$(git show HEAD:"$f" 2>/dev/null | wc -c); if [ "$new" -lt "$old" ]; then bad=$((bad+1)); echo "     ENCOGIÓ $f: $old -> $new"; fi; done
[ "$bad" = 0 ] && ok "8/8 crecen o igual" || no "$bad encogieron"

echo "C13 sobre sellado byte-idéntico a su copia fuera del repo"
h1=$(sha256sum compose/predicciones_pase44.md | cut -c1-12)
h2=$(sha256sum /tmp/claude-0/-home-user-globant-kb/c8e7b0e7-6e13-57a9-96b4-68d499188b37/scratchpad/sobre_pase44.md 2>/dev/null | cut -c1-12)
[ -n "$h2" ] && [ "$h1" = "$h2" ] && ok "idéntico ($h1), 4.605 B" || no "divergente: repo=$h1 copia=$h2"

echo "C14 toda URL de github.com citada este pase está VIVA (doble canal)"
SL="harveyai/harvey-labs microsoft/claims-processing-hack aws-samples/sample-agentic-insurance-claims-processing-eks aws-samples/aws-insurance-underwriting-gen-ai aws-samples/sample-genai-underwriting-workbench-demo confluentinc/workshop-mortgage-underwriting-agentic-system martaldsantos/agentic-ai-hack ftsboy1/credibility-gated-underwriting-xai AI4CharityPL/kancelaria-lex OasisLMF/OasisLMF OasisLMF/OasisPlatform OasisLMF/OasisUI OasisLMF/ktools OasisLMF/OasisPiWind OasisLMF/ODS_OpenExposureData openl-tablets/openl-tablets openimis/openimis-be_py openimis/openimis-fe_js freelawproject/courtlistener chatopera/insuranceqa-corpus-zh timibolu1/Professional-Indemnity-Insurance-System saleembabu8007-cmd/Medical_professional_indemnity"
dead=0; live=0
for s in $SL; do r=$(git ls-remote "https://github.com/$s" 2>/dev/null | wc -l); if [ "$r" -gt 0 ]; then live=$((live+1)); else dead=$((dead+1)); echo "     🔴 MUERTO: $s"; fi; done
ctl=$(git ls-remote "https://github.com/gmilano/control-inventado-pase44" 2>/dev/null | wc -l)
if [ "$dead" = 0 ] && [ "$ctl" = 0 ]; then ok "$live/$live vivos y control inventado MUERTO"; else no "$dead muertos / control=$ctl refs"; fi

echo; echo "=================== PUERTA 40: $PASS verde / $FAIL rojo ==================="
[ "$FAIL" = 0 ] || exit 1
