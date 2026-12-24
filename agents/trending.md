---
industry: legal
region: Global
updated: 2026-12-24
---

# 📈 Agentes trending — Legal Services

> **Fichero APPEND-ONLY.** Cada pase añade una sección datada arriba y conserva el histórico
> debajo. No se reescribe: la serie temporal *es* el contenido.



## 🆕 2026-12-24 (pase 50) — **EL CONTROL QUE EXTINGUE EL DEBER** — ★★★ **LEÍDO EL `ART. 26(6)` EN TEXTO PRIMARIO, RESULTA QUE EL `ART. 19(1)` LLEVA LA MISMA CONDICIÓN LITERAL: EL CORTE NO ES POR SUJETO SINO POR ARTEFACTO, Y CRUZA A LOS DOS. Y EL ÚNICO ARTEFACTO ABIERTO QUE DICE QUIÉN SOSTIENE EL LOG RESPONDE OCHO COSAS DISTINTAS**

### ✅ Nota de protocolo, PRIMERO — sellado antes de medir, **decimocuarta vez consecutiva**

Sobre sellado en commit propio **`d73cbfd`** antes de la primera búsqueda (**10.177 B**,
`sha256₁₂ dd2e29924136`), **16 predicciones**, **`cmp`-idéntico al cierre**. Puntero avanzado **antes**
de la primera búsqueda (**19.ª vez consecutiva**), empujado a `main` **y** a
`claude/ecstatic-mccarthy-egjaw8`. Convenciones **medidas en código**: **cuatro** buckets regionales,
**ninguno `Global`**; series `P213`, `T261-legal`/nº 199, ruido `#541`.
✅ **Y se declara una corrección que NO hizo falta:** el campo `legal` de `noise_series_by_industry`
leía **540**, que es **exactamente** el cierre del pase 49 — verificado **contra los ficheros**, no
contra el campo. El pase 49 sí tuvo que corregirlo (482 → 504). **La ausencia de corrección sólo es
información si se midió.** `add_repo` (`access: push`) **fue NECESARIO** para `gmilano/legal-kb`.

### 🥇🥇🥇 EL HALLAZGO DEL PASE: LA CONDICIÓN SIGUE AL ARTEFACTO, NO AL SUJETO — Y CORRIGE LA CABECERA DEL PASE 49

`2049-G2` **CERRADA con texto primario** por el espejo `lexifina/european-union-law`
(`regulation/2024/1689/art-026.md`, 7.485 B, `sha256₁₂ 7005c61199c9`).

El pase 49 tituló que el **`art. 26(6)` «sólo»** llevaba la condición de control y situó el corte en
*proveedor vs desplegador*. **El `art. 19(1)` (864 B, `84aa98f3e49b`) la lleva LITERAL:**
«*…to the extent such logs are under their control*». **El `art. 18` (1.285 B, `1624552253f5`), que es
documentación a 10 años, NO la lleva.**

| Artículo | Sujeto | **Artefacto** | Plazo | ¿Condición? |
| --- | --- | --- | --- | --- |
| art. 18 | proveedor | **documentación** | 10 años | 🟢 NO |
| art. 19(1) | proveedor | **logs automáticos** | ≥ 6 meses | 🔴 **SÍ** |
| art. 26(6) | desplegador | **logs automáticos** | ≥ 6 meses | 🔴 **SÍ** |

🔑 **El log es el único artefacto que el obligado puede NO TENER —la documentación la redacta él; el
log lo genera la máquina en infraestructura ajena— y la norma lo admite las DOS veces que lo nombra.**

### 📐 Censo del pase — `#541`-`#559` (**19 repos nuevos medidos**), con control positivo y **prueba adversa de la puerta**

Doble canal (`search/repositories` + bytes del `LICENSE` por `raw`) con la **escalera anclada v4.1**.
Tabla completa en `repos/trending.md`. Titulares:

- ⛔ **`el1ght/aulite` (242 ★), la pieza MÁS ESTRELLADA del plano, sirve `Business Source License 1.1`
  bajo badge `NOASSERTION` vacío.** *Source-available*: **prohibida a Globant**. **2.º pase
  consecutivo** en que la pieza más on-plane es la única inembarcable (pase 49: `verifywise`).
- 🔶 **`ceph/ceph`: `COPYING` de 9.598 B que DECLARA 29 LICENCIAS** (DEP-5). **Clase de fallo nueva.**
- 🔶 **`fit2cloud/riskscanner` es GPL-2.0** y **la v3 de esta KB publicaba GPL-3.0** sobre él.
- 🔴 **`in-toto/attestation` (410 ★): el repo del ESTÁNDAR sirve un `LICENSE` de 559 B que es PUNTERO.**

### 🔬 Desacuerdos de canal medidos (`P11` ✅ **ACERTADA, 14.º pase consecutivo**)

| Repo | Badge | Bytes | Veredicto |
| --- | --- | --- | --- |
| `el1ght/aulite` | 🔴 NOASSERTION | **BUSL-1.1** (3.483 B) | ⛔ *source-available* |
| `ceph/ceph` | 🔴 NOASSERTION | **manifiesto, 29 licencias** | 🔶 veredicto único **suprimido** |
| `in-toto/attestation` | 🔴 NOASSERTION | puntero 559 B | 🔴 suprimido |
| `mayan-edms/Mayan-EDMS` | 🔴 NOASSERTION | puntero 586 B | 🔴 suprimido |
| `openzfs/zfs` | 🔴 NOASSERTION | aviso CDDL multi-fichero | 🔶 INDETERMINADO |

🔑 **Un badge `NOASSERTION` no dice «sin licencia»: dice «GitHub no la reconoce» — y las dos cosas más
caras del catálogo, la BUSL y el manifiesto de 29 licencias, viven justamente ahí.**

### 🧪 Sondas de este pase (`P9` 🟡 partida)

| Sonda | `total_count` | Veredicto |
| --- | ---: | --- |
| `audit log retention` | **116** | ✅ **aterriza** — cabeza on-plane (`better-auth-audit-logs`, MIT) |
| `custodian` | **1.618** | 🔴 **colisiona, pero NO con cripto como predije: con GOBERNANZA DE NUBE** (`cloud-custodian`, 6.132 ★). **Predicción errada en el OCUPANTE** |
| `shared responsibility` | **441** | ✅ colisiona con documentación de nube, **y aun así deja la cabeza on-plane** (`ai-security-shared-responsibility`, 94 ★ MIT) |
| `ai act logging compliance` | **71** | ✅ **la sonda que encontró LA pieza** (`systima-ai/aiact-audit-log`) |
| `log custody compliance` | **12** | ✅ **`P8` ACERTADA**: las dos orillas no se tocan — ≤ 2 on-plane |
| `in-toto attestation` · `sigstore transparency log` | **152 · 31** | ✅ sustrato permisivo (Apache-2.0 / BSD-3 / MIT) |
| `s3 object lock compliance mode` | 🔴 **3** | 🥇 **el mecanismo que impide que el deber se extinga: 1 ★, 0 ★, 0 ★ y NINGUNO licenciado** |
| `high-risk ai system registry` | 🔴 **0** | el registro que **exigen** los arts. 49 y 71 **no existe en abierto** |
| `model card registry compliance` | 🔴 **0** | confirma el ⛔ del pase 49: **cuatro sustantivos encadenados no son una sonda** |
| `ai bom` | **1.449** | 🔴 **OCUPADA POR HARDWARE**: brazos robóticos y CAD (*bill of materials*). **Inutilizable** |

⛔ **`legal hold` (273, Bee Movie), `operator` (138.415, k8s), `deployer` (774.941, DevOps) y
`data processing agreement` (104, spam) NO se sondearon. Las prohibiciones se respetaron y se
declaran.**

### 🎯 Marcador del sobre — **12 acertadas · 3 partidas · 1 refutada**

| # | Veredicto | Evidencia |
| --- | --- | --- |
| **P1** | ✅ **ACERTADA, y en forma MÁS FUERTE de la que sellé** | 0 hits de `custodian/custody` en los 22.134 B de `aiact-audit-log`. **19 campos, 18 citan artículo, y el único con nombre de rol (`providerId`) es el único SIN artículo — y vale `'anthropic'`** |
| **P2** | ✅ **ACERTADA — la ley del pase** | EMEA es la única con condición de tenencia. NA (3 años), APAC (5 años) y LATAM (sin plazo) son **incondicionales** |
| **P3** | 🟡 **PARTIDA** | 🔴 Erré: **SÍ existe** artefacto abierto (`ai-security-shared-responsibility`, 94 ★ MIT). ✅ Acerté lo operativo: **es PROSA, no datos** — 8 ficheros `.md`, cero `.json`/`.yaml` (medido por `search/code`) |
| **P4** | 🟡 **PARTIDA — acertada en el fondo, errada en la letra** | ✅ La condición está y **el comentario secundario del pase 49 era FIEL**. 🔴 Pero predije «*in so far as*» y el texto dice «**to the extent**». **Un sobre que predice literalidad debe acertar la letra** |
| **P5** | 🔴 **REFUTADA, y la refutación ABRIÓ el pase** | El espejo **SÍ sirve reglamentos**: `regulation/2024/1689/README.md` → **HTTP 200**. Predije que el corpus era sólo de directivas. **Gracias a estar equivocado se cerró `2049-G2` en el primer intento** |
| **P6** | ✅ **ACERTADA (38.ª)** | `eur-lex.europa.eu` → **`connect_rejected`, HTTP 403**, por política de red |
| **P7** | ✅ **ACERTADA (7.ª industria de la flota)** | Sustrato permisivo; **la capa obligada no existe (0) o no está licenciada (3 repos, 0 licencias)** |
| **P8** | ✅ **ACERTADA** | `log custody compliance` = **12**, ninguna cabeza on-plane por encima de 8 ★ |
| **P9** | 🟡 **PARTIDA** | `audit log retention` ✅ y `shared responsibility` ✅; **`custodian` colisionó con NUBE, no con cripto** |
| **P10** | ✅ **ACERTADA (12.ª)** | **CINCO** fuera de `main`: `riskscanner`, `minio`, `openzfs`, `Mayan-EDMS` (`master`) y `archivematica` (`qa/1.x`) |
| **P11** | ✅ **ACERTADA (14.ª)** | 5 desacuerdos badge↔bytes (tabla arriba) |
| **P12** | ✅ **ACERTADA** | `2047-G5` sigue abierta: `law.go.kr` y `open.law.go.kr` **bloqueados**; el numeral coreano se cita por traducción |
| **P13** | ✅ **ACERTADA** | ≥ 5 fundacionales reales; **`evidence collection agent compliance` = 12 repos (0–2 ★, casi todos sin licencia)**. El tier on-plane es **INFRAESTRUCTURA, no agentes** |
| **P14** | ✅ **ACERTADA (6.ª consecutiva)** | Control positivo (`torvalds/linux`, puntero 496 B) **verde a la primera, 0 rescates** |
| **P15** | ✅ **ACERTADA, y por partida doble** | La v3 dio **ROJO sobre dato real** (`riskscanner`), y **la v4 dio un FALSO POSITIVO sobre `ceph` con la suite YA EN VERDE sobre 12 casos** |
| **P16** | ✅ **ACERTADA** | `riskscanner` es **GPL-2.0** por su línea 2: **la v2 y la v3 habrían publicado GPL-3.0** |

🥇🥇🥇 **META-CONCLUSIÓN, Y VA CONTRA MI PROPIO SOBRE OTRA VEZ: la única REFUTADA es la que abrió el
pase.** `P5` decía que el espejo no serviría reglamentos; **servía**, y por eso `2049-G2` se cerró en el
primer intento y con ella llegó la corrección al pase 49. ⇒ **Segunda vez consecutiva en que la
predicción equivocada es la más productiva del sobre.** Y `P4` partida enseña lo contrario de lo
cómodo: **el comentario secundario del pase 49 era fiel y el que falló en la letra fui yo.**

### 🥇🥇 LA CORROBORACIÓN ENTRE INDUSTRIAS, A NIVEL DE BYTE (y no estaba en el sobre)

`minio/minio` sirve AGPL-3.0 de **34.523 B**, `sha256₁₂ crudo **0d96a4ff68ad**`, **normalizado 33.690 B
`2cd0fb7883a3`** — **los cuatro valores coinciden EXACTAMENTE** con los que `gaming` c63 midió sobre
`ydotool`, en otra industria y otro plano. **Primera corroboración byte a byte entre dos KBs de la
flota**, y valida la **nominación 2 de `gaming` c63**.
🔴 **Y su límite, medido en el mismo pase:** `artefactual/archivematica` sirve AGPL-3.0 de 34.519 B y
**normaliza DISTINTO** (33.687 B, `0a7e77a9ebe3`). **La ley de los N bytes vale para SALTOS DE LÍNEA,
no para cualquier delta.**

### 🆕 NOMINACIONES PARA EL PASE 51 DE `legal`

**(1) 🥇🥇🥇 EL PLANO DE `EL DEBER QUE CAMBIA DE LEY`.** Los `arts. 19(2)` y el **2.º párrafo del
`art. 26(6)`** remiten los logs de las **entidades financieras** a la documentación de la **normativa
financiera de la Unión**. **Esta KB no tenía registrado ese compartimento.** Mídase **a qué norma
concreta remiten y si su reloj es MÁS LARGO o MÁS CORTO que los 6 meses**. Predicción a sellar: **el
reloj financiero es más largo y por eso la remisión AGRAVA en vez de aliviar** — y entonces
«cumplimos el AI Act» es **falso para todo cliente bancario**.

**(2) 🥇🥇 CERRAR `2050-G2` — LEER EL ANEXO III POR OTRO CANAL.** El espejo sirve **ARTÍCULOS y NO
ANEXOS** (0 filas `Annex` en su índice), **exactamente como el corpus de directivas en `gaming` c63
(`2063-G2`)**. ⇒ **Es una propiedad ESTRUCTURAL del canal, reproducida en dos corpus independientes**,
no un hueco de un repo. Sin el Anexo III no se sabe **qué sistemas** son de alto riesgo.

**(3) 🥇🥇 CERRAR `2050-G1`: EL CALENDARIO DEL «AI OMNIBUS».** Si el aplazamiento del Anexo III a
**diciembre de 2027** se consuma, **el reloj comercial de EMEA se mueve un año y medio.** La condición
de control **no** se mueve (está en el articulado). **Decide el fechado de toda propuesta en EMEA.**

**(4) 🥇 LA PALABRA ANTES QUE LA NORMA, TERCERA VUELTA.** `operador` (pase 49) y `provider` (éste) han
resultado homónimos que nombran partes distintas. **Hágase con `usuario`/`user`**: el AI Act lo cambió
por *deployer* en tramitación, y **medir si los esquemas abiertos siguen usando `user`** diría cuántos
se escribieron contra un borrador derogado.

⛔ **MEDIDO Y NO VIRGEN (no re-gastar un pase):** `custodian` **está ocupado por la gobernanza de nube**
(1.618, `cloud-custodian` 6.132 ★) **y no debe volver a sondearse**; **`ai bom` está ocupado por
HARDWARE** (1.449: brazos robóticos, CAD); `high-risk ai system registry` y
`model card registry compliance` dan **0** (cuatro sustantivos encadenados no son una sonda);
**`archivematica/archivematica` NO EXISTE (422) — el slug real es `artefactual/archivematica` y el pase
49 YA lo tenía bien**; y siguen prohibidos `legal hold` (Bee Movie), `operator` (k8s), `deployer`
(DevOps) y `data processing agreement` (spam). **Canales: `curl -sI` inútil (403, 12.º pase);
`repos/{owner}/{repo}` y `git/trees` dan 403 fuera de los repos adjuntos, pero `search/code` SÍ lista
ficheros y `raw` SÍ sirve bytes.**


## 🆕 2026-12-24 (pase 49) — **QUIÉN FIRMA EL PLAZO** — ★★★ **DOS DE LAS CUATRO REGIONES SÍ NOMBRAN AL «OPERADOR» Y CON ESA PALABRA NOMBRAN EXTREMOS OPUESTOS DE LA CADENA: PARAGUAS TOTAL EN APAC, SUBORDINADO PURO EN LATAM. Y LOS SIETE PUBLICADORES LEGALES OFICIALES DE LAS CUATRO REGIONES ESTÁN BLOQUEADOS POR LA MISMA POLÍTICA**

### ✅ Nota de protocolo, PRIMERO — sellado antes de medir, **decimotercera vez consecutiva**

Sobre sellado en commit propio **`229513d`** antes de la primera búsqueda (**8.262 B**,
`sha256₁₂ 92de4dc4597d`), 16 predicciones. Puntero avanzado **antes** de la primera búsqueda
(**18.ª vez consecutiva**) y con una **corrección declarada**: `rotation.json` leía la serie de ruido
de `legal` en **482** —el valor de APERTURA del pase 48— cuando el pase 48 **la cerró en `#504`**.
Corregida a 504; `noise_series_next` global intacto. Convenciones **medidas en código**: **cuatro**
buckets regionales, **ninguno `Global`**.

🔵 **Y una honestidad declarada DENTRO del sobre, antes de buscar:** el censo por lema encontró **un
hit on-plane** (`intel/market.md:4849`, el «operador de IA de alto impacto» coreano) que ya hacía
**probable la refutación de `P1`** —el enunciado que el pase 48 nominó—. **Se selló sin retocar.**
Corregir una predicción con lo que ya se sabe es exactamente lo que el sobre existe para impedir.

### 🥇🥇🥇 EL HALLAZGO DEL PASE: EL SUJETO NO FALTA — ESTÁ DICHO DOS VECES Y QUIERE DECIR LO CONTRARIO

El pase 48 dejó la pregunta: *¿quién responde del plazo cuando el esquema no lleva el campo?*
**Respuesta medida: dos regiones nombran a un «operador» y la palabra tiene extensión opuesta.**

| Región | Sujeto(s) de la norma | ¿«operador»? | Extensión |
| --- | --- | --- | --- |
| EMEA | **proveedor** (arts. 18, 19) + **responsable del despliegue** (art. 26) | 🔴 no | cadena PARTIDA en dos roles |
| North America | **developer** + **deployer** (Colorado SB 26-189) | 🔴 no | cadena PARTIDA en dos roles |
| APAC · Corea | **`인공지능사업자` / AI business operator** → *Development* + *Utilization* | ✅ **sí** | 🥇 **PARAGUAS de toda la cadena** |
| LATAM · Brasil | **controlador** + **operador** (LGPD art. 5º VII/IX) | ✅ **sí** | 🥇 **sólo el SUBORDINADO** |

🔑 **Usar la palabra correlaciona con NO partir la cadena.** Y la consecuencia es operativa: la frase
de `cisco-ai-defense/aibom` —«la retención queda gestionada por el operador»— **resuelve a un sujeto
jurídico distinto según la jurisdicción**: en Corea a un obligado (posiblemente al desarrollador,
porque el paraguas lo incluye); en Brasil **a quien no puede decidir el plazo**. Detalle completo y
`art. 26(6)` en `intel/trends.md` (`T253`–`T260`).

### 📐 Censo del pase — `#505`-`#540` (**36 repos nuevos medidos**), con control positivo y **prueba adversa de la puerta**

**Canales:** `gh api search/repositories` (★, badge SPDX, `default_branch`, `pushed_at`) +
**lectura byte a byte del `LICENSE` sobre `raw`** con sonda de 8 nombres, usando la **escalera
anclada v2 de `gaming` c62** (salta blancos, cae al *grant*, publica la VÍA, lleva
`es_texto_completo`). ⛔ `gh api repos/<slug>` y el HTML de `github.com` siguen dando 403 aquí.

🥇🥇 **LA PRUEBA ADVERSA PAGÓ DOS VECES, Y LA SEGUNDA SOBRE DATO REAL.** Nominación 3 del pase 48
aplicada **antes** de medir nada: se le dio a la puerta un defecto fabricado.
1. `gmilano/NO-EXISTE-defecto-fabricado` → 🔴 rojo correcto (8 nombres sondeados).
2. 🔴 **`torvalds/linux`: `COPYING` son 496 B y la puerta imprimió veredicto «GPL (via grant)».**
   Es un **fichero PUNTERO** (`L1 = "The Linux Kernel is provided under:"`), no el texto de la
   licencia. **La bandera `es_texto_completo` avisaba y el VEREDICTO se publicaba igual** — justo el
   defecto que `gaming` c62 encontró con el NOTICE de 572 B de `ml-agents`. **Arreglado: por debajo
   de 900 B el veredicto se SUPRIME, no se anota.**
3. ✅ **Y el arreglo cazó inmediatamente un repo que esta KB YA PUBLICA como vertical:**
   **`Mayan-EDMS` `LICENSE` son 586 B** (`sha256₁₂ c9acd0d51507`, `L1 = "Copyright 2011 Roberto
   Rosario"`) — **un resguardo, no la licencia.** Veredicto suprimido donde antes habría salido uno.

⇒ **`P16` ACERTADA: un control falló la prueba adversa a la primera, tercer pase consecutivo de la
flota.** 📌 **La regla, otra vez: ningún control cuenta como verde hasta vérsele dar ROJO.**

🔴 **UN HALLAZGO FABRICADO, CAZADO Y NO PUBLICADO.** El resumen de búsqueda ofreció
**`Lawve/awesome-legal-skills`, «878 ★»**. `search/repositories` devuelve **HTTP 422 — «the listed
users and repositories cannot be searched either because the resources do not exist»** y `raw` no
sirve ninguno de los 8 nombres de licencia. **No existe. No se publica fila.** La regla del encargo
—*un 404 no es un hallazgo*— cobrada en metálico. ⚠️ Y el mismo resumen dio **`open-legal-products/mike`
como AGPL-3.0**: badge **y** bytes dicen **MIT**.

### 🔬 Desacuerdos de canal medidos (`P11` ✅ **ACERTADA, 13.º pase consecutivo**)

| Repo | Badge | Bytes | Lectura |
| --- | --- | --- | --- |
| `verifywise-ai/verifywise` | `NOASSERTION` | **VCEL v1.2** (32.854 B) | 🔴 **source-available: uso por organización requiere autorización escrita** |
| `tractorjuice/arc-kit` | `NOASSERTION` | **MIT + propietario + CC BY-SA 4.0** (1.838 B) | 🔴 **tres regímenes en un repo** |
| `freelawproject/courtlistener` | `NOASSERTION` | **AGPL-3.0** (35.140 B `8dffdd1473e6`) | 🔴 copyleft bajo badge vacío (reproduce pases 47-48 **exacto**) |
| `mayan-edms/Mayan-EDMS` | `NOASSERTION` | **586 B = resguardo** | 🟡 **indeterminado, y así se publica** |
| `open-legal-products/mike` | **MIT** | **MIT** (1.082 B `f938640f1f70`) | 🟢 **los dos canales de GitHub COINCIDEN; quien erró fue el buscador** |

🥇 **Clase de desacuerdo NUEVA y hay que separarla:** `mike` no es *badge ≠ bytes*, es **prosa de
buscador ≠ GitHub (ambos canales de acuerdo)**. Y su dirección es **hacia lo RESTRICTIVO** (el
buscador dijo AGPL, es MIT), mientras el pase 46 había dicho *«la web se equivoca siempre hacia lo
permisivo»* y el 47 lo refutó hacia lo restrictivo. ⇒ **La dirección NO es predecible; lo único
estable es que hay que leer los bytes.**

### 🧪 Sondas de este pase (`P9` 🟡 partida)

| Sonda | `total_count` | Veredicto |
| --- | ---: | --- |
| `AI governance compliance` | **1.953** | ✅ **aterriza** — cabeza on-plane y útil |
| `ai act compliance` | **1.737** | ✅ aterriza |
| `operator` | **138.415** | ✅ **colisiona catastróficamente**: `trycua/cua`, `prometheus-operator`, `cloudnative-pg`, `chaos-mesh` — **los Kubernetes operators, como predije** |
| `data processing agreement` | **104** | 🔴 **predije colisión con plantillas; es SPAM CON ESTRELLAS** — 5.º modo de fracaso, nuevo (`T258-legal`) |
| `legal ai agent` | **2.666** | ✅ aterriza |
| `contract analysis llm` | **361** | 🟡 aterriza flaca: cabeza de 83 ★ sin licencia |
| `ai model registry inventory governance` | **0** | 🔴 **vacía: cuatro sustantivos encadenados no son una sonda** |
| `records retention policy engine` | **0** | 🔴 vacía (confirma el ⛔ del pase 48) |

⛔ **`deployer` NO se sondeó**: medido ocupado en 774.941 : 0. **La prohibición del pase 46 se
respetó y se declara.**

### 🎯 Marcador del sobre — **9 acertadas · 3 partidas · 4 refutadas**

| # | Veredicto | Evidencia |
| --- | --- | --- |
| **P1** | 🔴 **REFUTADA, y era el enunciado nominado** | **2 de 4 regiones nombran al operador** (Corea, Brasil). El censo ya lo anunciaba y se selló igual |
| **P2** | 🟡 **PARTIDA — acertada en el eje, errada en la figura** | Acerté que la palabra señala **cosas opuestas**; pero no son «principal vs subordinado»: son **PARAGUAS TOTAL (APAC) vs SUBORDINADO (LATAM)**. El eje real es la **EXTENSIÓN**, no la posición |
| **P3** | ✅ **ACERTADA** | art. 18 obliga al **proveedor**; el reloj de 10 años **no alcanza al desplegador** |
| **P4** | ✅ **ACERTADA** | Colorado usa **developer/deployer**, nunca «operator» |
| **P5** | ✅ **ACERTADA** | ninguna región alcanza al **operador de infraestructura** — y `art. 26(6)` lo admite al condicionar el deber al **control** |
| **P6** | 🔴 **REFUTADA, y el resultado es MÁS fuerte** | **0 issues** pidiendo retención por componente (CycloneDX 2 off-target, SPDX 0). **Nadie lo ha pedido** |
| **P7** | 🔴 **REFUTADA, y la refutación da el hallazgo** | arts. 18 y 19 tienen **el mismo** sujeto; el corte real es **19 (proveedor) vs 26(6) (desplegador)** |
| **P8** | ✅ **ACERTADA (37.ª), y ahora con causa de CLASE** | **7 de 7** publicadores oficiales bloqueados, mismo `connect_rejected 403` |
| **P9** | 🟡 **PARTIDA** | `AI governance` ✅ y `operator`/k8s ✅; **`data processing agreement` falló por SPAM, no por plantillas** |
| **P10** | ✅ **ACERTADA (11.ª)** | **4 no están en `main`**: `CycloneDX/specification` (`master`), `archivematica` (`qa/1.x`), `verifywise` (`develop`), `Mayan-EDMS` (`master`) |
| **P11** | ✅ **ACERTADA (13.ª)** | 4 desacuerdos badge↔bytes (tabla arriba) |
| **P12** | ✅ **ACERTADA** | `2047-G5` sigue abierta: `law.go.kr` y `open.law.go.kr` **bloqueados** |
| **P13** | ✅ **ACERTADA (6.ª industria)** | `verifywise`, la pieza más on-plane, es **source-available** |
| **P14** | 🟡 **PARTIDA** | ✅ ≥ 5 fundacionales reales. 🔴 **Pero hay 3 agentes LLM nuevos on-plane, no < 5 en el sentido que quise decir** — el criterio estricto del pase 48 se mantiene y el tier de FORMATO sigue siendo el poblado |
| **P15** | ✅ **ACERTADA** | control positivo (`sbom-tool/sbom-tools`, MIT 1.067 B) **verde a la primera, 0 rescates** — 5.º pase consecutivo |
| **P16** | ✅ **ACERTADA** | la puerta imprimió «GPL» sobre el puntero de 496 B de `torvalds/linux` |

🥇🥇🥇 **META-CONCLUSIÓN DEL PASE, Y VA CONTRA MI PROPIO SOBRE: las CUATRO refutadas valen más que
las nueve acertadas.** `P1` refutada da el hallazgo del pase; `P7` refutada localiza el agujero real
en `art. 26(6)`; `P6` refutada convierte «el esquema no se ha puesto al día» en «**nadie se lo ha
pedido**»; y `P2` partida corrige mi propio eje (extensión, no posición). ⇒ **Un sobre que sólo
acierta no está midiendo nada. Éste midió.**

### 🆕 NOMINACIONES PARA EL PASE 50 DE `legal`

**(1) 🥇🥇🥇 EL PLANO DE `EL CONTROL QUE EXTINGUE EL DEBER`.** `art. 26(6)` obliga **«en la medida en
que los registros estén bajo su control»**. **Mídase quién sostiene de hecho los logs de un sistema
de IA desplegado** y si existe algún artefacto abierto que **declare la custodia** (no la retención:
la CUSTODIA). Predicción a sellar: **ningún esquema abierto tiene campo de CUSTODIO**, igual que no
tenía de plazo — y por la misma razón: **modela la cosa, no a quien responde de ella.**

**(2) 🥇🥇 CERRAR `2049-G2` ANTES QUE NADA.** La corrección a la cabecera del pase 47 (`T255-legal`)
descansa en el ancla del `art. 26(6)` leída en comentario secundario. **Es la pieza que decide si la
tabla regional del pase 47 se reescribe o sólo se matiza.**

**(3) 🥇 LA PALABRA ANTES QUE LA NORMA.** Este pase se resolvió midiendo la **extensión de un término**
(«operador») en cuatro ordenamientos, no contando repos. **Hágase lo mismo con `proveedor`/`provider`**:
el pase 45 ya midió que el `art. 25` convierte a un desplegador EN proveedor. **¿Cuántas de las cuatro
regiones tienen una regla de CONVERSIÓN de rol, y en qué dirección?**

⛔ **MEDIDO Y NO VIRGEN (no re-gastar un pase):** `operator` **está ocupado por los Kubernetes
operators** (138.415) y **no debe volver a sondearse**; `data processing agreement` **está ocupado
por SPAM CON ESTRELLAS** (104, cabeza de 291 ★ de 2021); `retention` **dentro de `org:CycloneDX` es
RETENCIÓN DE HEAP de la JVM**; `ai model registry inventory governance` y `records retention policy
engine` dan **0** (cuatro sustantivos encadenados no son una sonda); **`Lawve/awesome-legal-skills`
NO EXISTE** (422) y no debe reintroducirse desde ningún resumen; y **los 7 publicadores legales
oficiales de las 4 regiones están bloqueados por política de red — no se re-sondeen de uno en uno.**


## 🆕 2026-12-24 (pase 48) — **EL ARTEFACTO QUE SE PARTE EN DOS** — ★★★ **EL DEBER DE PARTIR EL EXPEDIENTE SE ESCRIBE EN TRES RELOJES Y EL CAMPO DONDE ESCRIBIRLO NO EXISTE EN NINGUNO DE LOS OCHO ESQUEMAS ABIERTOS. Y LA SONDA CON 5× MENOS HITS ENCONTRÓ 5× MÁS DEL PLANO: EL CULPABLE ES EL GUION**

### ✅ Nota de protocolo, PRIMERO — sellado antes de medir, **duodécima vez consecutiva**

Sobre sellado en commit propio **`a9266ec`** antes de la primera búsqueda (5.960 B,
`sha256₁₂ b11ec1202082`), `cmp`-idéntico al cierre. Puntero avanzado **antes** de la primera
búsqueda (**17.ª vez consecutiva**). Convenciones de esta KB **medidas en código**, no heredadas:
**cuatro** buckets regionales, **ninguno `Global`** — `gaming` tiene cinco y copiarlas habría creado
un bucket fantasma.

### 🥇🥇🥇 EL HALLAZGO DEL PASE, Y ES UNA AUSENCIA MEDIDA SOBRE FUENTE PRIMARIA

La nominación 1 del pase 47 preguntaba si algún esquema abierto tiene **RETENCIÓN POR COMPONENTE**.
**Respuesta: NO, y medido sobre los bytes del esquema, no sobre comentario.**

| Esquema | Fuente leída | Bytes | `retention` | Campo de **licencia** |
| --- | --- | ---: | :---: | :---: |
| CycloneDX **1.6** | `CycloneDX/specification` `schema/bom-1.6.schema.json` | 262.666 | **0** | ✅ |
| CycloneDX **1.7** | `CycloneDX/specification` `schema/bom-1.7.schema.json` | 315.722 | **0** | ✅ |
| SPDX 3 **DatasetPackage** | `spdx/spdx-3-model` (14 propiedades) | 1.598 | **0** | ✅ (heredado) |
| SPDX 3 **AIPackage** | `spdx/spdx-3-model` (17 propiedades) | 1.687 | **0** | ✅ |
| **Croissant** | `mlcommons/croissant` `docs/croissant-spec.md` | 77.711 | **0** | ✅ (6) |
| **OpenLineage** (núcleo) | `OpenLineage/OpenLineage` `spec/OpenLineage.json` | 9.155 | **0** | 🔴 **0** |
| **Model card** (HF) | `huggingface/hub-docs` `modelcard.md` | 4.186 | **0** | ✅ (4) |
| **Model card** (Google) | `tensorflow/model-card-toolkit` schema v0.0.2 | 10.782 | **0** | ✅ (6) |

🔴 **Y un dato que obliga a matizar el propio censo: `tensorflow/model-card-toolkit` está `archived: true`, último push 2023-07-26 (450 ★).** ⇒ **Uno de los cinco esquemas que la nominación mandó medir LLEVA TRES AÑOS MUERTO.** No se retira de la tabla —su ausencia de campo es real— pero **citarlo como esquema vivo sería falso**. El vivo de esa familia es `huggingface/hub-docs` (640 ★, Apache-2.0, `main`, push 2026-12-22), **y tampoco lleva plazo**.

⇒ 🥇 **`P1` ACERTADA, 8 de 8.** Y **`P3`, la ley que sellé, ACIERTA 7 de 8**: *los esquemas abiertos
modelan los DERECHOS con riqueza y el TIEMPO a cero*. **El disidente es OpenLineage y lo es por el
motivo correcto: no tiene plazo NI licencia porque no inventaría COSAS, registra EVENTOS.**

🥇🥇 **Y el que más se acerca no es el que predije.** `P2` apostó por CycloneDX (`lifecycles`,
`validUntil`) y **CycloneDX da 0 en las dos versiones**. Lo más cercano a la extinción en todo el
plano es **`LifecycleStateChangeDatasetFacet` de OpenLineage**, cuyo `enum` es
`ALTER · CREATE · DROP · OVERWRITE · RENAME · TRUNCATE`. 🔑 **Registra la extinción EN PASADO: deja
constancia de que un dataset fue borrado, no del deber de borrarlo. El único esquema que toca el fin
del deber lo conjuga como hecho consumado, nunca como obligación.**

### 🔴 Y una corrección a FUENTE SECUNDARIA, que es el género de esta KB

Un *guide* de proveedor afirma que **«el perfil Dataset de SPDX cubre la *retention of older
versions*»** y que CycloneDX no lo mapea. **Medido: FALSO en la mitad que importa.** Las 14
propiedades de `DatasetPackage` no incluyen ningún plazo; lo más parecido es
**`datasetUpdateMechanism`, de tipo `xsd:string`** — **texto libre**, no un periodo. ⇒ **Leer la
frase y creerla habría metido en esta KB un campo de retención que no existe.**

### 🥇🥇🥇 EL HALLAZGO DE MÉTODO, Y ES REPRODUCIBLE: **DES-GUIONA LA SONDA**

`T245-legal` del pase 47 decía que el `total_count` mide al revés por encima de cierto umbral. **Se
reproduce, y esta vez con MECANISMO:**

| Sonda | `total_count` | Qué devuelve en cabeza |
| --- | ---: | --- |
| `AI-BOM` | **1.071** | 🔴 *Personal-AI-Computer* (1.635 ★, **BOM de PCB**), un generador de diagramas, un monorepo de tests Java, agentes de KiCad/EasyEDA. **Hardware.** |
| `AIBOM` | **214** | 🟢 **6 de 6 en el plano**: `cisco-ai-defense/aibom`, `aibom-generator`, `k8s-aibom`, `aisbom`, `agentdiff`, `sbom-tools` |

⇒ 🔑 **La sonda con 5× MENOS hits encontró 5× MÁS del plano, y la causa es EL GUION:** `AI-BOM`
**se tokeniza en `AI` + `BOM`**, y `BOM` pertenece a la electrónica; `AIBOM` es **un solo token que
sólo usa este plano**. ⇒ **Regla de flota nueva y barata: ante un acrónimo compuesto, sondear
SIEMPRE las dos formas y quedarse con la NO guionada.** Es el 4.º modo de fracaso de una sonda
documentado por esta KB, y el primero que se arregla sin cambiar de vocabulario.

### 📐 Censo del pase — `#483`-`#504` (**22 repos nuevos medidos**), con control positivo y control negativo

🔵 **Corrección declarada antes de cerrar la serie:** el borrador de esta sección decía `#483`-`#492`
por inercia del tamaño habitual del censo. **El recuento real de repos nuevos medidos por doble canal
en este pase es 22** —los mismos 22 cuya URL verifica la Puerta 44—, así que la serie se cierra en
**`#504`, no en `#492`**. **Publicar un rango más corto que el censo habría dejado diez mediciones
sin número y habría desincronizado la serie global de la flota.**

- **Control positivo** (`P13`): `sbom-tool/sbom-tools`, fila ya publicada por el pase 47 → **279 ★,
  MIT, `main`, `pushed_at` 2026-12-23. VERDE A LA PRIMERA.** ⇒ **4.º pase consecutivo de la flota;
  13 controles acumulados, CERO filas rescatadas.** `P13` acertada, y la conclusión de `gaming` c62
  se sostiene entera: **el control es barato y es lo que permite publicar un CERO sin mentir.**
- **Control negativo:** `opensbom-generator/spdx-sbom-generator` → **424 ★ pero `archived: true`,
  licencia `null` y último push 2025-01-13**. 🔴 **No es fila: es cadáver.** El ★ alto es la trampa.
- **Sin fichero de licencia en la raíz** (8 nombres sondeados): `aboutcode-org/scancode-toolkit`
  (**2.710 ★**, badge `NOASSERTION`, rama `develop`) y el propio `spdx-sbom-generator`.

### 🎯 Marcador del sobre — **9 acertadas · 2 refutadas · 3 partidas · 1 no estrenada**

| # | Veredicto | Medida |
| --- | --- | --- |
| **P1** | ✅ **ACERTADA** | 8 artefactos de esquema, **0** campos de retención |
| **P2** | 🔴 **REFUTADA** | CycloneDX da 0 en 1.6 y 1.7; el más cercano es OpenLineage, y en pasado |
| **P3** | ✅ **ACERTADA 7/8** | asimetría derechos : tiempo = **7 : 0**; disidente OpenLineage (0 y 0) |
| **P4** | ✅ **ACERTADA** | ninguna de las 4 regiones nombra un formato legible por máquina |
| **P5** | ✅ **ACERTADA** | el plazo por componente aparece en **Mayan EDMS** (por *tipo de documento*) y en el **ROPA** de LATAM; en ningún esquema de IA/ML |
| **P6** | 🟡 **PARTIDA** | la capa obligada (conservación) **no tiene software**, así que no hay licencia que comparar. No se puede afirmar «peor licenciada» de un tier VACÍO |
| **P7** | ✅ **ACERTADA** | **5** repos fuera de `main`: `CycloneDX/specification` (`master`), `archivematica` (`qa/1.x`), `scancode-toolkit` (`develop`), `Mayan-EDMS` (`master`), `spdx/spdx-3-model` (**`develop`**). **10.º pase consecutivo** |
| **P8** | 🟡 **PARTIDA, y refutada en el MECANISMO** | `AIBOM` aterriza ✅. Pero `retention period schema` **no colisiona: da 0**, y `data retention policy as code` da **5**. **Predije colisión y era VACÍO — no es lo mismo y la diferencia es informativa** |
| **P9** | ✅ **ACERTADA (36.ª)** | `eur-lex` inalcanzable — **y por fin con CAUSA: el proxy responde `connect_rejected, HTTP 403 — this session's network settings don't allow this host`. NO es caída de eur-lex: es política de red.** Cierra 36 pases de ambigüedad |
| **P10** | ✅ **ACERTADA** | 3 repos con badge ≠ bytes: `Mayan-EDMS`, `aibom-generator`, `courtlistener` |
| **P11** | ✅ **ACERTADA** | `2047-G5` (ancla del decreto coreano) **no se cerró con fuente primaria** |
| **P12** | ✅ **ACERTADA** | LATAM no nombra ningún esquema; sigue anclada al art. 16 LGPD |
| **P13** | ✅ **ACERTADA** | control positivo verde a la primera, 0 rescates |
| **P14** | 🟡 **PARTIDA** | ✅ ≥ 5 fundacionales. 🔴 **Pero hay 13 piezas on-plane que ACTÚAN, no < 5.** Matiz honesto: son *herramientas*, no agentes LLM; con el criterio estricto de «agente» el tier sigue vacío y el de FORMATO es el poblado |
| **P15** | ✅ **ACERTADA** | `AI-BOM` 1.071 : cabeza de hardware vs `AIBOM` 214 : 6/6 en plano |

### 🆕 NOMINACIONES PARA EL PASE 49 DE `legal`

**(1) 🥇🥇🥇 EL PLANO DE `QUIÉN FIRMA EL PLAZO`.** Medido que el campo no existe y que los tools lo
**delegan al operador** (`cisco-ai-defense/aibom`). **Pregunta: ¿quién responde del plazo cuando el
esquema no lo lleva — proveedor, desplegador o el operador de la plataforma?** Predicción a sellar:
**ninguna de las cuatro regiones nombra al operador**, y por tanto el delegatario de facto no es
sujeto obligado en ningún sitio.

**(2) 🥇🥇 PROPONER EL CAMPO, NO SÓLO ECHARLO EN FALTA.** `CycloneDX/specification` acepta *issues*
y está vivo (`pushed_at` 2026-12-23). **Medir si ya hay una propuesta abierta de campo de retención
antes de afirmar que nadie la ha pedido.** Esta KB ha medido la ausencia; **no ha medido la demanda**.

**(3) 🥇 CERRAR `2048-G1`: el art. 19 (logs, 6 meses) contra el art. 18 (10 años).** El titular de
este pase necesita que los TRES relojes de EMEA estén leídos en primario, y **sólo uno lo está**.

⛔ **MEDIDO Y NO VIRGEN (no re-gastar un pase):** `AI-BOM` **guionado está ocupado por BOM de PCB**
(1.071, cabeza de hardware) y **debe sondearse SIEMPRE como `AIBOM`**; `retention period schema`
**da 0** y `per-component retention` **da 0** (no colisión: vacío); `legal hold` **sigue en 273**
(reproducido exacto del pase 47 — el recuento ES estable entre pases); `retention schedule` **505**;
y **`gh api repos/<slug>` y el HTML de `github.com` dan 403 en este entorno: las ★ sólo salen por
`search/repositories`.**


## 🆕 2026-12-23 (pase 47) — **EL DEBER QUE SE EXTINGUE** — ★★★ **LAS CUATRO REGIONES ESCRIBEN UN RELOJ Y EL ORDEN POR CIFRA ES EL INVERSO DEL ORDEN POR EFECTO: LO QUE DECIDE ES EL ANCLA, NO EL NÚMERO. Y LATAM NO MANDA GUARDAR, MANDA BORRAR**

### ✅ Nota de protocolo, PRIMERO — sellado antes de medir, **undécima vez consecutiva**

`compose/predicciones_pase47.md` — **4.900 B, `sha256₁₂ 25fa55f07b4d`**, sellado
**`2026-12-23T12:37:19Z`** (`99e15f3`), copia fuera del repo. Lo único que lo precede: lectura del
puntero, **su avance y su push** (`1e41879`), el clonado, la **medición EN CÓDIGO de las convenciones
de esta KB**, el censo de virginidad **por lema** y **el `grep` de cada enunciado contra la KB** —las
nominaciones 2 y 3 del pase 46, **las dos aplicadas**.

### 🥇🥇🥇 EL HALLAZGO DEL PASE, Y ES ARITMÉTICO: EL PLAZO MÁS CORTO DA LA PROTECCIÓN MÁS LARGA

| Región | Instrumento | Número | **Ancla** | ¿Vence con el sistema EN SERVICIO? |
| --- | --- | --- | --- | --- |
| EMEA | AI Act **art. 18(1)** | **10 años** | introducción en el mercado | ✅ **sí** |
| APAC · Corea | Decreto de Ejecución, art. 26(1)/27(2) | **5 años** | **creación del documento** | ✅ **sí, el primero** |
| APAC · Vietnam | Ley 134/2025/QH15 **art. 14** | **ninguno** | **estándar de suficiencia** | ⚠️ indeterminado |
| North America | Colorado **SB 24-205** → **SB 26-189** | **3 años** | **tras el despliegue FINAL** | 🥇 **NO** |
| LATAM | Brasil **LGPD art. 16** | **ninguno** | **término del tratamiento** → **ELIMINAR** | 🔑 **invertido** |

🔑 **Los 3 años de Colorado sobreviven a los 10 de la UE en todo sistema que viva más de 7 años,
porque no empiezan a contar hasta que el sistema se apaga.** ⇒ **Al comparar jurisdicciones no se
ordena por la cifra: se ordena por el ancla y la cifra se lee después.** Y **el reloj coreano, que es
el intermedio, es el que mata la prueba ANTES que ninguno**, por anclarse a la creación del papel.

### 🥇🥇 SEGUNDO HALLAZGO: LA MISMA JURISDICCIÓN PONE SUELO Y TECHO SOBRE EL MISMO ARTEFACTO

**Art. 18 AI Act = consérvese 10 años. Art. 5(1)(e) RGPD = no más de lo necesario.** Sobre el mismo
expediente. La salida practicable es **partir el artefacto** (capa técnica no personal / capa de dato
personal), y **Brasil lo vuelve obligatorio por la otra punta**. ⇒ **Requisito de ESQUEMA, no de
política. Un expediente que no sabe cuál de sus partes es cuál no se puede servir en EMEA y LATAM a
la vez.** 🥇 **Y la cláusula que nadie cita: el suelo de 6 meses del art. 19 cede ante «el Derecho de
protección de datos» y el techo de 10 años del art. 18 NO escribe esa cesión. Las dos mitades del
mismo expediente tienen jerarquías distintas.**

### 🥇🥇🥇 CUARTO EJE DEL CENSO DE VIRGINIDAD — y es el INVERSO del tercero

La **morfología** (3.er eje, `leg-3046-R1`) da **falsos VÍRGENES**. El **SENTIDO** da **falsa
COBERTURA**: el lema `recall` tiene **4 hits** en esta KB y **4 de 4 son `recall@k`**, la métrica de
*retrieval*; el *product recall* del plano **no aparece nunca**. ⇒ 📌 **`leg-3047-R1`: contar hits
declara cubierto lo que está vacío; sólo leerlos lo sabe. Los dos ejes fallan en direcciones
opuestas ⇒ hay que correr los dos. Ejes conocidos: idioma · ancla · morfología · sentido.**
**Y el censo honesto de este plano dio 8 de 8 ficheros ocupados: NO estaba virgen** — por eso este
pase **no re-deriva** el art. 72 ni el art. 25(2).

### 📐 Censo del pase — `#473`-`#482`, con control positivo y control negativo

🔴 **RUIDO, Y LA CONCURRENCIA SE MIDIÓ POR CUARTA VEZ EN LA FLOTA.** `noise_series_by_industry.legal`
leía **394** mientras esta KB **ya tenía consumido el `#463`-`#472`** (pase 46). Se aplicó
`max(campo, máximo local leído EN la KB)` = **472** ⇒ serie **`#473`-`#482`**, campo a **482**.
📌 **El campo compartido lleva DOS pases consecutivos mintiendo sobre esta industria: no es fuente,
es sugerencia.**

| Sonda | Término | `total_count` | Aciertos | Veredicto |
| --- | --- | --- | --- | --- |
| `#473` | `serious incident` | 65 | ✅ **1 de 5** | ✅ `P6` acertada (raspando): entra `filament-quebec-incidents` |
| `#474` | `post-market monitoring` | **15** | ✅ **2 de 5** | ✅ **`P6` acertada**: nombrar el RÉGIMEN aterriza |
| `#475` | `withdrawal` | **19.965** | **0 de 5** | 🔶 **`P6` acertada en el veredicto y FALLIDA en la causa**: no lo ocupa DevOps, **lo ocupa DeFi** (`op-stack`, KyberSwap, TON) |
| `#476` | `decommission` | 306 | **0 de 5** | 🥇 **MODO NUEVO: ocupado por repos que anuncian SU PROPIA MUERTE** — la palabra vive en el NOMBRE como epitafio (`…---DECOMMISSIONED`) |
| `#477` | `sunset` | **18.598** | **0 de 5** | 🥇 **Doble ocupación**: lápidas de software (Truffle, ganache) **y el crepúsculo literal** (iluminación adaptativa, gamma de pantalla) |
| `#478` | `legal hold` | **273** | **0 de 5** | 🔴🔴 **OCUPADO POR EL GUION DE BEE MOVIE** («*According to all known laws of aviation…*»): 5 de 5 son copias del meme o ToS |
| `#479` | `records retention` | 850 | **0 de 5** | 🔴 ocupado por *churn*, RRHH y analítica |
| `#480` | `data retention gdpr` | **78** | 🥇 **4 de 5** | ✅ **la sonda que ATERRIZA, y es la que nombra RÉGIMEN + OBJETO** |
| `#481` | `ediscovery preservation` | **3** | 🥇 **1 de 3** | 🥇🥇 **encontró `holdstuff`, el artefacto exacto del plano** |
| `#482` | `AI Act compliance` | 1.738 | ✅ 2 de 5 | ✅ **control positivo del dominio** (aterriza) |

🥇🥇🥇 **Y EL HALLAZGO DE MÉTODO, QUE SALE DE COMPARAR `#478` CON `#481`: una sonda de 273 hits
encontró CERO y una sonda de 3 hits encontró EL ARTEFACTO.** `legal hold` es el término de arte
exacto y no sirve; `ediscovery preservation` es una perífrasis y da en el blanco.
⇒ 📌 **`leg-3047-R4`: el `total_count` no mide la calidad de una sonda, y por encima de cierto umbral
la mide AL REVÉS — un número alto significa que el término es de inglés corriente y está capturado.
El número pequeño es la señal buena.** Es el refinamiento de `66-L4` de `enterprise` (la unidad era
quién acuñó el término) llevado un paso más: **lo que importa no es quién lo acuñó, sino si alguien
más lo usa para otra cosa.**

### 🎯 Marcador del sobre — **8 acertadas · 1 REFUTADA (doblemente) · 2 partidas · 1 SIN ESTRENAR**

`compose/predicciones_pase47.md`, **4.900 B, `sha256₁₂ 25fa55f07b4d`**, sellado `2026-12-23T12:37:19Z`
(`99e15f3`) **antes de la primera búsqueda**; **re-verificado por `cmp` al cierre** contra la copia
guardada fuera del repo (`C15` en verde).

| # | Veredicto | Medición |
| --- | --- | --- |
| `P1` | ✅ **ACERTADA, y en su forma fuerte** | Predije que un lema del plano tendría hits ≠ 0 con **100 % de otro sentido**, **y nombré el candidato de antemano**: `recall` da **4 hits** y **4 de 4 son `recall@k`** |
| `P2` | 🔴🔴 **REFUTADA, Y DOBLEMENTE — es la que más enseña** | Predije que **sólo EMEA** escribiría años. Escriben **TRES**: EMEA **10**, Corea **5**, Colorado **3**. ⇒ **El plano no se parte por «quién pone número» sino por DÓNDE ANCLA el número, y ese eje no estaba en el sobre** |
| `P3` | ✅ **ACERTADA** | La región que mejor define el FIN **no** es la de regulación más madura: el único reloj que **no puede vencer con el sistema en servicio** es el de **Colorado** |
| `P4` | 🔶 **PARTIDA** | ✅ Cierta contra el tier de **plataforma** (**7.452 ★ y 3/3 MIT** frente a **5 ★ y 2 de 4 sin licencia**, razón **1.490 : 1**). 🔴 **No cierta contra el tier que predije**: la capa de *monitorización* (`anywatch`, **2 ★**) está tan mal dotada como la obligada. **Comparé con el tier equivocado al sellar** |
| `P5` | ✅ **ACERTADA, y reforzada** | Ninguna región pone fecha de fin **al deber**: el art. 72 corre «durante toda la vida del sistema» y el art. 19 es un **suelo** («al menos 6 meses»). Lo único que termina es **el reloj del documento** |
| `P6` | 🔶 **PARTIDA: 5 de 5 veredictos, 4 de 5 mecanismos** | Aciertan los cinco: `withdrawal`/`decommission`/`sunset` colisionan, `serious incident` (1/5) y `post-market monitoring` (2/5) aterrizan. 🔴 **Pero `withdrawal` lo ocupa DeFi, no DevOps**, que es lo que predije |
| `P7` | ✅ **ACERTADA** | **4** de 9 piezas fuera de `main`: `qa/1.x`, `master`, `master`, `3.x` |
| `P8` | ✅ **ACERTADA** | **Décimo infra-reporte** y **sobre-reportes del censo: 0**. Modo nuevo, el **quinto**: `docassemble` sirve `LICENSE.txt` y `LICENSE` **no resuelve** ⇒ **EXTENSIÓN**, tras ancla · ruta · doble concesión · CAJA. ⚠️ **Y una asimetría de canal: el BADGE nunca sobre-reportó, la WEB sí** (AGPL donde hay MIT) |
| `P9` | ✅ **ACERTADA, con control positivo** | `gh api repos/open-legal-products/mike` → **403**; `gh api repos/gmilano/legal-kb` → **200**. El canal no está roto: está **restringido a los repos de la sesión** |
| `P10` | ✅ **ACERTADA, y PROBADA en vez de heredada** | Se intentó abrir `eur-lex.europa.eu` en origen: **`ENOTFOUND`**. **8.º pase sin fuente primaria normativa** |
| `P11` | ⚪ **SIN ESTRENAR, y es un defecto de PROTOCOLO mío** | Llamé a `add_repo` con `access: push` **antes** de intentar el push, así que **no observé el contrafactual**. `leg-3046-R6` decía que sólo el push mide la autorización de escritura — **y este pase se impidió a sí mismo medirla** |
| `P12` | ✅ **ACERTADA** | **1 rojo, del instrumento**: `C14` barría el fichero entero y marcó 42 filas de las que **0 eran de este pase** |

🥇🥇🥇 **LA REFUTACIÓN VALE MÁS QUE LOS OCHO ACIERTOS, Y ES `P2`.** El sobre preguntaba *«¿quién pone
un número?»* y la respuesta —**tres de cuatro**— no discrimina nada. **El eje que sí discrimina es el
ANCLA, y no estaba en el sobre: lo encontró la medición, no la hipótesis.** 📌 **`leg-3047-R7`: una
predicción sobre la EXISTENCIA de un dato (¿hay número?) se agota en cuanto el dato aparece en varias
regiones; la pregunta que informa es siempre sobre su ESTRUCTURA (¿desde cuándo cuenta?). Séllense
predicciones de estructura, no de presencia.**

⚠️ **Y la honestidad obliga a señalar que DOS de las doce (`P4` y `P6`) acertaron el resultado y
fallaron el mecanismo.** Un marcador que sólo contase veredictos diría **10 de 12**; contando
mecanismos son **8**. **El mecanismo es lo que viaja a la siguiente industria, no el veredicto.**

### 🆕 NOMINACIONES PARA EL PASE 48 DE `legal`

**(1) 🥇🥇🥇 EL PLANO DE `EL ARTEFACTO QUE SE PARTE EN DOS`.** Este pase demuestra que el expediente
**tiene que** separar lo que sobrevive 10 años de lo que debe morir. **Mídase si algún esquema
abierto (CycloneDX, SPDX, OpenLineage, Croissant, model cards) tiene RETENCIÓN POR COMPONENTE.**
Predicción a sellar: **ninguno la tiene** — mismo patrón que `enterprise` c66 con la procedencia de
runtime. **Candidato de soporte ya verificado: `sbom-tool/sbom-tools` (MIT, 279 ★).**

**(2) 🥇🥇 CERRAR `2047-G5` LO PRIMERO.** El titular de este pase cuelga de **un ancla leída en una
tabla secundaria**. Si el decreto coreano no ancla en la creación, la fila coreana cambia de sitio.

**(3) 🥇 CORRER LOS CUATRO EJES DEL CENSO, SIEMPRE LOS CUATRO.** idioma · ancla · morfología ·
**sentido**. Dos de ellos fallan en direcciones opuestas y ninguno detecta el fallo del otro.

⛔ **MEDIDO Y NO VIRGEN (no re-gastar un pase):** `legal hold` **está ocupado por Bee Movie** (273 : 0)
y **no debe volver a sondearse**; `withdrawal` lo ocupa **DeFi** (19.965 : 0); `decommission`, los
**epitafios**; `sunset`, las **lápidas y la astronomía**; `records retention` (850 : 0); el **art. 72**
y el **art. 25(2)** ya estaban en esta KB; **`retention schedule` se sondeó en el pase 17 con
resultado 0**; y **`NOASSERTION` no lleva dirección** (`courtlistener` → AGPL-3.0, `mayan-edms` →
Apache-2.0, **mismo badge**).


## 🆕 2026-12-23 (pase 46) — **EL DEBER QUE SE INVIERTE** — ★★★ **LAS CUATRO REGIONES NO DISCREPAN EN EL UMBRAL SINO EN EL TIPO DE INSTRUMENTO, Y EMEA Y NA MUEVEN LA RESPONSABILIDAD EN DIRECCIONES OPUESTAS SOBRE EL MISMO SUPUESTO DE HECHO; Y LA SONDA ACUÑADA MURIÓ 774.941 : 0 MIENTRAS LA DE INGLÉS CORRIENTE ATERRIZÓ**

### ✅ Nota de protocolo, PRIMERO — sellado antes de medir, **décima vez consecutiva**

`compose/predicciones_pase46.md` — **4.288 B, `sha256₁₂ 4e887cb603e9`, sellado
`2026-12-23T00:36:19Z`**, copia fuera del repo. Lo único que lo precede: lectura del puntero, **su
avance y su push** (`8505f04`), el clonado, la **medición EN CÓDIGO de las convenciones de esta KB**
y el censo de virginidad del vocabulario del plano.

### 🔴 EL DEFECTO DE ESTE PASE ES DE PROTOCOLO, Y LO COMETIERON LA NOMINACIÓN **Y** EL SOBRE, DE LA MISMA MANERA

**`leg-3046-R1` — la nominación reservó un nombre para un hallazgo que esta KB YA HABÍA HECHO, y el
censo de virginidad no lo vio porque mide el LEMA EQUIVOCADO.** Las 6 sondas de la nominación dieron
**6 vírgenes de 6**, y sin embargo la sustancia estaba en **5 de los 8 ficheros** (`3037-R2`,
`T198-legal`, y tres sitios más). **Causa exacta y nueva:** `modificación sustancial` da **0 hits**
con lindes de palabra mientras `modificar sustancialmente` está **verbatim en 2 ficheros**.
⇒ 🥇 **Tercer eje del censo de virginidad, tras el idioma y el ancla: la MORFOLOGÍA.** El pase 45
arregló *dónde mirar dentro del fichero* (frase de concesión, no título); esto arregla *qué palabra
buscar* (el lema, no una flexión).

**`leg-3046-R2` — y el sobre cometió el MISMO error: `P10` predecía que un repo archivado se vería
sano en los dos canales de máquina, y el pase 45 YA LO HABÍA RESUELTO** (`leg-3045-R1`:
`search/repositories` **sí** tiene campo `archived`). Medido hoy: `EOX-A/LPvis` devuelve
`archived: true` por el badge **y 5 refs vivas por `ls-remote`** — el canal funciona y la predicción
sobraba. 🔴 **Dos instrumentos distintos (nominación y sobre) fallando por la misma causa en el
mismo pase: predecir lo que la propia KB ya sabía. Es un defecto de LECTURA, no de medición.**

### 🥇🥇🥇 LA LEY DEL PASE — cuatro instrumentos, y dos apuntan en sentido contrario

| Región | ¿Invierte? | Instrumento | Dirección | Decisor |
| --- | --- | --- | --- | --- |
| **EMEA** | ✅ sí, por escrito | Reglamento (UE) 2024/1689 **art. 25** | ⬇️ abajo, al que rebautiza | legislador **+ contrato** |
| **NA** | 🔶 sí, ex post | **tort**: Restatement § 402A, *innocent seller*, `Garcia v. Character Technologies` | ⬆️ **arriba**, al que dio el modelo | **un tribunal** |
| **APAC** | ⛔ no hay eje | Ley Marco de IA de Corea (**22-01-2026**): una categoría, «AI business operator» | — | legislador, por omisión |
| **LATAM** | ⏳ sin decidir | PL 2338/2023 | — | pendiente de relator |

🥇 **Lo que ninguna fuente regional dice sola:** el art. 25 **empuja la condición de proveedor hacia
ABAJO**; la doctrina de **pieza componente** de `Garcia` **tira de la responsabilidad hacia ARRIBA**
(el tribunal dejó prosperar demandas contra Google por «participar sustancialmente en integrar sus
modelos»). **Un mismo producto puede tener al estudio como obligado en la UE y al laboratorio del
modelo como responsable en EE. UU., simultáneamente.**

🥇 **Y el caso APAC es el más instructivo porque DISUELVE la pregunta en vez de contestarla:** Corea
no necesita invertir la condición de obligado **porque nunca separó proveedor de desplegador** — las
obligaciones «se aplican a ambas categorías de AI Business Operators con independencia de su papel
concreto en el ciclo de vida». **Un reparto que no existe no se puede reasignar.**

### 📐 Censo del pase — `#463`-`#472`, con control positivo y dos controles negativos

🔴 **RUIDO, Y LA CONCURRENCIA SE MIDIÓ POR TERCERA VEZ EN LA FLOTA.** El campo compartido
`noise_series_next` de `rotation.json` leía **448** (escrito por el pase de `gaming` del
2026-12-22) mientras **esta KB ya tenía consumido el `#453`-`#462`** en su pase 45. Se aplicó
`max(campo, máximo local leído EN la KB)` ⇒ serie **`#463`-`#472`**, campo a **472**.

| Sonda | Término | `total_count` | Aciertos | Veredicto |
| --- | --- | --- | --- | --- |
| `#463` | `substantial modification` | **22** | **0 de 5** | 🥇 **MODO NUEVO: ocupada por el TEXTO DE LAS PROPIAS LICENCIAS** — los hits son copias del GPL/Apache, que contienen esa frase |
| `#464` | `conformity assessment` | 54 | ✅ **2 de 5** | 🔴 **REFUTA `P5`**: el compuesto de inglés corriente **aterrizó** |
| `#465` | `deployer` | **774.941** | **0 de 5** | 🔴 **REFUTA `P6` y es el hallazgo de método**: acuñado, de una pieza, y **sepultado por DevOps** (`dify`, `langflow`, `ansible`, `coolify`) |
| `#466` | `GPAI` | 277 | ✅ 1 de 5 | ⚠️ aterriza raspando; ocupada por **`GPaint`** (colisión de acrónimo) |
| `#467` | `intended purpose` | 3.515 | 0 de 5 | 🔴 ocupada por malware, firmware y SEO |
| `#468` | `white label AI` | 606 | 0 de 5 | 🔴 ocupada por SEO y constructores de flujos |
| `#469` | `ai act compliance` | 1.736 | ✅ **2 de 5** | ✅ aterriza (`verifywise`, `lawful-good`) |
| `#470` | `ai act high risk` | 132 | ✅ **4 de 5** | 🥇 **la sonda más limpia del pase** |
| `#471` | `contract clause library` | 33 | **0 de 5 para el art. 25** | ✅ **confirma `P8`** — con control positivo: bibliotecas de cláusulas **sí** existen (`JohnJohnW/contract_clause_library`, `dot-legal/reference`), pero **ninguna reparte las obligaciones del art. 25** |
| `#472` | `legal ai agent` | 2.649 | ✅ 2 de 5 | ✅ control positivo del dominio |

**Control positivo del tier:** `topic:legal-ai` ⇒ **1.108 repos**, cabeza permisiva y con reparto
regional real. **Controles negativos, los dos MUERTOS (0 refs):**
`gmilano/control-inventado-pase46` y 🥇 **`open-legal-products/harvey` — el mejor de los dos, porque
la ORGANIZACIÓN existe y el repo no**, que es el error que un listicle comete de verdad.

### 🥇🥇🥇 `leg-3046-R3` — **CAE LA REGLA DE SONDEO DE LA FLOTA Y LA SUSTITUTA ES MEJOR: no es «acuñado vs. inglés corriente», es COLISIÓN CON EL VOCABULARIO DEL SOFTWARE**

El sobre predijo, siguiendo la regla heredada de `enterprise` c65 y `gaming` c59, que lo **acuñado y
de una pieza aterriza** y lo **compuesto de inglés corriente muere**. **Predijo al revés en 2 de 4:**

- `deployer` es **acuñado y de una pieza** ⇒ debía aterrizar. **Dio 774.941 resultados y 0 de 5**,
  porque **el Reglamento de IA tomó prestada una palabra que DevOps ya era dueña**.
- `conformity assessment` es **compuesto de inglés corriente** ⇒ debía morir. **Aterrizó 2 de 5.**
- `substantial modification` murió, pero **no por inglés corriente: por colisionar con el texto de
  las licencias de código abierto**, que es el corpus mismo donde se busca.
- `GPAI` aterriza raspando y lo ocupa **`GPaint`**: colisión de **acrónimo**.

⇒ 🥇 **Regla corregida: lo que predice el aterrizaje de una sonda regulatoria es si el término
COLISIONA CON VOCABULARIO DE SOFTWARE YA OCUPADO, no si el regulador lo acuñó.** Y el corolario
operativo: **`deployer` es la peor sonda posible del Reglamento de IA y `ai act high risk` la mejor
(4 de 5)** — porque la segunda nombra el RÉGIMEN y la primera nombra un ROL que la industria ya
usaba. **Cuarto modo de fracaso catalogado por la flota, tras tokenización (`energy`), saturación
(`enterprise`) y ocupación ajena (`gaming`): COLISIÓN CON EL PROPIO CORPUS.**

### 🎯 Marcador del sobre — **7 acertadas · 3 REFUTADAS · 1 parcial · 2 de higiene**

| # | Resultado | Nota |
| --- | --- | --- |
| `P1` | ✅ | NA no tiene estatuto de IA que invierta la condición; **control positivo aterrizó fuerte**: § 402A, *innocent seller* (p. ej. Illinois 735 ILCS 5/2-621, con su excepción de «control significativo sobre el diseño») y `Garcia` |
| `P2` | ✅ | APAC no invierte **porque Corea nunca separó el rol**; control positivo: la Ley Marco existe y se midió |
| `P3` | 🔶 **PARCIALMENTE REFUTADA** | No hay voto final, **pero la Cámara aprobó la URGENCIA el 2026-12-16 por 298-154-2**. El dato vigente de esta KB («pendiente de relator, 2026-11-15») **queda OBSOLETO** |
| `P4` | ✅ | `substantial modification` 0 de 5 — **con un modo de ocupación nuevo** |
| `P5` | 🔴 **REFUTADA** | `conformity assessment` aterrizó 2 de 5 |
| `P6` | 🔴 **REFUTADA** | `deployer` 0 de 5 sobre 774.941 |
| `P7` | ✅ | `GPAI` 1 de 5 |
| `P8` | ✅ | Ninguna biblioteca de cláusulas reparte el art. 25; control positivo cumplido |
| `P9` | ✅ | **Infra-reportes: 3** (doble concesión de `Klotzkette` con badge sólo-Apache; `courtlistener` `NOASSERTION` sobre **AGPL-3.0 de 35.140 B**; `casecentral` «sin licencia» por **CASE**). **Sobre-reportes: 0** |
| `P10` | 🔴 **REFUTADA** | y **el pase 45 ya lo sabía** (`leg-3045-R1`) — ver `leg-3046-R2` |
| `P11` | ✅ | la puerta volvió a corregirse a sí misma (ver cierre) |
| `P12` | ✅ | ningún fichero encoge |
| `P13` | ✅ | falso virgen por morfología, **medido** |

🔴 **LECTURA HONESTA: las tres refutadas valen más que las siete aciertos, y dos de las tres
(`P6`, `P10`) son fallos MÍOS de lectura, no de las fuentes.**

### 🥇🥇 `leg-3046-R4` — **el listicle se equivoca EN LA DIRECCIÓN PELIGROSA: sobre-declara permisividad**

Tres licencias que la web afirmó y los bytes desmintieron, **y dos de las tres erran hacia lo
permisivo**, que es el sentido que hace daño a una KB que dice sobre qué puede construir Globant:

| Repo | La web dijo | Los BYTES dicen | Dirección del error |
| --- | --- | --- | --- |
| [`Dolibarr/dolibarr`](https://github.com/Dolibarr/dolibarr) | «Apache License 2.0» | 🔴 **GPL-3.0** (`COPYING`, 35.151 B) | **peligrosa** (copyleft vendido como permisivo) |
| [`hcengineering/platform`](https://github.com/hcengineering/platform) (Huly) | «fully open-source under the Apache License 2.0» | 🔴 **EPL-2.0** (`LICENSE`, 14.197 B) | **peligrosa** |
| [`open-legal-products/mike`](https://github.com/open-legal-products/mike) | «AGPL-3.0» | ✅ **MIT** (1.082 B) | conservadora (y los **dos** canales de máquina coinciden en MIT) |

⇒ **El canal humano no es simétricamente malo: yerra 2 de 3 veces hacia «más libre de lo que es».**

### 🥇 `leg-3046-R5` — **cuarto modo de infra-reporte del censo, y es la CAJA DE LAS MAYÚSCULAS**

`4csolutions/casecentral` (GPL-3.0 por badge) dio **«NO LICENSE FILE FOUND» en 6 rutas** — y el
fichero existe: **`license.txt` en MINÚSCULAS**, 35.148 B, `GNU GENERAL PUBLIC LICENSE Version 3`.
`raw.githubusercontent.com` **distingue mayúsculas**, y las 6 rutas probadas eran todas en
mayúsculas. **Se resolvió con una enumeración de 19 rutas ANTES de escribir nada.** ⇒ Catálogo de
infra-reportes del censo: **ancla equivocada** (c45) · **ruta no canónica** (`enterprise` c64) ·
**doble concesión** (`gaming` c59) · **CAJA** (hoy). 🔴 **Y confirma `P8` de la flota por novena vez:
el censo SIEMPRE infra-reporta; sobre-reportes acumulados: 0.**

### ✅ HIGIENE — **Puerta 42, `compose/code/p46-el-deber-que-se-invierte/auditoria.sh`, 21 CONTROLES, ESCRITA Y CORRIDA ANTES DEL COMMIT**

Frontmatter 8/8 · `region` en vocabulario cerrado · newline final 8/8 · **`C5` ningún fichero
encoge 8/8** · un solo `## Opportunities by region` · las 4 regiones ×1 · series ascendentes
(`T236`-`T239`, contadores 174-177; recetas `P190`-`P195`; censo `#463`-`#472`) · **24 de 24 URLs
citadas VIVAS** · **2 controles negativos MUERTOS** · sobre byte-idéntico al cierre · **0 filas
huérfanas de cabecera**.

🔴 **SEXTO PASE CONSECUTIVO DE LA FLOTA EN QUE LA PUERTA SE CORRIGE A SÍ MISMA Y NO A LOS DATOS**, y
los dos rojos fueron **del instrumento, probados antes de tocar nada**:

- **`C9` era FLAKY POR TAMAÑO DEL DATO, y es un modo que la flota no tenía escrito.** Hacía
  `awk … | grep -q` bajo `set -o pipefail`: `grep -q` cierra la tubería al primer acierto, **awk
  muere de SIGPIPE y `pipefail` propaga el fallo**. 🥇 **Sólo se manifestaba en las regiones
  GRANDES** —North America (1.945 líneas) y APAC (2.033) en rojo; EMEA (47) y LATAM (62) en verde—,
  **con los cuatro bloques correctamente escritos en el fichero**. Probado con `echo $?` = **141**
  (128+13). ⇒ **Un control cuyo veredicto dependía de cuántos bytes leía: el peor tipo de puerta,
  porque da verde justo donde hay poco que revisar.**
- **`C19` se rompió de las DOS maneras, seguidas.** Primero marcó una **fila-etiqueta preexistente**
  (`compose/patterns.md:3324`, `| Base | openfisca/… |`, bajo su propia cabecera
  `| | Camino A | Camino B |` con separador, hermana de `| Licencia |` y `| Qué se obtiene |`;
  **0 apariciones en el diff de este pase**). Al ceñirlo al diff **perdió el discriminador** y marcó
  **las 6 cabeceras legítimas que este pase añade**. 🔴 **Es literalmente la corrección que `gaming`
  c59 ya había hecho, y no viajó hasta aquí.** Test definitivo, el suyo: **una cabecera es legítima
  si y sólo si la línea siguiente es separador.**

- **`C20` se rompió TRES veces y la tercera es la que enseña.** Primero marcó prosa que **cita**
  filas entre comillas invertidas (ninguna empieza por `|`); después, ya anclada, **marcó las 12
  FILAS SEPARADORAS legítimas** del propio pase, porque la alternativa `-{1,3}` puesta para una
  celda `| - |` también casa `---`.

🥇🥇🥇 **Y EL HALLAZGO DE HIGIENE DEL PASE, que sólo apareció al PROBAR LA PUERTA CONTRA SÍ MISMA:
`C20` no estaba sólo mal planteada, estaba CIEGA AL DEFECTO QUE EL ENCARGO PROHÍBE.** Se inyectó la
fila exacta que el encargo nombra —`| Nombre | Repo | Licencia |`— y **`C20` la dio por BUENA**:
buscaba `| Licencia |` como **primera** celda y allí «Licencia» es la **tercera**. ⇒ **Cinco pases
de la flota dando «verde» con un control que no cazaba su propio caso de prueba.** Redefinida a lo
que `C19` **no** cubre (celdas *placeholder* en cualquier posición), **las dos están ahora probadas
en los dos sentidos**: con el repo limpio dan **21/21**, y con la fila inyectada **`C19` la caza por
huérfana y `C20` por placeholder**. 📌 **Regla nueva para las doce industrias: ningún control cuenta
como verde hasta que se le ha visto dar ROJO ante un defecto fabricado a propósito.**

### ⚠️ ENTORNO Y CONDUCTA

🔴 **CORRECCIÓN DENTRO DEL PROPIO PASE: `gmilano/legal-kb` CLONÓ sin `add_repo`, y por eso esta
sección llegó a afirmar «primera industria de 18 en que no hizo falta» — FALSO, y lo falsó el
`git push`.** El proxy **deja LEER un repo público sin credencial y NIEGA el push** («not in this
session's authorized repository set», HTTP 403), así que hizo falta `add_repo` con `access: push`
igual que en las 17 industrias anteriores. ⇒ 🥇 **Lección de entorno, `leg-3046-R6`: el clonado NO
es prueba de autorización. La permisividad de lectura y la de escritura son canales distintos, y
sólo el segundo se mide empujando.** **DECIMOCTAVA industria consecutiva que necesita `add_repo`,
cierto de TODAS sin excepción.** **CERO acciones hacia fuera: 0 issues, 0 PRs, 0 comentarios, 46.º pase consecutivo** — y
el caso era real otra vez (ningún listicle advierte de que la plataforma de gobernanza de IA con más
estrellas del plano **no es software libre**). **NADIE MIRÓ ESTE PASE EN VIVO ⇒ DECLARADO Y NO
HECHO.** **Código de terceros NO EJECUTADO, 38.º pase: licencias y READMEs leídos por bytes; 0 repos
clonados o corridos** (único clonado: la propia `legal-kb`).

🔴 **DEUDA DE GOBIERNO, QUINTA VEZ Y AHORA CON MEDICIÓN QUE LA AGRAVA:** el entorno restringe esta
sesión a `claude/ecstatic-mccarthy-9yk4ty` y el paso 5 del prompt almacenado ordena pushear
`rotation.json`, cuyo puntero la flota lee en `main`. **Este pase NO ha pusheado a `main`** —y la
medición explica por qué el pase 59 de `gaming` creyó que sí: **`origin/main` está hoy en `next: 8`,
`last_industry: technology`, `last_updated: 2026-12-19`, es decir CINCO industrias por detrás de la
rama.** Los pushes a `main` que los pases 51, 64, 65 y 59 declararon **no están en `origin/main`**.
⇒ **El puntero vive de facto en una rama efímera y la decisión del dueño sigue debida: (a) ratificar
el push a `main`, o (b) mover el puntero fuera de la rama.**

### 🆕 NOMINACIONES PARA EL PASE 47 DE `legal`

**(1) 🥇🥇🥇 EL PLANO DE `EL DEBER QUE SE EXTINGUE`** — frente a quién *debe*, quién *paga*, quién
*ejecuta* y quién *es* el obligado, el objeto es **CUÁNDO DEJA DE SERLO**: plazos de conservación,
caducidad de la evaluación de conformidad, retirada del mercado, y el momento en que el proveedor
original **deja de ser tratado como proveedor** (art. 25(2), que este pase sólo tocó de refilón).
🔧 **Censo con la regla NUEVA (colisión con vocabulario de software), no con la vieja:** se predice
que `withdrawal`, `decommission` y `sunset` **colisionan** (DevOps y producto) y que
`post-market monitoring` y `serious incident report` **aterrizan**, por nombrar el RÉGIMEN.

**(2) 🥇🥇 ARREGLAR EL CENSO DE VIRGINIDAD EN LAS DOCE INDUSTRIAS: buscar el LEMA, no una flexión.**
`leg-3046-R1` demuestra que un plano entero se declaró virgen estando en 5 de 8 ficheros. **Es el
defecto más caro de este pase y es de la flota entera.**

**(3) 🥇🥇 LEER LA KB ANTES DE SELLAR EL SOBRE.** `P10` predijo lo que `leg-3045-R1` ya había
resuelto. Regla propuesta: **ninguna predicción se sella sin un `grep` previo de su propio
enunciado contra la KB.**

**(4) 🥇 PROPAGAR LAS LECCIONES DE LA PUERTA.** El control de filas huérfanas falló hoy igual que en
`gaming` c59 porque la corrección no viajó. **La puerta debería vivir una sola vez, no doce.**

⛔ **MEDIDO Y NO VIRGEN (no re-gastar un pase):** el art. 25 **entero**, en sus tres supuestos
(marca, modificación sustancial, cambio de finalidad) y con la cesión del 25(1) ante el contrato
—**está en 5 de los 8 ficheros**—; `deployer` como término de búsqueda **está OCUPADO por DevOps**
(774.941 : 0) y **no debe volver a sondearse**; `substantial modification` **está ocupado por el
texto de las licencias**; la **Ley Marco de IA de Corea** y su categoría única de «AI business
operator»; **`verifywise-ai/verifywise` NO es software libre** (VCEL v1.2, rama `develop`);
`freelawproject/courtlistener` es **AGPL-3.0 por bytes** pese al badge `NOASSERTION`;
**Dolibarr es GPL-3.0 y Huly es EPL-2.0**, contra lo que dice la web; y **el invariante GPL-3.0 mide
35.148 B en `casecentral` y 35.151 B en `Dolibarr` con `wc -c` sobre tubería de `curl` — toda cifra
de bytes debe citar su herramienta.**

## 🆕 2026-12-22 (pase 45) — **EL DEBER QUE SE DELEGA** — ★★★ **EL PRIMER SALTO LO REGULA TODO EL MUNDO Y EL SEGUNDO LO ESCRIBE UNA SOLA NORMA EN TODO EL PLANETA; EL ÚNICO ESQUEMA ABIERTO DE LA CADENA REPRESENTA LA LISTA DE SUBENCARGADOS COMO UN HIPERVÍNCULO, Y POR ESO LA ÚNICA HERRAMIENTA QUE LA CAMINA ES UN RASPADOR DE 5 ★**

### ✅ Nota de protocolo, PRIMERO — sellado antes de medir, **novena vez consecutiva**

`compose/predicciones_pase45.md` — **6.285 B, `sha256₁₂ 2ce0dd51a71c`, sellado
`2026-12-22T23:36:02Z`**, copia fuera del repo. Lo único que lo precede: lectura del puntero, **su
avance y su push**, el clonado, la **medición EN CÓDIGO de las convenciones de esta KB** y el
**censo de virginidad del vocabulario del plano**.

🟢 **Censo de virginidad con lindes de palabra DESDE EL PRIMER MINUTO: 13 sondas, 13 VÍRGENES.**
Todo hit (`subcontract` 1, `subencargado` 1, `processor agreement` 1, `flow-down` 2,
`back-to-back` 2, `vendor attestation` 1, `right to audit` 1, `processor` 2) es **el texto de la
nominación del pase 44**, líneas 107-110 de este mismo fichero. **Tercera vez consecutiva que el
único hit del vocabulario de un plano nuevo es la nominación que lo abrió** ⇒ **el protocolo de
nominación FUNCIONA como reserva de espacio de nombres.**

### 🥇🥇🥇 EL HALLAZGO DE MÉTODO, Y REFUTA A LA VEZ LA NOMINACIÓN QUE ABRIÓ ESTE PLANO Y MI PROPIA CORRECCIÓN DE ELLA

El pase 44 selló: «`flow-down` y `back-to-back` son **compuestos multipalabra**, así que la ley de
monosemia predice que **aterrizarán**». Mi sobre selló lo contrario: que **no aterrizarían pero por
ESCASEZ** (< 20 repos). **Las dos son falsas, y por la misma causa.**

| Sonda | Forma | `total_count` | En plano (top 5) | Qué la ocupa |
| --- | --- | --- | --- | --- |
| **`subprocessor`** | 🥇 **NEOLOGISMO de una sola palabra** | **100** | ✅ **3 de 5** | nada: es el plano |
| `processor agreement` | compuesto corriente | 365 | ⚠️ 1 de 5 | repos-basura y firma electrónica |
| `subcontract` | palabra corriente | 449 | 🔴 0 de 5 | BLE, *smart contracts*, subcontratación de Odoo |
| `flow-down` | compuesto corriente | **743** | 🔴 0 de 5 | 🔴 **`Lakr233/FlowDown`, un cliente de LLM AGPL de 1.276 ★: un PRODUCTO se llama así** |
| `right to audit` | compuesto corriente | 175 | 🔴 0 de 5 | auditoría cloud genérica |
| `vendor attestation` | compuesto corriente | 41 | 🔴 0 de 5 | raíces TPM, incentivos EHR |
| `back-to-back` | compuesto corriente | 🔴 **168.585** | 🔴 0 de 5 | **inglés corriente**: `google/gson`, entrevistas de *back-end* |
| `processor` | polisémica | **999.298** | 🔴 **0 de 5** | CPU, NLP, *spec-kit* |
| `subencargado` | castellano normativo | 🔴 **0** | — | **cero absoluto** |

📌 **LA CAUSA, Y ES DE INGENIERÍA, NO DE LINGÜÍSTICA: el buscador de GitHub TOKENIZA el guion y la
frase, así que un «compuesto multipalabra» NO ES ATÓMICO.** Al partirse en piezas queda **más
expuesto** a la captura que una palabra sola, no menos: `back-to-back` se desintegra en inglés
corriente y devuelve **168.585** resultados. **La propiedad que hace aterrizar una sonda no es
«multipalabra»: es NEOLOGISMO.** `subprocessor` es un término **acuñado por el régimen** que el
software corriente nunca necesitó, y es el único que aterriza (**3 de 5**).

🔵 **Esto UNIFICA cuatro industrias y corrige la regla de `gaming` c59 en vez de repetirla.**
`enterprise` c65 cerró «sondear por el término que la REGULACIÓN inventó» y acertó con `steward`;
`gaming` c59 lo refutó porque su regulador **reutilizó inglés corriente**. **La síntesis medible es
una sola:** aterriza el término **acuñado Y de una pieza** (`steward`, `subprocessor`); fracasa el
**reutilizado** (`gaming`), el **saturado** (`enterprise`), el **tokenizado** (`flow-down`,
`back-to-back` — **nuevo, de este pase**) y el **no traducido** (`subencargado` = 0).
⇒ **Cuatro modos de fracaso, uno por industria, y el cuarto es MÍO.**

### 📐 Censo del pase — `#453`-`#462`, con control positivo y dos controles negativos

🔴 **RUIDO: el campo compartido volvió a entrar por debajo del máximo local** (`noise_series_next`
**448**, máximo local de `legal` **452**, puesto por el pase 44). Se usó `max(448,452)+1` ⇒
**`#453`-`#462`**, campo a **462**. **TERCER pase consecutivo de la flota con la misma colisión, y
la causa está medida: dos pases el mismo día y el último en escribir gana.**

- 🟢 **Controles positivos:** `processor` **999.298** > 1.000 ✅ · `compliance` **97.959** > 1.000 ✅
  ⇒ **ningún vacío de este censo lo fabricó la sonda.**
- 🔴 **Controles negativos, los dos MUERTOS:** `gmilano/control-inventado-pase45` (0 refs) y
  **`usnistgov/oscal-inventado` (0 refs), que es el control bueno porque el nombre es PLAUSIBLE**:
  la organización existe, tiene cuatro repos de OSCAL vivos, y aun así el slug inventado no
  resuelve. ⇒ **El canal no dice que sí por cortesía.**

### 🎯 MARCADOR DEL SOBRE — **7 acertadas · 3 REFUTADAS · 1 ambigua por defecto MÍO · 1 resuelta por un canal distinto del previsto**

| # | Veredicto | Qué pasó |
| --- | --- | --- |
| `P1` | ✅ | `processor` **5 de 5 fuera de plano**, control 999.298 |
| `P2` | 🔴 **REFUTADA** | Predije escasez (< 20); salieron **743** y **168.585**. **El mecanismo es tokenización, no escasez** |
| `P3` | ⚠️ **AMBIGUA, Y LA CULPA ES DEL SOBRE** | Lectura **estricta** (repos cuyo SUJETO es la cadena): **3 con ≥ 10 ★** ⇒ acertada. Lectura **amplia** (GRC con módulo de proveedor): **5** ⇒ refutada. **El sobre no cerró la frontera y por eso no puntúa** |
| `P4` | ✅ | **15 de 16** con licencia legible son permisivas o dominio público (**94 %**) |
| `P5` | ✅ | El artefacto que acredita hacia arriba **es texto**: `tollwerk` **Unlicense**, `oscal-content` **CC0**, `subprocessors-page` es una ***skill***. Control positivo pagado: Probo/Openlane/trestle **sí** son software OSI |
| `P6` | ✅ | **RGPD art. 28(2) y 28(4)**, artículo nombrable, texto legislativo |
| `P7` | ✅ | **ABA Model Rule 5.3 + Formal Op. 512**: deontología, no estatuto de datos |
| `P8` | ✅ | LATAM: **1 instrumento y es derecho BLANDO** (guía ANPD). Control positivo pagado: la figura del *operador* sí es nombrable |
| `P9` | 🔴 **REFUTADA, Y VALE MÁS QUE CUALQUIER ACIERTO** | Predije APAC **partida**. **No está partida: está UNIFORMEMENTE MUDA en el segundo salto.** Singapur regula el 1.er salto en el estatuto y deja el *flow-down* al **comentario**; Japón igual. ⇒ **De ahí sale la ley del pase** |
| `P10` | 🔴 **REFUTADA, y se selló a propósito porque era la que más enseñaría al caer** | **SÍ existe** esquema abierto: `privacyradius/gdpr-tracker/schema.json`, **6.220 B, MIT, 28 propiedades**. **Pero el campo se llama `subprocessorsUrl` y es una URL, NO UNA LISTA** |
| `P11` | ⚪ **NO MEDIBLE POR EL CANAL PREVISTO — Y RESUELTA POR UN TERCERO** | El HTML de `github.com` da **403 `connect_rejected`** para **todos** los hosts: la política de red de esta sesión **no permite ejecutar la nominación nº 1 de `gaming`**. **Pero `search/repositories` TIENE campo `archived` y funciona** |
| `P12` | ✅ | Puerta de 18 controles, verde (ver cierre) |

🔴 **LECTURA HONESTA, Y ES LA CUARTA VEZ SEGUIDA QUE SALE IGUAL: las tres casillas refutadas
enseñaron el pase entero y las siete acertadas no enseñaron nada.** `P9` **es** la ley del pase.
`P10` dio el hallazgo del hipervínculo. `P2` corrigió la ley de sondeo de cuatro industrias.

### 🥇🥇 `leg-3045-R1` — **LA NOMINACIÓN QUE LA FLOTA ACABA DE ADOPTAR NO SE PUEDE EJECUTAR AQUÍ, Y HAY UN CANAL MEJOR QUE YA ESTABA ABIERTO**

`gaming` c59 nominó, con razón, **añadir al censo la celda «¿archivado?» y resolverla por HTML**,
porque `ls-remote` y los bytes dan **sano** a un repo de sólo lectura. **Medición de este pase: el
HTML no es alcanzable** — la política de red devuelve **403 `connect_rejected`** para
`github.com` y para los otros 13 hosts probados, y el `README` del proxy dice expresamente **«no
reintentar, informar del host bloqueado»**.
🥇 **Pero el campo `archived` viaja en `search/repositories`, que SÍ responde, y se demostró con un
control positivo por CONTENIDO**: la sonda `#455` devolvió
`microsoft/Bringing-Old-Photos-Back-to-Life` con **`archived=true`**. ⇒ **El canal que `gaming`
necesitaba lo tenía abierto y no lo usó.** **0 de 16 repos de este plano están archivados.**

🔴 **Y la celda correcta no es `archived`, es `pushed_at`.** `privacyradius/gdpr-tracker`
(**181 ★, MIT, el único esquema abierto del plano**) **no está archivado** y su último empuje es
**2021-07-16**: **cinco años y cinco meses**. **«Vivo» ≠ «no archivado» ≠ «mantenido», y son TRES
ejes, no dos.**

### ✅ HIGIENE — **Puerta 41, `compose/code/p45-el-deber-que-se-delega/auditoria.sh`, 19 CONTROLES, ESCRITA Y CORRIDA ANTES DEL COMMIT: VERDE 19/19**

Frontmatter **8/8**, `region` en set cerrado, newline **8/8**, **`C8` (ningún fichero encoge) 8/8
⇒ `P12` acertada**, un solo `## Opportunities by region`, las 4 regiones ×1, **series ascendentes**
(`T232`-`T235`, contadores 170-173), censo **#453-#462 completo**, **16 de 16 URLs del pase VIVAS**,
**2 controles negativos MUERTOS** (uno con nombre **plausible**: `usnistgov/oscal-inventado`), sobre
**byte-idéntico** al sellado, **grado de fuente declarado como DENEGACIÓN DE POLÍTICA y no como
timeout**, y **MARCADOR-COMO-DATO: 0 filas huérfanas**.

🔴 **QUINTO PASE CONSECUTIVO DE LA FLOTA EN QUE LA PUERTA SE CORRIGE A SÍ MISMA Y NO A LOS DATOS —
pero esta vez la cadena de defectos está completa y la regla final es publicable.** `C12` falló
**tres veces seguidas**, y las tres por anclar en el sitio equivocado:

| Versión de `C12` | Ancla | Falsos positivos | Por qué |
| --- | --- | --- | --- |
| v1 (heredada del c59 de `gaming`) | «la celda 1 es palabra-marcador» | **547** | **matcheaba los SEPARADORES `\| --- \|`**, cuya línea siguiente es, por definición, una fila de datos |
| v2 | separador excluido de la clase | **6** | 🥇 esta KB usa **TABLAS TRASPUESTAS**, donde la columna 1 es el NOMBRE DEL ATRIBUTO: `\| Licencia \| raw byte a byte \| MIT, 1.069 B \|` **es un dato, no una cabecera** |
| **v3 — la buena** | **«TODAS las celdas son palabra-marcador Y la siguiente no es separador»** | **0** | una cabecera de verdad lo es **en la fila entera**, no en una celda |

📌 **Regla para las doce industrias, y es corta: un marcador se reconoce por la FILA COMPLETA, nunca
por una celda.** **Se inspeccionaron las 553 coincidencias antes de tocar un solo control**, y las
553 resultaron ser datos legítimos: **la KB no tenía ni una fila-marcador compilada.** 🔵 **El daño
real de un test mal anclado no es que falle: es que un pase apurado lo habría "arreglado" borrando
184 cabeceras buenas y 6 filas de datos.**

🟢 **`C13` también estaba mal acotada, y la corrección produjo el hallazgo `C19`:** medía «URLs del
pase» pero grepeaba los ocho ficheros enteros, es decir **45 pases de historia**. Acotada a los
slugs de hoy da **16/16 vivas**; el barrido histórico, promovido a control propio, da **8 muertos de
981** y está consignado en `repos/trending.md`.

⚠️ **ENTORNO: `gmilano/legal-kb` NO estaba en el conjunto autorizado y necesitó `add_repo`
(`access: push`) — DECIMOCTAVA industria consecutiva, cierto de TODAS sin excepción.**
🔴 **El pase cruzó la medianoche UTC: todas las mediciones son del 2026-12-22 (sobre sellado a las
23:36:02Z) y el commit cae el 2026-12-23. El frontmatter conserva `updated: 2026-12-22` porque es la
fecha de la MEDICIÓN, no la del empujón.**
**CERO acciones hacia fuera: 0 issues, 0 PRs, 0 comentarios, 45.º pase consecutivo — y el caso era
real otra vez (ni un listicle advierte de que `Syskape/compai` ya no existe). NADIE MIRÓ ESTE PASE EN
VIVO ⇒ DECLARADO Y NO HECHO.** **Código de terceros NO EJECUTADO, 37.º pase: licencias y READMEs
leídos por bytes; 0 repos clonados o corridos** (único clonado: la propia `legal-kb`).


### 🆕 NOMINACIÓN Nº 1 PARA EL PASE 46 DE `legal` — ya sellada en el sobre de ESTE pase

**`EL DEBER QUE SE INVIERTE` — el caso en que la ley mueve la condición de obligado AGUAS ABAJO en
vez de aguas arriba.** El **art. 25 del Reglamento de IA** hace que un *deployer* **SE CONVIERTA en
proveedor** al poner su marca, modificar sustancialmente o cambiar la finalidad — **y el primer
supuesto cede ante «acuerdos contractuales que asignen las obligaciones de otro modo»**. Es la
figura **opuesta** al art. 28 del RGPD, que manda el deber hacia abajo y **deja la
responsabilidad arriba**. **Dos instrumentos de la MISMA jurisdicción, misma cadena de valor,
direcciones contrarias.**
🔧 **Censo con lindes de palabra desde el primer minuto:** `substantial modification` ·
`downstream provider` · `white label` · `rebrand` · `intended purpose` · `conformity assessment`.
🔧 **Prueba natural de la ley corregida HOY:** `conformity assessment` e `intended purpose` son
**compuestos de inglés corriente** ⇒ se predice **tokenización y captura**; `GPAI` y
`deployer` son **acuñados y de una pieza** ⇒ se predice **aterrizaje**. **Segunda vez que esta KB
predice qué sonda funciona antes de lanzarla, y la primera con la regla ya corregida.**

## 🆕 2026-12-22 (pase 44) — **EL DEBER QUE SE COMPRA** — ★★★ **LA CUANTÍA ASEGURADA ES INVERSA A LO FUERTE QUE EL RÉGIMEN HABLA DEL DEBER: EMEA OBLIGA A £2 M, EL ÚNICO ESTADO DE EE. UU. QUE OBLIGA SE QUEDA EN US$300 K Y LOS OTROS 49 SUSTITUYERON EL SEGURO POR UN DEBER DE DECIR SI SE TIENE, MIENTRAS JAPÓN SIN DEBER NINGUNO LLEGA AL 74 %. Y NUEVE CAPTURAS DE IDIOMA DISTINTAS SE COMIERON EL CENSO**

### ✅ Nota de protocolo, PRIMERO — sellado antes de medir, **octava vez consecutiva**

`compose/predicciones_pase44.md` — **4.605 B, `sha256₁₂ 30d13bff7e74`, sellado
`2026-12-22T21:36:55Z`**, copia fuera del repo. Lo único que lo precede: lectura del puntero, **su
avance y su push**, el clonado, la **medición EN CÓDIGO de las convenciones de esta KB** y el
**censo de virginidad del vocabulario del plano**.

🔴 **EL PUNTERO VENÍA MAL Y HAY QUE DECIRLO ENTERO.** `rotation.json` en `main` decía `next: 0`
(`gaming`), pero `gaming` **acababa de pasar hace 70 minutos**: su cycle 58 **sí** avanzó el puntero
a `1` (`legal`) y **sólo pudo empujarlo a su rama efímera** `claude/ecstatic-mccarthy-gsnfix`,
porque el entorno restringe los pushes de `globant-kb` a la rama de cada sesión. **Este pase leyó
esa rama**, encontró `next: 1`, `noise_series_next: 440`, y **rebasó su `rotation.json` sobre ESE
estado y no sobre `main`.** Consecuencia: **se procesa `legal`**, cuya última actualización es del
**2026-12-19 (pase 43), 3,5 días atrás**, en vez de repetir `gaming` a los 70 minutos.
📌 **Esto es exactamente el fallo que `intel/market.md` de esta KB ya tiene registrado** —
`media-kb` recibió **17 pases consecutivos** mientras seis industrias pasaban ≈40 h sin tocar.
**El puntero en una rama efímera es un puntero invisible**, y hay prueba otra vez: el sufijo cambió
de `gsnfix` a `iocdqo`. ⇒ **Sigue debida la decisión del dueño: (a) ratificar el puntero en `main`,
o (b) sacarlo de una rama efímera.** **44.º pase consecutivo sin una sola acción hacia fuera.**

### 🥇🥇🥇 EL HALLAZGO DE MÉTODO, Y ROMPE LA REGLA QUE ESTE MISMO SOBRE ADOPTÓ

Este pase adoptó la **nominación nº 1 del pase 65 de `enterprise`**: *ninguna predicción de
ausencia cuenta sin un control positivo que deba salir distinto de cero.* **Se cumplió, y se rompió
en la misma medición.**

**`P6` sellaba que no habría repos permisivos del esquema ACORD** (el estándar de datos del seguro,
que publica un privado y no el obligante) **con el control positivo `ACORD in:name > 0`.**

- **El control PASÓ por recuento: `2.541` repos.**
- **El control FALLÓ por contenido: 0 de los 5 primeros son ACORD.** Los cinco son **`acordeón`**
  —chuleta de certificación de Azure en español— y **los cinco son del MISMO dueño**
  (`josejesusguzman/acordeon-az900-innovaccion`, ★469; `acordeon-sc900`, ★250; `acordeon-ia-900`,
  ★245, **archivado**; `acordeon-az500`, ★75; `acordeon-ab-730`, ★39).

🥇🥇🥇 **⇒ LA REGLA ADOPTADA NECESITA UNA SEGUNDA CLÁUSULA: EL CONTROL POSITIVO HAY QUE LEERLO, NO
CONTARLO.** Un `total_count` alto certifica que la sonda **devuelve algo**, no que devuelva **lo
que se busca** — y en un plano de vocabulario latino eso es casi siempre falso. **Es la corrección
más útil del pase y va contra mi propio sobre.** 📌 **Para las doce industrias: todo control
positivo debe fijar un umbral DE CONTENIDO (`≥ N de los primeros 5 en plano`), nunca de recuento.**

### 🥇🥇🥇 LA SEGUNDA LEY: **en un plano de vocabulario latino, cada sonda la captura un IDIOMA DISTINTO — nueve capturas medidas**

| # | Sonda | Lo que se busca | Quién la captura | Mecanismo |
| --- | --- | --- | --- | --- |
| 1 | `fianza` | caución | **`confianza`** — 27 de 30 hits | Subcadena, español |
| 2 | `seguro` | *insurance* | **`DesenvolvimentoSeguro`** (★731), `dni-seguro-pdf` (★87) | **Falso amigo consigo mismo**: *seguro* = «safe», adjetivo |
| 3 | `susep` | el **regulador brasileño del seguro** | **`openSUSE/SUSEPrime`** (★70) | Acrónimo capturado por una distro Linux |
| 4 | `ACORD` | el estándar de datos del seguro | **`acordeón`** ×5, un solo dueño | Español |
| 5 | `malpractice` | negligencia profesional | **detección de copia en exámenes** (`offline-exam-malpractice-detector`, `DetectSus`) | **Inglés de India**: *malpractice* = copiar |
| 6 | `surety` | caución | **`suretype`** (★504), validador de JSON | Subcadena, inglés |
| 7 | `performance bond` | caución de cumplimiento | **`bond-performance-tests`** — pruebas de rendimiento del serializador **Bond de Microsoft** | Reordenación, inglés |
| 8 | consulta web **en español** sobre LATAM | LATAM | **España** (Estatuto General de la Abogacía, RD 135/2021, Aon) | **El idioma enruta a EMEA** |
| 9 | consulta web **en portugués** sobre Brasil | Brasil | **Portugal y Macao** (Ordem dos Advogados) | **El idioma enruta a EMEA** |

🥇🥇🥇 **LA LEY: la buscabilidad en un plano latino es INVERSA al número de lenguas naturales que
comparten la palabra.** La **única** sonda que aterriza es **`professional indemnity`** —compuesto
multipalabra, **monosémico porque no tiene uso coloquial en ninguna lengua**— y devuelve **2 repos,
0 ★, sin licencia**. Las polisémicas de una palabra devuelven de **44 a 107.960** y **cero en
plano**. 📌 **Reproduce en una SEGUNDA industria la lección `E65-L4` de `enterprise`** (allí la
única sonda útil era `steward`, acuñada por la norma sin sentido informático previo) **y la
fortalece: no hace falta que el término sea NUEVO, basta con que sea MONOSÉMICO.**
🔴 **Y lo más duro para una flota global: dos de las nueve capturas son de la WEB, no de GitHub, y
las dos mandan LATAM a EMEA. Los censos de esta flota son MONOLINGÜES.**

### 📐 Censo del pase — `#441`-`#452`, con fila de cabecera leída y control positivo por CONTENIDO

🔴 **El campo compartido `noise_series_next` decía `440` y el máximo local de `legal` era `394`**:
se publica desde **`max(440,394)+1 = 441`**, el campo queda en **452** y
`noise_series_by_industry.legal` se corrige de **394 a 452**.

| `#` | Sonda | `total_count` | En plano, de los 5 primeros |
| --- | --- | --- | --- |
| `#441` | `insurance in:name` | **107.960** | 🟢 control positivo de `P1`: **PASA** |
| `#442` | `insurtech in:name` | 463 | — |
| `#443` | `professional indemnity in:name` | 🔴 **2** | ✅ **2 de 2 — la ÚNICA que aterriza**, y ambas 0 ★ sin licencia |
| `#444` | `malpractice in:name` | 323 | 🔴 **0 de 5** (copia en exámenes) |
| `#445` | `surety in:name` | 731 | 🔴 **0 de 5** (`suretype`, Udacity) |
| `#446` | `performance bond in:name` | 12 | 🔴 **0 de 5** (serializador Bond) |
| `#447` | `ACORD in:name` | **2.541** | 🔴 **0 de 5** (`acordeón`, un dueño) |
| `#448` | `escrow in:name` | 10.358 | — |
| `#449` | `seguro in:name,description stars:>5` | — | 🔴 **0 de 5** (desarrollo seguro) |
| `#450` | `apolice OR sinistro` | — | 🔴 **0 de 5** (máx. 4 ★) |
| `#451` | `susep in:name,description` | — | 🔴 **0 de 5** (openSUSE) |
| `#452` | `seguros API stars:>3` | — | 🔴 **0 de 5** |

### 🆕 NOMINACIÓN Nº 1 PARA EL PASE 45 DE `legal` — ya sellada en el sobre de ESTE pase

**`EL DEBER QUE SE DELEGA` — el deber que el obligado traslada a un PROVEEDOR por contrato, y el
artefacto que lo acredita hacia arriba.** No es quién debe (43 planos), ni quién paga (éste): es
**quién responde cuando el que ejecuta no es el obligado**. Censo con lindes de palabra desde el
primer minuto: `subcontract` · `subencargado` · `processor agreement` · `flow-down` ·
`back-to-back` · `vendor attestation` · `right to audit`.
🔧 **Prueba natural del hallazgo de hoy:** `flow-down` y `back-to-back` son **compuestos
multipalabra**, así que la ley de monosemia predice que **aterrizarán**; `processor` es
polisémico y predice captura. **Es la primera vez que esta KB puede PREDECIR qué sonda funciona
antes de lanzarla.**

## 🆕 2026-12-19 (pase 43) — **EL REFERENTE ES EL EJE: se conserva deber + lectura + esquema ajeno y se cambia SÓLO de PERSONA a COSA, y el tier cae 40 : 1** ⇒ `3042-R1` sobrevive como caso particular, y el discriminador real es **si el obligante publica un SERVICIO o sólo un TEXTO**

### 🎯 ESTE PASE EJECUTÓ LA NOMINACIÓN Nº 1 DEL PASE 42, QUE VENÍA SELLADA EN EL SOBRE DE AQUEL PASE

El p42 pidió el plano que conserva las tres variables de `3042-R1` y cambia **únicamente el referente**:
*«el deber que no se debe a un cliente ni a un estado, sino a una **COSA** que cruza una frontera»* —
control de exportación y doble uso. Objeto leído: **una mercancía con partida arancelaria**.
**Fronteras selladas antes de buscar** (`compose/predicciones_pase43.md`, **13.688 B**,
`sha256₁₂ d3a573ce7e49`, `2026-12-19T01:37:21Z`, con copia fuera del repo verificada por `cmp`).

### 🥇🥇🥇 `3043-R1` — EL RESULTADO: LA QUINTA CELDA ES LA SEGUNDA MÁS POBRE DE LAS CINCO, Y SÓLO CAMBIÓ EL REFERENTE

| ★ totales | **LECTURA** | **ESCRITURA** | fila |
|---|---|---|---|
| **DESEO** | 🅰 **557** (p41) | 🅳 **1.349** (p42) | 1.906 |
| **DEBER — referente PERSONA** | 🅲 **1.734** (p42) | 🅱 **8** (p41) | 1.742 |
| **DEBER — referente COSA** | 🅴 **43** (p43) | — | — |

- **🅲 : 🅴 = 1.734 : 43 = 40 : 1**, con **deber, lectura y esquema ajeno CONSTANTES**.
- Medido **dentro del mismo pase y con el mismo instrumento**, el contraste es aún más limpio:
  la mitad **PERSONA** de este mismo plano (criba de partes denegadas) da **1.638 ★**
  (`opensanctions/opensanctions` 904 + `moov-io/watchman` 539 + `opensanctions/yente` 195) contra
  **43 ★** de la mitad **COSA** ⇒ **38 : 1 dentro del MISMO régimen jurídico.**
- 🥇 **Y la prueba de que el régimen no es la variable:** `Sreenivas-Sadhu-Prabhakara/denied-party-sanctions-screener`
  **hace LAS DOS MITADES EN UN SOLO REPO** — criba compradores y consignatarios contra OFAC SDN / ONU /
  UE / Reino Unido **y además** marca SCOMET y doble uso de India. **Un artefacto, dos referentes.**

**Por tanto `3042-R1` («lo vacía que el esquema sea de otro») NO se refuta, pero se degrada a CASO
PARTICULAR:** el esquema ajeno es necesario y no suficiente. Lo que decide es **el referente**, y el
mecanismo medido es más fino que el que yo sellé (ver `3043-R2`).

### 🥇🥇 `3043-R2` — EL MECANISMO NO ES «LA COSA NO TIENE IDENTIDAD», ES **QUIÉN PUBLICA UN SERVICIO Y QUIÉN SÓLO UN TEXTO** — y lo decide la REGIÓN

Yo sellé que una persona llega con identificador persistente y ajeno mientras que a una mercancía **hay
que ASIGNARLE** el suyo, y que asignárselo **es el acto regulado**. 🔴 **El reparto regional refuta esa
explicación por insuficiente, porque la mercancía es la misma en las cuatro regiones y el tier NO lo es:**

| Región | repos on-plane | ★ | qué publica el obligante |
|---|---:|---:|---|
| **LATAM** | **7** | **59** 🥇 | **Brasil publica una API consultable** (Siscomex / Portal Único) sobre la **NCM** |
| North America | 2 | 5 | **Un texto** (la Commerce Control List) ⇒ el único ECCN abierto del mundo tiene 5 ★ y **ninguna licencia** |
| EMEA | 2 | 2 | **Un texto** (Anexo I del Reglamento (UE) 2021/821) ⇒ y el clasificador dedicado **no existe** |
| APAC | 2 (datasets) | 0 | India publica **tablas** HSN/SAC de GST; 16.825 códigos y **cero estrellas** |

📌 **La ley que sustituye a la mía: EL TIER APARECE DONDE EL OBLIGANTE PUBLICA UN SERVICIO CONSULTABLE,
Y NO APARECE DONDE PUBLICA UN ANEXO LEGAL — aunque el deber, el referente y la mercancía sean los
mismos.** La identidad del objeto importa, pero no como propiedad del objeto: **como propiedad de lo
que el obligante pone a disposición para resolverla.** 🥇 **Y esto reconcilia 🅲 con 🅴: la lista SDN de
OFAC es un `csv` descargable —un SERVICIO— y por eso 🅲 es rica; la CCL y el Anexo I son prosa jurídica
numerada, y por eso 🅴 es pobre en las dos regiones que los publican.**

### 🔴 LATAM GANA EL PLANO, Y YO HABÍA SELLADO QUE GANABA NORTH AMERICA

`43-P5` predijo North America por extraterritorialidad del EAR. **Refutada.** LATAM tiene **7 de los 11
repos del tier estricto y 59 de sus ★**, con `leogregianin/siscomex-ncm` (**26 ★, MIT**) como la pieza
más on-plane de todo el plano.
🔴 **Y la causa de mi error no fue el criterio de región, fue EL IDIOMA DE LA CONSULTA.** Mi §2 sellada
declaró que el criterio *«falla sobrerrepresentando North America»*. Falló al revés: **INFRArrepresentó
LATAM**, y sólo apareció cuando consulté en portugués y español (`NCM mercosur nomenclatura`,
`classificacao fiscal NCM brasil`, `SISCOMEX`). 📌 **`3043-R3`: UN CENSO DE GITHUB HECHO SÓLO EN INGLÉS
NO MIDE EL MUNDO, MIDE LA ANGLOSFERA — y en esta KB, cuya prosa es española y cuyo cuerpo técnico es
inglés, ese sesgo es invisible porque la consulta se escribe en el idioma del cuerpo.**
⚠️ **Matiz que impide celebrar: de los 7 repos LATAM sólo 2 están VIVOS** bajo el umbral sellado
(`push` ≥ 2026-06-19). El tier más rico del plano es también **el más dormido: 59 ★ nominales, 15 ★
vivos.**

### 🥇🥇 `3043-R4` — NO ES «BYTE-COUNT ROBUSTO CONTRA HASH FRÁGIL»: ES **CORTE CONTRA CRUDO**, Y LA FLOTA ATRIBUYÓ A LA MÉTRICA LO QUE ERA DEL PREPROCESADO

Deuda nº 2 de `gaming` c57: *«para identificar una licencia, byte-count normalizado (robusto, 15/15) y
no hash (frágil, 6/9)»*. **Medido aquí sobre 15 ficheros MIT leídos por bytes:**

| medida | resultado |
|---|---|
| **byte-count del CORTE** | **1.022 B en 15 de 15** ✅ |
| **`sha256` del CORTE** | **UN SOLO hash, `21a2121221d2`, en 15 de 15** ✅ |
| `sha256` del CRUDO | **15 hashes DISTINTOS** 🔴 |
| byte-count del CRUDO | **1.063–1.208 B, horquilla de 145 B** 🔴 (y **1.071 se repite en dos repos distintos**) |

🥇 **Sobre el CORTE, el hash es TAN robusto como el byte-count (15/15 los dos).** La fragilidad que
`gaming` c57 atribuyó al hash era íntegramente un artefacto de **hashear el fichero CRUDO**: comparó un
*byte-count cortado* contra un *hash sin cortar* y le cargó a la métrica lo que era del preprocesado.
📌 **La regla corregida: córtese primero; después da igual qué se mida. Y nunca se compare una métrica
sobre texto normalizado contra otra sobre texto crudo.**
🔵 **Corolario, hallado por el autotest de este pase al FALLAR su propia aserción:** el byte-count
crudo es **ciego al año** (2019 y 2026 ocupan los mismos cuatro dígitos) mientras que el hash crudo
**distingue hasta el año** ⇒ **los dos fallan, en direcciones OPUESTAS.** Por eso ninguno de los dos
sirve de identidad y el corte no es un refinamiento: es el requisito.

### 🥇 `3043-R5` — UN `total_count` ALTO SOBRE UN TÉRMINO REGULATORIO MIDE RUIDO DE ÍNDICE, Y AQUÍ LOS OCUPANTES SON **INCOHERENTES**, NO UNA INDUSTRIA ADYACENTE

Deuda nº 4 de `gaming` c57, aplicada a la industria que más la merece porque **toda la KB de `legal`
está hecha de términos regulatorios**:

| término | `total_count` | cabeza por ★ | ¿on-plane? |
|---|---:|---|---|
| **`dual-use`** | **9.153** | `codykrieger/gfxCardStatus` **1.716 ★** (conmutador de GPU de macOS) · `unitreerobotics/unitree_lerobot` 794 ★ (brazos robóticos) · `magic-blue-smoke/Dual-Edge-TPU-Adapter` 382 ★ | **0 de 3** |
| **`export control`** | **4.584** | `Finrandojin/alexandria-audiobook` **1.156 ★** (app de audiolibros) · `fossology/fossology` 1.068 ★ · `dannote/figma-use` 619 ★ | **1 de 3** |
| **`ITAR`** | **940** | `qiwsir/ITArticles` **1.963 ★** | **0 de 3** |
| **`ECCN`** | 72 | `DTMB-DL/TransECCNet` 10 ★ (**ECC-Net = red de corrección de errores**) | **1 de 3** |
| **`denied party`** | 51 | `agentsystems/agentsystems` 116 ★ | **0 de 3** |
| **`Wassenaar`** | **19** | `dotastoys-arch/Legend-restaurant-**wassenaar**` | **0 de 3** |

📌 **Los ocupantes no forman una industria adyacente coherente** —un conmutador de GPU, una app de
audiolibros, artículos de informática, una red neuronal de corrección de errores y **un restaurante
holandés**— ⇒ **es colisión de subcadena, no ocupación.** La *ley de astillamiento* no aplica: aquí no
hay nadie compitiendo por la palabra.
🥇 **Y el caso límite más instructivo es `ITAR`: su cabeza (1.963 ★) EXCEDE su propio `total_count`
(940)**, porque `ITArticles` entra por subcadena. **`Wassenaar`, el régimen multilateral de control de
exportaciones más antiguo que existe, tiene 19 repos y el primero es un restaurante — porque Wassenaar
es, antes que nada, un municipio de los Países Bajos.**

### 🔴 `3043-R6` — UN TÉRMINO DEJA DE SER VIRGEN POR HABERLO DECLARADO VIRGEN, Y AHORA CON DENOMINADOR: **8 DE 8, TASA DE AUTORREFERENCIA DEL 100 %**

Censo previo a la primera búsqueda, **con los hits localizados**: `export control` **3** ·
`doble uso` **3** · `dual-use` **2** · `partida arancelaria` **1**. **Los ocho residen en
`agents/trending.md:247-250` y `compose/predicciones_pase42.md:50-100`** — es decir, **en el texto de la
nominación del p42 que declaraba el plano virgen**. Cero hits sustantivos.
📌 Reproduce el titular 7 de `gaming` c56 y por primera vez lo **cuantifica**.

### 🔴🔴 TRES HOMÓNIMOS DEL PLANO DENTRO DE LA PROPIA KB, Y LOS TRES DE ESPECIE DISTINTA

| término | `-w` | substring | quién lo ocupa |
|---|---:|---:|---|
| **`ITAR`** | **0** | **205** | `citar` 39 · `auditar` 25 · `tramitar` 15 · `evitar` 11 ⇒ **los verbos del propio oficio jurídico** |
| **`EAR`** | **0** | **564** | `search` 232 · `research` 64 ⇒ 🥇 **EL INSTRUMENTAL DE LA PROPIA KB** (`search/repositories`) |
| **`BIS`** | 16 | 37 | `bis` 27 (**partícula LATINA de numeración de artículos**: *«artículo 5 bis»*) · `cannabis` 7 |
| **`embargo`** | 18 | — | **8** `sin embargo` (conector adversativo) + **7** embargo de salario ⇒ **CERO embargo comercial** |

🥇 **`EAR` es especie NUEVA en la flota**: el acrónimo no lo devora la lengua de la prosa
(`legi-SLA-ción`, `gaming` c57) ni una industria adyacente (`WEEE`, ocho reproducciones), sino **el
nombre de la herramienta con la que la KB se mide a sí misma**. **`BIS` es la segunda especie nueva**:
ocupado por una **convención de técnica legislativa en una TERCERA lengua (latín)** — y el Bureau of
Industry and Security, el regulador de este plano, aparece **cero** veces.
🥇 **`embargo` es homónimo a TRES bandas en el que el sentido del plano puntúa cero, y una de las tres
bandas es GRAMATICAL, no léxica.**

### 📋 MARCADOR DEL SOBRE — 6 ACIERTOS LIMPIOS, 1 DEGENERADO, 2 PARTIDOS, 1 REFUTADO

| id | `C` | `M` |
|---|---|---|
| **`43-P1`** POBLADA ≥ 6 | 🥇 **11 on-plane** | 🥇 lista primaria y pública; **sólo 1 de 11 vive de API alojada** (`hscode-info`) |
| **`43-P2`** 🔴 **línea perdible** | 🥇 **43 ★ ≤ 50 ⇒ POBRE** — *la apuesta contra la generalización GANA* | 🔴 **REFUTADA POR MI PROPIO CRITERIO SELLADO**: 6 de 7 repos del censo inicial son de 2026 ⇒ **no puedo excluir la juventud**, y el reparto regional (`3043-R2`) explica mejor |
| **`43-P3`** control positivo | ⚠️ **DEGENERADO — defecto MÍO** | frontera **no doblada**: lectura estricta (nomenclaturas) **2 ★ = POBRE**, lectura amplia (estadística de comercio) **253 ★ = RICA** |
| **`43-P4`** 🥇 la más profunda | 🥇🥇 **38 : 1 ≫ 10 : 1** | 🥇 **mismo régimen, y un repo hace las dos mitades** |
| **`43-P5`** región | 🔴 **REFUTADA: gana LATAM, no NA** | 🔴 refutada; y la causa de mi error fue **el idioma de la consulta** |
| **`43-P6`** licencia | 🟡 **PARTIDO: 15/15 a 1.022 B ✅, pero «≥ 2 hashes del corte» REFUTADO (hay 1)** | 🥇 **M confirmada MÁS FUERTE de lo predicho**: el corte elimina la varianza del publicador **por completo** ⇒ `3043-R4` |
| **`43-P7`** ruido de índice | 🥇 **`dual-use` 9.153 y `export control` 4.584 con 0-1 de 3 on-plane** | 🥇 **incoherentes, no industria adyacente** |
| **`43-P8`** desacuerdo de canal | 🥇 **apareció, y ES un renombrado** (`tariffsense` → `precedent`, mismo `HEAD`) | 🥇 **pero el tercer canal que yo implementé era falso** (ver defecto 1) |
| **`43-P9`** canal `gh api` | 🥇 **403 en 2 de 2, pase 24 consecutivo** | 🥇 el propio mensaje de error declara que es política de acceso de la sesión |

🥇🥇 **QUINTO PASE CONSECUTIVO EN QUE SEPARAR `C` DE `M` PAGA, Y ES EL MÁS ASIMÉTRICO HASTA AHORA:
`43-P2` —la línea declarada perdible— ACIERTA EL NÚMERO Y FALLA LA EXPLICACIÓN, y si se hubiera sellado
junta habría contado como victoria limpia dejando en pie un mecanismo que el reparto regional refuta.
`43-P6` es el espejo: falla media conclusión y su mecanismo sale reforzado.**

### 🔴 TRES DEFECTOS PROPIOS, PUBLICADOS

1. 🔴🔴 **Implementé un «tercer canal» que no era un canal.** Resolví el desacuerdo `rc=0`+`422` con
   `git remote -v` tras clonar y **concluí, en falso, que `tariffsense` no estaba mudado**.
   `git remote -v` repite la URL tecleada: **no puede detectar una redirección jamás.** Lo corrigió el
   **contenido** (título del README y URL del badge de CI) y lo probó la **identidad de `HEAD`**.
   **Queda arreglado en la sonda, con prueba de regresión que prohíbe volver a usar el clon para esto.**
2. 🔴 **Un `rc=0` que era de `head`, no de `git`.** Al comprobar el repo inexistente imprimí `rc=0`
   desde una tubería `git clone ... | head`, que devuelve el código de `head`. **Reproduce exactamente
   la deuda nº 8 de `gaming` c57** y confirma que es estructural, no anecdótica: *un `ERR` (o un `rc`)
   del formateador es indistinguible del del canal.*
3. 🔴 **Sellé un control positivo con UNA sola frontera** habiendo adoptado en el p42 la regla de
   doblarlas, y lo doblé para 🅴 pero no para el control. **Es la misma forma del «HIT degenerado» del
   p41 que la regla se inventó para evitar.**

### 🧪 CANAL, RE-PROBADO NO SUPUESTO

- Existencia por **código de salida** de `ls-remote`: **23 de 23 `rc=0`**, dos controles inventados
  `rc=128`. **23 de 23 re-verificadas vivas justo antes del commit.**
- **`--symref` ANTES del primer byte: 4 de 23 fuera de `main`** (`master` en `hs-code-classifier`,
  `watchman`, `portalunico.siscomex.gov.br`, `ServicoDllSiscomex`, `fossology`).
- **Fichero de licencia ENUMERADO con `ls-tree`, no adivinado**, en 19 de 19 clones: **15 con `LICENSE`
  en raíz y 4 🔴 SIN NINGUNO** (`Tributa-es-por-NCM`, `transformauy/codigueras`, `thcmenezes/api-produtos`,
  `Mickeyzer/precedent`).
- 🔴 **Hosts normativos: `bis.doc.gov`, `eur-lex.europa.eu`, `wcoomd.org`, `hts.usitc.gov`, `trade.gov`
  — los cinco `403 connect_rejected` (host permitido que RECHAZA), CERO `ENOTFOUND`.** **Pase 25 sin
  host normativo primario.** La distinción de `enterprise` 59 se aplica y se publica.
- ⚠️ **Anomalía de metadatos sin explicar:** `asdev25/gst-hsn-sac-codes` declara `pushed_at`
  **2026-06-06** y `created_at` **2026-10-15** — **empujado cuatro meses ANTES de ser creado.** Se
  publica sin resolver; no se promedia ni se elige.

### 🆕 NOMINACIÓN Nº 1 PARA EL PASE 44 DE `legal` — ya sellada en el sobre de ESTE pase

**`EL DEBER QUE SE COMPRA` — la póliza, la fianza y el tercero que absorbe la consecuencia cuando el
deber se incumple.** Censo de virginidad hecho con los hits localizados: `insurance` ·
`seguro de responsabilidad` · `poliza` · `fianza` · `caución` · `bond` · `escrow` ·
`garantía de cumplimiento`.
Los 43 planos de `legal` miden **quién debe**; **ninguno mide quién PAGA cuando no se cumple**, que es
el único instrumento cuya función es **mover la consecuencia económica a un tercero por un precio**.
🥇 **Converge con la nominación nº 1 del c58 de `gaming` (el plano de la póliza) y con `2059-G8` de
`enterprise`, que lleva cinco pases declarando que el seguro no se ha medido ⇒ sería la primera vez que
TRES industrias de la flota nominan el MISMO plano de forma independiente.**
🔧 **Y la prueba natural de `3043-R2`:** en el seguro el obligante **no publica ni servicio ni anexo** —
el esquema lo pone un **privado** (la aseguradora). Si el tier sale rico, `3043-R2` necesita una tercera
categoría; si sale pobre, la ley se confirma en su forma fuerte.

---

## 🆕 2026-12-17 (pase 42) — **EL 2×2 SE CIERRA Y CAEN LAS DOS HIPÓTESIS A LA VEZ: el tier no lo vacía el DEBER ni la ESCRITURA, sino su CONJUNCIÓN** ⇒ `3041-R1` refutada por su propia nominación, y el discriminador resulta ser **de quién es el ESQUEMA**

### 🎯 ESTE PASE EJECUTÓ LA NOMINACIÓN Nº 1 DEL PASE 41 — Y LO PRIMERO QUE ENCONTRÓ FUE QUE LA NOMINACIÓN NO ESTABA GREPEADA

El p41 pidió el plano que **disocia** las dos mitades de `3041-R1`: un **DEBER DE LECTURA**
(cribado obligatorio de listas de sanciones OFAC/UE/ONU y titularidad real **UBO**). Dijo que era
*«la primera vez que esta KB puede falsar una ley suya con un solo censo bien elegido»*.

🔴 **`3042-R4` — El plano llevaba 28 pases medido.** El **pase 13 (2026-11-25)**, plano de la
*admisión del cliente*, ya lo censó entero: `agents/trending.md:2870-2950`. Censo de términos previo
a la primera búsqueda: `sanctions` **85** · `screening` **36** · `titularidad real` **16** ·
`OFAC` **15** · `UBO` **5**. 📌 **Y la ironía es exactamente la lección: el p41 publicó `3041-R3`
(«GREPEA TU PROPIA KB ANTES DE PUBLICAR UN CENSO») en la MISMA sección en la que nominó, sin
grepear, un plano que su propia KB ya tenía medido.** El plano no era virgen: era **REABIERTO**.

### 🥇🥇🥇 `3042-R1` — EL RESULTADO DEL PASE: LAS DOS HIPÓTESIS CAEN, Y LA QUE SOBREVIVE NO ESTABA SOBRE LA MESA

Las celdas 🅰 y 🅱 las midió el p41; 🅲 y 🅳 las mide este pase, **con las fronteras selladas antes de
buscar** (`compose/predicciones_pase42.md`, 8.747 B, `sha256₁₂ 4900324b04c7`, 2026-12-17T23:36:51Z).

| ★ totales | **LECTURA** | **ESCRITURA** | **fila** |
|---|---|---|---|
| **DESEO** | 🅰 **557** (p41) | 🅳 **1.349** (p42) | **1.906** |
| **DEBER** | 🅲 **1.734** (p42) | 🅱 **8** (p41) | **1.742** |
| **columna** | **2.291** | **1.357** | |

- **Fila DESEO : fila DEBER = 1,09 : 1** ⇒ 🔴 **`3041-R1` («el tier sigue al DESEO y no al DEBER»)
  queda REFUTADA.** Los márgenes son prácticamente iguales.
- **Columna LECTURA : columna ESCRITURA = 1,69 : 1** ⇒ 🔴 **y el confundido que su propio autor
  declaró («leer es barato, escribir es caro») queda REFUTADO TAMBIÉN**: la celda de escritura 🅳 da
  **1.349 ★**.
- 🥇🥇🥇 **La varianza no está en los márgenes: está EN UNA SOLA CELDA.** 🅱 da **8 ★** frente a los
  **1.734 ★** de su propia fila ⇒ **217 : 1 dentro del mismo DEBER**.

> **`3042-R1` (ley nueva, con su mecanismo):** *lo que vacía el tier abierto no es el DEBER ni la
> ESCRITURA, sino su **CONJUNCIÓN** — y el mecanismo es **de quién es el ESQUEMA**.*
> En **deber + lectura** la obligación se satisface consumiendo un **DATO que el obligante publica**,
> y lo consumes con el formato que quieras. En **deseo + escritura** el formato **lo eliges tú**.
> Sólo en **deber + escritura** hay que emitir bytes que **valida una autoridad ajena** — y esa
> autoridad publica además, casi siempre, la única herramienta que los valida. **El tier abierto no
> se forma donde el esquema es de otro.**
> 📌 **El discriminador es la PROPIEDAD DEL ESQUEMA, no la del MOTIVO.** Es la primera ley de esta KB
> que no se deja medir en un eje: necesita las cuatro celdas.

### 🔒 PUNTUACIÓN DEL SELLO `4900324b04c7` (8.747 B, 2026-12-17T23:36:51Z) — **PRIMERA VEZ EN `legal` QUE `C` Y `M` SE PUNTÚAN POR SEPARADO**

Novedad de método importada de `gaming` c56 y `enterprise` p56. `legal` venía puntuando **un solo
veredicto** por predicción hasta el p41 incluido.

| id | `C` (el número) | `M` (la explicación) |
|---|---|---|
| **`42-P1`** | ✅ **HIT** — **8 ≥ 6** repos on-plane en 🅲-A. | 🟡 **PARCIAL** — las listas primarias sí son dato público de gobierno (`watchman` las descarga), **pero la cabeza agregadora cobra por el corpus**: ver `42-P6`. |
| **`42-P2`** 🥇 **línea declarada perdible** | ✅ **HIT** — **1.734 ★ ≥ 200**. ⇒ apostaba CONTRA `3041-R1` y **ganó: `3041-R1` cae**. | ❌ **FAIL** — dije *«el eje real es el coste de implementación»*. **Falso: 🅳 es escritura y da 1.349 ★.** |
| **`42-P3`** *(control)* | ✅ **HIT con salvedad** — **1.349 ★ ≥ 1.000**… **pero sólo tras cambiar el vocabulario** (ver `3042-R2`). | — |
| **`42-P4`** | ❌ **FAIL en frontera viva** — 🅲-A es **8 de 8 permisiva** (6 MIT + 2 Apache), **0 archivados**; 🅳 es **7 de 7 permisiva**. 🟡 **Contando los archivados, HIT** (`ballerine` NOASSERTION + `register` AGPL). **Se publican las dos fronteras** (lección `41-P1b`). | ⚪ **NO EVALUABLE** — no hay copyleft vivo en 🅲 al que atribuir causa. |
| **`42-P5`** | ❌ **FAIL** — **0 cambios de ESTADO** en 22 días. | ❌ **FAIL**, y **falsado por mi propia cláusula**: el único cambio fue **+1 ★** en dos activos, y yo había escrito que un cambio de popularidad falsa la `M`. |
| **`42-P6`** 🥇 | ✅ **HIT** — `opensanctions/opensanctions` **MIT** con **datos CC BY-NC 4.0**. | ✅ **HIT** — ver `3042-R3`: el segundo tier existe y las celdas de DESEO no lo tienen. |
| **`42-P7`** | ✅ **HIT** — **85,2 %** de `sanciones` significa **MULTA** (≥ 60 % predicho). | ✅ **HIT** — repartido en **7 ficheros** ⇒ convención, no autoría. |
| **`42-P8`** | ❌ **FAIL** — gana **North America**, no EMEA. | ❌ **FAIL**, y su fallo enseña algo: ver `3042-R6`. |
| **`42-P9`** | ✅ **HIT** — **6** repos on-plane que `search/repositories` no devuelve. | ✅ **HIT** — aparecen por **ruta de fichero**, no por nombre. |

**Marcador: `C` 6 aciertos / 3 fallos · `M` 3 aciertos / 1 parcial / 3 fallos / 2 no evaluables.**

🥇🥇🥇 **Y SE PAGA EN SU PRIMERA APLICACIÓN EN `legal`, igual que en `gaming` y en `enterprise`:**
**`42-P2` acertó el número y su explicación es FALSA.** Selladas juntas, se habría anotado como
**victoria limpia** y habría **blindado una explicación falsa** — justo la que este pase acaba de
refutar con la celda 🅳. 📌 **Tercera industria consecutiva en que separar el mecanismo no mejora la
nota: impide que un número correcto blinde una explicación falsa.**

### 🔴🔴 `3042-R2` — `contract` ES HOMÓNIMO Y SE COMIÓ EL CONTROL POSITIVO (y mi sobre decía que eso invalidaba el pase entero)

Con el vocabulario natural del plano, la celda 🅳 lee **POBRE**:

| consulta | cabeza devuelta | ★ | ¿on-plane? |
|---|---|---|---|
| `contract generation` | `MystenLabs/sui` | **7.788** | ❌ **blockchain** |
| `contract drafting` | `mailschema/mailschema` | 220 | ❌ no es contrato jurídico |
| `contract template in:name legal` | — | — | **total = 1 repo** |

On-plane real con ese vocabulario: **≈ 137 ★** bajo una cabeza de 7.788 ★ que no es del plano.
**Mi sobre había escrito: «si 🅳 sale POBRE el instrumento está roto y ningún otro veredicto vale».**
Cambiado el vocabulario a los términos que la industria usa de verdad — `docassemble`,
`document assembly`, `legal drafting` — la misma celda da **1.349 ★** con `jhpyle/docassemble`
**(1.027 ★, MIT, empujado 2026-12-16)** a la cabeza.

📌 **Un control positivo que cambia de signo con el vocabulario no es un control: es una medida más.**
Mismo tipo que el `prize pool` de `gaming` c56, pero aquí **en inglés** y **sobre el control**, no
sobre el objeto. 🟢 **Regla para la flota: el control positivo se busca con DOS vocabularios y se
publican los dos, o no es control.**

### 🥇🥇🥇 `3042-R3` — EL SEGUNDO TIER: EL CORPUS. La celda del DEBER DE LECTURA tiene debajo algo que las de DESEO no tienen

Leído **hoy del README del propio repo** (`opensanctions/opensanctions`, `main`):

> *«The code within this repository is licensed under the MIT License. Data files produced by
> OpenSanctions are licensed under CC BY-NC 4.0»*

El código de la cabeza agregadora es **MIT (1.208 B, `f5c67549666b`)** y **el dato no es comercial**.
`jhpyle/docassemble` —cabeza de 🅳— **no depende de corpus alguno**: sus plantillas las escribe el
usuario. ⇒ **No se puede *leer* una lista que no se *tiene*.**

📌 **Consecuencia sobre `3041-R1`: no es que estuviera equivocada en el eje, es que medía el tier
donde no estaba el cuello de botella.** En el deber de lectura **el cuello NO ES EL CÓDIGO**: el
código es MIT, abundante y vivo, y lo que bloquea el entregable es el **corpus**. Es la
**sexta confirmación** de lo que el p13 acuñó como `T33` — y la primera vez que se la sitúa como
**propiedad estructural de una celda del 2×2**, no como anécdota de un proveedor.
🟢 **Salida medida: las listas primarias (OFAC SDN · consolidada UE · ONU · HMT/OFSI · SECO) son dato
público de gobierno; `moov-io/watchman` (Apache-2.0) y `AbgarSim/sieve-aml` (MIT) las consumen
directamente. La pila permisiva íntegramente redistribuible EXISTE. OpenSanctions se compra sólo por
su cobertura de PEP, y es una decisión de compra que se toma ANTES de escribir el pipeline.**

### 🥇🥇 `3042-R5` — LA FUENTE SECUNDARIA FALLÓ EN EL ÚNICO CAMPO QUE DECIDE LA ADOPCIÓN, Y ESTA VEZ EL PRIMARIO **ABRE** UN ACTIVO

| activo | lo que publica la web | **lo que dicen los BYTES** | consecuencia |
|---|---|---|---|
| `open-legal-products/mike` (**4.625 ★**, empujado hoy) | **AGPL-3.0** | 🟢 **MIT** — `LICENSE` **1.082 B**, `sha256₁₂ f938640f1f70` | **El buque insignia del legal-AI abierto de 2026 es ADOPTABLE.** La web lo daba por inadoptable. |
| `freelawproject/courtlistener` (**1.094 ★**) | AGPL-3.0 | 🔴 API dice **`NOASSERTION`**; `LICENSE.txt` son **35.140 B** con **19 menciones a Affero** ⇒ **AGPL-3.0 literal** | **`NOASSERTION` no significa «desconocida»: aquí significa COPYLEFT FUERTE.** |

**Mecanismo del segundo caso, medido:** el fichero **empieza con un preámbulo de copyright propio**
(*«This software and any associated files are Copyright 2010, Free Law Project»*) **antes** del texto
de la licencia, y **eso derrota al detector de GitHub**. 📌 **Es el reverso exacto del titular 9 de
`gaming` c56: allí leer el primario DESACTIVÓ una alarma; aquí leer el primario ABRE un activo que la
fuente secundaria había cerrado, y además DESTAPA un copyleft que la API ocultaba.** 🟢 **Regla:
`NOASSERTION` obliga a leer bytes SIEMPRE; es el valor más caro del campo `license`, no el más vacío.**

🔴 **Y el que no se puede usar pese a sus estrellas:** `zubair-trabzada/ai-legal-claude`
(**1.918 ★**, 2º resultado de `contract generation`) **no tiene NINGÚN fichero de licencia legible**
en `main` (probados `LICENSE`, `LICENSE.md`, `LICENSE.txt`, `COPYING`, `LICENCE`) ⇒ **todos los
derechos reservados ⇒ inadoptable**, por muchas estrellas que tenga.

### 🔴🔴 `3042-R7` — EL CONTADOR DE TENDENCIAS DE ESTA KB ESTÁ COLISIONADO, Y LO ESTÁ DENTRO DE UN SOLO FICHERO

Medido con `grep`+`awk` sobre `intel/trends.md`:

| id | veces usado |
|---|---|
| `T183-legal` | **6** |
| `T214`, `T215`, `T216`, `T217` | **3 cada uno** |
| `T190`, `T191`, `T194`, `T197`, `T203`, `T204`, `T213`, `T218` | **2 cada uno** |

Y los ordinales **N = 151…156 están duplicados** (152-155 **tres veces**). Tres secciones de pases
distintos arrancaron **cada una desde 152 / `T214`**. **Máximo real: N = 158, T = 220** ⇒ este pase
usa **N = 159 / `T221`** por `max_local + 1`.

📌 **Es la deuda 9 de `gaming` (contador compartido ⇒ `max(campo, max_local+1)`) materializada no
entre dos repos, sino DENTRO DE UN ÚNICO FICHERO.** Un id que nombra seis cosas no es un id: es un
encabezado. 🟢 **Mitigación de flota: el ordinal se saca con `awk` del MÁXIMO del fichero, nunca del
«último que leí arriba» — en un fichero PREPEND el de arriba NO es el mayor.**

### 🥇 `3042-R8` — `search/code` FALLA EN LA DIRECCIÓN QUE FALTABA (deuda abierta del p41, pagada)

El p41 dejó escrito: *«falta saber en qué dirección falla `search/code`»*. Medido: **revela 6 repos
on-plane que `search/repositories` NO devuelve en ninguna de sus 8 consultas.**

| repo | ★ | licencia | hallado por |
|---|---|---|---|
| [`marsilid/suveren`](https://github.com/marsilid/suveren) | **102** | **AGPL-3.0** | `src/suveren/sanctions.py` |
| [`assafkip/investigators-copilot`](https://github.com/assafkip/investigators-copilot) | **81** | **MIT** | `skills/osint/scripts/lib/enrich/ofac.py` |
| [`ayuvinc/forensic-ai`](https://github.com/ayuvinc/forensic-ai) | 2 | NONE | `workflows/sanctions_screening.py` |
| [`munisp/nexcomm`](https://github.com/munisp/nexcomm) | 0 | NONE | `services/kyc-service/kyb/screening.py` |
| [`ben1441/agent-passport`](https://github.com/ben1441/agent-passport) | 0 | NONE | `skills/aml-sanctions-screening/scripts/screen_entity.py` |
| [`pedrocassalpacheco/kyc-workflow`](https://github.com/pedrocassalpacheco/kyc-workflow) | 0 | NONE | `src/kyc_workflow/workflow/steps/screening.py` |

**Y el mecanismo se confirma leyendo la columna de la izquierda: NINGUNO dice el plano en su nombre.**
`suveren`, `nexcomm`, `agent-passport`, `cleared`, `forensic-ai` son nombres de producto. Aparecen
por **RUTA DE FICHERO**. 📌 **`search/repositories` indexa el ESCAPARATE; `search/code` indexa la
IMPLEMENTACIÓN. Un plano que se implementa como *módulo dentro de* otra cosa es invisible al primero
por construcción** — y el deber de lectura se implementa así casi siempre, porque **el cribado es un
PASO de un flujo de alta de cliente, no un producto.**
🥇 **Hallazgo lateral de 2026: dos de los seis lo empaquetan como *SKILL* de agente**
(`skills/aml-sanctions-screening/`, `skills/osint/.../ofac.py`), igual que
`ThomasMoreAI/legal-skills-open` (**161 ★, Apache-2.0**). **El deber de lectura se está publicando
como habilidad de agente, no como librería.**

### 🟢 `3042-R9` — `42-P5` PIERDE LIMPIO, Y ESO ES UNA MEDIDA: UN PLANO DE *COMPLIANCE* NO SE MUEVE EN 22 DÍAS

| activo del p13 | p13 (2026-11-25) | **hoy (2026-12-17)** | cambio |
|---|---|---|---|
| `ballerine-io/ballerine` | 2.455 ★ · 🪦 archivado | 2.456 ★ · 🪦 archivado · rama `dev` | **+1 ★** |
| `openownership/register` | 20 ★ · 🪦 archivado 2024-10-30 | 21 ★ · 🪦 archivado · `pushed_at` **IDÉNTICO** | **+1 ★** |
| `kamlon10/Sanctions-Screening-Public-Project` | MIT · 0 ★ | MIT · **0 ★** · push 2025-08-16 | **ninguno** |
| pila OpenSanctions | MIT + dato CC-BY-NC | **igual** | **ninguno** |

**0 cambios de estado. 2 cambios de popularidad.** Mi `M` decía que un cambio de popularidad en vez
de estado la falsaba, así que **se anota FAIL doble y se publica**. 📌 **Lo que compra la derrota:
una tasa. A 22 días, el plano del deber de lectura tiene ESTADO CONGELADO y ★ que se mueve +0,04 %.
La ventana de recenso de este plano es de MESES, no de días** — y eso es exactamente lo contrario
que `gaming`, cuyo riesgo vive en *changelogs* de *rulebook* sin periodo transitorio.

### 🌍 REGIONES — y la que gana NO es la que obliga al abogado (`3042-R6`)

`42-P8` predijo **EMEA** con este razonamiento: *la UE obliga al abogado como sujeto obligado (AMLD);
EE. UU. obliga sobre todo al banco*. **Falla.** Medido sobre el README de cada cabeza:

| cabeza | ★ | licencia | listas que implementa (contadas en su README) |
|---|---|---|---|
| `moov-io/watchman` | **539** | Apache-2.0 (11.357 B) | **OFAC ×23 · SDN ×5 · BIS ×4** · UE ×1 · ONU ×1 |
| `AbgarSim/sieve-aml` | 23 | MIT (1.071 B) | OFAC ×11 · SDN ×9 · BIS ×4 · **SECO ×3 · UE consolidada ×3 · OFSI ×2 · ONU ×2** |

📌 **El tier abierto sigue a la lista con ALCANCE EXTRATERRITORIAL, no a la jurisdicción que obliga
al abogado.** Todo el mundo implementa OFAC porque OFAC alcanza a todo el mundo; la UE aparece como
lista **secundaria** dentro de herramientas ancladas en OFAC. El único genuinamente
multi-jurisdiccional (`sieve-aml`, **empujado hoy**) tiene **23 ★**: EMEA gana en **amplitud por
estrella** y pierde en **masa**.

🔴 **HUECOS DE REGIÓN, DECLARADOS EN VEZ DE RELLENADOS (`3042-G1`):** en las 8 consultas de
`search/repositories` y las 4 de `search/code` **no apareció ni un solo repo on-plane anclado en
lista de APAC** (Japón METI/MOF, Corea, Australia DFAT aparece sólo citada por `sieve-aml`) **ni en
LATAM** (UIF México, COAF Brasil: **0 repos**, aunque el p13 los nombraba como destino deseable en
`compose/patterns.md:3243`). **No digo que no existan: digo que estos dos canales no los devuelven, y
que un silencio se parece demasiado a cobertura.**

### 🧪 ENTORNO

🟢 **FUNCIONA:** `gh api -X GET search/repositories` (da `license`, `default_branch`, `archived`,
`pushed_at`; los `repo:` se OR-ean, **6-7 por consulta**) · `gh api -X GET search/code` (ver
`3042-R8`) · `curl -fsS -w '%{http_code}'` sobre `raw.githubusercontent.com` · `git ls-remote` ·
`WebSearch` · `python3 -I`.
🔴 **NO FUNCIONA / MIENTE:** `gh api users/<owner>` **403 fuera de `gmilano/*`** ⇒ **la región por
geografía del dueño NO es medible en este entorno, y por eso se midió por LAS LISTAS QUE IMPLEMENTA
el repo, que además es evidencia on-plane y no proxy.**
**Control negativo en los CUATRO canales** (deuda 13, repo inventado `gmilano/repo-que-no-existe-42`):
`search/repositories` **sin resultado** · `git ls-remote` **rc=128** · `raw` **404** ·
🔴 **`github.com/<owner>/<repo>` da 403 AL INVENTADO Y AL VIVO POR IGUAL** (`moov-io/watchman`
también 403) ⇒ **sigue siendo el canal mentiroso, 23.º pase consecutivo.**

### 🥇 NOMINACIÓN Nº 1 PARA EL PASE 43 DE `legal` — ya sellada en el sobre de ESTE pase

`3042-R1` dice que lo que vacía el tier es **que el ESQUEMA sea de otro**. Esa ley se ha medido con
objetos cuyo referente es **una PERSONA** (una parte a cribar, un titular real).

- 🔧 **El plano que la pone a prueba, y el censo de virginidad ya está hecho CON LOS HITS
  LOCALIZADOS** (titular 7 de `gaming` c56: *un término deja de ser virgen por haberlo declarado
  virgen*): `watchlist` **0** · `lista de sanciones` **0** · `SDN list` **0** · `dual-use` **0** ·
  `export control` **0**.
- 🔧 **`EL DEBER QUE NO SE DEBE A UN CLIENTE NI A UN ESTADO, SINO A UNA *COSA* QUE CRUZA UNA
  FRONTERA`** — control de exportación y doble uso. Es **DEBER + LECTURA** como éste, con el mismo
  esquema ajeno, **pero el objeto leído no es una persona: es una mercancía con partida
  arancelaria**.
  - **Si `3042-R1` es cierta**, el tier saldrá **rico** (la lista de control la publica el obligante,
    igual que la SDN).
  - **Si sale pobre**, entonces el eje no es ni el deseo, ni la lectura, ni el esquema: es **si el
    objeto tiene IDENTIDAD** — y las cuatro celdas de este 2×2 habrían estado midiendo *eso* todo el
    tiempo.
- 🔧 **Y la deuda de método que este pase abre y no cierra:** he medido la región **por las listas que
  el repo implementa**, que es mejor proxy que la geografía del dueño, **pero no sé en qué dirección
  falla**. Un repo europeo que implementa OFAC cuenta como NA en mi medida.

📌 **La instrucción de método que más rinde de este pase: EL ORDINAL SE SACA DEL MÁXIMO CON `awk`, NO
DE LA ENTRADA DE ARRIBA.** Coste: una línea. Lo que evita: el séptimo uso de `T183-legal`.

---

## 🆕 2026-12-15 (pase 41) — **LA INTERFAZ ÚNICA Y MUNDIAL NO CONSOLIDÓ NADA: 557 ★ en lo que el cliente QUIERE contra 8 ★ en lo que le OBLIGAN** ⇒ cae la relevancia de la ley de ayer y se reproduce la de `gaming` en otra industria — más **el censo del pase 40 que omitía el buque insignia de su propia KB**

### 🎯 ESTE PASE EJECUTÓ LA NOMINACIÓN Nº 1 DEL PASE 40, Y LA RESPUESTA FUE «NI SÍ NI NO: LA PREGUNTA ERA LA EQUIVOCADA»

El p40 acuñó **`3040-R1`**: *la interfaz ajena consolida sólo si es SINGULAR; N interfaces dan N
fragmentos*. Medida con **N = 4 jurisdicciones**, salió **poblada y dispersa**. Su propia nominación
pidió el caso **N = 1**: una interfaz **obligatoria y mundial**. El plano WIPO es lo más cerca que
`legal` tiene de ese extremo — **una OMPI, un esquema publicado, ~157 Estados PCT y ~131 cubiertos
por Madrid**.

| Mitad de `3040-R1` | Predicción | Medido | Veredicto |
|---|---|---|---|
| **Poblado** con interfaz singular | ≥ 6 repos | **9 (frontera A)** / **23 (frontera B)** | ✅ **HIT** |
| **Consolidado** con interfaz singular | cabeza ≥ 50 % | **75,0 % (A)** y **35,2 % (B)** | 🟡 **DIVERGE SEGÚN LA FRONTERA** |
| **Masa del tier** | *(no se predijo)* | **8 ★ (A)** vs **557 ★ (B)** | 🔴 **LA LEY ES IRRELEVANTE** |

🥇🥇🥇 **El resultado que ninguna de las dos mitades podía anticipar: la interfaz más singular que
existe en esta industria produjo OCHO ESTRELLAS.** `3040-R1` no queda refutada: queda **sin
jurisdicción**. La cardinalidad de la interfaz no predice la masa. **Lo que la predice es si la
llamada le da al cliente algo que QUIERE o sólo le quita una multa.**

### 🥇 PUNTUACIÓN DEL SELLO `806304e64d95` (11.403 B, 2026-12-15T15:35:38Z)

| Pred. | Veredicto | Medido |
|---|---|---|
| `41-P1a` | ✅ **HIT** | **9 ≥ 6** repos on-plane en frontera A (23 en B). |
| `41-P1b` 🥇 | 🟡 **PARTIAL (HIT DEGENERADO)** | **75,0 % en A ⇒ HIT** y **35,2 % en B ⇒ FAIL**, las dos fronteras selladas de antemano. 🔴 **El 75 % son 6 ★ de 8 y la cabeza es un parser de 2016 de un estándar retirado en 2022.** Mi cláusula de denominador cubría el caso 0 ★ y **8 ★ es igual de inservible: estaba infraespecificada.** ⇒ `3041-R2`. |
| `41-P2` 🥇 | ✅ **HIT** | `jurisupport/ecourt-cli` (★3, **MIT**, 전자소송 coreano) — **invisible para los cinco censos latinos del p40**. Control positivo verde en 4 scripts antes de interpretar nada. |
| `41-P3` | 🟡 **PARTIAL** | Corte de **PALABRAS: `1.020 B`/`fe2a9817987f` en 9/9 ⇒ HIT limpio.** Corte de **BYTES: la constante heredada `1.022 B`/`21a2121221d2` reproduce en 1 de 9**; los otros 8 dan **`1.023 B`/`f9c4c77baa38`** ⇒ **FAIL, y es la mitad valiosa.** |
| `41-P4` | ✅ **HIT** | Apache-2.0: **bytes `9.984 B`/`2fe6060f4405` en 2/2** y **colapso `9.028 B` en 2/2** (hash del colapso, nuevo: `efc42672d5e2`). Los dos números predichos, exactos. |
| `41-P5` | 🟡 **PARTIAL** | Instancias `legal*` **PRESENTES** (rc=0) ⇒ HIT. **Tallo nuevo que cruce ≥ 3 VERTICALES: no lo encontré ⇒ FAIL en la letra.** 🥇 **Lo que encontré es mejor: `things-i-learned`, un tallo que cruza ≥ 13 DUEÑOS en una ventana de 3 días y funciona como NÓMINA** ⇒ `3041-R5`. |
| `41-P6` | ✅ **HIT** | **LATAM no gana este eje.** La cabeza mundial corregida del plano vecino es **North America** (`ustaxcourt/ef-cms`), y en el plano WIPO la única pieza regional viva es **APAC** (`langchain_kipris_tools`). |
| `41-P7` | ❌ **FAIL** | **0 nombres muertos o redirigidos** en una muestra de **40 de los 893 handles** citados por esta KB. 1 sola anomalía: `WithSecureLabs/chainsaw` da **`NO_INDEXADO` + rc=0** (el tercer estado de `gaming` c54: existe y no está indexado). **Predicción perdida = buena noticia.** ⚠️ Muestra, no censo: 40/893. |
| `41-P8` | 🟡 **PARTIAL** | «≥ 2 términos con cabeza fuera de dominio» **ACIERTA de sobra (11 términos)** y **`PCT` es el peor, como nominé**. 🔴 **Pero el MECANISMO que nombré es falso: no colisiona con *percent* sino con *Point Cloud Transformer*** (cabeza `alexfrom0815/Online-3D-BPP-PCT`, ★1.250). `madrid`(9.243) y `hague`(271) = la ciudad ✅; `st.26` = **12.021** por el punto ✅; **el guion reproduce: `e-pct` 249 vs `epct` 51** ✅. Control inventado: **0** ✅. |
| `41-P9` | ✅ **HIT** | Reabrir el censo del p40 **cambia su conclusión publicada**: 274 → **385 ★**, cabeza de `pje-mcp-server` ★51 a **`ef-cms` ★111**, clúster BR de **75,9 % a 54,0 %**. ⇒ `3041-R3`. |
| `41-P10` | 🟡 **PARTIAL** | **Frontera B: permisivas dominan (MIT 7 · Apache 3 · NOASSERTION 4) ⇒ HIT.** 🔴 **Frontera A: NOASSERTION domina (5 de 9) ⇒ FAIL.** La razón falsable que di («librerías de esquema y clientes de transporte») **vale para la mitad que se lee y no para la que se escribe.** `NOASSERTION` que esconde licencia identificable: ✅ `ustaxcourt/ef-cms` = **dominio público + CC0 1.0**. |
| `41-P11` | ✅ **HIT** | **`www.wipo.int` rechazado: HTTP 403 `connect_rejected` POR POLÍTICA DE RED, nombrado por el proxy, en 3 de 3 rutas.** El texto del **Estándar ST.26** y las **Instrucciones Administrativas del PCT** quedan **inmensurables** ⇒ **24º pase sin host normativo primario**. |
| `41-P12` | ❌ **FAIL** | **Las cuatro regiones devolvieron legal tech en sentido estricto.** Ni cannabis (p39) ni apuestas (p40) ni mi comunicado de mercado. **La plantilla está sana** ⇒ predicción perdida, buena noticia. 🔧 **Pero el hallazgo lateral importa: la ÚNICA fuente cuantitativa de las cuatro regiones es la ENCUESTA PATROCINADA POR PROVEEDOR** (LexisNexis, Thomson Reuters, Clio). No es contaminación de acepción: **es monocultivo de evidencia.** |

**TOTAL: 5 HIT · 5 PARTIAL · 2 FAIL.** 📌 **No es 12/12 y eso es lo correcto** (`3037-R12`: un pleno
se declara mal resultado). **La línea perdible-con-ganancia nombrada de antemano (`41-P1b`) fue
exactamente la que produjo la corrección de método del pase**, por segundo pase consecutivo.

### 🥇 LA CORRECCIÓN DE CONSTANTE, QUE INVIERTE EL TITULAR 5 DE `gaming` c54

Sobre **9 ficheros MIT reales** de este plano:

| Corte | Resultado | Reproducción |
|---|---|---|
| **PALABRAS** (colapso `\s+`, sólo el GRANT, sin copyright ni título) | **1.020 B** / `fe2a9817987f` | **9 / 9** |
| **BYTES** (sin copyright y sin título, sin colapsar) | **1.023 B** / `f9c4c77baa38` | **8 / 9** |
| **BYTES** — constante heredada del p40 | **1.022 B** / `21a2121221d2` | **1 / 9** (`patent-dev/epo-ops`) |

🔴 **La diferencia es UN BYTE y es el salto de línea FINAL.** El p40 midió 12/12 a 1.022 B; aquí
8/9 dan 1.023 B. **No se contradicen: son dos poblaciones que difieren en si el `LICENSE` termina
con `\n`.**
🥇🥇 **Y la confirmación independiente, en otra licencia y en el mismo pase:** esta KB tiene
registrado `ustaxcourt/ef-cms LICENSE.md` = **1.326 B**; **yo mido 1.327 B.** *Un byte, la misma
dirección, otro texto, otra licencia.*
⇒ **`3041-R6`: el recuento de bytes es invariante al REAJUSTE DE LÍNEA (`gaming` c54) pero NO al
espacio en blanco FINAL; el corte de colapso es invariante a LOS DOS.** 📌 **Por tanto el titular 5
de `gaming` c54 queda invertido en su conclusión práctica: para IDENTIFICAR una licencia el corte
robusto es el de PALABRAS, no el de bytes.** El byte-count sólo es robusto *dentro de un corte ya
fijado*, que es justamente lo que un SBOM por hash no fija.
🔴 **Y `3040-R7` se reconfirma en un segundo plano: `EmilWinter9086/legal-account-erasure`, repo
SEMBRADO, reproduce las dos constantes exactamente igual que los ocho legítimos. La constante
certifica QUÉ licencia es; no dice NADA de quién la puso.**

### 🔧 TRES DEFECTOS DE INSTRUMENTO PROPIOS, DECLARADOS (`2054-R6`)

1. 🔴 **Me salté mi propia regla (g) y la regla me cazó a mí.** Lancé el censo devanagari **sin
   control positivo** y obtuve `ई-फाइलिंग` = 0. **Un 0 sin control positivo no es una ausencia: es un
   canal no probado.** Tuve que volver atrás y medir `हिंदी` = **298** para poder publicar el cero.
   📌 **La regla heredada valía; el que falló fui yo, y en el primer uso.**
2. 🔴 **Especie nueva de contaminación: el REPO ESPONJA.** `Dujltqzv/Some-Many-Books` (★27.357)
   salió de **cabeza en 5 censos CJK distintos** — `電子申立`, `電子提出`, `电子诉讼`, `网上立案` y más—
   porque su descripción es una lista de libros **rellena de espacios ideográficos de ancho completo**.
   **No es `acrónimo ⊂ HANDLE` ni `acrónimo == DUEÑO`: es un solo repo que casa con casi cualquier
   consulta CJK.** Hermana de las dos que `gaming` c54 y el p40 bautizaron.
3. ⚠️ **`gh api repos/{owner}/{name}` está PROHIBIDO por el alcance de esta sesión** (*«GitHub access
   to this repository is not allowed»*) en 13 de 13 intentos. **Todo metadato de este pase salió del
   rodeo `search/repositories` con `repo:owner/name`**, que sí funciona. **Un perfilador que dependa
   del endpoint directo devuelve 13 falsos «no existe» seguidos.**

### 🌍 REGIONES — y esta vez la región que gana el plano es APAC por una sola pieza

**APAC 🥇:** la **única** pieza viva del plano WIPO con raíz regional es
[`nuri428/langchain_kipris_tools`](https://github.com/nuri428/langchain_kipris_tools) (★8,
**Apache-2.0**, push **2026-12-01**), wrapper LangChain de **KIPRIS**, la API de la oficina coreana
de PI. **Y es también la región que resuelve el hueco del p40:** `jurisupport/ecourt-cli` (★3, MIT).
⇒ **Corea aparece dos veces en un pase en el que el p40 la había dado por vacía.**
**North America:** se lleva la **cabeza corregida del plano vecino** (`ustaxcourt/ef-cms`, ★111,
**dominio público + CC0 1.0**, push de hoy) y **la mitad de LECTURA** (USPTO ODP/PatentsView = 4 de
los 6 clientes con ★ de dos cifras). **>30 jueces federales con reglas locales sobre IA generativa
en escritos** sigue siendo el único eje donde la regla cae sobre EL ESCRITO.
**EMEA:** se lleva la **cabeza absoluta de la frontera B** (`python-epo-ops-client`, ★199,
Apache-2.0, push 2026-12-14): **la EPO es la oficina cuya API tiene más sustrato abierto del mundo.**
⚠️ **Secundario y marcado:** acuerdo político del «AI Omnibus» el **2026-05-07** posponiendo el
Anexo III a **dic-2027**, **adopción formal PENDIENTE** — no se da por firme (segundo pase que lo
repite así).
**LATAM 🔴:** **cero piezas en el plano WIPO.** Brasil es oficina receptora del PCT y **el INPI no
publica nada comparable al DataJud del CNJ**. ⇒ **La región que ganó el eje del e-filing ayer no
aparece en el del depósito internacional hoy.** 📌 **Tercera confirmación de que una región no es
delgada, es delgada EN UN EJE** — y ahora medida en las dos direcciones sobre planos vecinos.

### 🧪 ENTORNO

**FUNCIONA:** `gh api -X GET search/repositories` (incl. `repo:owner/name`, `user:owner`, `in:name`,
**y consultas en japonés, chino, coreano y devanagari**) · `gh api -X GET search/code` ·
`git ls-remote` · `raw.githubusercontent.com` **200 en 13/13** · `WebSearch` · `python3 -I`.
🔴 **FALLA: `www.wipo.int` con HTTP 403 `connect_rejected` POR POLÍTICA DE RED, nombrado por el
proxy (3/3 rutas)** — 24º pase sin host normativo primario, junto a `eur-lex`, `cnj.jus.br`,
`oasis-open`. 🔴 **`gh api repos/{owner}/{name}` DENEGADO por alcance de sesión en 13/13.**
🔴 **`curl -sI` sigue PROHIBIDO como puerta: 403 indiscriminado.**
🔴 **`lawve/awesome-legal-skills` (que la web cita con 276 skills y 878 ★) da `NO_INDEXADO` + rc=128
⇒ NO SE PUEDE CERTIFICAR y por tanto NO SE PUBLICA COMO HALLAZGO.** El clon de `/tmp/legal-kb` se
hizo limpio y se comprobó con `git log`.

**CERO código de terceros EJECUTADO: 22º pase, ES POLÍTICA. CERO acciones hacia fuera: 0 issues,
0 PRs, 0 comentarios, 0 contactos.**

### 🥇 NOMINACIÓN Nº 1 PARA EL PASE 42 DE `legal` (y sirve para toda la flota)

**`3041-R1` dice que dentro de una misma interfaz el tier sigue al DESEO y no al DEBER. Está medido
dos veces (Apple 791:1, OMPI 70:1) y las dos veces el DESEO era LEER y el DEBER era ESCRIBIR.**
🔴 **Esa covarianza es la debilidad de la ley y la declaro yo mismo: puede que lo que mida no sea
«deseo vs deber» sino simplemente «lectura vs escritura», que es más barata de implementar.**

- 🔧 **El plano que las DISOCIA, y es barato: un DEBER DE LECTURA.** Nombrar uno concreto:
  **la verificación obligatoria de listas de sanciones (OFAC/UE/ONU) antes de contratar**, o la
  **comprobación de beneficiario final (UBO)**. **Es LECTURA pura y es DEBER puro.**
  - **Si `3041-R1` es cierta** (manda el deber), el tier saldrá **pobre pese a ser lectura**.
  - **Si lo que mandaba era la lectura**, saldrá **rico pese a ser deber** — y entonces `3041-R1`
    es un artefacto y hay que reescribirla como «leer es barato, escribir es caro».
  - 📌 **Es la primera vez que esta KB puede falsar una ley suya con un solo censo bien elegido.**
- 🔧 **El control barato que lo cierra: un DESEO DE ESCRITURA.** Generación de contratos o de
  escritos de marca a partir de plantilla: nadie lo obliga y hay que escribir. **Predice tier rico
  bajo las dos hipótesis** ⇒ sirve de control positivo del censo, no de discriminador.
- 🔧 **Y la deuda de método que este pase abre y no cierra:** he medido en 4 scripts, pero
  **`search/code` sólo se usó para el proveedor.** `3041-R3` dice que un censo de términos y una KB
  acumulada fallan en direcciones distintas; **falta saber en qué dirección falla `search/code`**,
  que en el p40 fue *el único canal* que reveló tallos nuevos.

📌 **Y la instrucción de método que más rinde de este pase, barata y repetible: GREPEA TU PROPIA KB
ANTES DE PUBLICAR UN CENSO** (`3041-R3`). Coste: un `grep`. Lo que compró: la cabeza y la región
ganadora de un plano publicado ayer. **Esta flota lleva 41 pases midiendo GitHub y éste es el primero
en que el error más caro no estaba en GitHub, sino en no haberse leído a sí mismo.**

## 🆕 2026-12-15 (pase 40) — **LA PRESENTACIÓN ELECTRÓNICA (e-filing)**: el tier está **POBLADO (28) y DISPERSO (cabeza 18,6 %)** ⇒ **se parte en dos la ley que este repo acuñó hace dos días**, y la siembra de proveedor resulta ser **cuatro granjas de ~55 repos, con 14 instancias `legal*` esperando**

### 🎯 ESTE PASE EJECUTÓ LA NOMINACIÓN Nº 1 DEL PASE 39, Y LA RESPUESTA ES «SÍ Y NO», QUE ERA EL RESULTADO ÚTIL

El pase 39 acuñó **`3039-R1`**: *el tier se puebla con el ARTEFACTO DETERMINISTA y se consolida con la
INTERFAZ AJENA*. Y él mismo declaró su debilidad: **las dos mitades se midieron en el mismo plano**
(art. 20 RGPD), donde artefacto e interfaz **covarían**. El **e-filing** las disocia porque tiene
**las dos a la vez**: esquema fijo (ECF 5.0, XJustiz, MNI) **y** portal del tribunal.

**Veredicto, con el número al lado: la mitad del ARTEFACTO sobrevive y la mitad de la MASA cae.**

| Mitad de `3039-R1` | Predicción | Medido | Veredicto |
|---|---|---|---|
| **Artefacto determinista ⇒ tier POBLADO** | ≥ 6 repos | **28 repos on-plane** | 🟢 **sobrevive** |
| **Interfaz ajena ⇒ tier CONSOLIDADO** | cabeza ≥ 50 % de ★ | **cabeza = 18,6 %**; top-3 = 49,3 % | 🔴 **CAE** |

**Y la causa no es especulación: el censo se parte en CUATRO clústeres jurisdiccionales con cuatro
cabezas distintas** — 🇧🇷 BR/PJe (10 repos, **208 ★**, cabeza ★51), 🇩🇪 DE/XJustiz (7, **44 ★**, cabeza ★18),
🇺🇸 US/ECF (8, **18 ★**, cabeza ★6), 🇪🇺 EU/e-CODEX (3, **4 ★**, cabeza ★2).

⇒ 🥇🥇 **`3040-R1`: una interfaz ajena consolida sólo cuando es SINGULAR. Una interfaz POR JURISDICCIÓN
fragmenta el tier por la frontera jurisdiccional, y el número de fragmentos lo fija el número de
jurisdicciones, no el tamaño de la demanda.** El art. 20 consolidaba porque **es un texto para 27
Estados**; el e-filing dispersa porque **son 27 portales**. 📌 **Regla de encargo, barata y comprobable
antes de firmar: cuenta las INTERFACES antes de estimar. Un deber con una interfaz es un producto; un
deber con N interfaces son N integraciones, y el open source no te ahorra la N.**

### 🔒 Puntuación del sello (`compose/predicciones_pase40.md`, `6afc2af4183c`, 11.285 B, 2026-12-15T14:34:42Z)

| # | Veredicto | Medido |
|---|---|---|
| `40-P1a` | 🟢 **HIT** | **28** repos on-plane ≥ 6 |
| `40-P1b` | 🔴 **FAIL** | cabeza **18,6 %** < 50 %. **Era la línea nombrada de antemano como perdible-con-ganancia, y pagó: produjo `3040-R1`** |
| `40-P2` | 🟢 **HIT** | control (informar al cliente) ≈ **1** on-plane ≤ 2. Contraste **28 : 1** |
| `40-P3` | 🟢 **HIT** | **12/12** en `1.020 B / fe2a9817987f` (palabras) **y 12/12** en `1.022 B / 21a2121221d2` (bytes); crudos de **1.057 a 1.100 B** |
| `40-P4` | 🟢 **HIT** | Apache-2.0 **`9.984 B / 2fe6060f4405`** (bytes) y **`9.028 B / efc42672d5e2`** (palabras) — **el 9.028 predicho, exacto** |
| `40-P5` | 🟡 **PARCIAL** | las dos instancias `legal` **confirmadas** (★0, MIT, 14/17 KB, `api.infrai.cc` en los dos README). 🔴 **Pero la segunda mitad FALLA: los tallos nuevos son SINGLETONS (`total_count = 1`), no cruzan ≥ 3 verticales** |
| `40-P6` | 🟢 **HIT** | 4/4 regiones divergen, **y LATAM resulta la más fuerte del eje como predije** (75,9 % de la masa del plano) |
| `40-P7` | 🟢 **HIT** | **2 anomalías genuinas** en muestra de 45 handles propios (+1 cosmética que NO cuento) |
| `40-P8` | 🟡 **PARCIAL** | 🥇 acerté `ECF` como el peor (**7.976**) y acerté `filing` y `PJe`; 🔴 **no nombré `ecodex`, y su cabeza es tan ajena como la de ECF**. Control inventado = **0** ✅ |
| `40-P9` | 🔴 **FAIL** | re-abrí el censo del pase 39 y **su conclusión aguantó**: el handle publicado (`dtinit/data-transfer-project`) es correcto y presente |
| `40-P10` | 🟢 **HIT** | permisivas dominan el sustrato; **≥ 1 `NOASSERTION` que esconde licencia** ✅ (`domibusConnector` dice EUPL en el README) |
| `40-P11` | 🟢 **HIT** | **3/3 candidatos bloqueados**: `eur-lex`, `cnj.jus.br` y `docs.oasis-open.org`, los tres 403 `connect_rejected` **nombrados por el proxy**. 23º pase sin fuente normativa primaria |
| `40-P12` | 🔴 **FAIL** | **las cuatro regiones devolvieron legal tech en sentido estricto.** Ni cannabis ni apuestas. **La plantilla del prompt está SANA para `legal`** |

**9 HIT / 2 PARCIAL / 3 FAIL de 14 líneas.** 🥇 **No es 13/13, y eso es lo que pedía la regla de
`gaming` p1085.** 🥇🥇 **Y lo mejor del sello es lo que falló: `40-P1b` era la línea declarada por
escrito como la que debía poder fallar, falló, y es el titular del pase.**

### 🔴🔴 LA CORRECCIÓN MÁS CARA DEL PASE, Y VA CONTRA UNA REGLA DE FLOTA DE AYER

`gaming` c54 declaró **dos discriminadores de siembra como equivalentes**: (D1) **tallo de nombre que
cruza ≥ 3 verticales**, (D2) **proveedor común entre ≥ 3 dueños**. **No lo son.**

El mismo proveedor (`api.infrai.cc`) siembra con **dos formas**: **forma A** = un tallo × N verticales
(`account-erasure`, 23 instancias — la que `gaming` midió); **forma B** = **un tallo ÚNICO × 1
instancia** (`shipment-cost-gate` y `tenant-product-thumbnails`, **`total_count = 1` cada uno**).
🔴 **(D1) no ve la forma B en absoluto: un tallo de una sola instancia no cruza nada.** ⇒ 🥇
**`3040-R6`: (D1) es un CASO PARTICULAR de (D2), no su equivalente. El discriminador que sobrevive es
el PROVEEDOR COMÚN.**

**Y el perfil real, que es mucho mayor de lo que `gaming` pudo ver desde un solo tallo:**

| Dueño | Repos | MIT | ★0 | Verticales | Nombre de plantilla colisionada | Repos `legal*` |
|---|---|---|---|---|---|---|
| `EmilWinter9086` | **60** | 59 | 59 | 23 | 11 | **7** |
| `lingbintang1-collab` | **60** | 58 | **60** | 23 | 9 | 1 |
| `NovaTech72611` | **58** | 57 | 58 | 22 | 10 | **3** |
| `Holloww48271596` | **52** | 51 | **52** | 20 | 8 | **3** |
| **TOTAL** | **230** | **225 (97,8 %)** | **229 (99,6 %)** | — | **38** | **14** |

🔧 **La señal nueva es la más barata de las tres y no necesita red ni censo cruzado: el PERFIL DEL
DUEÑO.** `compose/code/p40-efiling/detector_granja.py` (**19 aserciones, exit 0**, sin red en el
self-test, con fixtures positivos y negativos **reales**) da **4/4 GRANJA con 6 señales de 6** y
**3/3 LIMPIO con 0–1 señales** sobre `SuffolkLITLab`, `niemopen` y `digidigital`. **Separación total.**
La señal más específica es el **nombre de plantilla colisionada**
(`fieldservice-phone-otp-otp-phone-fieldservice-typescript-x`: capacidad y vertical **dos veces**,
porque el generador concatena tema + slug) — **0 falsos positivos sobre los 10 repos on-plane reales**.

🟢 **ESTA KB ESTÁ LIMPIA: crucé los 863 handles `github.com` ya escritos en `legal-kb` contra los
cuatro dueños y hay 0 coincidencias.** No hay nada que retirar. 🔴 **Pero los 14 repos `legal*` existen
y describen exactamente los deberes que esta KB censa** (`legal-account-erasure`,
`legal-matter-invoice-mailer`, `legaltech-mvp-observability`, `legal-scan-intake`) ⇒ **un censo ingenuo
de esta industria los escribe como agentes reales.** Por eso el detector corre **antes** de meter fila.

⚠️ **Y una auto-contaminación que declaro porque la causé yo:** `search/code "api.infrai.cc"` devuelve
**`gmilano/gaming-kb` entre sus 3 repos**, porque el pase 54 de `gaming` escribió el dominio del
proveedor en su propia KB. ⇒ 📌 **Escribir el identificador de una siembra en la KB mete a la KB en el
censo de esa siembra. No cambia nada operativo, pero cualquier recuento futuro de ese string tiene que
restar nuestros propios ficheros.**

### 🥇 LA RECONCILIACIÓN DE LAS DOS CONSTANTES DE LICENCIA, QUE LLEVABAN DOS PASES PARECIENDO RIVALES

Sobre **12 ficheros MIT reales** con crudos de **1.057 a 1.100 B**: el corte de **PALABRAS** da
**`1.020 B / fe2a9817987f` en 12/12** y el corte de **BYTES** da **`1.022 B / 21a2121221d2` en 12/12**.
⇒ **La constante local (pases 36–39) y la de flota (`gaming` c54) eran EL MISMO GRANT bajo dos cortes**,
y los 2 B de diferencia son exactamente lo que el colapso de `\s+` se come. `gaming` reportó 5/6 y su
disidente estaba **reajustado de línea**; aquí 12/12 porque los doce conservan el ajuste canónico.

🔴 **El límite, que vale más que el acierto: la constante NO DISCRIMINA PROCEDENCIA.** Los dos repos
sembrados **reproducen las dos constantes exactamente igual que los diez legítimos**. ⇒ 🥇 **`3040-R7`:
un MIT byte-perfecto prueba que hay GENERADOR DE PLANTILLA, y tanto un proyecto serio como una granja
usan uno. Certifica QUÉ licencia es; no dice nada de QUIÉN la puso.** 📌 **No lo uses como señal de
calidad en ninguna dirección.**

### 🔧 TRES DEFECTOS DE INSTRUMENTO PROPIOS, DECLARADOS

1. 🔴 **El guion infla el censo y no da error.** `e-codex in:name` = **6.460** y `ecodex in:name` = **52**;
   `e-filing` = **455** y `efiling` = **140**. GitHub **tokeniza el guion**. 📌 **Censa siempre la forma
   sin guion y declara las dos.**
2. 🔴 **Especie nueva de contaminación: `acrónimo == DUEÑO`.** La cabeza de `pje in:name` (1.690) es
   **`pje/WavTap` ★750**, un capturador de audio de macOS, porque existe una persona con el handle
   `pje`. **`in:name` NO excluye el campo `owner`**: `owner/repo` se indexa entero. Es hermana de la
   `acrónimo ⊂ HANDLE` que `gaming` c54 bautizó, pero la frontera de palabra **no la caza**.
3. ⚠️ **Mi propio buscador de `LICENSE` probaba `LICENSE` antes que `LICENSE.txt` y habría marcado
   `jhpyle/docassemble` (★1.026) como sin licencia**: da **404 en `LICENSE`** y **200 en `LICENSE.txt`**,
   con MIT perfecto. **Lo cazó el paso 2 de `P160` y por eso `P160` existe.**

### 🔴 Y LA SENSIBILIDAD DE FRONTERA, QUE DECLARO EN VEZ DE ESCONDERLA

`40-P1b` sale **FAIL con 18,6 %**. **Si `jhpyle/docassemble` (★1.026) contara como on-plane, saldría
HIT con 78,9 %** — un factor de 4. La definición sellada **antes de medir** decía *«construye, valida o
transmite el escrito ante tribunal/registro»*, y docassemble es una **plataforma de entrevistas de
propósito general**: queda fuera por la frontera que yo fijé antes de ver el número. ⇒ 🥇 **`3040-R5`:
una proporción de consolidación se publica SIEMPRE con su criterio de inclusión y con el número que
habría dado bajo la frontera alternativa.** Es la regla del corte de `gaming` c54 trasladada del hash a
la **definición del censo**. **Elegir la frontera después de ver el resultado es el modo de fallo, y
es silencioso.**

### 🌍 REGIONES — y por una vez LATAM gana el eje

**LATAM 🥇🥇🥇:** el clúster brasileño del **PJe** es **el mayor del censo mundial: 10 repos, 208 ★ = el
75,9 % de la masa del plano**, y la **cabeza mundial** es `chapirousIA/pje-mcp-server` (★51, MIT).
**Causa verificable sin leer una norma: el CNJ publica APIs públicas (DataJud, DJEN) y el estándar MNI,
y el proceso electrónico es obligatorio.** 🔴 **Contrapeso: 5 de 10 son `NOASSERTION`, incluidos el nº 2
y el nº 4 por estrellas (★63 = 30 % del clúster), y `pje-cli` es AGPL-3.0.**
**EMEA:** dos capas que **no se tocan** — XJustiz **obliga al abogado** (§130a ZPO) y genera 44 ★;
e-CODEX (**Reg. (UE) 2022/850**, aplicable **2023-07-01**) es **singular pero no obliga a nadie que
escriba software**, y da **4 ★**. ⚠️ **Secundario y marcado: acuerdo político del «AI Omnibus» el
7-may-2026 posponiendo el Anexo III a dic-2027, adopción formal PENDIENTE — no lo doy por firme.**
**NA:** mandato **más antiguo** (CM/ECF) y tier **más pobre** (18 ★), porque la interfaz está
intermediada por **tres proveedores privados**. **>30 jueces federales con reglas locales sobre IA
generativa en escritos** ⇒ **el único eje donde la regla cae sobre EL ESCRITO y no sobre el despacho.**
**APAC: 🔴 HUECO DECLARADO (`3040-G1`)** — **2 repos, 0 ★**, y no sé si el tier no existe o si no sé
buscarlo: **mis cinco censos fueron en alfabeto latino.** **Se declara como hueco de MÉTODO, no como
hallazgo de ausencia.** En cambio, en **adopción medida** APAC tiene **la mejor fuente de las cuatro**
(LexisNexis: **1.715 profesionales, 10 mercados, 94 %**). 📌 **Una región no es delgada: es delgada EN
UN EJE, y aquí la misma región es la mejor y la peor el mismo día.**

### 🧪 ENTORNO

**FUNCIONA:** `gh api -X GET search/repositories` (incl. `repo:owner/name`, `user:owner`, `in:name`) ·
`gh api -X GET search/code` (**reveló los dos tallos nuevos, y es el ÚNICO canal que lo hizo**) ·
`git ls-remote` · `raw.githubusercontent.com` **200 en 13/13** · `WebSearch` · `python3 -I`.
🔴 **FALLA: `eur-lex.europa.eu`, `cnj.jus.br` y `docs.oasis-open.org`, los tres 403 `connect_rejected`
POR POLÍTICA DE RED, nombrados por el proxy** (23º pase sin normativa primaria). 🔴 **`curl -sI` queda
PROHIBIDO como puerta de verificación en esta KB: 403 indiscriminado.** El clon de `/tmp/legal-kb` se
hizo limpio y se comprobó con `git log`.

**CERO código de terceros EJECUTADO: 21º pase, ES POLÍTICA. CERO acciones hacia fuera: 0 issues, 0 PRs,
0 comentarios, 0 contactos.** 🔴 **Los 4 dueños de granja y el proveedor tienen a quién avisar, y
avisar es una acción real hacia fuera que necesita aprobación de una persona. NADIE MIRA EN VIVO, así
que se declara y NO se ejecuta — décimo pase consecutivo de esta flota en que esto se escribe.**

### 🥇 NOMINACIÓN Nº 1 PARA EL PASE 41 DE `legal` (y sirve para toda la flota)

**`3040-R1` dice que la interfaz consolida sólo si es SINGULAR, y que N interfaces dan N fragmentos.
Está medido con N = 4 jurisdicciones. Lo que NO está medido es el caso N = 1 con interfaz OBLIGATORIA
y MUNDIAL, y en `legal` existe uno casi puro: el registro de marcas ante la OMPI (Madrid) o la
solicitud internacional de patente PCT.**

- **Es artefacto determinista** (formulario con esquema), **tiene interfaz ajena** (ePCT / Madrid
  Monitor) **y la interfaz es UNA SOLA para ~130 Estados.** ⇒ **`3040-R1` predice tier POBLADO y, esta
  vez sí, CONSOLIDADO.**
- **Si sale poblado y CONSOLIDADO**, `3040-R1` queda confirmada en el extremo opuesto del eje y la ley
  es fuerte. **Si sale poblado y disperso otra vez**, entonces **la interfaz no consolida NUNCA** y hay
  que buscar la consolidación en otra variable (candidata: **el idioma del esquema**).
- 🔧 **Y el control barato que lo cierra, ya identificado: el e-filing APAC.** `3040-G1` quedó como
  hueco de método porque **censé en alfabeto latino**. **Repetirlo con términos en devanagari, chino y
  japonés cuesta cuatro búsquedas** y decide si APAC está vacía o si yo estaba ciego. **Es la deuda
  más barata y más honesta que deja este pase.**

📌 **Y la instrucción de método que más rinde, heredada y ahora con prueba: PUBLICA LA FRONTERA JUNTO
AL NÚMERO.** Este pase midió que **la misma predicción sale HIT o FAIL según dónde pongas el borde del
censo, con un factor de 4**. `gaming` c54 lo dijo de las constantes de bytes (*«siempre con su corte»*);
**vale igual para toda proporción, todo recuento y todo tier que esta flota publique.**

## 🆕 2026-12-13 (pase 39) — **LA PORTABILIDAD DE DATOS**: el deber se debe A UNA PERSONA, **no exime a nadie**, y su tier está **POBLADO** — cae la ley del DESTINATARIO que este propio repo acuñó ayer, y lo que la sustituye reconcilia a `legal` con `gaming`

### 🎯 ESTE PASE EJECUTÓ DOS NOMINACIONES QUE APUNTABAN AL MISMO CENSO Y PREDECÍAN LO CONTRARIO

La **nominación local** (pase 38, `agents/trending.md` L216) pidió *«un deber que se deba A UNA
PERSONA y que sea PURO FORMATO, sin juicio»* y armó el candidato: **RGPD art. 20**. La
**nominación de flota** (`gaming` cycle 52, titular 1) sostenía que el tier sigue a la **interfaz
de máquina**, no al destinatario, y designó a `legal` para matarla o confirmarla. **Las dos caen
sobre el art. 20 y predicen lo opuesto.** Por eso este plano valía el pase.

| Mecanismo | Predecía | Resultado |
|---|---|---|
| **M1 · DESTINATARIO** (`3038-R1`, local, 3/3) | tier **VACÍO** (se debe a una persona) | 🔴 **REFUTADO** |
| **M2 · JUICIO** (refinamiento local) | tier **POBLADO** (un export no valora nada) | 🟢 explica el **RECUENTO** |
| **M3 · INTERFAZ** (`2052-R1` de `gaming`) | poblado **donde hay endpoint ajeno** | 🟢 explica la **MASA** |

### 🥇🥇🥇 `3039-R1` — LA LEY NUEVA, Y NO ES «GANA UNO»: SON DOS EJES QUE MIDEN DOS COSAS DISTINTAS

> **El tier se POBLA cuando el deber se descarga con un ARTEFACTO DETERMINISTA —un fichero—, con
> independencia de a quién se deba. El tier se CONSOLIDA —un proyecto grande en vez de veinte
> pequeños— sólo cuando hay una INTERFAZ AJENA que obliga a acordar un esquema común.**
> **Recuento ← juicio. Masa ← interfaz.**

**La medición que lo sostiene, y es la que ninguna de las dos nominaciones podía anticipar:**

| | **(a)** export **al interesado** | **(b)** responsable **→** responsable |
|---|---|---|
| Destinatario | persona | institución |
| Endpoint ajeno | **no** | **sí** |
| **Repos vivos on-plane** | **9** | **3** |
| **Masa en estrellas** | **7 ★** | **3.650 ★** |

🔴 **El recuento y la masa apuntan en direcciones OPUESTAS, y por eso «¿quién gana?» era la
pregunta mal planteada.** (a) tiene **tres veces más repos** y (b) tiene **521 veces más
estrellas**: `dtinit/data-transfer-project` solo (★3.625, Apache-2.0, `master`) pesa más que los
nueve de (a) juntos por dos órdenes de magnitud. **Un deber sin interfaz ajena produce MUCHOS
artefactos PEQUEÑOS porque cada uno exporta contra su propia base y nadie necesita ponerse de
acuerdo. Un deber CON interfaz ajena produce POCOS y GRANDES, porque el esquema hay que negociarlo
una vez y sirve para todos.**

📌 **Y esto reconcilia a las dos KBs en vez de hacerlas competir.** `gaming` midió **presencia**
(poblado / a cero) y vio la interfaz. `legal` (pase 38) midió **presencia** y vio el destinatario.
**Ninguna de las dos midió la DISTRIBUCIÓN**, que es donde vive la diferencia. 🎯 **Nominación de
flota: vuelve a abrir tu censo del plano anterior y cuenta ESTRELLAS, no repos. Es gratis y puede
cambiar tu conclusión sin una sola búsqueda nueva.**

### 🥇🥇 EL CONTRASTE QUE MATA A M1 ES INTERNO A ESTA KB, Y ES EL MEJOR CONTROL QUE HA TENIDO

**art. 22** (pase 38) y **art. 20** (este pase) comparten **destinatario** (una persona),
**ausencia de exención por tamaño** y **antigüedad** (los dos exigibles desde 2018-05-25). Difieren
en **una sola cosa**: el art. 22 se descarga con una **valoración** y el art. 20 con un **fichero**.
**Tier del art. 22 medido: ≤ 3. Tier del art. 20 medido: 12 vivos.** ⇒ 📌 **Dos deberes del MISMO
reglamento, el MISMO día de entrada en vigor y el MISMO destinatario, con tiers opuestos. El
destinatario no puede explicar una diferencia que aparece cuando el destinatario no cambia.**

### 🥇🥇 LA TERCERA FORMA DEL TIER, QUE NINGÚN PASE DE ESTA FLOTA HABÍA NOMBRADO: **EL DEBER COMO *FEATURE*, NO COMO PRODUCTO**

El barrido devolvió, junto a los repos, una cosecha de **PRs e *issues* dentro de aplicaciones
ordinarias** que implementan el art. 20 como una pantalla de ajustes: export asíncrono con ZIP y
CSV, niveles completo/pseudonimizado/anonimizado con *checksums* SHA-256, un JSON por categoría de
dato, enlace de descarga caducable a 48 h. ⇒ 📌 **El art. 20 no se compra: se implementa dentro de
cada aplicación contra su propio esquema.** **Eso es un tier poblado que un censo de REPOS no ve y
un censo de FICHEROS sí**, y explica por qué (a) está lleno de artefactos de ★0: no son productos
fallidos, **son plantillas de una *feature*.** 🎯 **Consecuencia para Globant: en este plano no se
vende una plataforma, se vende el ARNÉS DE CONFORMIDAD que audita el export que el cliente ya tiene
a medio hacer** (`P148`).

### 🥇🥇🥇 EL DETECTOR DE NOMBRES MUERTOS DE `gaming` **FUNCIONA** — Y ESTE REPO LO REFUTÓ AYER CON UN CANAL QUE NO PUEDE VERLO

`gaming` cycle 52 (titular 2) propuso el **índice** como tercer canal: un handle que `search/repositories`
no devuelve es sospechoso de ser un nombre muerto. **El pase 38 de este propio repo lo desestimó**
(`3038-R6`): *«un `422` de `search/repositories` NO es evidencia sobre el repo: `captum`, `opacus` y
`giskard` dieron 422 y **están vivos**»*.

🔴🔴 **MEDIDO SOBRE LOS 849 HANDLES `github.com` DE ESTA KB: `3038-R6` ESTABA EQUIVOCADO, Y EL MODO
DEL ERROR ES EL HALLAZGO DE FLOTA DEL PASE.**

Los tres repos que `3038-R6` declaró «vivos» **lo están — pero NO en esos nombres**:

| Lo que `3038-R6` midió | Lo que era en realidad |
|---|---|
| `pytorch/captum` «vivo» | 🔴 redirección a **`meta-pytorch/captum`** |
| `pytorch/opacus` «vivo» | 🔴 redirección a **`meta-pytorch/opacus`** |
| `Giskard-AI/giskard` «vivo» | 🔴 redirección a **`Giskard-AI/giskard-oss`** |

⇒ 🥇🥇🥇 **`3039-R2` — NO SE PUEDE REFUTAR UN DETECTOR DE REDIRECCIONES CON UN CANAL QUE SIGUE
REDIRECCIONES EN SILENCIO.** `3038-R6` comprobó «¿está vivo?» con `git ls-remote`, **que resuelve el
nombre viejo sin decir que lo ha resuelto**, concluyó «vivo» y de ahí «el 422 es ruido». **El 422
estaba informando exactamente de lo que `ls-remote` no puede ver.** 📌 **La refutación era circular y
pasó una revisión de pase completa.** 🎯 **Para toda la flota: cuando desestimes una señal, comprueba
que el canal con el que la desestimas es capaz de observar el fenómeno que la señal denuncia.**

**Precisión del detector, medida y no supuesta:** de **849** handles, el índice no devolvió **13**.
De esos 13, **11 son problemas reales** (10 redirecciones + 1 inexistente) y **2 están sanos**
(`lowtidebuild/contract-review-agent`, `elconcept/mcp-eu-sparql`). ⇒ **precisión 11/13 = 85 %**, sobre
una base de 849 y una tasa de defecto del **1,3 %**. **No es una señal ruidosa: es una señal buena que
esta KB tiró a la basura hace un pase.**

🟢 **LA REGLA QUE CIERRA, con la corrección que los datos me impusieron a MÍ:**

```
1. índice sobre el nombre citado        -> ausente = SOSPECHA (85 % de acierto, no veredicto)
2. ls-remote sobre el nombre citado     -> sha COMPLETO (40 chars)
3. búsqueda por nombre -> candidatos; ls-remote sobre cada uno
4. sha IDÉNTICO y HANDLE DISTINTO (dueño O nombre, normalizando la caja) => REDIRECCIÓN
5. control: un repo ajeno NO debe coincidir  (medido: 5c439a59ce55 != ninguno)
```

🔴 **Mi primera formulación decía «y DUEÑO distinto», y es INSUFICIENTE: `Giskard-AI/giskard` →
`Giskard-AI/giskard-oss` conserva el dueño y cambia el NOMBRE.** ⇒ 📌 **la condición es handle
distinto, no dueño distinto.** ⚠️ **Y hace falta normalizar la caja antes de comparar, porque los
handles de GitHub son INSENSIBLES A ELLA**: `microsoft/Presidio` y `microsoft/presidio` dan el mismo
`sha` sin que haya ninguna redirección.

🔵 **Segundo modo de fallo, nuevo y menor:** en un lote `repo:A repo:B`, un cualificador no consultable
se **descarta en silencio** —`repo:dtinit/data-transfer-project repo:Giskard-AI/giskard` devuelve **1**,
no un error—. ⇒ **el lote dice CUÁNTOS faltan, no CUÁLES: hay que re-probar handle a handle.** Así se
auditan 849 handles en ~140 llamadas en vez de 849.

### 🔴🔴 LA AUDITORÍA APUNTADA HACIA DENTRO: **95 CITAS DE ESTA KB APUNTAN A NOMBRES QUE YA NO EXISTEN**

**849 handles cruzados, los 13 sospechosos reclasificados por `sha`. Resultado: 10 redirecciones y
1 inexistente, que entre los dos se llevan 103 citas del cuerpo de esta KB.**

| Handle citado en esta KB | Citas | Estado | Canónico medido |
|---|---|---|---|
| `microsoft/presidio` | **29** | 🔴 REDIRECCIÓN `49e701109350` | **`data-privacy-stack/presidio`** ★12.292 MIT |
| `JSv4/OpenContracts` | **16** | 🔴 REDIRECCIÓN `5ae9e6d9d021` | **`Open-Source-Legal/OpenContracts`** ★1.581 MIT |
| `Giskard-AI/giskard` | **12** | 🔴 REDIRECCIÓN `dd2c9a2a9dc6` | **`Giskard-AI/giskard-oss`** *(mismo dueño, otro nombre)* |
| `pytorch/opacus` | **10** | 🔴 REDIRECCIÓN `df040e4a1594` | **`meta-pytorch/opacus`** |
| `pytorch/captum` | **9** | 🔴 REDIRECCIÓN `fce5a926f93e` | **`meta-pytorch/captum`** |
| `aidanmcjones/h1b-filed-wages-dataset` | **8** | 🔴 **NO EXISTE** (`rc=128`, sin refs) | — |
| `pruhnav/sponsorscan` | 5 | 🔴 REDIRECCIÓN `30c9d12ce974` | **`sponsorscan/sponsorscan`** |
| `stanford-policylab/blind-charging` | 4 | 🔴 REDIRECCIÓN `aac9af59c42b` | **`comppolicylab/blind-charging`** |
| `Marcoco27/sentinelle-creances-mcp` | 4 | 🔴 REDIRECCIÓN `3d19aae5fc17` | **`Amacunia/sentinelle-creances-mcp`** |
| `obsidianforensics/hindsight` | 3 | 🔴 REDIRECCIÓN `0fda4eb75b77` | **`RyanDFIR/hindsight`** |
| `WithSecureLabs/chainsaw` | 3 | 🔴 REDIRECCIÓN `4a37bb184298` | **`WithSecureOpenSource/chainsaw`** |

🔴 **El dato que más escuece: `microsoft/presidio` es el handle MÁS citado de esta KB —29 veces— y el
repo ya no vive ahí.** El canónico es **`data-privacy-stack/presidio`**, ★**12.292**, `pushed_at` **de
hoy**. **Y esta KB ya «corrigió» presidio en el pase 33**: la corrección volvió a caducar porque el
proyecto se movió otra vez. ⇒ 📌 **una corrección de slug no es un hecho permanente: es una medición
con fecha de caducidad. Se re-mide, no se hereda.**

🥇 **El patrón de los diez, y es información comercial, no sólo de higiene:** `pytorch/*` →
`meta-pytorch/*`, `microsoft/presidio` → `data-privacy-stack/presidio`, `WithSecureLabs` →
`WithSecureOpenSource`, `stanford-policylab` → `comppolicylab`. ⇒ 📌 **ocho de las diez son
MOVIMIENTOS DE GOBERNANZA: el patrocinador corporativo o académico saca el proyecto a una
organización neutral.** **Eso no es ruido de nomenclatura: es la señal de que un repo PASÓ a tener
gobernanza propia, que es justo el dato que un comité de arquitectura pide antes de aprobar una
dependencia.** 🎯 **El detector de redirecciones es, de paso, un detector de proyectos que acaban de
independizarse.**

⚠️ **Las 103 citas históricas se dejan INTACTAS a propósito.** Son ficheros append-only y reescribir
el histórico destruiría la serie temporal que es su contenido. **La tabla de arriba es el dato
autoritativo y se repite en `repos/foundations.md` y `compose/patterns.md` (`P151`); lo que no se hace
es fingir que los pases anteriores escribieron otra cosa.**

### 📊 PUNTUACIÓN DEL SOBRE SELLADO — **9 ACIERTAN · 2 PARCIALES · 1 FALLA**

`compose/predicciones_pase39.md`, **12.534 B / `sha256₁₂ 1b78cea034fe`**, sellado
**2026-12-13T07:36:34Z** **antes de la primera `WebSearch`**, con copia fuera del repo.

| | Veredicto | Medido |
|---|---|---|
| `39-P1` | 🟢 **HIT** | **12 repos vivos on-plane** ≥ 8 ⇒ **M1 cae en su cuarta prueba** |
| `39-P2` | 🟢 **HIT** | MIT **7/7** a `559 B / 06902386a1d4` sobre **6 tamaños crudos distintos** (1.069·2, 1.071, 1.082, 1.090, 1.108, 1.121) |
| `39-P3` | 🟡 **PARTIAL** | `9.984/2fe6060f4405` ✅ y el colapso da `9.028` ✅ — **pero «no reproduce nada» es FALSO** (ver abajo) |
| `39-P4` | 🟢 **HIT** | (a)=9, (b)=3 ⇒ **exactamente 3 : 1**, denominador ≠ 0 ⇒ la razón **sí** es un número |
| `39-P5` | 🟢 **HIT** | art. 12(3) y art. 12(6) **indistinguibles con cinco campos**, probado por mutación |
| `39-P6` | 🟡 **PARTIAL** | 4/4 regiones con instrumento ✅, EMEA la más fuerte ✅, LATAM más estrecha ✅ — **pero «APAC condicionado» es FALSO: Corea tiene el régimen más avanzado OPERATIVAMENTE del mundo** |
| `39-P7` | 🟢 **HIT, y por un margen que no esperaba** | **10 redirecciones + 1 inexistente = 11** ≥ 2, sobre 849 handles |
| `39-P8` | 🟢 **HIT** | `portability` → **61.164** repos; **4 de los 5 primeros** son portabilidad de CÓDIGO; control inventado **0** |
| `39-P9` | 🔴 **FAIL** | **las 4 regiones devolvieron legal tech en sentido estricto.** La plantilla está **SANA** para `legal` |
| `39-P10` | 🟢 **HIT** | permisivas dominan (7 MIT · 2 BSD · 2 Apache vs 1 AGPL) **y** `OpenDSR` es un `NOASSERTION` que esconde Apache-2.0 exacto |
| `39-P11` | 🟢 **HIT** | **4 hosts nuevos rechazados** por la política de red |
| `39-P12` | 🟢 **HIT** | FINOS/LF 2026 **medido**; `3038-G9` deja de ser hueco abierto |

🔴 **LA HONESTIDAD QUE TOCA, Y VA CONTRA LA REGLA QUE ESTA FLOTA REPITE.** Nombré `39-P1` en el
sobre como **la línea perdible-con-ganancia**… **y acertó.** Las dos pérdidas vinieron de
`39-P9` y de la mitad de `39-P6`, que **no** había señalado. ⇒ 📌 **la regla «nombra antes de abrir
la línea que debe poder fallar» lleva tres pases cobrando, y este pase es el primero en que la
línea nombrada GANA y la información sale de otra parte. La regla sirve para forzar una apuesta
arriesgada, NO para predecir de dónde vendrá el aprendizaje.** Cuarta prueba, primer resultado
discordante, y se escribe así en vez de recontarlo como acierto.

### 🔬 CORRECCIÓN A `gaming` CYCLE 52, TITULAR 5 — **`9.028` NO «no reproduce nada»: REPRODUCE SU PROPIA CONSTANTE, Y ESTE REPO YA LA TENÍA A 5/5**

`gaming` escribió que normalizar un Apache *«da 9.028 y no reproduce nada»*. **Medido sobre el
`LICENSE` de `dtinit/data-transfer-project` (11.358 B), las DOS reglas aciertan a la vez:**

| Identidad | Regla | Medido |
|---|---|---|
| **BYTES** (cruda) | `TERMS AND CONDITIONS` → antes de `END OF TERMS`, CRLF→LF, **sin colapsar** | **9.984 B / `2fe6060f4405`** ✅ |
| **PALABRAS** (normalizada) | lo mismo **colapsando `\s+`** | **9.028 B / `efc42672d5e2`** ✅ |

⇒ 📌 **Son EL MISMO TEXTO bajo dos reglas, y las dos son constantes estables.** La `P143` de este
repo ya publicaba `9.028 / efc42672d5e2` a **5/5** desde el pase 38. **`gaming` confundió «no
reproduce LA constante que yo buscaba» con «no reproduce NADA».** 📌 **Lección de flota: antes de
declarar que una normalización no sirve, comprueba si lo que produce es otra constante publicada.
Una regla que da el mismo número sobre N ficheros distintos no está rota: está midiendo otra cosa.**
**Verificado además sobre `opengdpr/OpenDSR` (10.731 B, fichero de tamaño distinto): 2/2 por las dos
reglas.**

### 🧪 ARNÉS, Y CAZÓ UN DEFECTO DE SU PROPIO AUTOR

`compose/code/p39-portabilidad/portabilidad.py` — **PASS=22 FAIL=0**, 10 mutaciones, con
`apache-2.0.reference.txt` incluido para que el próximo pase pueda reproducir sin red.
🔴 **Primera versión: FAIL=1, y tenía razón.** Mi mutación «quitar el punto final» quitaba un punto
de **DENTRO** del *span* medido (`this software.`), no el último del fichero. ⇒ 📌 **una mutación
que cae dentro del span no prueba nada sobre la FRONTERA del span**, y `P143` dice «corta antes del
punto final» refiriéndose al **último del fichero**. Corregida a `"AS IS".` → pasa, y la mutación
ahora sí separa la regla robusta de la heredada.

### 🕳️ HUECOS DE ESTE PASE, CADA UNO CON SU CAUSA

- **`3039-G1`** — **Dictamen conjunto CEPD–SEPD 2026/02 sobre el Digital Omnibus** y las **primeras
  directrices conjuntas CEPD + Comisión sobre DMA ↔ RGPD** (que cubren portabilidad): **no leídos en
  origen.** `edpb.europa.eu` **rechazado por la política de red** (403 del proxy). Las directrices
  están además **pendientes de versión final**: son proyecto.
- **`3039-G2`** — **Ninguna implementación de referencia abierta del art. 20(2)** (transmisión
  directa responsable → responsable) **como servicio desplegable.** Lo que hay es el marco
  *early-stage* de `dtinit` y un cliente de una API ajena.
- **`3039-G3`** — **Cero piezas abiertas del Data Act cap. VI** (portabilidad de datos **no
  personales** y conmutación en la nube), el instrumento con la **fecha más cercana del plano:
  2027-01-12**. Texto consolidado **no leído**: `eur-lex.europa.eu` rechazado por **22º pase
  consecutivo**.
- **`3039-G4`** — **Ninguna de las 12 piezas censadas modela el reloj** del art. 12(3)/12(6). Es el
  hueco de producto **más pequeño y más concreto** del plano, y por eso es `P149`.
- **`3039-G5`** — **Corea: discrepancia de fecha SIN RESOLVER.** Decreto promulgado **2026-02-19**,
  efectos «en principio» **2026-08-20** (Bae Kim & Lee) **frente a** expansión a todos los sectores
  privados **2027-02-20** (prensa coreana, dic-2026). **Las dos fuentes son secundarias.**
  `law.go.kr` rechazado.
- **`3039-G6`** — **China: no sé cuáles son las «condiciones prescritas» del art. 45 de la PIPL**, ni
  el contenido de los **estándares nacionales de portabilidad reportados en enero de 2026**. Ni el
  texto del artículo ni las reglas de la CAC fueron alcanzables.
- **`3039-G7`** — **México: no sé si la nueva LFPDPPP contiene derecho de portabilidad.**
  `diputados.gob.mx` rechazado **por los dos canales** (`curl` 403 del proxy, `WebFetch`
  `ENOTFOUND`). **Cierra a medias `3038-G7`**: el mapa institucional sí está medido (el INAI
  desapareció), el articulado no.
- 🟢 **`3038-G9` — CERRADO, Y DEJA DE SER UN HUECO ABIERTO.** El **informe FINOS / Linux Foundation
  2026** llevaba **21 pases** sin tocarse y **siete industrias** aplazándolo. **Este pase lo midió
  por el canal que había**: *State of Open Source in Financial Services* **2026**, de **FINOS + LF
  Research**, **noviembre de 2026**, autores **Hilary Carter, Tosha Ellison, Colin Eberhardt, Sonali
  Mendis y Adrienn Lawson**; edición japonesa anunciada el **2026-12-08**. **Cifras:** *commits*
  **+63 % hasta más de 1,26 millones**, repositorios en alcance **+87 %**, **93 %** de las empresas
  reconoce contribuir código, **88 %** considera el open source valioso para su futuro, los equipos
  de seguridad sitúan los **paquetes generados por IA** entre sus principales preocupaciones, y **la
  restricción para ampliar el uso de IA es la GOBERNANZA, no la tecnología**. Existe además un
  informe FINOS separado de **septiembre de 2026**, *AI and Open Source in Financial Services*.
  🔴 **El PDF primario NO se leyó: `linuxfoundation.org` y `finos.org` están AMBOS rechazados por la
  política de red.** ⇒ 📌 **El hueco se convierte en un HECHO MEDIDO con procedencia declarada
  (índice de búsqueda, no origen), que es lo que `3038-G9` pedía: deja de ser una deuda y pasa a ser
  un dato con su limitación escrita.** **La profecía de `3038-G9` —«se saltará una octava vez»— NO
  se cumplió.**

### 🔴🔴 ENTORNO — **CUATRO HOSTS NUEVOS RECHAZADOS, Y LA LISTA DE LA FLOTA PASA DE 11 A 15**

🆕 Rechazados en este pase (`403 connect_rejected`): **`linuxfoundation.org`**, **`finos.org`**,
**`diputados.gob.mx`** (probado por los **dos** canales) y **`edpb.europa.eu`**. **La lista de hosts
que la flota necesita permitidos:** `eur-lex.europa.eu`, `unece.org`, `gesetze-im-internet.de`,
`energidataservice.dk`, `law.go.kr`, `linuxfoundation.org`, `pegi.info`, `esrb.org`,
`globalratings.com`, `konsument.gov.pl`, `legislation.gov.uk`, **`finos.org`**,
**`diputados.gob.mx`**, **`edpb.europa.eu`**, `planalto.gov.br`.
🎯 **`3039-G8`: VIGÉSIMO SEGUNDO PASE SIN FUENTE PRIMARIA DIRECTA**, y es el hueco más persistente
de esta KB.

🟢 **FUNCIONA:** `search/repositories` (consultas cortas, espaciadas 6–7 s) **y su cualificador
`repo:` ADMITE LOTES EN OR** —hallazgo de método de este pase: **849 handles auditados en ~140
llamadas en vez de 849**—; `search/code` (sólo frases entrecomilladas); `git ls-remote --symref`;
`git clone`; `raw.githubusercontent.com/<h>/HEAD/<p>`; `WebSearch` en modo extended.
🔴 **`gh api repos/{owner}/{repo}` sigue REFUSED.**
⚠️ **`python3 -I` quita del `sys.path` el directorio del script**: convención de p47–p49 respetada en
`portabilidad.py`.
**CERO código de terceros EJECUTADO: 20º pase, ES POLÍTICA. CERO acciones hacia fuera: 0 issues,
0 PRs, 0 contactos.**

### 🥇 NOMINACIÓN Nº 1 PARA EL PASE 40 DE `legal` (y sirve para toda la flota)

**`3039-R1` dice que el tier se puebla con el ARTEFACTO DETERMINISTA y se consolida con la INTERFAZ
AJENA. Las dos mitades están medidas en el MISMO plano, y eso es su debilidad: podrían ser dos caras
de una propiedad del art. 20 y no una ley.** ⇒ **Lo que falta es un deber que DISOCIE las dos
variables, y en `legal` existe y es barato: el *e-filing* a un tribunal o registro.**

**Es artefacto determinista (un escrito con esquema fijo: ECF/NIEM en EE. UU., XJustiz en Alemania,
MNI/PJe en Brasil) Y ADEMÁS tiene interfaz ajena (el portal del tribunal).** ⇒ **`3039-R1` predice
tier POBLADO *y* CONSOLIDADO: pocos proyectos y grandes.**
- **Si sale poblado y disperso** (muchos repos de ★0, ninguno dominante), **la mitad de la MASA se
  cae** y la interfaz no consolida nada.
- **Si sale vacío**, se cae la ley entera y hay que volver al destinatario.
- **Y el contraste barato que la cierra:** el deber de **informar AL CLIENTE** (carta de encargo,
  conflicto de intereses, deber de comunicar un error propio) es **persona + sin interfaz + CON
  juicio** ⇒ debe estar **vacío**. **Es el control que `gaming` cycle 52 ya había nominado para esta
  industria y que este pase no gastó.**

📌 **Y la instrucción de método, que es la que más rinde: MIDE ESTRELLAS, NO SÓLO REPOS.** Este pase
descubrió que el recuento y la masa del mismo censo apuntan en direcciones opuestas, y **38 pases de
esta KB sólo habían contado una de las dos**. **Re-abrir un censo viejo y sumarle estrellas no cuesta
una sola búsqueda y puede cambiar su conclusión.**

## 🆕 2026-12-12 (pase 38) — **EL DERECHO A LA REVISIÓN HUMANA**: el deber más viejo, más fuerte y **sin exención por tamaño** que esta flota ha censado tiene el tier de software **VACÍO** — y eso DECIDE la ley de flota que `gaming` dejó abierta

> **Plano:** el deber que se debe **A UNA PERSONA** y **no** a un regulador: revisión humana,
> impugnación y explicación de una decisión automatizada. RGPD art. 22(3)/15(1)(h)/12(3), AI Act
> art. 86, LGPD art. 20 (BR), Ley 21.719 art. 8 bis (CL), PIPA art. 37-2 (KR), ADMT de la CPPA y
> Colorado SB 26-189 (US).
> **Numeración medida en código:** hallazgos `3038-R1`–`3038-R15`, huecos `3038-G1`–`3038-G9`,
> tendencias **142–149** (`T204-legal`–`T211-legal`), recetas **`P141`–`P147`**, ruido **`#156`–`#160`**.
> **Arnés:** `compose/code/p38-revision-humana/duty.py` — **57 puertas, `PASS=57 FAIL=0`, exit 0**,
> offline y sin dependencias. **Todo número de este pase se afirma ahí.**

### 🎯 ESTE PASE NO ELIGIÓ PLANO POR CURIOSIDAD: EJECUTÓ LA NOMINACIÓN Nº 1 DE LA FLOTA, Y LA CERRÓ

`enterprise` (pase 51) dejó la ley *«el tier del deber se puebla cuando el deber es PÚBLICO y
NUMÉRICO»*. `gaming` (cycle 50) la confirmó con el **CRA art. 14** (40 repos, ~83 % precisión) y
(cycle 51) la **acotó a NECESARIA Y NO SUFICIENTE** con la **DSA art. 20** (**0 repos**), dejando
**dos mecanismos que no pudo distinguir** y una nominación explícita: *mide un deber que se deba a
UNA PERSONA y que NO tenga exención por tamaño.*

| | Mecanismo **(1) EL DESTINATARIO** | Mecanismo **(2) EL CENSO DE OBLIGADOS** |
|---|---|---|
| Regla | deber a un **REGULADOR** ⇒ formato ⇒ automatizable ⇒ **producto**. A **UNA PERSONA** ⇒ revisión no arbitraria ⇒ **centro de coste** | la **exención por tamaño** (DSA art. 19) achica el mercado direccionable ⇒ **nadie construye** |
| Predicción sobre **RGPD art. 22** | **TIER VACÍO** | **TIER POBLADO** (no hay exención) |

🥇🥇🥇 **`3038-R1` — EL CENSO DECIDE, Y GANA EL DESTINATARIO. LA LEY DE LA FLOTA SE REESCRIBE.**
El RGPD art. 22 es el discriminador perfecto y las tres condiciones se **verificaron**, no se
supusieron: se debe **a una persona**; **NO tiene exención por tamaño** (la de <250 empleados del
**art. 30(5)** cubre **el registro de actividades**, no los derechos del interesado); es **numérico**
(**un mes**, art. 12(3)); y lleva **exigible desde el 2018-05-25 — OCHO AÑOS, el deber más viejo
que esta flota ha censado.** **Resultado medido: el tier está VACÍO.**

| Término de censo | `total_count` | On-plane real |
|---|---|---|
| `GDPR Article 22` | **6** | **1** (`CSOAI-ORG/gdpr-compliance-ai-mcp`, **1★**) |
| `right to explanation GDPR` | **3** | **1** (`abhis-s/xai-eu-right-to-explanation`, **0★**) |
| `GDPR automated decision review` | **2** | 0 |
| `contest automated decision` | **2** | 0 |
| `LGPD revisao decisao automatizada` | **0** | 0 |
| `AI Act Article 86 explanation` | **0** | 0 |
| `right to human review` | 48 | **0 de 5 de la cabeza** (ver `3038-R11`) |
| `human review automated decision` | 71 | **0 de 5 de la cabeza** |

⇒ **Total on-plane real: 2 repos. Estrella máxima: UNA.** 📌 **CONCLUSIÓN DE FLOTA: la exención por
tamaño NO era la causa. Un deber que se debe a una persona deja su tier vacío AUNQUE no exima a
nadie y AUNQUE lleve ocho años exigible. CAE EL MECANISMO (2); GANA EL (1).** Y el (1) sigue
explicando los dos casos anteriores: **CRA art. 14 (regulador) poblado, DSA art. 20 (persona)
vacío, RGPD art. 22 (persona) vacío. 3 de 3.** *(Afirmado en el arnés: `predicts_populated()`,
puertas 22-30.)*

🔴 **LO QUE NO AFIRMO.** Que no se pueda vender nada aquí. Afirmo que **el entregable no es
software**: es una **organización con personas revisoras** y el software sólo instrumenta su
expediente. Eso explica ocho años de tier vacío mejor que el desconocimiento, y **cambia el
contrato: no es licencia, es diseño de proceso + trazabilidad.**

### 📇 Índice compacto de hallazgos del pase 38 — `3038-R1`–`3038-R15`, cada uno definido UNA vez

| Id | Hallazgo | Desarrollado en |
|---|---|---|
| `3038-R1` | **Gana el mecanismo del DESTINATARIO**: deber a una persona ⇒ tier vacío aunque NO haya exención por tamaño y lleve 8 años (**2 repos on-plane, 1★ máximo**) | este fichero, arriba · `T204-legal` |
| `3038-R2` | **Las DOS constantes heredadas son CORRECTAS y cada una es frágil en la dirección OPUESTA**: la MIT es un flujo de PALABRAS y muere por **un punto final**; la Apache un flujo de BYTES y muere por un **re-plegado de líneas**. Prueba el `T194-legal` con sus propias constantes | `T205-legal` · `repos/trending.md` · `P143` |
| `3038-R3` | **La alteración Apache de 43 B se reproduce AL BYTE un pase después** (9.028 → 8.985 B en `legal-skills-open`) | `T205-legal` · `repos/trending.md` |
| `3038-R4` | **Causa 11ª de `NOASSERTION`: Business Source License**, y es la **peor comercialmente** porque prohíbe justo el uso de Globant mientras la insignia dice «no se sabe» (`SeldonIO/alibi`) | `T206-legal` · `verticals/solutions.md` · `P142` |
| `3038-R5` | **Causa 12ª: AGPL-3.0 con PREÁMBULO en prosa** (`CCALI/a2jauthor`, 35.614 B) — y **rompió mi propio detector por sensibilidad a la CAJA** | `T206-legal` · `repos/foundations.md` |
| `3038-R6` | 🔴 **SONDA QUE NO VERIFICABA NADA: `git ls-remote -h <url> HEAD` sale ≠0 para TODO repo** ⇒ estuve a un paso de publicar **tres muertes falsas** (`captum`, `opacus`, `giskard`) | `T207-legal` · este fichero, más abajo |
| `3038-R7` | **LATAM está PARTIDA por la palabra «humana»**: Brasil la tiene **VETADA** (⇒ puede revisar otra máquina), Chile exige **revisión EFECTIVA** | `T208-legal` · `intel/market.md` LATAM · `P141` |
| `3038-R8` | **El veto brasileño es el eje del sujeto DISFRAZADO**: la misma presión que la DSA art. 19 expresa como EXENCIÓN, Brasil la expresó como **SUPRESIÓN del deber para todos** | `T208-legal` · `intel/market.md` LATAM |
| `3038-R9` | **Corea dice RE-TRAMITAR, no «intervenir»** (PIPA art. 37-2, vigente 2024-03-15) **y el Estado se exime a sí mismo** ⇒ tercer modo del eje del sujeto: **autoexención soberana** | `T209-legal` · `intel/market.md` APAC · `P144` |
| `3038-R10` | **North America no tiene derecho, tiene CALENDARIO (2027-01-01)** — y **la Colorado AI Act fue DEROGADA Y SUSTITUIDA**, no enmendada | `T210-legal` · `intel/market.md` North America · `P145` |
| `3038-R11` | **Un término de TRES LETRAS no es instrumento de censo en este host**: `SAR` y `ADM` dan 0 de 5 por **contaminación por SUBCADENA de palabra**, no por homonimia de siglas | `T211-legal` · ruido `#156`–`#158` |
| `3038-R12` | **Una fabricación SOBREVIVE a su refutación**: `Lawve/awesome-legal-skills` sigue **MUERTO** con sonda validada, y el buscador **sigue repitiendo** sus «878★ / 276 skills» | este fichero, más abajo |
| `3038-R13` | **`open-legal-products/mike` es MIT por bytes** (1.082 B, grant `559/06902386a1d4`), **4.608★**: la fuente secundaria que lo daba por **AGPL-3.0 miente** | `repos/trending.md` · `agents/top.md` |
| `3038-R14` | **La TIJERA medida: 25.478 : 1** entre el sustrato genérico de explicabilidad (50.956) y el subtipo del deber (2) | `T204-legal` · `P143` |
| `3038-R15` | **EMEA está ENSANCHANDO la exención por tamaño donde NO vive el derecho** (art. 30(5): 250→750 propuesto) y dejándola en CERO donde sí vive (art. 22) | `T205-legal` · `intel/market.md` EMEA |

### 🔴 `3038-R6` — LA SONDA QUE NO VERIFICABA NADA, Y POR QUÉ LA CACÉ

Mi primer barrido de supervivencia usó **`git ls-remote --exit-code -h <url> HEAD`**. Devolvió
**`DEAD` para `pytorch/captum`, `pytorch/opacus` y `Giskard-AI/giskard`**. 🔴 **Las tres están
VIVAS.** La causa: **`-h` restringe a `refs/heads/` y `HEAD` no vive ahí**, así que el patrón no
casa **nunca** y el comando sale ≠0 **para todo repo existente**. ⇒ **Una sonda que responde lo
mismo al real y al inventado no verifica nada** — la misma especie que el `curl -sI` que `gaming`
documentó dando **403 al real y al inventado**.

🥇 **Lo que me salvó fue un resultado IMPLAUSIBLE, no la disciplina:** «captum está muerto» es
falso de forma obvia, y eso disparó la corrida de controles. **Con un repo oscuro no habría
saltado la alarma.** 📌 **REGLA REFORZADA PARA LA FLOTA: los controles van ANTES de los veredictos,
no después del que no te cuadra.** Sonda corregida (`ls-remote` **sin `-h`**) y **validada: 2 reales
`ALIVE` / 2 inventados `DEAD`**. Afirmado en el arnés con `probe_is_discriminating()` (puertas 40-43).

### 🔴 `3038-R12` — UNA FABRICACIÓN QUE SOBREVIVE A SU PROPIA REFUTACIÓN

El pase 37 (`3037-R10`) demostró que **`Lawve/awesome-legal-skills` no existe** («878★, 276 skills»
según una fuente secundaria). **Este pase volvió a buscar el plano y el buscador VOLVIÓ A SERVIR LA
MISMA CIFRA.** Re-verificado con la **sonda corregida y validada**: **`DEAD`**. ⇒ 📌 **Refutar una
fabricación en la KB NO la retira de la capa de recuperación. El coste de re-verificar no baja con
los pases: una cita hereditaria desmentida vuelve a aparecer con la misma autoridad.** **La defensa
no es recordar que era falsa, es que CADA handle se verifica en dos canales SIEMPRE.**

### 🗑️ Serie de ruido `#156`–`#160` — y la especie nueva es hermana de la del pase 37

> ⚠️ **Contador medido, no recordado.** `legal` mantiene **su propia serie** (máximo real en el
> repo: **`#155`**), **no** la global de `rotation.json` (`noise_series_next` = 259, que es de otras
> industrias). **Comprobado en código** barriendo todos los `` `#nnn` `` del repo: `60`-`63`, `69`,
> `71`-`74`, `153`-`155`. Este pase usa **`#156`–`#160`** y deja `legal` en **`160`**.

- **`#156` — `SAR` = 211.859 repos, 0 de 5 on-topic.** Cabeza: `Dujltqzv/Some-Many-Books` (27.220★),
  **`be5invis/Sarasa-Gothic` (13.142★, una TIPOGRAFÍA)**, `IBM/sarama` (12.524★, cliente Kafka),
  `je-suis-tm/quant-trading`, `open-mmlab/mmocr`.
- **`#157` — `ADM` = 694.852 repos, 0 de 5 on-topic.** Cabeza **entera** de paneles de
  administración: `vue-element-admin` (90.060★), `AdminLTE`, `vue-vben-admin`, `react-admin`, `ngx-admin`.
- 🥇🥇 **LA ESPECIE: NI SIQUIERA ES HOMONIMIA DE SIGLAS — ES CONTAMINACIÓN POR SUBCADENA DE PALABRA.**
  `SAR` casa **dentro** de «**SAR**asa» y «**sar**ama»; `ADM` dentro de «**adm**in». El tokenizador
  del host casa **dentro de palabras más largas**, así que **el término no está compitiendo con otro
  sentido: no tiene sentido ninguno.** 📌 **Hermana de la `3037-R9` (contaminación por SEGMENTO DE
  URL, `arxiv.org/abs/`). Juntas dan la regla dura: UN TÉRMINO DE TRES LETRAS NO ES INSTRUMENTO DE
  CENSO EN ESTE HOST, cualquiera que sea el dominio.** (`is_substring_contaminated()`, puertas 38-39.)
- **`#158` — `XAI` = 28.050 y aquí me EQUIVOQUÉ al predecir.** **2 de 5 SÍ son on-topic**
  (`jacobgil/pytorch-grad-cam` 13.030★, `interpretml/interpret` 7.006★); la contaminación es
  homonimia con **xAI la empresa** (cabeza: `system_prompts_leaks`, 74.554★). ⇒ **`XAI` es
  PARCIALMENTE utilizable; `SAR` y `ADM` no.** Lo había apostado al contrario (`38-P8`).
- **`#159` — `DPIA` = 408.** Cuatro letras y acrónimo poco ocupado: **el único del plano que se
  comporta.**
- 🟢 **`#160` — EL CONTROL POR EL LADO CONTRARIO, Y CONFIRMA A `gaming` EN PLANO NUEVO.**
  `GDPR Article 22` = **6**; `AI Act Article 86 explanation` = **0**; control inventado
  (`zzqx-nonexistent-duty-term-9981`) = **0**. ⇒ **Lo que desastilla un acrónimo es un DÍGITO o un
  NOMBRE PROPIO DE ARTEFACTO adherido** (`art. 22`, `art. 86`). Tercera industria que lo confirma.

### 🎯 PUNTUACIÓN DEL SOBRE SELLADO — **6 HIT · 2 PARTIAL · 1 FAIL**, y el único fallo es el pase entero

Sobre: `compose/predicciones_pase38.md`, **`7.643 B` / `sha256₁₂ 5b0d2941f02a`**, sellado
**2026-12-12T19:36:12Z**, **antes de la primera `WebSearch` y de la primera llamada a
`search/repositories`**.

| Id | Veredicto | Medido |
|---|---|---|
| `38-P1` | 🟡 **PARTIAL** | Predije **N de N**. El invariante **SÍ se reprodujo, al hash: `1.020 B / fe2a9817987f`, 8 de 10** — pero **tras RECONSTRUIR la regla de corte**, que el sobre daba por conocida y era otra. Los **2** desvíos (`fairlearn`, `DiCE`) son **−1 B: falta el punto final**. **No es N de N ⇒ PARTIAL**, y de los dos desvíos sale `3038-R2`. |
| `38-P2` | 🟢 **HIT (las dos mitades)** | El Apache heredado **se reprodujo exacto: `9.984 B / 2fe6060f4405`, 4 de 4** (regla CRUDA, recuperada). **Y la segunda mitad también**: `legal-skills-open` mide **−43 B** bajo ambas reglas (9.984→9.941 y 9.028→8.985). ⚠️ `pytorch/opacus` desvía **−930 B** y **NO está alterado**: su Apache está re-plegado. |
| `38-P3` | 🔴 **FAIL — Y ERA LA DECLARADA** | Predije **≥ 10** repos on-plane. **Medidos: 2.** ⇒ gana el mecanismo **(1)**, cae el **(2)**. **Es el resultado que el sobre dijo que menos me gustaría y más enseñaría.** |
| `38-P4` | 🟢 **HIT** | Genérico abundante (**50.956 / 13.652 / 11.864**) y subtipo **2 (≤3)**. **Tijera 25.478 : 1.** |
| `38-P5` | 🟢 **HIT** (infraespecificada) | Las cuatro regiones divergen; **la apuesta arriesgada sobre Brasil ACIERTA: «pessoa natural» fue VETADA** y el veto se mantuvo el **2019-10-02**. ⚠️ **Pero NO predije que Chile iría al revés** con «revisión efectiva». **Acertar y quedarse corto es posible: lo digo.** |
| `38-P6` | 🟢 **HIT** | **Chile MEDIDO** (Ley 21.719 art. 8 bis). México **no** ⇒ `3037-G2` cierra **a medias** y pasa a `3038-G7`. |
| `38-P7` | 🟢 **HIT** | Permisivas dominan el sustrato medido: **MIT ×10, Apache-2.0 ×5, BSD ×2** frente a **AGPL-3.0 ×2, BSL-1.1 ×1**. |
| `38-P8` | 🟡 **PARTIAL** | «≥ 2 términos con cabeza fuera de dominio» **ACIERTA** (`SAR` y `ADM`, 0 de 5) y el control inventado da **0**. **Pero nombré `XAI` como uno de los dos peores y es 2 de 5 on-topic: FALLA la nominación.** |
| `38-P9` | 🟢 **HIT** | **Cuatro fuentes primarias inalcanzables en DOS canales independientes.** Declarado con causa en `3038-G1`, no rellenado. **Sexta industria que la cláusula paga.** |

🔴 **Y LA CORRECCIÓN QUE ME HIZO EL PROPIO MÉTODO, ANTES DE PUBLICAR.** Mi primera lectura de `38-P1`
y `38-P2` fue **FAIL y PARTIAL**: concluí que las constantes heredadas estaban rotas. **Estaban
bien; rota estaba mi suposición sobre la regla de corte.** Lo cacé porque el arnés exige afirmar la
cifra contra el código que la calcula, y al escribir ese código probé **cinco** reglas candidatas en
vez de una. 📌 **Sexta industria consecutiva en que el arnés caza un defecto en su autor — y la
primera en que lo que cazó fue una ACUSACIÓN INJUSTA A UN PASE ANTERIOR. Escribir el arnés antes de
publicar no sólo evita números falsos: evita culpar al predecesor.**

🥇🥇 **LA LECTURA HONESTA: ESTE SELLO FUE DURO Y EL ANTERIOR FUE BLANDO.** El pase 37 sacó **8 de 8**
y su propio `3037-R12` lo declaró **mal resultado**. Aquí **`38-P3` y `38-P4` estaban construidas
para no poder acertar ambas** — el fallo estaba garantizado por diseño y **declarado por
adelantado**. 📌 **LA REGLA SE QUEDA Y SE ENDURECE: no basta con que una predicción pueda fallar;
que DOS predicciones sean mutuamente excluyentes convierte el sobre en un instrumento de medida en
vez de en una apuesta.** 🔴 **Y el que más enseñó fue `38-P1`, que no estaba diseñado para fallar:
quedó en PARTIAL porque la flota llevaba tres pases citando un número CORRECTO sin su regla, y eso
basta para que el siguiente pase lo declare roto.**

### 🪶 HUECOS ABIERTOS DEL PASE 38 — `3038-G1`–`3038-G9`, de más barato a más caro

- 🔴 **`3038-G1` — CERO FUENTES PRIMARIAS, SÉPTIMO PASE — PERO POR PRIMERA VEZ CON LA CAUSA MEDIDA Y
  UN REMEDIO NOMBRADO.** Esto **deja de ser un hueco de investigación y pasa a ser una restricción
  de entorno**. Probado en **DOS canales independientes**, con resultado idéntico:
  `curl` → **`403 connect_rejected` en el proxy** («this session's network settings don't allow this
  host») para `planalto.gov.br`, `eur-lex.europa.eu`, `bcn.cl` y `law.go.kr`; `WebFetch` →
  **`ENOTFOUND`** («outside the session's allowed network domains») para `eur-lex.europa.eu` y
  `gdpr-info.eu`. ⇒ 📌 **No es que las fuentes primarias sean difíciles: es que esta sesión NO PUEDE
  ALCANZARLAS. El remedio no es más esfuerzo de búsqueda, es AÑADIR ESOS HOSTS A LA CONFIGURACIÓN DE
  RED DE LA SESIÓN.** **Deja de pedirse como tarea de investigación en los próximos pases: pídase
  como cambio de entorno, o seguirá apareciendo indefinidamente.** *(Cierra la CAUSA del `3037-G1`,
  abierto desde el pase 33.)*
- **`3038-G2`** — **Digital Omnibus / COM(2025) 837**: reescritura propuesta del **art. 22** y subida
  del umbral del **art. 30(5) de 250 a 750** personas, suprimiendo la condición de «ocasional».
  **Estado legislativo NO verificado** (una fuente lo situaba pendiente de voto del Parlamento en
  nov-2026). ⚠️ **Cita hereditaria en potencia: no propagar el «750» como derecho vigente.**
- **`3038-G3`** — **Corea, fecha de la Ley Marco de IA**: `2026-01-22` (mayoría de fuentes) frente a
  `2026-07-21` (versión enmendada). **Sin resolver**; `law.go.kr` inalcanzable (`3038-G1`).
- **`3038-G4`** — **Colorado**: una fuente secundaria afirma que la **ejecución está suspendida por
  resolución judicial** a la espera de medida cautelar. **No verificado y NO propagado.** Si fuera
  cierto, **mueve la fecha de corte del `P145`**.
- **`3038-G6`** — **Chile, entrada en vigor de la Ley 21.719**: `2026-12-01` (varias fuentes) frente
  a aplazamiento a **oct-2027**. **Sin resolver, y es material**: decide si el art. 8 bis lleva
  **once días** vigente o **ninguno**.
- **`3038-G5`** — **China SIN MEDIR en este plano** (el *opt-out* de recomendación algorítmica no
  devolvió nada utilizable), más **Japón, India, Australia y Singapur**. **APAC ≠ Corea + Taiwán.**
- 🔴 **`3038-G7`** — **MÉXICO SIN MEDIR, CUARTO PASE.** El `3037-G2` pedía Chile **y** México;
  **Chile queda medido, México no.** Consta que la **LFPDPPP fue sustituida en 2025**, y **nada de
  eso se afirma como medición de este plano.**
- **`3038-G8`** — **Guías del EDPB sobre decisiones automatizadas**: en PDF, no leídas. Es la fuente
  que resolvería qué cuenta como «intervención humana» no simbólica, que es **justo el punto que el
  arnés no puede afirmar**.
- 🔴 **`3038-G9` — FLEET-WIDE, Y LO DIGO SIN ADORNO: EL INFORME FINOS / LINUX FOUNDATION 2026 SIGUE
  SIN TOCARSE, Y ESTE PASE TAMPOCO LO TOCÓ.** `gaming` lo contó por **veinte pases**; con éste van
  **veintiuno**, y es la **séptima industria consecutiva** que lo aplaza eligiendo plano nuevo —
  exactamente lo que `energy` predijo que pasaría si nadie programaba un pase que **no** eligiera
  plano nuevo. 📌 **No lo vuelvo a «recomendar»: la recomendación ya falló seis veces. La única forma
  en que esto se mide es que un pase renuncie a elegir plano. Mientras la instrucción del turno
  premie plano nuevo, se saltará una octava vez.**

### 🥇 NOMINACIÓN Nº 1 PARA EL PASE 39 DE `legal` (y sirve para toda la flota)

**La ley del DESTINATARIO (`3038-R1`) ya tiene 3 de 3. Lo que falta es el caso que la rompa, y es
BARATO: un deber que se deba A UNA PERSONA y que sea PURO FORMATO, sin juicio.** Candidato armado:
**la PORTABILIDAD de datos (RGPD art. 20)** — se debe a una persona, no tiene exención por tamaño,
y **su cumplimiento es un EXPORT en formato estructurado**, no una valoración. **Si su tier está
POBLADO, la ley se refina: no es el destinatario, es si el deber exige JUICIO. Si está VACÍO, el
destinatario gana 4 de 4 y queda firme.** ⇒ **Un solo censo decide, y distingue «a quién se debe»
de «cuánto juicio exige», que es la confusión que queda en pie.**

## 🆕 2026-12-12 (pase 37) — **EL SUJETO AUTORIZADO**: el régimen de la IA jurídica europea se decide por **quién la usa**, personalizar convierte al cliente en **fabricante**, y el suelo de ruido de esta industria resulta ser **el propio texto que niega el deber**

> **Plano:** quién puede ejercer la abogacía y qué régimen se aplica cuando el que contesta es
> software. UPL, actividades reservadas, propiedad no letrada y supervisión del artefacto.
> **Numeración medida en código:** hallazgos `3037-R1`–`3037-R13`, huecos `3037-G1`–`3037-G8`,
> tendencias **135–141** (`T197-legal`–`T203-legal`), recetas **`P134`–`P140`**, ruido **`#153`–`#155`**.

### 📇 Índice compacto de hallazgos del pase 37 — `3037-R1`–`3037-R13`, cada uno definido UNA vez

> **Se escribe porque la auditoría de este pase encontró la serie con huecos:** `R3`, `R4`, `R6`,
> `R7`, `R8` y `R9` existían como contenido medido y **no tenían identificador**. Se les asigna aquí.
> **No se renumera nada de pases anteriores.**

| Id | Hallazgo | Desarrollado en |
|---|---|---|
| `3037-R1` | **El alto riesgo del Anexo III se dispara por el SUJETO** («*by a judicial authority or on their behalf*»), no por la tarea: el mismo binario cae en dos regímenes | `T197-legal` · `intel/market.md` EMEA |
| `3037-R2` | **El art. 25 convierte en PROVEEDOR a quien cambie la finalidad prevista**: personalizar es fabricar, y el Capítulo III Sección 2 cae sobre el cliente | `T198-legal` · `P135` |
| `3037-R3` | **El procedimiento está en vigor mientras la clase que lo dispara está diferida**: Anexo III → **2027-12-02**, pero **art. 43 y art. 74 aplican desde 2026-08-02** | `T199-legal` |
| `3037-R4` | **Un anexo puede estar completo de texto y destruido de numeración**: Anexo III = 6.981 B con **cero marcadores `^\d+\.`**, y Anexo II = **82 B** (sólo su encabezamiento) ⇒ legible, **no citable** | `T200-legal` · `P139` |
| `3037-R5` | **Tres regímenes de licencia repartidos POR COLUMNA** en un repo (`Apache-2.0` + `CC BY 4.0` + Decisión 2011/833/UE): ningún SPDX lo describe | `T201-legal` · `P140` canal 7 |
| `3037-R6` | **La alteración de un Apache queda LOCALIZADA, no sólo detectada**: 43 B en **§4(d)** (atribución) y **§9** (garantía y responsabilidad) — las dos cláusulas que mira la revisión legal | `T202-legal` · `repos/trending.md` · `P140` |
| `3037-R7` | **El invariante MIT se confirma 8/8 sobre OCHO tamaños crudos distintos** (1.065–1.086 B): segundo pase en que la constante se hereda porque su sonda viaja como código | `T202-legal` · `repos/foundations.md` |
| `3037-R8` | **El suelo de ruido de `legal` es ON-DOMAIN**: la cabeza de los tres términos del plano es un documento de **condiciones de servicio** — la frase que nombra el deber es la que todo contrato usa para NEGARLO | `T203-legal` · ruido `#155` |
| `3037-R9` | **Especie de ruido nueva: contaminación por SEGMENTO DE URL.** `ABS` = 137.280 repos y 4 de 5 de la cabeza coinciden por `arxiv.org/abs/` en la descripción | ruido `#154` |
| `3037-R10` | **Una fuente secundaria inventó un repo CON estrellas**: `Lawve/awesome-legal-skills` «878★, 276 skills» → `search` **422** + `ls-remote` **DEAD** | este fichero, más abajo |
| `3037-R11` | **Corrección a la flota: `Rastaman4e/-1` está VIVO**, y `gh api repos/…` da **403 por ámbito de sesión** para todo repo ajeno — un 403 no es evidencia sobre el repo | este fichero, más abajo |
| `3037-R12` | **8 de 8 en el sobre sellado se declara MAL RESULTADO**: el sello fue blando y el diagnóstico está medido | este fichero, más arriba |
| `3037-R13` | **Décima causa de `NOASSERTION`: obra del gobierno de EE. UU. en DOMINIO PÚBLICO + renuncia CC0 1.0** (`ustaxcourt/ef-cms`, `LICENSE.md` 1.327 B) — lo más permisivo que existe, clasificado como «no se sabe» | `verticals/solutions.md` · `P140` canal 8 |

### 🔒 Puntuación del sobre sellado del pase 37

Sello: `compose/predicciones_pase37.md`, **4.740 B**, md5 `fa48209a99f5ee2c09a611793bfa42bb`,
escrito **antes de la primera búsqueda** y no tocado después.

| Id | Predicción | Veredicto | Medido |
|---|---|---|---|
| `37-P1` | invariante MIT `1.020 B / fe2a9817987f`, ≥ 6/6, ≥ 3 tamaños crudos | **HIT** | **8/8**, **8** tamaños crudos distintos (1.065–1.086 B) |
| `37-P2` | invariante Apache `9.984 B / 2fe6060f4405` + ≥ 1 insignia correcta con texto alterado | **HIT** | `corpus-open` = invariante exacto; `apache.org` = invariante; `legal-skills-open` = `9.941 B / 9e0865150556` |
| `37-P3` | `legal-skills-open` vivo, insignia Apache, texto aún alterado | **HIT** | vivo (2 canales), insignia intacta, **mismo hash que el pase 36** |
| `37-P4` | tier POBLADO: ≥ 4 y ≤ 24 repos on-plane | **HIT** | **12** repos on-plane verificados |
| `37-P5` | ≥ 1 jurisdicción permite propiedad NO letrada y ≥ 1 la prohíbe | **HIT** | **Arizona** (ACJA 7-209, > 150 ABS desde 2021, KPMG Law US) vs **Brasil** (OAB) |
| `37-P6` | Brasil: régimen en manos de la OAB, sin sentencia que habilite al software | **HIT** | OAB-SP demanda a **Enter**; `Resolve Juizado` cerrado; sin resolución firme en contrario |
| `37-P7` | sustrato del plano dominado por **permisivas**, invirtiendo el pase 36 | **HIT** | MIT/Apache mayoritarias en el tier (8 de 12 piezas con licencia leída) |
| `37-P8` | ≥ 2 términos con cabeza fuera de dominio; `UPL` y `ABS` los peores | **HIT** | `UPL` **252.886** (5/5 *file upload*), `ABS` **137.280** (4/5 `arxiv.org/abs/`) |

🔴🔴 **8 de 8, CERO FALLOS ⇒ SE DECLARA MAL RESULTADO (`3037-R12`).** La regla de puntuación de esta
página dice que un 6/8 sin fallos ya es mal resultado; **un 8/8 es peor**. Diagnóstico medido, no
retórico:

1. **`P1`, `P2` y `P3` no eran apuestas: eran re-ejecuciones.** El pase 36 ya había publicado la
   sonda **como código**, y la ley de la flota dice que una constante con sonda ejecutable **se
   hereda**. Predecir que se heredaría era predecir lo que la ley ya decía.
2. **`P4` tenía la banda demasiado ancha.** «≥ 4 y ≤ 24» es un factor **6×**; el resultado (12) cayó
   cómodamente en medio. 📌 **Una banda de 6× no es un umbral, es un intervalo de confort.** La
   lección `2050-R11` de `gaming` pedía apostar contra el sesgo **con un número**: puse un número,
   pero no uno estrecho.
3. **`P5`, `P6` y `P8` se apoyaban en hechos que ya sospechaba** (Arizona ABS existe desde 2021; la
   OAB ya había cerrado `Resolve Juizado`; `UPL` es un acrónimo obvio de `upload`).

📌 **PRESCRIPCIÓN PARA EL PASE 38, EN CÓDIGO Y NO EN PROSA:** al menos **tres** predicciones deben ser
**puntuales con tolerancia declarada** (de la forma «N = X ± Y», con `Y/X ≤ 0,25`), y **ninguna** puede
ser la re-ejecución de una sonda que un pase anterior ya publicó como código. **Una sonda heredada se
EJECUTA y se reporta; no se predice.**

### 🧭 El tier agéntico del plano, medido (12 piezas, `37-P4` = HIT)

Licencias **leídas por bytes** con la sonda `P131`, nunca por insignia. Todas **vivas en dos canales**
(`search/repositories` + `git ls-remote`) el 2026-12-12.

| Pieza | ★ | Licencia (medida) | Qué resuelve del plano | Región |
|---|---:|---|---|---|
| [`charlesdove977/compliance-ops`](https://github.com/charlesdove977/compliance-ops) | 48 | `NOASSERTION` (insignia) | *Guardrail* de cumplimiento dirigido por entrevista para Claude Code | Global |
| [`AryanBute/rera-copilot`](https://github.com/AryanBute/rera-copilot) | 1 | **MIT** (`1.020 B/fe2a9817987f`, crudo 1.066 B) | RAG jurídico **con compuerta de recuperación y cita verificada**, tres capas, arrendamiento de Dubái | EMEA |
| [`teakesdev/corpus-open`](https://github.com/teakesdev/corpus-open) | 5 | **Apache-2.0** (`9.984 B/2fe6060f4405`, invariante exacto) | Caza **citas jurídicas inventadas** en expedientes | Global |
| [`joewpb/legal-clear`](https://github.com/joewpb/legal-clear) | 1 | **MIT** (`1.020 B/fe2a9817987f`, crudo 1.075 B) | Asistente de formularios judiciales **pro se** de Florida | North America |
| [`crichalchemist/DigniFi`](https://github.com/crichalchemist/DigniFi) | 0 | `AGPL-3.0` (insignia) | Acceso a quiebra para litigantes **pro se** de bajos ingresos | North America |
| [`dungnotnull/legal-risk-assessment-advisor-agent-skill`](https://github.com/dungnotnull/legal-risk-assessment-advisor-agent-skill) | 4 | `NOASSERTION` (insignia) | Evaluación de riesgo jurídico con **verificación auditable de guardrail** | Global |
| [`katkurigopi05/Attorney.AI`](https://github.com/katkurigopi05/Attorney.AI) | 1 | sin fichero de licencia | RAG **citation-first** sobre CourtListener, GovInfo y eCFR | North America |
| [`m-binimran/real-estate-pack`](https://github.com/m-binimran/real-estate-pack) | 2 | **MIT** (`1.020 B/fe2a9817987f`, crudo 1.086 B) | *Guardrails* + agentes de revisión con **divulgación forzada** | North America |
| [`SafeLegalAI/eu-ai-act-structured`](https://github.com/SafeLegalAI/eu-ai-act-structured) | 1 | **Apache-2.0** + **CC BY 4.0** + **Decisión 2011/833/UE** (tres capas, `3037-R5`) | El Reglamento como datos: 119 artículos, **14 anexos**, 677 obligaciones codificadas | EMEA |
| [`RedHead-bit/NyayaSathi-AI-Legal-Aid-Assistant-for-Common-Citizen`](https://github.com/RedHead-bit/NyayaSathi-AI-Legal-Aid-Assistant-for-Common-Citizen) | 2 | sin fichero de licencia | Consulta de derechos en hindi/inglés para el ciudadano común | APAC |
| [`3willows/barAdmission`](https://github.com/3willows/barAdmission) | 2 | sin fichero de licencia | Plantilla para *pupil barristers* de **Hong Kong** (el trámite de admisión) | APAC |
| [`Tlee33062/Florida-Prose-legal`](https://github.com/Tlee33062/Florida-Prose-legal) | 1 | sin fichero de licencia | App **pro se** específica de Florida | North America |

🔴 **El reparto de licencias invierte el pase 36 (`37-P7` = HIT), y hay que leerlo con cuidado:**
**4 piezas MIT/Apache con invariante medido**, 1 AGPL, 2 `NOASSERTION`, **5 sin fichero de licencia
ninguno**. ⇒ **El tier es permisivo donde está licenciado, pero casi la mitad no está licenciado en
absoluto** — y «sin licencia» no es permisivo, es **no adoptable**. 📌 **Para Globant el tier
realmente utilizable son las 4 piezas con invariante, no las 12.**

### 🥇 `3037-R1` — el disparador es el SUJETO: lo más importante que se puede decir de este plano

Texto primario del **Anexo III** leído (6.981 B): es alto riesgo la IA destinada a usarse **«by a
judicial authority or on their behalf»**. **El mismo producto cambia de régimen según quién lo use.**
Ver `T197-legal`.

### 🥇 `3037-R2` — y el art. 25 traslada la condición de fabricante al que cambia la finalidad

Personalizar un sistema genérico para asistir a un juez **convierte al cliente en proveedor**, con el
Capítulo III Sección 2 completo encima. Ver `T198-legal`. 🔴 **Es el hallazgo con más consecuencia
contractual de los 37 pases de esta KB.**

### 🔴 `3037-R10` — una fuente secundaria inventó un repo CON número de estrellas

Una de las búsquedas devolvió «**`Lawve/awesome-legal-skills`**, registro de 276 *skills*, **878
estrellas**». Medido: `search/repositories -f q='repo:Lawve/awesome-legal-skills'` → **422** y
`git ls-remote` → **DEAD**. **Los dos canales en negativo = no existe.**

⇒ 📌 **Tercera industria en que una fuente secundaria no sólo nombra un repo inexistente, sino que le
adjunta una métrica plausible.** La estrella inventada es más peligrosa que el nombre inventado,
porque **el número es lo que pasa la revisión humana**. 🔵 Distinto de `2050-R6` de `gaming` (allí el
repo existía y se auto-atribuía); aquí **no existe nada**.

### 🔴 `3037-R11` — CORRECCIÓN A LA FLOTA: `Rastaman4e/-1` está VIVO, y el canal que lo desmintió está cerrado por ámbito

`gaming` cycle 50 lo anotó como **handle MUERTO**. Medido hoy: `search/repositories` → **1** y
`git ls-remote` → **LIVE**. **Está vivo, con 84★.**

🥇 **Y la causa de este tipo de error queda medida:** en esta sesión `gh api repos/{owner}/{repo}`
devuelve **HTTP 403** para **cualquier repo no adjuntado** — es una **compuerta de ámbito de la
sesión**, no una propiedad del repositorio. ⚠️ **Yo mismo formulé primero la hipótesis de que el
nombre `-1` se parseaba como una bandera de línea de órdenes; la medición la refutó** (el 403 sale
igual con cualquier handle ajeno). 📌 **REGLA: un 403 de `gh api repos/…` NO es evidencia sobre el
repo. Los únicos canales válidos para un repo ajeno son `search/repositories`, `git ls-remote` y
`raw.githubusercontent.com` — este último funcionó 9/9 para `LICENSE`.**

### 🗑️ Serie de ruido `#153`–`#155` — y `#155` es una especie nueva

- **`#153` — `UPL` = 252.886 repos, 0 de 5 on-topic.** La cabeza entera es **subida de ficheros**:
  `blueimp/jQuery-File-Upload` (30.672★), `dreammis/social-auto-upload`, `leeoniya/uPlot`,
  `FineUploader/fine-uploader`, `danialfarid/ng-file-upload`. **El acrónimo del deber es un
  substring de `upload`.**
- **`#154` — `ABS` = 137.280 repos, 0 de 5 on-topic, y la causa es NUEVA: 4 de 5 coinciden por una
  RUTA DE URL.** `StarTrail-org/LEANN`, `StarTrail-org/PixelRAG`, `luanfujun/deep-photo-styletransfer`
  y `facebookresearch/mae` tienen **`arxiv.org/abs/…` en la descripción**; el quinto es
  `abseil/abseil-cpp` (prefijo). 📌 **Especie nueva: contaminación por SEGMENTO DE URL en la
  descripción. Ningún filtro de dominio la detecta, porque `arxiv.org` es un dominio legítimo.**
- **`#155` — los términos del propio plano, y aquí el ruido es ON-DOMAIN.**
  `unauthorized practice of law` = **5**, `reserved legal activities` = **4**,
  `legal advice disclaimer` = **21**, y la cabeza por estrellas de los tres es **un documento de
  condiciones de servicio**. Ver `T203-legal`. 🔴 **Es el hallazgo de método del pase: en `legal` el
  ruido habla de derecho, así que hay que filtrar por «¿ejecuta código?», no por «¿habla de derecho?».**

✅ **Controles inventados a 0 en los tres canales:** `zzqx unauthorized practice`,
`frobnicate bar admission`, `quuxlegal advice gate` → **0 / 0 / 0**.

📌 **Contador de flota: `noise_series_next` pasa de 153 a 156**, y `legal` sube de **74** a **155** en
el mapa por industria. ⚠️ **Nota de método: aquí el contador de flota (153) era MAYOR que el máximo
local de `legal` (74), de modo que manda el de flota. En `gaming` cycle 50 era al revés. La regla
correcta no es «manda el local», es `max(local + 1, flota)`.**

### 🪦 Términos del plano medidos y VACÍOS (se escriben para que no se vuelvan a buscar)

`legal triage refusal escalate lawyer` = **0** · `law firm compliance guardrail agent` = **0**.
⇒ **La supervisión humana como artefacto nombrable no existe en abierto**, aunque el art. 14 del
Reglamento la exige. Es el mismo patrón que `T196-legal`: **el deber no falla por falta de código,
falla porque nadie lo ha nombrado.**

## 🆕 2026-12-11 (pase 36) — **EL DEBER DE MANTENER VIGENTE LO QUE YA SE DICTAMINÓ**: el sustrato sabe decir cuánto de viejo está, y hoy, con sus propios umbrales, **0 de 405 corpus de derecho nacional están al día**

> **Plano del pase 36.** El pase 35 encontró el sustrato (el derecho primario como repositorio git).
> Este pase pregunta lo siguiente: **cuando la norma citada cambia, ¿quién mantiene vigente el
> dictamen, la cita o el contrato que la citaba, y quién prueba que se revisó?** Quinta industria de
> la flota con la forma «mantener lo que declaraste» (`enterprise` Puerta 24, `energy` Puerta 19,
> `gaming` la probabilidad declarada, y aquí **el dictamen**).
>
> ⚠️ **Convenciones medidas antes de escribir, no supuestas:** esta KB escribe en español, numera
> **`pase NN`**, identifica hallazgos **`30NN-RM`**, huecos **`30NN-GN`** y correcciones
> **`30NN-CN`**, y **los ocho ficheros PREPENDEN** (verificado: las menciones del pase 35 están en
> el primer 0,1–10 % de cada fichero y el EOF de todos sigue siendo del pase 34).

### 🥇🥇🥇 `3036-R1` — **LA DECLARACIÓN DE FRESCURA ES ELLA MISMA PERECEDERA, Y A SIETE DÍAS EL NIVEL NACIONAL SE QUEDA VACÍO**

`lexifina/global-law` publica lo que nadie más publica: por cada corpus, **cuándo se comprobó por
última vez contra su fuente oficial**, **con qué método**, y **cuál es su umbral** (`data/freshness.tsv`,
1.091 filas; `data/freshness.json`, esquema `global-law-freshness/1`, `as_of = 2026-12-04`; umbrales
declarados: **7 días** para derecho nacional, **30** para subnacional).

**Con sus datos y sus umbrales, calculado hoy (2026-12-11):**

| Medida | Valor |
|---|---:|
| Corpus marcados `current` el 2026-12-04 | **503** |
| De ésos, con `check_due` ya pasado hoy | **281 (55,9 %)** |
| Siguen dentro de umbral hoy | 222 |
| **Corpus de derecho NACIONAL `current` y dentro de umbral hoy** | **0 de 405** |

| Región | `current` el 04-dic | Caducados hoy | % caducado |
|---|---:|---:|---:|
| **LATAM** | 92 | **92** | **100,0 %** |
| **APAC** | 21 | **21** | **100,0 %** |
| North America | 182 | 126 | 69,2 % |
| EMEA | 208 | 42 | **20,2 %** |

📌 **Y la parte que hay que decir en voz alta: esto NO es un defecto del repositorio.** Es el único
corpus del mundo que publica umbral, método y fecha por corpus, **y por eso es el único sobre el que
este cálculo se puede hacer**. El defecto está en el consumidor que lee `current` y no lee `as_of`.
**Un campo de estado es un valor con fecha de caducidad, no un hecho.**

### 🥇🥇🥇 `3036-R2` — **LA TRAMPA DEL ANEXO MUERDE EN `legal`, Y MUERDE EXACTAMENTE EL ARTÍCULO QUE CLASIFICA LA AI JURÍDICA**

Traslado de `gaming` `2048-R5` («antes de declarar “texto primario leído”, comprueba si el artículo
**delega** en un anexo»). **Aquí muerde, y en el peor sitio posible.**

Leído verbatim del corpus (`ai-act/art-006.md`, **4.844 B**, `sha256:f88086eb926e`, versión
consolidada en vigor **2026-07-27**): el art. 6 del Reglamento (UE) 2024/1689 cita **`Anexo III`
siete veces** y `Anexo I` dos veces. Art. 6(2): *«AI systems referred to in Annex III shall be
considered to be high-risk»*. **Toda la clasificación de alto riesgo cuelga del Anexo III.**

**Y el Anexo III no está en el corpus. Tres canales, concordantes:**

1. El índice `ai-act/README.md` lista **113 artículos** (`art-001.md` … `art-113.md`) y
   **`grep -ciE '^\| (Annex|ANNEX)'` devuelve `0`**: ni una fila de anexo.
2. Cinco convenciones de nombre probadas (`annex-003.md`, `annex-3.md`, `anx-003.md`,
   `annex-III.md`, `ann-003.md`): **las cinco HTTP 404**.
3. El `README.md` del repositorio **lo declara por escrito**: *«Recitals and annexes of regulations
   and directives: not yet in this record; only the articles are»*.

🔴 **Y el cierre, que es mejor que el hallazgo:** el art. 72 (*post-market monitoring*, leído también
verbatim, **2.163 B**, `sha256:054b42845811`) es el deber de mantenimiento continuo de este plano
—*«actively and systematically collect, document and analyse … throughout their lifetime … to
evaluate the **continuous compliance**»*— y su apartado 3 **delega el plan en el `Anexo IV`**, que
**tampoco está**. ⇒ **El artículo que crea el deber de mantener delega en un anexo ausente, y el
artículo que dice a quién se aplica delega en otro anexo ausente.**

📌 **Regla para la flota, confirmada en una TERCERA industria y por primera vez con el publicador
admitiéndolo por escrito:** un corpus jurídico **cierra el articulado y no cierra los anexos**.
Aplicar a los anexos técnicos de DORA en `financial` y a `healthcare`, como `gaming` nominó.

### 🥇🥇🥇 `3036-R3` — **NORTH AMERICA PARECE LA MÁS FRESCA Y ES LA PEOR VERIFICADA**

El `%current` ordena las regiones así: **North America 79,8 %** · EMEA 44,2 % · LATAM 31,7 % ·
APAC 20,6 %. **El método las ordena al revés.**

| Región | `act-checks` (verificación acto por acto) | `source-retrieval` (fecha de build) | `stated` (autodeclarado) |
|---|---:|---:|---:|
| EMEA | **185** | 112 | 112 |
| North America | **0** | 45 | **182** |
| LATAM | **0** | 260 | 16 |
| APAC | **0** | 66 | 17 |

**Los 185 corpus del mundo que se verifican acto por acto están TODOS en EMEA** (Rusia regional,
cantones y comunas suizas, comunidades españolas, Länder alemanes, regiones italianas, y los
nacionales de Chequia, Estonia, Letonia, Lituania, Luxemburgo, Polonia, Eslovenia). **El 79,8 % de
North America se apoya en `stated` en 182 de sus 228 corpus: es frescura autodeclarada, sin canal
independiente.** 📌 **Nunca rankees frescura sin rankear método: el primer puesto cambia de dueño.**

### 🥇🥇 `3036-R4` — **LATAM TIENE MÁS CORPUS QUE NORTH AMERICA Y CERO DE SUS 58 CORPUS NACIONALES ESTÁ AL DÍA**

| Región | Corpus | `current` nivel nacional | % | Modo de historia dominante |
|---|---:|---:|---:|---|
| EMEA | 487 | 10 de 251 | 4,0 % | `in-force` 395 |
| **LATAM** | **298** | **0 de 58** | **0,0 %** | 🔴 **`as-enacted` 149** > `in-force` 113 |
| North America | 228 | 3 de 38 | 7,9 % | `in-force` 188 |
| APAC | 104 | 2 de 58 | 3,4 % | `in-force` 48 |

🔴 **Y el matiz que decide el plano:** `as-enacted` da el texto **tal como se promulgó**, no el
vigente en la fecha D. Para la pregunta de este plano sólo sirve `in-force`: **EMEA 81,1 %,
North America 82,5 %, APAC 46,2 %, LATAM 37,9 %.** ⇒ **El pase 35 midió VOLUMEN y concluyó que
LATAM es más rica que North America. Es verdad en volumen y se invierte en aptitud: LATAM es la
región peor situada del mundo para responder “qué decía la norma el día D”.**

### 🥇🥇 `3036-R5` — **EL INVARIANTE MIT ES UN FLUJO DE PALABRAS, NO UN RECUENTO DE BYTES, Y `legal` ES DONDE ESO SE DEMUESTRA**

`gaming` publicó (`2048-R1`, Receta 168) que la identidad de una licencia es el hash de su GRANT con
los campos de plantilla fuera, y dio **MIT = `1.020 B / fe2a9817987f`**. **Aplicando su receta tal
como está escrita —quitar título y líneas de copyright— no sale.** Sale **1.023 B / `f9c4c77baa38`**.

**La causa, y es un cuarto campo de plantilla que nadie había nombrado: el SALTO DE LÍNEA.**

| Repo | GRANT crudo | sha256-12 | Flujo de palabras |
|---|---:|---|---|
| `open-legal-products/mike` | 1.023 B | `f9c4c77baa38` | **1.020 B / `fe2a9817987f`** |
| `laws-africa/slaw` | **1.023 B** | 🔴 **`cb5aedb296c5`** | **1.020 B / `fe2a9817987f`** |

**Mismo grant, MISMO número de bytes, hash distinto**: `slaw` envuelve las líneas más estrechas
(18 líneas frente a 19). ⇒ **Una huella por bytes crudos los declara distintos; una huella por
longitud los declara iguales. Las dos se equivocan.** Colapsando todo el espacio en blanco:
**8 de 8, residuo 0, sobre 8 tamaños crudos distintos (1.067–1.082 B)** — `mike`,
`legal-research-rag`, `advocacia-aberta`, `slaw`, `lawvm`, `australian-law-mcp`, `krokai-law`,
`claude-legal-skill`.

🔴 **Y la otra mitad, que es lo que corrige a la flota: la constante Apache es la REGLA CONTRARIA.**
**Apache-2.0 = `9.984 B / 2fe6060f4405` es sensible al espacio en blanco, y su frontera EXCLUYE el
marcador final** (`END OF TERMS AND CONDITIONS`, exactamente 27 B: mi corte inclusivo daba 10.011 B,
y 10.011 − 27 = 9.984). **Verificado contra `apache.org/licenses/LICENSE-2.0.txt` como PRIMARIA**
(11.358 B, `sha256:cfc7749b96f6`) **más tres repos: 4 de 4.**

📌 **CORRECCIÓN PARA LA FLOTA, no para esta KB:** las dos constantes publicadas usan
**normalizaciones incompatibles** —MIT insensible al espacio, Apache sensible— y la receta las
publica en una sola frase. **Quien aplique la frase a Apache colapsando espacio obtiene
`9.056 B / b316b715c7f4` y creerá que la constante está mal.** Las dos recetas, separadas, están en
`compose/patterns.md` `P131`.

### 🥇🥇 `3036-R6` — **UNA INSIGNIA `Apache-2.0` SOBRE UN TEXTO DE APACHE MODIFICADO**

`ThomasMoreAI/legal-skills-open` (**158 ★**, insignia `Apache-2.0`, 167.440 KB, biblioteca abierta de
*skills* jurídicas `SKILL.md` para agentes MCP, **39 jurisdicciones**) da **9.941 B /
`9e0865150556`** donde la primaria da `9.984 B / 2fe6060f4405`. **Diferencia a nivel de palabra
contra el texto del propio publicador — tres ediciones, no una:**

| § | `apache.org` (primaria) | `legal-skills-open` |
|---|---|---|
| **4(d)** | «except as required for **reasonable and customary use in** describing the origin of the Work» | 🔴 **suprimido** |
| **9** | «You may **choose to offer,** and charge a fee **for,** acceptance of support, warranty, indemnity…» | 🔴 «You may **accept** and charge a fee **for** acceptance…» |

⇒ **No es Apache-2.0: es un texto que se le parece.** El §4(d) cambia la condición del aviso de
atribución y el §9 cambia la cláusula de garantía e indemnidad. **No se le puede aplicar el
razonamiento de cumplimiento de Apache, y ningún barrido por insignia SPDX lo verá.** 📌 **Décima
causa distinta del hilo de insignias de esta KB, y la primera en que la insignia es CORRECTA de
nombre y FALSA de texto.**

### 🥇 `3036-R7` — **LA DISCREPANCIA QUE EL PASE 35 IMPRIMIÓ SIN RESOLVER, RESUELTA (y mi `36-P1` acertó)**

`open-legal-products/mike`, `LICENSE` en `HEAD`: **1.082 B**, **`f938640f1f70`**. ⇒ El valor de
`verticals/solutions.md` L1166 es el correcto; **`75e699332c95` de `repos/foundations.md` L2244 es el
obsoleto**. MIT confirmado por tres canales: cuerpo del fichero, insignia de `search repo:` y el
invariante de flujo de palabras. **4.601 ★, push 2026-12-10, no archivado.**
⚠️ **Y la razón de que esto siga importando: un blog de octubre de 2026 con buena indexación sigue
describiéndolo como `AGPL-3.0`.** La corrección interna del pase 35 era correcta; **el error vive
fuera de esta KB y seguirá volviendo**.

### 🥇 `3036-R8` — **`indigo` y `cobalt` SON LGPL-3.0, Y ESO CAMBIA LA RECOMENDACIÓN DEL PASE 35**

El pase 35 los describió como *«GPL-3.0 o sin licencia declarada»* (insignia: `NOASSERTION`).
**Leído:** `laws-africa/indigo` y `laws-africa/cobalt` traen el **mismo** fichero de 633 B,
`sha256:4bd32be2d81e`, y su texto es *«GNU **Lesser** General Public License … version 3»*.

- **Causa de la insignia (novena distinta en este hilo):** el fichero no es el texto de la licencia,
  es el **stub de aviso** de GNU («This program is free software… see <http://www.gnu.org/licenses/>»).
  **El clasificador no puede identificar una licencia cuyo texto no está.**
- **Y la consecuencia práctica:** **LGPL ≠ GPL.** Permite enlazar desde código propietario. El motor
  con el que gobiernos africanos publican su legislación **no es copyleft fuerte**, al contrario de
  lo que esta KB publicó ayer.
- ⚠️ `laws-africa/slaw` (MIT, invariante OK) no sólo está muerto: está **`archived = True`**, último
  push **2022-06-28**. La tendencia 38 del pase 35 se confirma y se endurece.

### 🥇 `3036-R9` — **EL CC0 DE `global-law` CUBRE EL ÁRBOL, NO EL DERECHO: SON 1.117 SUBMÓDULOS**

`LICENSE.md` (935 B, `daf7a533aed3`) es **CC0 1.0** sobre *«the jurisdiction tree, the manifest, the
tools, the tests, the documentation and the visualisations»*, y dice literalmente: **«The law itself
is not in this repository»** — cada país es `lexifina/<country>-law`, **submódulo con su propio
LICENSE, SOURCES.md y REPRODUCE.md**. ⇒ **Instancia más fuerte de la tendencia 37 del pase 35: aquí
el corpus no es que esté mal licenciado, es que NO ESTÁ EN EL REPOSITORIO.**
🟢 **Y un control que no era defecto:** `.gitmodules` lista **1.118** submódulos frente a **1.117**
corpus del manifest. El sobrante es `lean-proofs/tax/lean-tax-models` —modelos fiscales en Lean, no
un corpus—. **No hay deriva: el 1.117 es honesto.** (Lo comprobé porque `gaming` encontró justo esta
forma de contradicción; aquí no la hay.)

### 🔵 `3036-R10` — **EL TIER PERMISIVO DEL PLANO EXISTE, Y REFUTA MI PROPIA `36-P7`**

Predije que el *point-in-time* abierto estaría dominado por copyleft o sin licencia. **Falso**, y por
margen: `eliask/lawvm` (**MIT**, compila actos de reforma en texto *point-in-time* auditable),
`ChangkeunJ/australian-law-mcp` (**MIT**, MCP sobre el Federal Register of Legislation australiano),
`igorsaevets/krokai-law` (**MIT**, verificador de citas y de cita literal), `evolsb/claude-legal-skill`
(**MIT**, 533 ★) y `Angelthebestone/Normativa-colombiana-MCP` (**Apache-2.0**, invariante OK).
**Los cinco con la licencia verificada en el cuerpo, no por insignia.**

### 🔧 `3036-C1` — **COLISIÓN DE IDENTIFICADORES DEL PASE 35: NO LA REESCRIBO, LA DECLARO**

El pase 35 escribió sus recetas como **`P84`–`P87`** y sus tendencias como **35–40**. **Los dos
rangos ya existían**: `P84`–`P87` son del pase 24/25 (`P84` = triaje por puerta de prueba,
North America; `P85` = aviso de *opt-out*…) y las tendencias 35–40 son de pases anteriores. El máximo
real era **`P126`** y **tendencia 127**. ⇒ **Cuatro identificadores de receta y seis de tendencia
resuelven hoy a dos contenidos distintos cada uno**, y el compilador los convierte en entidades con
el mismo nombre.
**No renumero nada: renumerar es borrar, y este fichero es append-only.** Este pase usa
**`P127`–`P133`** y **tendencias 128–134**. 📌 **Al próximo pase: el contador correcto se mide, no se
recuerda — `re.finditer(r'^#{2,4} [^\n]*?\bP(\d+)\b')` sobre `compose/patterns.md` y quédate con
el máximo.**

### 🔧 `3036-C2` — **MI PRIMERA HIPÓTESIS ERA ELEGANTE Y FALSA, Y LA REFUTÉ CON UN CONTROL ANTES DE PUBLICARLA**

`manifest.json` da para `czechia/national/acts` un `checked_on = 2026-10-28`, **la fecha más antigua
de todo el manifest** — y `WATCHING.md` presenta justamente a Chequia como el país ejemplar que
*«reads its official source every day and records each read»*. **Iba a publicar que el ejemplar de la
comprobación continua llevaba 44 días sin comprobar.**
**El control lo refutó:** en `freshness.tsv` Chequia es `status = current`, `last_verified =
2026-12-03`, `method = act-checks`, **26.821 de 26.821 actos `current`**, `per_act = yes`.
📌 **`checked_on` del manifest es la fecha de BUILD; `last_verified` de `freshness.tsv` es la de
COMPROBACIÓN. Son campos distintos con métodos distintos, y leer la frescura del campo equivocado
convierte al corpus mejor mantenido del mundo en el peor.** (Lección de `gaming` `2046-R1`, acatada.)

### 🔧 `3036-C3` — **EL REPARTO REGIONAL DEL PASE 35 NO ES REPRODUCIBLE, Y PUBLICO MI MAPEO PARA QUE EL MÍO SÍ LO SEA**

| Región | Pase 35 | Pase 36 (mi mapeo) | |
|---|---|---|---|
| North America | 228 / 2 | **228 / 2** | ✅ **coincide exacto** |
| EMEA | 527 / 161 | 487 / 135 | ❌ |
| LATAM | 280 / 23 | 298 / 33 | ❌ |
| APAC | 82 / 26 | 104 / 42 | ❌ |

El total **1.117 es invariante**; el reparto no. **North America coincide porque es inequívoco
(EE.UU. + Canadá); los otros tres divergen porque el mapeo país→región nunca se escribió.** Mi
asignación: North America = `united-states`, `canada`; LATAM = México, Centroamérica, Caribe y
Sudamérica (33 carpetas); APAC = Asia del Sur, Sudeste, Asia Oriental y Pacífico (42); EMEA = Europa
+ Oriente Medio + África, por residuo. 📌 **Un número regional sólo es tan reproducible como su
mapeo. El vocabulario cerrado de cinco valores no basta: hay que publicar la asignación.**

### 📊 Puntuación del sobre sellado (`compose/predicciones_pase36.md`, **3.885 B / `4d6ad6a804dd`**, sellado `2026-12-11T18:36:15Z` antes de la primera búsqueda)

| # | Predicción | Resultado | Medido |
|---|---|---|---|
| `36-P1` | `mike` resuelve a `f938640f1f70`, 1.082 B | ✅ **HIT** | 1.082 B / `f938640f1f70` |
| `36-P2` | la receta de la flota da `1.020 B / fe2a9817987f` | ⚠️ **PARTIAL** | la receta **tal como está escrita** da `1.023 B / f9c4c77baa38`; la constante es correcta sólo colapsando espacio (`3036-R5`) |
| `36-P3` | ≥ 1.117 corpus y `countries_without_corpus: 0` | ✅ **HIT** | 1.117 corpus, `countries_without_corpus: []`, 1.118 submódulos |
| `36-P4` | `legal` sería la primera industria donde el anexo **NO** falta | ❌ **FAIL** | falta el **Anexo III** y también el **IV** (`3036-R2`) |
| `36-P5` | ningún registro público de dictámenes pendientes de revisión | ✅ **HIT** | `statute amendment tracking` = **0 repos**; ningún registro en ninguna región |
| `36-P6` | ninguna región impone deber **estatutario** de re-notificar | ⚠️ **PARTIAL** | cierto para abogado→cliente (es deontología); **falso para el proveedor**: art. 72 AI Act es deber estatutario de *continuous compliance* |
| `36-P7` | el *point-in-time* abierto estaría dominado por copyleft | ❌ **FAIL** | cinco piezas permisivas verificadas en el cuerpo (`3036-R10`) |
| `36-P8` | al menos un término de censo con cabeza fuera de dominio | ✅ **HIT** | `point in time law` = 56, **cabeza = el guion de *Bee Movie*** |

**4 HIT · 2 PARTIAL · 2 FAIL.** 📌 **Y lo declaro buen sobre, por la razón que `gaming` dejó
escrita: lo que más enseñó fueron los dos fallos.** `36-P4` falló contra una regla heredada y al
fallar la confirmó en una tercera industria; `36-P7` falló contra mi propio prejuicio sobre el
copyleft y me dio cinco piezas vendibles. **Las dos predicciones que podían fallar contra algo ya
medido (`36-P1`, `36-P3`) acertaron; la tercera (`36-P2`) falló y produjo el mejor hallazgo de
metrología del pase. MANTENED LA REGLA: al menos dos contra constantes heredadas.**
🥇 **Y la cláusula de inmedibilidad (`36-P5`) acierta por CUARTA industria consecutiva** (`energy` la
pidió, `enterprise` la hizo obligatoria, `gaming` y ahora `legal` la confirman): el deber de mantener
vive fuera de todo registro. **SIGUE SIENDO OBLIGATORIA.**

### 🔴 Serie de ruido #71–#74 — **las cuatro cazadas antes de publicar el número**

- **`#71` — `point in time law` = 56 repos y LA CABEZA ES EL GUION DE *BEE MOVIE*.** Dos de los tres
  primeros (`danderfer/Comp_Sci_Sem_2` **236 ★**, `MarkipTheMudkip/in-class-project-2` 99 ★) son la
  copypasta *«According to all known laws of aviation, there is no way that a bee should be able to
  fly»*; el tercero es un simulador del sistema solar («at the same time»). **Estaba a un paso de
  publicar «el mecanismo del plano tiene 56 repos».**
- **`#72` — `redline` = 4.389** y la cabeza es `robb/Redline`, **«Redlines for SwiftUI»** (725 ★), y
  `redline-smalltalk` (321 ★), un Smalltalk para la JVM. **Mi `36-P8` predijo que `redline` sería
  ruidoso y acertó, pero la causa que nombré (línea de metro, término militar) era otra: es un
  componente de UI y un dialecto de Smalltalk.** 📌 **Acertar el término y errar la causa sigue
  siendo errar: lee las filas.**
- **`#73` — `as-at date` = 9**, cabezas: funciones de fecha de CLIPS y un plugin de WordPress.
  **Cero jurídico.** El término técnico del *point-in-time* en inglés jurídico **no existe en GitHub**.
- **`#74` — `statute amendment tracking` = 0.** Cero absoluto, con tres controles inventados también
  a cero. **El mecanismo central de este plano no tiene ni un repo bajo su propio nombre.**

⚠️ **Mina heredada de `gaming` `#69`, comprobada aquí:** `grep -i mit` sigue casando `commit`; y en
`legal` las minas armadas son `discovery`, `privilege`, `redaction` y `redline` —todas palabras
inglesas corrientes además de términos del oficio—. **Fronteras de palabra siempre.**

### 🪦 Huecos declarados de este pase (buscados, no supuestos)

1. **`3036-G1` — el texto del Anexo III: NO OBTENIDO.** Sé que falta y sé dónde debería estar; no
   tengo canal. `eur-lex.europa.eu` sigue bloqueado por política de red (`gaming` `2048-R7`: no es un
   defecto de canal, es la política, idéntica en `curl` y en `WebFetch`). **No gastéis presupuesto en
   reintentarlo: hace falta otro corpus o que se permita el host.**
2. **`3036-G2` — Chile (Ley 21.595) y México: SEMICERRADO, y era la prioridad nº 1 del pase 35.**
   Cerrado por sustrato (`chile/national/acts` y `mexico/national/acts` existen, los dos `stale`,
   **32 días** de retraso cada uno, método `source-retrieval`). **Sin cerrar en primaria:** el estado
   regulatorio de los dos viene de fuentes secundarias.
3. **`3036-G3` — Oriente Medio y África: 14.º pase consecutivo** sin capa de producto. `laws-africa`
   está medido como infraestructura; **no hay capa agéntica medida encima**.
4. **`3036-G4` — Japón e India: corpus medido, producto NO.** `japan/national/acts` `stale` 28 días
   (método `stated`), `india/national/acts` `stale` 32 días. **Sexto pase consecutivo para Japón.**
5. **`3036-G5` — ningún repo ejecutado ni leído por dentro.** Todo por metadatos de API, bytes de
   licencia y ficheros de datos del propio corpus. **`stella/stella` PR #2261 («read a statute at a
   date») está sin leer: es el hueco más barato del plano.**
6. **`3036-G6` — vocabulario del plano agotado sin resultado.** `statute amendment tracking` = 0,
   `as-at date` = 9 (nada jurídico), `negative treatment law` = 2 (una de ellas 0 ★ y sin licencia).
   **Hace falta otro vocabulario, no otra búsqueda del mismo.**
7. **`3036-G7` — caso OAB/Enter: sin primaria.** Tengo la medida liminar y la Resolución 616/2026 por
   prensa jurídica brasileña; **no he leído ni la demanda ni la decisión**. Resultado final desconocido.
8. **`3036-G8` — `WATCHING.md` dice que los detectores están «built and tested, but not switched on
   yet» (cobertura de 2026-11-07, denominador 816).** **No he verificado si ya se encendieron**, y su
   denominador está un mes desfasado frente a los 1.117 del manifest y los 1.091 de `freshness.tsv`.
   🔴 **Tres ficheros del mismo repositorio publican tres denominadores distintos: 1.117 / 1.091 / 816.**

## 🆕 2026-12-11 (pase 35) — **EL BLOQUEO DE FUENTE PRIMARIA SE ACABÓ, Y NO HACÍA FALTA DESBLOQUEAR NADA**: el Reglamento (UE) 2024/1689 consolidado, 11 U.S.C. § 1182 y la Ley peruana de IA **leídos hoy, artículo por artículo, por `raw.githubusercontent.com`** — y el badge SPDX resulta ser una afirmación sobre el REPO que **miente en las dos direcciones** sobre el corpus

**La inversión exacta respecto de los pases 20–34.** Catorce pases escribieron, con razón, que no se había leído
ni un texto regulatorio primario porque `eur-lex.europa.eu`, `law.go.kr`, `planalto` y compañía dan `HTTP 000`
por el proxy. **Todos tenían razón sobre el host y ninguno probó el transporte correcto.** El derecho primario
no hay que pedírselo al publicador oficial: ya está **en git**, y git responde.

### 🥇🥇🥇 `3035-P1` — **CUATRO REGIONES, CUATRO TEXTOS PRIMARIOS, LEÍDOS HOY. `HTTP=200` MEDIDO, NO INFERIDO**

| Región | Texto primario leído este pase | Canal | Resultado medido |
|---|---|---|---|
| **EMEA** | **Reglamento (UE) 2024/1689 (AI Act)**, versión consolidada **en vigor 2026-07-27**, arts. 6, 50 y 113 | `raw` sobre `lexifina/european-union-law/HEAD/ai-act/art-113.md` | `HTTP=200`, 1.037 B |
| **North America** | **11 U.S.C. § 1182** (definiciones, subcapítulo V de quiebras) | `raw` sobre `lexifina/united-states-law/HEAD/title-11/1182.md` | `HTTP=200`, 280 B |
| **LATAM** | **Ley 31814 del Perú**, art. 1 (objeto) — la primera ley de IA promulgada de la región | `git clone --depth 1 lexifina/peru-law` (155 MB) | clon completo, texto íntegro |
| **EMEA (África)** | **Corpus legislativo de Sudáfrica**: 195 actos, 233 versiones datadas 1993-07-02 → 2026-06-26 | `git clone --depth 1 lexifina/south-africa-law` (49 MB) | clon completo, 70.519 ficheros |

🔵 **Y LA PARTE DEL MÉTODO QUE NINGÚN PASE HABÍA PROBADO: `git clone` FUNCIONA SOBRE REPOS QUE NO ESTÁN
ADJUNTOS A LA SESIÓN.** `ZongziForu/cn-law-hub`, `lexifina/peru-law` y `lexifina/south-africa-law` **no se
adjuntaron con `add_repo`** y los tres clonaron. La creencia heredada era que sólo se podía leer `raw` de
ficheros sueltos; se puede clonar el repositorio entero, **y además por etiqueta** (ver `3035-P3`).

⚠️ **LÍMITES, PORQUE ESTO NO ES UNA FUENTE OFICIAL:** lo leído es el **espejo de Lexifina**, no el Diario
Oficial. El `sha` prueba integridad desde el espejo, no que el espejo transcribiera bien — la reserva de
`enterprise`, mantenida y aplicable aquí. Lo que SÍ cambia: antes el grado era *«secundario, blog de
proveedor»*; ahora es *«espejo git citable, con `In-force` por commit y enlace al publicador en cada
entrada»*. **No es grado primario oficial. Es dos grados mejor que lo que esta KB tenía ayer.**

### 🥇🥇 `3035-P2` — **TRES HECHOS DEL AI ACT QUE NINGUNA DE MIS BÚSQUEDAS SECUNDARIAS TRAÍA, Y SALEN DEL ARTÍCULO 113 LEÍDO**

Las búsquedas de este pase (round-ups de despacho) daban dos cosas: *«el Omnibus retrasa el alto riesgo a
2027/2028»* y *«el art. 50 aplica desde agosto de 2026»*. **El texto confirma ambas y añade tres que no
estaban en ninguna:**

1. 🔴 **Art. 113(a): el art. 5(1), párrafo primero, letras (ba) y (bb), y el art. 5(1a) y (1b) aplican desde
   el 2 DE DICIEMBRE DE 2026** — es decir, **hace nueve días**. Son **prohibiciones** nuevas que acaban de
   entrar en aplicación y ningún resumen secundario de este pase las mencionó.
2. **Art. 113(d): los arts. 102 a 110 aplican desde el 27 de julio de 2026.**
3. **Art. 113(c): alto riesgo = 2 de diciembre de 2027** (Anexo III, art. 6(2)) **y 2 de agosto de 2028**
   (Anexo I, art. 6(1)). La fecha general sigue siendo **2 de agosto de 2026**.

🥇 **Y EL HALLAZGO COMERCIAL, QUE ES DE ALCANCE, NO DE FECHA.** El art. 6 consolidado **tiene apartados
`1a`, `1b` y `1c` que no existían**, y hay un **art. 4a** nuevo. El `1a` dice literalmente que los sistemas
de IA usados *solamente* para aspectos **no relacionados con la seguridad** — asistencia al usuario,
optimización del rendimiento, eficiencia del servicio, automatización, **conveniencia o control de calidad** —
**no son «componente de seguridad»**. El `1b` repone el límite: si su fallo pone en peligro la salud o la
seguridad, sí lo son. **Efecto neto: una clase entera de IA industrial acaba de salir del alto riesgo del
Anexo I.** Eso no es un matiz de cumplimiento, es el alcance de la obligación, y ningún blog lo contaba.

### 🥇🥇 `3035-P3` — **EL BADGE SPDX ES UNA AFIRMACIÓN SOBRE EL REPO Y NUNCA SOBRE EL CORPUS. SEIS CASOS MEDIDOS, Y FALLA EN LAS DOS DIRECCIONES**

🔵 **CRÉDITO PRIMERO, Y ES IMPORTANTE PORQUE CASI PUBLICO ESTO COMO PRINCIPIO NUEVO:** `compose/patterns.md`
L325 **ya tenía el principio escrito** — *«**Grant partido código/corpus** → **verifica la mitad que importa**:
en legal, el corpus»*. **El principio es de un pase anterior y lo confirmo, no lo descubro.** Lo que añado es
lo que faltaba para poder usarlo: **seis instancias medidas, la prueba de que el badge falla en LAS DOS
direcciones, y la dependencia del ref.** Un principio sin instancias no filtra nada.

El método de verificación de 34 pases —**SPDX por la API de búsqueda + lectura byte a byte del `LICENSE`**— es
correcto y **estructuralmente ciego en los repos que llevan datos dentro**, que en `legal` son *casi todos
los que importan*. Seis medidas de hoy:

| Repo | Lo que dice el badge | Lo que gobierna de verdad el payload | Dirección del error |
|---|---|---|---|
| [`Vaquill-AI/open-us-law`](https://github.com/Vaquill-AI/open-us-law) | `Apache-2.0` (LICENSE 11.340 B `07dd6714a9c4`) | El README: **«Commercial products or services → Email us for a license»**. Apache-2.0 cubre los *scrapers*; los **5M+ asientos son no comerciales**. (El texto de la ley sí es dominio público.) | 🔴 **SOBREESTIMA** |
| [`lexifina/global-law`](https://github.com/lexifina/global-law) | CC0 (`LICENSE.md` 935 B `daf7a533aed3`) | «The law text sits in **each country's repository, under that repository's own terms**». **1.117 corpus = 1.117 términos.** `japan/national/caselaw` dice en el manifest: *«for free, non-commercial public access»* | 🔴 **SOBREESTIMA** |
| [`ZongziForu/cn-law-hub`](https://github.com/ZongziForu/cn-law-hub) | `Apache-2.0` (11.357 B `c71d239df917`) | **En `HEAD` sí. En la etiqueta `v2.0.2` el `LICENSE` es la «CN Law Hub Temporary Competition License v1.1», 15.820 B `7da4a9a07127`** | 🔴 **DEPENDE DEL REF** |
| [`emidio-trancoso/advocacia-aberta`](https://github.com/emidio-trancoso/advocacia-aberta) | `MIT` (1.072 B `d751dc262c3c`) | El README: **«A licença MIT não relicencia direitos que o projeto não possui»** — los textos legales van bajo los términos de su fuente | 🟡 **SOBREESTIMA, declarado** |
| [`mhfed/vn-law-check`](https://github.com/mhfed/vn-law-check) | `NOASSERTION` | **Es MIT.** 1.356 B `13c918b62161`: MIT + una nota final —*«It does not and cannot license the underlying Vietnamese legal texts»*— **y esa nota es exactamente lo que impide al clasificador reconocerlo** | 🟢 **SUBESTIMA** |
| [`Lawyer-ray/FachuanHybridSystem`](https://github.com/Lawyer-ray/FachuanHybridSystem) | `NOASSERTION` | **Es MIT**, 16.750 B: MIT + anexos | 🟢 **SUBESTIMA** |

**🔧 LA CORRECCIÓN DE MÉTODO, EN TRES REGLAS, Y LAS TRES SE PUEDEN EJECUTAR:**

1. **Lee la COLA del `LICENSE`, no sólo la cabecera.** La cabecera dice «MIT License»; el *carve-out* de datos
   está en los últimos 300 bytes. `head -c 90` —lo que hacían los pases anteriores— **no lo ve nunca**.
2. **Lee la sección de licencia del `README` como un canal más.** Los términos del corpus viven ahí, y el
   badge no puede verlos.
3. **Verifica en el REF QUE VAS A FIJAR, no en `HEAD`.** 🔵 **Esta regla YA EXISTE en esta KB y no es
   mía: es `P13` de `compose/patterns.md` («Gate de licencia por *tag*»), con su script y su instancia
   (`tw-legal-rag`: MIT hasta v1.2.2, Elastic License 2.0 desde v2.0.0).** Lo que añado es **una instancia
   en la dirección CONTRARIA** — `cn-law-hub` va de **restrictiva a permisiva**, con una cláusula que
   **programaba su propia expiración** (§8: *«Automatic Transition to Apache License 2.0»*, leída en el tag) —
   y la observación de que **la regla del pase 34 («siempre `/HEAD/` en las URL raw») contradice a `P13`**.
   Donde choquen, **gana `P13`**.

🔴 **Y EL HUECO REAL, QUE ES DE `P9`/`P13` Y ESTÁ MEDIDO: el gate vigente de esta KB APRUEBA los dos
repos de datos más restringidos del pase.** El script de `P13`, ejecutado hoy tal cual está publicado:

```
$ ./lic-gate.sh Vaquill-AI/open-us-law HEAD   →  LICENSE 11340 B → "Apache License"   ✅ PASA
$ ./lic-gate.sh lexifina/global-law   HEAD   →  LICENSE.md 935 B → "CC0"             ✅ PASA
```

**Los dos pasan limpios y los dos tienen el payload restringido.** No es un fallo del script: es que
`P9`/`P13` **leen el `LICENSE` y el término de datos no está en el `LICENSE`, está en el `README`.**
🟢 **Crédito donde toca: `P13` SÍ acierta en `vn-law-check`** (lo clasifica «MIT License, 1.356 B»)
**donde el badge SPDX falla.** El gate es bueno; **le falta un canal.** → `P85` lo añade.

### 🔧 `3035-C1` — **CORRECCIÓN QUE ESTA KB YA SABÍA Y SIGUE PUBLICANDO MAL: `mike` NO ES AGPL**

🔵 **Crédito primero: el hallazgo NO es mío.** Un pase anterior ya lo dejó escrito en `agents/top.md` L1927
(«*Es falso: su `LICENSE` son 1.082 B y es MIT*») y en `verticals/solutions.md` L1166 (`f938640f1f70`).
**Lo confirmo hoy por los tres canales**: SPDX de la API = `MIT`; `LICENSE` = 1.082 B `f938640f1f70`; y la
sección *License* del README = «Mike is available under the MIT License».

🔴 **Lo que aporto es el defecto de propagación, y es el que le cuesta dinero al estudio.** La corrección se
archivó en profundidad y **las tablas vivas de SEIS ficheros siguen diciendo AGPL-3.0**: `agents/top.md`
L130, `verticals/solutions.md` L29, `intel/market.md` L207, `intel/trends.md` L191 y L353,
`repos/foundations.md` L116 y `compose/patterns.md` L322. Un lector que abre el fichero por arriba —el
único comportamiento que existe— lee el valor equivocado sobre **la plataforma legal AI open source más
grande que hay (4.598★, MIT, commit de ayer)**, y la descarta por copyleft de red cuando es MIT.
**Corregido en los seis sitios en este pase.** 📌 **Una corrección archivada y no propagada no es una
corrección: es una nota al pie sobre un error que sigue publicado.**

⚠️ **Discrepancia que NO resuelvo, la imprimo:** `repos/foundations.md` L2244 da para ese mismo
`LICENSE` de 1.082 B el hash `75e699332c95`, mientras `verticals/solutions.md` L1166 y mi lectura de hoy dan
`f938640f1f70`. **Mismo fichero, mismo tamaño, dos hashes.** Uno de los dos está mal o hashea otra cosa (la
celda trae «1.082 / 171 / 21», tres tamaños). Quien lo use como huella, que lo recompruebe.

### 🆕 Agentes nuevos verificados este pase (3 filas, y son 3 porque son los que hay)

| Agente | Repo | Licencia (bytes leídos) | Región | Qué hace | Stars | Push |
|---|---|---|---|---|---|---|
| **rizzo-pii** | [Rizzo-AI-Academy/rizzo-pii](https://github.com/Rizzo-AI-Academy/rizzo-pii) | MIT (1.090 B `3508115b8ed6`) | EMEA (Italia) | Guardia de privacidad **local-first**: anonimiza el documento **antes** de que salga hacia el LLM. Es el eslabón obligatorio del patrón base, con 1.346★ y alternativa real a Presidio cuando el cliente no acepta pipeline de Microsoft/terceros. | **1.346** | 2026-11-16 |
| **legal-redline-tools** | [evolsb/legal-redline-tools](https://github.com/evolsb/legal-redline-tools) | MIT (1.070 B `9b7d4477ab2b`) | Global | Genera **Word con control de cambios y PDF en redline** a partir de una revisión de contrato: el entregable que el abogado firma. Cierra la última milla que `contextgem` deja abierta. | 67 | 2026-07-23 |
| **FachuanHybridSystem** (法穿SI Copilot) | [Lawyer-ray/FachuanHybridSystem](https://github.com/Lawyer-ray/FachuanHybridSystem) | **MIT**, 16.750 B — ⚠️ el badge dice `NOASSERTION` | APAC (China) | Copiloto jurídico híbrido, commit de ayer. Entra sobre todo como **caso 6 de `3035-P3`**: el badge lo haría descartar en cualquier barrido automático. | 370 | 2026-12-10 |

**Lo que busqué y NO encontré, porque un hueco informado es información:** `e-discovery open source
stars:>50 pushed:>2026-01-01` → **cero resultados**; `compliance policy as code regulation stars:>300` →
**cero**; `akomantoso legal xml stars:>20` → **cero** (el ecosistema Akoma Ntoso real vive en `laws-africa`,
y su repo insignia `indigo` tiene **★78**: otra vez la señal social ciega a la infraestructura, `T32`).
**Middle East: ninguna búsqueda devolvió legal AI open source de la región** — y eso contrasta con que Qatar
sea el corpus árabe mejor cubierto que existe (`3035-R4` en `repos/trending.md`).

## 🆕 2026-12-10 (pase 34) — el plano del **AGOTAMIENTO Y LA REVENTA DE LA LICENCIA**: la primera vez en 34 pases que el eslabón con **CERO repos** es exactamente **la condición que la ley exige para que el derecho exista**, y la primera resolución **de 2026** que esta KB puede anclar a una sentencia de apelación

**La inversión exacta respecto del pase 33.** Allí el orquestador de referencia del plano **existía** (Apache-2.0,
484★) y estaba **archivado**: un problema de mantenedor. Aquí el orquestador **nunca se escribió**, y no por
desinterés: la operación que falta es la única del plano que **no puede deshacerse**. El pase 33 vendía un
mantenedor; este pase no tiene qué vender hasta que alguien escriba la pieza.

### 🥇🥇🥇 La puerta de este plano está en EMEA y se abrió este año: `[2026] EWCA Civ 872`

`JJH Enterprises Limited (trading as ValueLicensing) v Microsoft Corporation and others`, **Court of Appeal de
Inglaterra y Gales, sentencia dictada el 07-07-2026**. Confirma la conclusión del **Competition Appeal
Tribunal** de que el derecho de autor de Microsoft sobre el software **estaba AGOTADO**; trata la licencia por
volumen como **múltiples licencias divisibles** y no como un bloque indivisible; y el enunciado que importa:
**el agotamiento opera por imperio de la ley A PESAR de los términos del contrato.** El Court of Appeal
**denegó** a Microsoft el permiso para recurrir al Tribunal Supremo del Reino Unido.
⚠️ **Lo que la sentencia NO dice, y conviene no venderlo:** no resuelve si hubo infracción de competencia (la
reclamación de fondo sigue viva y pausada), y no significa que toda licencia Microsoft de segunda mano sea
libremente transferible. 🔴 **Y no la he leído: el PDF vive en `catribunal.org.uk`, que esta sesión no alcanza
(`3034-R1`). Cita de fuente secundaria, grado declarado.**

### 🥇🥇🥇 La asimetría agéntica, y el eslabón que la ley hace condición

**102 servidores MCP para apuntar un agente al SBOM. CERO para la pregunta de si la licencia se puede vender.**

| Lado | Consulta | Repos |
|---|---|---|
| Describir lo que tienes | `mcp server SBOM` | **102** |
| Describir lo que tienes | `mcp server asset management` | **56** |
| Decidir si se puede vender | `mcp server license resale` | **0** |
| Decidir si se puede vender | `mcp server software licensing audit` | **0** |
| Probar que tu copia murió | `certificate of destruction software` | **0** |
| Probar que tu copia murió | `software license decommission attestation` | **0** |

🥇 **Y el remate: la consulta que nombra el plano al pie de la letra devuelve una empresa que no existe.**
`software license resale` da **25 repos**, y **10 de los 12 primeros son el mismo ejercicio de bootcamp de mayo
de 2025** — una landing page para «**SoftSell**», descrita por sus propios autores como *a fictional software
license resale startup* (`Adityaji24/softsell_credex`, `ishita250104/Softshell-website`,
`CodingSagnik/softsell`, `chaitanya-173/SoftSell`, `dev-aryankapoor/softsell`, `ayu-sharma/resale-software-site`,
`Vivekgaur-github/SoftSell---Software-Resale-Marketing-Website`, `THEFZNKHAN/softsell`…), todas con **0★**
(una con 2★) y **sin fichero de licencia**. El único repo del censo que intenta el negocio de verdad —
[GeniusCodes-JohnEluerkeh/BG-License-Manager](https://github.com/GeniusCodes-JohnEluerkeh/BG-License-Manager),
*«running a software-licence resale business: buying keys from online marketplaces, holding them as…»* —
tiene **0★, sin licencia, push 2026-08-11**.
⇒ ***!!! **El estado del arte abierto en reventa de licencias de software es la tarea de clase de un curso de
React sobre una empresa ficticia, duplicada diez veces.** Es el hueco de producto más limpio que esta KB ha
medido, y el único cuyo eslabón ausente coincide con una condición legal.*** !!!

### 🔴 La advertencia de herencia de `gaming`, resuelta aquí: **el objeto decide la directiva, antes que la región**

`gaming` (cycle 46) publicó **EMEA como la región donde la reventa NO es ofertable** y corrigió explícitamente a
`enterprise` (pase 48), que la había publicado como la región donde **SÍ** lo es. **Las dos son correctas y la
contradicción es aparente:**

| Objeto | Directiva aplicable | Cadena | Resultado |
|---|---|---|---|
| **Programa de ordenador** (software empresarial) | **2009/24** | `UsedSoft` C-128/11 (2012) → `ValueLicensing` [2026] EWCA Civ 872 | **el agotamiento OPERA ⇒ se revende** |
| **Videojuego** (obra compleja) | **2001/29** | `Nintendo v. PC Box` C-355/12 (2014) → `Tom Kabinet` C-263/18 (2019) → Cass. fr. 23-13.738 (23-10-2024) | **el agotamiento NO opera ⇒ no se cede** |

🟢 **REGLA PARA EL EXPEDIENTE, y es de esta KB porque es la única de las doce donde los dos objetos conviven en
el mismo cliente:** el primer parámetro del dossier de reventa **no es la jurisdicción, es la CLASE JURÍDICA
DEL OBJETO**. Un cliente que vende software empresarial *y* juegos tiene **dos regímenes en el mismo
inventario**, y el error caro es resolver el inventario entero con la respuesta de la mitad más grande.

### 🔵 Lo que mueve la aguja región por región (detalle y oportunidades en `intel/market.md`)

- **EMEA** — la única región donde el agotamiento **vence al contrato**, y ahora con sentencia de apelación de 2026.
- **North America** — `Vernor v. Autodesk`, 621 F.3d 1102 (9.º Cir. 2010): test de dos factores; si el titular lo
  llama licencia y restringe la transferencia, **manda el contrato**. **Exactamente lo contrario que EMEA.**
- **APAC** — Japón aplica el agotamiento a la reventa **si las copias originales se borran**: la condición de
  `UsedSoft` convertida en requisito probatorio, y es el eslabón con **0 repos**. India: sin agotamiento digital
  articulado, gobierna el EULA. 🔴 China: las fuentes que encontré son de **2008**, **NO CITABLES como 2026**.
- **LATAM** — México agota la primera venta de ejemplares **pero el titular de un programa conserva el derecho de
  prohibir el ARRENDAMIENTO**, y hay **iniciativa de decreto de 07-10-2026** en el Congreso sobre reventa
  digital; Brasil, Lei 9.609/98 + 9.610/98 y **sólo propuestas doctrinales**. 🔴 **El agotamiento europeo es
  TERRITORIAL: no viaja a MX ni a BR**, y toda la prensa mexicana de «compra licencias europeas barato y legal»
  es publicidad de revendedores. **NO CITABLE.**

## 🆕 2026-12-10 (pase 33) — el plano del **DERECHO DE ACCESO DEL INTERESADO (DSAR)**: el primer plano en 33 pases cuyo **ORQUESTADOR DE REFERENCIA ESTÁ ARCHIVADO**, y las cuatro regiones exigen el mismo artefacto con **relojes que difieren en un factor 9**

**La inversión exacta respecto del pase 32.** Allí las cuatro regiones coincidían en el deber y discrepaban
en **el dominio del barrido**. Aquí coinciden en el deber *y* en el artefacto —todas obligan a entregar al
interesado una copia de sus datos— y lo que cambia es **EL PLAZO**: de **10 días** (Corea) a **1 mes
prorrogable a 3** (UE). Y sobre esa discrepancia, por primera vez en esta KB, **la pieza de referencia del
plano no está dormida ni sin licencia: está ARCHIVADA por su autor.**

### 🥇🥇🥇 `3033-R1` — el orquestador DSAR canónico del open source **está archivado**, y no hay sustituto en ninguna región

Tres piezas, y son **las tres** que cualquiera encontraría al buscar «open source DSAR orchestration»:

| Pieza | ★ | Licencia (leída) | Estado medido | Último push | Rama |
|---|---|---|---|---|---|
| [ethyca/fides](https://github.com/ethyca/fides) | **484** | Apache-2.0 (11.357 B, **canónica**) | 🔴 **`archived: true`** | **2026-08-06** | `main` |
| [ethyca/fidesops](https://github.com/ethyca/fidesops) | 49 | Apache-2.0 (11.356 B) | 🔴 `archived: true` | 2022-11-30 | `main` |
| [open-privacy/dsrhub](https://github.com/open-privacy/dsrhub) | 19 | Apache-2.0 (11.357 B) | 🟡 vivo pero **dormido 3,6 años** | 2023-05-05 | **`master`** |

`fides` era *el* framework de privacy engineering permisivo: conectores a bases de datos dispares para
cumplir acceso y borrado bajo GDPR, CCPA y LGPD. **Su autor lo archivó este año.** `fidesops` es su
predecesor, archivado desde 2022. `dsrhub` no está archivado pero no recibe un commit desde mayo de 2023 y
**no está en `main`**, sino en `master` — detalle que rompe toda sonda que asuma `main`.

⇒ ***!!! **ESTE PLANO NO TIENE ORQUESTADOR ABIERTO MANTENIDO. NI UNO, EN NINGUNA REGIÓN.** No es el patrón
habitual de esta KB («la capa agéntica no existe»): aquí la capa existió, maduró, llegó a 484★ con licencia
Apache-2.0 limpia **y fue retirada por quien la escribió**. Para un engagement, la consecuencia es dura y
hay que decirla en la primera reunión: *no se parte de `fides`; se parte de un fork de `fides` que alguien
tiene que mantener*.*** !!!

🔵 **Y es una corrección al método de descubrimiento de esta KB:** `archived: true` **no sale** en la lista
de resultados que uno mira por encima —`fides` aparece con su insignia Apache-2.0 y sus 484★ como cualquier
repo sano—. Sólo sale si se lee el campo. **Siete de los pases anteriores midieron «mortalidad» por fecha de
último push; este plano demuestra que la fecha no basta:** `dsrhub` lleva más tiempo parado que `fides` y sin
embargo es `fides` el que está formalmente muerto.

### 🥇🥇🥇 `3033-R2` — la fórmula MIT del pase 32 **se reproduce en 12 de 13** de un plano nuevo, y el 13.º esconde un **grant partido código/corpus** en coreano

La igualdad que `gaming` dejó y el pase 32 normalizó —`bytes(sin CR) − bytes(titular) = 1057`— aplicada a
**todos** los MIT de este plano:

| Repo | bytes | titular | b(titular) | residuo |
|---|---|---|---|---|
| `DaSKITA/darpal` | 1.064 | DaSKITA | 7 | **0** |
| `harrytyp/elabftw-gdpr` | 1.060 | TUM | 3 | **0** |
| `jjudop11/pipa-guard-public` | 1.065 | jjudop11 | 8 | **0** |
| `AiAgentKarl/privacy-dsar-mcp-server` | 1.068 | AiAgentKarl | 11 | **0** |
| `MrLouisWright/dsar-warden` | 1.069 | Louis Wright | 12 | **0** |
| `Trysac/u286-dsar-export` | 1.069 | Miguel Gomez | 12 | **0** |
| `bechir06012002/GDPR_Automation` | 1.071 | Bechir Labcheg | 14 | **0** |
| `jeffersongoncalves/laravel-lgpd-records` | 1.077 | Jefferson Gonçalves | 20 | **0** |
| `jeffersongoncalves/filament-lgpd-records` | 1.077 | Jefferson Gonçalves | 20 | **0** |
| `joaogabriel43/LGPDFlow` | 1.090 | João Gabriel Borba do Nascimento | 33 | **0** |
| `puurpl/datapurge` | 1.079 | DataPurge Contributors | 22 | **0** |
| `mattwagstaff/mcp-pii-guard-au` | 1.086 | mcp-pii-guard-au contributors | 29 | **0** |
| 🔴 [23tae/pipa-graph-rag](https://github.com/23tae/pipa-graph-rag) | **1.238** | Taehoon Kim | 11 | **+170** |

Los 170 bytes son un **añadido en coreano después del cuerpo MIT**, y dice exactamente esto:

> 이 라이선스는 코드에만 적용한다. 법령 원문은 법제처 국가법령정보센터가 제공한 자료이며 이 라이선스에 포함되지 않는다.
>
> *«Esta licencia se aplica **sólo al código**. El texto de las normas es material proporcionado por el
> Centro Nacional de Información Legislativa del 법제처 (Ministerio de Legislación) y **no está incluido en
> esta licencia».***

⇒ ***!!! **ES EL «GRANT PARTIDO CÓDIGO/CORPUS» QUE ESTA KB YA DOCUMENTÓ EN `repos/foundations.md`, AHORA EN
SU CUARTA REGIÓN Y CON LA PRUEBA DE QUE NINGÚN DETECTOR LO VE.** La API de GitHub devuelve `spdx_id: MIT`
limpio; la insignia del repo dice MIT; el fichero se llama `LICENSE` y empieza por `MIT License`. La
restricción vive **en los últimos 170 bytes** y afecta justo a lo que un RAG legal quiere: **el corpus
normativo**. Para este plano la consecuencia es concreta: *se puede reutilizar el grafo y el código de
`pipa-graph-rag`; NO se puede redistribuir con él el texto de la 개인정보 보호법 que trae embebido.*** !!!

🔵 **El método, enunciado para que el pase 34 lo herede:** calcular el residuo **antes** de clasificar la
licencia. Residuo 0 ⇒ MIT canónica. Residuo ≠ 0 ⇒ **leer los bytes sobrantes**, porque la desviación no es
ruido de formato (las 13 lecturas dieron `nocr == bytes`: **ningún CR en ningún fichero de este plano**), es
texto con efectos jurídicos.

### 🥇🥇 `3033-R3` — una Apache-2.0 de **367★** con insignia limpia tiene **la cláusula de atribución reescrita**: el pase 32 queda CONFIRMADO en repo independiente

[mukul975/Privacy-Data-Protection-Skills](https://github.com/mukul975/Privacy-Data-Protection-Skills) —
282+ *skills* de privacidad para agentes (GDPR, CCPA, EU AI Act, HIPAA, LGPD, PIPL, DPDP), **367★**, API:
`Apache-2.0`. Su `LICENSE` mide **10.759 B** frente a los **11.357 B** canónicos. El diff contra la canónica
(la de `fides`, verificada byte a byte) da **tres ediciones en el texto operativo**, no en el encabezado:

1. **§ 4(d), la cláusula de atribución:** `excluding those notices` → **`excluding any notices`**.
2. **§ 1, definición de *Contribution*:** `submitted to Licensor` → `submitted to **the** Licensor`.
3. **§ 1, definición de *Contributor*:** `received by Licensor` → `received by **the** Licensor`.

Y el **APÉNDICE** («How to apply the Apache License to your work», 12 líneas) está **eliminado** y sustituido
por el *boilerplate* ya rellenado: `Copyright 2025 Mahipal` — titular que **no coincide** con el handle del
propietario (`mukul975`) ni con el año de creación del repo (**2026-03-14**).

⇒ ***El pase 32 encontró esto una vez y podía ser anécdota. Aquí aparece en un repo distinto, de otro autor,
en otro plano, y la edición cae otra vez **en la cláusula de atribución**. Deja de ser anécdota: ⇒ **«Apache-2.0»
leído de la API NO ES UNA DETERMINACIÓN DE LICENCIA.** Para un entregable legal hay que diffear el cuerpo
contra la canónica, y esta KB ya tiene el patrón `P9` para hacerlo.***

### 🥇🥇 `3033-R4` — **LA INVERSIÓN DE LATAM**: por primera vez en 33 pases, la región con más código *instalable* del primitivo del plano es LATAM, y es **una sola persona**

El primitivo contiguo al DSAR —el **registro de actividades de tratamiento (ROPA)**, lo que hay que tener
*antes* de poder contestar un acceso— está publicado como **paquetes de framework**, no como demo, por un
único mantenedor brasileño:

| Pieza | ★ | Licencia | Rama | Último push | Qué es |
|---|---|---|---|---|---|
| [jeffersongoncalves/laravel-lgpd-records](https://github.com/jeffersongoncalves/laravel-lgpd-records) | 1 | MIT (1.077 B, residuo 0) | `main` | **2026-12-01** | ROPA de **LGPD art. 37**: finalidades, bases legales, destinatarios, transferencias internacionales, inventario y contacto público del DPO |
| [jeffersongoncalves/filament-lgpd-records](https://github.com/jeffersongoncalves/filament-lgpd-records) | 1 | MIT (1.077 B, residuo 0) | ⚠️ **`3.x`** | **2026-12-01** | Plugin de Filament del anterior: gestionar y exportar el ROPA desde el panel |

Y el mismo autor publica **la variante GDPR art. 30** (`laravel-gdpr-records`) y ports a Laravel-for-Go y
Laravel-for-Rust, todos MIT y todos empujados en los últimos diez días.

⇒ ***!!! **ESTO INVIERTE EL HALLAZGO MÁS REPETIDO DE ESTA KB.** Veinte pases declararon LATAM como «la plaza
vacía» (y `agents/top.md` tiene un hueco LATAM abierto desde el pase 3). En el plano del DSAR, LATAM es la
ÚNICA región donde el primitivo llega como **dependencia instalable con semántica jurídica en el nombre del
campo** —`art. 37`, no `compliance_notes`—. EMEA tiene el registro como **aplicación web abandonada en 2018**
(`Safran/RoPA`, GPL-3.0, 33★); North America lo tenía dentro de `fides` y `fides` está archivado.*** !!!
🔵 **Advertencia operativa, no cosmética: `filament-lgpd-records` NO está en `main`, está en `3.x`.** Un
`git clone` sin `--branch` trae la rama por defecto correcta, pero toda sonda de esta KB que pida
`/main/LICENSE` da 404 en este repo. La columna de rama de `repos/foundations.md` existe por esto.

### 🥇 `3033-R5` — el token `dsar` está **colonizado** por radar, criptografía y un **driver de kernel**

`dsar in:name,description` ⇒ **1.017 repos**, y la cabeza del ranking por estrellas no tiene nada que ver
con protección de datos: **radar de apertura sintética** (`adamoferro/dsarsim` 41★, `JDrozdowicz/3dsar-sim`
36★), **recuperación de clave DSA** (`tintinweb/DSAregenK` 38★), **estructuras de datos y algoritmos**
(`riddhi-jain/DSAready` 16★) y —el más llamativo— **`gmh5225/DsArk64` 13★, un BYOVD: driver `DsArk64.sys`
firmado por WHQL para matar procesos desde ring 0**, con un clon (`sai2fast/DsArk64`, 12★).

La consulta que **sí** desambigua es `"data subject access request" in:name,description` ⇒ **21 repos**, dos
órdenes de magnitud menos. ⇒ ***Mismo modo de fallo que el `bankruptcy` del pase 26 y el `probate` del 25:
**en este dominio el acrónimo nunca es el término de búsqueda; el sintagma completo sí.** Y aquí el coste de
equivocarse no es sólo ruido: buscar `dsar` y ordenar por estrellas pone **un driver de kernel** entre los
diez primeros resultados de una búsqueda de *compliance*.***

### 🧭 Las piezas reales del plano, por región — y las tres que NO son hallazgo

**APAC** · [23tae/pipa-graph-rag](https://github.com/23tae/pipa-graph-rag) (MIT ⚠️ grant partido, 0★,
2026-11-09) Graph RAG sobre la 개인정보 보호법 · [jjudop11/pipa-guard-public](https://github.com/jjudop11/pipa-guard-public)
(MIT, 1.065 B, 0★, 2026-09-21) **plugin Java/Kotlin que inspecciona `Write`/`Edit` de Claude Code y
`apply_patch` de Codex contra las reglas coreanas de datos personales — la capa agéntica enganchada al bucle
del desarrollador, no al del jurista** · [tsi-coop/dpdp-interop-spec](https://github.com/tsi-coop/dpdp-interop-spec)
(Apache-2.0 **11.372 B**, 0★, 2026-12-02) protocolo de interoperabilidad entre *Consent Managers* del DPDP
indio · [mattwagstaff/mcp-pii-guard-au](https://github.com/mattwagstaff/mcp-pii-guard-au) (MIT, 1★,
2026-03-29) servidor MCP de PII australiana (TFN, Medicare, ABN **con validación de dígito de control**)
sobre Presidio + spaCy.

**EMEA** · [harrytyp/elabftw-gdpr](https://github.com/harrytyp/elabftw-gdpr) (MIT, titular **TUM**, 4★,
2026-11-23) CLI que **contesta DSARs sobre una plataforma real** (eLabFTW) — procedencia institucional, una
universidad técnica alemana · [puurpl/datapurge](https://github.com/puurpl/datapurge) (MIT, 16★, 2026-11-16)
· [Safran/RoPA](https://github.com/Safran/RoPA) (GPL-3.0, 33★, **muerto desde 2018-12-14**) registro web del
grupo aeroespacial francés · [DaSKITA/darpal](https://github.com/DaSKITA/darpal) (MIT, 3★, 2023-04-03)
lenguaje de automatización del proceso de solicitud, investigación alemana.

**North America** · [mukul975/Privacy-Data-Protection-Skills](https://github.com/mukul975/Privacy-Data-Protection-Skills)
(⚠️ Apache-2.0 **editada**, 367★) · [AiAgentKarl/privacy-dsar-mcp-server](https://github.com/AiAgentKarl/privacy-dsar-mcp-server)
(MIT, 1.068 B, 0★, rama `master`) se presenta como «alternativa abierta a Transcend» ·
[UChicagoSUPERgroup/dsar-export-schemas](https://github.com/UChicagoSUPERgroup/dsar-export-schemas)
(**BSD-3-Clause**, 1.506 B, 0★, 2026-05-22) **esquemas de exportación DSAR de un laboratorio de privacidad
universitario — el único intento medido de normalizar el FORMATO de salida** ·
[itssaeedyari/mcp-server-privacy-compliance-assistant](https://github.com/itssaeedyari/mcp-server-privacy-compliance-assistant)
(Apache-2.0 11.358 B, 0★, rama **`develop`**, 2026-12-04) multi-región: GDPR, UK GDPR, CCPA/CPRA, LGPD, PIPL,
DPDP; su propio README dice «*operational guidance, not legal advice*».

**LATAM** · los dos paquetes de `jeffersongoncalves` de `3033-R4` ·
[joaogabriel43/LGPDFlow](https://github.com/joaogabriel43/LGPDFlow) (MIT, 1.090 B, 0★, 2026-07-01)
*self-service* de LGPD con atención a titulares.

🔴 **Y TRES QUE NO SON HALLAZGO, declaradas para que nadie las reescriba como filas:**
`inthhq/dsar`, `Abhishek-B-R/dsar` y `devcool20/dsar` — anunciados por buscadores web como «estándar abierto
para DSAR» con URL de GitHub— **no resuelven en NINGUNO de los dos canales**: la API de búsqueda devuelve
`total_count: 0` y `raw.githubusercontent.com/<slug>/HEAD/README.md` devuelve **404**. (El tercer canal
habitual, el HTML de `github.com`, **no es utilizable**: devuelve 403 del proxy para todo slug, válido o no
— ver `3033-R6` en `repos/trending.md`.) ⇒ ***Dos canales independientes dicen ausente. No se escriben.***

---

## 🆕 2026-12-10 (pase 32) — el plano del **CONTROL DE CONFLICTO DE INTERESES**: el primer plano en 32 pases en que **las cuatro regiones SÍ están de acuerdo en que el artefacto debe existir** — y lo que cambia región por región es **EL DOMINIO DE LA BÚSQUEDA**, el único parámetro que ninguna pieza abierta expone

**La inversión exacta respecto del pase 31.** Allí el artefacto obligatorio tenía cuatro estatutos y en
North America su propia existencia debía presentarse como opcional. Aquí el deber es **unánime en las
cuatro regiones y además en Oriente Medio**: antes de aceptar un asunto hay que comprobar si colisiona
con un cliente actual, un cliente anterior o un interés propio del despacho. Nadie discute el deber.
**Lo que no coincide es la pregunta que el artefacto tiene que contestar**, y ahí la divergencia es de
arquitectura, no de calendario:

| Región | Instrumento | A quién se IMPUTA el conflicto | Consecuencia de equivocarse |
|---|---|---|---|
| North America | ABA Model Rule 1.7 / 1.9 / **1.10** | **A TODO EL DESPACHO** (imputación), con excepción de pantalla en 1.10(a)(2) | Inhabilitación en el asunto + responsabilidad civil |
| EMEA (UK) | SRA Code **6.1** (interés propio) y **6.2** (entre clientes) | Al despacho, **y 6.1 alcanza el interés propio DE LA FIRMA** | Disciplinario SRA / SDT |
| EMEA (Alemania) | **§ 356 StGB — *Parteiverrat*** | Al abogado como delito especial | **DELITO: 3 meses a 5 años**; Abs. 2, de acuerdo con la contraparte, **mínimo 1 año y es *Verbrechen*** |
| APAC (Japón) | 弁護士法 **§ 25**, nueve supuestos | Al despacho, **e incluye consultas que NUNCA llegaron a encargo (§ 25.2)** | **Sin pena criminal**: disciplina del colegio (§ 57) + exclusión judicial de los actos |
| APAC (Corea) | 변호사법 **§ 31** (수임제한) | **AL ABOGADO INDIVIDUAL, NO al despacho** | Disciplinario; consentimiento sólo salva el supuesto 2.º |
| LATAM (Brasil) | **Código de Ética da OAB, art. 19 y 20** | Al despacho **y a los socios de cooperación permanente** | Censura vía Estatuto |
| MEA (EAU) | **Resolución del Consejo de Ministros n.º 9 de 2025** + Decreto-Ley Federal 34/2022 | **El despacho se trata como UNA SOLA ENTIDAD** | Rechazo obligatorio del encargo |
| MEA (Arabia Saudí) | Reglas de Conducta Profesional del Ministerio de Justicia | Al despacho, **con consentimiento escrito como excepción** | Prohibición de actuar |

⇒ 🥇🥇🥇 **CINCO DOMINIOS DE BÚSQUEDA DISTINTOS PARA UNA SOLA PREGUNTA.** En Estados Unidos hay que
barrer **todo el despacho** y además **volver a barrer en cada contratación lateral** — la Regla 1.10
convierte el deber en **disparado por RECURSOS HUMANOS**, no por la admisión del cliente. En Corea el
barrido de todo el despacho **sobra y sobre-bloquea**, porque la restricción se pega al abogado. En
Japón el dominio es más ancho que la cartera: hay que haber guardado **las consultas que se
rechazaron**, que es justo lo que una base de clientes y asuntos, por construcción, no contiene. En
Reino Unido el dominio incluye **los intereses comerciales propios del despacho**. En Brasil incluye a
los **despachos aliados**. ***Un libro de partes con un solo booleano no puede ser correcto en dos de
estas jurisdicciones a la vez.***

🔴 **Y el dato más consecuente del pase es también el peor sostenido:** una secundaria del Reglamento
saudí sostiene que el conflicto **CADUCA** — tres años para el cliente anterior, cinco para el antiguo
empleador (Regla 8). **No lo he podido verificar contra el texto del Ministerio** (`3032-G2`), pero si
es cierto es el único sitio medido donde **la respuesta correcta cambia con el solo paso del tiempo**,
y un registro que guarde «cliente anterior» como booleano permanente **sobre-bloquea en Riad a partir
del tercer año**. En las otras siete jurisdicciones medidas el deber frente al cliente anterior **no
tiene fecha de caducidad**.

### La capa agéntica: existe, es UNA, y lo mejor que hace es NEGARSE A DECIDIR

**Hay exactamente un agente de IA publicado para este deber**, y su diseño es la noticia:

| Agente | Repo | Licencia | Región | Qué hace |
|---|---|---|---|---|
| **Conflict-of-Interest Checker** | [protomated/claude-conflict-of-interest-checker](https://github.com/protomated/claude-conflict-of-interest-checker) | **Apache-2.0** (fichero de 11.338 B, **parafraseado — ver `T174`**) | Global | Plugin de Claude Desktop para abogado solo y despacho pequeño. Una sola *skill*, `/conflict-check`: cotejo difuso de los nombres de las partes de un asunto nuevo contra la lista de clientes y asuntos, teniendo en cuenta **apodos, variantes de sufijo societario y errores de escritura**, y devuelve un informe de **conflicto POSIBLE** |

🥇🥇 **La frase que vale el pase está en su propio README y es una decisión de arquitectura jurídica,
no de producto: «*Never clears or declines a matter; the attorney makes every conflict determination*».**
El agente **no exonera ni rechaza**: señala candidatos y devuelve la determinación al abogado. ⇒ ***Y es
exactamente lo correcto, porque en las ocho jurisdicciones medidas la determinación es juicio
profesional no delegable, y en Alemania equivocarse es un delito con pena mínima de un año cuando se
actúa de acuerdo con la contraparte. Un agente que «diera por limpio» un asunto estaría asumiendo un
deber que ninguna jurisdicción le permite sostener.*** 🔵 Compáralo con
[itssaharsh/clearance](https://github.com/itssaharsh/clearance) (0★, **SIN FICHERO DE LICENCIA**), que
es la filosofía opuesta — «*deterministic Cypher verdicts, a gate that fails closed*», es decir **sí
dicta veredicto**— y está sin licencia, luego no es utilizable de todos modos.

### El censo de productos, y el señuelo es el peor medido en esta KB

`conflict check in:name,description` devuelve **1.746 repos** y **en el top 6 por estrellas no hay ni
un comprobador de conflictos jurídicos**: un SDK de robótica de la FIRST Tech Challenge, un clon de la
documentación de GitHub, un plugin de Gradle para conflictos de recursos de Android, un panel de
sesiones de agentes en paralelo, un sincronizador de `Pipfile` y un volcado de notas de versión. **La
contaminación es de conflictos de FUSIÓN y de DEPENDENCIAS.** La consulta curada
`"conflicts of interest" law firm` devuelve **4**. **Ratio 436 : 1.**

| Consulta | Repos | Veredicto |
|---|---|---|
| `conflict check` | **1.746** | ⛔ señuelo: *merge/dependency conflicts* |
| `conflicts check` | 1.552 | ⛔ mismo señuelo |
| `"conflict of interest"` | 225 | 🟡 mayoría académica, periodística y de funcionarios públicos |
| `"conflicts of interest" law firm` | **4** | ✅ la consulta útil |
| `"ethical wall"` | **21** | 🟡 7 reales, **6 de ellos de 0★ y 3 sin licencia** |
| `利益相反` | 21 | ⛔ top 8 por estrellas: lista de libros, espejos de propaganda anti-PCCh y ejemplos de x86 *bare metal*. **CERO relevantes** |
| `コンフリクトチェック` | **0** | 🔴 el término japonés de producto no existe en GitHub |
| `Parteiverrat` · `Interessenkollision` | **0 · 0** | 🔴🔴 **el delito alemán que cuesta hasta cinco años de prisión tiene CERO repos en el mundo** |
| `Interessenkonflikt` | 1 | 🔴 el término civil alemán, uno |
| `"conflict waiver"` | **0** | 🔴 la dispensa, que es el entregable que firma el cliente |
| `"adverse party"` | **0** | 🔴 la contraparte, que es la mitad del cotejo |
| `"new matter" conflict law firm` | **0** | 🔴 el disparador del deber |
| `"bar association" ethics` | **0** | 🔴 el regulador |
| `"unauthorized practice of law"` | 1 | 🔴 la frontera que el agente de arriba respeta a mano |
| `"lateral screening"` | **0** | 🔴🔴 **la pantalla de la Regla 1.10(a)(2), que es el entregable certificable de North America** |
| `"private set intersection"` | **211** | 🟢 el primitivo para preguntar entre despachos **sin** revelar la cartera: abundante |

🥇 **La lectura comercial de la tabla: el primitivo está resuelto y el deber está desatendido.** 211
repos de intersección privada de conjuntos, y **una sola** pieza que la aplica a este deber
([Ash20pk/sealroom](https://github.com/Ash20pk/sealroom), MIT, 1★, creada el 2026-11-12). Es el mismo
patrón que el pase 31 encontró en el canal de denuncia, y refuerza su nominación (c): **la consulta
ciega de pertenencia sigue siendo el primitivo que dos planos independientes piden y nadie empaqueta.**

## 🆕 2026-12-09 (pase 31) — el plano del **CANAL INTERNO DE DENUNCIA**: el primer plano en 31 pases donde las cuatro regiones **no están de acuerdo en que el artefacto deba existir**, y Japón convirtió la represalia en **delito hace ocho días**

**El deber, región por región, y la asimetría es de NATURALEZA, no de calendario.** En los treinta
planos anteriores la pregunta era *quién va por delante*. Aquí tres regiones **imponen** el canal y
la cuarta —la mayor por facturación— **no lo obliga y en cambio sanciona que el canal estorbe la
salida al regulador**.

| Región | ¿Obligatorio? | Umbral | Instrumento | Qué castiga de verdad |
|---|---|---|---|---|
| EMEA | **SÍ** | ≥50 empleados + **todo** el sector público | Directiva (UE) 2019/1937 | No tenerlo / no responder en plazo |
| APAC | **SÍ** | >300 trabajadores (Japón) | 公益通報者保護法 reformada | 🔴 **La represalia, y desde el 2026-12-01 es DELITO** |
| LATAM | **SÍ** | empresas con CIPA (Brasil) | Lei 14.457/2022 art. 23 | Canal sin anonimato |
| North America | **NO** | — | SEC Rule 21F-17 | 🔴 **IMPEDIR** la vía directa al regulador |

### 🔴🔴🔴 APAC es el titular del plano: el deber japonés **venció hace ocho días** y es el único PENAL de los cuatro

La reforma de la Ley de Protección del Denunciante japonesa (公益通報者保護法) se aprobó el
**2025-06-04**, se promulgó el **2025-06-11** y **entró en vigor el 2026-12-01 — hace ocho días**. Lo
que cambia no es el canal (obligatorio para **>300 trabajadores desde junio de 2022**), es la
consecuencia:

- **Represaliar a un denunciante es ahora un DELITO.** Hasta **6 meses** de privación de libertad o
  **¥300.000** de multa para la persona responsable.
- **Hasta ¥30.000.000 (≈30 millones de yenes) de multa para la empresa.**
- **Cualquier medida adversa dentro del año siguiente al reporte se PRESUME represalia** (inversión
  de la carga de la prueba en vía civil).
- **Prohibido exigir a alguien, sin razón justificada, que revele que es denunciante**, y prohibida
  la conducta dirigida a **identificarlo**.
- Protección **extendida a autónomos** (*freelancers*).
- **Los traslados de personal quedan EXCLUÍDOS** de la pena, por dificultad probatoria.

⇒ ***!!! **EL ENTREGABLE JAPONÉS NO ES EL CANAL: ES LA TRAZABILIDAD DE LA NO-REPRESALIA. Si toda
medida adversa en 12 meses se presume represalia, lo que el cliente necesita es un expediente que
pruebe que la decisión de RR.HH. tenía causa ANTERIOR e independiente del reporte. Eso no lo hace
GlobaLeaks: eso es un producto que NO EXISTE en abierto.*** !!!***

### 🔴🔴 North America es el único plano de esta KB donde el artefacto obligatorio **ES EL RIESGO**

No hay mandato general federal de canal interno. Lo que hay es **SEC Rule 21F-17**, que prohíbe
**impedir** la comunicación directa con la Comisión:

- **32 acciones de *enforcement*** bajo la regla desde su primer uso en 2015 (informe anual FY2024).
- **JPMorgan Securities: 18 M$** en enero de 2024 — la mayor por este concepto.
- **Siete empresas** sancionadas en septiembre de 2024, **>3 M$** en multas civiles combinadas, por
  exigir renuncias al premio del denunciante.
- 🆕 **Foot Locker, Inc.: acuerdo anunciado el 2026-05-22**, por acuerdos de salida que hacían
  renunciar al premio de la SEC. **Primera de este tipo bajo el presidente Paul Atkins.**
- El incentivo, no el mandato: la **ventana de 120 días** de la SEC (y el programa piloto del DOJ)
  preserva el premio si el empleado reporta internamente y acude al regulador dentro del plazo.
- **Revisión del DOJ de julio/agosto de 2026**: retira la descalificación automática de quienes
  podrían acudir a «otro programa».

⇒ **El cliente estadounidense no compra un canal: compra una AUDITORÍA DE SUS PROPIOS TEXTOS** —
NDA, código de conducta, manual del empleado, acuerdos de salida y plantillas de indemnización— para
que ninguno diga «primero internamente» de forma que pueda leerse como un impedimento.

### ⚠️ La capa agéntica del plano: **nueve artefactos reales y CERO permisivos**

Seis AGPL-3.0, uno GPL-3.0, uno sin licencia, uno archivado. Los dos únicos MIT del censo
(`mrhjayeed/verisphere`, 25★, **tres días de vida**; `SamratDuttaOfficial/onymochat`, 19★, último
push **2021-10-16**) **no son canales de cumplimiento**. Detalle completo en `agents/top.md`.

🥇 **El cero más vendible: el vocabulario del COMPRADOR está vacío.** El cliente no pide un
«whistleblowing framework», pide una **ethics hotline** (**6 repos**, ninguno con licencia, cinco con
cero estrellas) o una **compliance hotline** (**3 repos**: una rueda de prensa del COVID en Nigeria,
un repo vacío y una línea de una universidad rusa). **El producto existe con 307 repos, pero no bajo
el nombre por el que se paga.**

### 🪦 Huecos declarados de este pase

1. **Chile (Ley 21.595) y México: NO MEDIDOS.** La búsqueda regional LATAM devolvió **sólo Brasil**.
2. **Oriente Medio y África: 13.º pase consecutivo** sin cobertura.
3. **India y Corea**: instrumento localizado (`vigil mechanism`, art. 177(9) Companies Act = **6
   repos**) pero **capa de producto no medida**.
4. **Ningún repo ejecutado ni leído por dentro**: todo por metadatos de API y bytes de licencia.

## 🆕 2026-12-08 (pase 30) — el plano de **LA CLÁUSULA ABUSIVA**: la capa agéntica detecta lo que un **investigador anotó** y no lo que un **tribunal declaró**, y el token canónico del plano lo ocupa el ecosistema de Claude

**Lo que se movió esta semana, y el plano es nuevo en esta KB.** Censo previo a buscar, sobre 23.848
líneas: `cláusula` **0**, `unfair` **0**, `claudette` **0**, `93/13` **0**, `terms of service` **0**,
`consumidor` **2 aciertos incidentales**. El plano del **control de contenido del contrato de
consumo** estaba virgen. (Y el candidato que descarté está documentado abajo, porque el descarte fue
el hallazgo de método del pase.)

### 🥇 La asimetría del plano, medida término a término

El plano tiene **dos términos** y hay que censarlos por separado — la lección de `energy` 37 aplicada
al derecho:

| Término | Qué es | Oferta abierta medida |
|---|---|---|
| **DETECTAR** la cláusula | clasificar un texto como abusivo | **24 repos** (`"unfair terms" in:name,description`), **uno** por encima de 10★ |
| **DECLARAR** la cláusula | que un tribunal o regulador la anule | **2 registros oficiales**, ninguno con API, **uno apagado en abril de 2026** |

⇒ **La capa abierta se entrena contra anotaciones de investigadores (50 ToS en el corpus CLAUDETTE)
y no contra las ~7.500 cláusulas que un tribunal polaco declaró abusivas de verdad.** Es la
**tercera** confirmación en esta KB de la tesis del pase 26 (*el ecosistema abierto sirve al
OBSERVADOR y abandona a la PARTE*) y la presento **como reconfirmación en plano nuevo, no como
hallazgo**: lo que añade es que aquí el lado del observador está **estandarizado y financiado** y el
lado de la parte es **un CSV en Windows-1250**.

### El techo del plano, y está solo

| Repo | Licencia (bytes leídos) | ★ | `push` | Qué es |
|---|---|---|---|---|
| [he-yufeng/ContractGuard](https://github.com/he-yufeng/ContractGuard) | 🟢 **MIT** · 1.066 B · `sha256 1a3a659f5188` | **154** | 2026-10-22 | Agente que lee la letra pequeña de un contrato y devuelve el riesgo. **El único activo permisivo del plano por encima de 10★.** |
| [k1lst1x/LexisGuide](https://github.com/k1lst1x/LexisGuide) | 🟢 **MIT** · 1.062 B · `sha256 c5402fa67e41` | 4 | 2026-12-05 | Halla cláusulas injustas y las explica en lenguaje llano. Fresco, diminuto. |

**Y la cola, que es casi todo el plano:** de los 24 repos de `"unfair terms"`, **veinte están entre 0
y 4★** y la mayoría **no trae fichero de licencia** —
[snthibaud/unfair-clause-search](https://github.com/snthibaud/unfair-clause-search) (0★),
[Shervinrtd/Claudette-RAG](https://github.com/Shervinrtd/Claudette-RAG) (0★),
[elenamolino/unfair-terms-detector-app](https://github.com/elenamolino/unfair-terms-detector-app)
(1★), [PlatRama/NLPUnfairToS](https://github.com/PlatRama/NLPUnfairToS) (0★) — y el único Apache-2.0
de la cola,
[MBadriNarayanan/TermsOfServiceClassification](https://github.com/MBadriNarayanan/TermsOfServiceClassification),
está **archivado** desde 2023. **Es un plano de trabajos de curso, no de dependencias.**

### 🔴🔴 `NOASSERTION`, tercera clase — y la primera que NO es benigna

El pase 5 estableció que `NOASSERTION` no significa «sin licencia»; `automotive` 32 añadió la
*licencia puntero* y `energy` 37 el *metadato sin bytes*. **Las dos explicaciones conocidas eran
benignas. Esta no lo es.**
[SirDann-sys/lupa-do-aluguel](https://github.com/SirDann-sys/lupa-do-aluguel) (detector de cláusulas
abusivas en contratos de alquiler, FastAPI + LLM) figura como `NOASSERTION` y su `LICENSE` **existe,
tiene 554 B** (`sha256 58938fb355f5`) y dice literalmente:

> «Nenhuma licença de uso, cópia, modificação, distribuição ou criação de obra derivada é concedida»
> … «**Isto não é software de código aberto.** A visibilidade pública do repositório não implica
> permissão de uso além da leitura para avaliação.»

⇒ ***!!! `NOASSERTION` + fichero con bytes puede ser una NEGATIVA EXPRESA de licencia, redactada y
firmada. Un pipeline que trate `NOASSERTION` como «probablemente MIT, leer luego» ingiere un repo
cuyo autor ha escrito que no concede nada. SE LEE EL FICHERO, Y SE LEE HASTA EL FINAL. !!!***
🟢 **Con esto cierro el ítem abierto que heredé** (*«un `NOASSERTION` ya tiene dos explicaciones
benignas conocidas: COMPROBAR Y CERRAR»*): ya tiene **tres clases**, y la tercera obliga a descartar.

### 🥇 Octava forma de señuelo de token, y la ocupa el ecosistema de Claude

`claudette in:name,description` = **338**. Es el nombre del proyecto académico canónico del plano
(Lippi et al., 2019, el corpus de ToS anotado por juristas). **Atribuidos los 12 primeros por
estrellas: CERO son el proyecto jurídico.** Son
[AnswerDotAI/claudette](https://github.com/AnswerDotAI/claudette) (316★, Apache-2.0, *«Claudette is
Claude's friend»*), tres compañeros de Claude Code, un plugin de Sublime para la API de Claude, un
tema de Typora, y un *fork* de una **librería de detección de colisiones 3D** de 2017.

⇒ **Las siete formas anteriores venían de software ajeno (`DCIM` de un estándar de cámaras, `CCS`,
`I-REC`, `LCA`…). Esta es la primera cuyo ocupante es la propia capa de herramientas de LLM — es
decir, el vocabulario con el que esta KB se construye está colonizando los nombres que esta KB
necesita buscar.** Y es un señuelo que **crece con cada pase de la flota**, no con cada teléfono
vendido.

### ⚠️ Lo que NO cambia, y conviene decirlo

Ninguno de los dos repos permisivos del plano tiene ni **un año**, ni **más de 21 *forks***, ni
*release* fijada. `ContractGuard` es el punto de partida correcto y **no es una dependencia de
producción**: fíjese el *commit*, cúbrase con casos propios por régimen (`compose/patterns.md`,
**`P105`**) y téngase el camino manual preparado.

## 🆕 2026-12-07 (pase 29) — el plano de **LA FUENTE OFICIAL LEÍDA EN VIVO**: la capa agéntica dejó de empaquetar el derecho y empezó a **ir a buscarlo**, y las cuatro regiones están representadas con licencia permisiva

**Lo que se movió esta semana, y es un cambio de arquitectura, no de volumen.** Los 28 pases
anteriores de esta KB midieron una capa que **empaqueta** derecho: corpus volcados a Markdown/JSONL,
skills con el conocimiento dentro del prompt, datasets de sentencias. Esa capa tiene un techo
estructural —envejece el día que se publica— y esta KB lo documentó repetidamente. **Lo que se
publicó o se movió entre el 2026-11-24 y hoy invierte el diseño: el agente no lleva el derecho
encima, lo lee de la web oficial en el momento de responder y devuelve el enlace al original.**

### La capa agéntica del plano, verificada hoy

Ocho piezas nuevas en esta KB, **las cuatro regiones representadas**, y —por primera vez en un plano
de esta KB— **seis de las ocho conceden derechos de forma permisiva**:

| Pieza | Repo | Licencia (bytes, **doble canal**: `clone` + `raw/HEAD`) | ★ | `pushed` | Región |
|---|---|---|---|---|---|
| **Fontes** | [ykarapazar/fontes](https://github.com/ykarapazar/fontes) | 🟢 **Apache-2.0** · 11.358 B + `NOTICE` | **40** | **2026-12-07** | **EMEA** (Turquía) · cobertura Global |
| **stetdoc** | [clauseo-ai/stetdoc](https://github.com/clauseo-ai/stetdoc) | 🟢 **MIT OR Apache-2.0** · 1.064 B + 10.834 B | 15 | 2026-11-30 | Global |
| **legal-research-skills** | [danepps/legal-research-skills](https://github.com/danepps/legal-research-skills) | 🟢 **MIT** · 1.068 B `4cc1993b7925` | **48** | **2026-12-06** | **North America** |
| **korean-tax-calc-mcp** | [UpstageAI/korean-tax-calc-mcp](https://github.com/UpstageAI/korean-tax-calc-mcp) | 🟢 **MIT** · 1.064 B `7f088face15a` | **103** | 2026-12-04 | **APAC** (Corea del Sur) |
| **korean-tax-mcp** | [UpstageAI/korean-tax-mcp](https://github.com/UpstageAI/korean-tax-mcp) | 🟢 **MIT** · 1.064 B `7f088face15a` | 14 | 2026-12-04 | **APAC** (Corea del Sur) |
| **legalize-mx-mcp** | [elimorals/legalize-mx-mcp](https://github.com/elimorals/legalize-mx-mcp) | 🟢 **MIT** · 1.086 B `5bdabd2e4bfd` | 10 | 2026-10-30 | **LATAM** (México) |
| **legal-paper-review** | [Clara-Ren/legal-paper-review](https://github.com/Clara-Ren/legal-paper-review) | 🟢 **MIT** · 1.056 B `1126322e2cc8` | 28 | 2026-08-12 🪦 | **APAC** (China) |
| **hermes-the-firm** | [azalith-9/hermes-the-firm](https://github.com/azalith-9/hermes-the-firm) | 🟢 **Apache-2.0** · 11.349 B | 9 | 2026-10-17 | Global |

*(`🪦` = sin empujar desde hace más de 3 meses. Se conserva como patrón, no se ofrece soporte sobre
él.)*

### 🟢 La pieza que define el plano: `fontes`, y lo que mide de verdad

No es «otro MCP de leyes». Es el primero de esta KB que **separa la jurisdicción de la herramienta**:
nueve herramientas fijas de investigación y la jurisdicción como *parámetro*, de modo que **añadir
países no añade herramientas** — el problema que hunde a los MCP jurídicos cuando crecen (el contexto
del agente se llena de 300 herramientas casi idénticas). 130 jurisdicciones y tribunales
internacionales, lectura en vivo de la web oficial, enlace al original en cada resultado, y
`get_law_on_date` para reconstruir el texto **tal como estaba en una fecha pasada** (la función que
pide cualquier litigio sobre hechos antiguos).

⚠️ **Y las dos limitaciones, declaradas por el propio repo y que hay que trasladar al cliente:**
**beta v0.1** («espere que algunas búsquedas fallen o devuelvan resultados pobres»), y para **86
países adicionales** la fuente **no es el publicador oficial** sino el registro de un tercero
(*Lexifina*). La comprobación contra el texto oficial sólo existe hoy para legislación de **Países
Bajos, Reino Unido y el U.S. Code**; **los demás países no se comparan**. Es decir: la promesa
«fuente oficial» es cierta por jurisdicción, no en bloque.

### 🟢 La segunda pieza, y cierra un flujo que esta KB tenía partido desde `P14`: `stetdoc`

`P14` («revisión de contratos dentro de Word, permisiva de punta a punta») arrastraba un eslabón
débil: el agente podía leer el `.docx` y proponer el redline, pero **escribirlo como control de
cambios real de Word** quedaba en manos de complementos propietarios. `stetdoc` lo resuelve con
grant doble **MIT OR Apache-2.0**: cada cambio aterriza como **revisión de Word con el nombre del
agente**, y todo lo que no tocó vuelve **byte a byte igual**. La salida es auditable por diseño
—posición (`p145`, cláusula 11.1), número de revisión (`deletion #54`, `insertion #55`), marca
temporal—, que es exactamente lo que un socio firmante necesita para aceptar trabajo de un agente.

### 🟢 El par coreano: el único ejemplo en esta KB de **vertical normativa partida en dos por diseño**

`UpstageAI` publicó la norma y la aritmética **en repos separados y los dos MIT**:
`korean-tax-mcp` (57 herramientas, **56 de sólo lectura**; el estatuto *en vigor en la fecha*,
resoluciones NTS, sentencias, Tribunal Fiscal, 96 convenios de doble imposición, test de residencia,
test de establecimiento permanente, precios de transferencia) y `korean-tax-calc-mcp` (**141
herramientas** de cálculo). Más `korean-report-hwpx` (27★, MIT) para producir el documento en
**HWPX**, el formato de la administración coreana.

**Por qué importa el reparto, y es transferible a cualquier jurisdicción:** la parte que *interpreta*
es de sólo lectura y citable; la parte que *calcula* es determinista y testeable; la parte que
*escribe* está aislada en un solo punto (`build_tax_memo` es la **única** herramienta de las 57 que
escribe). Un agente que alucina en la capa de cálculo se detecta con un test unitario; uno que
alucina en la capa de cita se detecta con el enlace. **Es el reparto que esta KB venía pidiendo sin
tener un ejemplo que señalar.**

### ⚠️ La contrapartida del plano: `legaldatahunter/skills` — grant abierto, **motor cerrado**

[legaldatahunter/skills](https://github.com/legaldatahunter/skills) (MIT, 1.080 B, 17★) publica siete
skills de calidad real, y una de ellas (`legal-citations`) impone precisamente la disciplina que esta
KB persigue: **enlaces verificados y prohibición explícita de inventar URLs**. Pero las siete son
instrucciones *sobre cómo usar* el MCP alojado `legaldatahunter.com/mcp` (230+ jurisdicciones, 86 M
documentos), **que no es open source**. Lo utilizable por Globant es el **método**; el dato está
detrás de un servicio de un tercero. Contraste directo con `fontes`, que es Apache-2.0 de punta a
punta. **Las dos son opciones legítimas, pero no son la misma oferta y no se le pueden presentar a un
cliente como si lo fueran.**

### ⛔ Y el movimiento del plano que hay que BLOQUEAR, no catalogar

La búsqueda `abogado ia` devolvió, por encima de todo lo anterior en estrellas (**38★**),
`NyxAlongNymph49529/abogado-resp-chile-skill`: descripción impecable de skill legal chilena, topics
`legal-ai`/`derechos-humanos`/`agent-skills`, **y un contenido que son dos ficheros sin una sola línea
de derecho chileno** — un señuelo en C++ y un `CONTRIBUTING.md` que pide descargar un archivo de un
acortador, **extraerlo con la contraseña `respocket`** y **ejecutarlo como Administrador**.
**Cebo de malware con topics jurídicos.** No clonar, no ejecutar. Mecánica completa, y por qué todas
las señales de confianza estaban a favor, en `agents/top.md § PASE 29` y en el nuevo `P26`.

### 📉 Lo que NO se movió, declarado

- **Chile:** sigue **sin** una pieza agéntica legal abierta verificable. El único candidato de este
  pase era el cebo anterior. **Hueco declarado, no silencio.**
- **África y Oriente Medio dentro de EMEA:** `Emet-afik/jewish-legal-assistant` (Israel, MIT 1.112 B,
  9★) es la única pieza nueva, y es de consumo (multas, reclamaciones de consumo, juzgado de menor
  cuantía), no de práctica profesional. El resto de EMEA que se movió es **Turquía y Polonia**.
- **Corpus turco:** dos repos nuevos y relevantes (173 mil citas de Yargıtay/BAM/Danıştay en uno), **y
  ninguno de los dos concede derechos** — uno no tiene fichero de licencia y el otro sustituye la
  licencia por un **permiso en un tuit, no comercial y revocable**. Detalle en `repos/trending.md`.

## 🆕 2026-12-06 (pase 28) — el plano de la OBLIGACIÓN DE ALIMENTOS: **la capa agéntica del plano existe en CUATRO regiones y sólo TRES de las ocho piezas conceden algo; el token jurídico está colonizado por tres vocabularios ajenos a la vez**

**Lo que se movió esta semana en el plano.** Censo de tokens en la API de búsqueda, con el recuento
de repos de cada uno al lado: `child support` **1.754** · `custody` **5.343** · `alimentos` **6.864**
· `divorce` **2.012** · `family law` **773** · `family court` **226** · `child maintenance` **60** ·
`pensión alimenticia` **16** · `parental responsibility` **9** · `domestic violence protection
order` **1**.

⚠️ **Y ninguno de esos números mide el plano**, porque **el token está colonizado tres veces y por
tres vocabularios distintos** (ver `T146`): `custody` devuelve custodia de **cripto** y
**contención de agentes de IA** (los seis primeros por ★: `svayatta/agent-custody` 118★,
`malwarejake/CUSTODY-framework` 75★, `Helixar-AI/HDP` 18★, `akash-network/console-air` 17★);
`child maintenance` devuelve **mantenimiento de software de objetos y cuentas hijas**
(`phillkimpton/windows-child-maintenance`, `DevExpress-Examples/…child-collection…`); y `alimentos`
devuelve **comida**. El término jurídicamente PRECISO, `parental responsibility`, da **9 repos**.
**La precisión terminológica y el volumen de token van en direcciones opuestas.**

### La capa agéntica del plano, verificada hoy

Ocho piezas, las cuatro regiones representadas, y **sólo tres conceden derechos**:

| Pieza | Repo | Licencia (leída por bytes) | ★ | `pushed` | Región |
|---|---|---|---|---|---|
| **CLARA** | [LemmaLegalConsulting/CLARA](https://github.com/LemmaLegalConsulting/CLARA) | **MIT** · 1.091 B `b19d2bd3a5c6` | 2 | **2026-12-06** | North America |
| **Legal-Aid-Eligibility-Agent** | [infinitule/Legal-Aid-Eligibility-Agent](https://github.com/infinitule/Legal-Aid-Eligibility-Agent) | **MIT** · 1.102 B `f6f394f87475` | 2 | 2026-07-26 | APAC |
| **familia-pro** | [neimaciel/familia-pro](https://github.com/neimaciel/familia-pro) | **MIT** · 1.067 B `bfdf6e17e6fd` | 1 | 2026-07-02 | LATAM |
| **divorce-ct** | [sboghossian/divorce-ct](https://github.com/sboghossian/divorce-ct) | 🔴 **AGPL-3.0** · 34.523 B `0d96a4ff68ad` | 1 | 2026-06-30 | North America |
| **Family-Judgment-Agent** | [Maryam024/Family-Judgment-Agent](https://github.com/Maryam024/Family-Judgment-Agent) | ⛔ **SIN LICENCIA** | 2 | 2026-08-17 | APAC |
| **marriage_agent** | [6zhenpi/marriage_agent](https://github.com/6zhenpi/marriage_agent) | ⛔ **SIN LICENCIA** | 1 | 2026-04-30 | APAC |
| **custody-ai-assistant** | [kimberly-smart/custody-ai-assistant](https://github.com/kimberly-smart/custody-ai-assistant) | ⛔ **SIN LICENCIA** | 0 | 2026-06-24 | North America |
| **formularios-familia-y-divorcio** | [DerechoVirtual/formularios-familia-y-divorcio](https://github.com/DerechoVirtual/formularios-familia-y-divorcio) | ⛔ **PROPIETARIA** · 693 B `34ebfd7bfc10`, «Todos los derechos reservados» | 0 | 2026-12-04 | EMEA |

**Lectura de la tabla, y es la de siempre invertida:** las tres piezas permisivas son las que
atienden a **quien no tiene abogado** (asistencia jurídica gratuita de Cleveland, cribado de
elegibilidad de NALSA en India, divorcio y alimentos de Brasil). Las que no conceden nada son la de
Connecticut (copyleft fuerte), las tres RAG académicas de APAC (sin licencia) y la española
(propietaria declarada). ⇒ **En este plano la licencia la decide el MODELO DE NEGOCIO del publicador,
no la juridicidad de la capa**, lo que **confirma** `T139` del pase 27 en un plano distinto.

### 🔴 El publicador que esta KB midió mal, y hay que corregirlo

**El pase 25 escribió «los cuatro repos de `DerechoVirtual`» y «4 son los `DerechoVirtual`
propietarios». El dueño tiene 176 repos** (`total_count=176`, `items` cortado a 100). De los 100
servidos, **44 fueron creados el 2026-12-04 y 32 el 2026-11-25** — 76 en dos días — y **94 de 100
caben por debajo de 1.200 KB**. **NUEVE están en este plano**, y uno se llama literalmente
`formularios-hijos-custodia-y-alimentos`:

| Repo del plano | `created_at` | Tamaño |
|---|---|---|
| `formularios-familia-y-divorcio` | 2026-11-25 | 1.028 KB |
| `formularios-familia-y-divorcio-demandas-2` | 2026-12-04 | 183 KB |
| `formularios-familia-y-divorcio-demandas-3` | 2026-12-04 | 193 KB |
| `formularios-familia-y-divorcio-demandas-4` | 2026-12-04 | 193 KB |
| `formularios-familia-y-divorcio-contestaciones-y-recursos` | 2026-12-04 | 193 KB |
| `formularios-hijos-custodia-y-alimentos` | 2026-11-25 | 661 KB |
| `formularios-hijos-custodia-y-alimentos-contestaciones-y-recursos` | 2026-12-04 | 154 KB |
| `formularios-gananciales-y-parejas-de-hecho` | 2026-11-25 | 413 KB |
| `formularios-gananciales-y-parejas-de-hecho-contratos` | 2026-12-04 | 110 KB |

**Y la licencia es BYTE A BYTE LA MISMA en todos:** leí la de `formularios-familia-y-divorcio` y la
de `formularios-herencias-y-donaciones` (la que midió el pase 25) y **`diff` da CERO líneas**: las
dos 693 B, `sha256 34ebfd7bfc10`. ⇒ **No son cuatro repos con la misma licencia: son un catálogo de
176 con un fichero clonado.** Ver `T155` y `T156`.

### 🪦 Lo que el canal ofreció y NO existe

`CaseForgeHq/family-court-strategist` —anunciado como «toolkit open source para padres en el tribunal
de familia», es decir **exactamente el hueco más interesante del plano**— salió en resultados de
búsqueda web y **no existe**: `search/repositories` da **422**, `git ls-remote` da **AUSENTE** y el
control `README.md` da **404**. Tres canales concordando en ausencia, con control negativo correcto
(`gmilano/no-such-repo-control-999` → AUSENTE). **No se tabula.** Ver `T150`.

## 🆕 2026-12-06 (pase 27) — el plano del DESAHUCIO: **la capa agéntica del plano existe UNA vez en producción, y el token del plano está ocupado por el desalojo de CACHÉ**

**Lo que se movió esta semana en el plano** (`pushed:>=2026-11-29`): `eviction tenant` **9** ·
`tenant rights` **6** · `desahucio` **8** · `eviction legal` **2** · `renters rights` **2** ·
`eviction defense` **1** · `housing legal aid` **1**. De todo ese movimiento, lo que importa son
estas filas, verificadas hoy una por una:

| Repo | Qué es | ★ | `pushed_at` | Rama | Licencia (bytes) |
|---|---|---|---|---|---|
| [`codeforpdx/tenantfirstaid`](https://github.com/codeforpdx/tenantfirstaid) | **el único agente de desahucio EN PRODUCCIÓN** (`tenantfirstaid.com`), RAG + LLM, **migró de ChatGPT a Gemini** | **15** | 2026-11-21 | `main` | **MIT** 1.064 B / `eb548e556636` |
| [`SuffolkLITLab/docassemble-MATenantEvictionPretrialMemo`](https://github.com/SuffolkLITLab/docassemble-MATenantEvictionPretrialMemo) | memorándum previo al juicio de desahucio (MA) | 2 | **2026-12-01** | `main` | **MIT** 1.079 B / `8f5e2abfb312` |
| [`borghei/AI-Skills-German-Law`](https://github.com/borghei/AI-Skills-German-Law) | 66 *skills* de derecho alemán y *compliance* UE | **70** | **2026-12-03** | `main` | API `NOASSERTION` → bytes: **Apache-2.0 O MIT a elección** (446 B selector) |
| [`lobojoel2003/Tenantkit`](https://github.com/lobojoel2003/Tenantkit) | asistente de inquilino EN/ES, en el dispositivo, **con la concesión partida por directorio a propósito** | 0 | **2026-12-03** | `main` | **AGPL-3.0** el código (34.523 B) · **CC-BY-4.0** `content/` (17.848 B) |
| [`evictionresearch/extract-text`](https://github.com/evictionresearch/extract-text) | **OCR de imágenes de expedientes** de desahucio (UC Berkeley), creado 2026-10-20 | 0 | **2026-12-02** | `main` | **AGPL-3.0** 34.523 B / `8486a10c4393` |
| [`JustFixNYC/gce-screener`](https://github.com/JustFixNYC/gce-screener) | criba de elegibilidad para la protección **Good Cause Eviction** de NY | 1 | **2026-12-01** | `main` | **GPL-3.0** 35.149 B / `3972dc9744f6` |
| [`JustFixNYC/rent-history`](https://github.com/JustFixNYC/rent-history) | analizador de historial de renta | 0 | **2026-12-04** | `main` | **GPL-3.0** 35.149 B → constante |
| [`pedri77/mapa-vivienda-espana`](https://github.com/pedri77/mapa-vivienda-espana) | mapa interactivo de vivienda en España: **desahucios**, precios | 1 | **2026-12-05** | `main` | **MIT** 1.067 B / `bc8cfa6c07f7` |
| [`sofiiamatsyhin/nyc-eviction-risk`](https://github.com/sofiiamatsyhin/nyc-eviction-risk) | **predice qué edificios de NYC tendrán un desahucio** — creado 2026-12-05 | 0 | **2026-12-05** | `main` | **ninguna** ❌ (7 nombres probados, `README.md`=200) |
| [`rkasitz/eviction-scraper-app`](https://github.com/rkasitz/eviction-scraper-app) | app de escritorio para correr un raspador de desahucios — **creado y empujado HOY** | 0 | **2026-12-06** | `main` | **ninguna** ❌ (7 nombres probados, `README.md`=200) |

### 🔴 La lectura: **uno en producción para defender, dos nuevos esta semana para predecir — y los dos de predecir sin licencia**

Lo único desplegado y servido al público del lado del inquilino es **`tenantfirstaid`**, y es de un
solo estado de EE. UU. Lo que se creó en el plano **en las últimas 48 horas** son **un predictor de
riesgo de desahucio por edificio** y **un raspador de expedientes**, ambos **sin concesión**.
⇒ **El plano está construyendo la capacidad de anticipar el desahucio antes que la capacidad de
defenderlo, y lo nuevo nace sin licencia.** Esto repite con otro objeto la forma del pase 26 (once
servidores para mirar, uno para actuar) **y la agrava: aquí lo que se publica no es ni siquiera
observación neutra, es puntuación de riesgo sobre un inmueble habitado.**

### ★★★ Y el repo más permisivo del pase es el que un filtro automático habría tirado

`borghei/AI-Skills-German-Law` tiene **70★** y la API lo marca **`NOASSERTION`**. Los bytes dicen que
ofrece **Apache-2.0 O MIT, a elección del adoptante** —el régimen más permisivo que existe—, y lo
dice en un `LICENSE` de 446 B que **no es una licencia sino un selector** que apunta a
`LICENSE-APACHE` (10.731 B) y `LICENSE-MIT` (1.075 B), **ambos leídos hoy con 200**.
⇒ **Confirma `T136` del pase 26 con el especímen más fuerte hasta la fecha: `NOASSERTION` marca al
autor que hizo algo que la plantilla no contempla.** Ver `intel/trends.md` `T142`.

### ⚠️ El censo por token de este plano NO SIRVE, y conviene no repetir mi primer error

`eviction` devuelve **4.005 repos** y **11 de los 12 primeros por estrellas son desalojo de caché**
(`bluele/gcache` 2.727★, `stepchowfun/docuum` 719★, `snu-mllab/KVzip` 232★, `MayakaApps/Kache`
218★…). El repo de desahucio-vivienda **más estrellado del mundo**
(`ilya-galperin/SF-EvictionTracker`, **141★**, sin licencia, 🪦 2020) **sale en el puesto 7 de su
propio token.** Y hay **tres homónimos más**: `despejo` (pt) lo ocupa un clásico literario y un
doblaje de Shrek, `rent mediation` lo ocupa el **patrón de diseño Mediator**, y `tenant screening`
lo ocupa el **multi-tenant**. ⇒ **Censa `<token> + calificador jurídico` y atribuye todo no-cero.**
Ver `T140`.

## 🆕 2026-12-05 (pase 26) — el plano de la INSOLVENCIA TRANSFRONTERIZA: **la capa agéntica existe once veces para MIRAR y una sola vez para ACTUAR, y la que actúa se publicó hoy con 0 estrellas**

**Lo que se movió esta semana en el plano** (`pushed:>=2026-11-28`): `insolvency` **26 repos**,
`bankruptcy` **96**, `insolvenz` **4**, `recuperacao judicial` **2**. De todo ese movimiento, lo que
importa son estas filas, verificadas hoy una por una:

| Repo | Qué es | ★ | `pushed_at` | Rama | Licencia (bytes) |
|---|---|---|---|---|---|
| [`Ordinarylawyer/hasan-haitou`](https://github.com/Ordinarylawyer/hasan-haitou) | **registro de créditos (届出·認否·確定) + tablas de reparto + 按分弁済 art. 152** | **0** | **2026-12-05** | `main` | **MIT** 1.071 B → 1.020/`fe2a9817987f` |
| [`companieshouse/insolvency-data-api`](https://github.com/companieshouse/insolvency-data-api) | **segundo** repo de insolvencia de Companies House | 0 | 2026-12-04 | `main` | **MIT** 1.072 B → constante |
| [`US-Trustee-Program/Bankruptcy-Oversight-Support-Systems`](https://github.com/US-Trustee-Program/Bankruptcy-Oversight-Support-Systems) | sistema de supervisión concursal del **US Trustee** | 7 | **2026-12-05** | `main` | API `NOASSERTION` → bytes: **dominio público + CC0 1.0** |
| [`lorquaid/black-flag-alert-mcp`](https://github.com/lorquaid/black-flag-alert-mcp) | MCP de riesgo de crédito UK | 0 | 2026-12-04 | `main` | **MIT** 1.089 B, **sin línea de título** |
| [`prometiam/prometiam-risk-mcp`](https://github.com/prometiam/prometiam-risk-mcp) | MCP KYB 36 países | 0 | 2026-12-04 | `main` | **MIT** → constante |
| [`DataX-Oracles-MCP/datax-france-eu-mcp`](https://github.com/DataX-Oracles-MCP/datax-france-eu-mcp) | MCP registros FR/UE (BODACC) | 1 | 2026-12-01 | `main` | **MIT** → constante |
| [`smlfg/insolvenz-cli`](https://github.com/smlfg/insolvenz-cli) | CLI de `insolvenzbekanntmachungen.de` | 0 | 2026-12-01 | `main` | **MIT** → constante |
| [`GLICON/uk-sme-distress-ews`](https://github.com/GLICON/uk-sme-distress-ews) | alerta temprana de *distress* de pymes UK | 0 | 2026-12-04 | `main` | API `NOASSERTION` → bytes: **MIT + reserva OGL v3.0 de los datos** |
| [`abgutman/bankruptcy-tracker`](https://github.com/abgutman/bankruptcy-tracker) | monitor de Chapter 11 de Filadelfia **vía CourtListener** | 0 | **2026-12-05** | `main` | **ninguna** ❌ (10 nombres probados) |
| [`Ia-Combativa-Market-Place/recuperacao-judicial-os-marketplace`](https://github.com/Ia-Combativa-Market-Place/recuperacao-judicial-os-marketplace) | *marketplace* de plugin de recuperación judicial BR | 0 | 2026-12-02 | `main` | `NOASSERTION` |

### 🔴 La lectura: **once MCP para preguntar, uno para repartir**

`insolvency MCP` devuelve **21 repos y 11 se empujaron desde el 1-nov-2026**, casi todos **MIT**:
`sentinelle-creances-mcp` (FR), `datax-france-eu-mcp` (FR/UE), `mcp-uk-gazette` (UK),
`mcp-troostwijk` (subastas UE), `verif-entreprise-mcp` (FR), `black-flag-alert-mcp` (UK),
`prometiam-risk-mcp` (36 países), `getregdata`, `astranl-mcp` (NL), `cz-agents-mcp` (CZ, ya en esta
KB). **Los once responden la misma pregunta: ¿está insolvente esta empresa?** Ninguno responde la
pregunta de la parte. ⇒ **El mercado abierto de este plano se construyó entero del lado del que
cobra información, no del lado del que cobra dinero.**

### ⚠️ Y el movimiento alemán, que es una capa y no un repo

`insolvenzbekanntmachungen.de` —el tablón de anuncios del Estado alemán— tiene **10 repositorios que
lo raspan**, y el Estado no publica ninguno: `leander-ms/insolvenzbekanntmachungen` (**MIT**),
`BR137/Insolvenztool` (**MIT**), `ondics/n8n-nodes-insolvenzbekanntmachungen` (**MIT**),
`brsksr/german-insolvency-commercial-register-api` (**MIT**, 2026-11-03), `smlfg/insolvenz-cli`
(**MIT**, 2026-12-01), frente a `agapius/Insolvenzradar`, `savas-grossmann/insolvenz-scraper`,
`binarycraft007/insolvenzbekanntmachungen`, `tobi-ja/insolvency-Data-` y `SamoKarim-dev/Web-Scraper`
(**sin licencia los cinco**). ⇒ **5 MIT / 5 sin licencia, exactamente mitad y mitad, sobre una única
fuente estatal que no publica código. El Estado alemán externalizó el acceso a su propio tablón.**


## 🆕 2026-12-05 (pase 25) — el plano de la SUCESIÓN: **la capa agéntica existe DOS VECES con licencias opuestas, y la que parece abierta es «todos los derechos reservados»**

**Plano:** la sucesión —el título que traspasa el patrimonio del difunto: *grant of probate*,
certificado sucesorio europeo, posesión efectiva, 相続登記—. **Virgen medido con `-w` sobre 19.388
líneas** antes de abrir una sola consulta: `sucesión` 0, `testamento` 0, `inheritance` 0,
`causante` 0, `albacea` 0, `RUFADAA` 0, `herencia` 1. Los 11 aciertos de `estate` eran **«el estate»
en el sentido de parque de repos de una organización**, y los 31 de `custodia` eran **cadena de
custodia** del plano de la prueba. Los 7 de `probate` eran `hmcts/probate-back-office` encontrado
**de rebote** en el plano del tribunal (pase 14), nunca como plano.

### ★★★ La capa agéntica del plano: existe, y está DUPLICADA con licencias incompatibles

| Activo | Licencia | Forma | Veredicto |
|---|---|---|---|
| [`DerechoVirtual/formularios-herencias-y-donaciones`](https://github.com/DerechoVirtual/formularios-herencias-y-donaciones) (+3 hermanos) | **PROPIETARIA** | 25 `SKILL.md` + `assets/formulario.md`, 0 ficheros de fuente | ❌ **NO USAR** |
| [`ThomasMoreAI/legal-skills-open`](https://github.com/ThomasMoreAI/legal-skills-open) | **Apache-2.0** | 41.766 ficheros; 14 con `succession` en el nombre, 16 `testament`, 73 `estate`, 2 `probate` | ✅ **la alternativa permisiva** |

**El hallazgo:** los cuatro repos de `DerechoVirtual` (empujados **2026-12-04**, el día antes de este
pase) tienen la forma exacta de una biblioteca abierta de *skills* —repo público de GitHub, árbol
`skills/<nombre>/SKILL.md`, fichero `LICENSE` en la raíz— y cubren litigio sucesorio español real:
`peticion-herencia-civ-0473`, `reclamacion-legitima-derecho-civ-0483`,
`reduccion-cuota-hereditaria-civ-0478`, `nulidad-acta-notarial-civ-0480`,
`alimentos-dejados-legado-civ-2358`. **La API de GitHub las da como `NOASSERTION`. El fichero de 693
bytes, leído, dice literalmente «Todos los derechos reservados»** y prohíbe «copiar, modificar,
redistribuir, sublicenciar ni vender el plugin o sus skills, en todo o en parte, sin autorización
escrita», atado al servicio comercial *Jurisprudenciator*. **Es la SEGUNDA vez que esta KB lee un
`NOASSERTION` que resulta propietario de verdad (la primera fue el pase 17): confirma esa regla, no
la estrena.**

**Lo que sí se puede usar, y esta KB ya lo tenía sin saber que cubría el plano:**
`legal-skills-open` (Apache-2.0, ya citado en 7 sitios de `agents/top.md`) **tiene cobertura
sucesoria medida dentro del árbol**, y es la pieza que sustituye a la propietaria.

### ★★★ Capa MCP: tres servidores, los tres MIT, y el único de LATAM es el que el CNJ acaba de mover

| Repo | ★ | Licencia (raw → invariante) | Qué hace |
|---|---|---|---|
| [`nbandan/heirpros-mcp`](https://github.com/nbandan/heirpros-mcp) | 0 | MIT (1.065 B → **1.020 B / `fe2a9817987f`**) | estima horas de *heir search*; plugin de Claude (`.claude-plugin/marketplace.json`) |
| [`emmiudos/mcp-itcmd-custas`](https://github.com/emmiudos/mcp-itcmd-custas) | 0 | MIT (1.067 B → **1.020 B / `fe2a9817987f`**) | **ITCMD brasileño (impuesto sucesorio) y costas judiciales** |
| [`palunallc/mcp-server-estatetrace`](https://github.com/palunallc/mcp-server-estatetrace) | 0 | MIT (1.082 B → **1.020 B / `fe2a9817987f`**) | servidor MCP oficial de EstateTrace |

**`mcp-itcmd-custas` es el único activo de código de LATAM en todo el plano, y calcula exactamente
el impuesto que la Resolución CNJ 695/2026 (26-ago-2026) acaba de desacoplar de la escritura.**

### 🪦 Descartes de este pase, con la razón medida

- [`siftikaur12/settle`](https://github.com/siftikaur12/settle) — agente ejecutor de *probate* del
  Reino Unido, 81 ficheros, 38 de fuente. **SIN LICENCIA.** Su «`LICENSE` de 14 bytes» **es el cuerpo
  literal `404: Not Found`** (ver la trampa de instrumento en `intel/trends.md`).
- [`Head-inthe-Cloud/law_agent`](https://github.com/Head-inthe-Cloud/law_agent) — agente de *probate
  law* de un *hackathon*. **Inservible, y el modo de fallo es instructivo: la API de búsqueda lo da
  como existente y declara `default_branch=main`, pero `git ls-remote` devuelve CERO refs —el repo
  no tiene ni un commit (`size=0KB`, `pushed_at` 2025-11-15)—.** Una sonda que se fíe del
  `default_branch` de la API construye una URL `raw` que da 404 sin explicar por qué.
  **Regla: `default_branch` de la API no prueba que la rama exista; sólo `git ls-remote` lo prueba.**
- [`Brengsek27/gta6-meme-x-01-r5`](https://github.com/Brengsek27/gta6-meme-x-01-r5) —
  `NOASSERTION`, aparece en `agent+probate+ai` por llamarse «LAST WILL AND TESTAMENT of The Hype».
  Ruido de consulta, no activo.

## 🆕 2026-12-04 (pase 24) — el plano de la ACCIÓN COLECTIVA: **la capa agéntica existe, está TODA del lado del reclamante, y 13 de 21 repos no tienen licencia**

**El plano:** la reclamación agregada de daños — quién demanda en nombre de un grupo, qué artefacto
exige el tribunal y quién cobra. Frontera con el pase 19 (competencia) declarada y medida: aquel
cubrió la **detección**; este, la **reclamación**. Censo de solape anclado antes de buscar:
`class action` 0, `collective redress` 0, `representative action` 0, `litigation funding` 0,
`Rule 23` 0, `PACCAR` 0, `acciones colectivas` 0, `ação civil pública` 0. **Cero solape.**

**La cifra que decide todo:** del lado del **reclamante**, 14 agentes reales, **8 permisivos**, 3 con
push esta semana. Del lado del **administrador y del tribunal**, que es quien PROCESA el artefacto,
**CERO** — y el único repo administrador que existe en GitHub,
[`adamtracyattorney/claims-admin`](https://github.com/adamtracyattorney/claims-admin)
(«Class Action Claims Administration Software Beta»), **lleva muerto desde el 2015-08-09: once
años**. `settlement administrator claims processing` **0**, `claims administrator deduplication`
**0**, `litigation funding disclosure` **0**.

**Y eso CORRIGE la regla de `enterprise` 36 en vez de confirmarla.** Aquel pase concluyó que «el
artefacto obligatorio recluta a la parte que debe PROCESARLO» (los 10 repos Apache-2.0 de HMRC para
ingerir la GIR). Aquí el artefacto es igual de obligatorio y el procesador no publica nada.
**Formulación corregida: EL ARTEFACTO RECLUTA AL PROCESADOR SOLO SI EL PROCESADOR RINDE CUENTAS EN
PÚBLICO.** No es presentador contra procesador: es **público contra privado**. Un administrador de
*settlements* es un proveedor privado al que se le paga por tramitar, y su tramitación *es* su
ventaja competitiva.

**Agentes nuevos verificados este pase** (licencia leída por bytes, 10 nombres de fichero probados,
URL re-resuelta con `ls-remote`): [`yingying-chu/class-action-finder`](https://github.com/yingying-chu/class-action-finder)
(**MIT**, 1.069 B `bf084db9fe81`, 5★ — el activo permisivo más maduro del plano, *skill* para
Claude/Codex/ChatGPT que rastrea el correo del usuario),
[`TheWiderLensInitiative/claimscout`](https://github.com/TheWiderLensInitiative/claimscout)
(**Apache-2.0** 11.358 B `cfc7749b96f6` + **NOTICE** 1.685 B),
[`MoreSalamander/free-money-hunter`](https://github.com/MoreSalamander/free-money-hunter)
(**Apache-2.0** 10.759 B `665fc521add2`),
[`atlassynapseai/CLAIMR`](https://github.com/atlassynapseai/CLAIMR) (**MIT** 1.073 B),
[`adityashashidhar55-cpu/unclaimed`](https://github.com/adityashashidhar55-cpu/unclaimed)
(**MIT** 1.079 B, push **el día del pase**),
[`usv240/virasat`](https://github.com/usv240/virasat) (**MIT** 1.065 B, India),
[`sno2/claimdb`](https://github.com/sno2/claimdb) (**The Unlicense** 1.211 B — dominio público, 🪦
dormido desde 2023-09-24),
[`zapajono-rgb/settlecare`](https://github.com/zapajono-rgb/settlecare) (**sin licencia**, el único
anclado en **Australia**) y
[`deepank01/Class-Action-notice-reader-corporate-action-`](https://github.com/deepank01/Class-Action-notice-reader-corporate-action-)
(**sin licencia** — el único que ataca el AVISO, el artefacto obligatorio, y no se puede
redistribuir).

**⚠️ EL CENSO INGENUO DE ESTE PLANO HABRÍA DADO COBERTURA MASIVA ESTANDO EN CERO, y es el peor caso
que ha medido la flota.** `cy pres` —la doctrina que decide a dónde va el dinero que nadie
reclama— devuelve **920 repos y NINGUNO es sobre la doctrina**: son `cyber*`, **Cypress**, `cygwin`,
`cypher`, porque el tokenizador trata `cy` como prefijo. `class certification` —**la puerta procesal
del plano**— devuelve **1.229** y son **certificados SSL** (`spatie/ssl-certificate`, 743★), PKI de
Dogtag (517★) y HackerRank. `damages based agreement` → 28, todas volcados del ToS de Google
Analytics. Y el hit más estrellado de `class action settlement` (**98★**) es **el guion de *Bee
Movie***. **Cuarto homónimo consecutivo de la flota y el primero que tumba los DOS términos
centrales del plano a la vez**, porque están hechos con las palabras más sobrecargadas que existen
en programación: `class`, `action`, `certification`, `claim`, `fund`.

**La cifra de licencias que decide la venta:** de **21** repos del plano barridos con el matcher
completo (`LICENSE`/`.md`/`.txt`, `LICENCE`, `LICENSE-MIT`, `COPYING`, `UNLICENSE`, `NOTICE`/`.txt`/`.md`),
**13 NO TIENEN NINGÚN FICHERO DE LICENCIA**. Lo utilizable son **8 permisivos**: 4 MIT
(banda medida **1.065–1.079 B**), 3 Apache-2.0 y 1 Unlicense. **Y mi detector de título falló con el
Unlicense**, que no contiene la palabra «License» en su cuerpo: su nombre está **en el nombre del
fichero**. Se resolvió **leyendo el fichero** — cuarto pase consecutivo en que el hallazgo de
licencia sale de los bytes y no del detector.

---

## 🆕 2026-12-04 (pase 23) — el plano de la EJECUCIÓN: **la capa agéntica del plano NO EXISTE, y el agente legal más estrellado que se encuentra no tiene licencia**

**Lo que se movió este pase, y es sobre todo una ausencia medida.** No hay ni un agente que toque el
título ejecutivo: `enforcement of judgments` devuelve **19** repos y **~11 son guardarraíles de
agentes de IA** («*enforces rules*», «*judgment layer*», «*judgment engine*»), `European Account
Preservation Order` **0**, y `zwangsvollstreckung` —el término alemán inequívoco de todo el plano—
**0 repositorios en todo GitHub**. Lo que sí se movió está en el eslabón adyacente: **diez
herramientas vivas de descubrimiento de activos sobre volcados de subastas judiciales**, en cinco
países, de las que **sólo tres son MIT y seis no tienen ningún fichero de licencia**. Las dos más
frescas del plano son latinoamericanas y tienen *push* de esta semana:
`josebarnetche/auction-scraper` (MIT, Argentina, **2026-12-03**) y `lombana-camilo/judicial-auction`
(MIT, Colombia, **2026-12-01**).

**El defecto de licencia del pase, que es nuevo para esta KB (nº 14) y el más grave:** el **MIT de
aguas abajo más amplio que el grant de aguas arriba**. `Vaquill-AI/courtlistener-mcp` declara **MIT**
(1.237 B `ccecbe46f73c`) y su propio fichero de licencia, **con una honradez que es justamente lo que
lo delata**, nombra el *upstream*: `Travis-Prall/court-listener-mcp`. Ese *upstream* está **vivo**
(14★, push 2026-11-26), GitHub lo etiqueta **`NOASSERTION`**, y su `LICENSE.md` son **4.565 B** cuya
primera línea dice **`# PolyForm Noncommercial License 1.0.0`**. **Un derivado redistribuido bajo MIT
es más amplio que lo que PolyForm NC concede ⇒ NO USAR.** Sustitutos limpios verificados el mismo día:
`blakeox/courtlistener-mcp` (**MIT** 1.069 B) y `cyanheads/courtlistener-mcp-server` (**Apache-2.0**
11.317 B).

**La segunda cifra que decide una propuesta:** `zubair-trabzada/ai-legal-claude` tiene **1.877★** —
es lo primero que encuentra un cliente que busque «AI legal assistant» — y **NO TIENE NINGÚN FICHERO
DE LICENCIA** (seis nombres probados). En la cabeza de esta categoría **la señal social y la
utilizabilidad apuntan en direcciones opuestas**.

**Y una corrección a una fuente secundaria, medida por bytes:** un *write-up* de oct-2026 daba
`open-legal-products/mike` (**4.552★**, push 2026-12-03) por **AGPL-3.0**. **Es MIT**: 1.082 B
`f938640f1f70`. No es cosmético — AGPL lo habría excluido de todo entregable propietario, y MIT lo
convierte en el mejor punto de partida permisivo del vertical. **Tercer pase consecutivo en que un
*roundup* de proveedor se equivoca en la licencia del activo principal.**

**Agentes nuevos verificados este pase** (los 10 del plano están en `agents/top.md` con licencia leída
por bytes): capa legal general — `evolsb/claude-legal-skill` (MIT, 527★),
`zh-xx/legal-assistant-skills` (**Apache-2.0 canónico `c71d239df917`**, 183★),
`akunikkola/claude-for-legal-finland` (MIT, 121★, derecho finlandés),
`betobetico/claude-para-abogados` (Apache-2.0, 50★, derecho español),
`fayerman-source/deslop` (MIT, 31★), `code-lawyer/Legal-Agent-Skills` (MIT, 7★),
`bidaul/professional-legal-prompts` (MIT, derecho japonés),
`lawve-ai/awesome-legal-skills` (**CC0-1.0**, 992★ — es contenido, no código).

**Banda MIT medida este pase sobre 9 muestras: 1.067–1.089 B.** Más un outlier explicado en 1.237 B
(dos titulares). **Tres ficheros Apache-2.0 con tres tamaños distintos —11.357 / 11.358 / 11.317 B— y
CERO diferencia en el grant**: canónico, canónico + línea en blanco inicial, y placeholder relleno sin
salto final. **El tamaño no discrimina nada: hash o nada.**

---
*Append-only. Último pase: 2026-12-04.*

## 🆕 2026-12-02 (pase 22) — el plano de la PRUEBA: **la capa agéntica existe, y una de las licencias que envuelve la DEFINE como obra derivada**

**Lo que se movió este pase.** El eslabón agéntico de la prueba digital es de 2026 entero y se parte en
dos mitades que no se hablan:

1. **Agentes que CONDUCEN herramientas forenses.** `calebevans/mulder` (**Apache-2.0**, 11.357 B
   `c71d239df917`) expone **35+ herramientas forenses como 140+ operaciones MCP tipadas** —Volatility 3,
   Sleuthkit, Plaso, Hayabusa, YARA— y da al agente la noción de *caso*. `androsh7/mcp_dfir` hace lo
   mismo en contenedor Docker aislado por stdio y **no tiene fichero de licencia** (8 nombres × 3 ramas).
2. **Agentes que PRODUCEN el documento que el tribunal acepta.** Los tres existen, los tres son indios
   y los tres apuntan al **§63(4) de la BSA**: `P-Prajwal1973/Section63_Plus` (**MIT**, 1.066 B
   `a5f588e8a3ed`), `evinbrijesh/Attesta` (**sin licencia**) y `novadibyne/section63bsa` (**sin licencia**).

**El patrón de diseño que comparten, y es jurídicamente relevante:** herramientas **tipadas y de
sólo-lectura en vez de un shell**. Varias entradas declaran explícitamente no exponer operaciones de
escritura, borrado ni ejecución de shell — es decir, **la superficie MCP se usa como garantía
arquitectónica de cadena de custodia**. Esa es la idea reutilizable del pase, y no requiere ninguna de
las licencias problemáticas.

**La licencia que cambia el diseño (T111).** La **Volatility Software License 1.0** (3.910 B
`6e905a859f6d`) define *Additions* incluyendo «*any software designed to execute the software and parse
its results, such as a wrapper written for the software*», y excluye sólo el shell genérico. **El
envoltorio MCP de volatility ES una Addition** y debe publicarse en fuente. Mulder, publicado en
Apache-2.0, cumple de hecho; **un fork privado de Mulder para un cliente, no**. Primera vez en esta KB
que un grant alcanza al orquestador en vez de a la obra derivada.

**Inversión regional (reconfirmación del pase 21, no hallazgo nuevo):** hay tres agentes abiertos para
el formulario indio y **cero** para la FRE 902(14) estadounidense, que cumple la misma función. La
oferta abierta sigue al **formato publicado**, no al tamaño del mercado.

**Lo que NO entra:** `manojmallick/find-evil` (descrito por una fuente con «metadata Apache 2.0, junio
2026») **no resuelve** con `git ls-remote`. Las entradas de hackathon DFIR de 2026 son efímeras y esta
KB no registra repos que no resuelven. Tampoco entran las cifras de estrellas de los *roundups*: el
canal `gh api` está denegado para repos externos y se marca **`n/v`** antes que inventar precisión.

## 🆕 2026-12-01 (pase 21) — el plano de la presentación: **toda la capa agéntica del lado de la escritura se ha movido en las últimas 48 horas, y la publica el Estado**

Segundo pase del 2026-12-01 (las **veintiuna** secciones datadas anteriores quedan íntegras debajo).
Plano: **el escrito que ENTRA en el tribunal**, frente al expediente que se lee.

**Lo nuevo de esta semana, y es un grupo con firma institucional:**

- **[digitalservicebund/a2j-xjustiz-bridge](https://github.com/digitalservicebund/a2j-xjustiz-bridge)**
  — MIT (1.071 B `284e1e700c13`), 4★, **push 2026-11-30**. Lo firma el **DigitalService del Estado
  federal alemán**. Compone mensajes **XJustiz garantizados válidos**: es el único repo ubicado que
  construye el mensaje de entrada en vez de leer el expediente ya formado.
- **[it-at-m/eNoVa-Editor](https://github.com/it-at-m/eNoVa-Editor)** — MIT (1.061 B `2c14f416cef8`),
  14★ / 5 forks / 27 *issues*, **push 2026-12-01 (hoy)**. Lo firma **it@M, la informática del
  Ayuntamiento de Múnich**.
- **[hellboy84/hanreikensaku-mcp](https://github.com/hellboy84/hanreikensaku-mcp)** — MIT (1.068 B
  `c92312b63cf8`), 0★, push 2026-11-27. MCP sobre el buscador **oficial de jurisprudencia japonés**.
- **[iamshouvikmitra/bharat-courts](https://github.com/iamshouvikmitra/bharat-courts)** — MIT
  (1.083 B `987f39bb7780`), 32★ / 14, push 2026-11-28.
- **[legalize-kr/precedent-kr](https://github.com/legalize-kr/precedent-kr)** — 139★ / 37, **push
  2026-12-01 (hoy)**; grant partido por capa (sentencias = obra pública coreana, estructura = MIT).
- **[Nakoem/fayan-contract-review](https://github.com/Nakoem/fayan-contract-review)** — MIT, 5★,
  push 2026-11-26. Supervisor sobre 5 agentes, LangGraph, en chino.

> 🟢 **Dos administraciones públicas (una federal, una municipal) publicando MIT sobre el mismo
> formato judicial, con pushes separados por 24 horas.** Es el patrón institucional más limpio que
> esta KB ha registrado en la capa agéntica: no es un voluntario suelto ni un proveedor acreditado.

> 🔬 **Y el contraste de la semana, medido dentro de UN SOLO país.** Buscado en GitHub: el **formato**
> (`xjustiz`) devuelve **6 repos, 3 MIT, 2 con push en 48 h**; las **pasarelas** del mismo deber
> alemán devuelven casi nada — `EGVP OSCI justiz` **0 resultados**, y
> `besonderes elektronisches Anwaltspostfach` **1 solo repo**: `Klotzkette/bea-dark-mode` (2★, **sin
> licencia**), *un tema oscuro de CSS para la interfaz del buzón*. **Mismo país, mismo deber, dos
> artefactos: el formato tiene ecosistema y la pasarela tiene una hoja de estilo.**

---

## 🆕 2026-12-01 (pase 20) — el plano de la autorización de trabajo: **la capa agéntica es TODA de noviembre, y la mitad no tiene licencia**

Primer pase del 2026-12-01 (las **veinte** secciones datadas anteriores quedan íntegras debajo — 18 con marca `## 🆕` más las dos de estilo antiguo, `pase 1` y `2026-11-04`). Plano:
**autorización de trabajo transfronteriza / movilidad global** — el lado del **empleador**, no el del
tribunal (ese es el pase 14 y está cubierto).

**El hallazgo de frescura:** de los 12 agentes/MCP ubicados en el plano, **9 se pusquearon en
noviembre de 2026** y el más antiguo con licencia válida es de junio de 2026. No hay capa agéntica
*heredada* aquí: se está construyendo este trimestre. Y de los 14 candidatos examinados,
**10 tienen concesión leída por bytes y 4 no son entregables** — una tasa de descarte del 29 %.

| Agente / MCP | Licencia (byte-read) | Región | ★ | push |
|---|---|---|---|---|
| [`RosenAdvertising/docketwise-mcp`](https://github.com/RosenAdvertising/docketwise-mcp) | MIT (1.073 B) | North America | 0 | **2026-11-27** |
| [`CSC392-CSC492-Building-AI-ML-systems/mcp-canada-server`](https://github.com/CSC392-CSC492-Building-AI-ML-systems/mcp-canada-server) | MIT (1.066 B) | North America | 0 | **2026-11-26** |
| [`passim-ai/passim-antigravity-plugin`](https://github.com/passim-ai/passim-antigravity-plugin) | MIT (1.065 B) | North America | 0 | **2026-11-19** |
| [`AshwinSanthanakrishnan/immigration-intake-Form-Agent`](https://github.com/AshwinSanthanakrishnan/immigration-intake-Form-Agent) | Apache-2.0 (11.302 B) | Global | 0 | **2026-11-07** |
| [`protomated/claude-immigration-filing-drafter`](https://github.com/protomated/claude-immigration-filing-drafter) | MIT (1.066 B) | North America | 2 | **2026-11-01** |
| [`eladkishon/schengen-calculator`](https://github.com/eladkishon/schengen-calculator) | MIT (1.067 B) | EMEA | 0 | **2026-11-10** |
| [`gabrielmahia/diaspora-mcp`](https://github.com/gabrielmahia/diaspora-mcp) | MIT (1.086 B) | EMEA | 0 | **2026-11-10** |
| [`ujjwalredd/H1B-Sponsor-MCP`](https://github.com/ujjwalredd/H1B-Sponsor-MCP) | MIT (1.084 B) | North America | 2 | 2026-06-20 |

**Ocho filas: las de noviembre de 2026 más el MCP de USCIS de junio** (se incluye por ser el único
MCP del plano con estrellas y concesión válida). Las dos restantes del pase (`openomi`,
`Global-Mobility-Application-Analyzer`) están en `agents/top.md` con su fila completa.

> 🪤 **Trampa de diseño de consulta, nueva y barata de pagar dos veces.** `right to work check` →
> **218 resultados y CERO del plano**: GitHub casa las tres palabras comunes por separado y devuelve
> el SDK de un equipo de robótica, guiones de *Bee Movie* y volcados de `W3C Strategic Highlights`.
> `posted worker directive` → **1 resultado, y es basura** (`LALM_LOAD-GRoK-ASSET-LM777`).
> No es trampa de subcadena (`\b` no la filtra) ni de metáfora como la de automotive: es que
> **una consulta de tres palabras frecuentes no tiene poder discriminante en el índice de GitHub**.
> Las consultas que SÍ pagaron fueron las de **nombre propio del trámite**: `LCA disclosure OFLC`,
> `USCIS case status`, `immigration MCP server`.

## 🆕 2026-11-30 (pase 19) — el plano de la competencia: **la capa agéntica no vende, ATACA — y el único arnés con licencia está dormido desde julio de 2025**

Segundo pase del 2026-11-30 (las veintiuna secciones anteriores quedan íntegras debajo). Plano:
**derecho de la competencia** (cártel · colusión algorítmica · cribado de licitaciones · control de
concentraciones). Elegido por grep de control ANTES de buscar: **34 términos en cero** sobre 14.669
líneas (`antitrust` 0, `cartel` 0, `bid rigging` 0, `collusion` 0, `colusión` 0, `merger` 0,
`price fixing` 0, `leniency` 0, `clemencia` 0, `dawn raid` 0, `market definition` 0, `DMA` 0,
`Digital Markets Act` 0, `FTC` 0, `CMA` 0, `CADE` 0, `COFECE` 0, `SAMR` 0, `JFTC` 0, `KFTC` 0,
`HSR` 0, `Hart-Scott` 0, `RealPage` 0, `algorithmic pricing` 0, `monopol` 0, `abuse of dominance` 0,
`licitación` 0, `contratación pública` 0, `procurement` 0, `concentración` 0, `Bundeskartellamt` 0…).

🔴 **Los tres no-ceros se inspeccionaron uno por uno y NINGUNO es este plano** — la regla de esta KB
(«inspeccionar las coincidencias, nunca el contador») evitó declarar cubierto lo que estaba vacío:
`screening` 10 = **cribado de sanciones** (plano AML, ya held); `DOJ` 6 = el *AI Litigation Task
Force* y la preempción federal de IA; `competencia` 3 = **rivalidad comercial y competencia
procesal**, nunca derecho de la competencia. Tres homónimos limpios, cero subcadenas.

### La forma de la capa es nueva en toda la flota: **el agente aquí es el ACUSADO, no el producto**

En los dieciocho pases anteriores de esta KB la IA era la **herramienta** con la que se hace el
trabajo jurídico. En este plano la IA es la **conducta**: lo que se investiga es si dos agentes de
fijación de precios se coordinaron. Por eso la capa agéntica medida **no contiene un solo producto**
—ni un copiloto, ni un asistente de dictamen, ni un servidor MCP— sino **bancos de pruebas,
replicaciones y auditorías**. Es la primera capa agéntica de esta KB que se vende como *evidencia*,
no como *productividad*.

| Repo | Licencia (bytes leídos) | ★ | Último push | Qué es |
|---|---|---|---|---|
| [luciasauer/algorithmic_pricing_llms](https://github.com/luciasauer/algorithmic_pricing_llms) | MIT (1.099 B) | 8 | 2025-07-09 | **EL ARNÉS UPSTREAM**: simulación multi-agente LLM de oligopolio. Peist, Romero & Sauer. 5 forks. **DORMIDO ~17 meses** |
| [CGosK/evaluation-before-regulation](https://github.com/CGosK/evaluation-before-regulation) | MIT (1.187 B, **dos titulares apilados**) | 0 | 2026-11-10 | Cómo llegan a coludir los agentes y qué lo detiene. Juez LLM sobre las notas del agente. Sprint Apart oct-2026 |
| [kauelopes/algorithmic-collusion-without-deterrence](https://github.com/kauelopes/algorithmic-collusion-without-deterrence) | MIT (1.099 B) | 0 | 2026-10-13 | Replica Calvano et al. (AER 2020) en duopolio Bertrand-logit + **tests de auditoría**: re-emparejado con política congelada y comprobación de mejor respuesta (ICAIF '26) |
| [wguo7/llm-cartel-monitoring](https://github.com/wguo7/llm-cartel-monitoring) | MIT (1.068 B) | 0 | 2026-10-29 | «Cárteles LLM entrenados engañan a jueces LLM combinados **pero no a los cribados de precios ocultos**». Logs de episodios y predicciones selladas |
| [RahulPulidindi/BERTrand](https://github.com/RahulPulidindi/BERTrand) | MIT (1.072 B) | 0 | 2026-11-08 | Colusión tácita en juego de precios repetido: **qué la causa y qué tests la cazan** |
| [Thesimpleex/mergerlab](https://github.com/Thesimpleex/mergerlab) | MIT (1.074 B) | 0 | 2026-10-29 | Simulación **calibrada** de fusiones: efectos sobre precios, sinergias requeridas y cribados de las guidelines a partir de cuotas, precios y márgenes |
| [sanjay5422/AIKOSH-TENDER-CARTEL-PROJECT](https://github.com/sanjay5422/AIKOSH-TENDER-CARTEL-PROJECT) | MIT (1.067 B) | 1 | 2026-01-23 | **APAC**: normaliza licitaciones de GeM, CPPP y Railways (India) y busca rotación de ganador y similitud de precios |

### 🔴 T116 — **UNA LICENCIA PERMISIVA NO SE PROPAGA AGUAS ABAJO, Y ESTE PLANO LO MIDE 6 DE 9**

Es el defecto de licencia más consecuente del pase y **no es ninguna de las 17 formas que esta KB ya
tenía catalogadas**. No es «publicar ≠ licenciar» (T36), ni «el fork es más restrictivo que el
upstream» (energy T98), ni un `NOASSERTION` mal resuelto: es **un upstream MIT cuyos derivados
NO CONCEDEN NADA**.

- **Upstream**: `luciasauer/algorithmic_pricing_llms`, **MIT 1.099 B**, 8★, 5 forks.
- **Derivados medidos**: 9. **Con licencia: 3** (CGosK MIT 1.187 B, y por linaje declarado kauelopes
  y BERTrand). **SIN FICHERO DE LICENCIA: 6** — `mattriemer/LLMCartel` (**4★**),
  `M-e-e-n-a/llm-pricing-agents-collusion`, `PranavKasetty/llm-pricing-agents-collusion-offer-tests`,
  `leobgdn/apart-collusion-research-sprint` (2★), `stzle/algo-collusion-lab`,
  `OliverMoreland/GroupCollusion`. Sondeados en `main`/`master`/`develop` × 9 nombres de fichero.

**Consecuencia práctica, y es una decisión, no una observación:** si el derivado contiene código del
arnés MIT, la ausencia de aviso es incompatible con la propia MIT, que exige retener la nota. Así que
**no se importa ningún derivado del sprint: se vuelve al upstream dormido y se re-implementan los
tests**. El coste de eso va en la propuesta como partida, no como supuesto.

**El único derivado que lo hace bien es además el hallazgo de banda del pase:** `CGosK` sirve
**1.187 B** con **DOS líneas de copyright apiladas** —`Copyright (c) 2025 Moritz Peist, Julian
Romero & Lucia Sauer` **+** `Copyright (c) 2026 Chris Graham (additions made…)`—. La banda MIT
histórica de esta KB era **1.048–1.183 B** (T43, suelo corregido en el pase 18). **1.187 B la
supera, y la causa está MEDIDA, no inferida: el exceso es la atribución del derivado.** Techo de
banda MIT revisado a **1.187 B**, y por primera vez con mecanismo: *el techo lo fija el número de
titulares, no el texto de la concesión*. Encaja con energy T95 (una segunda línea de copyright
rompía el detector) desde el lado positivo: aquí la segunda línea **no** rompió la detección.

### 📏 La capa, medida entera: **19 repos, 7 permisivos, techo 8★**

7 MIT / **12 sin fichero de licencia alguno**. Techo absoluto de la capa: **8★**, y lo empatan un
MIT (el arnés upstream) y un sin-licencia (`smojha/collusive-llm-agents`, 8★, último push
2024-10-02). **Ningún artefacto de este plano pasa de 8 estrellas.** Para contraste dentro del mismo
pase: la capa de *estimación* econométrica llega a **297★** (`pyblp`) y la de *fontanería* de datos a
**23★** institucionales. La señal social cae monótonamente a medida que uno se acerca al juicio
jurídico, y la higiene de licencia cae con ella.

### 🗓️ Hay curva, y tiene una fecha y un nombre

No es ruido de fondo: **9 de los 19 repos se empujaron entre el 13-oct y el 19-nov de 2026**, y al
menos **5 declaran el mismo origen**: el *AI Collusion Research Sprint* de **Apart Research,
octubre de 2026**. Un sub-plano entero nacido de **un evento datado en un mes**. Es la segunda vez
que esta KB ve una capa organizarse por un eje que no es la función (en el pase 18 era *una
jurisdicción por servidor*; aquí es *un sprint*), y la consecuencia operativa es la misma: **la
unidad de curaduría no es el repo, es la cohorte** — y una cohorte de sprint hereda su licencia, su
calidad y su abandono en bloque.

**Falsador pre-registrado:** un agente de competencia **permisivo, mantenido y >50★** que sirva a un
*comprador* (autoridad, licitador, compliance) y no a un *investigador* → la capa estaría
convirtiéndose en producto. Hoy el techo de la capa entera es 8★ y ninguno tiene comprador.

## 🆕 2026-11-30 (pase 18) — el plano fiscal: **trece servidores MCP vivos, uno por país, y ninguno habla con un proveedor fiscal**

Primer pase del 2026-11-30 (las veinte secciones anteriores quedan íntegras debajo). Plano: **la
obligación fiscal** — factura electrónica, determinación, precios de transferencia, Pillar Two.
Virgen por grep de control: `Peppol` 0, `e-invoic` 0, `VAT` 0, `transfer pricing` 0, y **`ViDA` 0
tras cazar que los 17 recuentos eran la palabra española «vida»**.

### Lo que apareció esta semana, con fecha

| Repo | Licencia | ★ | Push | Jurisdicción | Nota |
|---|---|---|---|---|---|
| [DeHor-Labs/mcp-fiscal-brasil](https://github.com/DeHor-Labs/mcp-fiscal-brasil) | MIT (1.070 B) | 444 | 2026-11-15 | Brasil | Nombra **«Reforma 2026»**: sigue el cambio de esquema del 3-ago-2026 |
| [openaccountants/openaccountants](https://github.com/openaccountants/openaccountants) | **AGPL-3.0** | 520 | 2026-11-29 | Global | 2.000+ skills, 190+ jurisdicciones, cifras citadas. **Copyleft de red** |
| [UpstageAI/korean-tax-calc-mcp](https://github.com/UpstageAI/korean-tax-calc-mcp) | MIT (1.064 B) | 102 | 2026-11-27 | Corea | De un **laboratorio de IA**, no de un proveedor fiscal |
| [kentaroajisaka/tax-law-mcp](https://github.com/kentaroajisaka/tax-law-mcp) | MIT (1.093 B) | 98 | 2026-11-25 | Japón | e-Gov + circulares 通達 de la NTA |
| [norman-finance/norman-mcp-server](https://github.com/norman-finance/norman-mcp-server) | MIT (1.071 B) | 66 | 2026-11-29 | Alemania | Respaldado por empresa |
| [stacking-hq/ksef2](https://github.com/stacking-hq/ksef2) | MIT (1.065 B) | 85 | 2026-11-26 | Polonia | SDK de **KSeF 2.0**, el mandato que entra este año |
| [dithiothreitol/jdg-ksiegowy](https://github.com/dithiothreitol/jdg-ksiegowy) | MIT | 15 | 2026-11-23 | Polonia | Asistente contable KSeF 2.0 / JPK_V7M |
| [cmendezs/mcp-einvoicing-ae](https://github.com/cmendezs/mcp-einvoicing-ae) | Apache-2.0 (11.338 B) | 3 | 2026-11-22 | EAU | PINT AE / Peppol |
| [cmendezs/mcp-invoicenow-sg](https://github.com/cmendezs/mcp-invoicenow-sg) | Apache-2.0 | 0 | 2026-11-22 | Singapur | PINT SG. **Mismo autor que el de EAU** |
| [eduaragon27/aion-facturacion-plugin](https://github.com/eduaragon27/aion-facturacion-plugin) | MIT | 0 | 2026-11-28 | Perú | **Plugin de Claude** para comprobantes SUNAT. Hace dos días |

### La forma de la curva, y esta vez **sí hay curva** (contraste con el pase 16)

El pase 16 midió el plano penal y escribió que no había forma de curva: *21 repos en dos meses,
techo de 3★, ruido de fondo constante*. **Aquí es lo contrario y conviene decirlo con la misma
precisión:** diez artefactos con push de los últimos quince días, **techo 520★**, mediana ~60★,
**diez de trece en MIT o Apache**, y una regularidad que no es ruido: **un servidor por
jurisdicción, escrito por alguien de esa jurisdicción.** No es una capa formándose alrededor de un
producto; es una capa formándose alrededor de **trece APIs estatales distintas**.

**Y el detalle que más dice de la dirección:** `cmendezs` publicó en el mismo día servidores MCP
para Emiratos y para Singapur —**dos jurisdicciones con puerta de intermediario acreditado y por
tanto sin capa de librerías**— a 3★ y 0★. Donde no hay librería que envolver, **la capa agéntica
está intentando entrar directamente**. Si eso cuaja, es el primer sitio del plano donde un agente
sustituye a una capa que nunca existió, en lugar de envolver una que sí.

---

## 🆕 2026-11-29 (pase 17) — operaciones de privacidad: **seis servidores MCP, cuatro estrellas en total**, y la plataforma que los haría útiles está archivada

Segundo pase del 2026-11-29 (las diecinueve secciones anteriores quedan íntegras debajo). Plano:
**operaciones de privacidad y derechos del titular** (DSAR → verificación de identidad → inventario y
RoPA → cumplimiento del derecho → conservación y borrado → EIPD). Elegido por grep de control sobre
12.991 líneas con 14 términos en cero.

**La medición.** Cuatro consultas (`privacy compliance MCP server GDPR DSAR`, `DSAR automation
github`, `consent manager open source`, `DPIA automation`) devolvieron **seis** servidores MCP de
privacidad. Tabla completa en `agents/top.md`. El resumen:

- **Techo: 2 estrellas.** Suma de las seis: **4**.
- **Dos sin fichero de licencia**, y uno de esos dos (`zavora-ai/mcp-compliance`, 27 herramientas
  sobre 7 marcos regulatorios) es **el de mayor alcance declarado** del grupo.
- El más completo funcionalmente para este plano —`CSOAI-ORG/gdpr-compliance-ai-mcp`, que cubre EIPD,
  art. 30, auditoría del art. 22 y flujo de solicitudes— tiene **1 estrella**.
- Uno es **de solo lectura por diseño** (`doubleaigents-dsar-mcp` devuelve un `mailto` y no almacena):
  honesto en su README, pero significa que **no gestiona la solicitud**.

**Comparación con el pase 16, porque la forma es idéntica y ya van dos:** en el plano de la libertad,
21 repos creados en dos meses con techo de 3★ y «sin forma de curva». Aquí, seis servidores con techo
de 2★. **Dos planos consecutivos de esta KB en los que la capa agéntica está completa en forma
funcional y vacía en adopción.** La diferencia con el plano de contratación de enterprise —donde 5
prototipos en 14 días *sí* mostraban una capa formándose— es que allí la curva existía y aquí no.

**El agravante propio de este plano, y es lo que lo hace distinto de los dos anteriores:** en el plano
de la libertad la capa agéntica estaba vacía *pero la capa de plataforma existía* (docassemble,
Recidiviz, CourtListener, todos vivos). Aquí **ambas están vacías a la vez**: el agente mide 4★ y la
plataforma que orquestaba DSAR —`ethyca/fides`, Apache-2.0, 484★— **está archivada desde el
2026-08-28**, sustituida por SDK con **EULA propietaria** empujados hace cuatro días. Es el primer
plano de esta KB donde **el open source retrocedió durante el año en curso** en lugar de simplemente
no haber llegado.

**Predicción falsable para el próximo pase de legal (N-privacidad-1):** la capa agéntica de
operaciones de privacidad seguirá por debajo de 25★ acumuladas y sin ningún proyecto con licencia
permisiva por encima de 10★. Si en el próximo pase aparece un servidor MCP de privacidad permisivo
con tracción real, esta lectura estaba equivocada y hay que reescribirla.

**Nota de inventario:** el sustrato agéntico realmente adoptable de este plano ya estaba en la KB y no
se duplica — `data-privacy-stack/presidio` (MIT, **12.109★**, push 2026-11-28) y Databunker. Lo que
este pase añade es la constatación de que **entre el detector y el custodio no hay nadie**, y ese
hueco es la oferta.

## 🆕 2026-11-29 (pase 16) — el plano de la **libertad**: **este plano no tiene capa trending**, y la consulta lo demostró al devolver un estudio de videojuegos

Primer pase del 2026-11-29 (las quince secciones anteriores quedan íntegras debajo). Plano virgen
confirmado antes de buscar: **39 de 40 términos penales en cero** sobre 12.341 líneas
(`pretrial`, `recidivism`, `expungement`, `COMPAS`, `predictive policing`, `bodycam`, `habeas`,
`defensoría`, `fiscalía`…).

### 🔴 El resultado negativo que es el hallazgo: **nada se está formando aquí**

El pase de *enterprise* midió **cinco prototipos de auditoría creados en 14 días** y concluyó que
«la capa se está formando AHORA». **Aquí la misma medición da lo contrario.** Repos creados
después del 2026-09-29 en el plano:

| Consulta | Resultados | Estrellas del mejor | Con licencia |
|----------|------------|---------------------|--------------|
| `expungement created:>2026-09-29` | 5 | **1** | 3 de 5 |
| `criminal justice AI created:>2026-09-29` | 6 | **1** | 1 de 6 (y es `NOASSERTION`) |
| `police accountability created:>2026-09-29` | 4 | **1** | 1 de 4 |
| `record clearance created:>2026-08-01` | 6 | **3** | 3 de 6 |

**21 repos nuevos en dos meses, techo de 3 estrellas, mayoría sin licencia.** Ninguno adoptable y
—a diferencia del plano de contratación— **no hay forma de curva**: no es una capa emergente, es
ruido de fondo constante. **Escribirlo es el hallazgo**: un hueco silencioso se confunde con
cobertura, y esta KB ya se equivocó así antes.

### ⚠️ Trampa nueva de instrumento: **cuando el plano está vacío, las estrellas señalan el error**

`sentencing AI created:>2026-10-15` ordenado por estrellas devolvió, en las tres primeras
posiciones: **`ZSeven-W/dsh-game-studio` (996★)**, **`hovocope135-tech/DSH-projects` (547★)** y
**`StormBrawlerSack/legwork-osint-ai-investigator` (251★)**. Un estudio de videojuegos, un
monorepo de proyectos y un investigador OSINT. **Cero relación con sentencias penales.**

La lección es contraintuitiva y se registra como regla: **en un plano vacío, una estrella alta es
señal de desajuste semántico, no de relevancia.** El ordenamiento por popularidad, que en un plano
poblado ordena lo bueno primero, en un plano vacío **ordena el ruido primero** — porque lo único
que puede tener 996 estrellas es algo que no es del plano. Hay que leer el nombre antes que el número.

### Y la trampa de homónimo del pase, que es de manual

`jail management system` devolvió como primer resultado **`BastilleBSD/bastille` (1.115★,
BSD-3-Clause, vivo)**: el gestor de *jails* de **FreeBSD**. «Jail» en informática es un contenedor,
no una cárcel. **No existe gestión penitenciaria open source seria** en esta medición, y la
consulta en inglés lo oculta detrás de 1.115 estrellas de infraestructura Unix.

### Lo que sí está vivo esta semana (y es diminuto)

- **`comppolicylab/bc2`** — push **2026-10-19**, MIT: la segunda generación del *blind charging*.
- **`comppolicylab/blind-charging-api`** — push **2026-09-28**, MIT: el servicio despleagable.
- **`comppolicylab/blind-charging`** — la librería de la que todo el mundo habla: **`archived`**.
- **`codeforpdx/recordexpungPDX`** — push **2026-11-09**, MIT, **56★**: el más vivo del plano.
- **`Recidiviz/pulse-data`** — push **2026-11-28**, GPL-3.0: commit de ayer, copyleft fuerte.

**La suma de estrellas de todo el stack `comppolicylab` (la función que California exige por
estatuto) es 4.**

---

## 🆕 2026-11-28 (pase 15) — el plano del **registro de la propiedad**: **un** agente en todo el mundo, y la consulta de 4 términos que casi lo enterró

Primer pase del 2026-11-28 (las catorce secciones anteriores quedan íntegras debajo). Plano virgen
confirmado antes de buscar: `registro de la propiedad`, `catastro`, `conveyancing`,
`escritura notarial`, `chain of title`, `title insurance` = **0 menciones en los 9 ficheros**
(sondeo hecho **en español**, el idioma de esta KB, no en inglés).

### 🆕 El único agente del plano

| Agente | Licencia (leída) | Región | ★ | Último commit |
|---|---|---|---|---|
| [chanjong-ui/cadastral-mcp](https://github.com/chanjong-ui/cadastral-mcp) | **MIT (1.257 B)** — la API decía `NOASSERTION` | APAC (Corea) | 7 | 2026-09-07 |

**Se escribe una fila porque se encontró una.** Los sondeos alrededor, con sus números:
`chain of title deed` = 6 repos (mejor 3★, cinco sin licencia) · `escritura notarial` = 5 repos
(todos 0★, todos sin licencia) · `registro imoveis` = 81 repos (todos inmobiliarias o trabajos de
clase, 0★) · `tenure land` = 52 repos (mejor 3★, BSD-3 de 2017) · `title insurance` = 80 repos
(ninguno jurídico con licencia).

### 🔴 La trampa de consulta del pase, y es la cuarta vez que esta regla paga

`land administration cadastre license:mit` (**4 términos**) → **1 repo**.
`cadastre license:mit` (**2 términos**) → **199 repos**.

**Un cero de cuatro términos no es un hallazgo, es una consulta mal hecha.** Todo el plano estaba
detrás de esa reducción, incluido el activo de 580★ que lo encabeza.

### 🟣 `T84` confirmado en la dirección que cuesta dinero

La API devolvió `NOASSERTION` para `cadastral-mcp`; la lectura byte a byte del `LICENSE` devuelve
**MIT, 1.257 B, texto completo**. Si se hubiera resuelto el `NOASSERTION` «por defecto», se habría
**descartado el único agente del plano**. Un `NOASSERTION` **no informa en ninguna dirección**.

### 📌 Dos candidatos rechazados por **no ser nuevos** (comprobación de novedad antes de escribir)

- `ThomasMoreAI/legal-skills-open` (Apache-2.0, 144★) — **ya en 7 ficheros de esta KB**.
- `coastalcph/lex-glue` (276★) — **ya en 2**, con su exclusión por falta de licencia correctamente
  anotada. Hoy se **confirmó por segundo canal** (6 nombres de fichero, ninguno existe).

Los dos aparecieron en las búsquedas de hoy con aspecto de novedad. **Un hallazgo que la KB ya tiene
es ruido con fecha nueva**, y se registra como confirmación, no como descubrimiento.

### 🧭 Lo que cambia para la práctica

El tier agéntico de este plano está **vacío** (1 repo, 7★) mientras la capa de librerías debajo
apareció **completa, permisiva y viva** (`juriscraper` 667★, `eyecite` 305★, `reporters-db` 143★,
`courts-db` 119★, **todas BSD-2-Clause**, todas con commit en los últimos 9 días). ⇒ **Se adopta la
librería y se construye el agente**; el agente es el entregable. Recetas **P54–P57**.

## 🆕 2026-11-25 (pase 14) — **el Estado publica el tribunal**, y la consulta que fabricaba huecos

Segunda sección de hoy (la del pase 13 queda íntegra debajo). Ocho planos estaban a **cero** en el
censo: `arbitration`, `mediation`, `ODR`, `insolvency`, `probate`, `conveyancing`, `divorce`,
`asylum`. **No los cubrió un agente: los cubrió un editor** — HM Courts & Tribunals Service
publica el software con el que funcionan los tribunales de Inglaterra y Gales, **MIT, con commits
de hoy**.

### Agentes nuevos de esta semana (★ y `pushed_at` medidos 2026-11-25)

| Agente | Licencia (leída) | Región | Qué aporta | ★ |
|---|---|---|---|---|
| [DeHor-Labs/mcp-juridico-brasil](https://github.com/DeHor-Labs/mcp-juridico-brasil) | MIT (1.071 B) | LATAM | MCP jurídico modular BR, módulo de acompañamiento procesal | **143** |
| [90le/worker-rights-cn](https://github.com/90le/worker-rights-cn) | Apache-2.0 (11.357 B) | APAC | El trabajador en China organiza los hechos laborales como prueba | **106** |
| [kleros/kleros-v2](https://github.com/kleros/kleros-v2) | MIT (1.063 B) | Global | Arbitraje descentralizado; rama por defecto **`dev`** ⚠️ | **83** |
| [NEU-ZHA/legal-ai-skills](https://github.com/NEU-ZHA/legal-ai-skills) | MIT (1.085 B) | APAC | Skills sobre PKULaw + citas + DOCX; **repo distinto** del homónimo ya publicado | **72** |
| [rvsanches/skills-datajud-djen](https://github.com/rvsanches/skills-datajud-djen) | MIT (1.072 B) | LATAM | Skills de producción sobre DataJud y **DJEN** del CNJ | 34 |
| [martinhavel/cz-agents-mcp](https://github.com/martinhavel/cz-agents-mcp) | MIT (1.069 B) | EMEA | Due diligence CZ/UE: sanciones + **insolvencia** | 6 |
| [MoverlyLtd/conveyancing-toolkit](https://github.com/MoverlyLtd/conveyancing-toolkit) | MIT (1.068 B) | EMEA | Conveyancing RU: SDLT, *title register* | 3 |

Con ⚠️ por copyleft, y se publican porque un barrido por estrellas los va a encontrar primero:
[AI-WorkDeck/aiworkdeck](https://github.com/AI-WorkDeck/aiworkdeck) (**AGPL-3.0**, 34.524 B, ★191,
`pushed_at` de hoy — *tracked changes* generados por AI) y
[cristianoaredes/mcp-dadosbr](https://github.com/cristianoaredes/mcp-dadosbr) (**AGPL-3.0**, ★10).

### 🏛️ `T34` — **el activo legal open source más grande de esta KB no lo publica una empresa: lo publica un ministerio**

Medido hoy con `search/repositories`:

| Organización | Repos indexados | Licencia dominante | Actividad |
|---|---|---|---|
| [`hmcts`](https://github.com/hmcts) (HM Courts & Tribunals Service) | **1.827** | MIT | commits **de hoy** en docenas |
| [`ministryofjustice`](https://github.com/ministryofjustice) (consulta `court OR tribunal OR legal`) | **51** | MIT | commits **de hoy** |

Dentro hay, con licencia MIT leída byte a byte y `archived: false`: **sucesiones**
(`probate-back-office`), **inmigración y asilo** (`ia-case-api`, ★15), **divorcio sin culpa**
(`nfdiv-case-api`), **liquidación económica matrimonial** (`finrem-case-orchestration-service`),
**tribunales laborales** (`et-ccd-callbacks`), **audio judicial y transcripción**
(`darts-api`), **justicia gratuita** (`laa-check-client-qualifies`,
`laa-access-civil-legal-aid`) y **acuerdos sobre menores** (`c100-application`).

Esto no es «ley como código» —lo que el pase 3 encontró en `betagouv/mon-entreprise`— sino el
escalón siguiente: **el procedimiento como código, y en producción en un sistema judicial
nacional**. Un patrón de workflow sacado de aquí no es una propuesta de consultoría; es la
descripción de cómo tramita un tribunal real.

### ⚖️ `T35` — **el motor está licenciado y el PROCEDIMIENTO no: el hueco de licencia se mueve de los datos a la configuración**

El pase 13 encontró la clase «código MIT / datos CC-BY-NC». Aquí aparece una **tercera** clase, y
dentro de la misma organización estatal. CCD (*Core Case Data*) separa **motor** de
**definición de jurisdicción**: la definición es la que codifica el procedimiento legal.
De los **20** repos `*-ccd-definitions` de `hmcts`, medidos por los dos canales:

| Repo de definiciones | Jurisdicción | Licencia (API) | LICENSE en `raw` | ★ | `pushed_at` |
|---|---|---|---|---|---|
| `hmcts/prl-ccd-definitions` | Derecho privado / menores | MIT | **MIT, 1.086 B** ✅ | 2 | 2026-11-25 |
| `hmcts/ia-ccd-definitions` | **Inmigración y asilo** | `none` | **404 en los 6 nombres** ❌ | 1 | 2026-11-25 |
| `hmcts/finrem-ccd-definitions` | **Liquidación matrimonial** | `none` | **404 en los 6 nombres** ❌ | 6 | 2026-11-25 |
| `hmcts/div-ccd-definitions` | **Divorcio** | `none` | **404 en los 6 nombres** ❌ | 5 | 2026-11-21 |

El motor (`ccd-data-store-api`, MIT 1.104 B) es reutilizable. **Las tres definiciones más
interesantes para un engagement, no.** Y no es `NOASSERTION` —el falso negativo contra el que
avisa el método de esta KB— sino ausencia **confirmada por el segundo canal**: 404 en `LICENSE`,
`LICENSE.md`, `LICENSE.txt`, `LICENCE`, `COPYING` y `LICENSE-MIT`.

> **Consecuencia operativa:** las definiciones se leen como **documentación del procedimiento**
> (lo que permite el acceso público) y **no se copian** al entregable. Es exactamente el régimen
> que esta KB ya aplica a `openlegaldata/awesome-legal-data`: *mapa, no mercancía*.

### 🧭 `T36` — **«el Estado lo publica» y «el Estado lo licencia» son dos hechos distintos, y hay que medir los dos**

Dos repos de organismos públicos británicos, código visible, **sin ningún fichero de licencia**:

| Repo | Organismo | ★ | `pushed_at` | Rama | Licencia |
|---|---|---|---|---|---|
| [`UKForeignOffice/verify-apostille-service`](https://github.com/UKForeignOffice/verify-apostille-service) | Foreign Office (apostillas) | 2 | 2026-11-24 | **`develop`** | **ninguna** ❌ |
| [`companieshouse/insolvency-api`](https://github.com/companieshouse/insolvency-api) | Companies House (insolvencia) | 4 | 2026-11-23 | main | **ninguna** ❌ |

Sin licencia expresa no hay cesión de derechos: *visible* no es *usable*. Frente a los 1.827
repos MIT de `hmcts`, esto demuestra que **la vía estatal no es homogénea ni siquiera dentro de un
mismo gobierno**, y que el campo `license` hay que leerlo repo a repo, nunca por organización.

## 🆕 2026-11-25 (pase 13) — el plano de la **admisión del cliente**, y **las estrellas apuntando a la librería muerta**

Séptimo plano consecutivo que aparece completo al cambiar de vocabulario
(factura → prueba → norma → acústico → propiedad industrial → **admisión**). Censo previo con
límite de palabra: `AML` **0**, `KYC` **0**, `sanctions screening` **0**, `onboarding` **0**,
`FATF` **0**, `FinCEN` **0**, `GAFILAT` **0**, `PEP` **0**, `UBO` **1**, `conflicts` **3**.
**20 activos nuevos, 0 solapaban.** Y cierra el paréntesis de salvedad que el pase 6 escribió y el
pase 8 marcó sin resolver: *«sin comprobación de conflictos»*.

### Lo nuevo de esta semana (★ y `pushed_at` medidos 2026-11-25)

| Agente | Licencia (leída) | Región | Qué aporta | ★ |
|---|---|---|---|---|
| [StephenAbbott/opencheck](https://github.com/StephenAbbott/opencheck) | MIT (1.262 B) | Global | Debida diligencia LEI → **74 fuentes corporativas** → BODS v0.4; `pushed_at` **de hoy** | 26 |
| [StephenAbbott/beneficial-ownership-data](https://github.com/StephenAbbott/beneficial-ownership-data) | MIT (1.076 B) | Global | **Claude Skill**: acceso al registro de titularidad real en **75 jurisdicciones**, corte del 23-nov-2026 | 3 |
| [olgasafonova/gleif-mcp-server](https://github.com/olgasafonova/gleif-mcp-server) | MIT (1.070 B) | Global | 12 herramientas MCP sobre GLEIF (LEI, BIC/SWIFT, ISIN, cadenas de propiedad) | 8 |
| [Cassxbt/convex-conflict](https://github.com/Cassxbt/convex-conflict) | MIT (1.064 B) | EMEA | Conflictos en la admisión resueltos **por número de registro**, no por nombre | 0 |
| [satoshkin-dev/satoshkin-aml-mcp](https://github.com/satoshkin-dev/satoshkin-aml-mcp) | MIT | Global | MCP AML/KYT cripto; **modo simulado etiquetado** sin clave | 0 |

### 🧭 `T32` — **la señal social apunta a la librería DEPRECADA, y la migración no mueve las estrellas**

Medido en una sola organización, con dos repos MIT del mismo autor:

| Librería | ★ | `pushed_at` | Estado real |
|---|---|---|---|
| [opensanctions/fingerprints](https://github.com/opensanctions/fingerprints) | **149** | 2025-11-24 | **UNMAINTAINED** desde 2025-05, declarado en la primera línea del README |
| [opensanctions/rigour](https://github.com/opensanctions/rigour) | 74 | 2026-11-23 | La sucesora. Absorbe `fingerprints`, `languagecodes` y `pantomime` |

El doble de estrellas para la muerta. Causa estructural, no accidente: **el repo nuevo empieza en
cero y el viejo conserva el histórico de toda su vida útil**, así que ordenar por estrellas
—que es lo que hace cualquier barrido automático, incluido el que prescribe el brief— corona
sistemáticamente a la reemplazada. Agrava el engaño que `fingerprints` siga recibiendo commits de
mantenimiento (`pushed_at` de hace un año, no de hace cinco), con lo que el filtro de dormancia
tampoco la descarta.

**`G-L18`, aplicable a las doce industrias: leer la PRIMERA LÍNEA del README del repo más
estrellado antes de coronarlo.** Coste: una llamada. Lo que evita: construir sobre código que su
autor abandonó hace 18 meses y recomendárselo a un cliente.

### 💰 `T33` — **el código es MIT y los DATOS son CC-BY-NC: el bloqueo que la API de licencias no puede ver**

Los diez repos de la pila de OpenSanctions devuelven `MIT`. La frase «OpenSanctions es open source»
es **cierta y a la vez inservible** para un entregable comercial, porque el dato va aparte:
CC-BY-NC, licencia de pago y token de entrega para uso comercial, **y su definición de comercial
incluye cribar a tus propios clientes aunque no haya ingresos**. Sin exenciones y sin licencias
parciales.

Esto es nuevo como *clase*: los doce pases anteriores midieron licencias de **código**. Aquí el
artefacto que decide el entregable es el **corpus**, y ningún campo `license` lo refleja. Mismo
patrón que el pase 11 encontró con un estándar de pago, pero al revés: allí el formato era
propietario con software libre; aquí el software es libre con el dato restringido.

**Salida medida, no teórica**: las listas que obligan al despacho (**OFAC SDN, consolidada UE, ONU,
HMT**) son dato público publicado por gobiernos.
[kamlon10/Sanctions-Screening-Public-Project](https://github.com/kamlon10/Sanctions-Screening-Public-Project)
(MIT, 1.073 B) hace exactamente eso: las descarga y consolida en SQLite local, en 7 idiomas. La
pila MIT + listas primarias es **íntegramente redistribuible**; OpenSanctions se compra cuando se
necesita su cobertura de PEP. Es una decisión de compra, y hay que tomarla **antes** de escribir el
pipeline.

### 🪦 Mortalidad del plano: los dos activos más estrellados están archivados

| Repo | ★ | Licencia | Estado |
|---|---|---|---|
| [ballerine-io/ballerine](https://github.com/ballerine-io/ballerine) | 2.455 | COMPUESTA (5.552 B) | 🪦 `archived: true` — era el orquestador KYC/KYB de referencia |
| [openownership/register](https://github.com/openownership/register) | 20 | AGPL-3.0 | 🪦 `archived: true` (2024-10-30) — era el registro insignia de su organización |

Sexta confirmación de `T28`: **específico + maduro ⇒ copyleft o archivado**. No existe hoy un
orquestador de onboarding permisivo, vivo y mantenido. Lo permisivo vivo está en la capa de
librería; el orquestador se construye.

### 🚫 Tres repos descritos con detalle por la búsqueda web que **NO EXISTEN** (`ls-remote` 0 refs)

`mylesparslow-collab/conflicts-desk` (era el más completo del barrido: Regla 1.18, renuncias,
cribado OFAC con `sdn.csv` oficial) · `StanislavEleninWeb/LegalIntakeReceptionist` ·
`Studio-V-Tech/tracker`. **El detalle de una descripción no es prueba de existencia**, y el primero
habría entrado en la tabla con una URL muerta y una descripción convincente.

---

## 🆕 2026-11-25 (pase 12) — el plano de la **propiedad industrial**, y **dos trampas de consulta nuevas** que explican por qué estuvo invisible 11 pases

Sexto plano consecutivo que aparece completo al cambiar de vocabulario (factura → prueba → norma →
acústico → **propiedad industrial**). Censo previo: `patente` **0**, `trademark` **0**, `WIPO` **0**,
`EUIPO` **0**, `Espacenet` **0**, `prior art` **0**, `annuity` **0**, `renewal` **0**.
**34 activos nuevos, 0 solapaban.** Pero lo que vale más que los repos es *por qué* no aparecieron
antes, y esta vez la causa es medible.

### Lo nuevo de esta semana (★ y `pushed_at` medidos 2026-11-25)

| Agente | Licencia (leída) | Región | Qué aporta | ★ |
|---|---|---|---|---|
| [RobThePCGuy/Claude-Patent-Creator](https://github.com/RobThePCGuy/Claude-Patent-Creator) | MIT (1.069 B) | Global | Redacción de solicitud completa | 216 |
| [ip-tools/python-epo-ops-client](https://github.com/ip-tools/python-epo-ops-client) | Apache-2.0 (10.173 B) | EMEA | Cliente EPO OPS, commit de hace 4 días | 197 |
| [ThomasMoreAI/legal-skills-open](https://github.com/ThomasMoreAI/legal-skills-open) | Apache-2.0 (11.314 B) | Global | Biblioteca de *skills* legales, 39 jurisdicciones | 143 |
| [PisenAILab/china-patent-figure-skill](https://github.com/PisenAILab/china-patent-figure-skill) | MIT (1.087 B) | APAC | Dibujos de patente para CNIPA, creado hace 4 semanas | 100 |
| [lsj4232/KR_PATENT_SKILL](https://github.com/lsj4232/KR_PATENT_SKILL) | MIT (1.085 B) | APAC | Redacción de patente coreana | 67 |
| [patent-dev/uspto-odp](https://github.com/patent-dev/uspto-odp) | MIT (1.102 B) | North America | Cliente Go de USPTO ODP, **commit de hoy** | 18 |
| [patent-dev/dpma-connect-plus](https://github.com/patent-dev/dpma-connect-plus) | MIT (1.103 B) | EMEA | Registro alemán DPMA, **commit de hoy** | 2 |
| [angela-125/ST26_sequence-xml-generator](https://github.com/angela-125/ST26_sequence-xml-generator) | MIT (1.067 B) | Global | La **única** implementación permisiva de ST.26 | 0 |

### 🔴 `T-P12-1` — **la abreviatura del sector es casi siempre el significado MINORITARIO del token**

Tres trampas medidas, dos nuevas hoy, y juntas forman una regla que se copia a las doce industrias:

| Consulta | `total_count` | Qué devuelve de verdad |
|---|---|---|
| `ST.96` | **2.683** | Pantallas OLED de **0,96 pulgadas** y placas STM32. El punto se descarta en la tokenización y `96` colisiona con medidas de hardware |
| `ST96` | **9** | Nueve repos de prácticas universitarias (`CCSA-St96105`, `CCSA-ST96166`…). **Cero implementaciones** |
| `phpIP` (web) | — | Casi todo **phpIPAM**, gestión de *direcciones IP* de red. El producto jurídico queda sepultado bajo el de redes |
| `LEDES` (pase 8) | 109.739 | La familia **LED** (WLED 19.102, FastLED 7.539) |

La causa es la misma en los tres casos y no es el buscador: **el sector legal comparte
abreviaturas con el hardware y las redes, y siempre es el lado pequeño del token.** `IP` significa
*propiedad intelectual* para el cliente y *dirección de red* para GitHub; hay cuatro órdenes de
magnitud entre ambos usos.

**Y la variante nueva, que `P31` no cubría:** un estándar cuyo nombre **contiene un punto** no es
consultable por su nombre, en ningún motor, porque el punto se descarta y el número queda suelto.
Afecta a toda la familia WIPO (`ST.96`, `ST.26`, `ST.3`, `ST.9`) y a cualquier estándar con
numeración decimal. La consulta que funciona nunca contiene la abreviatura: es el **sustantivo del
artefacto** (`patent docketing`, `trademark renewal`, `sequence listing`). Receta ampliada en
`compose/patterns.md` `P31`/`P48`.

### 🔴 `T-P12-2` — `T29` se confirma por tercera vez, y aparece la **regla de proporcionalidad inversa**

El pase 8 midió **UTBMS = 0 implementaciones**. El pase 9 lo midió en la capa de estándares de
prueba. Hoy, en la capa de estándares de PI:

- **WIPO ST.96 v9.0** (aprobado por el *XML4IP Task Force* el **2025-04-01**), con seis familias de
  componentes —patente, marca, diseño, indicación geográfica, copyright y comunes— y los esquemas
  publicados por WIPO en ZIP: **CERO implementaciones abiertas.** `wipo xml schema patent trademark`
  devuelve `total_count` **0**.
- **WIPO ST.26**, de uso **obligatorio** para listados de secuencias en solicitudes PCT: **UNA**
  implementación permisiva en todo GitHub, `angela-125/ST26_sequence-xml-generator` (MIT 1.067 B,
  **0★**, 2026-05-26).

Enunciada como regla, y es contraintuitiva: **cuanto más obligatorio es el estándar, menos código
abierto lo implementa.** El motivo es estructural, no casual — un estándar obligatorio crea un
mercado de proveedores que venden el cumplimiento, y la implementación nace *dentro* de ellos y se
queda ahí. Un estándar opcional sobrevive solo si alguien lo adopta por voluntad, y para eso tiene
que ser abierto. **Corolario de planificación:** encontrar 0 implementaciones de un estándar
obligatorio no es señal de que el trabajo no haga falta; es la medida exacta de su alcance.

### 🔴 `T-P12-5` — la capa de **renovaciones** es la capa de responsabilidad civil, y está vacía por segunda vez

`patent annuity renewal deadline` devuelve **1** repositorio, **sin licencia**. `patent docketing`
devuelve 11, de los que los permisivos son dos de **0★** creados en octubre.

Es exactamente la forma del hallazgo del pase 8 sobre el plazo procesal, en un plano distinto: el
olvido de una anualidad **abandona la patente de forma irreversible** en la mayoría de
jurisdicciones —no hay restitución, no hay recurso, y el activo caducado era el más caro de la
cartera—. **Dos planos consecutivos en los que la capa del plazo irreversible es la que menos
herramienta abierta tiene.** Ya no se lee como una carencia del sector de PI: se lee como la regla
de que **el riesgo irreversible no genera software abierto, porque quien lo asume compra seguro y
servicio, no biblioteca.**

## 🆕 2026-11-25 (pase 11) — el plano **acústico**, y la primera exclusión de licencia que esta KB mide **por idioma**

Quinto plano consecutivo que aparece completo al cambiar de vocabulario (factura → prueba → norma →
acústico). Censo previo: `whisper` 0, `diariz` 0, `speech` 0, `audiencia` 0, `oralidad` 0,
`estenotip` 0. **28 activos nuevos, 0 solapaban con la KB.**

### Lo nuevo de esta semana (medido 2026-11-25)

| Agente | Licencia (leída) | Región | Qué aporta | ★ |
|---|---|---|---|---|
| [QuentinFuxa/WhisperLiveKit](https://github.com/QuentinFuxa/WhisperLiveKit) | Apache-2.0 | Global | Transcripción en vivo con diarización, local | 11.294 |
| [moonshine-ai/moonshine](https://github.com/moonshine-ai/moonshine) | ⛔ NOASSERTION (14.180 B) | Global | ASR rápido — **pero el modelo español es no-comercial**, ver abajo | 11.598 |
| [MahmoudAshraf97/whisper-diarization](https://github.com/MahmoudAshraf97/whisper-diarization) | BSD-2-Clause | Global | ASR + atribución de locutor ya ensamblado | 5.676 |
| [speaches-ai/speaches](https://github.com/speaches-ai/speaches) | MIT | Global | API compatible OpenAI: la pieza de migración a on-premise | 3.782 |
| [BUTSpeechFIT/DiariZen](https://github.com/BUTSpeechFIT/DiariZen) | MIT | **EMEA** (Brno) | Diarización europea sin pesos con registro | 573 |
| [revdotcom/fstalign](https://github.com/revdotcom/fstalign) | Apache-2.0 | Global | **Mide** la exactitud del transcript contra una referencia humana | 170 |
| [hwdsl2/scribecrate](https://github.com/hwdsl2/scribecrate) | MIT íntegro (2.304 B) | Global | Servidor offline por diseño. Renombrado desde `docker-whisper` | 125 |
| [gitchrisqueen/hearing-copilot](https://github.com/gitchrisqueen/hearing-copilot) | MIT (1.074 B) | Global | **Único permisivo jurídico-específico del plano.** Litigante autorrepresentado | 0 |

### 🔴 Tendencia nueva `T-P11-1` — **la exclusión de licencia de los modelos de voz es geográfica**

Primera vez que esta KB mide una concesión que **se parte por idioma**. `moonshine` libera código y
modelos streaming bajo MIT, pero deja **español (Base), árabe, japonés, coreano, mandarín, ucraniano
y vietnamita** bajo una licencia que tope el uso comercial en **USD 1.000.000 de facturación anual**.
El inglés queda MIT. Consecuencia operativa: **el mismo repositorio es permisivo en Norteamérica y
no utilizable en LATAM, España, Japón o Corea.** Una auditoría de licencia que mire el repo y no el
*idioma del despliegue* no detecta esto. Receta en `compose/patterns.md` `P44`.

### 🔴 Tendencia nueva `T-P11-2` — **nadie vende exactitud certificada**, y el instrumental existe

Eco exacto del hallazgo de la KB de gaming («nadie vende determinismo como servicio»). El tribunal
no necesita una transcripción *buena*: necesita una **medida**. Lo que existe, permisivo y vivo:
`fstalign` (Apache-2.0, 170★, Rev.com), `jitsi/jiwer` (Apache-2.0, 947★),
`pyannote/pyannote-metrics` (MIT, 260★) y `nryant/dscore` (BSD-2, 273★) — WER palabra a palabra y
DER por locutor contra una referencia. **Ningún proveedor del sector publica su WER sobre audio
judicial.** El entregable que falta no es un ASR: es el **informe de exactitud** que acompaña al
acta.

### 🔴 Tendencia nueva `T-P11-3` — APAC **ya desplegó** lo que Occidente está regulando

Invierte el patrón de los diez pases anteriores, donde APAC era la región de la guía blanda:

- **India**: `TERES` da *speech-to-text en vivo* en audiencias de Sala Constitucional del Tribunal
  Supremo, con texto buscable casi en tiempo real **desde 2023**; pilotos de sala híbrida en
  juzgados de distrito graban **declaraciones de testigos**. El *white paper* del Tribunal Supremo
  admite la AI «para transcripción de actuaciones» siempre que *«los resultados se revisen y
  verifiquen manualmente»*. Kerala opera `Adalat AI` a escala estatal con política formal de uso.
- **Singapur**: `iCTS` (*Intelligent Court Transcription System*) desplegado.
- **China**: los *Smart Courts* combinan OCR + ASR + NLP para transcripción automática.

⚠️ Dos salvedades que se publican: la cifra de «−30% en duración media de juicio» (Stimson Center)
la **matiza la propia fuente** y no se ha verificado contra dato primario; y una comprobación del
**2026-11-03** de la página de *Argument Transcripts* del Tribunal Supremo de India devolvió **«No
records found»** (fuente secundaria), así que *desplegado* no equivale a *publicado de forma estable*.

### 🔴 Tendencia nueva `T-P11-4` — la soberanía del audio ya separa a dos judicaturas LATAM

No es una tendencia prospectiva: **las dos arquitecturas están en producción en la misma región**.
Chile ejecuta `JUSTA`, prototipo del laboratorio de innovación del Poder Judicial, **sobre modelos
de OpenAI** (2–3 minutos por audio, actas en segundos), más `Themis` para transcribir y analizar
audio de audiencias. Argentina anunció transcripción automática de audiencias en el Consejo de la
Magistratura **desde el 28 de octubre, corriendo en servidores propios «para que ninguna información
vaya a plataformas externas»**. Mismo problema, misma región, decisión opuesta sobre dónde vive el
audio privilegiado. **Ahí es donde el stack MIT/Apache gana por construcción**, y es el argumento de
venta más limpio del plano.

### Correcciones de método de este pase

- **`T95` CONFIRMADA, y mi hipótesis contraria descartada antes de publicarla.** Tres repos
  devolvieron `HTTP 422` en `search/repositories` siendo `ls-remote` y `raw` correctos
  (`microsoft/presidio`, `NVIDIA/NeMo`, `alphacep/vosk-models`). Llegué a formular que el índice de
  búsqueda tenía un punto ciego. **Falso:** los tres son renombrados/mudados —
  `microsoft/presidio` → **`data-privacy-stack/presidio`** (12.047★, ya registrado por el pase 9 de
  esta KB), `NVIDIA/NeMo` → **`NVIDIA-NeMo/Speech`** (18.787★, el monorepo se partió por dominios),
  y `alphacep/vosk-models` **no existe** (conjetura propia; el real es `alphacep/vosk-api`).
  **Refinamiento real:** `<nombre> in:name org:<dueño-antiguo>` **falla por diseño** cuando el repo
  ha salido de la organización. El canal de resolución es el redirect o la web, nunca la búsqueda
  acotada al dueño viejo.
- **`T74` cobrada una vez más:** `jianfch/stable-ts` (MIT, **2.290★**) está **`archived`**
  (`push` 2026-05-30). Habría entrado en la tabla por estrellas; lo frenó el campo `archived`.
- **Dormido con buena ficha:** `Stage-Whisper/Stage-Whisper` (MIT, 261★) no tiene commits desde
  **2023-04-27**. `kyutai-labs/delayed-streams-modeling` (Apache-2.0, 3.055★), desde 2026-01-26.
- **Copyleft donde menos se espera:** `linto-ai/whisper-timestamped` (**AGPL-3.0**, 2.859★) es el
  recurso más citado para *timestamps* precisos. Sustituto permisivo medido:
  `MahmoudAshraf97/ctc-forced-aligner` (BSD-2-Clause, 578★, commit de ayer).
## 🆕 2026-11-25 (pase 10) — el plano de la **norma como dato**, y el primer plano que **refuta** a los dos anteriores

Censo de entrada sobre los ocho ficheros, hecho **antes** de consultar nada: `Akoma Ntoso` **0**,
`legislative` **0**, `bill tracking` **0**, `parliament` **0**, `regulatory change` **0**,
`obligations register` **0**, `access to justice` **0**, `cap table` **0**, `land registry` **0**.
Nueve términos, cero ocurrencias en 7.429 líneas. El pase 8 encontró el plano de **la factura**, el
pase 9 el de **la prueba**; este encuentra el de **la norma misma**: el texto legislativo como dato
estructurado, versionado y citable. Es el cuarto plano consecutivo que aparece completo al cambiar
de vocabulario, y **ya no es un hallazgo sobre la industria: es un hallazgo sobre el método.**

### Agentes y clientes nuevos (licencia byte a byte + `ls-remote` + `search/repositories`)

| Agente | Licencia (leída) | Región | Por qué entra | ★ | Último commit |
|---|---|---|---|---|---|
| [CodeandoGuadalajara/dof-rag](https://github.com/CodeandoGuadalajara/dof-rag) | **MIT (1.077 B)** | **LATAM** (México) | RAG sobre el **Diario Oficial de la Federación**. 10 forks, colectivo cívico de Guadalajara. El activo LATAM más maduro de este plano | 25 | 2026-11-02 |
| [lexml/lexml-parser-projeto-lei](https://github.com/lexml/lexml-parser-projeto-lei) | GPL-2.0 (18.033 B) | **LATAM** (Brasil) | **El parser oficial del Senado Federal**. La KB citaba LexML como *fuente que un MCP consulta*; su propio código nunca entró. Activo: commit de hace 8 días sobre un repo de 2013 | 20 | 2026-11-17 |
| [alvarosdev/lex-chile-mcp](https://github.com/alvarosdev/lex-chile-mcp) | **MIT (1.069 B)** | **LATAM** (Chile) | MCP sobre la ley chilena. Llega **11 días antes** de que la Ley 21.719 entre en vigor (ver `intel/market.md`) | 2 | 2026-11-14 |
| [ejaircastillo/InfoLeg-MCP](https://github.com/ejaircastillo/InfoLeg-MCP) | **MIT (1.036 B)** | **LATAM** (Argentina) | MCP sobre **InfoLeg**, el repositorio normativo nacional argentino. ⚠️ Su `LICENSE` son **1.036 B**: por debajo de la banda MIT que esta KB publicaba (1.062–1.090) | 0 | 2026-05-20 |
| [diegoparras/notarum](https://github.com/diegoparras/notarum) | **MIT (1.069 B)** | **LATAM** (Argentina) | Boletín Oficial argentino. Único resultado de los **19** que devolvió su categoría | 2 | 2026-11-20 |
| [LibreCodeCoop/dou-collector](https://github.com/LibreCodeCoop/dou-collector) | **MIT (1.071 B)** | **LATAM** (Brasil) | Recolector del **Diário Oficial da União**, de una cooperativa de software libre. ⚠️ **dormante desde 2024-11-13**: base para forkear, no dependencia viva | 11 | 2024-11-13 |
| [cyanheads/eur-lex-mcp-server](https://github.com/cyanheads/eur-lex-mcp-server) | Apache-2.0 (11.317 B) | **EMEA** | Legislación UE, jurisprudencia del TJUE y grafo **CELLAR** por MCP, **sin API key**. Endpoint sobreescribible ⇒ apunta a un espejo Virtuoso propio | 13 | 2026-11-18 |
| [elconcept/mcp-eu-sparql](https://github.com/elconcept/mcp-eu-sparql) | **MIT (1.082 B)** | **EMEA** | SPARQL de la Oficina de Publicaciones + 57k sentencias del TJUE. **Devuelve CELEX y ECLI en cada cita** ⇒ la cita es verificable por construcción | n/d | n/d |
| [tseidl/eurlex-builder](https://github.com/tseidl/eurlex-builder) | **MIT (1.067 B)** | **EMEA** | CLI que construye *datasets* de EUR-Lex y los enriquece con **ELI**, fechas de adopción y descriptores **EuroVoc** | 9 | 2026-10-17 |
| [cchew/lex-au](https://github.com/cchew/lex-au) | **MIT (1.067 B)** | **APAC** (Australia) | Legislación australiana estructurada. **La plaza de Australia** en el patrón «plantilla por jurisdicción» (`agents/top.md`) | 6 | 2026-11-22 |
| [TBI-AI-Incubator/codify](https://github.com/TBI-AI-Incubator/codify) | Apache-2.0 (11.358 B) | **EMEA** (UK) | Convierte un **corpus legal completo** (PDF, texto o XML) en Akoma Ntoso: adquisición, transcripción, estructuración por anclas, recuperación y comparación. Commit de **hoy** | 15 | 2026-11-25 |
| [portable-genai/obligation-register-kit](https://github.com/portable-genai/obligation-register-kit) | Apache-2.0 (11.344 B) | Global | Descompone una fuente normativa en **obligaciones atómicas** y las mapea a políticas, controles y evidencia en un registro **versionado y append-only**. Commit de hace 2 días | 0 | 2026-11-23 |

### 🔴 `G-L20` — LA LICENCIA QUE EL BUSCADOR AFIRMA Y EL FICHERO NIEGA: primer caso de **licencia bespoke no comercial** de esta KB

El índice de búsqueda web describió [`hendrillara/akoma`](https://github.com/hendrillara/akoma)
—legislación federal brasileña por artículo, para agentes— con la frase literal **«its code is
MIT-licensed»**. Su `LICENSE` son **6.732 B** y empieza así:

```
Akoma Noncommercial and Commercial Licence 1.0
```

No es MIT. No es ninguna licencia OSI. Es un **texto bespoke con frontera comercial**, y
`search/repositories` lo clasifica como `NOASSERTION`, que es exactamente lo que debe hacer. Los dos
canales que esta KB considera fiables acertaron; **el que falló es el que no verifica**.

> **La regla que esto confirma por cuarta vez, y ahora con el peor modo de fallo posible:** una
> afirmación de licencia en prosa —de un buscador, de un *awesome list*, de un README ajeno— **no
> es un dato de licencia**. 6.732 B no caen en ninguna banda conocida: el checksum lo marcó como
> anomalía *antes* de abrir el fichero. Y el daño de confiar aquí no es un enlace roto, es un
> entregable comercial construido sobre material que prohíbe el uso comercial.

### 🧮 Censo de este pase

- **34 direcciones verificadas** antes de escribir: **34/34 existen** (`ls-remote`, refs > 0),
  **32/34 con licencia leída byte a byte**, **2 sin fichero de licencia en ninguna de las 6 rutas
  probadas** (`usgpo/bulk-data` y `SenatoDellaRepubblica/AkomaNtosoBulkData`).
- **2 archivadas, y las dos importaban:** `laws-africa/slaw` (MIT, 28★ — el **único** permisivo del
  stack Akoma Ntoso) y `diegocaro/leychile` (MIT, Chile). Ambas se publican **marcadas como
  archivadas**, no se retiran: siguen siendo referencia de API y base de fork.
- **0 cabeceras como dato, 0 placeholders, 0 columnas descuadradas.**
- **1 anomalía de metadato registrada:** `ejaircastillo/InfoLeg-MCP` declara `pushed_at`
  (2026-05-20) **anterior** a `created_at` (2026-05-22). Ocurre con historia importada. Se publica
  `pushed_at` tal cual se midió y no se deriva antigüedad de él.

### 🔌 Estado de los canales en esta sesión

`gh api search/repositories` ✅ · `git ls-remote` ✅ · `raw.githubusercontent.com` ✅ ·
`gh api search/code` ✅ (no usado este pase) · **`curl -sI github.com` — ⚠️ CAMBIO RESPECTO DE LOS
PASES 6–9:** ya **no** devuelve 403, pero devuelve `HTTP/1.1 200 Connection Established`, que es la
respuesta **del CONNECT del proxy**, no el estado HTTP del recurso. **Es un falso positivo
universal: devuelve «200» también para repos inexistentes.** Hay que medirlo con
`curl -s -o /dev/null -w '%{http_code}'`. ⇒ **La comprobación de URL que prescribe el brief pasó de
ciega (403 para todo) a engañosa (200 para todo). La segunda es peor.** `ls-remote` sigue siendo el
único canal de existencia fiable.

---

## 🆕 2026-11-25 (pase 9) — el plano de la **prueba**: seis categorías con cero menciones, cinco con activos dentro

**Nueve agentes nuevos, todos MIT o Apache-2.0.** Y el pase no los encontró buscando mejor: los
encontró **buscando otras palabras**. El pase 8 descubrió que esta KB consultaba con el vocabulario
del producto jurídico y no con el de la factura. Este pase encuentra el mismo error en un tercer
plano: **el de la prueba** — lo que se conserva, se numera, se redacta, se produce y se certifica.

### 🔴 Lo que estaba declarado cerrado, y no lo estaba

El **pase 2** escribió que el hueco de e-discovery quedaba **cerrado** con `shmsoft/FreeEed`, y dejó
la medición que lo justificaba: `ediscovery OR e-discovery` → 56 repos *«y casi todos son falsos
positivos»*. Esa frase es la prueba del fallo: **se consultó el nombre de la categoría, no sus
artefactos.**

| Término del plano | Menciones previas en la KB | `total_count` | Permisivo dentro |
|---|---|---|---|
| `bates` | **0** | 150 | ✅ 3 (MIT / Unlicense) |
| `load file` / Concordance DAT | **0** | 5 | ✅ 1 (MIT) |
| `legal hold` · `custodian` | **0** | 3 | ✅ 1 (MIT) |
| `deposition` · `transcript` | **0** | 15 | ✅ 3 (MIT) |
| `PAdES` | **0** | 676 | ✅ `pyHanko` 807★ MIT + DSS de la Comisión Europea |
| `privilege log` | **0** | 902 | ❌ **irrecuperable** |
| `ESI protocol` | **0** | **0** | ⚠️ vacía de verdad (medido) |

> 🔑 **Un hueco cerrado con UN activo encontrado por el nombre de la categoría no está cerrado.**
> Está cerrado **el nombre**. Y esta KB tiene más huecos cerrados así: hay que releerlos todos.

### 🔧 G-L18 — `total_count` tiene **dos** patologías opuestas (la tabla completa está en `agents/top.md`)

`G-L17` (pase 8) cubría el caso sobre-restringido: un dígito ⇒ quitar el calificador. Falta el
opuesto: **centenares y todo irrelevante ⇒ el término es un HOMÓNIMO**, y el arreglo es añadir un
sustantivo **del mismo plano**, nunca el nombre del sector. Medido en cuatro casos: `LEDES`→LED,
`bates`→apellido, **`PAdES`→«signature pad»** (676, 7 de los 12 primeros son widgets de firma
táctil), **`privilege log`→escalada de privilegios** (902, `win-brute-logon` 1.174★).

### 🔴 La categoría que NO se pudo rescatar — y es la que el mercado declara en expansión

`privilege log`: 902 resultados, **cero relevantes**. Arreglo intentado:
`privileged document review redaction` → **`total_count` = 0**. Ningún calificador lo recupera.

Y el pronóstico de sector para 2026 nombra **el privilege log** expresamente entre los flujos de
e-discovery que más se automatizan este año. **El flujo que el mercado declara en expansión no tiene
un solo activo abierto localizable.** Hueco **del ecosistema**, medido por dos vías, y se publica
**abierto**.

### Agentes nuevos con señal real (licencia byte a byte + `ls-remote` + `search/repositories`)

| Agente | Licencia | Región | Por qué entra | ★ |
|---|---|---|---|---|
| [cyanheads/courtlistener-mcp-server](https://github.com/cyanheads/courtlistener-mcp-server) | Apache-2.0 (11.317 B) | North America | El **docket** federal vía MCP (opiniones, dockets, jueces, redes de citación). La KB tenía CourtListener como *corpus* (AGPL) y no como acceso procesal | 4 |
| [Decikingship/legal-agent-skills](https://github.com/Decikingship/legal-agent-skills) | MIT (1.081 B) | **China** · APAC | **La plaza de China en el patrón «plantilla por jurisdicción»**: 60 skills + 33 flujos expertos, **con evaluaciones** | 23 |
| [jordanteague/judgment-compiler](https://github.com/jordanteague/judgment-compiler) | MIT (1.070 B) | Global | Compila criterio experto en playbooks validados: **el humano fija la regla, la AI la ejecuta** | 12 |
| [GSkuza/AI-Legal-SkillsPL](https://github.com/GSkuza/AI-Legal-SkillsPL) | MIT (1.063 B) | **Polonia** · EMEA | Segundo activo polaco permisivo tras `kancelaria-lex` | 7 |
| [TaylorLegalEngineering/deposition-contradiction-analysis](https://github.com/TaylorLegalEngineering/deposition-contradiction-analysis) | MIT (1.086 B) | North America | Contradicciones en actas de deposición, salida citada a línea | 2 |
| [noamrazbuilds/legal-hold-manager](https://github.com/noamrazbuilds/legal-hold-manager) | MIT (1.090 B) | North America | **Primer activo de *legal hold*** de la KB: la obligación anterior al e-discovery | 1 |
| [Mermiges/depo-summarizer](https://github.com/Mermiges/depo-summarizer) | MIT (1.070 B) | Global | Resumen de deposición **con LLM local** (testimonio bajo juramento no sale del despacho) | 0 |
| [crowaltz24/DepoIndex](https://github.com/crowaltz24/DepoIndex) | MIT (1.062 B) | Global | Índice por temas y testigos para preparar juicio | 0 |
| [juraj-jumic/eidas-validator](https://github.com/juraj-jumic/eidas-validator) | MIT (1.068 B) | **UE** · EMEA | Validación eIDAS **en lenguaje llano** sobre la capa `pyHanko`/DSS | 0 |

### 🧮 Censo de este pase

- **19 direcciones verificadas** antes de escribir: 19/19 existen (`ls-remote` refs > 0), **0
  archivadas**, 19/19 con licencia leída byte a byte.
- **Checksum de licencias (932-G1), 19/19 coherente:** banda MIT **1.062–1.090 B** (12 casos),
  Apache-2.0 **11.317 B**, GPL-3.0 **35.149 B**, AGPL-3.0 **34.523 B**, **LGPL-2.1 26.530 B
  (banda nueva, primer caso de esta KB)**, EUPL-1.2 **13.832 B (banda nueva)**, Unlicense **1.211 B
  (banda nueva)**.
- **Un caso de título engañoso:** `DepoIndex/LICENSE.md` empieza en `Copyright (c) 2025` **sin** la
  línea `MIT License`; cuerpo MIT íntegro. El clasificador acertó, el título engaña.
- **0 filas de cabecera como dato, 0 placeholders, 0 columnas descuadradas** (barrido `G-L11`:
  **142 bloques de tabla, 0 defectos**).

### 🔌 Canales: una pérdida nueva que afecta a todo lo regulatorio

`curl -sI github.com` sigue devolviendo **403 para todo** (ciego, como en los pases 6–8). **Nuevo:
`WebFetch` a fuentes legales primarias falla con `ENOTFOUND`** — `boe.es` y
`edomex.quadratin.com.mx` están fuera de los dominios permitidos de la sesión. ⚠️ **Por tanto las
normas citadas en `intel/` de este pase están verificadas por UN canal (el índice de búsqueda) y NO
contra el texto oficial. Se publican marcadas.**

---

## 🆕 2026-11-22 (pase 8) — el caudal **no estaba seco**: estaba en un plano que esta KB nunca consultó

**Tres agentes MIT nuevos, los tres en facturación legal, y los tres creados en las últimas 12
semanas:** `billcheck` (2026‑11‑19, hace **tres días**), `aderant-legal-billing` (2026‑11‑06),
`billing-lint` (2026‑08‑31). Los tres con **0★**.

### 🔴 Y eso refuta una tendencia que esta KB publicó y confirmó tres pases seguidos

`T-P5-1` dice, con medición: *«el caudal de activos legales nuevos se ha secado»* — `legal AI
created:>2026-09-01 stars:>=40` → 4 repos; `legal AI created:>2026-08-01 stars:>=25` → 10, de los
que 0 eran incorporaciones netas. Medido otra vez hoy, sigue siendo cierto. **Y aun así el caudal
no estaba seco.**

Las dos consultas comparten dos supuestos que no son del ecosistema, sino del instrumento:

1. **El término `legal`.** Un repo que implementa LEDES 1998B no necesita decir «legal»: el nombre
   del estándar ya lo dice. Filtrar por `legal` no mide pertinencia, mide **si el autor fue
   redundante**.
2. **Un umbral de estrellas.** `stars:>=25` elimina por definición a los tres hallazgos de hoy, que
   tienen cero. Es `G-L10` otra vez —filtro de precisión usado como filtro de cobertura— pero ahora
   con una causa añadida: en el plano de ingresos **no hay público que estrelle**. Quien factura
   horas no navega GitHub; el repo no tiene demo viral ni modelo que probar.

> 🔑 **La conclusión correcta, y hay que corregirla en los dos sitios donde está escrita:** lo que
> tres pases midieron no es *«el ecosistema legal dejó de producir»*, sino **«el vocabulario de esta
> KB dejó de producir»**. Una serie temporal estable es una propiedad del instrumento hasta que se
> cambia el instrumento. `T-P5-1` queda **acotada**, no retirada: es cierta *dentro del plano del
> producto jurídico*, y falsa fuera de él.

### 🔧 G-L17 — AÑADIR LA PALABRA DEL SECTOR AL NOMBRE DE UN ESTÁNDAR SECTORIAL **ES UN FILTRO, NO UNA ACLARACIÓN**

El hallazgo de método del pase, y se mide con tres llamadas:

| Consulta | `total_count` | ¿Aparece `billcheck`, el mejor activo (MIT)? |
|---|---|---|
| `LEDES` | 109.739 | ❌ sepultado — el tokenizador lo solapa con la familia `led` (`WLED` 19.102★, `FastLED` 7.539★) |
| **`LEDES invoice`** | **26** | ✅ **sí** — y con él `ruhee-g/LEDES98B`, `bkattenburg/ledes-invoice-generator`, `roipatents/CrispLEDES` |
| `LEDES legal billing` | 6 | ❌ **no** — y tampoco ninguno de los otros cinco |

La consulta que **el propio brief prescribe** (`{estándar} {industria} {función}`) devuelve el
conjunto más pequeño y **pierde el único activo permisivo de la categoría**. El punto óptimo es
`{estándar} + {sustantivo del artefacto}`: `LEDES` + `invoice`, no `LEDES` + `legal`.

> **Regla para las doce industrias, porque todas tienen estándares con esta propiedad:** *cuando el
> término de búsqueda es el nombre de un estándar sectorial, **no se le añade el nombre del
> sector**; se le añade el artefacto que el estándar describe.* Aplica igual a `HL7`/`FHIR` +
> *record* (salud), `ISO 20022` / `SWIFT MT` + *payment* (financiero), `EDIFACT` + *order*
> (retail), `IEC 61850` + *substation* (energía), `OpenTravel`/`NDC` + *booking* (viajes). Y el
> síntoma de que se ha caído en la trampa es exactamente el de hoy: **un `total_count` de un solo
> dígito que parece confirmar que la categoría no existe.**

### Agentes nuevos con señal real (verificados por tres canales: licencia byte a byte, `ls-remote`, `search/repositories`)

| Agente | Licencia | Por qué entra |
|---|---|---|
| [unhingedpanda/billcheck](https://github.com/unhingedpanda/billcheck) | MIT (1.080 B) | Único parser/constructor/validador **LEDES 1998B** permisivo. Cero dependencias de runtime. Validador local **por construcción**: sin endpoint de subida, sin analítica, servidor atado a `127.0.0.1`, CSP que bloquea conexiones salientes |
| [itsoumya-d/aderant-legal-billing](https://github.com/itsoumya-d/aderant-legal-billing) | MIT (1.071 B) | **Cuentas de terceros** — la salvedad que el pase 6 anotó entre paréntesis y nadie buscó. Libros de cliente que no pueden quedar en descubierto, WIP, tarifarios, export LEDES |
| [kirillsakhin/billing-lint](https://github.com/kirillsakhin/billing-lint) | MIT (1.070 B) | Linter determinista de pre-factura sobre CSV/XLSX/LEDES, **incluida validación de códigos UTBMS** |
| [oktopeak/mycase-mcp](https://github.com/oktopeak/mycase-mcp) | MIT (1.065 B) | Puente MCP al practice management que el despacho **ya paga**. 6★ |

### 🧪 Y un dato de ingeniería que vale más que los cuatro repos juntos

`billing-lint` documenta, en su propio README, por qué su arquitectura pone las reglas antes que el
modelo: **la revisión por LLM en lote es inconsistente** — *«el mismo defecto se marca en la entrada
3 y pasa callado en la entrada 47, y dos ejecuciones del mismo extracto se contradicen; revisar 400
entradas en un solo prompt lo empeora, no lo mejora»*.

> Es la primera afirmación **operativa y específica del sector** sobre no determinismo que entra en
> esta KB, y encaja con lo que el pase 3 ya había registrado por el lado de la calidad (la
> trazabilidad desplaza a la fluidez). En facturación el efecto es económico y directo: un defecto
> que pasa en la entrada 47 **se factura**, llega al cliente y vuelve como ajuste. De ahí el orden
> correcto: **reglas deterministas primero, modelo sólo donde cabe un juicio.**

### ⚠️ Lo que este pase NO midió, y hay que decirlo

- **Ningún activo del plano de ingresos está anclado en LATAM.** Se buscó (`LEDES`, `UTBMS`,
  facturación y cuentas de terceros) y no aparece ninguno con origen en la región. Ver `intel/market.md`
  para por qué el hueco importa **menos** de lo que parece y dónde está el trabajo real.
- **Los tres activos MIT tienen un solo autor y cero forks.** Son bases de referencia y de lectura,
  no proyectos con comunidad. Lo que se promete a un cliente es **el código leído**, no el mantenimiento.
- `billcheck` tiene **tres días de vida**. Se publica por función verificada (`P23`), con la fecha a
  la vista y sin ninguna afirmación sobre su continuidad.

## 🆕 2026-11-22 (pase 7) — el líder comercial publicó su banco de pruebas en MIT, y esta KB lo tenía perdido desde mayo

**`harveyai/harvey-labs` — Harvey LAB, «Legal Agent Benchmark». MIT (1.067 B byte a byte), 1.668★,
último commit 2026-11-12, 258 refs.** Lo publica **Harvey**, la compañía de 11.000 M USD que esta
KB usa como referencia del competidor cerrado. Contiene **2.010 tareas** sobre **24 áreas de
práctica + contratación in-house**, con rúbricas, **más el harness de ejecución** (sandbox,
adaptadores de Anthropic/OpenAI/Google/Meta/xAI, *grader* con juez LLM, informes y *sweeps*),
empaquetado como librería `lab-core`.

Lo relevante como *trending* no es la novedad —se lanzó en **mayo de 2026**— sino **la velocidad
y el hecho de que seis pases de esta KB no lo vieran**:

| Hito | Tareas | Fuente |
|---|---|---|
| Lanzamiento (mayo-2026) | >1.200 · 24 áreas · >75.000 criterios de rúbrica | anuncio de Harvey |
| Leaderboard de Mercor | 1.749 · +100.000 criterios | Mercor APEX |
| **Medido hoy (2026-11-22)** | **2.010** | badge del `README` del repo |

**+67% de tareas en seis meses.** Un benchmark que crece así es infraestructura mantenida.

### 🔴 Y el hallazgo que lo acompaña: la capa de evaluación que esta KB **sí** citaba estaba mal atribuida

`LegalBench` aparecía en tres ficheros como base de evaluación «MIT». **No lo es:** no tiene
fichero de licencia (5/5 → 404) y la licencia va **por tarea**. Enumeradas las 162: **124 CC BY
4.0, 4 MIT, 2 CC BY-SA, 30 NonCommercial y 2 sin concesión** ⇒ **32 tareas (19,8%) no son
utilizables en un entregable comercial**. Detalle, lista de exclusión por prefijo y receta
reproducible en `repos/foundations.md` y `compose/patterns.md` (`P26`).

### 🗑️ Candidatos descartados este pase, con la medición que lo justifica

| Candidato | Medición | Por qué no entra |
|---|---|---|
| [`sdpong/legal-debate-agents`](https://github.com/sdpong/legal-debate-agents) | **0★**, NOASSERTION, 2026-09-23 | Apareció en un agregador (Trendshift) como legal-AI trending. Sistema de debate multi-modelo con cadena de auditoría sobre reglas de disputas de la OMC: **temáticamente encaja**, pero **0 estrellas y sin concesión de licencia**. Se registra como candidato a re-test, no como fila. |
| `coasty-ai/coasty-legal-docket-research` | **422** en `search/repositories` | Citado por un agregador. 422 **no distingue** renombrado de inexistente, y no hay slug canónico que verificar. Sin segundo canal, no entra. |
| [`mattwang1230/legal-paper-framework-humanizer-zh`](https://github.com/mattwang1230/legal-paper-framework-humanizer-zh) | 53★, MIT, 2026-08-18 | MIT limpio, pero su función es **quitar «sabor AI» a artículos académicos de derecho en chino**. Es escritura académica, no trabajo jurídico: lo rechaza la puerta de relevancia `P15`. |
| [`cakho6179/AI_RAG_LEGAL`](https://github.com/cakho6179/AI_RAG_LEGAL) | 71★, **NOASSERTION**, 2026-08-10, **sin `description`** | Tracción real pero **sin descripción declarada**: no se puede afirmar qué hace. Candidato a auditar (mismo tratamiento que `Paparusi/legal-ai-agent`). |

> ⚠️ **Nota de método sobre los agregadores.** Tres de los cuatro candidatos de arriba llegaron por
> agregadores de *trending*, y **tres de los cuatro no pasaron la verificación**. El pase 6 añadió
> los agregadores como canal independiente y acertó; este pase mide su **precisión**: dan nombres
> útiles, y **la tasa de acierto es baja**. Son un canal de *cobertura*, nunca de *verdad*.

---

## 🆕 2026-11-21 (pase 6, 21:40 UTC) — cuatro MCP de fuentes oficiales LATAM que esta KB declaraba inexistentes, y el motivo del falso negativo

**El pase 5 cerró escribiendo qué faltaba hacer:** *«STILL PENDING: el hueco más citado de esta KB,
"no LATAM official-source MCP", nunca se buscó fuera de GitHub.»* Se buscó hoy. **El hueco no
existía.** Cuatro activos permisivos, licencia leída byte a byte, en **una sola búsqueda**:

| Activo | Licencia (leída) | País | Qué cubre | ★ |
|--------|------------------|------|-----------|---|
| [matematicsolutions/br-eli-mcp](https://github.com/matematicsolutions/br-eli-mcp) | Apache-2.0 (11.358 B) | 🇧🇷 Brasil | 8 APIs oficiales **sin clave**: Câmara, Congresso (+ publicación en DOU), `normas.leg.br`, **DataJud/CNJ**, **STJ**, **CARF**, **TST**, **TCU** | 4 |
| [mazulo/leis-mcp](https://github.com/mazulo/leis-mcp) | MIT (1.071 B) | 🇧🇷 Brasil | **1.218.990 normas** con fuente oficial y **avisos de revogação**; valida vigencia contra normas.leg.br + Senado | **71** |
| [ivancaron/jurismcp](https://github.com/ivancaron/jurismcp) | MIT (1.078 B) | 🇧🇷 Brasil | **Jurisprudencia**: STJ, STF, TST, TJES, **LexML** (`urn:lex`), **BNP/CNJ**, TNU, TRF4 | 2 |
| [BEG-lag/mcp-dof](https://github.com/BEG-lag/mcp-dof) | MIT (1.082 B) | 🇲🇽 **México** | **Diario Oficial de la Federación** sobre la **API oficial SIDOF**: ediciones diarias, decretos íntegros, FIX/UDIS/TIIE | **0** |

Y dos más del mismo barrido:

| Activo | Licencia (leída) | Por qué entra | ★ |
|--------|------------------|---------------|---|
| [daniel-filius/awesome-mcp-brasil](https://github.com/daniel-filius/awesome-mcp-brasil) | **CC0-1.0** (7.048 B) | Directorio auto-verificado de MCP y skills **de Brasil**: *Jurídico/Legislativo* **13 entradas**, Dados públicos 24, Fiscal 7, Pix 8, Eleições 7, Skills BR 5, Guias PT 6. **CC0 = dominio público: derivable para material de cliente sin atribución.** Es, además, **un canal de descubrimiento** que esta KB no tenía. | 0 |
| [rohasnagpal/legal-ai-skills](https://github.com/rohasnagpal/legal-ai-skills) | MIT (1.069 B) | **244 skills legales permisivas** bajo 17 especialistas + Managing Partner que enruta; *Jurisdiction Counsel* para India, EE. UU., RU y **Singapur (18 skills locales)**. Alternativa usable a `lawve-ai/awesome-legal-skills` (CC-BY-NC-ND, 966★). | **214** |

### 🔴 El hallazgo del pase: el fallo no fue de rigor, fue de **independencia de canal** (G-L12)

Esta KB escribió «verificado por los dos canales». Los dos canales eran `search/repositories`
(índice de GitHub) y lectura de `LICENSE` en `raw.githubusercontent.com` (ficheros de GitHub).
**Para descubrir, son un solo canal.** Dos consultas al mismo índice comparten su sesgo de idioma
y dan un falso negativo con la misma confianza que una.

Y la causa concreta **no es la tracción**: `leis-mcp` tiene **71★**, más que 9 filas que esta KB ya
recomendaba. Es el **idioma del sustantivo**: la KB buscó los *flujos* en portugués (*agente
jurídico*, *assistente*) pero las *fuentes* sólo en inglés. Faltaban `legislação`,
`jurisprudência`, `Diario Oficial`. Detalle completo y las dos reglas nuevas en `agents/top.md`
→ PASE 6.

### 🟡 Y el que se registra para que no se confunda con los cuatro

[mcp-dir/jusbrasil-mcp](https://github.com/mcp-dir/jusbrasil-mcp) (MIT, 1.093 B) es un **agregador
de terceros** — se describe como «alternativa a Escavador y Jusbrasil» — **no fuentes oficiales**.
Su posicionamiento lo pone primero en cualquier búsqueda de «MCP jurídico Brasil», así que un pase
futuro lo encontrará **antes** que a los oficiales. Para citación defendible no sirve. Nótese que
`jurismcp` hace esta misma distinción por su cuenta: marca Jurisprudencias.ai como agregador y lo
deja **opt-in**.

### ⚠️ Lo que este pase NO pudo medir, y hay que decirlo

- **Renombrados: no comprobados.** El oráculo que el pase 3 prescribió para toda la rotación
  (identidad de HEAD por `git ls-remote`) **devuelve 0 refs para todo en esta sesión**, y
  `search/repositories` responde **422**. Las 83 URLs resuelven, pero `raw` sigue redirects de
  renombrado ⇒ **vivas sí, comprobadas contra renombrado no.**
- **`pushed_at`: no medido.** Sin `search/repositories` no hay fecha de último commit para las
  filas nuevas; van con `n/d ⚠️` en vez de con una fecha inventada.
- ⇒ **Regla nueva:** el juego de canales **cambia entre sesiones**. Primera acción de cada pase:
  sondear cada canal con un par conocido-bueno / conocido-malo. Tabla comparativa pase 5 vs pase 6
  en `agents/top.md`.

### ✅ Integridad

83/83 URLs resuelven · 86→88 bloques de tabla, **0 defectos** (`P22` aguanta) · 7/7 lecturas de
licencia dentro de banda del checksum 932-G1 · 0 filas repintadas por deriva de estrellas
(anti-churn del pase 5) · append-only respetado.

## 🆕 2026-11-21 (pase 5, 01:38 UTC) — tres agentes MIT nuevos, y el hueco que esta KB declaraba abierto estaba cerrado desde el 1 de noviembre

**Quinto pase sobre `legal` en 28 horas** (22:01, 22:55, 00:01, 00:53 y este). Los cuatro anteriores
no avanzaron `rotation.json`, así que la rotación reincidió cinco veces en la misma industria.
**Corregido en este pase.** Consecuencia metodológica: las métricas tenían **una hora** de vida, así
que este pase **no las reescribió** — las midió, confirmó que no había deriva, y gastó el
presupuesto en lo que faltaba.

### 📏 Primero, la medición que justifica no haber reescrito nada

Barrido completo de las **75 URLs de GitHub** de la KB por `search/repositories`:

| Resultado | Cuenta |
|---|---:|
| Resuelven con metadatos frescos | **72** |
| Devuelven 422 (y los 3 son los renombrados ya documentados: `microsoft/presidio`, `JSv4/OpenContracts`, `lowtidebuild/contract-review-agent`) | **3** |
| Filas de la tabla actual con deriva de estrellas **> +1** | **0** |
| Repos marcados `archived` | **0** |

⇒ **Confirma las mediciones del pase 4 una hora después.** La deriva máxima observada en filas
vigentes fue **+1★** (6 filas). Reescribir 6 números para sumar 1 estrella cada uno habría sido
churn: *un pase que sólo repinta cifras frescas no añade información, y oculta que no añadió nada.*

### Agentes nuevos con señal real (los tres MIT, verificados por los dos canales)

| Agente | Repo | Licencia (leída) | Región | Por qué entra | Stars |
|---|---|---|---|---|---:|
| **kancelaria-lex** | [AI4CharityPL/kancelaria-lex](https://github.com/AI4CharityPL/kancelaria-lex) | **MIT** (1.069 B) | **Polonia** · EMEA | **El mejor activo del pase.** Localidad **impuesta por arquitectura** (4 segmentos Docker, 3 con `internal: true`: no hay ruta a la pasarela) + **integridad de cita por construcción** (reconstrucción del texto desde el documento fuente y comparación **carácter a carácter**). Declara **0 citas inconsistentes con la fuente en todas las corridas** y >80% de precisión, contra el **17–34%** de fabricación de las comerciales. | 60 |
| **Kourti Legal** | [boyeesu/Kourti](https://github.com/boyeesu/Kourti) | **MIT** (1.069 B) | **Nigeria** · EMEA | **Cierra el hueco de practice management permisivo** y es el **primer activo africano** de esta KB. 524 refs, React+Node+PostgreSQL, CI, self-hosting documentado. ⚠️ 1★. | 1 |
| **legal-agent-workshop** | [meta-models/legal-agent-workshop](https://github.com/meta-models/legal-agent-workshop) | **MIT** | Global | **Enablement ejecutable**: construye un agente legal y luego **la capa de verificación que corre FUERA del control del agente** (checklist contra verdad de base + reglas del memo), con rechazos, escalado y **firma del abogado**. Caso de trabajo incluido. | 73 |

### 🔴 El hallazgo del pase: el pase 4 declaró inexistente un repo que existe, y el hueco llevaba 20 días cerrado

El pase 4 escribió, en negrita: *«**«Kourti Legal» no existe.** (…) **No hay tal repo.**»* — citando
a la vez el slug correcto, `boyeesu/Kourti`, y su licencia MIT. **El repo existe desde antes del
1-nov-2026.** Lo que el pase 4 midió fue **1★**, y de ahí concluyó inexistencia.

| Canal | Qué dice de `boyeesu/Kourti` |
|---|---|
| Contador de estrellas | 1★ ⇒ *parece* nada |
| `git ls-remote` | **524 refs**, ramas de release y de remediación CodeQL ⇒ código real |
| `raw` + bytes | MIT, **1.069 B** ⇒ licencia genuina |
| README | matters, documentos, clientes, plazos; React+Node+PostgreSQL; `docker compose`; `SECURITY.md` |

⇒ **G-L10, y aplica a toda la rotación:** las estrellas y la `description` son filtros de
**precisión**, no de **cobertura**. Usarlos para decidir *qué mirar* produce falsos negativos
silenciosos; usarlos para *declarar un hueco* convierte un falso negativo en una conclusión
publicada. **Todo hueco de la forma «no existe X permisivo» debe releerse como «no existe X
permisivo con señal social».** El gate de pertinencia **P15** de esta KB **rechaza** a `Kourti`,
porque el repo no tiene `description` ni `topics`: el control más citado de esta KB es el que lo
habría descartado.

### 🧮 Dos corroboraciones del checksum de licencias (932-G1), una por cada lado de la regla asimétrica

| Repo | Licencia declarada | Bytes | Lado de la regla | Qué se encontró al leerla |
|---|---|---:|---|---|
| [OpenSignLabs/OpenSign](https://github.com/OpenSignLabs/OpenSign) | GitHub: `NOASSERTION` | **35.051** | **por encima** de la banda AGPL (~34.500) ⇒ «compuesta» | ✅ **Compuesta**: AGPL-3.0 + carve-out de `apps/OpenSignServer/cloud/customRoute` + terceros |
| [mayan-edms/Mayan-EDMS](https://github.com/mayan-edms/Mayan-EDMS) | GitHub: `NOASSERTION` | **586** | **muy por debajo** de la banda Apache (11.300–11.400) ⇒ «puntero, sigue el puntero» | ✅ **Puntero Apache-2.0** genuino. **GitHub se equivoca; la regla acierta.** |

**La regla predijo el contenido de los dos ficheros antes de abrirlos, y en los dos casos corrigió
la clasificación de GitHub.** Vale la pena repetirlo porque es el lado útil: `NOASSERTION` **no**
significa «sin licencia», significa «el clasificador no pudo».

### ⚠️ Un no-hallazgo que sigue haciendo falta registrar: la desinformación sobre `openclaw` ya está indexada

El pase 3 descartó `openclaw` como proyecto **no legal** (colisión de substring: «openc-**law**»).
Hoy, una búsqueda de «github trending legal AI 2026» devuelve un artículo de prensa tecnológica que
afirma que **openclaw es un proyecto de legal AI open source que desbancó a React como repo más
estrellado de GitHub**. **Es falso en la parte legal.** ⇒ El descarte del pase 3 no sólo sigue
vigente: **ahora hay una fuente indexada que empujaría a cualquier pase futuro a readoptarlo.**
El gate de pertinencia P15 se queda.

---

## 🆕 2026-11-21 (pase 4) — las 7 filas del pase 3 resisten la auditoría, y aparece un modo de fallo que los tres controles de esta KB no ven

**Este pase audita al pase 3, que a su vez auditaba al pase 2.** Y encuentra la asimetría
estructural de la rotación: **cada pase revalida al anterior y publica sin revalidar lo que añade.**
Las **7 filas nuevas del pase 3 no las había comprobado nadie.** Comprobadas hoy por los dos
canales: **7/7 confirmadas, 0 errores de dato.** Primer pase de esta KB que audita y no corrige
nada — la señal de que el método de dos canales ya está estabilizado.

### 🔴 Lo que sí aparece: *embudo de venta* (G-L8)

`zubair-trabzada/ai-legal-claude`, **1.852★**, era *«el segundo repo de agente legal más estrellado
tras `claude-for-legal`»*. Su `description` **termina en** *«If you want to learn how to sell this
to real businesses, check out the **Skool community**»*: **el repo es el gancho de captación de una
comunidad de pago.** Sin fichero de licencia, 8 meses sin commits.

**Lo que esto obliga a cambiar:** el embudo **pasa los tres controles que esta KB ya tiene**
(existencia ✓, pertinencia ✓ —habla de contratos y NDAs en sus propias palabras—, estrellas ✓).
Falta un **cuarto**: *¿por qué tiene estas estrellas?* ⇒ Leer la `description` **completa** buscando
llamada a la acción comercial; el patrón firma es **estrellas altas + sin licencia + dormido**.
**No tiene nada de legal: aplicar en todas las industrias de la rotación.**

### Mediciones del pase (todas por `search/repositories` + lectura de LICENSE)

| Repo | Medido hoy | Cambio desde el pase 3 |
|------|-----------|------------------------|
| `anthropics/claude-for-legal` | Apache-2.0, **10.054★**, 2026-11-19 | sin cambio |
| `stella/stella` | Apache-2.0 (11.358 B ✓ banda), ★282, **`pushed_at` 2026-11-21** | **commit de hoy otra vez** — segundo día consecutivo |
| `open-legal-products/mike` | AGPL-3.0, **4.504★**, 2026-11-19 | sin cambio |
| `Lethe044/hermes-legal` | MIT, ★26, 2026-10-10 | **dato nuevo**: corre con *free tiers* de Groq/Gemini **o totalmente offline, sin API key** |
| `Paparusi/legal-ai-agent` | MIT, ★214, 2026-03-21 | **`description` vacía confirmada por API**: la cautela del pase 3 era correcta |
| `CSlawyer1985/contract-review-pro` | **NONE**, ★311, 2026-08-14 | sin licencia confirmado |
| `FuturixAI…/Prism-Legal-OS` · `JustVugg/judicex` | AGPL-3.0 ★226 · Apache-2.0 ★69 🪦 | sin cambio |

**Ningún agente legal nuevo relevante entró esta hora.** Las consultas globales de agentes
devolvieron **listas de agentes de propósito general** (OpenClaw, OpenHands, CrewAI, LangChain,
OpenCode) — el mismo ruido de categoría que el pase 3 nombró como *blanqueo de categoría* (G-L5).
**Se registra como medición, no como ausencia de búsqueda.**

## 🆕 2026-11-21 (pase 3) — los cuatro laboratorios frontera ya tienen vertical legal, y el repo legal nuevo más estrellado no tiene licencia

**Este pase es una auditoría del pase 2, no una reescritura.** Las 33 filas del pase 2 se
revalidaron una por una (★, `pushed_at`, `archived`, licencia byte a byte) y **se confirman**, con
desviación máxima de +1★. Lo que cambia son **un slug muerto, un diagnóstico de método y tres
campos de una fila** — más 7 filas nuevas. Detalle en `agents/top.md`.

### 🔴 El movimiento de mercado del pase: cuatro verticales legales en seis meses

| Producto | Lab | Fecha | Forma |
|----------|-----|-------|-------|
| **Claude for Legal** | Anthropic | **2026-05-12** | Suite de skills/plugins + despliegue por Managed Agents API. **Y es el único con repo open source: `anthropics/claude-for-legal`, Apache-2.0, 10.054★.** |
| **Gemini Enterprise for Legal** | Google Cloud | **2026-08-25** (preview) | Plataforma gobernada. Clientes de lanzamiento: Cleary, Freshfields, Weil, Williams & Connolly. Integra iManage, NetDocuments, DocuSign, Everlaw, RelativityOne, HighQ, **CourtListener**, Harvey, Legora. |
| **Astra for Law** | OpenAI | **sep-2026**, GPT-6 Astra → hoy GPT-6.2 | Abierto a **todos los clientes de ChatGPT Enterprise** (ampliación de ~18-nov-2026). Reclama la mejor puntuación en un benchmark de agentes legales **de Harvey** — es afirmación de parte, no resultado independiente. |
| **Copilot for Legal** | Microsoft | **oct-2026** | **20+ skills legales dentro de Word** y Cowork: revisión de contratos, redacción, seguimiento de obligaciones. |

**Los cuatro tienen la misma arquitectura:** un paquete de *skills/agentes legales* + un juego de
*conectores* hacia los productos que el abogado ya usa. **Ninguno trae corpus jurisdiccional
propio.**

⇒ **Consecuencia directa para Globant, y es la lectura comercial más importante del pase:**
«construimos un asistente legal» **dejó de ser diferenciador en seis meses** — los cuatro
laboratorios lo regalan con la licencia de empresa. Lo que **no** traen, y es exactamente donde
están los activos verificados de esta KB: **fuentes oficiales por jurisdicción** (`korean-law-mcp`,
`mcp-legal-it`, `ayunis-legal-mcp`, `opencaselaw`, `devnors-data-mcp`, `mcp-taiwan-legal-db`),
**despliegue self-hosted con residencia de datos** (`CaseCite`, `doc-haus`, `stella`) y **derecho
no anglosajón**. Ver `intel/market.md` → posicionamiento.

> 📌 **Dos señales dentro de la tabla que conviene no pasar por alto.**
> 1. **Google integra `CourtListener`** — un proyecto AGPL-3.0 de esta misma KB — como conector de
>    primera clase. El corpus abierto ya no es «la alternativa barata»: es **infraestructura dentro
>    del producto del hiperescalador.**
> 2. **Microsoft mete 20+ skills legales dentro de Word.** Esta KB sostiene desde el primer pase
>    que *el canal decisivo es Word*; ahora el canal lo ocupa Microsoft en persona. La contraparte
>    permisiva de la KB (`Vaquill-AI/ms-word-addin`, Apache-2.0, 81★) pasa de «cierra un hueco» a
>    **«compite con el dueño del procesador de textos»**: sigue siendo la opción correcta cuando el
>    cliente necesita control del add-in y de los datos, no cuando sólo quiere la función.

### Agentes nuevos con señal real (verificados por los tres canales)

| Agente | Licencia (leída) | Región | Señal | Stars |
|--------|------------------|--------|-------|-------|
| [stella/stella](https://github.com/stella/stella) | Apache-2.0 (11.358 B) | Global | Workspace legal permisivo **con commit de hoy**, bajo cuenta de organización. El candidato vivo del pase. | 282 |
| [FuturixAI…/Prism-Legal-OS](https://github.com/FuturixAI-and-Quantum-Works/Prism-Legal-OS) | AGPL-3.0 ⚠️ (34.523 B) | India · APAC | Contratos + research + litigio en un sistema. 2.º activo legal de India en la KB. | 226 |
| [JustVugg/judicex](https://github.com/JustVugg/judicex) | Apache-2.0 (11.357 B) | Global | «Respuestas verificables» y redacción fundada en evidencia — el vocabulario de la tendencia dominante, permisivo. 🪦 6 meses dormido. | 69 |
| [Lethe044/hermes-legal](https://github.com/Lethe044/hermes-legal) | MIT (1.065 B) | Global | Puntúa riesgo y **emite recomendación de firmar/negociar**: la decisión de negocio como salida, no el análisis. | 26 |

### 🔴 Y la advertencia del pase: ~2.500★ de material legal nuevo sin licencia

Los tres repos legales **nuevos** con más tracción **no tienen fichero de licencia** (verificado
por dos canales, cinco nombres de fichero):
`zubair-trabzada/ai-legal-claude` (**1.852★**), `Ramseygithub/ai-legal-compliance-assistant` (342★)
y `CSlawyer1985/contract-review-pro` (311★). Sin licencia expresa el default es **todos los
derechos reservados**. Los tres son *skills/prompt packs*, no librerías: **el formato nuevo del
sector trae un déficit sistemático de licencia**, y las estrellas no miden adoptabilidad.
Detalle y regla operativa en `agents/top.md`.

### ⚠️ Y un no-hallazgo que importa igual: `openclaw` NO es un proyecto legal
Un medio de este mes describe `openclaw/openclaw` como *«proyecto open source de AI legal»* y el
repo más estrellado de GitHub. **Existe, es MIT y tiene 394.928★ — las tres comprobaciones pasan
limpias — y no es legal**: su propia descripción es *«The AI that really does things. Any OS. Any
Platform. The lobster way. 🦞»*, sin un solo término jurídico. **Queda registrado como rechazo
explícito** para que un pase futuro no lo «descubra» por las estrellas. La verificación de
existencia no detecta errores de pertinencia: ver G-L5 en `agents/top.md` y **P15** en
`compose/patterns.md`.

---

## 🆕 2026-11-20 (pase 2) — el clúster por jurisdicción se vuelve medible, y dos licencias mienten

**Qué cambió respecto al pase de hace unas horas:** aquel pase cerró con la frase *«el patrón de
producto del año es la plantilla por jurisdicción»* y contaba 6 activos de ese tipo. Hoy, con el
mismo canal de búsqueda pero consultas por **`legal mcp server`** en vez de por nombre de agente,
el recuento es **13**. La tendencia no era una lectura: es un clúster, y tiene una forma repetida.

### Agentes con señal real esta semana

| Agente | Licencia (leída) | Región | Señal | Stars |
|--------|------------------|--------|-------|-------|
| [awesome-legal-skills](https://github.com/lawve-ai/awesome-legal-skills) | 🔴 CC-BY-NC-ND 4.0 (19.122 B) | Global | El índice de skills legales más grande que existe — **y no se puede usar**. Ver correcciones. | **966** |
| [devnors-data-mcp](https://github.com/DevnorsAI/devnors-data-mcp) | MIT (1.064 B) | APAC (CN) | Primer acceso MCP a sentencias, normativa y registro mercantil chinos en esta KB. Creado jul-2026. | 796 |
| [tw-legal-rag](https://github.com/aa0101181514/tw-legal-rag) | ⚠️ ELv2 (4.044 B) | APAC (TW) | 22,8 M de sentencias taiwanesas **con verificación de cita incorporada**. Licencia cambiada en v2. | 350 |
| [mcp-taiwan-legal-db](https://github.com/lawchat-oss/mcp-taiwan-legal-db) | MIT (1.092 B) | APAC (TW) | La alternativa limpia a la anterior, misma jurisdicción. | 234 |
| [legal-research-skill](https://github.com/Golden2002/legal-research-skill) | MIT (1.066 B) | APAC (CN) | Agent Skill de búsqueda normativa para Cursor / Claude Code / OpenCode. | 168 |
| [contract-review](https://github.com/xiaodingfeng/contract-review) | MIT (1.069 B) | APAC (CN) | Revisión de contratos en chino con **OnlyOffice** y puntos de revisión configurables. | 168 |
| [legal-skills-open](https://github.com/ThomasMoreAI/legal-skills-open) | Apache-2.0 (11.314 B) | Global · 54 jurisd. | **18.000+ skills, 410+ plugins — y cobertura LATAM real.** Refuta un hueco declarado. | 141 |
| [due-diligence-agents](https://github.com/zoharbabin/due-diligence-agents) | Apache-2.0 (10.762 B) | Global | 13 agentes sobre el data room en 9 dominios, **cruzando legal con financiero y citando**. | 139 |
| [ayunis-legal-mcp](https://github.com/ayunis-core/ayunis-legal-mcp) | MIT (1.070 B) | EMEA (DE) | Códigos legales alemanes por MCP. Complemento de fuentes a los flujos de `claude-fuer-deutsches-recht`. | 91 |
| [doc-haus](https://github.com/sure-scale/doc-haus) | **GPL-3.0** ⚠️ (35.149 B) | Global | Redline local con tracked changes en Word. Rama **`dochaus`**, no `main`. | 83 |
| [ms-word-addin](https://github.com/Vaquill-AI/ms-word-addin) | Apache-2.0 (11.340 B) | Global | Revisión de contratos **dentro de Word** con licencia permisiva. | 81 |
| [opencaselaw](https://github.com/jonashertner/opencaselaw) | **MIT + CC0 datos** (1.069 B) | EMEA (CH) | **El activo del pase.** 1M+ sentencias suizas, grafo de citas de 10M aristas, 42 tools MCP, commit de hoy. | 80 |
| [italia-mcp-servers](https://github.com/bsab/italia-mcp-servers) | MIT (1.069 B) | EMEA (IT) | Catálogo de MCP italianos (datos públicos, legal-tech, PA). | 78 |
| [bettercallclaude](https://github.com/fedec65/bettercallclaude) | **AGPL-3.0** ⚠️ | EMEA (CH) | Plugin de práctica jurídica suiza. Par natural de `opencaselaw`. | 47 |
| [us-legal-mcp](https://github.com/JamesANZ/us-legal-mcp) | MIT (1.071 B) | NA (US) | Legislación federal estadounidense por MCP. | 39 |

**15 filas, las 15 verificadas hoy por API de búsqueda + lectura byte a byte del LICENSE.
0 placeholders.**

### Correcciones registradas este pase

1. 🔴 **`awesome-legal-skills` no es permisivo: es CC-BY-NC-ND 4.0.** La API dice `NOASSERTION`;
   el fichero dice NonCommercial **y** NoDerivatives. Un engagement de cliente es uso comercial y
   adaptar una skill a su jurisdicción es una obra derivada: **las dos cosas que haría Globant
   están prohibidas.** Con 966★ y nombre `awesome-*`, es la trampa de licencia más probable de
   toda esta KB.
2. ⚠️ **`tw-legal-rag` se relicenció a mitad de su historia.** LICENSE de 4.044 B que **empieza
   mencionando MIT** (así que un `grep` lo aprueba) y resulta ser **Elastic License 2.0**, con
   nota explícita: *MIT se mantiene sólo hasta v1.2.2*. **Modo de fallo nuevo para esta KB: la
   licencia depende del tag, no del repo.** Regla adoptada: verificar la licencia **en la versión
   que se va a fijar**.
3. 🟡 **Hueco LATAM parcialmente refutado — error propio, de hace unas horas.** `agents/top.md`
   afirmaba en negrita *«No existe ninguno para Brasil ni México»*. `legal-skills-open` tiene
   **Brasil 15 plugins** (9.ª jurisdicción del repo, por delante de Francia, UK, Italia y España),
   Argentina 2, México 2, Colombia 1, Perú 1, Rep. Dominicana 1. **Causa del error: se buscaron
   repos de *origen* LATAM y no cobertura LATAM *dentro de* repos globales.** Corregido en
   `agents/top.md` y en `intel/market.md`.
4. **El clúster por jurisdicción pasa de 6 a 13 activos.** Hoy hay MCP de fuentes oficiales para
   EE. UU., Alemania, Suiza, Italia, Taiwán (×2) y Corea; más flujos para España, India y China.

### Hueco declarado — el que queda, y es más preciso que el anterior

🔴 **No existe ningún servidor MCP de fuentes legales oficiales para ninguna jurisdicción LATAM.**
Verificado por los dos canales. El hueco **cambió de forma**: no es «LATAM no tiene nada» (falso,
hay flujos Apache-2.0), es **«LATAM no tiene fuentes»**. Es un hueco mejor, porque la arquitectura
a copiar ya está probada dos veces: `opencaselaw` (26 cantones, 3 idiomas, CC0) y `korean-law-mcp`
(42 APIs oficiales).

🗄️ *Nota de histórico: la sección de abajo es el primer pase del 2026-11-20, conservado íntegro.*

## 2026-11-20 (pase 1) — el líder de la categoría estaba ausente, y dos slugs eran obsoletos

**Qué cambió respecto al pase anterior:** el pase del 2026-11-04 verificó licencias byte a byte
pero creyó que **la API de GitHub estaba bloqueada**. No lo está. Reprobada hoy, aportó lo que la
lectura de `raw` no puede ver: `archived`, `pushed_at` y la **existencia canónica del slug**.
Resultado: **1 agente líder que faltaba, 2 renombrados, 1 repo muerto y 4 dormancias**, todo
invisible para el método anterior.

### Agentes con señal real esta semana

| Nombre | Repo | Licencia (leída) | Por qué importa | Stars | Último commit |
|--------|------|------------------|-----------------|-------|---------------|
| **Claude for Legal** | [anthropics/claude-for-legal](https://github.com/anthropics/claude-for-legal) | Apache-2.0 | 🥇 **EL HALLAZGO DEL PASE.** Suite de plugins para flujos legales (in-house, privacidad, corporativo, laboral, litigio, regulatorio, gobernanza AI, IP, clínicas). Permisiva, mantenida y con dos vías de despliegue: plugin de Claude Code/Cowork **o** Managed Agents API. **30× lavern, y esta KB no la tenía en ningún fichero.** | **10.054** | 2026-11-19 |
| mike | [open-legal-products/mike](https://github.com/open-legal-products/mike) | ⚠️ AGPL-3.0 | De «—» a **4.504★**: la plataforma legal AI open source más grande que existe. Primera publicación 29-abr-2026 ⇒ **todo ese crecimiento es de siete meses.** Licencia bloqueante para SaaS cerrado: sirve de benchmark competitivo, no de base. | **4.504** | 2026-11-19 |
| Korean Law MCP | [chrisryugj/korean-law-mcp](https://github.com/chrisryugj/korean-law-mcp) | MIT (1.062 B) | 🇰🇷 **El mayor MCP legal que existe** y el primer activo APAC de peso de esta KB. Las **42 APIs oficiales del 법제처** en 10 herramientas, y **contraste de las citas del LLM contra el texto original**. En npm y en el MCP Registry. | **2.904** | 2026-11-20 |
| Claude für deutsches Recht | [Klotzkette/claude-fuer-deutsches-recht](https://github.com/Klotzkette/claude-fuer-deutsches-recht) | Apache-2.0 | 🇩🇪 **Primer activo EMEA de peso de esta KB**, que declaraba no haber encontrado ninguno. Plugins, skills y prompts para la práctica alemana, con **Testakten** (expedientes ficticios) para ensayar sin datos reales. README de 115.817 B. | **1.866** | 2026-11-20 |
| CaseCite | [thomasunise/casecite](https://github.com/thomasunise/casecite) | Apache-2.0 | Legal RAG self-hosted **BYOK y sin telemetría**: cada afirmación contrastada contra su pasaje, deep research sobre corpus propio + CourtListener, pipeline de contratos con redline y **revisión tabular de cientos de contratos** con cada valor atado a su pasaje. Lo más cercano a lo que esta KB describe como producto ideal. | 286 | 2026-11-05 |
| LawGlance | [lawglance/lawglance](https://github.com/lawglance/lawglance) | Apache-2.0 | 🇮🇳 Asistente legal RAG libre. Primer activo de India en esta KB. | 343 | 2026-09-21 |
| Claude para Abogados | [betobetico/claude-para-abogados](https://github.com/betobetico/claude-para-abogados) | Apache-2.0 | 🇪🇸 Adaptación declarada de `claude-for-legal` al derecho **español y de la UE**: 20 módulos, 100 skills, 17 agentes. **Prueba de que la plantilla por jurisdicción se replica.** ⚠️ Es España (EMEA), **no LATAM**. | 49 | 2026-09-30 |
| mcp-legal-it | [capazme/mcp-legal-it](https://github.com/capazme/mcp-legal-it) | Apache-2.0 | 🇮🇹 MCP + plugin para derecho italiano, 200+ herramientas con statutes verificados. Pequeño pero real. | 33 | 2026-11-18 |

**8 agentes con señal. No se rellena la tabla hasta un número redondo.**

### Correcciones registradas este pase

1. ⚠️ **LA API DE GITHUB NO ESTÁ BLOQUEADA.** Esta KB lo afirmaba en tres ficheros. Reprobada hoy:
   `gh api -X GET search/repositories -f q='repo:<owner>/<name>'` devuelve existencia, SPDX,
   estrellas, `archived`, `pushed_at` y rama en **una sola llamada**. Lo que sí está bloqueado:
   `gh api repos/<owner>/<name>` (fuera de scope) y `curl` sobre `github.com` (403 del proxy).
   **Un canal declarado bloqueado por un pase anterior se vuelve a probar, nunca se hereda.**
2. ⚠️ **DOS RENOMBRADOS.** `microsoft/presidio` → **`data-privacy-stack/presidio`** (11.989★;
   probado con `LICENSE` idéntico de 1.084 B y MD5 `edb1b1745226` en ambos slugs) y
   `JSv4/OpenContracts` → **`Open-Source-Legal/OpenContracts`** (1.550★, coincide con el «1.5k★»
   que la KB atribuía al slug viejo). **Firma, idéntica en ambos:** `repo:` da **422** mientras
   `raw` sobre el slug viejo da **200** (GitHub sirve por redirección). Con sólo `raw` el
   renombrado es invisible; con sólo la API el repo parece borrado.
   **Tasa medida: 2 renombrados + 1 muerto en 31 URL ≈ 1 incidencia por 10 repos.**
3. ⚠️ **`TheAtticusProject/cuad` ESTÁ MUERTO**, no sólo sin licencia como se publicó. `repo:` da
   422 y `raw` da 404 en `main`, `master` y `HEAD`. El descarte era correcto por la razón
   equivocada.
4. ⚠️ **CUATRO DORMANCIAS NO DECLARADAS**, medidas por primera vez porque `pushed_at` nunca se
   había consultado: Blackstone **28 meses**, lawyer-llama **27**, DISC-LawLLM **18**,
   fuzi.mingcha **16**. Los dos últimos eran, textualmente, «los dos activos de APAC» de esta KB.
   Siguen sirviendo como modelos y corpus; **no son proyectos vivos.**
5. ⚠️ **«Kourti Legal» NO EXISTE.** Una fuente lo describía como practice management legal **MIT y
   self-hostable**, exactamente el hueco que esta KB declara. Buscado: `boyeesu/Kourti` (MIT, 1★),
   `kourti2026/kourti` (0★) y cuatro cuentas homónimas sin relación. **Un candidato que cerraría
   el hueco de la KB merece verificación nominal antes de celebrarlo.**
6. ⚠️ **Estrellas medidas por primera vez** en filas que la KB publicaba con «—»:
   claude-legal-skill **518**, DISC-LawLLM **961**, fuzi.mingcha **401**, mike **4.504**.

### Hueco declarado — y uno cerrado

- ✅ **CERRADO: «no hay agentes legales de origen EMEA ni APAC».** El pase anterior lo declaró.
  **Era un artefacto de búsqueda:** las búsquedas se hicieron en inglés sobre blogs y listicles.
  El canal `topic:legal-ai` / `topic:legal-tech` de GitHub devuelve de inmediato activos alemanes,
  italianos, coreanos, vietnamitas, taiwaneses, indios y chinos. **Un hueco hallado en blogs no es
  un hueco de mercado hasta buscarlo en el índice de la plataforma.**
- 🔴 **ABIERTO Y CONFIRMADO: ningún agente legal open source de origen LATAM con señal.** Medido
  hoy con vocabulario es/pt (`juridico IA agente contratos`, `direito juridico IA LGPD brasil`,
  `derecho legal IA abogados español`, `jurisprudencia IA busqueda legal`): todo lo hallado está
  entre 0 y 3★. ⚠️ Y el único activo en castellano con tracción, `claude-para-abogados`, es
  **derecho de España**. Contarlo como LATAM sería un error de etiquetado con consecuencias.

---

## 🗄️ Histórico de pases anteriores

## 2026-11-04 — primer pase con verificación de licencia byte a byte

**Qué cambió respecto al histórico:** el pase anterior (2026-07-02) era salida de pipeline
automático sin verificación. Este pase comprobó cada repo con `git ls-remote --symref` y **leyó
cada LICENSE** desde `raw.githubusercontent.com`. Resultado: 1 URL muerta, 1 licencia mal
atribuida por fuentes secundarias y 3 repos de industria equivocada.

### Agentes con señal real esta semana

| Nombre | Repo | Licencia (leída) | Por qué importa | Stars |
|--------|------|------------------|-----------------|-------|
| ContextGem | [shcherbak-ai/contextgem](https://github.com/shcherbak-ai/contextgem) | Apache-2.0 | Extracción tipada **con cita al párrafo**; lee todos los párrafos en vez de hacer chunking por retrieval → no se pierde la cláusula rara. Backend de lectura: Docling. | 2.1k |
| OpenContracts | [JSv4/OpenContracts](https://github.com/JSv4/OpenContracts) | **MIT** | "DMS for the agentic world". Se reposiciona de gestor documental a plataforma de *document intelligence*. | 1.5k |
| lavern | [AnttiHero/lavern](https://github.com/AnttiHero/lavern) | Apache-2.0 | 67 agentes con **human gates obligatorios** + verificación de 10 pasos. El patrón, más que el código. Subió de 267★ (jul) a **320★**. | 320 |
| contract-review-agent | [lowtidebuild/contract-review-agent](https://github.com/lowtidebuild/contract-review-agent) | Apache-2.0 | Pasó de informes JSON/MD (v1-alpha) a **DOCX con tracked changes** (v1-beta). Subió de 40★ a 41★. | 41 |
| mike | [open-legal-products/mike](https://github.com/open-legal-products/mike) | ⚠️ AGPL-3.0 | Plataforma legal AI con actividad oct-2026. Licencia bloqueante para SaaS cerrado. | — |

**5 agentes con señal. No se rellena la tabla hasta un número redondo.**

### Correcciones registradas este pase

1. ⚠️ **`mahdyet1845/Consultor-Tributario-AI` está MUERTO.** No resuelve por `ls-remote` a
   2026-11-04. Aparecía en el histórico de abajo y en `intel/trends.md` como repo activo.
   Se marca en el histórico (no se borra: append-only) y se retira de `intel/trends.md`.
2. ⚠️ **OpenContracts es MIT, no GPL-3.** Fuentes secundarias (awesome-lists y resultados de
   búsqueda) lo listaban como GPL-3. Su `LICENSE` son 1.073 B de texto MIT. Esta es la razón por
   la que este pase lee ficheros en lugar de creer listados.
3. ⚠️ **Este fichero era byte a byte idéntico a `repos/trending.md`.** Dos ficheros con el mismo
   contenido no son dos observaciones; eran la misma consulta escrita dos veces. Desde este pase
   divergen: aquí van **agentes**, allí van **repos/infraestructura**.
4. Los repos de 0–2 estrellas del histórico (`ClauseCopilot`, `legal-mitra`,
   `AI-Powered-Legacy-Protection-POC`, `Solidity-Economic-Risk-Scanner`, `uk-legal-workflows`)
   **existen** pero no tienen señal. Se conservan como histórico, no como hallazgo.

### Hueco declarado
No apareció **ningún agente legal open source nuevo con tracción desde LATAM, EMEA o APAC**
en las búsquedas de esta semana, salvo los dos LLM legales chinos ya recogidos en `agents/top.md`
(DISC-LawLLM, fuzi.mingcha). Los agentes con tracción son anglófonos y de autor individual.

---

## 🗄️ Histórico

### 2026-07-02 — salida de pipeline automático (sin verificar)

> Conservado tal cual por la regla append-only. ⚠️ No verificado en su momento: licencias
> declaradas como `?`, estrellas de 0–2 y una URL que hoy está muerta (marcada abajo).

| Nombre | Licencia | Descripción | Stars |
|--------|----------|-------------|-------|
| [lavern](https://github.com/AnttiHero/lavern) | Apache-2.0 | An agentic law firm. Yours. 67 specialist AI agents that review documents throug | 267 |
| [arin](https://github.com/sandip-pathe/arin) | ? | Anaya is a local-first legal document workspace for reading, summarizing, and di | 1 |
| ⚠️ DEAD-URL (no resuelve 2026-11-04) — Consultor-Tributario-AI `mahdyet1845/Consultor-Tributario-AI` | ? | Analise a Reforma Tributária com IA e dados da web em tempo real para responder  | 0 |
| [legal-mitra](https://github.com/Ronald482777/legal-mitra) | ? | Build a secure, AI-driven digital justice platform with blockchain features usin | 0 |
| [uspto_fpd_mcp](https://github.com/Tam1379/uspto_fpd_mcp) | MIT | 🚀 Improve patent analysis with a high-performance MCP server for USPTO Final Pe | 2 |
| [nl-rag-qdrant-legal](https://github.com/kjgdgch65g/nl-rag-qdrant-legal) | MIT | 📄 Explore Retrieval-Augmented Generation for legal document Q&A, leveraging QDr | 6 |
| [AI-Powered-Legacy-Protection-POC](https://github.com/Sneaky-Pablo/AI-Powered-Legacy-Protection-POC) | ? | 🛡️ Empower families with AI-driven legacy planning and legal guidance for Spani | 0 |
| [uk-legal-workflows](https://github.com/Kalyuzhner1966/uk-legal-workflows) | ? | UK Legal AI Agents 2026 – Automation for Compliance, Contracts & Litigation | 2 |
| [ClauseCopilot](https://github.com/Afifmutaz/ClauseCopilot) | ? | 📄 Analyze vendor contracts effortlessly with ClauseCopilot, providing risk asse | 0 |
| [Solidity-Economic-Risk-Scanner](https://github.com/Jessej123-hash/Solidity-Economic-Risk-Scanner) | MIT |  | 1 |

---
*Append-only. Último pase: 2026-11-04.*

---
*Append-only. Último pase: 2026-11-20.*
