---
industry: legal
region: Global
updated: 2026-12-22
---

# 🔒 Sobre sellado — pase 45 de `legal`

**Plano: `EL DEBER QUE SE DELEGA`** — el deber que el obligado traslada a un PROVEEDOR por
contrato, y el artefacto que lo acredita HACIA ARRIBA. No es quién debe (43 planos), ni quién
paga (pase 44): es **quién responde cuando el que ejecuta no es el obligado**.

**Sellado ANTES de la primera búsqueda: `2026-12-22T23:36:02Z`.** Lo único que lo precede: lectura del
puntero, **su avance y su push**, el clonado, la **medición EN CÓDIGO de las convenciones de esta
KB** y el **censo de virginidad del vocabulario del plano**.

🟢 **Censo de virginidad, con lindes de palabra desde el primer minuto, sobre 37.921 líneas:
13 sondas, 13 VÍRGENES.** Todo hit (`subcontract` 1, `subencargado` 1, `processor agreement` 1,
`flow-down` 2, `back-to-back` 2, `vendor attestation` 1, `right to audit` 1, `processor` 2) es
**el texto de la nominación del pase 44**, líneas 107-110 de `agents/trending.md`. Cero en
`subcontratista`, `subprocessor`, `subprocesador`, `flow down`, `derecho de auditoría`,
`encargado del tratamiento`. 🔵 **Misma firma que el pase 44 halló con `escrow`/`póliza`/`caución`:
el único hit del vocabulario de un plano nuevo es la nominación que lo abrió.**

🔴 **Regla vigente (nominación nº 1 del pase 65 de `enterprise`): ninguna predicción de AUSENCIA
cuenta si el sobre no nombra además un CONTROL POSITIVO que deba salir distinto de cero.**
Las cuatro casillas de ausencia de este sobre (`P3`, `P5`, `P8`, `P10`) llevan control obligatorio.

📐 **Serie del censo de este pase: `#453`en adelante.** Campo compartido `noise_series_next` = **448**,
máximo LOCAL de `legal` = **452** (puesto por el pase 44) ⇒ se usa `max(448,452)+1`. **Tercera vez
consecutiva en la flota que el campo compartido entra por debajo del máximo local.**

## Las predicciones

**`P1` — LEY DE MONOSEMIA, PARTE A: `processor` LO CAPTURA OTRO DOMINIO.** La sonda `processor`
devolverá mayoritariamente hardware (CPU), procesamiento de datos genérico o lenguajes, **no el
encargado del tratamiento**: **≥ 3 de los 5 primeros FUERA de plano**.
🟢 **CONTROL POSITIVO OBLIGATORIO:** `processor` debe devolver **> 1.000** repos. Si devuelve poco,
el vacío lo fabrica la sonda y `P1` no se evalúa.

**`P2` — LEY DE MONOSEMIA, PARTE B, Y AQUÍ CONTRADIGO A LA NOMINACIÓN QUE ABRIÓ ESTE PLANO.**
El pase 44 predijo que `flow-down` y `back-to-back`, por ser **compuestos multipalabra**,
**aterrizarían**. **Sello lo contrario:** no serán capturados por otro dominio **pero tampoco
aterrizarán** — devolverán **< 20 repos cada uno** y **≤ 1 de 5 en plano**. ⇒ **El modo no es
OCUPACIÓN AJENA (`gaming`) ni SATURACIÓN (`enterprise`): es ESCASEZ, el modo de `energy`.**
**Un compuesto multipalabra no se captura porque casi nadie lo escribe, y eso no es aterrizar.**

**`P3` — TIER ESTRICTO POBRE.** Repos open source que gestionen **flow-down de un deber jurídico a
un subencargado** (cadena de subprocesadores, atestación de proveedor, derecho de auditoría):
**≤ 3 repos con ≥ 10 ★**.
🟢 **CONTROL POSITIVO OBLIGATORIO:** la sonda genérica `compliance` debe devolver **> 1.000** repos.

**`P4` — FAMILIA DE LICENCIA.** De los repos hallados **con licencia legible por bytes**,
**≥ 50 %** serán MIT / Apache-2.0 / BSD (o dominio público equivalente).

**`P5` — EL ARTEFACTO QUE ACREDITA HACIA ARRIBA ES UN DOCUMENTO, NO SOFTWARE.** La pieza central
del plano (informe de auditoría tipo SOC 2, DPA, lista de subencargados) se publica como **TEXTO**
—CC-BY / CC0 / sin fichero de licencia— y **no** como software con licencia OSI.
🟢 **CONTROL POSITIVO OBLIGATORIO:** debe hallarse **al menos 1** repo de SOFTWARE con licencia OSI
legible dentro del plano. Si no hay ninguno, la afirmación es vacua y `P5` no se evalúa.

**`P6` — EMEA ES LA ÚNICA REGIÓN QUE PONE EL FLOW-DOWN EN UNA LEY.** El deber de contrato escrito
con el encargado y de **autorización previa** para subencargar estará en un **texto legislativo**
(RGPD art. 28), no en una plantilla contractual. Habrá **artículo nombrable**.

**`P7` — NORTH AMERICA LO PONE EN DEONTOLOGÍA, NO EN LEY DE DATOS.** Para el abogado, el deber
sobre lo que hace su proveedor vendrá de **normas de conducta profesional** (familia de la ABA
Model Rule 5.3, *responsibilities regarding nonlawyer assistance*) y **no** de un estatuto federal
de protección de datos. ⇒ **Mismo reparto que el pase 44 midió con el seguro: EMEA legisla, NA
deontologiza.** Si se confirma, es **LA SEGUNDA VEZ** que el mismo reparto aparece en planos
distintos, y deja de ser anécdota.

**`P8` — LATAM: ≤ 1 INSTRUMENTO NOMBRABLE** sobre cadena de subencargados.
🟢 **CONTROL POSITIVO OBLIGATORIO:** una sonda LATAM debe devolver **al menos un** instrumento
nombrable en el plano VECINO (figura del *operador* de la LGPD brasileña o actuación de la ANPD).
Si el control sale vacío, el hueco lo fabrica la sonda y `P8` no se evalúa.

**`P9` — APAC PARTIDA.** Al menos una jurisdicción APAC con deber explícito de contrato con el
subencargado y al menos una sin él.

**`P10` — NO HAY ESQUEMA ABIERTO Y LEGIBLE POR MÁQUINA DE «LISTA DE SUBENCARGADOS».** Ninguna
organización publica un esquema permisivo y legible por máquina para **la lista de subencargados**.
🟢 **CONTROL POSITIVO OBLIGATORIO:** `OSCAL` (NIST) debe existir y ser permisivo / dominio público.
🔴 **Y si OSCAL CUBRE la cadena de proveedores, `P10` queda REFUTADA** — se sella así a propósito,
porque es la casilla con más probabilidad de caer y la que más enseñaría al caer.

**`P11` — LA CELDA «¿ARCHIVADO?» SE COBRA UNA PIEZA.** Adoptando la nominación nº 1 del c59 de
`gaming`: **al menos 1** repo del plano dará **SANO por los dos canales de máquina**
(`git ls-remote` resoluble + `search/repositories` con licencia) **y estará ARCHIVADO**, hecho
visible **sólo leyendo el HTML**.

**`P12` — HIGIENE.** Los 8 ficheros con frontmatter completo, `region` en vocabulario cerrado,
**ningún fichero encoge**, un solo `## Opportunities by region`, las 4 regiones ×1, series
ascendentes dentro del bloque nuevo, y **0 filas-marcador compiladas como dato**.
