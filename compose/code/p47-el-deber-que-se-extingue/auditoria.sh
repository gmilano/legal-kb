#!/usr/bin/env bash
# Puerta 43 — pase 47 de `legal`. Se corre DESDE LA RAIZ de legal-kb.
# Cada control imprime VERDE/ROJO. No se toca ningun dato hasta adjudicar cada ROJO.
set -u
VERDE=0; ROJO=0
ok(){ echo "  VERDE  $1"; VERDE=$((VERDE+1)); }
ko(){ echo "  ROJO   $1"; ROJO=$((ROJO+1)); }
FICHEROS="agents/top.md agents/trending.md repos/foundations.md repos/trending.md verticals/solutions.md intel/market.md intel/trends.md compose/patterns.md"

echo "== C1 frontmatter presente en los 8 =="
for f in $FICHEROS; do [ "$(head -1 "$f")" = "---" ] && ok "$f abre con ---" || ko "$f NO abre con ---"; done

echo "== C2 industry: legal en los 8 =="
for f in $FICHEROS; do grep -q '^industry: legal$' "$f" && ok "$f industry" || ko "$f industry"; done

echo "== C3 region en VOCABULARIO CERRADO (5 valores) =="
for f in $FICHEROS; do
  r=$(grep -m1 '^region: ' "$f" | sed 's/^region: //')
  case "$r" in "North America"|"EMEA"|"APAC"|"LATAM"|"Global") ok "$f region=$r";; *) ko "$f region FUERA DE VOCABULARIO: '$r'";; esac
done

echo "== C4 updated: 2026-12-23 en los 8 =="
for f in $FICHEROS; do grep -q '^updated: 2026-12-23$' "$f" && ok "$f updated" || ko "$f updated=$(grep -m1 '^updated: ' "$f")"; done

echo "== C5 newline final en los 8 =="
for f in $FICHEROS; do [ -n "$(tail -c1 "$f")" ] && ko "$f SIN newline final" || ok "$f newline final"; done

echo "== C6 ningun fichero ENCOGE respecto a HEAD =="
for f in $FICHEROS; do
  old=$(git show HEAD:"$f" 2>/dev/null | wc -l); new=$(wc -l < "$f")
  [ "$new" -ge "$old" ] && ok "$f $old -> $new" || ko "$f ENCOGIO $old -> $new"
done

echo "== C7 un solo '## Opportunities by region' =="
n=$(grep -c '^## Opportunities by region$' intel/market.md); [ "$n" = 1 ] && ok "n=$n" || ko "n=$n"

echo "== C8 las 4 regiones canonicas x1 y CERO '### Global' =="
for r in "North America" "EMEA" "APAC" "LATAM"; do
  n=$(grep -c "^### $r\$" intel/market.md); [ "$n" = 1 ] && ok "### $r x$n" || ko "### $r x$n"
done
n=$(grep -c '^### Global$' intel/market.md); [ "$n" = 0 ] && ok "### Global x0 (esta KB usa CUATRO)" || ko "### Global x$n — esta KB NO usa esa region"

echo "== C9 bloque del pase 47 bajo CADA una de las 4 regiones, dentro de su span =="
python3 -I - <<'PY'
import sys,re
L=open('intel/market.md',encoding='utf8').read().split('\n')
heads=[(i,l.strip()) for i,l in enumerate(L) if re.match(r'^### (North America|EMEA|APAC|LATAM)$',l.strip())]
heads.sort()
bounds=[]
for k,(i,h) in enumerate(heads):
    end=len(L)
    for j in range(i+1,len(L)):
        if re.match(r'^(## |### (North America|EMEA|APAC|LATAM)$)',L[j]): end=j; break
    bounds.append((h,i,end))
bad=0
for h,i,end in bounds:
    hit=[j for j in range(i,end) if L[j].startswith('#### 🆕 Pase 47 ')]
    if len(hit)==1: print(f"  VERDE  {h}: bloque p47 en linea {hit[0]+1} (span {i+1}-{end})")
    else: print(f"  ROJO   {h}: {len(hit)} bloques p47 en su span"); bad+=1
# control negativo: no debe haber bloque p47 tras '## Posicionamiento Globant'
pg=[i for i,l in enumerate(L) if l.startswith('## Posicionamiento Globant')]
if pg:
    after=[j for j in range(pg[0],len(L)) if L[j].startswith('#### 🆕 Pase 47 ')]
    print(("  VERDE  control negativo: 0 bloques p47 tras '## Posicionamiento Globant'") if not after else f"  ROJO   control negativo: {len(after)} bloques p47 fuera de region")
    if after: bad+=1
open('/tmp/c9.rc','w').write(str(bad))
PY
if [ "$(cat /tmp/c9.rc)" = "0" ]; then VERDE=$((VERDE+5)); else ROJO=$((ROJO+1)); fi

echo "== C10 series ASCENDENTES DENTRO del span del pase (no en el fichero entero) =="
python3 -I - <<'PY'
import re
def span(path, start_pat, next_pat):
    L=open(path,encoding='utf8').read().split('\n')
    s=[i for i,l in enumerate(L) if re.match(start_pat,l)]
    assert len(s)==1, (path,s)
    i=s[0]; end=len(L)
    for j in range(i+1,len(L)):
        if re.match(next_pat,L[j]): end=j; break
    return L[i:end]
bad=0
# trends: contadores y T-counter dentro del bloque del pase 47
blk=span('intel/trends.md', r'^## 🆕 Tendencias del pase 47 ', r'^## ')
nums=[int(m.group(1)) for l in blk for m in [re.match(r'^### ⚖️ (\d+)\. `T(\d+)-legal`',l)] if m]
ts=[int(re.match(r'^### ⚖️ (\d+)\. `T(\d+)-legal`',l).group(2)) for l in blk if re.match(r'^### ⚖️ (\d+)\. `T(\d+)-legal`',l)]
print(f"  contadores p47: {nums}  |  T: {ts}")
if nums==sorted(nums) and nums and ts==sorted(ts) and ts: print("  VERDE  trends ascendente dentro del span")
else: print("  ROJO   trends NO ascendente"); bad+=1
# control positivo: el bloque del pase 46 tambien debe ser ascendente
blk46=span('intel/trends.md', r'^## 🆕 Tendencias del pase 46 ', r'^## ')
n46=[int(re.match(r'^### ⚖️ (\d+)\.',l).group(1)) for l in blk46 if re.match(r'^### ⚖️ (\d+)\.',l)]
print(f"  control positivo p46: {n46}")
if n46==sorted(n46) and n46: print("  VERDE  control positivo p46 ascendente")
else: print("  ROJO   control positivo p46 fallo -> la REGLA esta mal, no los datos"); bad+=1
# patterns: recetas P del pase 47
blkp=span('compose/patterns.md', r'^## 🆕 Pase 47 \(2026-12-23\)', r'^## ')
ps=[int(re.match(r'^### 🧩 P(\d+)',l).group(1)) for l in blkp if re.match(r'^### 🧩 P(\d+)',l)]
print(f"  recetas p47: {ps}")
if ps==sorted(ps) and ps: print("  VERDE  recetas ascendentes dentro del span")
else: print("  ROJO   recetas NO ascendentes"); bad+=1
open('/tmp/c10.rc','w').write(str(bad))
PY
if [ "$(cat /tmp/c10.rc)" = "0" ]; then VERDE=$((VERDE+3)); else ROJO=$((ROJO+1)); fi

echo "== C11 series NO reutilizadas: max previo era 177/T239, P195, #472 =="
grep -q 'T240-legal' intel/trends.md && ok "T240 presente" || ko "T240 ausente"
[ "$(grep -c 'T239-legal' intel/trends.md)" -ge 1 ] && ok "historico T239 conservado" || ko "historico T239 PERDIDO"
grep -qE '^### 🧩 P196' compose/patterns.md && ok "P196 presente" || ko "P196 ausente"
grep -qE '^### 🧩 P195|`P190`–`P195`' compose/patterns.md && ok "historico P195 conservado" || ko "historico P195 PERDIDO"

echo "== C12 FILAS HUERFANAS: toda cabecera de tabla debe llevar SEPARADOR debajo =="
python3 -I - <<'PY'
import re,glob
bad=0
for f in "agents/top.md agents/trending.md repos/foundations.md repos/trending.md verticals/solutions.md intel/market.md intel/trends.md compose/patterns.md".split():
    L=open(f,encoding='utf8').read().split('\n')
    for i,l in enumerate(L):
        if l.startswith('| ') and i+1<len(L):
            nxt=L[i+1]
            prev=L[i-1] if i>0 else ''
            is_sep=lambda s: bool(re.match(r'^\|[\s\-:|]+\|$',s.strip()))
            # cabecera = fila cuya SIGUIENTE linea es separador; huerfana = fila que ni es cabecera, ni va tras separador, ni tras otra fila
            if not is_sep(nxt) and not is_sep(prev) and not prev.startswith('| '):
                print(f"  ROJO   {f}:{i+1} fila sin cabecera ni separador: {l[:60]}"); bad+=1
print("  VERDE  0 filas huerfanas" if bad==0 else f"  ROJO   {bad} filas huerfanas")
open('/tmp/c12.rc','w').write(str(bad))
PY
if [ "$(cat /tmp/c12.rc)" = "0" ]; then VERDE=$((VERDE+1)); else ROJO=$((ROJO+1)); fi

echo "== C13 CELDAS PLACEHOLDER en cualquier posicion (el defecto que el encargo PROHIBE) =="
python3 -I - <<'PY'
import re
pat=re.compile(r'^\|(?:\s*(?:Nombre|Repo|Licencia|License|Name|por completar|TBD|pendiente|-{1,3}|\.\.\.)\s*\|)+$',re.I)
bad=0
for f in "agents/top.md agents/trending.md repos/foundations.md repos/trending.md verticals/solutions.md intel/market.md intel/trends.md compose/patterns.md".split():
    L=open(f,encoding='utf8').read().split('\n')
    for i,l in enumerate(L):
        s=l.strip()
        if not s.startswith('|'): continue
        if re.match(r'^\|[\s\-:|]+\|$',s): continue   # separador legitimo
        cells=[c.strip() for c in s.strip('|').split('|')]
        ph=[c for c in cells if c.lower() in ('nombre','repo','licencia','license','name','por completar','tbd','pendiente','-','--','---','...','')]
        # cabecera legitima: la linea siguiente es separador
        legit = i+1<len(L) and re.match(r'^\|[\s\-:|]+\|$',L[i+1].strip())
        if ph and not legit and len(ph)==len(cells):
            print(f"  ROJO   {f}:{i+1} fila placeholder: {s[:70]}"); bad+=1
print("  VERDE  0 filas placeholder" if bad==0 else f"  ROJO   {bad} filas placeholder")
open('/tmp/c13.rc','w').write(str(bad))
PY
if [ "$(cat /tmp/c13.rc)" = "0" ]; then VERDE=$((VERDE+1)); else ROJO=$((ROJO+1)); fi

echo "== C14 toda fila NUEVA DE ESTE PASE con repo de github DEBE traer celda de licencia =="
# ADJUDICADO: la version anterior barria el FICHERO ENTERO y marcaba 42 filas, de las que
# 0 eran de este pase. Las 42 son de pases ajenos y varias declaran la licencia de forma
# legitima pero distinta (p.ej. sleuthkit: "NO HAY FICHERO EN RAIZ -> directorio licenses/").
# El defecto era de ALCANCE, no de los datos: se cine al diff y se amplia el vocabulario.
python3 -I - <<'PY2'
import re,subprocess
d=subprocess.run(['git','diff','-U0','HEAD','--','agents/top.md','repos/foundations.md','verticals/solutions.md'],capture_output=True,text=True).stdout
rows=[l[1:] for l in d.split('\n') if l.startswith('+') and not l.startswith('+++') and 'github.com/' in l and l[1:].lstrip().startswith('|')]
LIC=re.compile(r'MIT|Apache|AGPL|GPL|LGPL|BSD|MPL|EPL|EUPL|Unlicense|CC0|CC-BY|SIN LICENCIA|NINGUNA|NOASSERTION|Dominio p|dominio p|licenses/|propietaria|VCEL',re.I)
bad=[r for r in rows if not LIC.search(r)]
print(f"  filas NUEVAS de este pase con repo: {len(rows)}")
assert 10 <= len(rows) <= 200, f"ASERCION DE TAMANO FALLIDA: {len(rows)} filas nuevas"
for r in bad: print(f"  ROJO   fila nueva con repo y sin licencia: {r.strip()[:90]}")
print("  VERDE  0 filas nuevas con repo y sin licencia" if not bad else f"  ROJO   {len(bad)}")
open('/tmp/c14.rc','w').write(str(len(bad)))
PY2
if [ "$(cat /tmp/c14.rc)" = "0" ]; then VERDE=$((VERDE+1)); else ROJO=$((ROJO+1)); fi

echo "== C15 el sobre de predicciones es BYTE-IDENTICO a la copia de fuera del repo =="
CP=/tmp/claude-0/-home-user-globant-kb/f8ea3fef-f241-563c-8cb7-574f81d9e4e1/scratchpad/sobre_p47_copia.md
if cmp -s compose/predicciones_pase47.md "$CP"; then ok "sobre intacto ($(wc -c < compose/predicciones_pase47.md) B)"; else ko "SOBRE ALTERADO"; fi

echo "== C16 los 8 ficheros nombran el pase 47 =="
for f in $FICHEROS; do grep -qE 'pase 47|Pase 47|p47|2047-G' "$f" && ok "$f cita el pase" || ko "$f NO cita el pase"; done

echo
echo "================ RESULTADO PUERTA 43: VERDE=$VERDE  ROJO=$ROJO ================"
[ "$ROJO" = 0 ] || exit 1
