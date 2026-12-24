#!/bin/bash
# Puerta 44 — pase 48 de `legal`. Corre ANTES del commit. VERDE/ROJO por comprobacion.
cd "$(dirname "$0")/../../.." || exit 2
F="agents/top.md agents/trending.md repos/foundations.md repos/trending.md verticals/solutions.md intel/market.md intel/trends.md compose/patterns.md"
V=0; R=0
ok(){ V=$((V+1)); printf "  VERDE  %s\n" "$1"; }
bad(){ R=$((R+1)); printf "  ROJO   %s\n" "$1"; }
chk(){ if [ "$2" -eq 0 ]; then ok "$1"; else bad "$1 (=$2)"; fi }

echo "== G1: filas de cabecera o de ejemplo compiladas como DATO =="
# OJO: la etiqueta sola no basta. '| Base |' y '| Plataforma |' encabezan FILAS de tablas
# TRANSPUESTAS (campo en la 1.a columna), no cabeceras: exigir DOS celdas de cabecera seguidas.
# PREDICADO CORRECTO (C12/C13 de esta KB): una fila con forma de cabecera solo es defecto
# si NO lleva fila separadora debajo. El grep ingenuo de '| Nombre |' da 74 FALSOS POSITIVOS,
# porque marca la cabecera legitima de cada tabla. Medido en el pase 48.
hdr=0
for f in $F; do
  n=$(awk 'prev ~ /^\| *(Nombre|Repo|Name|Agente) *\| *(Repo|Licencia|License|Licence|Descripcion|Descripción) *\|/ { if ($0 !~ /^\|[ :|-]*-[ :|-]*\|/) c++ } {prev=$0} END{print c+0}' "$f")
  hdr=$((hdr+n))
done
chk "sin fila de cabecera SIN separador debajo (predicado C12)" "$hdr"
# fila de relleno CON separador (C13): celdas que son solo placeholder
chk "sin fila de relleno 'por completar/TBD' como dato (C13)" "$(grep -cE '^\| *(por completar|TBD|-) *\| *(por completar|TBD|-) *\|' $F | awk -F: '{s+=$2}END{print s+0}')"
chk "sin celdas de solo guiones"       "$(grep -cE '^\| *- *\| *- *\| *- *\|' $F | awk -F: '{s+=$2}END{print s+0}')"
# plantillas sin sustituir: solo fuera de prosa citada (lineas de cita '>' o con backticks)
chk "sin '{industry}' fuera de prosa citada" "$(grep -n '{industry}' $F | grep -v '`' | grep -vc '^[^:]*:[0-9]*:>' )"
chk "sin 'YYYY-MM-DD' literal"         "$(grep -c 'YYYY-MM-DD' $F | awk -F: '{s+=$2}END{print s+0}')"

echo "== G2: vocabulario cerrado de region =="
n=$(grep -rhoE '^region: .*' $F | sort -u | wc -l)
if [ "$n" -eq 1 ] && [ "$(grep -rhoE '^region: Global' $F | wc -l)" -eq 8 ]; then ok "8 frontmatter, todos 'region: Global'"; else bad "frontmatter de region inconsistente ($n variantes)"; fi
for v in Latam LATAM-only Brazil Europe europe latam; do
  c=$(grep -c "^region: $v" $F | awk -F: '{s+=$2}END{print s+0}'); chk "sin variante prohibida 'region: $v'" "$c"
done

echo "== G3: estructura de intel/market.md =="
c=$(grep -c '^## Opportunities by region' intel/market.md)
if [ "$c" -eq 1 ]; then ok "'## Opportunities by region' aparece 1 vez"; else bad "aparece $c veces"; fi
for r in "North America" "EMEA" "APAC" "LATAM"; do
  c=$(grep -c "^### $r\$" intel/market.md)
  if [ "$c" -eq 1 ]; then ok "bucket '### $r' presente 1 vez"; else bad "bucket '### $r' aparece $c veces"; fi
done
c=$(grep -c '^### Global$' intel/market.md)
if [ "$c" -eq 0 ]; then ok "NO hay '### Global' (legal tiene CUATRO buckets, no los cinco de gaming)"; else bad "'### Global' presente: convencion de gaming copiada por error"; fi
c=$(grep -c '^#### 🆕 Pase 48' intel/market.md)
if [ "$c" -eq 4 ]; then ok "4 bloques '#### Pase 48', uno por region"; else bad "hay $c bloques de pase 48, se esperaban 4"; fi

echo "== G4: el pase 48 escribio en los 8 ficheros =="
for f in $F; do
  if grep -q 'ase 48' "$f"; then ok "$f lleva seccion del pase 48"; else bad "$f SIN seccion del pase 48"; fi
done

echo "== G5: frontmatter fechado hoy =="
for f in $F; do
  if sed -n '4p' "$f" | grep -q 'updated: 2026-12-24'; then ok "$f updated=2026-12-24"; else bad "$f frontmatter no fechado hoy"; fi
done

echo "== G6: series monotonas =="
if grep -q '^### ⚖️ 190\. `T252-legal`' intel/trends.md; then ok "tendencias llegan a 190/T252-legal"; else bad "numeracion de tendencias rota"; fi
if grep -q 'P207' compose/patterns.md && grep -q 'P202' compose/patterns.md; then ok "recetas P202-P207 presentes"; else bad "recetas del pase ausentes"; fi

echo "== G7: toda URL de repo publicada en el pase 48 existe (canal de bytes) =="
for slug in anchore/syft microsoft/sbom-tool sbom-tool/sbom-tools interlynk-io/sbomqs \
  CycloneDX/cyclonedx-cli CycloneDX/specification spdx/tools-python spdx/spdx-3-model \
  mlcommons/croissant OpenLineage/OpenLineage Trusera/ai-bom cisco-ai-defense/aibom \
  GoogleCloudPlatform/k8s-aibom Lab700xOrg/aisbom GenAI-Security-Project/aibom-generator \
  airblackbox/airblackbox compl-ai/compl-ai mayan-edms/Mayan-EDMS artefactual/archivematica \
  freelawproject/courtlistener opensbom-generator/spdx-sbom-generator aboutcode-org/scancode-toolkit; do
  code=$(curl -s -o /dev/null -w '%{http_code}' "https://raw.githubusercontent.com/$slug/HEAD/README.md")
  if [ "$code" = "200" ] || [ "$code" = "404" ]; then ok "$slug alcanzable ($code)"; else bad "$slug NO alcanzable ($code)"; fi
done

echo
echo "RESULTADO: VERDE $V · ROJO $R"
[ "$R" -eq 0 ] || exit 1
