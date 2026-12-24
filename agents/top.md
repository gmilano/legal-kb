---
industry: legal
region: Global
updated: 2026-12-24
---

# 🎯 Agentes AI — Legal Services

> Agentes y herramientas AI open source para la industria legal. Foco: MIT / Apache 2.0 / BSD.
> Última actualización: 2026-11-20


## 🔎 Método del pase 50 (2026-12-24) — **EL CONTROL QUE EXTINGUE EL DEBER**: el `art. 26(6)` leído por fin en texto primario dice **«to the extent such logs are under their control»**, y el **`art. 19(1)` lleva LA MISMA CONDICIÓN** — el pase 49 se la atribuyó en exclusiva al 26(6)

### ✅ Protocolo, PRIMERO — y esta vez el puntero NO necesitaba corrección

Sobre `compose/predicciones_pase50.md` **sellado en commit propio (`d73cbfd`) antes de la primera
búsqueda**, **10.177 B**, `sha256₁₂ dd2e29924136`, 16 predicciones, `cmp`-idéntico al cierre.
Precedido sólo por: lectura del puntero, **su avance y su push** (19.ª vez consecutiva), el clonado y
la **medición EN CÓDIGO de las convenciones** (8 ficheros: PREPEND · español · unidad `pase` · series
`P213`, `T261`/nº 199, ruido `#541` · **CUATRO** buckets regionales y **NINGUNO `Global`**).
✅ **Y se declara una corrección que NO hizo falta:** el campo `legal` de `noise_series_by_industry`
leía **540** y es **exactamente** el cierre real del pase 49, verificado **contra los ficheros** y no
contra el campo. El pase 49 sí tuvo que corregirlo (482 → 504). **La ausencia de corrección sólo es
información si se midió.**

### 🥇🥇🥇 El hallazgo, y manda sobre esta tabla: **la condición sigue al ARTEFACTO, no al SUJETO ni a la REGIÓN**

Leídos los tres artículos en **texto primario** (espejo en repositorio, `2049-G2` **CERRADA**):

| Artículo | Sujeto | Artefacto | Plazo | ¿Condicionado al control? |
| --- | --- | --- | --- | --- |
| **art. 18** | proveedor | **documentación** (técnica, SGC, DdC) | 10 años | 🟢 **NO — incondicional** |
| **art. 19(1)** | proveedor | **logs automáticos** | ≥ 6 meses | 🔴 **SÍ — «to the extent such logs are under their control»** |
| **art. 26(6)** | responsable del despliegue | **logs automáticos** | ≥ 6 meses | 🔴 **SÍ — misma cláusula, literal** |

⇒ **El pase 49 publicó que el `art. 26(6)` «sólo» llevaba la condición y que el corte era
`19 (proveedor)` contra `26(6) (desplegador)`. El texto primario lo desmiente: el corte es
DOCUMENTACIÓN (incondicional) contra LOG AUTOMÁTICO (condicionado), y CRUZA a los dos sujetos.**
🔑 **Porque el log es el único artefacto que el obligado puede NO TENER:** la documentación la
redacta él; el log lo genera la máquina, en la infraestructura de un tercero.

### 🎯 Agentes y herramientas on-plane verificados este pase

Doble canal: `gh api search/repositories` (★, badge SPDX, rama, `archived`, `pushed_at`) + **lectura
byte a byte del `LICENSE`** con la **escalera anclada v4.1** (14 tests, VERDE 14 · ROJO 0).
⛔ **`curl -sI` NO se usa como verificador** (403 para todo, 12.º pase).

| Agente / herramienta | Repo | ★ | Licencia (BYTES) | Badge | Rama | Región | Qué aporta al plano |
| --- | --- | ---: | --- | --- | --- | --- | --- |
| 🥇🥇🥇 **aiact-audit-log** | [`systima-ai/aiact-audit-log`](https://github.com/systima-ai/aiact-audit-log) | 9 | ✅ **MIT** (1.064 B, `bbf9f9303ff8`) | MIT | `main` | EMEA | **LA pieza del plano.** Log de auditoría a prueba de manipulación para el **art. 12**, con **suelo de 180 días citando el `art. 19(1)`** y **S3 Object Lock** en modo `COMPLIANCE`. 🔑 **Es el único artefacto que EXTINGUE la escapatoria del control: con Object Lock en `COMPLIANCE`, ni la cuenta root puede borrar ⇒ el desplegador NO PUEDE no-tener-control** |
| 🥇🥇 **ai-security-shared-responsibility** | [`mikeprivette/ai-security-shared-responsibility`](https://github.com/mikeprivette/ai-security-shared-responsibility) | 94 | ✅ **MIT** (1.069 B, `a2ca85732294`) | MIT | `main` | Global | **El único artefacto abierto del mundo que dice QUIÉN SOSTIENE EL LOG** — y lo dice **ocho veces distintas**: su fila `Monitoring and Logging` da `Shared · Shared · Customer · Customer · Provider · Customer · Provider · Customer` sobre 8 modelos de despliegue |
| 🥇 **chainloop** | [`chainloop-dev/chainloop`](https://github.com/chainloop-dev/chainloop) | 628 | ✅ **Apache-2.0** (11.357 B, `c71d239df917`) | Apache-2.0 | `main` | Global | Recolección de **evidencia** y *guardrails* de SDLC agéntico: el plano de la custodia **como pipeline** |
| 🥇 **attestix** | [`VibeTensor/attestix`](https://github.com/VibeTensor/attestix) | 608 | ✅ **Apache-2.0** (10.777 B, `d9b2113bf02c`) | Apache-2.0 | `main` | Global | **Identidad de agente, credenciales firmadas y AUTORIDAD DELEGADA portable**: el eslabón que convierte «lo gestiona el operador» en algo con firma detrás |
| **signet** | [`therandomsecurityguy/signet`](https://github.com/therandomsecurityguy/signet) | 231 | 🔶 **BSD** 3-cláusulas (1.572 B, `6edd449b1953`) | BSD-3-Clause | `main` | Global | Gobernanza semántica de agentes y *skills*. ⚠️ La v4.1 lo deja en **`BSD(variante sin fijar)`**: título y badge dicen 3-Clause, el **recuento de cláusulas sólo corre por la vía `grant`**. Límite declarado, no veredicto falso |
| **sphragis** | [`sphragis-oss/sphragis`](https://github.com/sphragis-oss/sphragis) | 9 | ✅ **Apache-2.0** (11.358 B, `cfc7749b96f6`) | Apache-2.0 | `main` | EMEA | Pasarela de cumplimiento del AI Act para clientes compatibles con OpenAI/Anthropic |
| **archivista** | [`in-toto/archivista`](https://github.com/in-toto/archivista) | 122 | ✅ **Apache-2.0** (11.357 B, `c71d239df917`) | Apache-2.0 | `main` | Global | **Grafo y almacén de atestaciones** in-toto: dónde VIVE la evidencia una vez firmada |
| **better-auth-audit-logs** | [`ejirocodes/better-auth-audit-logs`](https://github.com/ejirocodes/better-auth-audit-logs) | 63 | ✅ **MIT** (1.070 B, `ec50f7e84459`) | MIT | `main` | Global | Captura automática de eventos de autenticación con severidad: la capa de **quién tocó qué** |
| **rekor-sidekick** | [`nsmith5/rekor-sidekick`](https://github.com/nsmith5/rekor-sidekick) | 26 | ✅ **MIT** (1.069 B, `b6c9ad4288f7`) | MIT | `main` | Global | Vigilancia y alertas sobre **transparency log** de Rekor. ⚠️ **sin `push` desde 2023-10-02** |
| ⛔ **aulite** | [`el1ght/aulite`](https://github.com/el1ght/aulite) | **242** | ⛔ **Business Source License 1.1** (3.483 B, `77f3f82ba159`) | 🔴 **NOASSERTION (vacío)** | `main` | EMEA | Proxy de cumplimiento del AI Act, **el más estrellado del plano y PROHIBIDO a Globant**: *source-available*, no open source. **El badge vacío NO dice «sin licencia»: dice «GitHub no la reconoce»** |

### 🔴 Hueco declarado del pase 50 — **NINGUNO DE LOS DIEZ NOMBRA A UN CUSTODIO**

`grep -ci 'custodian\|custody'` sobre el README de `aiact-audit-log` (22.134 B) = **0**. Su esquema
tiene **19 campos** y **18 citan un artículo** del Reglamento (`12(1)`, `12(2)(a)`, `12(3)`, `72`).
🥇 **El único campo que lleva el NOMBRE de un rol jurídico —`providerId`— es el único SIN artículo
detrás, y en el ejemplo vale `'anthropic'`: es el PROVEEDOR DEL MODELO, no el `provider` del
`art. 3(3)`.** ⇒ **`P1` ACERTADA y en forma más fuerte de la que sellé.**

### 🔴 El tier de AGENTES LLM sigue sin poblarse (`P13`, criterio estricto del pase 48)

`evidence collection agent compliance` = **12 repos** (cabezas de 0–2 ★, casi todas sin licencia);
`legal ai agent 2026` = **67** (cabeza de 15 ★, `NOASSERTION`); `regulatory compliance llm agent` =
**73**. **El tier on-plane de este plano es INFRAESTRUCTURA —atestación, WORM, motores de política—,
no agentes.** Se declara en vez de rellenarlo.


## 🔎 Método del pase 49 (2026-12-24) — **EL PLANO DE QUIÉN FIRMA EL PLAZO**: dos regiones sí nombran al «operador» y **con esa palabra nombran extremos OPUESTOS de la cadena**

### ✅ Protocolo, PRIMERO — y el censo avisó de la refutación **antes** de sellar

Sobre `compose/predicciones_pase49.md` **sellado en commit propio (`229513d`) antes de la primera
búsqueda**, **8.262 B**, `sha256₁₂ 92de4dc4597d`. Precedido sólo por: lectura del puntero, **su
avance y su push**, el clonado y la **medición EN CÓDIGO de las convenciones de esta KB** (8
ficheros: PREPEND · español · unidad `pase` · **CUATRO** buckets regionales y **NINGUNO `Global`**).
🔵 El censo por lema halló **falsa cobertura de 34 hits** en `operador` (el sentido dominante es el
*operador* de la LGPD = **encargado**) **y un único hit on-plane que ya anunciaba la refutación de
`P1`**. Se selló sin retocar.

### 🥇🥇🥇 El hallazgo, y manda sobre esta tabla

**`aibom` delega el plazo «al operador». Dos de las cuatro regiones tienen esa figura y significan lo
contrario:** Corea, **paraguas de toda la cadena** (`AI business operator`, dividido en *Development*
y *Utilization*); Brasil, **sólo el subordinado** que trata por cuenta del controlador (LGPD art. 5º
VII). **EMEA y North America no usan la palabra y son las que parten la cadena en dos roles**
(proveedor/desplegador; developer/deployer). ⇒ **Ningún agente de esta tabla puede declarar un plazo
sin declarar ANTES la jurisdicción**, porque el destinatario de la delegación cambia de persona.
Detalle en `intel/trends.md` (`T253`–`T260`).

### 🎯 Agentes y herramientas on-plane verificados este pase

Doble canal: `search/repositories` + **lectura byte a byte del `LICENSE`** con la **escalera anclada
v2** de `gaming` c62 (salta blancos → título → *grant*, publica la VÍA, suprime el veredicto si el
fichero no es texto completo).

| Agente / herramienta | Repo | ★ | Licencia (BYTES) | Badge | Rama | Qué hace en el plano |
| --- | --- | ---: | --- | --- | --- | --- |
| **Agent Governance Toolkit** | [`microsoft/agent-governance-toolkit`](https://github.com/microsoft/agent-governance-toolkit) | **6.853** | ✅ **MIT** (1.074 B `7df20dcdf919`) | MIT | `main` | Aplicación de políticas e identidad zero-trust para agentes. **La capa donde el plazo por componente tendría dónde vivir** |
| **Mike OS** | [`open-legal-products/mike`](https://github.com/open-legal-products/mike) | **4.650** | ✅ **MIT** (1.082 B `f938640f1f70`) | MIT | `main` | Plataforma legal AI open source, self-host. 🔵 **El buscador la dio como AGPL-3.0; badge y bytes dicen MIT** |
| **ArcKit** | [`tractorjuice/arc-kit`](https://github.com/tractorjuice/arc-kit) | **2.302** | 🟡 **MIT + propietario + CC BY-SA 4.0** (1.838 B `375389024b75`) | 🔴 `NOASSERTION` | `main` | Gobierno de arquitectura para agentes de código. **Tres regímenes en un repo: el campo de licencia del esquema no puede expresarlo** |
| **OpenContracts** | [`Open-Source-Legal/OpenContracts`](https://github.com/Open-Source-Legal/OpenContracts) | **1.589** | ✅ **MIT** (1.073 B `81f0c3a20d9e`) | MIT | `main` | Backend documental para legal AI: ingesta, anotación, *corpus* |
| **Attestix** | [`VibeTensor/attestix`](https://github.com/VibeTensor/attestix) | **608** | ✅ **Apache-2.0** (10.766 B `8640a127d492`) | Apache-2.0 | `main` | 🥇 **Identidad de agente y AUTORIDAD DELEGADA firmada. Lo más on-plane del censo: es el único artefacto que escribe QUIÉN delega en QUIÉN** |
| **sbom-tools** | [`sbom-tool/sbom-tools`](https://github.com/sbom-tool/sbom-tools) | **279** | ✅ **MIT** (1.067 B `b94d24cbb394`) | MIT | `main` | Valida y puntúa el BOM. 🔵 **Control positivo del pase: verde a la primera, 0 rescates** |
| **data-processing-agreements** | [`tollwerk/data-processing-agreements`](https://github.com/tollwerk/data-processing-agreements) | **142** | ✅ **Unlicense** (1.210 B `88d9b4eb6057`) | Unlicense | 🔴 `master` | **El único artefacto del censo que NOMBRA al encargado del tratamiento**: plantillas de contrato, dominio público |
| **aibom (Cisco)** | [`cisco-ai-defense/aibom`](https://github.com/cisco-ai-defense/aibom) | **120** | ✅ **Apache-2.0** (11.356 B `43070e2d4e53`) | Apache-2.0 | `main` | 🔑 **La pieza que DELEGA el plazo «al operador» — el enunciado que este pase fue a medir** |

**8 filas, todas con repo real, licencia leída en bytes y rama verificada. Ninguna fila de ejemplo.**

### 🔴 Hueco declarado del pase 49 — EL TIER DE AGENTES LLM SIGUE SIN POBLARSE

**`P14` partida.** Hay ≥ 5 piezas fundacionales reales, pero de las ocho filas de arriba **sólo tres
son agentes en sentido estricto** (`agent-governance-toolkit`, `attestix`, `mike`); el resto son
**herramientas y esquemas**. El criterio del pase 48 se mantiene: **el tier poblado de este plano es
el de FORMATO y GOBIERNO, no el de agente.** Lo que se buscó y no apareció: un agente LLM que
**resuelva el sujeto obligado por jurisdicción** — `ai model registry inventory governance` da **0**.


## 🔎 Método del pase 48 (2026-12-24) — **EL PLANO DEL ARTEFACTO QUE SE PARTE EN DOS**: el deber de partir el expediente existe en tres relojes, y **el CAMPO donde escribirlo no existe en NINGUNO de los ocho esquemas abiertos**

### ✅ Protocolo, PRIMERO — y el censo encontró **FALSA COBERTURA DE 144 HITS**

Sobre `compose/predicciones_pase48.md` **sellado en commit propio (`a9266ec`) antes de la primera
búsqueda**, 5.960 B, `sha256₁₂ b11ec1202082`. Precedido sólo por: lectura del puntero, **su avance y
su push**, el clonado y la **medición EN CÓDIGO de las convenciones de esta KB** (8 ficheros:
PREPEND · español · unidad `pase` · **CUATRO** buckets regionales y **NINGUNO `Global`** — *no* los
cinco de `gaming`).

🥇🥇🥇 **El 4.º eje del censo (SENTIDO) funcionó exactamente como el pase 47 predijo, y en su
dirección:** `spdx` da **144 hits** en esta KB y **144 de 144 son el IDENTIFICADOR DE LICENCIA**
(badge de `search/repositories`, `spdx_id`, canal de verificación). **CERO en el sentido de ESQUEMA DE
INVENTARIO**, que es el sentido del plano. ⇒ **La KB parecía cubrir el plano 144 veces y no lo cubría
ninguna.** `cyclonedx`, `openlineage`, `croissant` y `model card` daban 2 hits cada uno **y los 2 de
cada uno eran la nominación misma** (`agents/trending.md:125`, `intel/market.md:9465`).

### 🎯 Los agentes y artefactos del plano — **13 repos, DOBLE CANAL, licencias POR BYTES**

Canales de este pase: **(1)** `gh api search/repositories -f q='repo:<slug>'` → ★, badge SPDX,
`default_branch`, `pushed_at`, `archived`; **(2)** lectura byte a byte del `LICENSE` sobre
`raw/HEAD/` con sonda de 8 nombres de fichero.
🔴 **Nota de instrumento, NUEVA Y MEDIDA: `gh api repos/<slug>` devuelve 403** («access not enabled
for this session») **y `github.com/<slug>` en HTML devuelve 403 por el proxy**, así que **las
estrellas sólo existen por el canal `search/repositories`**. Si ese canal cae, este pase no habría
podido publicar ★ y habría que declararlo, no estimarlo.
⚠️ **Todo recuento de bytes de este pase INCLUYE el `\n` final** (`wc -c` sobre el fichero, sin
sustitución de órdenes) — nominación 2 de `gaming` c62, cumplida.

| Agente / herramienta | Repo | ★ | Licencia (BYTES) | Badge API | Rama | Región | Qué hace en el plano |
| --- | --- | ---: | --- | --- | --- | --- | --- |
| **syft** | [`anchore/syft`](https://github.com/anchore/syft) | **10.117** | ✅ **Apache-2.0** (11.357 B `c71d239df917`) | Apache-2.0 | `main` | North America | Genera el SBOM/AI-BOM. **El inventario del que habría que colgar el reloj** |
| **sbom-tool (Microsoft)** | [`microsoft/sbom-tool`](https://github.com/microsoft/sbom-tool) | **2.107** | ✅ **MIT** (1.141 B `c2cfccb812fe`) | MIT | `main` | North America | Generador SPDX 2.2 de Microsoft |
| **sbom-tools** | [`sbom-tool/sbom-tools`](https://github.com/sbom-tool/sbom-tools) | **279** | ✅ **MIT** (1.067 B `b94d24cbb394`) | MIT | `main` | Global | Diff semántico SBOM/CBOM/**AI-BOM** + *quality scoring*. **El único del censo con métricas de EXPIRY — y expiran la PUNTUACIÓN, no el componente** |
| **sbomqs** | [`interlynk-io/sbomqs`](https://github.com/interlynk-io/sbomqs) | **336** | ✅ **Apache-2.0** (11.342 B `1e59fd303e2b`) | Apache-2.0 | `main` | APAC/Global | Puntúa la calidad de un SBOM. **No puntúa si lleva plazo, porque el campo no existe** |
| **cyclonedx-cli** | [`CycloneDX/cyclonedx-cli`](https://github.com/CycloneDX/cyclonedx-cli) | **570** | ✅ **Apache-2.0** (11.341 B `6c29f22a4a73`) | Apache-2.0 | `main` | Global | Convierte/mezcla/diffea BOMs |
| **spdx tools-python** | [`spdx/tools-python`](https://github.com/spdx/tools-python) | **263** | ✅ **Apache-2.0** (11.356 B `c5accbbd8546`) | Apache-2.0 | `main` | Global | Lee/escribe SPDX 2.x y 3.0 |
| **ai-bom (Trusera)** | [`Trusera/ai-bom`](https://github.com/Trusera/ai-bom) | **385** | ✅ **Apache-2.0** (10.758 B `e55b2cb48c67`) | Apache-2.0 | `main` | North America | Descubre agentes, modelos y APIs en la infraestructura |
| **aibom (Cisco)** | [`cisco-ai-defense/aibom`](https://github.com/cisco-ai-defense/aibom) | **120** | ✅ **Apache-2.0** (11.356 B `43070e2d4e53`) | Apache-2.0 | `main` | North America | AI-BOM por escaneo de código fuente. 🔴 **Dice en su README que «la retención queda GESTIONADA POR EL OPERADOR»: el tool DELEGA explícitamente lo que el esquema no tiene** |
| **k8s-aibom** | [`GoogleCloudPlatform/k8s-aibom`](https://github.com/GoogleCloudPlatform/k8s-aibom) | **77** | ✅ **Apache-2.0** (11.358 B `cfc7749b96f6`) | Apache-2.0 | `main` | North America | Hace de la identidad IA de cada *workload* un hecho nativo de Kubernetes |
| **aisbom** | [`Lab700xOrg/aisbom`](https://github.com/Lab700xOrg/aisbom) | **86** | ✅ **Apache-2.0** (11.344 B `68c7134ba4db`) | Apache-2.0 | `main` | Global | Escáner estático de ficheros de modelo (pickle bombs, Keras Lambda) |
| **aibom-generator** | [`GenAI-Security-Project/aibom-generator`](https://github.com/GenAI-Security-Project/aibom-generator) | **116** | ⚠️ **Apache-2.0 POR CLÁUSULA DE CONCESIÓN** (730 B `1b80e48550e9`, **no es el texto completo**) | 🔴 **`NOASSERTION`** | `main` | Global | Generador de AI-BOM del GenAI Security Project |
| **airblackbox** | [`airblackbox/airblackbox`](https://github.com/airblackbox/airblackbox) | **25** | ✅ **Apache-2.0** (11.357 B `c71d239df917`) | Apache-2.0 | `main` | EMEA | Escáner de cumplimiento del AI Act: **51 comprobaciones sobre los arts. 9-12 y 14-15**. 🔴 **Ninguna sobre el art. 18** |
| **compl-ai** | [`compl-ai/compl-ai`](https://github.com/compl-ai/compl-ai) | **216** | ✅ **Apache-2.0** (10.141 B) | Apache-2.0 | `main` | EMEA | Marco de evaluación de modelos generativos orientado a cumplimiento |

### 🔴 La fila que este plano NO tiene, dicha como hueco y no como silencio

**Ningún agente de los 13 escribe, lee ni valida un PLAZO DE CONSERVACIÓN por componente**, porque
**el campo no existe en el esquema que todos emiten** (ver `intel/trends.md`, `T246-legal`). El más
cercano es `sbom-tools` con `--as-of` y «*expiry metrics*», y **lo que expira es la PUNTUACIÓN del
SBOM, no el componente inventariado**. Los otros tres *hits* de `retention` del censo de READMEs
(`cisco-ai-defense/aibom` 3, `k8s-aibom` 4, `sbom-tools` 1) son **retención OPERATIVA** —de logs, de
configuración de último-bueno-conocido, de métricas— y **ninguno es el plazo de un componente**.


## 🔎 Método del pase 47 (2026-12-23) — **EL PLANO DEL DEBER QUE SE EXTINGUE**: las cuatro regiones escriben un reloj, el orden por CIFRA y el orden por EFECTO son OPUESTOS, y el discriminador no es el número sino EL ANCLA

**El plano.** Tras quién *debe* (p43), quién *paga* (p44), quién *ejecuta* (p45) y quién *ES* el
obligado (p46), el objeto de este pase es **CUÁNDO DEJA DE SERLO**: plazo de conservación, caducidad
del expediente, retirada y el cese del art. 25(2).

### ✅ Protocolo, PRIMERO — y el censo de virginidad se corrigió como pedía la nominación

`compose/predicciones_pase47.md`: **4.900 B, `sha256₁₂ 25fa55f07b4d`**, sellado
**`2026-12-23T12:37:19Z`** (`99e15f3`), copia fuera del repo. Lo precede sólo: lectura del puntero,
**su avance y su push** (`1e41879`), el clonado, la medición **EN CÓDIGO** de las convenciones de
esta KB, el censo por **LEMA** y —nominación 3 del pase 46— **un `grep` de cada enunciado contra la
KB antes de sellarlo**.

🥇🥇🥇 **CUARTO EJE DEL CENSO DE VIRGINIDAD, Y ES EL INVERSO EXACTO DEL TERCERO.** El pase 46
descubrió que la **morfología** produce **falsos VÍRGENES** (`leg-3046-R1`). Este pase mide que el
**SENTIDO** produce lo contrario, **falsa COBERTURA**: el lema `recall` da **4 hits** en la KB y
**4 de 4 son `recall@k`**, la métrica de *information retrieval* — el *product recall* del plano
**no aparece ni una vez**. ⇒ 📌 **`leg-3047-R1`: un censo que CUENTA hits declara cubierto lo que
está vacío; sólo un censo que LOS LEE lo sabe. Morfología y sentido fallan en direcciones opuestas,
así que hay que correr los dos.** Los cuatro ejes conocidos son ya: **idioma · ancla · morfología ·
sentido.**

**Resultado honesto del censo, sobre 39.578 líneas y los 8 ficheros:** este plano **NO está virgen,
está en 8 de 8**. `conserva` 99 · `borrado` 66 · `caduc` 60 · `retirad` 42 · `vigencia` 39 ·
`retenci` 16 · `decommission` 8 · `withdraw` 7 · `post-market` 5 · `recall` 4 (**0 del plano**) ·
`25(2)` 4 · `serious incident` 1 · `sunset` 1. ⇒ **No se re-deriva el art. 72 ni el art. 25(2).**
Y `retention schedule` **ya se sondeó en el pase 17 con resultado 0**: no se vuelve a gastar.

### 🎯 Los agentes y artefactos del plano — **9 repos, DOBLE CANAL, licencias POR BYTES**

Canales: existencia y rama por **`git ls-remote --symref`**; estrellas, SPDX, `archived` y
`pushed_at` por **`search/repositories`**; **licencia por lectura de bytes** sobre `/HEAD/` con la
ruta **ENUMERADA** (`clone --filter=blob:none --no-checkout` + `ls-tree`), nunca adivinada.
**19/19 URLs vivas en ambos canales; 2 controles negativos muertos en ambos.**

| Agente / artefacto | Repo | ★ | Licencia **por BYTES** | Rama | Región | Papel en el plano |
| --- | --- | --- | --- | --- | --- | --- |
| **Mike OS** | [`open-legal-products/mike`](https://github.com/open-legal-products/mike) | **4.645** | ✅ **MIT** (1.081 B, `33a814a11aa1`) | ✅ `main` | Global | 🔴 **La web dice AGPL-3.0 y los BYTES dicen MIT.** Plataforma de IA jurídica autoalojable; el candidato de cabecera para montar encima la capa de retención |
| **harvey-labs** | [`harveyai/harvey-labs`](https://github.com/harveyai/harvey-labs) | **1.780** | ✅ **MIT** (1.065 B, `eec09d307c37`) | ✅ `main` | North America | Banco de pruebas de agentes sobre trabajo jurídico, **publicado por el proveedor líder**: sirve para medir la capa agéntica antes de proponerla |
| **docassemble** | [`jhpyle/docassemble`](https://github.com/jhpyle/docassemble) | **1.027** | ✅ **MIT** (1.084 B, `04673006bbd2`, `LICENSE.txt`) | ⚠️ **`master`** | Global | Entrevista guiada y automatización documental; el sitio donde se declara **qué se genera y con qué caducidad** |
| **zdr** | [`abubakarsiddik31/zdr`](https://github.com/abubakarsiddik31/zdr) | **36** | ✅ **Apache-2.0** (11.349 B, `7851225431c6`) | ✅ `main` | Global | **Zero-data-retention por proveedor de LLM**: el inventario de qué API conserva qué. Es la pieza que contesta si el reloj de retención siquiera empieza |
| **retention-warden** | [`MrLouisWright/retention-warden`](https://github.com/MrLouisWright/retention-warden) | **2** | ✅ **MIT** (1.068 B, `95c6ad4ce1e0`) | ✅ `main` | Global | 🥇 **La primitiva exacta del plano: linter de política de retención declarativa (YAML/JSON).** Falta lo que este pase demuestra necesario: retención **por CAMPO**, no por política |
| **holdstuff** | [`JoshuaStorm1017/holdstuff`](https://github.com/JoshuaStorm1017/holdstuff) | **0** | ✅ **MIT** (1.071 B, `26e1fbb93833`) | ✅ `main` | Global | 🥇🥇 *Legal hold* y preservación de e-discovery autoalojados. **El artefacto que el deber exige, permisivo, y con CERO estrellas** |
| **anywatch** | [`yunusimanov/anywatch`](https://github.com/yunusimanov/anywatch) | **2** | 🔶 **MPL-2.0** (16.725 B, `c76f740d1521`) | ✅ `main` | Global | **Post-market monitoring *anytime-valid* para sistemas de IA desplegados** (e-values): la única implementación del art. 72 que el censo encontró |
| **filament-quebec-incidents** | [`jeffersongoncalves/filament-quebec-incidents`](https://github.com/jeffersongoncalves/filament-quebec-incidents) | **4** | ✅ **MIT** (1.083 B, `8921b0d6704e`, `LICENSE.md`) | ⚠️ **`3.x`** | North America | 🥇 **Canadá entra en el censo por primera vez, y entra por el ARTEFACTO**: registro de incidentes de confidencialidad de la **Ley 25 de Quebec** |
| **django-lgpd** | [`dinhostork/django-lgpd`](https://github.com/dinhostork/django-lgpd) | **2** | ✅ **MIT** (1.067 B, `8b9e1202c9e2`) | ✅ `main` | LATAM | Bases de licitud, registros de consentimiento y derechos del titular para Django: la vía por la que el **art. 16** (eliminar al terminar) se implementa |

**Y lo que el censo encontró SIN LICENCIA, enumerado y no supuesto** (`ls-tree` completo, cero
ficheros `LICEN[CS]E`/`COPYING` en el árbol): [`XMUDeepLIT/LegalGraphRAG`](https://github.com/XMUDeepLIT/LegalGraphRAG)
(**76 ★**), [`Taharuno/silge`](https://github.com/Taharuno/silge) (**2 ★**) y
[`NYX-305Parad0xLabs/null-audit-ledger`](https://github.com/NYX-305Parad0xLabs/null-audit-ledger)
(**3 ★**). 🔴 **`silge` es el más doloroso de los tres: se describe como «sistema de gestión del
ciclo de vida del dato conforme a KVKK y RGPD con [borrado] automatizado», que es la MEJOR
descripción funcional del plano entero — y no lleva licencia, luego Globant no puede tocarlo.**
⇒ **Cuarta industria consecutiva de la flota en que la capa que la norma OBLIGA a tener es la peor
licenciada** (`P4` acertada).


## 🔎 Método del pase 46 (2026-12-23) — **EL PLANO DEL DEBER QUE SE INVIERTE**: cuatro regiones contestan «¿quién es el obligado cuando pones tu marca sobre el modelo de otro?» con cuatro TIPOS DE INSTRUMENTO distintos, y sólo uno mueve la condición AGUAS ABAJO

**El plano.** El objeto es el instrumento que **mueve la CONDICIÓN DE OBLIGADO**, no el deber. El
pase 45 midió el deber que se *delega* (RGPD art. 28: baja el deber, deja arriba la
responsabilidad). Éste mide el caso **contrario**: el art. 25 del Reglamento de IA convierte al
*deployer* **en proveedor**.

### 🔴 PRIMERO, EL DEFECTO DE ESTE PASE, Y ES DE PROTOCOLO — la nominación reservó un nombre para un hallazgo que esta KB YA HABÍA HECHO

El censo de virginidad del vocabulario de la nominación dio **6 vírgenes de 6**
(`substantial modification` · `downstream provider` · `white label` · `rebrand` ·
`intended purpose` · `conformity assessment`: **todos aterrizan sólo en las líneas 165-167 de
`agents/trending.md`, que son la nominación misma**). **Pero la SUSTANCIA estaba ya en 5 de los 8
ficheros**: `agents/top.md:3251`, `agents/trending.md:1592` y `:1672` (lección `3037-R2`),
`compose/patterns.md:1108` y `:1123`, `intel/market.md:2445` `:2447` `:4289`,
`intel/trends.md:868`-`870` (contador `T198-legal`). **El pase 45 ya había escrito la inversión Y
la cláusula de reasignación del 25(1), y para EMEA.**

🥇🥇🥇 **CAUSA MEDIDA, Y ES NUEVA: el censo de virginidad da FALSOS VÍRGENES POR MORFOLOGÍA, no
sólo por idioma.** `modificación sustancial` da **0 hits** con lindes de palabra, mientras
`modificar sustancialmente` está **verbatim en 2 ficheros** (`agents/trending.md:160`,
`intel/market.md:2445`). **La sonda sustantiva no ve la forma verbal del mismo concepto.** El
pase 45 corrigió el ANCLA (frase de concesión, no título); esto corrige el **LEMA**.

⇒ **Por eso este pase NO re-deriva EMEA.** Pregunta reencuadrada: **¿invierte el deber alguna otra
región, y existe tier abierto para el ARTEFACTO que la inversión obliga a producir?**

### 🥇🥇🥇 LA LEY DEL PASE: **las cuatro regiones no discrepan en el UMBRAL sino en el TIPO DE INSTRUMENTO, y dos de ellas mueven la responsabilidad en DIRECCIONES OPUESTAS**

| Región | ¿Invierte la condición de obligado? | Instrumento | Dirección | Quién lo decide |
| --- | --- | --- | --- | --- |
| **EMEA** | ✅ **Sí, y por escrito** | **REGLAMENTO** — art. 25 del Reglamento (UE) 2024/1689 | ⬇️ **Aguas ABAJO**, al que rebautiza | El legislador **y el contrato** (el 25(1) cede ante «acuerdos contractuales que asignen las obligaciones de otro modo») |
| **NA** | 🔶 **Sí, pero EX POST y por vía judicial** | **RESPONSABILIDAD POR PRODUCTO** — Restatement (2.º) § 402A, estatutos de *innocent seller*, y `Garcia v. Character Technologies` | ⬆️ **Aguas ARRIBA**, al que suministró el modelo | **Un tribunal**, caso por caso |
| **APAC** | ⛔ **No hay nada que invertir: NUNCA LO SEPARÓ** | **LEY MARCO** — Ley Marco de IA de Corea, en vigor **2026-01-22**: una sola categoría, «**AI business operator**» | — (no hay eje) | El legislador, por **omisión deliberada del reparto** |
| **LATAM** | ⏳ **Sin decidir, y acaba de ACELERAR SIN ACLARARSE** | **PROYECTO** — PL 2338/2023 | — | Pendiente de **texto del relator** |

🥇 **El hallazgo que ninguna de las cuatro fuentes regionales dice por sí sola: EMEA y NA resuelven
el MISMO supuesto de hecho —un producto con tu marca construido sobre el modelo de otro— en
DIRECCIONES CONTRARIAS.** El art. 25 **empuja la condición de proveedor hacia abajo**, al que pone
la marca. La doctrina de **pieza componente** de `Garcia` **tira de la responsabilidad hacia
arriba**, al que suministró el modelo: el tribunal dejó prosperar demandas contra Google por haber
«participado sustancialmente en integrar sus modelos» en Character A.I. **Un mismo despliegue
europeo-estadounidense puede tener al estudio como obligado en la UE y al laboratorio del modelo
como responsable en EE. UU., a la vez.**

### 🎯 Los agentes del plano — **8 repos verificados por DOBLE CANAL el 2026-12-23** (badge de `search/repositories` + lectura de bytes del `LICENSE` sobre `/HEAD/`)

| Agente | Repo | ★ | Licencia **por BYTES** | Rama | Región | Qué hace |
| --- | --- | --- | --- | --- | --- | --- |
| **Mike** | [`open-legal-products/mike`](https://github.com/open-legal-products/mike) | **4.643** | ✅ **MIT** (1.082 B, «MIT License / Copyright (c) 2026 Open Legal Products, Inc.») | `main` | Global | Plataforma legal AI de código abierto; la de más estrellas del tier |
| **korean-law-mcp** | [`chrisryugj/korean-law-mcp`](https://github.com/chrisryugj/korean-law-mcp) | **3.025** | ✅ **MIT** (1.062 B) | `main` | **APAC** (Corea) | Servidor MCP sobre **42 API del 법제처** reducidas a 10 herramientas: leyes, artículos, anexos, 23 dominios de jurisprudencia, tabla comparativa de texto viejo/nuevo |
| **claude-fuer-deutsches-recht** | [`Klotzkette/claude-fuer-deutsches-recht`](https://github.com/Klotzkette/claude-fuer-deutsches-recht) | **2.075** | ✅ **DOBLE CONCESIÓN: MIT (1.085 B) + Apache-2.0 (11.358 B)** — el badge sólo declara Apache y **oculta la mitad MIT** | `main` | **EMEA** (Alemania) | Colección experimental de *skills* de derecho alemán: laboral, societario, concursal, protección de datos, procesal |
| **OpenContracts** | [`Open-Source-Legal/OpenContracts`](https://github.com/Open-Source-Legal/OpenContracts) | **1.588** | ✅ **MIT** (1.073 B) | `main` | Global | Analítica de contratos; *slug* ya corregido en esta KB (el viejo `JSv4/…` sólo vive por redirección) |
| **Lawyer LLaMA** | [`AndrewZhe/lawyer-llama`](https://github.com/AndrewZhe/lawyer-llama) | **1.005** | ✅ **Apache-2.0** (11.357 B) | `main` | **APAC** (China) | LLM jurídico chino. ⚠️ **Último push 2024-08-28: vivo pero no mantenido** |
| **claude-legal-skill** | [`evolsb/claude-legal-skill`](https://github.com/evolsb/claude-legal-skill) | **541** | ✅ **MIT** (1.076 B) | `main` | Global | *Skill* de trabajo jurídico general |
| **ai-act-skills** | [`abk1969/ai-act-skills`](https://github.com/abk1969/ai-act-skills) | **9** | ✅ **MIT** (1.064 B) | `main` | **EMEA** | *Skills* multiplataforma de cumplimiento del Reglamento de IA, anclados en **ISO/IEC 42001 (AIMS)** e **ISO/IEC 27090** |
| **lawful-good** | [`decaid-studio/lawful-good`](https://github.com/decaid-studio/lawful-good) | **8** | ✅ **MIT** (1.074 B) | `main` | **EMEA** | Gobernanza legible por máquina **para sistemas que NO son de alto riesgo**: triaje del Reglamento de IA, *Agentic Governance Framework*, catálogo de evaluaciones |

**8 filas, 8 repos reales, 8 licencias leídas en bytes, 8 URLs vivas por `git ls-remote`.** Ninguna
fila de relleno y ninguna cabecera compilada como dato.

🔴 **Y la asimetría que importa para elegir: las dos herramientas que atacan EXACTAMENTE el artefacto
del art. 25 son las DOS MÁS PEQUEÑAS de la tabla** (`ai-act-skills` 9 ★, `lawful-good` 8 ★),
**mientras que la que más se acerca a una plataforma de gobernanza completa no es software libre**
(ver `repos/foundations.md`: `verifywise-ai/verifywise`, **licencia propia VCEL v1.2**). **Tercera
industria consecutiva de la flota con el mismo gradiente.**

## 🔎 Método del pase 45 (2026-12-22) — **EL PLANO DEL DEBER QUE SE DELEGA**: exactamente UN régimen del mundo escribe el SEGUNDO SALTO en la ley, y la única herramienta que camina más allá del primero es un RASPADOR de 5 ★

**El plano.** El objeto es **quién responde cuando el que ejecuta no es el obligado**: el
subencargado, la cadena de proveedores del proveedor, y el artefacto que acredita el deber **hacia
arriba**. Los 43 primeros planos de esta KB miden **quién debe**; el pase 44 midió **quién paga**;
éste mide **quién ejecuta**.

### 🥇🥇🥇 LA LEY DEL PASE: **el PRIMER salto lo regula todo el mundo; el SEGUNDO salto lo escribe UNA SOLA NORMA**

| Región | Deber sobre el proveedor (1.er salto) | ¿Y el proveedor DEL proveedor (2.º salto)? | Instrumento |
| --- | --- | --- | --- |
| **EMEA** | ✅ Contrato escrito obligatorio | 🥇 **ÚNICA DEL MUNDO QUE LO ESCRIBE EN LA LEY** — art. 28(2) exige **autorización previa por escrito** para subencargar y art. 28(4) **impone al subencargado los MISMOS deberes**, incluidas «las mismas reglas para cualquier ulterior subencargo» | **RGPD art. 28**, texto legislativo |
| **North America** | ✅ Deber de **supervisión** del no-abogado | 🔴 **Sin recuento de saltos**: la regla alcanza «nonlawyer assistance» sin distinguir interno de externo ni primer salto de segundo | **ABA Model Rule 5.3** + **Formal Op. 512** (deontología, **no** estatuto de datos) |
| **APAC** | ✅ Deber de supervisión, y es **estatutario** | 🔴 **SILENCIO EN LA LEY**: Singapur **PDPA s. 4(3)** deja la responsabilidad arriba «como si lo hubiera hecho él mismo» y vincula al intermediario a **sólo 3 deberes**; el *flow-down* al subcontratista aparece en **comentario profesional, no en el texto**. Japón **APPI art. 25** («supervisión del encargado») **no resuelve el subencargo ulterior** | PDPA s. 4(3) / 24 / 25 · APPI art. 25 |
| **LATAM** | 🔴 **Ni siquiera exige el contrato** | 🔴 **La figura NO EXISTE en la ley**: la **LGPD no define el suboperador**; lo reconoce la **guía de la ANPD**, que es **derecho blando** | Guía de agentes de tratamiento de la **ANPD** (Brasil) |

📌 **El reflejo del analista es que la cadena de proveedores está regulada en todas partes. Lo que
está regulado en todas partes es el PRIMER eslabón.** Un cliente al que se le diga «Singapur,
Japón y Brasil obligan a supervisar al proveedor» recibe tres frases verdaderas que ocultan que
**ninguna de las tres llega al proveedor del proveedor**, que es justo donde vive el modelo de IA
que el despacho no contrató.

### 🥇🥇🥇 Y EL CENSO LO REPRODUCE EXACTAMENTE: la única pieza que camina más allá del 1.er salto es un RASPADOR, porque la cadena NO EXISTE COMO DATO EN NINGÚN SITIO

**`grcengineering/nthpartyfinder` (MIT, 5 ★)** descubre relaciones de **tercera, cuarta y enésima**
parte **raspando las páginas de subencargados de los *trust centers***, entre otras señales. **Su
propia existencia es la medición del hueco:** si la lista de subencargados fuera un dato, no haría
falta un raspador. ⇒ **Tiene 5 ★ y es la pieza más on-plane de las 16 verificadas.**

## 🎯 Los agentes del plano — **16 repos verificados por DOBLE CANAL el 2026-12-22**

> **Canal 1:** `git ls-remote` (resolución real de refs). **Canal 2:** lectura **byte a byte** del
> LICENSE en `raw.githubusercontent.com/<slug>/HEAD/<ruta>`, sobre **9 rutas** y decidiendo la
> familia **por la FRASE DE CONCESIÓN, no por el título** (lección `2059g-R2` de `gaming`, adoptada
> aquí). **Canal 3:** campo `archived` de `search/repositories`.
> 🔴 **No se usó `gh api repos/{slug}`: devuelve 403 para todo repo no adjunto y FABRICA AUSENCIAS.**

| Agente / herramienta | Repo | ★ | Licencia (leída por bytes) | Push | Qué hace en ESTE plano |
| --- | --- | --- | --- | --- | --- |
| **Probo** | [`getprobo/probo`](https://github.com/getprobo/probo) | **1.608** | ✅ **MIT** (1.084 B, `sha256₁₂ f823e49e5f2f`, frase de concesión) | activo | 🥇🥇🥇 **La pieza de cabecera del plano.** GRC autoalojable con **riesgo de proveedor**, DPIA/TIA, revisiones de acceso y flujos de aprobación de documentos — y **270+ herramientas MCP** más CLI y GraphQL, de modo que **un agente LLM lee y escribe el expediente del deber delegado**. Es el único MIT del censo que cubre el ciclo entero |
| **Nth Party Finder** | [`grcengineering/nthpartyfinder`](https://github.com/grcengineering/nthpartyfinder) | 5 | ✅ **MIT** (1.071 B, `sha256₁₂ a6e4d1eedb33`) | **2026-12-18** | 🥇🥇🥇 **La más on-plane de las 16.** CLI en Rust que **camina la cadena hasta la enésima parte** por DNS, *certificate transparency*, **raspado de páginas de subencargados de trust centers**, tráfico web y enumeración de subdominios, **adjuntando a cada relación la EVIDENCIA de la que se infirió**. Corre *offline* con NER embebido |
| **Openlane** | [`theopenlane/core`](https://github.com/theopenlane/core) | 363 | ✅ **Apache-2.0** (11.346 B, `sha256₁₂ 2110bdb08b92`) | **2026-12-22** | 🥇🥇 Automatización de cumplimiento que **sigue personas, sistemas y PROVEEDORES en alcance**, con **cuestionarios y evaluaciones de proveedor**. Es la capa de «pregúntale al proveedor y guarda la respuesta» |
| **compliance-trestle** | [`oscal-compass/compliance-trestle`](https://github.com/oscal-compass/compliance-trestle) | 300 | ✅ **Apache-2.0** (11.357 B, `sha256₁₂ 89c7f0b9295d`) | **2026-12-22** | 🥇🥇 Redacta, valida y transforma **OSCAL** como código. Es el único camino permisivo para **emitir el artefacto hacia arriba en formato legible por máquina** |
| **Open Policy Agent** | [`open-policy-agent/opa`](https://github.com/open-policy-agent/opa) | **12.616** | ✅ **Apache-2.0** (11.356 B, `sha256₁₂ c5accbbd8546`) | activo | 🥇 El motor donde **el *flow-down* se escribe como regla ejecutable**: «ningún subencargado sin autorización previa», «ningún proveedor sin cláusula de auditoría». Rego convierte el art. 28(2) en control |
| **Prowler** | [`prowler-cloud/prowler`](https://github.com/prowler-cloud/prowler) | **15.498** | ✅ **Apache-2.0** (11.347 B, `sha256₁₂ fbf585c03fc8`) | activo | 🥇 Genera la **evidencia técnica** que el obligado enseña hacia arriba cuando le ejercen el derecho de auditoría |
| **YATAS** | [`padok-team/yatas`](https://github.com/padok-team/yatas) | 344 | ✅ **Apache-2.0** (11.356 B, `sha256₁₂ 43070e2d4e53`) | activo | Auditoría automatizada de cuentas cloud; segunda fuente de evidencia, útil cuando el cliente exige **dos** |
| **Mike OS** | [`open-legal-products/mike`](https://github.com/open-legal-products/mike) | **4.643** | ✅ **MIT** (1.081 B, `sha256₁₂ 33a814a11aa1`) | **2026-12-22** | 🔴 **CORRECCIÓN DE FUENTE SECUNDARIA:** el comentario que lo recomienda lo da por **AGPL-3.0**. **Es MIT por los dos canales** (insignia MIT + frase de concesión en 1.081 B). Plataforma legal tipo Harvey, autoalojable: es el *front* del despacho sobre el que cuelga todo lo anterior |
| **openCompliance** | [`1lker/openCompliance`](https://github.com/1lker/openCompliance) | 7 | ✅ **Apache-2.0** (11.357 B, `sha256₁₂ 58d1e17ffe51`) | **2026-12-22** | Joven y pequeño, pero **permisivo y empujado hoy**. Candidato a *fork* antes que a dependencia |
| **subprocessors-page** | [`neowolf3020-yc9ud/subprocessors-page`](https://github.com/neowolf3020-yc9ud/subprocessors-page) | 31 | ✅ **MIT** (1.078 B, `sha256₁₂ aef734225e48`) | 2026-07-30 | ⚠️ **No es software: es una *skill*** (`npx skills add`) que redacta la **tabla pública de subencargados** con política de aviso y la consigna explícita de **no inventar proveedores**. **Sólo 2 refs en `ls-remote`** ⇒ trátese como plantilla, no como dependencia |
| **CourtListener** | [`freelawproject/courtlistener`](https://github.com/freelawproject/courtlistener) | 1.047 | ⚠️ **AGPL-3.0** (35.139 B, `sha256₁₂ 8774cb71082f`) | activo | Fuera de plano estricto; se mantiene por continuidad de la KB. **Copyleft fuerte: no vendorizable en producto cerrado** |

🔴 **Y la fila que NO se escribe: `Syskape/compai`.** Un artículo de prensa técnica de **abril de
2026** lo recomienda como la vía open source al SOC 2 / ISO 27001. **`git ls-remote` devuelve 0
refs: el slug NO RESUELVE.** No se incluye como hallazgo. ⇒ **Un listicle de ocho meses ya apunta a
un repo inexistente, y ningún canal de insignia lo habría detectado porque no hay insignia de un
repo que no está.**

### 🔴 EL AGENTE QUE ESTE PLANO NO TIENE

**No hay agente que ACREDITE el deber hacia arriba de forma legible por máquina y específica del
sector legal.** Lo que hay es: un **raspador** para descubrir la cadena (5 ★), un **esquema
abandonado** que la representa como hipervínculo (ver `repos/foundations.md`), y **OSCAL**, que es
dominio público pero **centrado en controles de seguridad y sin modelo de subencargado**.
⇒ **Novena confirmación de `T28`: lo permisivo vivo está en la capa de librería y de plataforma; el
artefacto que el regulador exige se construye.**

## 🔎 Método del pase 44 (2026-12-22) — **EL PLANO DEL DEBER QUE SE COMPRA**: el tier del agente existe, es permisivo y es de SEGUROS; el del abogado no existe, y las nueve capturas de idioma que casi lo ocultan

**El plano.** El objeto es **quién PAGA cuando el deber se incumple**: la póliza de
responsabilidad civil profesional, la fianza y el tercero que absorbe la consecuencia por un
precio. Los 43 planos anteriores de esta KB miden **quién debe**; ninguno medía **quién paga**.
🥇 **Tercera industria de la flota que nomina este plano de forma independiente** (c58 de
`gaming`, `2059-G8` de `enterprise`).

### 🥇🥇🥇 LA LEY DEL PASE: **la cuantía asegurada es INVERSA a lo fuerte que el régimen habla del deber del abogado**

| Región | ¿Deber de asegurarse? | Técnica | Cifra dura |
| --- | --- | --- | --- |
| **EMEA** (Ing. y Gales) | ✅ **SÍ, universal** | **Minimum Terms and Conditions** de la SRA: el regulador no sólo obliga, **PRECIA el contrato** | **£2 M** por reclamación; **£3 M** para *recognised / licensed bodies*; **6 años** de *run-off*; **costes de defensa SIN tope** |
| **APAC** | ⚠️ **PARTIDO, y es la región más desigual** | Australia obliga por la *Legal Profession Uniform Law*; Singapur **desde 1991**; India no; **Japón tampoco** | **A$2 M** por reclamación (AU) · **1991** (SG) · 🥇 **Japón: 0 deber y 74 % de contratación** |
| **North America** | 🔴 **NO — el deber se CONVIRTIÓ en DIVULGACIÓN** | **Oregón es el único estado** que lo exige a todos los colegiados en activo; el resto obliga a **declarar si se tiene**, no a tenerlo | **US$300 K** por reclamación y **300 K** agregado (Oregon RPC 1.8A, vía el *Professional Liability Fund*) · Idaho 100 K/300 K sólo ejercicio privado |
| **LATAM** | 🔴 **NO — ni deber ni cifra** | Brasil: **no lo exige ninguna ley** y la OAB **sólo lo fomenta**; la presión real es **contractual** (grandes clientes y órganos públicos piden el comprobante) | **cero** instrumentos estatutarios |

🥇🥇🥇 **La inversión, dicha con la resta:** la ÚNICA región de NA que obliga lo hace con
**US$300 K**, y el suelo de EMEA es **£2 M** — **del orden de 6,6 veces más**. **La región que
más obliga es la que más dinero exige, y la que menos obliga sustituyó el seguro por un deber de
DECIR si se tiene.** 📌 **Y eso encaja exactamente con el eje de EE. UU. que esta KB lleva midiendo
desde el pase 3 (`DIVULGAR → VERIFICAR → LITIGAR`): aquí EE. UU. vuelve a `DIVULGAR`, sobre un
objeto nuevo.** ⇒ **Deber y dinero están DESACOPLADOS**, y Japón lo prueba por el otro extremo:
**sin deber alguno llega al 74 %**, más cobertura efectiva que los 49 estados que no obligan.

### 🥇🥇 El tier del agente SÍ existe — pero es de SEGUROS, no de abogacía

**Nueve filas reales, licencia leída en bytes por `raw.githubusercontent`, ninguna inferida.**

| Agente | Repo | Licencia (bytes) | ★ | Último push | Para qué sirve en el plano |
| --- | --- | --- | --- | --- | --- |
| **Harvey LAB** | [harveyai/harvey-labs](https://github.com/harveyai/harvey-labs) | ✅ **MIT** (1.066 B · norm. **1.021**) | **1.777** | **2026-12-22** | 🥇 *Legal Agent Benchmark*: evalúa agentes sobre **trabajo jurídico real**, 24 áreas de práctica + contratación. **Es el banco de pruebas del que carecía el tier del abogado** |
| **Claims Processing Hack** | [microsoft/claims-processing-hack](https://github.com/microsoft/claims-processing-hack) | ✅ **MIT** (1.073 B · norm. **1.021**) | 37 | 2026-07-22 | Tramitación agéntica de **siniestros** de principio a fin |
| **Agentic claims on EKS** | [aws-samples/sample-agentic-insurance-claims-processing-eks](https://github.com/aws-samples/sample-agentic-insurance-claims-processing-eks) | ✅ **MIT-0** (947 B) | 27 | 2025-11-26 | Mismo oficio, desplegado sobre Kubernetes |
| **Underwriting gen-AI** | [aws-samples/aws-insurance-underwriting-gen-ai](https://github.com/aws-samples/aws-insurance-underwriting-gen-ai) | ✅ **MIT-0** (947 B, **mismo hash**) | 21 | 2024-10-23 | **Suscripción**: el paso que decide si el deber se asegura y a qué precio |
| **Underwriting workbench** | [aws-samples/sample-genai-underwriting-workbench-demo](https://github.com/aws-samples/sample-genai-underwriting-workbench-demo) | ✅ **MIT-0** (925 B) | 16 | 2026-12-01 | Mesa de trabajo del suscriptor |
| **Mortgage underwriting agents** | [confluentinc/workshop-mortgage-underwriting-agentic-system](https://github.com/confluentinc/workshop-mortgage-underwriting-agentic-system) | ✅ **Apache-2.0** (11.358 B) | 40 | **2026-12-22** | Suscripción agéntica **sobre flujo de eventos**: la pieza de arquitectura, no el demo |
| **Agentic AI Hack** | [martaldsantos/agentic-ai-hack](https://github.com/martaldsantos/agentic-ai-hack) | ✅ **MIT** (1.073 B · norm. **1.021**) | 68 | 2025-09-23 | Siniestros multi-agente |
| **Credibility-gated underwriting** | [ftsboy1/credibility-gated-underwriting-xai](https://github.com/ftsboy1/credibility-gated-underwriting-xai) | ✅ **MIT** (1.056 B · norm. **1.021**) | 106 | 2026-07-28 | Suscripción **explicable con puerta de credibilidad** — lo más cercano a una decisión auditable |
| **Kancelaria Lex** | [AI4CharityPL/kancelaria-lex](https://github.com/AI4CharityPL/kancelaria-lex) | ✅ **MIT** (1.069 B · norm. **1.021**) | 61 | 2026-08-23 | IA **100 % local** sobre expedientes de despacho (Polonia) — **EMEA**, y el único del tier jurídico |

### 🔴 EL AGENTE QUE ESTE PLANO NO TIENE

**No existe un solo agente open source que tramite la póliza de responsabilidad civil del
ABOGADO.** La sonda del término exacto —`professional indemnity in:name`— devuelve **2 repos en
todo GitHub**, ambos de **0 ★** y **sin fichero de licencia**
([`timibolu1/Professional-Indemnity-Insurance-System`](https://github.com/timibolu1/Professional-Indemnity-Insurance-System),
[`saleembabu8007-cmd/Medical_professional_indemnity`](https://github.com/saleembabu8007-cmd/Medical_professional_indemnity)),
y el segundo es **médico, no jurídico**. 📌 **Lo que existe es el agente del ASEGURADOR; lo que
no existe es el del ASEGURADO.** ⇒ Octava confirmación de `T28`.

### 🥇🥇🥇 Y la constante de licencia, medida y con SU CORTE declarado

**Cinco MIT, cinco tamaños crudos DISTINTOS —1.056 · 1.066 · 1.069 · 1.073 · 1.073 B— y UN SOLO
cuerpo normalizado: `1.021 B`, hash `a7f0fb6b5913`, 5 de 5.** El crudo varía **17 B** porque
varía la línea de copyright; el cuerpo es **byte-idéntico**.
🔧 **Corte declarado (la KB obliga a citarlo):** se eliminan la línea de título, la de copyright
y las líneas en blanco. Esta KB publicó `1.022` en el c54 y `1.023` en el c55 con **otros cortes**
⇒ **tres valores de la MISMA licencia por tres cortes distintos, y el número sin su corte no es un
dato.** 📌 **La familia MIT-0 tiene la suya: `947 B` con título y `925 B` sin él — el delta de
`22 B` ES la línea `MIT No Attribution`.**

## 🔎 Método del pase 43 (2026-12-19) — **EL PLANO DE LA COSA QUE CRUZA UNA FRONTERA**: el tier existe, está POBLADO y pesa 43 ★, y el referente resulta ser el eje

> **La pregunta del pase:** el p42 midió el deber de LEER sobre un objeto que es una **PERSONA** (cribar
> una parte, resolver un titular real) y le salieron **1.734 ★**. Aquí se conserva el deber, se conserva
> la lectura, se conserva **el esquema ajeno**, y se cambia **sólo el referente**: una **MERCANCÍA CON
> PARTIDA ARANCELARIA**. ¿Sigue el tier?
>
> **Respuesta: no sigue. 1.734 ★ contra 43 ★ = 40 : 1 cambiando una sola variable.**
>
> **Fronteras selladas ANTES de la primera búsqueda** (`compose/predicciones_pase43.md`, **13.688 B**,
> `sha256₁₂ d3a573ce7e49`, `2026-12-19T01:37:21Z`), las dos, y las dos se publican.
> **Verificación:** existencia por `git ls-remote --exit-code --symref` (**23 de 23 vivas, 0 muertas**,
> re-verificadas justo antes del commit) contra **dos controles inventados** (`rc=128`); metadatos por
> `gh api search/repositories`; **licencia LEÍDA POR BYTES** con el instrumento que esta KB ya tenía
> desde el p40, **heredado por `importlib` y no reescrito**.
> 🔴 **Dos de los repos de abajo no están en `main`** (`portalunico.siscomex.gov.br` → `master`,
> `hs-code-classifier` → `master`): clonar con la rama equivocada da 404.

### 🎯 El tier del plano — once filas, once repos reales y verificados

★ y licencia medidos el **2026-12-19**. La columna de licencia dice **qué se leyó**, no qué insignia
muestra la web. `corte` = corte MIT del grant (sin título, sin línea de copyright), constante de flota
**1022 B**.

| Agente / herramienta | ★ | Licencia (leída en bytes) | Región (por lista implementada) | Qué hace, y su límite declarado |
|---|---:|---|---|---|
| [`leogregianin/siscomex-ncm`](https://github.com/leogregianin/siscomex-ncm) | 26 | **MIT** · crudo 1.063 B → `corte 1022 B / 21a2121221d2` | **LATAM** | 🥇 **La pieza MÁS on-plane de TODO el plano, y es brasileña.** Acceso por API a la **NCM** (Nomenclatura Común del Mercosur) vía **Siscomex**. 🔴 **Límite: `pushed_at` 2025-06-07 ⇒ DORMANTE** bajo el umbral de este pase (vivo = ≥ 2026-06-19). |
| [`samuelfac/portalunico.siscomex.gov.br`](https://github.com/samuelfac/portalunico.siscomex.gov.br) | 14 | **MIT** · `corte 1022 B / 21a2121221d2` | **LATAM** | Clases de la API del **Portal Único de Comercio Exterior** brasileño. **Vivo** (push 2026-12-10) y en **`master`**. Es la vía de integración, no el clasificador. |
| [`DaccioZilla/Tributa-es-por-NCM`](https://github.com/DaccioZilla/Tributa-es-por-NCM) | 7 | 🔴 **SIN fichero de licencia en raíz** (enumerado con `ls-tree`, no adivinado) | **LATAM** | Tributación **por NCM**: resuelve la carga fiscal a partir de la partida. 🔴 **Sin licencia ⇒ Globant no puede construir encima.** Dormante (2020). |
| [`gajendrasharma-ai/RAG_Based_ECCN_Classifier`](https://github.com/gajendrasharma-ai/RAG_Based_ECCN_Classifier) | 5 | 🔴 **NONE** (sin fichero de licencia) | **North America** | 🥇 **EL ÚNICO clasificador ECCN de control de exportación que existe en abierto.** API REST que clasifica productos en su ECCN por RAG. 🔴 **Cinco estrellas y sin licencia es TODO lo que el mundo abierto ofrece para el régimen EAR.** |
| [`caneto/ServicoDllSiscomex`](https://github.com/caneto/ServicoDllSiscomex) | 5 | **MIT** · `corte 1022 B / 21a2121221d2` | **LATAM** | DLL de servicio para integración con Siscomex. Dormante (2022), en **`master`**. |
| [`ShahinHasanov90/hs-code-classifier`](https://github.com/ShahinHasanov90/hs-code-classifier) | 2 | **MIT** · crudo 1.071 B → `corte 1022 B / 21a2121221d2` | EMEA | Clasificador SA por ML (TF-IDF jerárquico + LightGBM) desde descripción de mercancía, **EN/RU/AZ**. Predice capítulo (2), partida (4) y subpartida (6). **Vivo** (push 2026-12-13), en **`master`**. |
| [`wharfe/tariff-engine`](https://github.com/wharfe/tariff-engine) | 1 | 🔴 **NONE** | Global | Motor **determinista** de clasificación SA, sin dependencias en tiempo de ejecución, con rutas de razonamiento y puntuación de confianza. 🔴 **Cubre 20 capítulos de 99 ⇒ una quinta parte de la nomenclatura.** |
| [`mysukriramli/hs-tariff-decision-tree-wire`](https://github.com/mysukriramli/hs-tariff-decision-tree-wire) | 1 | 🔴 **NONE** | Global | Árbol de decisión arancelario acotado a **un solo producto (cable)**. Útil como patrón, no como cobertura. |
| [`silvia-mov/nomenclaturas-y-correlaciones-del-mercosur`](https://github.com/silvia-mov/nomenclaturas-y-correlaciones-del-mercosur) | 1 | **MIT** · `corte 1022 B / 21a2121221d2` | **LATAM** | **NCM y tablas de correlación entre versiones** de la nomenclatura. 🥇 **La pieza que resuelve el problema que nadie más de la tabla toca: qué pasa con una clasificación cuando la nomenclatura CAMBIA.** Vivo y nuevo (creado 2026-11-13). |
| [`hscode-info/hscode`](https://github.com/hscode-info/hscode) | 0 | **MIT** · crudo 1.063 B → `corte 1022 B / 21a2121221d2` | EMEA | SDK TypeScript + CLI + **servidor MCP para agentes** sobre el arancel **TARIC** de la UE: clasifica en SA / NC / TARIC y da derechos de importación. 🔴 **Límite: es cliente de una API alojada propia (`hscode.info`) ⇒ el dato no viene de lista primaria.** |
| [`Danialpro2k04/tariffai`](https://github.com/Danialpro2k04/tariffai) | 0 | 🔴 **NONE** | Global | Clasificación autónoma a 6 dígitos sobre esquemas de la **OMA**, con búsqueda híbrida (Qdrant + BM25) y razonamiento LangGraph. |

**★ total del tier = 43.** Umbral sellado: **POBRE = ≤ 50**. ⇒ **POBRE, y por sólo 7 ★ de margen**, lo
que se publica porque el veredicto habría cambiado de signo con un repo mediano más.

### 🔴🔴 LA FILA QUE NO ESTÁ EN LA TABLA PORQUE NO EXISTE

La búsqueda web devolvió, con descripción detallada y verosímil, un
**`rikiosso/dualuse-classifier`** — *«Classifies a technology under Annex I of Regulation (EU)
2021/821. Every citation is checked against the consolidated text before you see it»*. **No existe.**
`git ls-remote` → **`rc=128`**; `search/repositories repo:` → **`422`**; `git clone` → pide
credenciales. **Las mismas tres respuestas que mis dos controles inventados.**
📌 **El único clasificador de doble uso de la UE dedicado que el mundo ofrece es un 404 con buena
prosa. Una descripción detallada no es existencia, y por eso la regla de esta KB es verificar ANTES de
escribir la fila — aquí habría entrado como el hallazgo principal del pase.**

### ⚠️ Un renombrado detectado por DESACUERDO DE CANAL, y la corrección del método de la flota

`Mickeyzer/tariffsense` (nombre que dio la web) da **`rc=0`** en `ls-remote` y **`422`** en
`search repo:` — la firma que `gaming` c57 bautizó como mudanza. **Lo es:**
`Mickeyzer/tariffsense` y `Mickeyzer/precedent` devuelven **el MISMO `HEAD`
`c6fb5d1edefda91278c7674402418779013fbd62`**, y el indexado —el vigente— es **`precedent`**.
🔴 **Pero el camino hasta ahí corrige la receta:** primero concluí «no está mudado» apoyándome en
`git remote -v` **tras clonar**, y eso NO ES UN CANAL — `git remote -v` se limita a repetir la URL que
se le tecleó, así que no puede delatar jamás una redirección. Lo que destapó el caso fue el
**CONTENIDO** (el título del README decía `# Precedent` y el badge de CI apuntaba a otro nombre), y lo
que lo PROBÓ fue la **identidad de `HEAD` entre los dos nombres**.
📌 **El tercer canal es `git ls-remote <nombre_candidato> HEAD`, no el clon.** Queda implementado y con
prueba de regresión en `compose/code/p43-cosa-que-cruza-frontera/sonda_referente.py`.

## 🔎 Método del pase 36 (2026-12-11) — **EL PLANO DEL DEBER DE MANTENER VIGENTE**, y la capa agéntica que lo cubre existe y es permisiva

> **La pregunta del pase:** cuando la norma citada cambia, ¿qué agente se da cuenta, y qué agente
> avisa al dictamen que la citaba?
>
> **Grado de fuente, sin inflarlo:** tres textos leídos verbatim con `sha256` —`ai-act/art-006.md`
> (**4.844 B / `f88086eb926e`**), `ai-act/art-072.md` (**2.163 B / `054b42845811`**) y la primaria
> `apache.org/licenses/LICENSE-2.0.txt` (**11.358 B / `cfc7749b96f6`**)—. Los dos primeros son
> **espejo de grado alto, no diario oficial**: vienen del corpus consolidado de
> `lexifina/european-union-law`, no de EUR-Lex, que sigue bloqueado por política de red.
> **Toda licencia de la tabla está leída byte a byte; ninguna fila viene de una insignia.**

### 🎯 Agentes y herramientas del plano — once filas, once repos reales

| Agente / herramienta | ★ | Licencia (leída en bytes) | Región | Qué hace, y su límite declarado |
|---|---:|---|---|---|
| [`open-legal-products/mike`](https://github.com/open-legal-products/mike) | 4.601 | **MIT** · 1.082 B / `f938640f1f70` · invariante OK | Global | Plataforma legal AI open source más grande que existe. 🔧 **Corregido aquí: `75e699332c95` de `repos/foundations.md` L2244 era el hash obsoleto**, y un blog muy indexado sigue llamándola `AGPL-3.0` |
| [`stella/stella`](https://github.com/stella/stella) | 298 | **Apache-2.0** · 9.984 B / `2fe6060f4405` · invariante OK | Global | *Workspace* jurídico abierto. **PR #2261 añade «leer un estatuto en una fecha»**: la pieza exacta del plano. ⚠️ **PR sin leer (`3036-G5`)** |
| [`eliask/lawvm`](https://github.com/eliask/lawvm) | 14 | **MIT** · invariante OK | Global | 🥇 Compila actos de reforma escritos por humanos en texto **point-in-time** auditable. La implementación más on-plane que existe |
| [`evolsb/claude-legal-skill`](https://github.com/evolsb/claude-legal-skill) | 533 | **MIT** · invariante OK | Global | Revisión de contratos con detección de riesgo CUAD y *redline*. El permisivo con más masa de la capa agéntica |
| [`thomasunise/casecite`](https://github.com/thomasunise/casecite) | 355 | **Apache-2.0** · invariante OK | North America | RAG jurídico autoalojado; su *citation check* **busca lenguaje de tratamiento negativo** en las sentencias citantes. ⚠️ **Su propio README dice que no sustituye a Shepard's/KeyCite** |
| [`ThomasMoreAI/legal-skills-open`](https://github.com/ThomasMoreAI/legal-skills-open) | 158 | 🔴 **insignia `Apache-2.0` sobre texto de Apache MODIFICADO** · 9.941 B / `9e0865150556` | Global | Biblioteca abierta de *skills* jurídicas `SKILL.md` para agentes MCP, **39 jurisdicciones**. 🔴 **Usable técnicamente, NO bajo razonamiento Apache: §4(d) y §9 alterados (`3036-R6`)** |
| [`Angelthebestone/Normativa-colombiana-MCP`](https://github.com/Angelthebestone/Normativa-colombiana-MCP) | 7 | **Apache-2.0** · invariante OK | LATAM | Servidor MCP de leyes, decretos y jurisprudencia de Colombia. **La única pieza agéntica permisiva de LATAM medida en este plano** |
| [`ChangkeunJ/australian-law-mcp`](https://github.com/ChangkeunJ/australian-law-mcp) | 8 | **MIT** · invariante OK | APAC | MCP sobre el Federal Register of Legislation australiano. **La arquitectura que el pase 35 prescribió para APAC (MCP sobre API oficial), ya existente y permisiva** |
| [`igorsaevets/krokai-law`](https://github.com/igorsaevets/krokai-law) | 3 | **MIT** · invariante OK | Global | Verificador de citas **y de cita literal** en documentos jurídicos. Push **2026-12-11** |
| [`AdebanjiAdelowo/legal-research-rag`](https://github.com/AdebanjiAdelowo/legal-research-rag) | 0 | **MIT** · invariante OK | North America | RAG de *case law* federal de EE.UU. 🟢 **Y su README declara su propio límite: «does not know whether a case has been overruled, reversed or superseded»** — honestidad poco común |
| [`skirby359/wa-cite-check`](https://github.com/skirby359/wa-cite-check) | 0 | 🔴 **SIN FICHERO DE LICENCIA** (`LICENSE`/`.md`/`.txt`/`COPYING`/`LICENCE` en `HEAD`: 404) | North America | Auditor offline de citas en escritos: marca autoridad **derogada o revocada**, que es el modo de fallo que está produciendo sanciones judiciales. 🔴 **Legalmente inutilizable para un cliente: el precedente existe y el código no se puede tomar** |

**Once filas, todas con repo real, licencia real y límite declarado.** Las dos últimas están
deliberadamente en la tabla con su defecto a la vista: **la pieza más on-plane de North America es la
que no tiene licencia.**

### 🥇🥇 `3036-R10` — **la capa agéntica de este plano SÍ es permisiva, y eso refuta mi propia predicción sellada**

Predije (`36-P7`) que el *point-in-time* abierto estaría dominado por copyleft o por repos sin
licencia, extrapolando el patrón que el pase 35 midió en `org:laws-africa` (la única pieza MIT era la
única muerta). **Falso.** Cinco piezas permisivas vivas con la licencia verificada en el cuerpo:
`lawvm` (MIT), `australian-law-mcp` (MIT), `krokai-law` (MIT), `claude-legal-skill` (MIT) y
`Normativa-colombiana-MCP` (Apache-2.0).
📌 **Lección: el patrón de un `org:` no se extrapola a un plano. `laws-africa` es copyleft porque es
infraestructura estatal africana, no porque el *point-in-time* lo sea.**

### 🔴 Lo que esta página NO puede afirmar de este plano

- **Ningún repo se ha ejecutado ni leído por dentro** (`3036-G5`): todo es metadato de API, bytes de
  licencia y ficheros de datos del propio corpus. **Ninguna de las once filas está probada en
  funcionamiento.**
- **Ninguna de las once piezas implementa la NOTIFICACIÓN**: detectan o verifican, pero **ninguna
  avisa a un dictamen ya emitido de que la norma que citaba cambió**. Ése es el hueco de producto del
  plano, y está medido: `statute amendment tracking` = **0 repos** (`3036-G6`).
- **`wa-cite-check` no es recomendable** pese a ser la más on-plane: sin licencia no hay cesión de
  derechos. Se publica aquí **como precedente de diseño**, no como dependencia.

## 🔎 Método del pase 35 (2026-12-11) — **UN TERCER Y UN CUARTO CANAL, Y LOS DOS CAMBIAN FILAS**

Los pases 20–34 verificaban por **dos canales**: (1) API de búsqueda de GitHub (`search/repositories`
con `repo:<owner>/<name>`: existencia, SPDX, estrellas, `archived`, `pushed_at`, rama) y (2) lectura byte a
byte del `LICENSE` por `raw` sobre `/HEAD/`. **Ambos se reconfirman hoy y ambos siguen siendo necesarios.**
Este pase añade dos que no se habían probado nunca y que **corrigen filas reales**:

3. **La COLA del `LICENSE` y la sección *License* del `README`.** Ahí vive el *carve-out* de datos, y el
   badge SPDX no puede verlo. `head -c 90` —lo que hacía el método anterior— **no lo ve jamás**.
4. **`git clone` del repo, y por la ETIQUETA que se va a fijar, no por `HEAD`.** 🟢 **Y funciona sobre
   repos NO adjuntos a la sesión**: `ZongziForu/cn-law-hub`, `lexifina/peru-law` y
   `lexifina/south-africa-law` clonaron sin `add_repo`. La creencia heredada de que sólo se podía leer
   `raw` de ficheros sueltos era falsa.

> 🔴 **Y LA REGLA DEL PASE 34 QUE HAY QUE REVERTIR, porque CONTRADICE a `P13`:** prescribía *«siempre
> `/HEAD/` en las URL raw»*. 🔵 **`compose/patterns.md` `P13` («Gate de licencia por *tag*») ya decía lo
> contrario desde un pase anterior, con script e instancia (`tw-legal-rag`: MIT → Elastic License 2.0 en
> v2.0.0). El mérito de la regla es de `P13`; donde choquen, gana `P13`.** Lo que aporta este pase es una
> instancia **en la dirección contraria** (restrictiva → permisiva, con expiración programada en la §8 de la
> propia licencia, leída en el tag):
> `ZongziForu/cn-law-hub` es `Apache-2.0` en `HEAD` (11.357 B `c71d239df917`) y **«CN Law Hub Temporary
> Competition License v1.1» en la etiqueta `v2.0.2`** (15.820 B `7da4a9a07127`), comprobado clonando
> `--branch v2.0.2`. **Dos licencias para el mismo código, y las elige el ref que fijas.** Un equipo que
> vendoriza por etiqueta —lo reproducible— se lleva la restrictiva. **Verifica en el ref que vas a fijar.**
>
> ⚠️ **Lo que sigue bloqueado y se reconfirma:** `gh api repos/<owner>/<name>` da **403** para repos no
> adjuntos mientras `search/repositories` devuelve los mismos campos de los mismos repos; y `curl` sobre
> `github.com` devuelve 403 **del proxy**, no del repo.
>
> 🟢 **Lo que estaba declarado bloqueado y HOY NO LO ESTÁ, y por eso no se hereda nunca un canal:** el
> derecho primario. Catorce pases (20–34) escribieron que no se podía leer ni un texto regulatorio porque
> `eur-lex.europa.eu`, `law.go.kr` y `planalto` dan `HTTP 000`. **Cierto sobre esos hosts e irrelevante:**
> el **Reglamento (UE) 2024/1689 consolidado (en vigor 2026-07-27)**, **11 U.S.C. § 1182** y la **Ley 31814
> del Perú** se han leído hoy, artículo por artículo, por `raw.githubusercontent.com` y `git clone`.
> Detalle y límites en `agents/trending.md` (`3035-P1`, `3035-P2`).

### 🔧 Corrección aplicada a la tabla de abajo

La fila de **`mike`** decía **`AGPL-3.0`** y es **`MIT`** (1.082 B `f938640f1f70`; SPDX de la API = `MIT`;
README: *«Mike is available under the MIT License»*). 🔵 **El hallazgo no es de este pase** — está en la
L1927 de este mismo fichero desde un pase anterior. 🔴 **El defecto que sí es de este pase: la corrección
nunca se propagó a las tablas vivas, y seguía publicada mal en SEIS ficheros** (`agents/top.md`,
`verticals/solutions.md`, `intel/market.md`, `intel/trends.md`, `repos/foundations.md`,
`compose/patterns.md`). **Corregidos los seis.** 📌 *Una corrección archivada y no propagada no es una
corrección: es una nota al pie sobre un error que sigue publicado.* **Consecuencia comercial: la plataforma
legal AI open source más grande que existe (4.598★, push 2026-12-10) es base de código utilizable en
producto cerrado, no sólo benchmark.**

⚠️ **Discrepancia que no resuelvo:** `repos/foundations.md` L2244 da para ese `LICENSE` de 1.082 B el hash
`75e699332c95`; `verticals/solutions.md` L1166 y la lectura de hoy dan `f938640f1f70`. Mismo fichero, mismo
tamaño, dos hashes. Quien lo use como huella, que lo recompruebe.

### 🆕 Agentes nuevos del pase 35 — **3 filas, y son 3 porque son las que hay**

| Nombre | Repo | Licencia (bytes leídos) | País / región | Descripción | Stars | Último commit |
|--------|------|------------------------|---------------|-------------|-------|---------------|
| **rizzo-pii** | [Rizzo-AI-Academy/rizzo-pii](https://github.com/Rizzo-AI-Academy/rizzo-pii) | MIT (1.090 B `3508115b8ed6`) | Italia · **EMEA** | **Guardia de privacidad local-first**: anonimiza el documento *antes* de compartirlo con el LLM. Ocupa el mismo eslabón que Presidio en el patrón base y es la respuesta cuando el cliente no acepta un pipeline de un tercero: **1.346★ y todo en la máquina.** | **1.346** | 2026-11-16 |
| **legal-redline-tools** | [evolsb/legal-redline-tools](https://github.com/evolsb/legal-redline-tools) | MIT (1.070 B `9b7d4477ab2b`) | Global | Emite **Word con control de cambios y PDF en redline** desde una revisión de contrato — *«the same deliverable»* que firma el abogado. Cierra la última milla que `contextgem` deja abierta: extracción tipada → entregable. Del mismo autor que `claude-legal-skill` (MIT, 533★), así que se componen. | 67 | 2026-07-23 |
| **FachuanHybridSystem** (法穿SI Copilot) | [Lawyer-ray/FachuanHybridSystem](https://github.com/Lawyer-ray/FachuanHybridSystem) | **MIT**, 16.750 B — 🔴 el badge dice `NOASSERTION` | China · **APAC** | Copiloto jurídico híbrido, commit de 2026-12-10, 370★. Entra en la KB **por lo que demuestra tanto como por lo que hace**: es el caso que prueba que el badge SPDX también **subestima** derechos, y que un barrido por licencia lo descartaría siendo MIT. | 370 | **2026-12-10** |

**Huecos informados (lo que se buscó y no existe):** `e-discovery open source stars:>50 pushed:>2026-01-01`
→ **0 resultados**. `compliance policy as code regulation stars:>300 pushed:>2026-06-01` → **0**.
`akomantoso legal xml stars:>20` → **0** (el ecosistema Akoma Ntoso vive en `org:laws-africa`, y su motor
`indigo` tiene ★78 — ver `repos/trending.md` `3035-R5`). **Middle East: ninguna búsqueda devolvió un agente
legal AI open source de la región.**

## Método de verificación (2026-11-20) — y una corrección al método anterior

Cada fila se verificó por **dos canales independientes**:

1. **API de búsqueda de GitHub** — `gh api -X GET search/repositories -f q='repo:<owner>/<name>'`.
   Devuelve en una sola llamada: existencia, SPDX, estrellas, `archived`, `pushed_at` y rama por
   defecto.
2. **Lectura byte a byte del LICENSE** desde `raw.githubusercontent.com/<repo>/HEAD/<fichero>`,
   probando `LICENSE`, `LICENSE.md`, `LICENSE.txt`, `LICENCE`, `COPYING`.

> ⚠️ **CORRECCIÓN DE MÉTODO.** El pase del 2026-11-04 escribió en tres ficheros de esta KB que
> la API de GitHub estaba **«bloqueada por el proxy de esta sesión»**. **Se reprobó hoy y NO lo
> está.** Esa creencia heredada costó: `archived` y `pushed_at` **nunca se habían medido en esta
> KB**, y por eso dos renombrados y un repo muerto pasaron inadvertidos. Un canal declarado
> bloqueado por un pase anterior **se vuelve a probar, nunca se hereda**.
>
> ⚠️ Lo que **sí** está bloqueado aquí: `gh api repos/<owner>/<name>` (fuera del scope de la
> sesión) y `curl` sobre `github.com` (devuelve 403 del proxy, no del repo). Usar el canal de
> búsqueda + `raw`. Y **siempre `/HEAD/` en las URL raw**: `OpenSign` está en `staging`,
> `databunker` y `awesome-legal-data` en `master`.

### Por qué hacen falta los dos canales
Ninguno basta solo. `freelawproject/courtlistener` y `OpenSignLabs/OpenSign` devuelven
**`NOASSERTION`** en la API y ambos tienen un AGPL-3.0 perfectamente legible en el fichero:
`NOASSERTION` es un **detector de licencia compuesta o no reconocida, no una ausencia**. A la
inversa, los dos renombrados de abajo son invisibles en `raw` (resuelve por redirección) y sólo
aparecen en la API.

### 🆕 Tercera divergencia de canal — DIAGNOSTICADA MAL EN EL PASE 2, RESUELTA EN EL PASE 3

El pase 2 encontró un repo **ausente en la API de búsqueda pero con `raw` a 200** y concluyó:
*«el repo existe, simplemente no está en el índice de búsqueda»*. **La conclusión era cómoda y
falsa.** Medido hoy por un tercer canal:

| Repo | API búsqueda | `raw` | `git ls-remote` HEAD | Lectura correcta |
|------|--------------|-------|----------------------|------------------|
| `lowtidebuild/contract-review-agent` (slug publicado) | **HTTP 422** | 200 | `e16315dd…` | **Slug obsoleto.** |
| `lowtidebuild/contract-review` (canónico) | **total=1**, ★41, Apache-2.0, `pushed_at=2026-07-24` | 200 | `e16315dd…` | **Es el mismo repo: SHA idéntico.** |

> 🔧 **G-L1 — LA IDENTIDAD DE SHA ES LA ÚNICA PRUEBA DECISIVA DE RENOMBRADO, Y ES BARATA.**
> `git ls-remote https://github.com/<slug> HEAD` **sigue la redirección de renombrado** y devuelve
> el SHA. Si el slug viejo y el candidato nuevo devuelven **el mismo SHA**, son el mismo
> repositorio, y eso es una prueba criptográfica, no un parecido.
>
> Esto **sustituye** la prueba que esta KB usaba. El pase 2 acreditó el renombrado de Presidio con
> *«LICENSE idéntico en ambos: 1.084 B, mismo MD5»*. **Un MD5 de LICENSE igual acredita que dos
> repos usan la misma licencia, no que sean el mismo repo** — y como el texto MIT sólo varía en la
> línea de copyright, miles de repos del mismo autor colisionan ahí. Reverificado hoy por SHA:
> `microsoft/presidio` ≡ `data-privacy-stack/presidio` (ambos `da946811…`) y
> `JSv4/OpenContracts` ≡ `Open-Source-Legal/OpenContracts` (ambos `56ca972a…`). **Los dos
> renombrados del pase 2 son correctos; la prueba que se dio de ellos, no.**

> 🔧 **G-L2 — HTTP 422 NO SIGNIFICA «CANAL BLOQUEADO», SIGNIFICA «ESE SLUG NO ES BUSCABLE».**
> La API no devuelve `total_count: 0` para un slug inexistente: devuelve **422 Validation Failed**
> («the listed users and repositories cannot be searched…»). Con una consulta de control que
> funciona en la misma llamada (`repo:torvalds/linux` → total=1), **un 422 es un dato sobre el
> slug, no sobre el instrumento.** Es exactamente el error que llevó al pase del 2026-11-04 a
> declarar la API «bloqueada por el proxy» y congelar una columna entera de esta KB durante un mes.

> 🔧 **G-L3 — `gh api repos/<owner>/<name>` NO ES UN INSTRUMENTO DE EXISTENCIA EN ESTA SESIÓN.**
> Devuelve **403 «GitHub access to this repository is not enabled for this session»** para
> *cualquier* repo no adjunto, incluidos los que existen con certeza (se probó contra
> `docling-project/docling`, 70.826★: también 403). **Un pase que lea ese 403 como «el repo ya no
> existe» borraría filas vivas.** Canales válidos aquí: `search/repositories`, `raw` y
> `git ls-remote`. (`curl` sobre `github.com` también da 403 del proxy, no del repo.)

> 🔧 **G-L4 — CUANDO LA API HA PERDIDO EL SLUG, LA BÚSQUEDA DE CÓDIGO LO RECUPERA.**
> `gh api -X GET search/code -f q='"<frase distintiva del README>"'` devolvió el slug canónico
> (`lowtidebuild/contract-review`) que ninguna consulta `repo:` ni `user:` encontraba. Y el mismo
> resultado trajo un segundo repo, `timc81/bridge`, **con la misma frase del README y un SHA
> distinto** (`25947064…`): es una copia, no un renombrado. ⇒ **La misma consulta que recupera el
> slug detecta copias sin atribución** — relevante porque el original es Apache-2.0, que exige
> conservar aviso de copyright y NOTICE.

> ⚠️ **Y lo que el diagnóstico equivocado costó, que es el verdadero motivo de esta sección.**
> Al dar por bueno *«existe, sólo no está indexado»*, el pase 2 publicó la fila con el slug muerto,
> con estrellas **«—»** (sin medir) y con liveness **«activo (raw)»**. Los tres campos eran
> falsos o inciertos y hoy se miden: **★41** (no es un activo relevante por tracción) y
> **`pushed_at` = 2026-07-24, es decir 4 meses dormido** — no «activo». `raw` devolvió 200 y de ahí
> se infirió actividad: **`raw` sirve contenido de un repo abandonado exactamente igual que de uno
> vivo. `raw` acredita existencia, nunca vitalidad.**

> 🔴 **G-L5 — EL FALLO QUE NINGUNA VERIFICACIÓN DE LICENCIA NI DE ESTRELLAS DETECTA:
> *BLANQUEO DE CATEGORÍA*.** Un artículo de prensa de este mes describe **`openclaw/openclaw`**
> como *«un proyecto open source de AI legal»* que se habría convertido en el repo más estrellado
> de GitHub. Medido: **existe, es MIT, y tiene 394.928★** — las tres comprobaciones que hace esta
> KB **pasan limpias**. Su propia descripción es *«The AI that really does things. Any OS. Any
> Platform. The lobster way. 🦞»*: **no contiene ni un término legal. Es un agente de propósito
> general.** Si entrase, sería al instante la fila más prominente y más errónea de la KB, con
> licencia y estrellas impecables.
> ⇒ **La verificación de existencia no puede detectar un error de pertinencia.** Hace falta un
> **canal de pertinencia** separado: leer la `description`/README del propio repo y exigir que el
> vertical aparezca **en palabras del repo**, no del medio que lo cita. Nunca se admite una fila
> por la categoría que le atribuye un tercero. Receta: `compose/patterns.md` → **P15**.

**Barrido completo del pase 3 (auditoría del pase 2, no reescritura):** se reextrajeron **las 65
URL únicas de GitHub** del conjunto de ficheros y se pasaron **las dos canales** más
`git ls-remote`. Resultado: **62 resuelven en la API; 3 devuelven 422 y los 3 están explicados**
— `microsoft/presidio` y `JSv4/OpenContracts` son slugs obsoletos citados a propósito en la tabla
de renombrados, y `lowtidebuild/contract-review-agent` era un renombrado **no detectado**, ahora
resuelto arriba. **0 enlaces roto sin declarar, 0 filas inventadas, 0 cabeceras como dato.**
Las estrellas y `pushed_at` del pase 2 se revalidaron una por una y **coinciden** (desviación
máxima +1★ por crecimiento de unas horas), de modo que **los datos del pase 2 se confirman; lo que
se corrige es un slug, un diagnóstico de método y tres campos de una fila.**

> 📌 **G-L6 — LAS ESTRELLAS SON MONÓTONAS, ASÍ QUE UN VALOR REGISTRADO POR ENCIMA DEL MEDIDO HOY
> ES PRUEBA DE UN REGISTRO MALO, NO DE UNA CAÍDA.** Un repo no pierde estrellas en masa. El
> registro de agosto de esta KB daba *«CourtListener (Apache-2.0, ~2.4k★)»*; medido hoy:
> **1.076★ y AGPL-3.0**. Como 2.400 > 1.076 y eso es imposible, **la cifra de agosto estaba
> inventada o copiada de otro proyecto** — y la licencia también estaba mal. El pase 2 ya lo había
> corregido sin señalar *por qué* era detectable: queda señalado. Aplicar la comparación a
> cualquier cifra heredada: **si bajó, no bajó; estaba mal.**

## Agentes y herramientas destacadas

| Nombre | Repo | Licencia (leída) | País / región de origen | Descripción | Stars | Último commit |
|--------|------|------------------|-------------------------|-------------|-------|---------------|
| **Claude for Legal** | [anthropics/claude-for-legal](https://github.com/anthropics/claude-for-legal) | Apache-2.0 (11.358 B) | EE. UU. · North America | **El líder de la categoría, y esta KB no lo tenía.** Suite de plugins para flujos legales: in-house commercial, privacidad, producto, corporativo, laboral, litigio, regulatorio, gobernanza de AI, IP y docencia (clínicas y estudiantes). Se instala como plugin de Claude Code/Cowork **o** se despliega vía Managed Agents API detrás de tu propio motor de workflow — mismo system prompt, mismas skills. | **10.054** | 2026-11-19 |
| mike | [open-legal-products/mike](https://github.com/open-legal-products/mike) | ✅ **MIT** (1.082 B `f938640f1f70`) — 🔧 **CORREGIDO 2026-12-11 (pase 35)** | EE. UU. · North America | "OSS Legal AI Platform" estilo Harvey. **La plataforma legal AI open source más grande que existe.** Primera publicación 29-abr-2026. 🔴 **Esta fila decía AGPL-3.0 y era FALSO**: tres canales lo desmienten — SPDX de la API = `MIT`, `LICENSE` = 1.082 B `f938640f1f70`, y la sección *License* del README = «Mike is available under the MIT License». **Un pase anterior ya lo había detectado (L1927 de este fichero) y la corrección nunca llegó a la tabla.** Consecuencia práctica: **no es sólo benchmark, es base de código utilizable en producto cerrado.** ⚠️ Los *publishers* de contenido que integra conservan sus propias licencias y avisos. | **4.598** | **2026-12-10** |
| Korean Law MCP | [chrisryugj/korean-law-mcp](https://github.com/chrisryugj/korean-law-mcp) | MIT (1.062 B) | Corea del Sur · APAC | Envuelve **las 42 APIs oficiales del 법제처** (Ministerio de Legislación) en 10 herramientas MCP: leyes, jurisprudencia, reglamentos administrativos, normativa autonómica, tratados e interpretaciones (incl. Agencia Tributaria). **Y contrasta las citas legales de la respuesta del LLM contra el texto original** — verificación de cita como función, no como promesa. Publicado en npm y en el MCP Registry. | **2.904** | 2026-11-20 |
| Claude für deutsches Recht | [Klotzkette/claude-fuer-deutsches-recht](https://github.com/Klotzkette/claude-fuer-deutsches-recht) | Apache-2.0 (11.358 B) | Alemania · EMEA | Plugins, skills y prompts para la práctica jurídica alemana (despachos, departamentos legales, consultoras): instrucción de expedientes, verificación de fuentes, contratos, escritos, memos y propuestas de resolución. Incluye **Testakten** — expedientes ficticios completos para ensayar los flujos sin datos reales. README de 115.817 B. | **1.866** | 2026-11-20 |
| ContextGem | [shcherbak-ai/contextgem](https://github.com/shcherbak-ai/contextgem) | Apache-2.0 | Polonia/UE · EMEA | Extracción estructurada con LLMs: defines *aspects* y *concepts* tipados en lenguaje natural. Devuelve tipos (fecha, número, label, rating, JSON) **con trazabilidad al párrafo/oración de origen**. Lee todos los párrafos — **no hace chunking por retrieval**, así que no se le escapa una cláusula por quedar mal rankeada. | 2.095 | 2026-11-09 |
| CaseCite | [thomasunise/casecite](https://github.com/thomasunise/casecite) | Apache-2.0 (11.358 B) | Global | **El hallazgo más alineado con lo que esta KB dice que pide el mercado.** Plataforma legal RAG self-hosted y BYOK, **sin telemetría**: retrieval híbrido sobre chunks que conocen su sección y página, **cada afirmación contrastada contra el pasaje que cita**, deep research sobre corpus propio + CourtListener, pipeline de contratos con export de redline, y *tabular review* de cientos de contratos con cada valor atado a su pasaje de soporte. Conectores Drive/OneDrive/Box/Dropbox/Filevine/Clio. | 286 | 2026-11-05 |
| Presidio | [data-privacy-stack/presidio](https://github.com/data-privacy-stack/presidio) | MIT (1.084 B) | Global | Detección, redacción, enmascarado y anonimización de PII en texto, imágenes y datos estructurados. Pieza obligatoria antes de enviar documento de cliente a cualquier LLM externo. ⚠️ **RENOMBRADO** — ver aviso abajo. | **11.989** | 2026-11-19 |
| OpenContracts | [Open-Source-Legal/OpenContracts](https://github.com/Open-Source-Legal/OpenContracts) | MIT (1.073 B) | EE. UU. · North America | "The open document intelligence platform for builders and hackers — DMS for the agentic world". Repositorio de contratos + analítica de cláusulas + anotación. Django + frontend JS. ⚠️ **RENOMBRADO** — ver aviso abajo. | 1.550 | 2026-11-20 |
| LawGlance | [lawglance/lawglance](https://github.com/lawglance/lawglance) | Apache-2.0 (11.343 B, `LICENSE.md`) | India · APAC | Asistente legal RAG libre y open source. **Primer activo legal de la India en esta KB** y uno de los pocos no anglosajones con mantenimiento real. | 343 | 2026-09-21 |
| lavern | [AnttiHero/lavern](https://github.com/AnttiHero/lavern) | Apache-2.0 | Global | "An agentic law firm. Yours." 67 agentes especialistas que revisan documentos mediante *evidence-backed debate*, con **human gates obligatorios** (los hallazgos críticos no se entregan sin aprobación humana) y pipeline de verificación de 10 pasos. TypeScript. | 326 | 2026-09-05 |
| claude-legal-skill | [evolsb/claude-legal-skill](https://github.com/evolsb/claude-legal-skill) | MIT | Global | Skill de revisión de contratos con detección de riesgo basada en CUAD y benchmarking de mercado. **Primera medición de estrellas de esta fila**: el pase anterior la publicó con «—». | 518 | 2026-07-23 |
| contract-review | [lowtidebuild/contract-review](https://github.com/lowtidebuild/contract-review) | Apache-2.0 (11.284 B) | Global | Revisión de contratos local-first. Produce **DOCX con tracked changes** (redline interno, limpio externo y reporte), comentarios al margen y recomendaciones de negociación. ⚠️ **SLUG CORREGIDO** en el pase 3: se publicaba como `…/contract-review-agent`, que es un renombrado (mismo HEAD `e16315dd…`). ⚠️ **Y NO ESTÁ «ACTIVO»**: 4 meses sin commits, 41★. Útil como referencia de *cómo* se emite un redline en DOCX, no como base mantenida. | 41 | **2026-07-24** 🪦 |
| Claude para Abogados | [betobetico/claude-para-abogados](https://github.com/betobetico/claude-para-abogados) | Apache-2.0 (11.358 B) | **España** · EMEA | Adaptación declarada de `claude-for-legal` al **ordenamiento jurídico español y de la UE**: 20 módulos, 100 skills, 17 agentes, por área (mercantil, societario, laboral, IP, procesal, privacidad, consumo, regulatorio, gobernanza de AI, fiscal, concursal, familia…). Atribuye explícitamente el diseño a Anthropic. ⚠️ **Es derecho de España, NO de LATAM** — ver el hueco LATAM abajo. | 49 | 2026-09-30 |
| mcp-legal-it | [capazme/mcp-legal-it](https://github.com/capazme/mcp-legal-it) | Apache-2.0 | **Italia** · EMEA | Servidor MCP + plugin de Claude para derecho italiano, 200+ herramientas con statutes verificados. Pequeño pero real y mantenido. | 33 | 2026-11-18 |
| Blackstone | [ICLRandD/Blackstone](https://github.com/ICLRandD/Blackstone) | Apache-2.0 | Reino Unido · EMEA | Pipeline y modelo spaCy para NLP sobre texto legal no estructurado (rama `master`). Se declara *early prototype*. 🪦 **Sin commits desde 2024-07-16 — 28 meses.** Esta KB lo vendía como «base de NER legal» sin decirlo. | 702 | 2024-07-16 |
| DISC-LawLLM | [FudanDISC/DISC-LawLLM](https://github.com/FudanDISC/DISC-LawLLM) | Apache-2.0 | China · APAC | 中文法律大模型 — sistema legal inteligente sobre LLM para derecho chino (Fudan DISC). 🪦 **18 meses sin commits.** | 961 | 2025-05-27 |
| lawyer-llama | [AndrewZhe/lawyer-llama](https://github.com/AndrewZhe/lawyer-llama) | Apache-2.0 | China · APAC | LLM legal chino con instruction-tuning jurídico. Nuevo en esta KB. 🪦 **27 meses sin commits.** | 1.003 | 2024-08-28 |
| fuzi.mingcha (夫子·明察) | [irlab-sdu/fuzi.mingcha](https://github.com/irlab-sdu/fuzi.mingcha) | Apache-2.0 | China · APAC | LLM judicial chino (U. de Shandong + Inspur Cloud + CUPL) sobre base ChatGLM. 🪦 **16 meses sin commits.** | 401 | 2025-07-30 |
| **legal-skills-open** | [ThomasMoreAI/legal-skills-open](https://github.com/ThomasMoreAI/legal-skills-open) | Apache-2.0 (11.314 B) | Global · **54 jurisdicciones** | **El hallazgo que refuta el hueco LATAM de esta KB.** Biblioteca abierta de skills legales en formato `SKILL.md` para agentes compatibles con MCP: 18.000+ skills, 410+ plugins, 48 áreas de práctica, agrupados **por jurisdicción** (`br/`, `mx/`, `ar/`, `co/`, `pe/`, `do/`, `es/`…). Apache-2.0 sobre el contenido, no sólo sobre el código. Ver la corrección al hueco LATAM abajo. | 141 | 2026-10-12 |
| **opencaselaw** | [jonashertner/opencaselaw](https://github.com/jonashertner/opencaselaw) | **MIT código (1.069 B) + CC0 datos** | **Suiza** · EMEA | **El mejor activo del pase, y el primero que resuelve el problema del corpus permisivo.** Corpus legal suizo abierto: **1M+ sentencias de los 26 cantones, 1875–hoy**, 21k leyes, **grafo de citas de 10M de aristas**, 42 herramientas MCP, más REST, CLI y **Parquet** para análisis a escala de corpus. Alemán, francés e italiano. `ocl citations resolve 'BGE 136 III 513'` dice **si la sentencia existe y cuál es** — primitiva de verificación de cita ejecutable, no prometida. Vivo en `mcp.opencaselaw.ch`. | 80 | 2026-11-20 |
| devnors-data-mcp | [DevnorsAI/devnors-data-mcp](https://github.com/DevnorsAI/devnors-data-mcp) | MIT (1.064 B) | China · APAC | Servidor MCP sobre datos legales y corporativos chinos: **裁判文书** (sentencias), **法律法规/法条** (leyes y articulado), registro mercantil, cuentas anuales, datos fiscales y **失信核查/被执行人** (listas de morosos judiciales y ejecutados). Es la pieza que faltaba para due diligence de contraparte en China. | 796 | 2026-09-15 |
| tw-legal-rag | [aa0101181514/tw-legal-rag](https://github.com/aa0101181514/tw-legal-rag) | ⚠️ **Elastic License 2.0** (4.044 B) — **MIT sólo hasta v1.2.2** | **Taiwán** · APAC | MCP + CLI de derecho taiwanés: **22,8 M de sentencias**, interpretaciones administrativas y resoluciones del Tribunal Constitucional, **con verificación de cita incorporada**. Retrieval-only, BYO-LLM. ⚠️ **Relicenciado: v2.0.0+ es ELv2 (prohíbe servicio gestionado a terceros y manipular la clave de licencia). Ver el modo de fallo nuevo abajo.** | 350 | 2026-11-12 |
| mcp-taiwan-legal-db | [lawchat-oss/mcp-taiwan-legal-db](https://github.com/lawchat-oss/mcp-taiwan-legal-db) | MIT (1.092 B) | **Taiwán** · APAC | Sentencias del 司法院 (Yuan Judicial) + **全國法規資料庫** (base nacional de normativa) como servidor MCP consultable desde cualquier agente. **La alternativa permisiva a `tw-legal-rag`** para la misma jurisdicción: menos corpus, licencia limpia. | 234 | 2026-10-21 |
| legal-research-skill | [Golden2002/legal-research-skill](https://github.com/Golden2002/legal-research-skill) | MIT (1.066 B) | China · APAC | Agent Skill de búsqueda jurídica para Cursor, Claude Code y OpenCode: localización y ordenación sistemática de normas, pensada tanto para no juristas como para profesionales. | 168 | 2026-08-28 |
| contract-review (中文) | [xiaodingfeng/contract-review](https://github.com/xiaodingfeng/contract-review) | MIT (1.069 B) | China · APAC | App web de revisión de contratos en chino: carga, preanálisis AI, **puntos de revisión configurables**, previsualización y edición con **OnlyOffice**, base de conocimiento, refuerzo con sentencias y búsqueda web controlada. El flujo completo, no un wrapper de prompt. | 168 | 2026-08-05 |
| due-diligence-agents | [zoharbabin/due-diligence-agents](https://github.com/zoharbabin/due-diligence-agents) | Apache-2.0 (10.762 B) | Global | Due diligence forense de M&A: **13 agentes leen el data room en 9 dominios** (legal, financiero, comercial, tecnología, ciber, RR. HH.…) y **cruzan hallazgos entre dominios con cita** — un riesgo legal y uno financiero que se conectan. El único activo de la KB que opera a nivel transacción, no documento. | 139 | 2026-11-17 |
| Vaquill MS Word add-in | [Vaquill-AI/ms-word-addin](https://github.com/Vaquill-AI/ms-word-addin) | Apache-2.0 (11.340 B) | Global | **Cierra en licencia permisiva el canal que esta KB declara decisivo para la adopción: Word.** Add-in de task-pane para MS Word con revisión de contratos, **playbooks**, redacción e investigación legal. Del mismo equipo que `awesome-legaltech`. | 81 | 2026-10-01 |
| ayunis-legal-mcp | [ayunis-core/ayunis-legal-mcp](https://github.com/ayunis-core/ayunis-legal-mcp) | MIT (1.070 B) | **Alemania** · EMEA | Servidor MCP sobre los códigos legales alemanes. Complemento permisivo y mantenido de `claude-fuer-deutsches-recht` (que aporta los flujos, no las fuentes). | 91 | 2026-11-08 |
| italia-mcp-servers | [bsab/italia-mcp-servers](https://github.com/bsab/italia-mcp-servers) | MIT (1.069 B) | **Italia** · EMEA | Catálogo curado de servidores MCP italianos: datos públicos, legal-tech, facturación y administración pública. Mapa de entrada para un engagement italiano. | 78 | 2026-09-11 |
| us-legal-mcp | [JamesANZ/us-legal-mcp](https://github.com/JamesANZ/us-legal-mcp) | MIT (1.071 B) | EE. UU. · North America | Servidor MCP sobre legislación federal estadounidense. Pequeño, pero licencia limpia y mantenido. | 39 | 2026-10-15 |
| doc-haus | [sure-scale/doc-haus](https://github.com/sure-scale/doc-haus) | **GPL-3.0** ⚠️ (35.149 B) · rama **`dochaus`** | Global | "The open-source legal AI agent": los documentos **no salen del disco** y los redlines llegan a Word como **tracked changes**. Fork de OpenCode. ⚠️ GPL-3.0: copyleft fuerte: contamina el derivado distribuido. Para despliegue interno de cliente es viable; para producto cerrado no. | 83 | 2026-11-14 |
| bettercallclaude | [fedec65/bettercallclaude](https://github.com/fedec65/bettercallclaude) | **AGPL-3.0** ⚠️ | **Suiza** · EMEA | Plugin de Claude Cowork Desktop para la práctica jurídica suiza. Par natural de `opencaselaw` (flujos + corpus). ⚠️ AGPL-3.0. | 47 | 2026-09-20 |
| awesome-legal-skills | [lawve-ai/awesome-legal-skills](https://github.com/lawve-ai/awesome-legal-skills) | 🔴 **CC-BY-NC-ND 4.0** (19.122 B) | Global | Lista curada de Agent Skills para automatizar trabajo legal. 966★, el índice de skills legales más grande. 🔴 **NO USABLE POR GLOBANT TAL CUAL: NonCommercial + NoDerivatives.** Ver el aviso de licencia abajo: es el peor régimen de los que aparecen en esta KB y el que menos lo parece. | **966** | 2026-10-19 |
| 🔴 **ai-legal-claude** | [zubair-trabzada/ai-legal-claude](https://github.com/zubair-trabzada/ai-legal-claude) | 🔴 **NINGUNA** (no existe `LICENSE`, `LICENSE.md`, `LICENSE.txt`, `LICENCE` ni `COPYING`) | Global | **El segundo repo de agente legal más estrellado que existe tras `claude-for-legal`, y no se puede usar.** Skill de asistente legal para Claude Code: revisión de contratos, análisis de riesgo, generación de NDA y compliance. 🔴 **Sin fichero de licencia ⇒ «todos los derechos reservados» por defecto: sin licencia expresa no hay derecho de uso, copia ni derivado.** Se publica aquí **precisamente para que nadie lo vuelva a encontrar y lo adopte por las estrellas.** 🆕 **PASE 4 — y las estrellas tienen una causa medible: su propia `description` termina en *«If you want to learn how to sell this to real businesses, check out the Skool community»*, es decir el repo es el gancho de una comunidad de pago.** Ver el modo de fallo *embudo de venta* abajo. 🪦 8 meses sin commits. | **1.852** | 2026-03-27 |
| 🆕 **stella** | [stella/stella](https://github.com/stella/stella) | Apache-2.0 (11.358 B) | Global | 🆕 **Workspace legal open source con commit de hoy mismo.** Permisivo, bajo nombre de organización propia (no de autor individual), lo que en este sector es señal de proyecto con intención de continuidad. Candidato directo a base de despliegue de cliente. Ver `verticals/solutions.md`. | 282 | **2026-11-20** |
| 🆕 **Prism-Legal-OS** | [FuturixAI-and-Quantum-Works/Prism-Legal-OS](https://github.com/FuturixAI-and-Quantum-Works/Prism-Legal-OS) | **AGPL-3.0** ⚠️ (34.523 B) | India · APAC | 🆕 AI legal open source para **análisis de contratos, investigación jurídica y litigio** en un solo sistema. **Segundo activo legal de la India en esta KB** (con `lawglance`), y bastante más ambicioso en alcance. ⚠️ AGPL-3.0: copyleft de red, inviable para SaaS cerrado; válido como referencia de arquitectura y para despliegue interno. | 226 | 2026-10-03 |
| 🆕 **judicex** | [JustVugg/judicex](https://github.com/JustVugg/judicex) | Apache-2.0 (11.357 B) | Global | 🆕 Workspace legal para **redacción fundada en evidencia, análisis de expediente y respuestas verificables** — el vocabulario exacto de la tendencia de verificación de cita, y con licencia permisiva. 🪦 Pero **6 meses sin commits**: patrón de referencia, no base mantenida. | 69 | 2026-05-16 |
| 🆕 **hermes-legal** | [Lethe044/hermes-legal](https://github.com/Lethe044/hermes-legal) | MIT (1.065 B) | Global | 🆕 Análisis de contratos multi-proveedor: **puntúa riesgo, propone redlines y emite una recomendación de firmar/negociar**. Pequeño pero MIT limpio y con la decisión de negocio como salida, no sólo el análisis. | 26 | 2026-10-10 |
| 🆕 contract-review-pro | [CSlawyer1985/contract-review-pro](https://github.com/CSlawyer1985/contract-review-pro) | 🔴 **NINGUNA** | China · APAC | 🆕 专业合同审核 Skill — revisión de contratos construida sobre metodología de auditoría contractual, para juristas chinos. 🔴 **Sin fichero de licencia: no adoptable.** Se registra por volumen de señal (311★) y como medida del tamaño del problema de licencias en APAC. | 311 | 2026-08-14 |
| 🆕 legal-ai-agent | [Paparusi/legal-ai-agent](https://github.com/Paparusi/legal-ai-agent) | MIT (1.083 B) | Vietnam · APAC | 🆕 MIT limpio y 214★, pero **el repo no declara descripción ni alcance**: no se puede afirmar qué hace sin auditar el código. Se registra como **candidato a auditar**, no como recomendación. Ejemplo de por qué «licencia limpia + estrellas» no basta para recomendar. | 214 | 2026-03-21 |
| 🟢 **br-eli-mcp** | [matematicsolutions/br-eli-mcp](https://github.com/matematicsolutions/br-eli-mcp) | Apache-2.0 (11.358 B) | **Brasil · LATAM** | 🟢 **EL ACTIVO QUE REFUTA EL HUECO MÁS CITADO DE ESTA KB.** Servidor MCP de **fuentes legales oficiales brasileñas**, 8 APIs de datos abiertos **sin clave ni registro**: Câmara (proyectos), Congresso (normas promulgadas + publicación en Diário Oficial + histórico de enmiendas), `normas.leg.br` (texto a nivel de artículo), **DataJud/CNJ** (metadatos procesales), **STJ** (texto íntegro + ementas desde may-2022), **CARF** (fiscal federal), **TST** (texto íntegro, búsqueda libre + número CNJ), **TCU**. Declara citas verificables y **no hace scraping del HTML de Planalto**. | 4 | **2026-11-21** |
| 🟢 **mcp-dof** | [BEG-lag/mcp-dof](https://github.com/BEG-lag/mcp-dof) | MIT (1.082 B) | **México · LATAM** | 🟢 **ES, LITERALMENTE, LO QUE ESTA KB PEDÍA CONSTRUIR.** MCP del **Diario Oficial de la Federación** sobre la **API oficial SIDOF** (`sidof.segob.gob.mx`): ediciones diarias, texto íntegro de decretos, búsqueda por título, e indicadores FIX/UDIS/TIIE. Python 3.12+. ⚠️ La API oficial **no está documentada**: el repo mapeó los endpoints (`/notas/{fecha}`, `/notas/nota/{id}`, `/indicadores/...`) por sondeo manual — eso es deuda de mantenimiento, no defecto de licencia. | 0 | **2026-11-17** |
| 🟢 **leis-mcp** | [mazulo/leis-mcp](https://github.com/mazulo/leis-mcp) | MIT (1.071 B) | **Brasil · LATAM** | 🟢 **El de más tracción de los cuatro, y el que desmonta la explicación fácil.** MCP de legislación brasileña: **1.218.990 normas** (CF, CLT, CDC, Código Civil, LGPD…) con cita de fuente oficial (`normas.leg.br`, LexML) y **avisos de revogação**; valida vigencia contra normas.leg.br y datos abiertos del Senado. ⚠️ El README advierte de errores de conversión/OCR y de que **no sustituye la publicación en el Diário Oficial**; la búsqueda sin norma concreta sólo cubre lo ya cacheado. | **71** | **2026-11-13** |
| 🟢 **jurismcp** | [ivancaron/jurismcp](https://github.com/ivancaron/jurismcp) | MIT (1.078 B) | **Brasil · LATAM** | 🟢 **Jurisprudencia, no legislación — la mitad que faltaba.** Consulta **portales judiciales oficiales**: STJ (POST directo), STF y TST (navegador headless), TJES (REST pública), **LexML** (federado, resuelve `urn:lex`), **BNP/CNJ** (registro de precedentes `pangeabnp.pdpj.jus.br`), TNU y TRF4 (formularios eproc). **Marca explícitamente Jurisprudencias.ai como agregador de terceros, no portal oficial, y es opt-in** — hace por su cuenta la distinción que esta KB necesita. ⚠️ Scraping/headless ⇒ frágil ante cambios de portal. | 2 | 2026-09-30 |
| 🟡 **jusbrasil-mcp** | [mcp-dir/jusbrasil-mcp](https://github.com/mcp-dir/jusbrasil-mcp) | MIT (1.093 B) | Brasil · LATAM | 🟡 **SE REGISTRA PARA QUE NO SE CONFUNDA CON LOS CUATRO DE ARRIBA.** MIT limpio, pero es un **agregador de terceros** (se describe como «alternativa a Escavador y Jusbrasil»), **no fuentes oficiales**: busca procesos por nombre/CPF/CNPJ y arma un «X-ray» consolidado. Su posicionamiento SEO lo pone primero en cualquier búsqueda de «MCP jurídico Brasil» ⇒ **un pase futuro lo encontrará antes que a los oficiales y puede darlo por oficial.** Para citación defendible **no sirve**; para triage comercial, sí. | 6 | 2026-08-30 |
| 🟢 **legal-ai-skills** | [rohasnagpal/legal-ai-skills](https://github.com/rohasnagpal/legal-ai-skills) | MIT (1.069 B) | India · APAC (+ EE. UU., RU, Singapur) | 🟢 **La alternativa PERMISIVA al índice de skills que esta KB marca como no usable.** 244 skills legales (revisión de contratos, investigación, due diligence, análisis de evidencia, redacción) organizadas bajo **17 «abogados» especialistas + un Managing Partner que enruta** el asunto. Jurisdicciones con *Jurisdiction Counsel* propio: India, EE. UU., RU y **Singapur (18 skills locales, la cuarta añadida)**; el resto, neutras. Frente a `lawve-ai/awesome-legal-skills` (CC-BY-NC-ND, 966★): **un tercio de las estrellas y todos los derechos que hacen falta.** ⚠️ El propio README advierte que sus salidas no garantizan exactitud. | **215** | **2026-11-12** |
| 🆕 **kancelaria-lex** | [AI4CharityPL/kancelaria-lex](https://github.com/AI4CharityPL/kancelaria-lex) | MIT (1.069 B) | **Polonia** · EMEA | 🆕 **El mejor activo nuevo del pase 5, y el que mejor encarna la tendencia nº1 de esta KB.** AI **totalmente local** para analizar expedientes judiciales polacos. **La localidad está impuesta por arquitectura, no prometida en el README:** cuatro segmentos Docker, **tres con `internal: true`**, así que no existe ruta hacia la pasarela. **Integridad de cita por construcción:** el código reconstruye el texto desde el documento fuente y lo compara **carácter a carácter**; una cita fabricada no puede sobrevivir al verificador. Declara **0 citas inconsistentes con la fuente en todas las corridas de medición** y precisión de cita **>80%**, contra el **17–34% de citas fabricadas** de las herramientas comerciales (el mismo estudio de Stanford que cita esta KB). **Y distingue la procedencia del OCR:** lo leído con Tesseract lleva **marcador permanente** y cada cita muestra `z OCR`, porque «la cita apunta a un carácter exacto del expediente» y «…de **la lectura de un escaneo**» no son la misma afirmación. Perfiles locales con TOTP. MIT explícito: «úsalo, vende servicios alrededor, bifúrcalo». | 60 | 2026-08-23 |
| 🆕 **Kourti Legal** | [boyeesu/Kourti](https://github.com/boyeesu/Kourti) | MIT (1.069 B) | **Nigeria** (Lagos) · EMEA | 🆕 **CIERRA EL HUECO DE *PRACTICE MANAGEMENT* PERMISIVO QUE ESTA KB DECLARABA ABIERTO DESDE EL PASE 1** — y es el **primer activo africano** de esta KB. Workspace para **expedientes, documentos, clientes y plazos**: React + API Node + PostgreSQL, `docker compose up` y listo, workflow de CI, `SECURITY.md`, documentación de self-hosting y aviso explícito de que el contenido AI debe revisarlo un profesional. **524 refs** en `ls-remote` (ramas `chore/oss-release-prep`, `agent/codeql-remediation`): código real, no un esqueleto. ⚠️ **1★ y sin `description` ni `topics` en GitHub** — invisible para los tres controles de descubrimiento de esta KB. Ver el hallazgo G-L10 abajo. | 1 | 2026-11-01 |
| 🆕 **legal-agent-workshop** | [meta-models/legal-agent-workshop](https://github.com/meta-models/legal-agent-workshop) | MIT | Global | 🆕 **El activo de *enablement* que esta KB no tenía: el patrón de verificación como material de formación ejecutable.** Dos sesiones: (1) construir el agente legal — bucle agéntico en SDK de OpenAI en Python, una herramienta por fichero, lectura de documentos por Files API, gestión de expediente con hechos *quote-checked*, y termina en un memo **sin verificar**; (2) **hacerlo confiable** — se construyen los dos controles de la capa de verificación (checklist contra la verdad de base del expediente, y reglas del memo) **que el kit ejecuta FUERA del control del agente**, más rechazos, escalado, liberación de evidencia nueva, reanudación y **firma del abogado**. Incluye caso de trabajo (`northbridge-v-caldera`) y consola de ejecución en vivo. | 73 | 2026-11-06 |
| 🆕 **CourtListener MCP** | [cyanheads/courtlistener-mcp-server](https://github.com/cyanheads/courtlistener-mcp-server) | Apache-2.0 (11.317 B) | EE. UU. · North America | 🆕 **El puente MCP al expediente federal, y la cara que faltaba de CourtListener en esta KB.** Esta KB citaba CourtListener 40 veces como *corpus de jurisprudencia* (AGPL-3.0) y no tenía el acceso al **docket**: opiniones, **dockets federales**, fichas de jueces y redes de citación vía la API de CourtListener/RECAP. La diferencia importa porque el corpus sirve para investigar y el docket sirve para **litigar** (plazos, escritos presentados, histórico procesal). Apache-2.0 sobre el cliente, aunque el servidor de datos siga siendo AGPL: se integra sin contaminar el derivado. 72 refs. | 4 | 2026-11-21 |
| 🆕 **legal-hold-manager** | [noamrazbuilds/legal-hold-manager](https://github.com/noamrazbuilds/legal-hold-manager) | MIT (1.090 B) | EE. UU. · North America | 🆕 **Primer activo de *legal hold* de esta KB — una categoría con 0 menciones en los 8 ficheros antes de hoy.** Crea, emite, sigue y gestiona órdenes de conservación con seguimiento de **custodios**. Es la obligación que nace ANTES del e-discovery: si la conservación falla, el caso se pierde por sanción (FRCP 37(e)) y no por el fondo. ⚠️ 1★, 2 refs, sin actividad desde 2026-03: **esqueleto correcto de una categoría vacía**, no producto. Se publica como punto de partida, con la advertencia. | 1 | 2026-03-06 |
| 🆕 **deposition-contradiction-analysis** | [TaylorLegalEngineering/deposition-contradiction-analysis](https://github.com/TaylorLegalEngineering/deposition-contradiction-analysis) | MIT (1.086 B) | EE. UU. · North America | 🆕 Pipeline multi-agente de **5 rondas** que busca contradicciones en transcripciones de **deposición**. Capa nueva en esta KB (`deposition` y `transcript`: 0 menciones antes de hoy). El flujo tiene la propiedad que esta KB premia: la salida es **una lista de pasajes citados con referencia a línea**, es decir el abogado verifica contra el acta, no contra el modelo. ⚠️ 2★. **Y tiene una copia con descripción idéntica** (`EyeOfHorus158/CompraX`) — se registra para que un pase futuro no la cuente como hallazgo independiente. | 2 | 2026-03-11 |
| 🆕 **depo-summarizer** | [Mermiges/depo-summarizer](https://github.com/Mermiges/depo-summarizer) | MIT (1.070 B) | Global | 🆕 Resumen de transcripciones de deposición **con LLM local** y cuatro formatos de salida. Encaja con la tendencia nº1 de esta KB (soberanía del dato): el acta de una deposición contiene testimonio bajo juramento y datos de terceros, y es exactamente el documento que no debe salir del despacho. ⚠️ 0★, 2 refs, sin actividad desde 2026-03. | 0 | 2026-03-20 |
| 🆕 **DepoIndex** | [crowaltz24/DepoIndex](https://github.com/crowaltz24/DepoIndex) | MIT (1.062 B, cuerpo MIT sin línea de título) | Global | 🆕 Indexa transcripciones de deposición para producir el **índice por temas y testigos** que el litigante usa para preparar el juicio. Completa la terna de la capa de deposición junto a las dos filas anteriores. ⚠️ 0★, 5 refs, última actividad 2025-09. **Su `LICENSE.md` empieza directamente por `Copyright (c) 2025` sin la línea `MIT License`** — el texto es MIT íntegro, pero es otro caso del modo de fallo que esta KB mide: el clasificador acierta y el título engaña. | 0 | 2025-09-08 |
| 🆕 **legal-agent-skills (CN)** | [Decikingship/legal-agent-skills](https://github.com/Decikingship/legal-agent-skills) | MIT (1.081 B) | **China** · APAC | 🆕 **La plaza de China en el patrón «plantilla por jurisdicción», que esta KB tenía documentado para EE. UU., RU, India, Singapur, Alemania, Polonia y España pero no para la segunda jurisdicción del mundo por volumen.** 60 skills legales chinas + **33 flujos de trabajo expertos**, con herramientas Python, **evaluaciones** y material de despliegue. Las evaluaciones son lo que lo separa de un paquete de prompts. 6 forks en 6 semanas. | 23 | 2026-10-14 |
| 🆕 **AI-Legal-SkillsPL** | [GSkuza/AI-Legal-SkillsPL](https://github.com/GSkuza/AI-Legal-SkillsPL) | MIT (1.063 B) | **Polonia** · EMEA | 🆕 Paquetes de skills legaltech para derecho **polaco y de la UE**. Es el **segundo** activo polaco permisivo de esta KB tras `kancelaria-lex`, y confirma que Polonia es hoy el clúster legaltech abierto más activo de EMEA fuera de los grandes mercados. | 7 | 2026-10-13 |
| 🆕 **judgment-compiler** | [jordanteague/judgment-compiler](https://github.com/jordanteague/judgment-compiler) | MIT (1.070 B) | Global | 🆕 **Compila el criterio experto de un abogado en *playbooks* estructurados y validados que la AI aplica de forma consistente.** Invierte la dirección habitual del producto: no es la AI la que decide y el humano la revisa, es **el humano el que fija la regla y la AI la ejecuta sin desviarse** — el patrón que esta KB viene recomendando desde el pase 2 para flujos con responsabilidad profesional detrás. 3 forks en un mes. | 12 | 2026-10-26 |
| 🆕 **eidas-validator** | [juraj-jumic/eidas-validator](https://github.com/juraj-jumic/eidas-validator) | MIT (1.068 B) | **UE** · EMEA | 🆕 Validador **en lenguaje llano** de firmas electrónicas cualificadas (eIDAS) en PDF: traduce un informe de validación técnico a una afirmación que un abogado puede usar. Es la pieza de arriba de la capa de conformidad de firma que este pase añade a `repos/foundations.md` (`pyHanko`, `esig/dss`). ⚠️ 0★, 4 refs, creado 2026-10-12: **la categoría es nueva, no madura.** | 0 | 2026-10-12 |
| 🆕 **Fontes** | [ykarapazar/fontes](https://github.com/ykarapazar/fontes) | **Apache-2.0** (11.358 B) + `NOTICE` | **Turquía** · EMEA (cobertura **Global**) | 🆕 **El hallazgo del pase, y resuelve el problema nº1 del sector.** Servidor MCP que lee **jurisprudencia y legislación EN VIVO de las webs oficiales de tribunales y gobiernos de 130 jurisdicciones**, y devuelve el enlace al original en cada resultado. Nueve herramientas fijas de investigación (la jurisdicción es un *parámetro*, no una herramienta más) + `report_bug`. `get_law_on_date` reconstruye **el texto de la ley tal como estaba en una fecha pasada**. ⚠️ **Beta v0.1 declarada**, y para 86 países adicionales la fuente no es el publicador oficial sino el registro de **Lexifina** — dependencia de tercero que hay que declarar al cliente. | **40** | **2026-12-07** |
| 🆕 **stetdoc** | [clauseo-ai/stetdoc](https://github.com/clauseo-ai/stetdoc) | 🟢 **MIT OR Apache-2.0** (doble: `LICENSE-MIT` 1.064 B + `LICENSE-APACHE` 10.834 B; `Cargo.toml:9` `license = "MIT OR Apache-2.0"`) — **la API decía sólo `Apache-2.0`** | Global | 🆕 **La pieza que faltaba entre el agente y el redline real.** Deja que un agente edite `.docx` **como control de cambios de Word de verdad**, con su nombre en cada revisión, y devuelve intacto todo lo que no tocó. CLI + servidor MCP + librería, en **Rust**. `stetdoc init` instala la skill en los agentes que encuentre. Salida auditable: posición (`p145`, cláusula 11.1), número de revisión y marca temporal por operación. | **15** | 2026-11-30 |
| 🆕 **legal-research-skills** | [danepps/legal-research-skills](https://github.com/danepps/legal-research-skills) | MIT (1.068 B) | **EE. UU.** · North America | 🆕 Skills de Claude Code y Codex CLI para **investigación jurídica académica**: memorandos verificados, **cite-checking**, corrección de pruebas, construcción de biblioteca Zotero y preparación de casos de SCOTUS. Python. Movido **ayer**. | **48** | **2026-12-06** |
| 🆕 **korean-tax-calc-mcp** | [UpstageAI/korean-tax-calc-mcp](https://github.com/UpstageAI/korean-tax-calc-mcp) | MIT (1.064 B · `7f088face15a`) | **Corea del Sur** · APAC | 🆕 **141 herramientas** de cálculo fiscal coreano: impuesto de sociedades, renta, IVA, retención a no residentes, tipo plano del trabajador extranjero, recarga de coste de expatriado, filial extranjera. Es la mitad *aritmética* del par; la mitad *normativa* es `korean-tax-mcp`. | **103** | 2026-12-04 |
| 🆕 **korean-tax-mcp** | [UpstageAI/korean-tax-mcp](https://github.com/UpstageAI/korean-tax-mcp) | MIT (1.064 B · `7f088face15a`) | **Corea del Sur** · APAC | 🆕 Derecho fiscal coreano para agentes: **el estatuto tal como estaba en vigor en la fecha relevante**, resoluciones de la NTS, sentencias y decisiones del Tribunal Fiscal, con número de documento y enlace. **57 herramientas (56 de sólo lectura**; únicamente `build_tax_memo` escribe). 96 convenios de doble imposición y sus tipos de retención, test de residencia en 3 pasos, test de establecimiento permanente, precios de transferencia. Todas las herramientas aceptan `lang="en"`. | **14** | 2026-12-04 |
| 🆕 **Legal Data Hunter skills** | [legaldatahunter/skills](https://github.com/legaldatahunter/skills) | MIT (1.080 B) | Global | 🆕 Siete skills de investigación jurídica (`legal-research`, `cross-border-comparison`, `resolve-citation`, `legal-citations`, `legal-risk-assessment`, `multi-issue-memo`, `install-legal-data-hunter`), con **disciplina de cita explícita: enlaces verificados y prohibición de inventar URLs**. ⚠️ **Las skills son MIT; el MCP que las alimenta NO es open source** — es el servicio alojado `legaldatahunter.com/mcp` (230+ jurisdicciones, 86 M documentos). Grant abierto sobre dependencia cerrada: ver el modo de fallo en `repos/foundations.md`. | **17** | 2026-11-24 |
| 🆕 **legalize-mx-mcp** | [elimorals/legalize-mx-mcp](https://github.com/elimorals/legalize-mx-mcp) | MIT (1.086 B) | **México** · LATAM | 🆕 Servidor MCP y CLI para consultar **legislación mexicana federal, estatal y municipal, con historial de reformas**. El eje municipal es poco común en esta capa. ⚠️ 10★ y un solo autor: patrón de referencia y punto de partida, no dependencia de producción. | **10** | 2026-10-30 |

**⚠️ CIFRA CORREGIDA EN EL PASE 9 — eran 49, no 43.** El total se contó con script antes de tocar la tabla: **49 filas antes del pase 9, 58 después** (+9 este pase). La cifra «43» quedó congelada en el pase 3 y los pases 5–8 añadieron filas sin actualizarla. Todas las filas están verificadas por API de búsqueda + lectura byte a byte de `LICENSE`. **0 filas de ejemplo, 0 placeholders.** (33 del pase 2, revalidadas una por una en el pase 3; 7 nuevas en el pase 3. De las 7 nuevas, **3 se publican como NO ADOPTABLES** — ver el clúster de licencias de abajo.) 🆕 **PASE 5 (2026-11-21): +3 filas** (`kancelaria-lex`, `Kourti Legal`, `legal-agent-workshop`), las tres MIT y verificadas por los dos canales. **Y una reparación estructural: esta tabla estaba PARTIDA EN DOS** — una línea en blanco dejaba 7 filas sin cabecera. Ver abajo.

> 📌 **Cómo leer la columna «Último commit»:** es `pushed_at` medido, no una impresión. 🪦 marca
> dormancia > 6 meses. Un repo dormido **no** se retira: sigue sirviendo como patrón y como corpus.
> Lo que cambia es **qué se le promete a un cliente** — no se ofrece soporte sobre un repo que
> nadie toca desde hace medio año.


## ⚠️ TRES renombrados (el tercero se detectó en el pase 3) — ahora con prueba de SHA

Esta KB apuntaba a slugs que ya no son canónicos. **Ninguno es un 404**, y por eso el método
antiguo (sólo `raw`) no podía verlos. **Los tres están ahora probados por identidad de HEAD**, que
es una prueba de que *es el mismo repositorio* y no sólo de que *se parece*:

| Slug publicado (obsoleto) | Slug canónico hoy | Prueba (HEAD vía `git ls-remote`) |
|---------------------------|-------------------|-----------------------------------|
| `microsoft/presidio` | **`data-privacy-stack/presidio`** | ambos `da946811…` ⇒ mismo repo. 11.990★, MIT 1.084 B. |
| `JSv4/OpenContracts` | **`Open-Source-Legal/OpenContracts`** | ambos `56ca972a…` ⇒ mismo repo. 1.550★, MIT. |
| 🆕 `lowtidebuild/contract-review-agent` | **`lowtidebuild/contract-review`** | ambos `e16315dd…` ⇒ mismo repo. 41★, Apache-2.0. **El owner no cambió; cambió el nombre del repo.** |

**Firma del renombrado, idéntica en los tres casos:** `repo:<slug-viejo>` devuelve **HTTP 422**
mientras `raw` sobre el slug viejo devuelve **200**, porque GitHub sirve el contenido por
redirección. Mirando sólo `raw`, el renombrado es invisible; mirando sólo la API, el repo parece
borrado. **Hacen falta los dos — y `git ls-remote` para cerrar cuál es el canónico.**

> ⚠️ **La prueba del pase 2 era insuficiente y se sustituye.** «Mismo MD5 de `LICENSE`» acredita
> que dos repos llevan el mismo texto de licencia, no que sean el mismo repositorio: el texto MIT
> sólo varía en la línea de copyright. Las dos conclusiones del pase 2 eran correctas; su prueba
> no lo era. **Ahora lo son por SHA.**

Tasa medida: **3 renombrados + 1 muerto en 65 URL = ~1 incidencia por 16 repos.** Gaming midió
~1 por 21, enterprise ~1 por 10, legal ~1 por 16. **Es una tasa estable entre industrias, no una
anomalía:** una KB que no revalida slugs acumula punteros muertos a ese ritmo, y el renombrado es
**el modo dominante** (3 de 4 incidencias), no el borrado.

## 🪦 Mortalidad y dormancia — medidas por primera vez en esta KB

`archived` y `pushed_at` **nunca se habían medido aquí** (consecuencia directa de creer la API
bloqueada). Resultados:

- **`TheAtticusProject/cuad` YA NO EXISTE.** El pase anterior lo descartó por «vivo y valioso,
  pero sin fichero LICENSE». Hoy: `repo:` da 422 **y** `raw` da 404 en `main`, `master` y `HEAD`
  para `README.md` y `README.rst`. **El descarte era correcto por la razón equivocada**, y ahora
  es definitivo. CUAD sigue siendo válido como *concepto* de benchmark (claude-legal-skill lo
  usa), pero **el puntero de GitHub está muerto**.
- **Cuatro repos dormidos que esta KB presentaba como activos**: Blackstone (28 meses),
  lawyer-llama (27), DISC-LawLLM (18), fuzi.mingcha (16). Los dos últimos eran, textualmente,
  «los dos activos de APAC» de la KB. **Siguen siendo útiles como modelos y como corpus; no son
  proyectos vivos**, y eso cambia qué se le promete a un cliente.
- `lexpredict-lexnlp`: **30 meses** sin commits (ver `repos/foundations.md`).
- Ningún repo de la tabla está `archived`. El 0-de-18 es un dato, no una omisión.

## ✅ Procedencia RESUELTA — contract-review (era «contract-review-agent»)

El pase 2 dejó esta fila abierta: *«no se pudo determinar el slug canónico actual… el owner puede
haber cambiado»*. **Cerrado en el pase 3, y el owner no había cambiado.**

El README no contiene ningún enlace a `github.com`, así que la vía de los badges no servía. Lo que
funcionó fue **buscar una frase distintiva del README en el índice de código**:

```bash
gh api -X GET search/code -f q='"AI-Powered Contract Review Workflow"'
# -> lowtidebuild/contract-review   <- slug canónico
# -> timc81/bridge                  <- copia (HEAD distinto)
```

- **Canónico: `lowtidebuild/contract-review`** — Apache-2.0 (11.284 B), **41★**, creado
  2026-03-06, `pushed_at` **2026-07-24**, rama `main`. Mismo HEAD `e16315dd…` que el slug viejo.
- **`timc81/bridge`** lleva la misma frase del README con HEAD `25947064…`: **es una copia, no un
  renombrado.** El original es Apache-2.0, que **exige conservar el aviso de copyright y el
  NOTICE**; si un cliente parte de `bridge` hereda una obligación de atribución cuyo origen no
  está declarado en el propio repo. Anotado como riesgo de cadena de licencia, no como hallazgo.

⇒ **El valor de la fila baja mucho al medirla bien**: 41★ y 4 meses dormido no es «la referencia
de redline en DOCX», es **un ejemplo de referencia de cómo se emite un DOCX con tracked changes**.
Para esa función con mantenimiento real, la KB tiene `doc-haus` (GPL-3.0) y
`Vaquill-AI/ms-word-addin` (Apache-2.0).

## 🔴 HALLAZGO AGREGADO DEL PASE 3: LOS REPOS LEGALES MÁS POPULARES *NUEVOS* NO TIENEN LICENCIA

Buscando agentes legales por estrellas en el índice de GitHub (no en listicles), los tres
candidatos nuevos con más tracción **no tienen ningún fichero de licencia**, verificado por dos
canales (la API devuelve `license: null` **y** `raw` devuelve 404 sobre los cinco nombres
canónicos `LICENSE`, `LICENSE.md`, `LICENSE.txt`, `LICENCE`, `COPYING`):

| Repo | Stars | Licencia | Qué es |
|------|------:|----------|--------|
| `zubair-trabzada/ai-legal-claude` | **1.852** | 🔴 ninguna | Skill de asistente legal para Claude Code |
| `Ramseygithub/ai-legal-compliance-assistant` | 342 | 🔴 ninguna | Compliance de precios de bebidas alcohólicas (EE. UU.) |
| `CSlawyer1985/contract-review-pro` | 311 | 🔴 ninguna | Revisión de contratos para juristas chinos |

**≈2.500 estrellas de material legal aparentemente atractivo y jurídicamente inutilizable.** Sin
licencia expresa, el default legal es **todos los derechos reservados**: no hay derecho de uso,
copia ni obra derivada, y el hecho de estar publicado en GitHub no concede ninguno (los Términos
de GitHub conceden al público ver y *hacer fork dentro de la plataforma*, nada más).

**Por qué aparece justo en esta categoría y no es casualidad.** Las tres son *skills* y *prompt
packs*, no librerías: se publican como contenido, desde una cuenta personal, sin el reflejo de
añadir `LICENSE` que tiene quien publica código. **El formato nuevo del sector (SKILL.md, plugin,
prompt pack) trae consigo un déficit sistemático de licencia.** La KB ya tenía dos piezas del
mismo cuadro — `awesome-legal-skills` (CC-BY-NC-ND, el peor régimen) y
`legal-skills-open` (Apache-2.0 **sobre el contenido**, el mejor). Tres regímenes, un mismo
formato.

⇒ 🔧 **Regla operativa:** para un activo de tipo *skill/plugin/prompt pack*, **la licencia se
comprueba antes que la calidad**, porque la probabilidad previa de que no haya licencia es alta.
Y **las estrellas no son señal de adoptabilidad en esta categoría**: el repo sin licencia más
grande de la KB tiene 1.852★, más que 36 de las 40 filas de este fichero.

## 🆕 Dos modos de fallo de licencia nuevos — detectados hoy, ninguno visible en la API

Esta KB ya documentaba el *grant partido código/corpus*. El pase de hoy encontró dos más, y los
dos **se leen como permisivos en el canal rápido**:

### 1. El *copyleft que no lo parece*: CC-BY-NC-ND sobre contenido

`lawve-ai/awesome-legal-skills` (**966★**, el índice de skills legales más grande que existe) sale
como **`NOASSERTION`** en la API de GitHub. El fichero dice:
`Attribution-NonCommercial-NoDerivatives 4.0 International` (19.122 B).

| Cláusula | Consecuencia para Globant |
|----------|---------------------------|
| **NonCommercial** | Un engagement de cliente **es** uso comercial. Bloqueado. |
| **NoDerivatives** | Adaptar una skill a la jurisdicción del cliente **es** una obra derivada. Bloqueado. |

⚠️ **Es el régimen más restrictivo de toda esta KB, y el que menos lo parece**: un repo llamado
`awesome-*` con 966★ se asume MIT por reflejo. **Usar como mapa de lectura, nunca como insumo.**
El sustituto directo existe y es Apache-2.0: **`ThomasMoreAI/legal-skills-open`**.

### 2. El *relicenciamiento con frontera temporal* (el más peligroso de los dos)

`aa0101181514/tw-legal-rag` (350★) también aparece como `NOASSERTION`. Su LICENSE (4.044 B)
**empieza con la palabra «MIT» en los primeros 400 bytes**, así que una comprobación por `grep`
lo clasifica mal. El texto real:

> Elastic License 2.0 (ELv2) — Licensor: Dr.Legal
> *Note: versions up to and including **v1.2.2** were released under the MIT License, which
> continues to apply to those versions.*

**O sea: el mismo repo es MIT en v1.2.2 y ELv2 en v2.0.0+.** ELv2 prohíbe ofrecer el software
como servicio gestionado a terceros — exactamente el modelo de un entregable SaaS de Globant — y
prohíbe tocar la funcionalidad de clave de licencia.

> 🔧 **Regla operativa que esta KB adopta desde hoy:** la licencia se verifica **en el tag que se
> va a usar**, no en `HEAD`. Un repo cuyas estrellas se ganaron bajo MIT puede estar propietario
> hoy, y `HEAD` es lo único que miran los dos canales de verificación.
>
> ```bash
> # la licencia de HEAD NO es la licencia de la versión que vas a fijar
> curl -s https://raw.githubusercontent.com/<owner>/<repo>/v1.2.2/LICENSE | head -3
> ```
>
> Para esta jurisdicción, la alternativa sin frontera temporal es
> **`lawchat-oss/mcp-taiwan-legal-db`** (MIT, 1.092 B, 234★).

## Agentes por función

### Flujos legales completos como plugins (la categoría que faltaba)
- **anthropics/claude-for-legal** (Apache-2.0, 10.054★) — el punto de partida por defecto a
  partir de hoy. Permisivo, mantenido, y con dos vías de despliegue (plugin o Managed Agents API).
- **claude-fuer-deutsches-recht** (Alemania) y **claude-para-abogados** (España) — adaptaciones
  por jurisdicción del mismo patrón. Ver `compose/patterns.md`, receta 7.

### Verificación de cita (el problema nº1 de calidad del sector)
Con tasas de alucinación reportadas del **17–33%** en research legal, la verificación de cita deja
de ser un extra:
- **korean-law-mcp** — contrasta la cita del LLM contra el texto oficial del 법제처.
- **CaseCite** — cada afirmación se comprueba contra el pasaje citado; cada celda de la revisión
  tabular queda atada a su pasaje.
- **ContextGem** — trazabilidad al párrafo como propiedad del framework.

### Revisión y redline de contratos
- **contract-review-agent** — el único que entrega **DOCX con tracked changes**, el formato en que
  un abogado realmente negocia.
- **CaseCite** — pipeline de contratos con export de redline y comparación cláusula a cláusula.
- **claude-legal-skill** — detección de riesgo apoyada en CUAD.

### Repositorio e inteligencia documental
- **OpenContracts** — DMS + analítica de cláusulas; el punto de partida si el cliente necesita
  *dónde viven* los contratos, no sólo revisarlos.

### Privacidad y compliance (transversal, no opcional)
- **Presidio** — de-identificación de PII antes de cualquier egreso a un LLM. Es el componente que
  hace viables los patrones EMEA (EU AI Act) y LATAM (LGPD).

### Orquestación multi-agente con control humano
- **lavern** — su valor para Globant no es el código sino el **patrón**: human gates obligatorios
  + verificación multi-paso. Converge con el Art. 50 del EU AI Act.

### Jurisdicciones específicas

**El patrón de producto del año ya es un clúster medible, no una tendencia.** Hoy la KB cuenta
**13 activos por jurisdicción** frente a 6 en el pase anterior, y la forma dominante es la misma:
**un servidor MCP sobre las fuentes oficiales del país**.

- **North America**: us-legal-mcp (US, MIT), CourtListener (US, AGPL-3.0), FreeEed (e-discovery).
- **EMEA**: ayunis-legal-mcp (DE, MIT) + claude-fuer-deutsches-recht (DE, flujos),
  **opencaselaw (CH, MIT+CC0 — el más completo del clúster)** + bettercallclaude (CH, AGPL-3.0),
  mcp-legal-it + italia-mcp-servers (IT, MIT), claude-para-abogados (ES), oldp (DE, corpus),
  Blackstone (UK, dormido 28 meses).
- **APAC**: korean-law-mcp (KR, 42 APIs oficiales), **tw-legal-rag (TW, 22,8 M sentencias —
  ⚠️ ELv2 en v2+)** y mcp-taiwan-legal-db (TW, MIT, la alternativa limpia), devnors-data-mcp +
  legal-research-skill + contract-review (CN, MIT), LawGlance (IN), DISC-LawLLM / lawyer-llama /
  fuzi.mingcha (CN, los tres dormidos).
- **LATAM**: **flujos sí, fuentes no.** `legal-skills-open` aporta plugins para `br/` (15), `ar/`
  (2), `mx/` (2), `co/` (1), `pe/` (1) y `do/` (1) bajo Apache-2.0. **Servidores MCP de fuentes
  oficiales LATAM: cero.** Ver abajo — el hueco cambió de forma, no desapareció.

## 🟡 Hueco LATAM — **PARCIALMENTE REFUTADO HOY** (era 🔴 hace unas horas)

> ⚠️ **Corrección a lo que este mismo fichero afirmaba en el pase anterior de hoy.** Decía, en
> negrita: *«No existe ninguno para Brasil ni México»*, hablando de adaptaciones por jurisdicción.
> **Es falso, y la causa del error es metodológica:** se buscaron *repos* de origen LATAM y no se
> buscó **cobertura LATAM dentro de repos globales**. El activo existía, con 141★ y Apache-2.0.

**`ThomasMoreAI/legal-skills-open` cubre LATAM, y no de forma simbólica.** Recuento leído del
README (no inferido):

| Jurisdicción | Plugins | | Jurisdicción | Plugins |
|---|---:|---|---|---:|
| 🇧🇷 `br/` Brasil | **15** | | 🇨🇴 `co/` Colombia | 1 |
| 🇦🇷 `ar/` Argentina | 2 | | 🇵🇪 `pe/` Perú | 1 |
| 🇲🇽 `mx/` México | 2 | | 🇩🇴 `do/` Rep. Dominicana | 1 |

**Brasil con 15 plugins es la 9.ª jurisdicción del repo**, por delante de Francia (14), Reino
Unido (14), Italia (10) y España (9). El supuesto de esta KB de que LATAM está vacío en derecho
open source **no se sostiene para Brasil**.

**Lo que sigue siendo cierto, y ahora está cuantificado.** La asimetría, no la ausencia:

- **Alemania 44 y EE. UU. 44 plugins** frente a **Colombia 1, Perú 1, Rep. Dominicana 1**.
  Brasil (15) tiene un tercio de la cobertura de EE. UU.; el resto de LATAM está entre el 2% y
  el 5%.
- 🟢 ~~**No existe ningún servidor MCP de fuentes legales oficiales para ninguna jurisdicción
  LATAM.**~~ **FALSO — REFUTADO EN EL PASE 6 (2026-11-21) CON CUATRO CONTRAEJEMPLOS, TODOS
  PERMISIVOS Y LEÍDOS BYTE A BYTE.** Existen, y existían ya cuando esta KB escribió lo contrario:
  `br-eli-mcp` (Apache-2.0, 8 APIs oficiales brasileñas sin clave, incl. DataJud/CNJ, STJ, TST,
  TCU, CARF), `jurismcp` (MIT, portales judiciales oficiales + LexML + `urn:lex` + BNP/CNJ),
  `leis-mcp` (MIT, 1.218.990 normas con fuente oficial y avisos de revogação) y — el que duele —
  **`mcp-dof` (MIT) para el Diario Oficial de la Federación de México sobre la API oficial SIDOF,
  que es exactamente el ejemplo que esta KB ponía como cosa a construir** («DOF/SCJN para
  México», dos párrafos más abajo). Siguen sin cobertura **Argentina, Chile, Colombia y Perú**:
  el hueco es real pero es **de cuatro países, no de una región**, y eso cambia la propuesta
  comercial de «construir la primera» a «extender una que ya cita fuente oficial». Ver P12
  reescrito en `compose/patterns.md`.
- Sigue sin aparecer ningún agente legal open source **de origen** LATAM con señal. Re-verificado:
  `turborocket-dev/Agente-Assistente-Juridico-De-Contratos` (0★), `jhondados/chatbot-juridico`
  (0★), `manfredjr/legal-br` (MIT, 0★), `desdobroprod-eng/nexus-juris-agente-juridico` (3★).

⚠️ **La trampa de etiquetado se mantiene vigente:** `claude-para-abogados` está en castellano pero
es **derecho de España** → EMEA. Y en `legal-skills-open`, `es/` (9 plugins) es España, no LATAM;
el código LATAM es `br/`, `mx/`, `ar/`, `co/`, `pe/`, `do/`.

⇒ **Oportunidad reformulada, y es mejor que la anterior.** Ya no es «construir desde cero»: es
**(a)** contribuir profundidad a `br/`, `mx/`, `ar/` sobre una estructura Apache-2.0 que ya existe
y acepta contribuciones por jurisdicción, y **(b)** ~~construir el primer MCP de fuentes legales
oficiales de LATAM~~ → **PASE 6: (b) ya está construido para Brasil y México. La oportunidad real
es (b1) extender `br-eli-mcp`/`jurismcp` a los tribunales estatales que no cubren y endurecer el
scraping headless de `jurismcp`, y (b2) construir los que faltan — Argentina, Chile, Colombia,
Perú — copiando `mcp-dof`, que ya resolvió el patrón «API oficial no documentada, mapeada por
sondeo» para un boletín oficial LATAM.** La arquitectura de referencia sigue siendo `opencaselaw`
(26 cantones, 3 idiomas) y `korean-law-mcp` (42 APIs oficiales). Ver `compose/patterns.md` → P7 y
P12 (reescrito).

## Descartes documentados — revalidados este pase

> **Regla aplicada (heredada de la KB de gaming):** *un descarte caduca igual que una
> recomendación.* Un descarte mal fundado es peor que una recomendación débil, porque saca al
> candidato del campo de visión y nadie vuelve a mirar. Estos se re-comprobaron hoy.

- **`TheAtticusProject/cuad`** — descarte **confirmado y endurecido**: ya no existe (antes:
  «vivo, sin LICENSE»).
- **`coastalcph/lex-glue`** — descarte **mantenido**: vivo (276★) pero **`NONE` de licencia**
  confirmado por API. Usable para evaluación interna, no para redistribuir.
- **«Kourti Legal»** — ⚠️ **candidato refutado.** Una fuente lo describía como plataforma de
  *practice management* legal **con licencia MIT y self-hostable**, justo lo que esta KB declara
  como hueco. **No existe tal repo.** Lo que hay bajo ese nombre: `boyeesu/Kourti` (MIT, **1★**),
  `kourti2026/kourti` (0★) y cuatro cuentas personales homónimas sin relación. **El hueco de
  practice management permisivo SIGUE ABIERTO**, ahora con un candidato nombrado y refutado.
- **`mahdyet1845/Consultor-Tributario-AI`** — muerto, confirmado por segunda vez.
- **mythril, heimdall-rs, solgraph** — reales y MIT/ISC, pero son herramientas de seguridad de
  **smart contracts EVM**, no de servicios legales. Entraron por la palabra "contract".
- **`nlpaueb/legal-bert`** — no existe como repo GitHub (es un modelo HuggingFace). ABSENT.
- Repos de 0–2 estrellas sin descripción del pase automático de julio (`ClauseCopilot`,
  `legal-mitra`, `Solidity-Economic-Risk-Scanner`, `arin`, `uk-legal-workflows`): **todos vivos,
  todos verificados hoy**, ninguno con señal. Se conservan en el histórico de `trending`, no aquí.

---
*Verificado 2026-11-20 (**pase 3: auditoría del pase 2**) por tres canales: API de búsqueda
(existencia/★/`pushed_at`/`archived`/rama), lectura byte a byte de `LICENSE` por `raw`, y
`git ls-remote` para identidad de HEAD. **40 filas reales, 0 placeholders, 0 cabeceras como dato.**
Lo que el pase 3 cambió: **1 slug muerto corregido** (`contract-review-agent` → `contract-review`,
probado por SHA), **1 diagnóstico de método refutado** («no indexado» era un renombrado), **3
campos de esa fila corregidos** (★ y liveness falsos), **1 procedencia cerrada** por búsqueda de
código, **7 filas nuevas** (3 de ellas marcadas NO ADOPTABLES por ausencia de licencia) y **5
reglas de instrumento nuevas** (G-L1 identidad de SHA, G-L2 el 422, G-L3 `repos/` no es
instrumento, G-L4 recuperación de slug por búsqueda de código, G-L5 blanqueo de categoría, G-L6
monotonía de estrellas). **Las cifras del pase 2 se revalidaron una por una y se confirman.**
Pases anteriores: 2 renombrados corregidos, 1 repo muerto retirado, 4 dormancias declaradas,
2 modos de fallo de licencia documentados (CC-BY-NC-ND y relicenciamiento ELv2).*


## 🆕 PASE 4 (2026-11-21) — auditoría de las 7 filas que el pase 3 añadió y nadie había auditado

El pase 3 se describió a sí mismo como *«auditoría del pase 2, no reescritura»* y revalidó las 33
filas del pase 2 una por una. **Pero sus propias 7 filas nuevas quedaron sin auditar**, que es la
asimetría estructural de esta rotación: cada pase comprueba el anterior y **publica sin comprobar
lo que añade**. Auditadas hoy por los dos canales:

| Fila del pase 3 | Veredicto del pase 4 | Medición |
|-----------------|----------------------|----------|
| `stella/stella` | ✅ **confirmada, y mejor de lo publicado** | Apache-2.0 **11.358 B** (dentro de la banda 11.300–11.400 ✓), ★282, `archived=false`, **`pushed_at` = 2026-11-21: commit de hoy otra vez**. Y pasa el **gate de pertinencia (P15)**: su `description` es literalmente *«Open-source legal workspace»* — el vertical está **en palabras del repo**, no de un tercero. |
| `FuturixAI-and-Quantum-Works/Prism-Legal-OS` | ✅ confirmada | AGPL-3.0, ★226, `pushed_at` 2026-10-03, `archived=false`. |
| `JustVugg/judicex` | ✅ confirmada, dormancia confirmada | Apache-2.0, ★69, `pushed_at` **2026-05-16** ⇒ 🪦 6 meses, como se publicó. |
| `Lethe044/hermes-legal` | ✅ confirmada **y subvendida** | MIT, ★26, `pushed_at` 2026-10-10. La `description` añade un dato operativo que la fila no recogía: **funciona con los *free tiers* de Groq/Gemini o totalmente offline, sin API key.** Para una prueba de concepto sin coste ni fuga de datos, eso es lo relevante, no las 26★. |
| `CSlawyer1985/contract-review-pro` | ✅ confirmada (no adoptable) | ★311, **`license: NONE`** confirmado por API, `pushed_at` 2026-08-14. |
| `Paparusi/legal-ai-agent` | ✅ confirmada (candidato a auditar) | MIT, ★214, `pushed_at` **2026-03-21** ⇒ 🪦 8 meses. **`description` vacía confirmada por API** (`NO-DESC`): la cautela del pase 3 era correcta. |
| `anthropics/claude-for-legal` | ✅ confirmada | Apache-2.0, **★10.054**, `pushed_at` 2026-11-19, `archived=false`, `default_branch=main`. |

**7/7 confirmadas. 0 correcciones de licencia, 0 renombrados nuevos, 0 filas retiradas.** Es el
primer pase de esta KB que audita al anterior y **no encuentra ningún error de dato** — lo que dice
que el método de los dos canales, ya estabilizado, está funcionando. Lo que sí encuentra es un
**modo de fallo nuevo** y una **prueba de procedencia incompleta** (abajo y en `verticals/`).

### 🔴 G-L8 — MODO DE FALLO NUEVO: *EMBUDO DE VENTA*. LAS ESTRELLAS TIENEN UNA CAUSA, Y A VECES LA CAUSA ESTÁ ESCRITA EN EL REPO

Esta KB ya sabe que las estrellas son un **stock** y no miden vitalidad (G-L6, 932-G6). Falta la
pregunta anterior: **¿miden adopción?** `zubair-trabzada/ai-legal-claude` tiene **1.852★** y era
*«el segundo repo de agente legal más estrellado tras `claude-for-legal`»*. Su `description`
completa termina así:

> *«…negotiation strategy, and PDF reports — 14 skills, 5 parallel agents. **If you want to learn
> how to sell this to real businesses, check out the Skool community**»*

⇒ **El repo es el gancho de captación de una comunidad de pago.** Las 1.852★ miden el alcance de
una campaña de marketing, no el uso por profesionales. Y encaja con el resto de la medición: **sin
fichero de licencia** (⇒ todos los derechos reservados) y **8 meses sin commits** — un activo que
se vende no necesita mantenerse.

**Discriminadores, baratos y en este orden:**
1. Leer la `description` **completa** y buscar llamada a la acción comercial (`Skool`, `course`,
   `community`, `DM me`, `newsletter`, enlace de pago).
2. **Estrellas altas + sin licencia + dormido** es el patrón firma: un proyecto con adopción real
   acaba recibiendo issues y PRs que fuerzan a declarar licencia.
3. Contrastar con el líder de categoría: `claude-for-legal` tiene 10.054★ **y** commit de anteayer
   **y** Apache-2.0. Esa es la forma de una fila con adopción.

> ⚠️ **Y la razón por la que esto importa más que una fila:** el embudo de venta **pasa los tres
> controles que esta KB ya tiene** (existencia ✓, pertinencia ✓ — habla de contratos y NDAs en sus
> propias palabras —, estrellas ✓). Es el **cuarto** control que falta: *¿por qué tiene estas
> estrellas?* **Aplicar en todas las industrias de la rotación**: el patrón repo-como-gancho no
> tiene nada de legal.

---

## 🆕 PASE 5 (2026-11-21, 01:38 UTC) — una reparación estructural y un modo de fallo de *descubrimiento*

Este pase es el quinto sobre `legal` en 28 horas (pases a las 22:01, 22:55, 00:01, 00:53 y este).
Los cuatro anteriores dejaron `rotation.json` sin avanzar, así que la rotación volvió a caer en
`legal` cinco veces seguidas. **Eso se corrige en este pase** (ver nota al pie). Dado que los
números tenían una hora de vida, este pase **no reescribió métricas**: midió, comprobó que no
había deriva, y gastó el presupuesto en lo que no estaba hecho.

### 🔧 G-L11 — LA TABLA PRINCIPAL DE ESTE FICHERO ESTABA **PARTIDA EN DOS**, Y DOS AUDITORÍAS NO LO VIERON

Una **línea en blanco** entre la fila `awesome-legal-skills` y la fila `ai-legal-claude` dejaba las
**7 filas que añadió el pase 3** formando una **segunda tabla sin cabecera**.

| Aspecto | Qué pasó |
|---|---|
| Consecuencia para el compilador | En Markdown, una línea en blanco **termina** la tabla. Las 7 filas siguientes son otra tabla cuya **primera fila es la cabecera**. O se pierden 7 entidades, o `ai-legal-claude` **se compila como nombre de columna** — exactamente el fallo «cabecera como dato» que el brief prohíbe. |
| Por qué nadie lo vio | El pase 4 **auditó esas 7 filas una por una** (contenido, licencia, estrellas, procedencia) y las declaró correctas. Lo eran. **El defecto no estaba en ninguna fila: estaba en el carácter que las separaba de su cabecera.** |
| Por qué el control no lo detectó | Los controles de esta KB (licencia, pertinencia, censo de nombre, checksum de bytes) validan **filas**. Ninguno valida la **estructura de la tabla que las contiene**. |
| Detección | Mecánica y sin red: recorrer bloques de líneas que empiezan por barra vertical y exigir fila separadora en la 2.ª posición + número de columnas constante. Ver `compose/patterns.md` → **P22**. |
| 🆕 Hallazgo lateral | Al **escribir** este cuadro el propio P22 detectó un segundo defecto: una barra vertical dentro de *inline code* **también parte la celda** en GFM si no se escapa como `\|`. Es decir: documentar el fallo lo reprodujo. |

⇒ **Regla nueva, para toda la rotación: un pase que añade filas debe reimprimir el bloque de tabla
y verificar separadora + columnas constantes.** Verificado en este pase sobre los 8 ficheros:
**86 bloques de tabla, 2 defectos encontrados y reparados, 0 mismatches de columnas.** (El segundo defecto apareció al redactar el cuadro de arriba — ver «hallazgo lateral».)

### 🔴 G-L10 — EL ACTIVO PERMISIVO **INVISIBLE**: LOS TRES CONTROLES DE DESCUBRIMIENTO TIENEN UN FALSO NEGATIVO

`boyeesu/Kourti` (Kourti Legal) **cierra el hueco de practice management permisivo** que esta KB
declaraba abierto desde el pase 1. Es MIT (LICENSE **1.069 B**, dentro de la banda MIT), con stack
real (React + Node + PostgreSQL, `docker compose`, CI, `SECURITY.md`, **524 refs**). Y **ninguno de
los canales con los que esta KB descubre activos lo habría encontrado nunca**:

| Control de esta KB | Qué le hace a `Kourti` | Por qué falla |
|---|---|---|
| Ranking por estrellas (`sort=stars`) | lo entierra | **1★** |
| Gate de pertinencia **P15** | **lo RECHAZA** | exige ≥2 términos de industria en `description`/`topics`; el repo **no tiene ni `description` ni `topics`** |
| `legal AI` en la query de búsqueda | no lo devuelve | la búsqueda de GitHub puntúa sobre metadatos que el repo deja vacíos |
| Checksum de bytes **932-G1** | ✅ lo valida | 1.069 B ⇒ MIT genuino |
| `git ls-remote` (G-L1) | ✅ lo valida | 524 refs ⇒ código real, no esqueleto |

**El canal que sí lo encontró es el único que esta KB no usaba: un directorio de terceros**
(listado de agregador surgido en búsqueda web), **que además mentía en los detalles** — presentaba
Kourti como proyecto consolidado y «código fuente MIT en GitHub» sin mencionar que el repo tiene
1★. La afirmación de licencia resultó **cierta y verificable**; la de tracción, engañosa.

⇒ **Asimetría operativa, y es la lección transferible a toda la rotación:** las estrellas y la
`description` son **filtros de PRECISIÓN** (sirven para descartar ruido) y esta KB los estaba usando
como **filtros de COBERTURA** (para decidir qué mirar). Para **declarar un hueco abierto** no basta
no haber encontrado nada con ellos: hay que buscar por **función** fuera de GitHub y verificar
después en GitHub. Los huecos de esta KB declarados «no existe X permisivo» deben releerse como
**«no existe X permisivo *con señal social*»**, que es una afirmación mucho más débil.

> ⚠️ **Lo que NO se afirma:** que `Kourti` sea maduro o esté listo para producción. 1★ y un commit
> de 2026-11-01 significan proyecto joven y sin comunidad. Lo que se afirma es lo verificado: **MIT
> genuino, código real y alcance funcional de practice management** — es decir, **una base de
> partida legítima donde esta KB afirmaba que no había ninguna.**

---

## 🆕 PASE 6 (2026-11-21, 21:40 UTC) — el hueco más citado de esta KB estaba cerrado, y el fallo no fue de rigor sino de **independencia de canal**

**Lo que se corrigió:** la afirmación «no existe ningún servidor MCP de fuentes legales oficiales
para ninguna jurisdicción LATAM», publicada en **cuatro ficheros** (`agents/top.md`,
`agents/trending.md`, `intel/market.md` ×2) y convertida en un patrón entero (`P12 — El primer MCP
de fuentes legales oficiales de LATAM`). Es falsa. Cuatro contraejemplos permisivos, licencia leída
byte a byte, todos localizados en una sola búsqueda.

### 🔴 G-L12 — **EL NÚMERO DE CANALES NO ES LA INDEPENDENCIA DE LOS CANALES**

Esta KB escribió «verificado por los dos canales» y los dos canales eran:

1. `gh api search/repositories` — índice de GitHub.
2. lectura de ficheros en `raw.githubusercontent.com` — ficheros de GitHub.

**Son dos consultas al mismo sistema.** Para *confirmar* un activo que ya tienes (¿existe?, ¿qué
licencia?) son genuinamente independientes: miden cosas distintas. Para *descubrir* lo que no
tienes son **un solo canal**, porque comparten el mismo índice, el mismo tokenizador y el mismo
sesgo de idioma. Dos canales dependientes dan un falso negativo con la misma confianza que uno.

> **Regla:** un enunciado de **cobertura** («no existe X») exige al menos un canal **fuera** del
> sistema que indexa X. Un enunciado de **propiedad** («X es Apache-2.0») no. Esta KB aplicaba el
> protocolo de propiedad a enunciados de cobertura. Es la misma raíz que `P23`/`G-L10`, una vuelta
> más abajo: allí el filtro de precisión era *las estrellas*, aquí es *el índice entero*.

### 📏 Y la causa concreta, que es medible y no es la tracción

La explicación cómoda sería «tienen 0★, por eso no se vieron». No se sostiene: **`leis-mcp` tiene
71★**, más que 9 filas que esta KB ya recomendaba. Lo que los tres brasileños comparten no es
poca tracción, es **el idioma de su descripción**:

| Activo | Descripción indexada | ★ |
|--------|----------------------|---|
| `leis-mcp` | «Servidor MCP para buscar e citar a **legislação** brasileira» | 71 |
| `br-eli-mcp` | «MCP server for Brazilian law» (EN) + cuerpo en PT | 4 |
| `jurismcp` | «agent-driven research on Brazilian law» (EN) + portales PT | 2 |
| `mcp-dof` | «MCP server for Mexico's **Diario Oficial de la Federación**» | 0 |

Esta KB **sí** buscó en portugués y en castellano — así encontró
`Agente-Assistente-Juridico-De-Contratos` y `nexus-juris-agente-juridico`. Pero buscó los
**flujos** en portugués (*agente jurídico*, *assistente*) y las **fuentes** sólo en inglés (*legal
MCP*, *official sources*). El sustantivo que faltaba era `legislação` / `jurisprudência` /
`Diario Oficial`.

> **Regla, aplicable a las 12 industrias:** el instrumento de descubrimiento LATAM debe ser
> **trilingüe por categoría, no por región**. No basta «buscar también en español»: hay que buscar
> *cada categoría de activo* en EN + ES + **PT**, y en legal el idioma vinculante es el portugués,
> porque Brasil concentra la jurisdicción. Un cero medido en una sola lengua no es un cero.

### 🧮 Confirmaciones del checksum de licencias (932-G1) — 7 lecturas, 7 aciertos de banda

`br-eli-mcp` 11.358 B = Apache-2.0 (banda ~11.350, idéntico a `claude-for-legal`) · `jurismcp`
1.078 B, `mcp-dof` 1.082 B, `leis-mcp` 1.071 B, `legal-ai-skills` 1.069 B, `krayin/laravel-crm`
1.078 B = MIT (banda ~1.100) · `awesome-mcp-brasil` 7.048 B = CC0-1.0 · `apache/ofbiz-framework`
11.906 B = Apache-2.0 **con desvío de +548 B sobre la banda** (añade `NOTICE` dentro del fichero:
la banda tolera cola, no cabecera). Y **una refutación de fuente indexada**: ver
`verticals/solutions.md` → iDURAR.

### ⚠️ Limitación de este pase, declarada: **no se pudo comprobar renombrados**

El único oráculo de renombrado que esta KB conoce (identidad de HEAD por `git ls-remote`, pase 3)
**está muerto en esta sesión**: `git ls-remote` devuelve **0 refs para todo**, incluidos repos
vivos, y `api.github.com` responde 403. Las 83 URLs de esta KB resuelven (83/83, medido abajo),
pero `raw.githubusercontent.com` **sigue los redirects de renombrado**, así que un slug renombrado
se vería igual que uno canónico. ⇒ **Las 83 están vivas; no están comprobadas contra renombrado.**
La diferencia importa porque el pase 4 encontró 3 renombrados y la *promoción de suplente* (un
renombrado que esconde al líder real) fue el fallo más caro de la KB de gaming.

### 🔌 Y la razón por la que esto hay que escribirlo en el fichero: **el juego de canales cambia entre sesiones**

Medido hoy contra pares conocido-bueno / conocido-malo, y contrastado con lo que el pase 5
publicó como método:

| Canal | Pase 5 (publicado) | Pase 6 (medido hoy) |
|-------|--------------------|---------------------|
| `gh api search/repositories` | ✅ funciona, da ★+SPDX+`pushed_at` | 🔴 **422** salvo repos de la sesión |
| `git ls-remote` (existencia + renombrado) | ✅ oráculo prescrito | 🔴 **0 refs para todo** |
| `api.github.com/repos/...` | 🔴 403 | 🔴 403 (confirmado) |
| `curl -sI github.com/<slug>` | 🔴 403 para todo (ciego) | 🔴 403 para todo (confirmado) |
| `raw.githubusercontent.com/<slug>/HEAD/<f>` | ✅ 200/404 discrimina | ✅ **confirmado** (oráculo *positivo*) |
| WebFetch sobre `github.com/<slug>` | no usado | ✅ **★ + licencia + README** |

> **Regla:** ningún pase debe heredar el juego de canales del anterior. **Primera acción: sondear
> cada canal con un par conocido-bueno / conocido-malo** (aquí: un slug vivo y un slug inventado) y
> escribir el resultado. Sin el par, un canal ciego que devuelve «no existe» para todo se lee como
> hallazgo. Los dos oráculos que el pase 5 prescribió para *toda la rotación* no funcionan hoy.

### ✅ Censo de URLs de este pase

**83/83 slugs resuelven** (sonda `raw.githubusercontent.com/<slug>/HEAD/` sobre 6 nombres de
fichero; `EXISTS` definitivo en los 83, 0 `UNRESOLVED`). **0 bajas, 0 404.** Barrido de estructura
de tabla (`P22`/G-L11): **86 bloques, 0 defectos** — la reparación del pase 5 aguanta.

### 🗑️ Descartes de este pase, con la medición que los justifica

- `createrivabu/Iuris-Soft` (26★, sistema de gestión legal: contactos, societario, litigios,
  documentos, tareas, facturación, contratos). 🔴 **Sin licencia** — ausencia *medida*: 404 en
  `LICENSE`, `LICENSE.md`, `LICENSE.txt`, `LICENCE`, `COPYING` y `LICENSE-MIT` sobre `HEAD`, y la
  barra lateral de GitHub no muestra entrada *License*. No adoptable.
- `j-lawyer-org/j-lawyer` y `j-lawyer-org/j-lawyer-server` — **ningún slug resuelve** (404 en
  WebFetch, sonda `raw` negativa en 5 nombres). Una fuente indexada describe *j-lawyer* como
  «practice management libre y open source»; **el slug no se pudo verificar**, así que no entra.
  Queda como pista, no como fila.
- `laugustyniak/lawful-ai`, `hartmut-ux/ai-legal-team` — **sin fichero de licencia** (medido, 6
  nombres). Además `lawful-ai` es un boletín diario de inteligencia AI *con sesgo legal*, no un
  activo legal: no pasa el gate de pertinencia `P15`.


## 🆕 PASE 7 (2026-11-22) — se cierran las dos deudas que el pase 6 dejó declaradas

El pase 6 terminó con dos limitaciones **escritas en el fichero**, que es la razón por la que este
pase pudo empezar por ellas en vez de redescubrirlas. Las dos están ahora cerradas con medición.

### ✅ Deuda 1 — el censo de renombrados, que el pase 6 **no pudo** hacer

El pase 6 declaró: *«no se pudo comprobar renombrados»*. Hoy sí, sobre **los 93 slugs** que esta KB
cita en sus ocho ficheros, con los dos canales a la vez (`search/repositories` + `git ls-remote`):

| Medición | Resultado |
|---|---|
| Slugs citados en la KB | **93** |
| Resuelven en `ls-remote` (existen) | **93 / 93** |
| Archivados | **0** |
| Inexistentes / 404 | **0** |
| Renombrados | **3** — los tres ya documentados abajo, ninguno nuevo |

Y la **signatura de renombrado** queda confirmada por tercera vez, ahora con prueba de identidad de
HEAD el mismo día:

| Slug citado (antiguo) | `search/repositories` | Slug canónico | HEAD compartido |
|---|---|---|---|
| `JSv4/OpenContracts` | **HTTP 422** | `Open-Source-Legal/OpenContracts` | `98286cabf3fc` |
| `microsoft/presidio` | **HTTP 422** | `data-privacy-stack/presidio` | `da9468112d60` |
| `lowtidebuild/contract-review-agent` | **HTTP 422** | `lowtidebuild/contract-review` | `e16315dd3b8e` |

> **La regla, ahora con las dos mitades.** `search/repositories` devuelve **422** tanto para un slug
> renombrado como para uno inexistente: **no distingue**. `ls-remote` resuelve en el renombrado y
> falla en el inexistente. **El par 422 + `ls-remote` OK = renombrado**, y la identidad de HEAD dice
> *hacia dónde*. Ningún canal solo lo resuelve; el par, sí, y cuesta dos llamadas por fila.

### ✅ Deuda 2 — las seis filas que se publicaron con `n/d` en «último commit»

El pase 6 incorporó la capa LATAM y la de skills permisivas **sin poder medir actividad**. Medido hoy:

| Fila | Estrellas | Último commit (medido) | Lectura |
|---|---|---|---|
| `matematicsolutions/br-eli-mcp` | 4 | **2026-11-21** | commit **de ayer** |
| `BEG-lag/mcp-dof` | 0 | **2026-11-17** | 5 días |
| `mazulo/leis-mcp` | 71 | **2026-11-13** | 9 días |
| `mcp-dir/jusbrasil-mcp` | 6 | 2026-08-30 | 3 meses (y es agregador, no fuente oficial) |
| `ivancaron/jurismcp` | 2 | 2026-09-30 | 2 meses |
| `rohasnagpal/legal-ai-skills` | **215** | **2026-11-12** | 10 días |

### 🔴 G-L14 — LA ACTIVIDAD Y LA SEÑAL SOCIAL SON **EJES INDEPENDIENTES**, Y ESTA KB SÓLO MEDÍA UNO

Los tres MCP de **fuentes legales oficiales de LATAM** suman **75 estrellas entre los tres** y los
tres tienen commits **de los últimos nueve días**. `br-eli-mcp`, con **4 estrellas**, se tocó ayer.

Esto no es un matiz del hallazgo G-L10 del pase 6, es el **segundo eje** del mismo plano:

- **G-L10** dijo: las estrellas son un filtro de *precisión*, y usarlas como filtro de *cobertura*
  produce falsos negativos. (Cómo **encontrar** el activo.)
- **G-L14** dice: una vez encontrado, **la señal social no predice si está vivo**. Un repo de 4★
  tocado ayer es una base más defendible que uno de 1.000★ parado hace 18 meses — y esta tabla
  tiene **las dos cosas** (`lawyer-llama`, 1.003★, 2024-08-28).

La consecuencia operativa es que **`pushed_at` es la columna que decide qué se le promete a un
cliente**, y las estrellas sólo deciden el orden de lectura. Esta KB ya ordenaba por estrellas y ya
marcaba 🪦; lo que faltaba era decir que **son medidas de cosas distintas y ninguna sustituye a la otra**.

> 📌 **Para las otras once industrias:** cualquier capa que una KB haya clasificado como «existe
> pero sin tracción» debe re-leerse midiendo `pushed_at`. Si está viva, el argumento no es
> «hay poco»; es «hay poco **conocido**», que es una ventaja de entrada, no un riesgo.

### 🧮 Censo de este pase

- **93 / 93** slugs verificados por doble canal. **0** inexistentes, **0** archivados, **3** renombrados (ya documentados).
- **6** filas que estaban en `n/d` ahora medidas. **0** `n/d` restantes en la columna de actividad.
- **101** bloques de tabla barridos con el control de estructura `P22`: **0 defectos** — la reparación del pase 5 se sostiene.
- **0** filas de cabecera o de ejemplo como dato. **0** placeholders.

---

## 🆕 PASE 8 (2026-11-22) — **EL PLANO DE INGRESOS**: siete pases catalogaron el trabajo del abogado y ninguno miró la factura

Este pase no añade una categoría: añade un **plano**. Los siete pases anteriores construyeron el
vocabulario de consulta con la forma del **producto jurídico** (contrato, cita, jurisprudencia,
cláusula, firma, expediente, benchmark). Ninguna de esas palabras encuentra la capa donde el
despacho **cobra** y donde **incurre en responsabilidad por mala praxis**.

### 📏 Primero la medición de ausencia, que es gratis y es la que justifica el pase

Censo sobre los 8 ficheros de esta KB **antes** de escribir nada (`grep -rioF`, 2026-11-22):

| Término buscado en la KB | Ocurrencias antes de este pase |
|---|---|
| `billing` / `invoice` / `timekeep` / `time-track` | 0 · 0 · 0 · 0 |
| `LEDES` / `UTBMS` / `SALI` / `LMSS` | 0 · 0 · 0 · 0 |
| `trust-account` / `IOLTA` | 0 · 0 |
| `conflicts of interest` / `conflict-check` | 0 · 0 |
| `calendaring` / `statute of limitations` / `docketing` | 0 · 0 · 1 |
| `legal spend` / `outside counsel` / `panel management` | 0 · 0 · 0 |
| `realization` / `collections` / `matter profitab` | 0 · 0 · 0 |

Cero en 17 de 19 términos. Y no es que la capa no exista: es que **nadie la había preguntado**.

> 🔑 **El pase 6 escribió esta carencia con sus propias palabras y no la convirtió en una consulta.**
> Al cerrar el hueco de *practice management* con `boyeesu/Kourti` anotó como salvedad, entre
> paréntesis, «*sin contabilidad de cuentas de terceros, sin comprobación de conflictos de
> interés*». Dos pases después esas dos salvedades siguen siendo las dos palabras que esta KB nunca
> buscó. **Una limitación anotada en un paréntesis es una consulta pendiente, no una nota al pie.**

### 🔴 Y la medición del ecosistema, que es peor de lo que la KB suponía

`gh api -X GET search/repositories`, 2026-11-22, `total_count` tal cual:

| Consulta | `total_count` | Lo mejor que hay |
|---|---|---|
| `legal timekeeping billable hours` | **0** | — |
| `UTBMS task codes` | **0** | — (y UTBMS es el **codelist que lleva toda factura legal**) |
| `conflicts of interest check law firm` | **1** | de 2021, sin licencia |
| `docketing court deadlines` | **1** | sin licencia |
| `trust accounting IOLTA` | **3** | ninguno utilizable (2 son perfiles de API de terceros) |
| `court rules deadline calculator` | **5** | AGPL-3.0, 2★ |
| `LEDES legal billing` | **6** | GPL-3.0, 2★ (Windows Forms) |

La capa donde vive el dinero del despacho y su riesgo de mala praxis —**el plazo procesal es la
primera causa de reclamación por negligencia**— tiene un orden de magnitud **menos** señal social
que la capa de revisión de contratos, que esta KB ya tenía con 14 filas.

### Activos nuevos de este pase — plano de ingresos

Licencia leída byte a byte sobre `raw.githubusercontent.com/<slug>/HEAD/LICENSE`; existencia por
recuento de refs de `git ls-remote`; metadatos por `search/repositories`. Tres canales, 2026-11-22.

| Nombre | Repo | Licencia (leída) | País / región de origen | Descripción | Stars | Último commit |
|--------|------|------------------|-------------------------|-------------|-------|---------------|
| **billcheck** | [unhingedpanda/billcheck](https://github.com/unhingedpanda/billcheck) | **MIT (1.080 B)** | Global | **El único parser/constructor/validador LEDES 1998B permisivo que existe.** TypeScript, **cero dependencias de runtime**. Conserva ceros a la izquierda, escala decimal y orden de líneas; acepta LF, CR y falta de salto final con aviso. Validador de navegador **local por construcción**: sin endpoint de subida, sin analítica, sin cookies, sin histórico; el servidor estático liga a `127.0.0.1`, rechaza métodos de escritura y Host inesperado, y su política de contenido **bloquea las conexiones del navegador**. Límite 5.000.000 B / 10.000 registros, corte a 15 s. | 0 | **2026-11-19** |
| **billing-lint** | [kirillsakhin/billing-lint](https://github.com/kirillsakhin/billing-lint) | **MIT (1.070 B)** | Global | Linter de **pre-factura** (CSV, XLSX o LEDES 1998B): narrativas vagas, *block billing*, aritmética que no cuadra, restos de plantilla (`"Draft letter to [client name]"`), entradas duplicadas y **códigos UTBMS inválidos**. Determinista, offline, ejecutable en CI. Documenta por qué el orden importa: la revisión por LLM en lote **es inconsistente** —el mismo defecto se marca en la entrada 3 y pasa callado en la 47, y dos ejecuciones del mismo extracto se contradicen. | 0 | 2026-08-31 |
| **aderant-legal-billing** | [itsoumya-d/aderant-legal-billing](https://github.com/itsoumya-d/aderant-legal-billing) | **MIT (1.071 B)** | Global | **Cierra la primera salvedad del pase 6: cuentas de terceros.** Motor de facturación y *trust compliance*: WIP por expediente, tarifarios, facturas con impuesto, **libros de cuenta de cliente que no pueden quedar en descubierto**, excepciones de compliance, cuadro de mando React y **export LEDES 1998B**. Publica las fórmulas en el README (`timeValue = round(minutes / 60 * effectiveRate)`), que es lo que lo hace auditable. | 0 | 2026-11-06 |
| **claude-court-deadline-reasoning** | [protomated/claude-court-deadline-reasoning](https://github.com/protomated/claude-court-deadline-reasoning) | MIT (1.067 B) | Global | Cálculo de plazos procesales **razonado paso a paso sobre la regla que se le da**, no sobre una tabla fija. Es el único permisivo de los cinco que devuelve la consulta de plazos. | 1 | 2026-07-21 |
| **mycase-mcp** | [oktopeak/mycase-mcp](https://github.com/oktopeak/mycase-mcp) | MIT (1.065 B) | EE. UU. · North America | **El puente al sistema de registro que el despacho ya paga.** Servidor MCP sobre MyCase (practice management comercial): expedientes, contactos, plazos y facturación quedan accesibles al agente sin migrar nada. Patrón opuesto al de sustituir la plataforma. | 6 | 2026-10-15 |

### 🪦 Y el activo que corona la medición: el **único** practice management Apache-2.0 murió en 2016

| Nombre | Repo | Licencia (leída) | País / región de origen | Descripción | Stars | Último commit |
|--------|------|------------------|-------------------------|-------------|-------|---------------|
| OpenLawOffice | [NodineLegal/OpenLawOffice](https://github.com/NodineLegal/OpenLawOffice) | Apache-2.0 (11.350 B, `LICENSE.txt`) | EE. UU. · North America | «Open source law office management — case management, billing, tasking and more». 27 forks, 5 refs. **Y 10,6 años sin un commit.** Es la prueba de que la casilla «permisivo + específico del sector + maduro» no está vacía por falta de intento: está vacía porque el intento no se sostuvo. | 38 | **2016-04-10** 🪦 |

### 🔑 La asimetría que ordena todo este plano (y es una regla de decisión, no una observación)

Medido en este pase, con licencia leída: **se puede tener dos de tres propiedades, nunca las tres.**

| Combinación | Qué hay, medido hoy |
|---|---|
| Específico del sector **+ maduro** | **Copyleft.** `deedbox-app` AGPL-3.0 (34.523 B), `4csolutions/casecentral` GPL-3.0 (25★, 29 forks), `Litigious` AGPL-3.0, módulo Odoo `legal_practice_management` AGPL-3.0, `legal-deadline-calculator` AGPL-3.0 |
| **Permisivo** + maduro | **Genérico.** `killbill` Apache-2.0 5.862★, `FOSSBilling` Apache-2.0 1.757★, `InvoicePlane` MIT 3.290★ — ninguno sabe qué es un expediente |
| **Permisivo + específico del sector** | **0★ y menos de 12 semanas de vida.** `billcheck` (3 días), `aderant-legal-billing` (16 días), `billing-lint` (12 semanas) — o Apache-2.0 muerto en 2016 |

> **Consecuencia para una propuesta:** en el plano de ingresos **no se adopta, se construye** — y se
> construye poniendo la semántica legal (expediente, tarifario, UTBMS, cuenta de terceros, plazo)
> **encima de un espinazo genérico permisivo**, no forkeando un producto legal AGPL. Es la decisión
> inversa a la que esta KB recomienda en el plano del producto jurídico, donde sí hay base permisiva
> madura. **Dos planos, dos arquitecturas, y la licencia es la que decide cuál.**

### 🗑️ Descartes de este pase, con la medición que los justifica

| Repo | Medición | Veredicto |
|---|---|---|
| [createrivabu/Iuris-Soft](https://github.com/createrivabu/Iuris-Soft) | 26★, 18 forks, time tracking + generación de gastos. **Licencia: 5/5 rutas → 404** (`LICENSE`, `LICENSE.md`, `LICENSE.txt`, `LICENCE`, `COPYING`) | **Descarte legítimo** por ausencia *medida* del fichero, no por `NOASSERTION`. Es el caso que la regla del pase 6 exige distinguir |
| [manojrevenkar12-web/legal-invoice-review-agents](https://github.com/manojrevenkar12-web/legal-invoice-review-agents) | 1★, LEDES 1998B parser/writer en `src/lira/ledes.py`. **Licencia: 5/5 → 404** | **No adoptable, pero se lee**: su arquitectura es la referencia de diseño de `P29`. Se cita en prosa, **no se forkea** |
| `emirmrkaljevic/awesome-legal-tech` | `search/repositories` → **422** | Indexado por el buscador web, inexistente por el canal de GitHub. Tercer índice `awesome-legaltech` clonado que aparece así (ver censo de nombre, `P18`) |
| `udayasri10435/CounselFlow…`, `Nefus1/court-clock`, `thegreatsze/singapore-procedural-deadline-calculator` | 0★, sin licencia, sin forks | Fuera por `P15` (pertinencia) **y** por ausencia de licencia. Se registran para que un pase futuro no los redescubra como hallazgo |

---

## 🆕 PASE 9 (2026-11-25) — **un hueco cerrado con UN activo encontrado por el nombre de la categoría no está cerrado**

**+9 filas** en la tabla principal (las 9 MIT o Apache-2.0, las 9 con licencia leída byte a byte,
`ls-remote` con refs > 0 y metadatos de `search/repositories`). **Recuento medido de la tabla: 49
filas antes de este pase, 58 después.**

> ⚠️ **Y una corrección de cifra publicada:** el pie de la tabla afirmaba «**43 agentes reales**».
> Contadas hoy mediante script, antes de añadir nada, eran **49**. Los pases 5–8 añadieron filas sin
> actualizar el total. **Una cifra agregada escrita a mano se desincroniza en el pase siguiente:** se
> cuenta con script o no se escribe.

### El hallazgo central, y repite el diagnóstico del pase 8 en un plano distinto

El **pase 2** declaró cerrado el hueco de e-discovery con **un solo activo** (`shmsoft/FreeEed`), y
dejó escrita la medición que lo justificaba: la consulta `ediscovery OR e-discovery` devolvía 56
repos *«y casi todos son falsos positivos»*. Esa frase es correcta **y es la prueba de que el plano
no se había consultado**: lo que se consultó fue **el nombre de la categoría**, no el vocabulario de
los artefactos que la componen.

Censo sobre los 8 ficheros de esta KB, **antes** de este pase:

| Término del plano | Menciones en la KB | `total_count` en GitHub | ¿Activo permisivo dentro? |
|---|---|---|---|
| `bates` (numeración Bates) | **0** | **150** | ✅ [Marisol](https://github.com/wikkiewikkie/Marisol) (MIT 1.075 B), [bates-master](https://github.com/bthomas530/bates-master) (**Unlicense** 1.211 B), [bates-stamping-tool](https://github.com/thaack/bates-stamping-tool) (MIT 1.063 B) |
| `load file` / Concordance DAT | **0** | 5 | ✅ `loadfile-tool` (MIT) — **el único permisivo de la categoría** |
| `legal hold` · `custodian` | **0** | 3 | ✅ `legal-hold-manager` (MIT) |
| `deposition` · `transcript` | **0** | 15 | ✅ tres MIT (ver filas nuevas) |
| `privilege log` | **0** | **902** | ❌ **ninguno — y no es recuperable; ver abajo** |
| `PAdES` (perfil de firma PDF) | **0** | 676 | ✅ `pyHanko` (MIT, **807★**) y `esig/dss` (**la de la Comisión Europea**) |
| `ESI protocol` | **0** | **0** | ⚠️ categoría genuinamente vacía (medida, no supuesta) |

Seis planos con cero menciones, cinco con activos permisivos dentro. **Y el mejor activo de todo el
pase —`pyHanko`, MIT, 807★, 121 forks, seis años de vida, commit de hace dos días— llevaba
existiendo todo este tiempo a una consulta de distancia.**

### 🔧 G-L18 — `total_count` TIENE **DOS** PATOLOGÍAS OPUESTAS, Y ESTA KB SÓLO SABÍA DIAGNOSTICAR UNA

`G-L17` (pase 8) resolvió el caso **sobre-restringido**: añadir la palabra del sector al nombre de un
estándar reduce el conjunto y entierra el mejor activo; síntoma, un `total_count` de un dígito. Este
pase encontró el caso **contrario**, y el síntoma es el opuesto:

| Forma de `total_count` | Diagnóstico | Arreglo |
|---|---|---|
| **Un dígito** y aparentemente confirma que la categoría no existe | **Sobre-restricción** — se añadió un calificador redundante | **QUITAR** el calificador: `{estándar}` + `{artefacto}`, nunca + `{sector}` (`G-L17`) |
| **Centenares/miles** y todo irrelevante | **HOMÓNIMO** — el término colisiona con un dominio mucho más ruidoso | **AÑADIR** un sustantivo **del mismo plano** (jamás el nombre del sector, que agrava la sobre-restricción) |
| Centenares, todo irrelevante **y ningún calificador lo recupera** | El término **no es alcanzable** por el índice de GitHub | Buscar **por función y fuera de GitHub** (`G-L10`) |

**Los homónimos medidos hasta hoy, en cuatro industrias-plano distintos:**

| Término legal | Colisiona con | `total_count` | ¿Recuperable? |
|---|---|---|---|
| `LEDES` (formato de factura legal) | la familia `LED` (`WLED` 19.102★, `FastLED` 7.539★) | 109.739 | ✅ con `+ invoice` → 26 (pase 8) |
| `bates numbering` | `Bates` como apellido, y umbralizado por entropía difusa | 150 | ✅ con `+ pdf`/`+ stamp` → 18 |
| **`PAdES signature`** | **«signature pad»** — widgets de firma táctil (7 de los 12 primeros) | 676 | ✅ con `+ eIDAS qualified` → 22 |
| **`privilege log`** | **escalada de privilegios** (seguridad): `win-brute-logon` 1.174★, CVEs, RBAC | **902** | ❌ **NO** — ver abajo |

### 🔴 El caso irrecuperable, y es el que más vale comercialmente

`privilege log` → **902 resultados, cero relevantes**: el log de privilegio del litigio compite con
la escalada de privilegios de seguridad informática, y **pierde**. Probado el arreglo de `G-L18`:
`privileged document review redaction` → **`total_count` = 0**. No hay calificador que lo rescate.

> 🔑 **Y aquí está el valor:** el pronóstico de sector para 2026 nombra **expresamente el privilege
> log** entre los flujos de e-discovery que más se automatizan este año (junto a la revisión de
> primera pasada y las investigaciones internas). **Es decir: el flujo que el mercado declara en
> expansión es exactamente el que no tiene un solo activo abierto localizable.** Esto no es un hueco
> de esta KB: es un hueco **del ecosistema**, medido por dos vías (índice ciego + ausencia de
> activos), y se publica **abierto**. No se cierra inventando una fila.

### 🔧 G-L19 — **EL IDIOMA DE UNA CONSULTA NO ES UNA REGIÓN**

Esta KB ya sabía que `es/` en un repo es España (EMEA) y no LATAM. Hoy se midió el mismo error **un
nivel más arriba, en la consulta**: buscar el marco mexicano de IA judicial en español devolvió
**mayoritariamente España** — la Instrucción 2/2026 del CGPJ, el BOE, Iberley, Jueces para la
Democracia. De los 10 resultados, **8 eran España**; el único resultado mexicano relevante
(Estado de México, `PTSJ/028/2026`) llegó **en noveno lugar**.

Causa: «Poder Judicial», «acuerdo», «expediente» y «amparo» son vocabulario **compartido** por todas
las jurisdicciones hispanohablantes, y el índice pondera por volumen de publicación, donde España
domina. **Fijar la jurisdicción exige el nombre de una institución que sólo exista en ella** — `DOF`,
`PJF`, `Gaceta del Gobierno`, `CJF` para México; `STF`, `CNJ`, `DJe` para Brasil — no el idioma.

> **Regla para las doce industrias:** una consulta en español, portugués o inglés **no** es una
> consulta de LATAM, EMEA ni APAC. El idioma es un filtro de *publicación*; la región se fija con un
> **nombre propio institucional**. Un pase que concluya «no hay nada en LATAM» tras buscar en español
> ha medido el volumen editorial de España.

### 🔌 Estado de los canales en esta sesión (cambia entre sesiones — por eso se escribe)

| Canal | Estado | Nota |
|---|---|---|
| `gh api search/repositories` | ✅ | estrellas, SPDX, `pushed_at`, `created_at`, `forks`, `archived` en una llamada |
| `git ls-remote` | ✅ | existencia real; 0 refs = no existe |
| `curl` a `raw.githubusercontent.com` | ✅ | licencia byte a byte (200/404 discrimina) |
| `curl -sI` a `github.com` | 🔴 **403 para todo** | el control prescrito por el brief **sigue siendo ciego aquí**: no distingue vivo de inexistente |
| **`WebFetch` a fuentes legales primarias** | 🔴 **ENOTFOUND** | **nuevo este pase.** `boe.es` y `edomex.quadratin.com.mx` no resuelven: fuera de los dominios permitidos de la sesión |

> ⚠️ **Consecuencia que afecta a todas las filas regulatorias de este pase:** las normas citadas
> (CGPJ Instrucción 2/2026, Edomex `PTSJ/028/2026`, *Schulte v. LinkedIn*) **están verificadas por UN
> solo canal — el índice de búsqueda — y NO contra el texto oficial.** Se publican marcadas. Por la
> regla de dos canales de esta KB, eso es **señal, no hecho establecido**.

---

## 🆕 PASE 10 (2026-11-25) — la capa de **fuentes legislativas oficiales**: la plaza por jurisdicción, completada en cuatro regiones

Los pases 6 y 7 establecieron que «el MCP de fuentes oficiales es el patrón dominante del sector»
(`intel/trends.md` §13) y lo midieron sobre **jurisprudencia** (tribunales, sentencias). Este pase
aplica el mismo patrón a la **otra** fuente oficial —**la legislación**— y encuentra que la plaza
está ocupada en las cuatro regiones, con permisivo en todas menos una.

| Agente | Licencia (leída) | Región | Fuente oficial que resuelve | ★ | Último commit |
|---|---|---|---|---|---|
| [alvarosdev/lex-chile-mcp](https://github.com/alvarosdev/lex-chile-mcp) | **MIT (1.069 B)** | **LATAM** · Chile | Ley chilena por MCP | 2 | 2026-11-14 |
| [ejaircastillo/InfoLeg-MCP](https://github.com/ejaircastillo/InfoLeg-MCP) | **MIT (1.036 B)** | **LATAM** · Argentina | **InfoLeg** (normativa nacional) | 0 | 2026-05-20 |
| [CodeandoGuadalajara/dof-rag](https://github.com/CodeandoGuadalajara/dof-rag) | **MIT (1.077 B)** | **LATAM** · México | **Diario Oficial de la Federación** (RAG) | 25 | 2026-11-02 |
| [diegoparras/notarum](https://github.com/diegoparras/notarum) | **MIT (1.069 B)** | **LATAM** · Argentina | **Boletín Oficial** | 2 | 2026-11-20 |
| [LibreCodeCoop/dou-collector](https://github.com/LibreCodeCoop/dou-collector) | **MIT (1.071 B)** | **LATAM** · Brasil | **Diário Oficial da União**. ⚠️ dormante 2024-11-13 | 11 | 2024-11-13 |
| [cyanheads/eur-lex-mcp-server](https://github.com/cyanheads/eur-lex-mcp-server) | Apache-2.0 (11.317 B) | **EMEA** · UE | EUR-Lex + TJUE + grafo **CELLAR**, sin API key | 13 | 2026-11-18 |
| [elconcept/mcp-eu-sparql](https://github.com/elconcept/mcp-eu-sparql) | **MIT (1.082 B)** | **EMEA** · UE | SPARQL de la Oficina de Publicaciones; **CELEX + ECLI en cada cita** | n/d | n/d |
| [cchew/lex-au](https://github.com/cchew/lex-au) | **MIT (1.067 B)** | **APAC** · Australia | Legislación federal australiana | 6 | 2026-11-22 |
| [openstates/openstates-scrapers](https://github.com/openstates/openstates-scrapers) | GPL-3.0 (35.147 B) | **North America** · EE. UU. | **50 estados + DC + PR**, normalizados. 522 forks | 929 | 2026-11-25 |

### 🟢 El hueco LATAM de esta categoría estaba **cerrado**, y la razón corrige la conclusión del pase 8

El pase 8 cerró su investigación del plano de ingresos con un hueco LATAM declarado explícitamente:
*«CERO activos con anclaje en LATAM»* tras consultar `LEDES`, `UTBMS`, `trust accounting IOLTA` y
`legal timekeeping`. Y razonó bien **por qué**: LEDES y UTBMS son estándares **de origen
estadounidense**, y en LATAM el equivalente funcional es la factura electrónica fiscal de cada país.

Ese razonamiento es correcto **y se queda corto**, porque implica algo que el pase 8 no sacó: si el
hueco venía del origen del estándar, entonces **cualquier categoría anclada en un estándar
estadounidense va a medir hueco en LATAM, y la medición no dice nada sobre la región.** Repetida la
consulta con la fuente oficial **de cada país** —`diario oficial`, `InfoLeg`, `LeyChile`,
`DOF`, `LexML`, `boletín oficial`— aparecen **ocho activos LATAM, siete de ellos MIT**.

| Consulta | `total_count` | Activos útiles |
|---|---|---|
| `legislacion como codigo` | **0** | — |
| `rules as code latam` | **0** | — |
| `openfisca brasil` / `mexico` / `colombia` / `chile` | **0** cada una | — |
| `diario oficial federacion dof` | 21 | `dof-rag` (**MIT, 25★**), `dof-chat` (AGPL) |
| `leychile` | 13 | `lex-chile-mcp` (**MIT**), `leychile` (**MIT**, ⚠️ archivado) |
| `infoleg argentina` | 8 | `InfoLeg-MCP` (**MIT**), `argentina-data-mcp` (NOASSERTION) |
| `lexml` | 79 | `lexml-parser-projeto-lei` (GPL-2.0, **oficial del Senado**), `lexml-eta`, `editor-articulacao` (LGPL) |
| `diario oficial scraper` | 19 | `dou-collector` (**MIT**) |
| `boletin oficial argentina api` | 1 | `notarum` (**MIT**) |

> **`G-L22` — UN HUECO REGIONAL MEDIDO SOBRE UN ESTÁNDAR EXTRANJERO NO ES UN HUECO REGIONAL: ES LA
> HUELLA DEL ESTÁNDAR.** Las cuatro consultas con vocabulario importado (`rules as code`,
> `openfisca {país}`, `legislacion como codigo`) devuelven **0**. Las seis con el nombre propio de
> la fuente oficial devuelven **141 repos y 8 activos**. El `0` no medía LATAM: medía si alguien en
> LATAM había adoptado una palabra de fuera. **Antes de declarar un hueco regional, hay que
> consultar con el nombre que la cosa tiene EN esa región** — el `urn:lex` brasileño, el `DOF`
> mexicano, el `Boletín Oficial` argentino. Aplicable a las doce industrias y **explica
> retroactivamente** los huecos LATAM de los pases 6 y 8.

### ⚠️ Y la fila que **no** se escribe como permisiva, aunque el buscador lo afirme

[`hendrillara/akoma`](https://github.com/hendrillara/akoma) —legislación federal brasileña por
artículo, para agentes, creada hace 5 semanas— fue descrita por el índice de búsqueda con la frase
**«its code is MIT-licensed»**. Su `LICENSE` son **6.732 B** titulados **«Akoma Noncommercial and
Commercial Licence 1.0»**: licencia bespoke con frontera comercial, `NOASSERTION` en la API. **No
entra en la tabla de agentes** y se registra aquí como descarte documentado. Detalle en
`agents/trending.md` (`G-L20`).

## 🆕 PASE 11 (2026-11-25) — el plano **acústico**: de dónde sale la transcripción que los pases 9 y 10 daban por hecha

Censo de entrada sobre los ocho ficheros, **antes** de consultar nada: `whisper` **0**, `diariz` **0**,
`speech` **0**, `estenotip` **0**, `taquigra` **0**, `audiencia` **0**, `oralidad` **0**,
`ASR` **2**, `audio` **3**, `voz` **1**. Diez sondas, cero señal en 8.235 líneas.

El pase 9 inventarió el **plano de la prueba** y cerró la capa de deposición con `DepoIndex`,
`deposition-contradiction-analysis` y `depo-summarizer`. Los tres **parten de una transcripción que
ya existe**. Ninguno dice de dónde sale, y en 2026 es exactamente donde está el cuello de botella:
el récord verbatim cuesta días y lo produce una profesión que se está vaciando. **Esta KB sabía
explotar la transcripción y no sabía producirla.**

> **Frontera limpia con el pase 9.** Pase 9 = *qué se hace con el transcript* (texto dentro, análisis
> fuera). Pase 11 = *audio dentro, transcript fuera*. No hay solape: cero de los 28 activos de este
> pase aparecía en la KB.

### Agentes y servidores de transcripción (licencia leída + `ls-remote` + `search/repositories`, 2026-11-25)

| Agente | Licencia (leída) | Región | Por qué entra | ★ | Último commit |
|---|---|---|---|---|---|
| [QuentinFuxa/WhisperLiveKit](https://github.com/QuentinFuxa/WhisperLiveKit) | Apache-2.0 | Global | Transcripción **en vivo** con diarización, servidor local. El perfil exacto de una sala de audiencias: streaming, no lote | **11.294** | 2026-11-23 |
| [MahmoudAshraf97/whisper-diarization](https://github.com/MahmoudAshraf97/whisper-diarization) | BSD-2-Clause | Global | Pipeline ASR + **quién habla** ya ensamblado. En una audiencia multiparte la atribución de locutor *es* el dato jurídico | **5.676** | 2026-08-15 |
| [collabora/WhisperLive](https://github.com/collabora/WhisperLive) | MIT | Global | Cliente/servidor de transcripción casi en tiempo real. Respaldo institucional (Collabora), no proyecto de una persona | **4.362** | 2026-11-24 |
| [speaches-ai/speaches](https://github.com/speaches-ai/speaches) | MIT | Global | Servidor con **API compatible OpenAI** para STT y TTS. Sustituye el endpoint de un proveedor sin tocar el cliente: la pieza de migración a on-premise | **3.782** | 2026-11-25 |
| [ahmetoner/whisper-asr-webservice](https://github.com/ahmetoner/whisper-asr-webservice) | MIT | Global | Servicio ASR en Docker, el despliegue más repetido de la categoría (582 forks) | **3.371** | 2026-11-24 |
| [innovatorved/whisper.api](https://github.com/innovatorved/whisper.api) | MIT | Global | API autoalojada sobre `whisper.cpp` con endpoints compatibles OpenAI **y Deepgram**: reemplazo directo de dos nubes distintas | 914 | 2026-11-20 |
| [BUTSpeechFIT/DiariZen](https://github.com/BUTSpeechFIT/DiariZen) | **MIT (leída)** | **EMEA** (Chequia, BUT Brno) | Diarización de grupo académico europeo. Alternativa a `pyannote` **sin** la dependencia de pesos con registro previo | 573 | 2026-08-04 |
| [hwdsl2/scribecrate](https://github.com/hwdsl2/scribecrate) | **NOASSERTION** → MIT íntegro (**2.304 B**) | Global | Servidor `faster-whisper` **offline por diseño**: modelos en caché, diarización, salida JSON/SRT/VTT, Docker CPU o CUDA. ⚠️ **RENOMBRADO desde `hwdsl2/docker-whisper`** | 125 | 2026-11-18 |
| [gitchrisqueen/hearing-copilot](https://github.com/gitchrisqueen/hearing-copilot) | **MIT (1.074 B)** | Global | **El único activo jurídico-específico permisivo de todo el plano.** Copiloto de sala para litigante **autorrepresentado**: transcripción en vivo, etiquetado de locutor y cotejo contra un catálogo de réplicas preparadas. ⚠️ 0★, creado hace días. Núcleo compartido en [copilot-core](https://github.com/gitchrisqueen/copilot-core) (MIT, 0★) | **0** | 2026-11-23 |

**Nueve filas, nueve reales.** No se rellena: lo que la categoría jurídica tiene medido es una fila
con 0★, y esa escasez *es* el hallazgo (ver `T30` más abajo).

### ⛔ La trampa de licencia del pase, y es **geográfica**

[moonshine-ai/moonshine](https://github.com/moonshine-ai/moonshine) — 11.598★, `NOASSERTION`,
renombrado desde `usefulsensors/moonshine`. Su `LICENSE` son **14.180 B** y empieza por un
reparto, no por una concesión. Leído byte a byte:

- El **código** es MIT. Los modelos **streaming** y **todos los de inglés** son MIT.
- Los modelos heredados **no-streaming** de los demás idiomas quedan bajo *Moonshine Community
  License*, y la lista es exhaustiva: **árabe, japonés, coreano, mandarín, español (Base),
  ucraniano y vietnamita**.
- Esa licencia **limita el uso comercial por facturación**: permite uso comercial sólo por debajo de
  **USD 1.000.000 de ingresos anuales** (o equivalente en moneda local).

> 🔴 **Para Globant esto es un «no» directo, y cae sólo fuera de Norteamérica.** El único idioma que
> un despliegue judicial en LATAM o España necesita —**español**— está en la lista restringida; el
> inglés no. **En este plano la exclusión de licencia no es por componente: es por idioma, y por
> tanto por región.** Un equipo que leyera «11.598★, MIT» y lo metiera en una propuesta en México,
> Chile o Madrid estaría enviando un modelo no licenciable para uso comercial.
>
> **Mitigación medida, sin coste:** `openai/whisper` (MIT), `SYSTRAN/faster-whisper` (MIT),
> `k2-fsa/sherpa-onnx` (Apache-2.0) y `alphacep/vosk-api` (Apache-2.0) cubren español sin
> restricción de ingresos. Ver `repos/foundations.md`.

### `T30` — la matriz `T28` se confirma por **cuarta** industria, y aquí con el contraste más brutal

`T28` (pase 8): *se pueden tener dos de tres propiedades, nunca las tres.* Medido hoy en este plano:

- **permisivo + maduro ⇒ GENÉRICO**: `whisper` 113.472★, `whisper.cpp` 55.504★,
  `faster-whisper` 27.003★, `whisperX` 25.661★, `pyannote-audio` 10.841★. **Ninguno sabe qué es una
  audiencia, una deposición ni una línea de transcript.**
- **permisivo + específico ⇒ 0★ y días de vida**: `hearing-copilot` (MIT, 0★, commit de hace 2
  días), `DepoIndex` (MIT, 0★, del pase 9).
- Y el censo del ecosistema, con `total_count` de `search/repositories`:
  `court transcript page line` = **0** · `hearing transcription judicial` = **0** ·
  `legal transcript diarization` = **1** (sin licencia) · `deposition transcript parser` = **1** ·
  `courtroom transcription` = **7** (de los 7, **uno** permisivo y vivo).

La capa con **113.000 estrellas de infraestructura** tiene **cero estrellas de producto jurídico**.

## 🆕 PASE 12 (2026-11-25) — el plano de la **propiedad industrial**: el sexto plano que aparece al cambiar de vocabulario

Censo de entrada sobre los ocho ficheros, hecho **antes** de consultar nada. Se cuenta con límite de
palabra porque sin él el censo miente: `EPO` devuelve **527** aciertos que son todos la palabra
«repo», y `visa` devuelve **30** que son todos «revisa».

| Término consultado | Ocurrencias previas en la KB |
|---|---|
| `patente` · `trademark` · `marca registrada` | 0 · 0 · 0 |
| `WIPO` · `OMPI` · `EUIPO` · `Espacenet` · `INPADOC` | 0 · 0 · 0 · 0 · 0 |
| `ST.96` · `PCT` · `prior art` · `estado de la técnica` | 0 · 0 · 0 · 0 |
| `annuity` · `renewal` · `infringement` · `invention` | 0 · 0 · 0 · 0 |
| `intellectual property` · `propiedad intelectual` | 0 · 1 |
| `USPTO` · `patent` (con límite de palabra) | 2 · 2 — **la misma fila** |

Veintiuna consultas y **una sola fila previa** en 8.974 líneas: `Tam1379/uspto_fpd_mcp`, con la
descripción cortada a mitad de palabra («USPTO Final Pe»). El plano donde vive el activo más caro de
la cartera del cliente corporativo —patentes y marcas— estaba vacío. **34 activos nuevos verificados
byte a byte, 0 solapaban con la KB.**

### Agentes y clientes del plano — licencia leída byte a byte + `ls-remote` + `search/repositories`

| Agente | Licencia (leída) | Región | Qué aporta | ★ | Último commit |
|---|---|---|---|---|---|
| [RobThePCGuy/Claude-Patent-Creator](https://github.com/RobThePCGuy/Claude-Patent-Creator) | MIT (1.069 B) | Global | Redacción asistida de solicitud completa. El más estrellado del plano | 216 | 2026-11-20 |
| [ip-tools/python-epo-ops-client](https://github.com/ip-tools/python-epo-ops-client) | Apache-2.0 (10.173 B) | **EMEA** | Cliente Python de **EPO OPS**. 12 años vivo, commit de hace 4 días | 197 | 2026-11-21 |
| [pqaidevteam/pqai](https://github.com/pqaidevteam/pqai) | MIT (1.117 B) | Global | Servidor de búsqueda de **estado de la técnica** por descripción en lenguaje natural | 140 | 2026-10-21 |
| [PisenAILab/china-patent-figure-skill](https://github.com/PisenAILab/china-patent-figure-skill) | MIT (1.087 B) | **APAC** (China) | **Dibujos de patente** conformes a CNIPA. Creado hace 4 semanas | 100 | 2026-10-30 |
| [lsj4232/KR_PATENT_SKILL](https://github.com/lsj4232/KR_PATENT_SKILL) | MIT (1.085 B) | **APAC** (Corea) | Redacción de patente coreana como *skill* de agente | 67 | 2026-11-20 |
| [handsomeZR-netizen/cn-patent-drafter](https://github.com/handsomeZR-netizen/cn-patent-drafter) | MIT (1.075 B) | **APAC** (China) | Redactor de invención para CNIPA | 65 | 2026-05-06 |
| [chrisryugj/korean-patent-mcp](https://github.com/chrisryugj/korean-patent-mcp) | MIT (1.067 B) | **APAC** (Corea) | MCP sobre **KIPRIS**, el registro coreano | 64 | 2026-11-17 |
| [smcronin/uspto-cli](https://github.com/smcronin/uspto-cli) | MIT (1.068 B) | **North America** | CLI *agent-ready* del **USPTO Open Data Portal** | 43 | 2026-11-19 |
| [yorkeccak/patents](https://github.com/yorkeccak/patents) | MIT (1.062 B) | Global | Búsqueda de patentes para agentes | 29 | 2026-11-08 |
| [navisbio/OPS-patent-search-mcp](https://github.com/navisbio/OPS-patent-search-mcp) | MIT (1.066 B) | **EMEA** | MCP de Espacenet/OPS — la alternativa a raspar la web | 23 | 2026-11-05 |
| [patent-dev/uspto-odp](https://github.com/patent-dev/uspto-odp) | MIT (1.102 B) | **North America** | Cliente Go completo de USPTO ODP. **Commit de hoy** | 18 | 2026-11-25 |
| [volfpeter/uspto-patent-citation-graph](https://github.com/volfpeter/uspto-patent-citation-graph) | MIT (1.067 B) | **North America** | Grafo de citas de patentes US | 16 | 2025-05-05 |
| [patent-dev/epo-ops](https://github.com/patent-dev/epo-ops) | MIT (1.102 B) | **EMEA** | Cliente Go de EPO OPS. **Commit de hoy** | 10 | 2026-11-25 |
| [smcronin/epo-cli](https://github.com/smcronin/epo-cli) | MIT (1.068 B) | **EMEA** | CLI Go de EPO OPS | 8 | 2026-11-13 |
| [nuri428/langchain_kipris_tools](https://github.com/nuri428/langchain_kipris_tools) | Apache-2.0 (11.357 B) | **APAC** (Corea) | Herramientas LangChain sobre KIPRIS. ⚠️ Sin commits desde 2025-02-04 | 8 | 2025-02-04 |
| [john-walkoe/uspto_enriched_citation_mcp](https://github.com/john-walkoe/uspto_enriched_citation_mcp) | MIT (1.086 B) | **North America** | MCP del dataset de citas enriquecidas del USPTO | 7 | 2026-11-12 |
| [DunlapCoddingPC/pyUSPTO](https://github.com/DunlapCoddingPC/pyUSPTO) | MIT (1.075 B) | **North America** | Cliente Python de USPTO **publicado por un despacho de patentes** | 6 | 2026-11-23 |
| [patent-dev/dpma-connect-plus](https://github.com/patent-dev/dpma-connect-plus) | MIT (1.103 B) | **EMEA** (Alemania) | Cliente Go de **DPMA Connect Plus**. Única vía permisiva al registro alemán. **Commit de hoy** | 2 | 2026-11-25 |
| [anseljh/euipo-tm-client](https://github.com/anseljh/euipo-tm-client) | MIT (1.074 B) | **EMEA** | Cliente de **marcas EUIPO**. El único activo de marca permisivo y vivo que encontró este pase | 1 | 2026-09-18 |
| [kitepon/IP-MCP](https://github.com/kitepon/IP-MCP) | MIT (1.068 B) | **APAC** (Japón) | MCP de PI con alcance JPO. Único resultado de `JPO patent japan api` (total 1) | 0 | 2026-11-06 |
| [ChloePark85/kipris-cli](https://github.com/ChloePark85/kipris-cli) | **MIT-0** (905 B) | **APAC** (Corea) | CLI de KIPRIS. **MIT No Attribution**: el grant más permisivo de toda la KB | 0 | 2026-05-04 |
| [milaniseb12-png/inpi-marcas-mcp-server](https://github.com/milaniseb12-png/inpi-marcas-mcp-server) | MIT (1.080 B) | **LATAM** (Brasil) | MCP de **marcas del INPI brasileño** | 0 | 2026-09-11 |
| [mcp-dir/inpi_patentes-mcp](https://github.com/mcp-dir/inpi_patentes-mcp) | MIT (1.071 B) | **LATAM** (Brasil) | MCP de **patentes del INPI** | 0 | 2026-08-30 |
| [CarlsRemy/onapi-utils](https://github.com/CarlsRemy/onapi-utils) | MIT (1.078 B) | **LATAM** (R. Dominicana) | Utilidades para **ONAPI**. El único activo del Caribe de este plano | 0 | 2025-10-29 |
| [veered-org/pendant-patent-docketing](https://github.com/veered-org/pendant-patent-docketing) | MIT (1.063 B) | Global | **Docketing** permisivo. 6 semanas de vida, 0★ — la pata «permisivo+específico» de `T28` | 0 | 2026-10-15 |
| [angela-125/ST26_sequence-xml-generator](https://github.com/angela-125/ST26_sequence-xml-generator) | MIT (1.067 B) | Global | **La única implementación permisiva de WIPO ST.26 que existe.** Ver `T-P12-2` | 0 | 2026-05-26 |

### 🔴 `T-P12-4` — las cuatro regiones se separan por **tipo de artefacto**, no por volumen

Primera vez que esta KB puede caracterizar las cuatro regiones por *qué construyen* en lugar de por
cuánto. Es el hallazgo comercialmente más directo del pase:

- **North America** construye **clientes de datos y datasets oficiales**: USPTO ODP, PatentsView,
  grafos de citas. Financiación pública detrás, licencias permisivas, y **ningún producto de bufete**.
- **EMEA** construye **clientes de API de oficina**: EPO OPS (dos implementaciones independientes),
  EPO Bulk Data, DPMA, EUIPO. Es la región con más oficinas distintas que integrar y se nota.
- **APAC** construye **redacción**: `KR_PATENT_SKILL` (67★), `cn-patent-drafter` (65★),
  `china-patent-figure-skill` (100★) — los tres MIT, los tres creados en los últimos 7 meses, y con
  **de 10 a 100 veces las estrellas** de cualquier intento occidental de docketing. Mientras
  Occidente discute si se puede usar AI para redactar, APAC publicó las plantillas.
- **LATAM** construye **raspadores**: de 11 resultados de `patente INPI`, **10 no tienen licencia** y
  son TCCs, monitores de leads o prototipos de 0★. Lo permisivo son 3 MCP de 0★ (dos de Brasil, uno
  de República Dominicana) y ninguno tiene fork.

La lectura para un engagement: **la capa de redacción ya está resuelta y es MIT; la capa de
cartera —plazos, renovaciones, riesgo— no lo está en ninguna región.**

### 🪦 Mortalidad de este plano (`T74` cobrada dos veces más)

| Repo | ★ | Estado medido | Por qué importa |
|---|---|---|---|
| [parkerhancock/patent_client](https://github.com/parkerhancock/patent_client) | 128 | **`archived`**, último push 2026-04-24 | Era el 2.º más estrellado de `EPO OPS patent`. Entraba por estrellas; lo frenó el campo `archived` |
| [PatentsView/PatentsView-APIWrapper](https://github.com/PatentsView/PatentsView-APIWrapper) | 31 | **`archived`**, 2025-05-22 | Wrapper oficial archivado; la API sí sigue viva |
| [ip-tools/uspto-opendata-python](https://github.com/ip-tools/uspto-opendata-python) | 114 | Vivo pero **sin commits desde 2022-08-02** | 4,3 años. Ficha excelente, dependencia inviable: se forkea |
| Flota PQAI (`pqai-db`, `-index`, `-encoder`, `-classifier`, `-reranker`, `-gateway`, `-snippet`) | 6–13 c/u | MIT, **todos 2022–2023** | El núcleo `pqai` sí tiene commit de 2026-10-21; los 7 microservicios no. Se forkea el conjunto |

---

## 🆕 PASE 13 (2026-11-25) — el plano de la **admisión del cliente**: el séptimo plano que aparece al cambiar de vocabulario

Censo previo sobre los ocho ficheros, con límite de palabra (`grep -rE '\b…\b'`):
`AML` **0** · `KYC` **0** · `sanctions screening` **0** · `screening` **0** · `onboarding` **0** ·
`FATF` **0** · `FinCEN` **0** · `GAFILAT` **0** · `PEP` **0** · `UBO` **1** · `conflicts` **3**.
De los 20 activos nuevos de este pase, **0 estaban ya en la KB** (comprobado slug a slug: las tres
coincidencias de `yente` eran la subcadena de «contri**buyente**» y una línea de método).

Séptimo plano consecutivo que aparece completo al cambiar de vocabulario
(factura → prueba → norma → acústico → propiedad industrial → **admisión**). Y este cierra
explícitamente el paréntesis de salvedad del pase 6 que el pase 8 señaló sin resolver:
*«sin comprobación de conflictos»*. **Era una consulta pendiente, no una nota al pie.**

### Agentes del plano — licencia leída byte a byte, `★`/`pushed_at` medidos 2026-11-25

| Agente | Licencia (leída) | Región | Qué aporta | ★ |
|---|---|---|---|---|
| [StephenAbbott/opencheck](https://github.com/StephenAbbott/opencheck) | MIT (1.262 B) | Global | Debida diligencia desde un LEI: deriva identificadores cruzados y abre en abanico **74 fuentes corporativas** nacionales e internacionales; todo sale en BODS v0.4. `pushed_at` **de hoy** | 26 |
| [StephenAbbott/beneficial-ownership-data](https://github.com/StephenAbbott/beneficial-ownership-data) | MIT (1.076 B) | Global | **Claude Skill** de titularidad real: quién puede ver el registro en **75 jurisdicciones** (corte del 23-nov-2026), AMLR/AMLD6, AMLA CDD RTS, FATF R24/R25, reglas del 50% de OFAC/UE/RU/Canadá | 3 |
| [olgasafonova/gleif-mcp-server](https://github.com/olgasafonova/gleif-mcp-server) | MIT (1.070 B) | Global | **12 herramientas MCP** sobre GLEIF: alta de LEI, cruce BIC/SWIFT e ISIN, cadenas de propiedad y validación por lotes (2,8 M entidades, 200+ jurisdicciones) | 8 |
| [Cassxbt/convex-conflict](https://github.com/Cassxbt/convex-conflict) | MIT (1.064 B) | EMEA | Cribado de conflictos en la admisión: resuelve cada parte **al número de registro**, no al nombre, y responde CLEAR / CONFLICT / NEEDS_REVIEW con recibo para el socio | 0 |
| [satoshkin-dev/satoshkin-aml-mcp](https://github.com/satoshkin-dev/satoshkin-aml-mcp) | MIT | Global | MCP de cribado AML/KYT de carteras cripto; **sin clave corre en modo simulado etiquetado**, nunca confundible con un veredicto real | 0 |
| [AnChainAI/aml-mcp](https://github.com/AnChainAI/aml-mcp) | **AGPL-3.0** | Global | MCP de sanciones + riesgo blockchain. **Copyleft fuerte y exige cuenta de API de pago**: se cita para descartarlo con la medición, no para construir encima | 3 |

**Cinco permisivos de seis.** Es la primera vez en trece pases que un plano nuevo rinde cinco
activos MIT con utilidad directa: la causa es que este plano **no es jurídico por origen** sino de
cumplimiento financiero, donde sí hay público que estrella y financiación pública detrás.

### 🥇 `opencheck` es el activo más fuerte que esta KB ha medido en un plano nuevo

No por las estrellas (26), sino por cuatro propiedades que no suelen coincidir:

1. **MIT y vivo**: `pushed_at` de hoy, 2026-11-25, y el README se autodescribe en «Phase 615».
2. **Cruza las cuatro regiones en el propio código**: entre los identificadores que deriva están
   **CUIT argentino, RUC peruano, CNPJ brasileño y NIT colombiano**, junto a Companies House,
   SIREN, KvK, Firmenbuchnummer, 法人番号 japonés, UEN singapurense y ACN/ABN australiano.
   **No es una herramienta anglosajona a la que haya que portar LATAM: ya la habla.**
3. **Local por construcción** — el mismo patrón `P21` que esta KB viene midiendo: en modo *stub*
   (sin claves, sin `OPENCHECK_ALLOW_LIVE`) **cada adaptador devuelve datos deterministas de
   relleno**; el modo real se activa fuente por fuente con variables de entorno.
4. **Exporta a todo lo demás del plano**: FollowTheMoney (OpenSanctions/OpenAleph), Senzing,
   Neo4j Cypher, property-graph de BigQuery, tablas de entrada de Google AML AI, y BODS-RDF en
   TriG para SPARQL. Es la pieza que **une** los dos ecosistemas de este pase.

Y lo que lo hace vendible: `docs/risk-signals.md` publica un **crosswalk regulatorio** contra las
normas de debida diligencia de **AMLA** (borrador final, septiembre 2026), y sus señales de riesgo
estructural (capas de propiedad intermedias *por encima del sujeto*, fideicomisos en la cadena,
testaferros, entidades en jurisdicciones de alto riesgo FATF/UE) **declaran expresamente que no
fijan umbral regulatorio**. Es la postura correcta y es la que un despacho puede firmar.

> ⚠️ El crosswalk a «AMLA CDD RTS, borrador final de 1-oct-2026» procede del README y de un issue
> del repo del estándar, **no de una fuente primaria de AMLA**: se publica marcado. Lo que sí está
> corroborado por fuentes independientes es que AMLA debía entregar **23 RTS/ITS y guías** a la
> Comisión antes del **10-jul-2026**.

### 🔴 El hallazgo de método del plano: **las estrellas apuntan a la librería DEPRECADA**

`opensanctions/fingerprints` tiene **149★**; `opensanctions/rigour` tiene **74★**. El doble de
señal social. Y el README de `fingerprints` dice, en su primera línea:

> «**UPDATE 2025-05:** the next generation of the `fingerprints` codebase is now included in
> `rigour`. … **This library is now UNMAINTAINED.**»

Ambas MIT, mismo autor, misma organización. Quien ordene el ecosistema por estrellas —que es lo que
hace cualquier barrido automático, incluido el que prescribe el brief— **se lleva la librería
muerta y deja la viva**. El `pushed_at` lo discrimina al instante (`fingerprints` 2025-11-24 vs
`rigour` 2026-11-23) pero **sólo si se mira**, y una librería deprecada sigue recibiendo commits de
mantenimiento menores que la hacen parecer viva.

**Regla G-L18, generalizable a las doce industrias: dentro de una misma organización, la
librería con más estrellas puede ser la que fue reemplazada.** La migración no mueve las
estrellas: el repo nuevo empieza en cero y el viejo conserva el histórico de toda su vida útil.
Comprobar siempre la **primera línea del README del repo más estrellado** antes de coronarlo.

---

## 🆕 PASE 14 (2026-11-25) — el plano del **TRIBUNAL MISMO**, y el Estado como editor de software

> Segundo pase del día (el 13 cubrió la *admisión del cliente*). Censo previo con límite de
> palabra sobre los 9 ficheros de esta KB: `arbitration` **0**, `mediation` **0**, `ODR` **0**,
> `dispute resolution` **0**, `insolvency` **0**, `bankruptcy` **0**, `probate` **0**,
> `conveyancing` **0**, `family law` **0**, `divorce` **0**, `asylum` **0**, `legal aid` **0**,
> `hmcts` **0**, `ccd` **0**. **Ocho planos a cero a la vez** — y resultó que los cubre un solo
> hallazgo: *el software con el que un Estado hace funcionar sus tribunales, publicado con
> licencia MIT.*

### Agentes nuevos verificados hoy (doble canal: API de búsqueda + LICENSE byte a byte en `raw/HEAD`)

| Agente | Licencia (leída) | Región | Rama | Qué aporta | ★ | `pushed_at` |
|---|---|---|---|---|---|---|
| [DeHor-Labs/mcp-juridico-brasil](https://github.com/DeHor-Labs/mcp-juridico-brasil) | MIT (1.071 B) | LATAM | main | Plataforma jurídica modular por MCP, módulo de **acompañamiento procesal** brasileño. El agente LATAM más estrellado que entra en esta KB. | **143** | 2026-11-16 |
| [NEU-ZHA/legal-ai-skills](https://github.com/NEU-ZHA/legal-ai-skills) | MIT (1.085 B) | APAC | main | Agent skills legales sobre **PKULaw (北大法宝)**, verificación de citas y flujos DOCX. ⚠️ **No confundir con `rohasnagpal/legal-ai-skills`**, ya en esta KB: mismo nombre, repo distinto (ver `G-L20`). | **72** | **2026-11-25** |
| [90le/worker-rights-cn](https://github.com/90le/worker-rights-cn) | Apache-2.0 (11.357 B) | APAC | main | Agente para que un trabajador en China continental **organice los hechos de su relación laboral** como material probatorio. Derecho laboral desde el lado del justiciable, no del despacho. | **106** | 2026-08-11 |
| [kleros/kleros-v2](https://github.com/kleros/kleros-v2) | MIT (1.063 B) | Global | **dev** ⚠️ | Protocolo de **arbitraje** descentralizado v2. **El único activo serio de todo el plano `arbitration`** (ver el hueco medido abajo). ⚠️ Rama por defecto `dev`, no `main`: una URL `raw` con `/main/` falla. | **83** | 2026-11-23 |
| [rvsanches/skills-datajud-djen](https://github.com/rvsanches/skills-datajud-djen) | MIT (1.072 B) | LATAM | main | Agent skills con conocimiento **de producción** sobre las APIs públicas del CNJ: **DataJud** (metadatos) y **DJEN** (diario de justicia). Convierte la capa de dato abierta brasileña en algo operable. | 34 | 2026-07-12 |
| [Nolpak14/getregdata](https://github.com/Nolpak14/getregdata) | MIT (1.064 B) | Global | master | Datos **oficiales de registro mercantil** para agentes: KYC/AML y titularidad real (UBO). Extiende el plano del pase 13 con fuente registral. | 8 | 2026-11-24 |
| [martinhavel/cz-agents-mcp](https://github.com/martinhavel/cz-agents-mcp) | MIT (1.069 B) | EMEA | main | Servidores MCP de *due diligence* checa y UE: sanciones (UE + OFAC) e **insolvencia**. Primer activo del plano `insolvency` en esta KB. | 6 | **2026-11-25** |
| [MoverlyLtd/conveyancing-toolkit](https://github.com/MoverlyLtd/conveyancing-toolkit) | MIT (1.068 B) | EMEA | master | Agent skills de **conveyancing** (compraventa inmobiliaria RU): calculadora de SDLT, explicador del *title register*. Primer activo del plano `conveyancing`. | 3 | 2026-09-12 |
| [Wolfgangrush/indian-contracts-drafting-litigation](https://github.com/Wolfgangrush/indian-contracts-drafting-litigation) | MIT (1.107 B) | APAC | main | Plugin para redacción de contratos indios, conveyancing y litigio. Pequeño, pero es jurisdicción india con licencia limpia. | 3 | 2026-07-28 |
| [AI-WorkDeck/aiworkdeck](https://github.com/AI-WorkDeck/aiworkdeck) | **AGPL-3.0** (34.524 B) ⚠️ | Global | master | Espacio de trabajo AI para documento legal: ediciones AI **como cambios rastreados** (*tracked changes*). Técnicamente lo que el pase 7 pedía. ⚠️ **AGPL: no entra en entregable cerrado de cliente.** | **191** | **2026-11-25** |
| [cristianoaredes/mcp-dadosbr](https://github.com/cristianoaredes/mcp-dadosbr) | **AGPL-3.0** (34.020 B) ⚠️ | LATAM | main | MCP de datos públicos brasileños, 29 herramientas. ⚠️ AGPL — se consume como **servicio externo**, no se incorpora. | 10 | 2026-11-23 |

**9 de 11 permisivos.** Los dos AGPL se publican con la marca ⚠️ y la lectura comercial explícita,
no se omiten: son los dos más estrellados del lote y un barrido por estrellas los encontrará.

### 🔧 `G-L19` — **LA CONSULTA MULTIPALABRA DE GITHUB ES UN `AND`, Y FABRICA HUECOS QUE NO EXISTEN**

Este es el hallazgo de método más transferible del pase, y **afecta directamente a las consultas
que prescribe el brief de esta tarea**. Medido hoy, en la misma sesión, sobre el mismo índice:

| Consulta | Resultados |
|---|---|
| `mediation negotiation agreement in:name,description stars:>10` | **0 — vacío total** |
| `arbitration dispute resolution in:name,description stars:>5` | **2**, ninguno legal |
| `mediation in:name,description` (término único) | primer resultado **★11.853** |
| `arbitration in:name,description` (término único) | `kleros/kleros-v2`, **MIT, ★83, activo** |

`in:name,description` con varias palabras exige **todas** en el mismo campo. Un plano real se
declara vacío por construcción de la consulta. **El primer barrido de este pase concluyó —y
escribió— que arbitraje y mediación no tenían activos open source. Era falso, y la causa era la
consulta, no el ecosistema.**

> **Regla:** todo plano se censa con **términos únicos** antes de declararlo vacío. Una consulta
> multipalabra vacía **no es evidencia de ausencia**; es evidencia de que la consulta era un `AND`.
> Las consultas del brief (`top open source AI agents {industry} {year} github MIT`) son
> multipalabra: valen para WebSearch, **no** para `search/repositories`.

### 🔧 `G-L20` — **EL SLUG ES LA IDENTIDAD; EL NOMBRE NO.** Dos `legal-ai-skills` distintos, los dos MIT

| Slug | ★ | `pushed_at` | Jurisdicciones | Estado en esta KB |
|---|---|---|---|---|
| [rohasnagpal/legal-ai-skills](https://github.com/rohasnagpal/legal-ai-skills) | 215 | 2026-11-12 | India, EE. UU., RU, Singapur | Ya publicado (pase anterior) |
| [NEU-ZHA/legal-ai-skills](https://github.com/NEU-ZHA/legal-ai-skills) | 72 | **2026-11-25** | China (PKULaw) | **Nuevo hoy** |

Un `grep` por nombre sobre esta KB da **positivo** para el segundo repo, que **no estaba**. Si el
cribado de duplicados de un pase se hace por nombre —y el de este pase empezó así— el activo
nuevo se descarta como «ya cubierto». **El cribado se hace por `owner/name` completo.**
`G-L18` (leer la primera línea del README) y `G-L20` resuelven dos fallos distintos: uno mira
*vitalidad*, el otro *identidad*.

### 🔧 `G-L22` — **colisión de vocabulario: `mediation` en legal está sepultada bajo un patrón de diseño .NET**

Los 8 primeros resultados de `mediation in:name,description` por estrellas: `MediatR` (★11.853),
`CTMediator` (★4.004), `Mediator` (★3.763), `Architecture` (★3.279)… **todos son el patrón
*Mediator* de Gang of Four**, cero relación con mediación jurídica. El plano parece poblado y está
vacío. Es la misma clase de fallo que `P15` ya corrige para `law` dentro de `openclaw`, pero al
revés: aquí la colisión no infla un repo, **infla un plano entero**. El `relevance-gate.sh` de
`P15` es el control correcto y se aplica tal cual.

### 🕳️ Huecos MEDIDOS de este pase (términos únicos, tras corregir `G-L19`)

| Plano | Qué se encontró realmente | Lectura |
|---|---|---|
| `arbitration` | **1 activo serio**: `kleros/kleros-v2` (MIT, ★83) — arbitraje **descentralizado**, no arbitraje comercial/CCI | Hueco **real** en arbitraje institucional |
| `ODR` (resolución en línea) | ~10 repos, **casi todos ★0 y proyectos de estudiante**; el mejor es `Jaylukmann/iSettle` (MIT, ★3, **2023-01-24** 🪦) | Hueco **real y grande** |
| `mediation` | 0 activos jurídicos (ver `G-L22`) | Hueco **real** |
| `probate` | Sólo `hmcts/probate-back-office` + satélites — **y son del Estado, no de la comunidad** | Cubierto **sólo** por la vía estatal |
| `notarization` / `apostille` | Colisión total con notarización de binarios **macOS**; lo único institucional es `UKForeignOffice/verify-apostille-service`, **sin fichero de licencia** | Hueco **real** |
| `insolvency` | 3 activos MIT reales, dos **dormidos ≥4 años** (ver `repos/foundations.md`) | Cubierto a medias |

## 🆕 PASE 15 (2026-11-28) — el plano del **registro de la propiedad**: una fila real, y por qué escribir una sola es el hallazgo

> **Terreno virgen confirmado** (`registro de la propiedad`, `catastro`, `conveyancing`,
> `escritura notarial`, `chain of title`, `title insurance` = 0 menciones en los 9 ficheros antes de
> hoy). Las bases del plano van en `repos/foundations.md`; aquí va **sólo lo agéntico**, y lo
> agéntico es **un repo**.

| Agente | Rama | Licencia (leída) | Qué hace | Región | ★ | Último commit |
|--------|------|------------------|----------|--------|---|---------------|
| [chanjong-ui/cadastral-mcp](https://github.com/chanjong-ui/cadastral-mcp) | main | **MIT (1.257 B)** | **Servidor MCP sobre datos catastrales** — expone la consulta de parcelas como herramienta para un agente. El único artefacto agéntico del plano en las cuatro regiones. | **APAC** (Corea) | 7 | 2026-09-07 |

> ⚠️ **`T84` confirmado una vez más, y en la dirección contraria a la intuición.** La API de búsqueda
> devolvió **`NOASSERTION`** para este repo. La lectura byte a byte del `LICENSE` devuelve **MIT
> (1.257 B, texto MIT completo)**. Un `NOASSERTION` **no informa en ninguna dirección**: aquí habría
> costado descartar el único agente del plano. Se resuelve leyendo, nunca asumiendo.

### 🔴 Lo que NO se escribe, y se dice en lugar de rellenar

Se encontró **una** fila real, así que se escribe **una** fila. Lo medido alrededor:

| Sondeo | Resultado real | Lectura |
|---|---|---|
| `chain of title deed` | **6 repos**, el mejor a 3★, **cinco sin licencia**, ninguno institucional | Hueco **real** |
| `escritura notarial` | **5 repos**, **todos 0★ y sin licencia** | Hueco **real** |
| `title insurance` | **80 repos**, ninguno jurídico con licencia; el primer resultado es un *dataset* de subastas de coches | Colisión de vocabulario + hueco real |
| `registro imoveis` | **81 repos**, todos sitios de inmobiliaria o trabajos de clase; **0★** | Hueco **real** (LATAM) |
| `conveyancing` | **181 repos**; el único con licencia y vivo es `MoverlyLtd/conveyancing-toolkit` (MIT, 3★) — **que esta KB ya sostiene desde el pase 14** | Ya cubierto, no es hallazgo nuevo |
| `tenure land` | **52 repos**, el mejor 3★ (BSD-3, 2017) | Hueco **real** |

> 📌 **Dos comprobaciones de novedad que evitaron publicar como nuevo algo ya sostenido.** Antes de
> escribir se hizo `grep` de cada *slug* candidato contra los 9 ficheros:
> `ThomasMoreAI/legal-skills-open` (Apache-2.0, 144★) aparece **ya en 7 ficheros** de esta KB, y
> `coastalcph/lex-glue` **ya en 2** con su exclusión correcta. Los dos salieron en las búsquedas de
> hoy como si fueran novedades. **Un hallazgo que la KB ya tiene no es un hallazgo: es ruido con
> fecha nueva.**

### 🧭 Dónde está el valor de este plano, si el tier agéntico está vacío

El trabajo diferenciado **no** es componer agentes que ya existen —no existen—: es que la capa de
**librerías permisivas** que hace falta debajo **sí** apareció completa y viva en este mismo pase
(`juriscraper` 667★, `eyecite` 305★, `reporters-db` 143★, `courts-db` 119★, **todas BSD-2-Clause**,
todas con commit en los últimos nueve días). Es el patrón inverso al de los planos agénticos
maduros de esta KB: **aquí se adopta la librería y se construye el agente**, y el agente es el
entregable. Las recetas están en `compose/patterns.md` (P20–P23).

---

## 🆕 2026-11-29 (pase 16) — El plano de la **libertad**: donde la ley dice **NO**, y la oferta abierta dice lo mismo

Capa virgen medida **antes** de buscar, sobre los 9 ficheros (12.341 líneas): `criminal` 0,
`sentencing` 0, `recidivism` 0, `bail` 0, `parole` 0, `pretrial` 0, `expungement` 0,
`predictive policing` 0, `policía predictiva` 0, `COMPAS` 0, `antecedentes penales` 0,
`public defender` 0, `defensoría` 0, `fiscalía` 0, `habeas` 0, `reconocimiento facial` 0,
`ALPR` 0, `bodycam` 0, `parole board` 0, `sentencing guidelines` 0, `STRmix` 0, `CODIS` 0 —
**39 de 40 términos en cero, y el que no (`DNA`) aparecía 1 vez.**

### 🔴 El contraste que es la noticia (y es sobre esta KB, no sobre el mercado)

Esta KB —**la KB de lo legal**— cita el AI Act **57 veces**, «alto riesgo» **44** y
«anexo III» **24**. Y mide **`artículo 5` = 0**, **`Article 5` = 0**, **`práctica prohibida` = 0**.
**Citó veinticuatro veces la lista de alto riesgo sin abrir nunca el nivel de las prohibiciones.**
Es el mismo defecto que el pase de *enterprise* encontró en su propio corpus, con una diferencia
que lo empeora: aquí el escalón prohibido **ya está en vigor** (desde el 2-feb-2025), mientras el
anexo III se fue a **2027-12-02** por el Ómnibus Digital. **Lo retrasado se citó; lo vigente, no.**

### El hallazgo central del pase, medido en dos lados

| Lado del plano | Repos hallados | Con fichero de licencia | Permisivos (MIT/Apache) | Estrellas (máx / suma) |
|----------------|----------------|-------------------------|-------------------------|------------------------|
| **Quitar / tapar el registro** (expungement, redacción racial, recordatorio de audiencia) | 12 | 10 | **9** | **56 / 229** |
| **Predecir a la persona** (pretrial risk, recidivism) | 15 | **1** | 1 (y con **0★**) | **10 / 25** |

Dos consultas para el lado predictivo (`pretrial risk`, `recidivism prediction`), 15 resultados,
**14 sin fichero de licencia** y el techo en **10 estrellas**. **En este plano la ley y la licencia
apuntan al mismo lado**, y es el opuesto al del plano de contratación de *enterprise*, donde el
agente que atacaba tenía 85.395★ y la herramienta que defendía 3. Aquí **lo que se puede construir
es también lo único que no está prohibido**.

### Agentes y servicios verificados (9 filas reales; 0 filas de ejemplo)

Doble canal: `search/repositories` (existencia, SPDX, ★, `archived`, `pushed_at`, **rama por
defecto**) + lectura byte a byte del `LICENSE` en `raw` **sobre la rama declarada**.

| Nombre | Repo | Licencia (leída) | Rama | Región de origen | Descripción | Stars | Último commit |
|--------|------|------------------|------|------------------|-------------|-------|---------------|
| Blind Charging API | [comppolicylab/blind-charging-api](https://github.com/comppolicylab/blind-charging-api) | MIT (1.081 B) | main | North America | Servicio REST que ejecuta el *pipeline* de redacción racial y registra la decisión de revisión ciega: `/api/v1/redact`, `/exposure`, `/outcome`, `/blindreview/{jur}/{case}`. OAuth2 `client_credentials`, entrega por *callback* o *polling*. Despliegue **Terraform sobre Azure Container Apps**, ejemplo en dominio **`usgov`**. **Es la implementación de referencia de una función que California exige por estatuto.** | 2 | 2026-09-28 |
| Blind Charging (librería) | [comppolicylab/blind-charging](https://github.com/comppolicylab/blind-charging) | MIT (1.064 B, **sin titular**: L1 = «Copyright 2022 Computational Policy Lab») | main | North America | La librería de redacción que hay debajo del servicio. ⚠️ **`archived: true`**: la librería está congelada mientras el servicio y `bc2` siguen vivos. Si se adopta, **se adopta el servicio, no la librería**. | 1 | 2026-06-22 |
| bc2 | [comppolicylab/bc2](https://github.com/comppolicylab/bc2) | MIT (1.096 B) | main | North America | Segunda generación del *blind charging* del mismo laboratorio, **viva** (el commit más reciente de los tres). Es el candidato real para un piloto nuevo, no la librería archivada. | 1 | 2026-10-19 |
| Court Reminders | [comppolicylab/court-reminders](https://github.com/comppolicylab/court-reminders) | MIT (1.074 B) | main | North America | Recordatorios de fecha de audiencia. La cadena causal es la más corta del plano: **no comparecer → orden de detención → cárcel**, sin que nadie prediga nada. Sucesor vivo del `courtbot` Apache de Code for BTV, **archivado en 2020**. | 2 | 2025-10-01 |
| recordexpungPDX | [codeforpdx/recordexpungPDX](https://github.com/codeforpdx/recordexpungPDX) | MIT (`LICENSE.md` 1.052 B, L1 = «Copyright 2020 Jordan Witte») | **master** | North America | Analiza un expediente penal de Oregón y determina **qué partidas son elegibles para cancelación**, regla a regla. **El repo permisivo más estrellado y más vivo del plano** (push 2026-11-09, 8 años de historia). | **56** | 2026-11-09 |
| expunge-vt | [codeforbtv/expunge-vt](https://github.com/codeforbtv/expunge-vt) | **Apache-2.0** (11.357 B) | **master** | North America | Elegibilidad de cancelación de antecedentes para Vermont. **El único Apache-2.0 vivo del plano.** 11.357 B cae dentro de la banda Apache medida por esta casa (10.758–14.103 B). | 15 | 2026-08-28 |
| clean-slate-data | [codeforboston/clean-slate-data](https://github.com/codeforboston/clean-slate-data) | MIT (1.072 B) | **master** | North America | Datos y reglas de *clean slate* para Massachusetts. Dormido desde 2023-08-18, pero **con concesión y adoptable**. | 28 | 2023-08-18 |
| Recidiviz pulse-data | [Recidiviz/pulse-data](https://github.com/Recidiviz/pulse-data) | **GPL-3.0** (35.149 B) | main | North America | Plataforma de datos de justicia penal: unifica bases de datos desconectadas de departamentos correccionales en una capa estándar. **Vivo y serio** (push 2026-11-28). ⚠️ **Copyleft fuerte: no entra en un entregable propietario.** El propio proyecto declara «open code, not open data». | 48 | 2026-11-28 |
| OpenOversight | [lucyparsons/OpenOversight](https://github.com/lucyparsons/OpenOversight) | **GPL-3.0** (35.141 B) | **`develop`** | North America | Base de datos de identificación de agentes de policía a partir de datos públicos y FOIA, para que un ciudadano pueda nombrar a quien le atendió. ⚠️ **La rama por defecto no es `main` ni `master`**: leer el LICENSE en `/main/` da 404. | **260** | 2026-11-15 |

**Lo que NO se tabula, y por qué** — `BeanHam/interpretable-machine-learning` (modelos
interpretables contra puntuaciones tipo COMPAS): `git ls-remote` dice **ALIVE** y
`search/repositories` devuelve **422**, así que el nombre **no es el canónico** y no se pudo
resolver el propietario real en este pase. **Lab Retriever** y **GPMDNA** (razón de verosimilitud
para ADN forense, descritos como open source en la literatura del NIJ): **no se localizó
repositorio ni fichero de licencia** → se nombran, no se tabulan.

## 🆕 Pase 17 (2026-11-29) — la capa agéntica de **operaciones de privacidad**: medida en seis servidores y **techo de 2 estrellas**

Cuatro consultas del plano (`privacy compliance MCP server GDPR DSAR`, `DSAR automation github`,
`consent manager open source`, `DPIA automation`) devolvieron una capa agéntica **completa en forma y
vacía en adopción**. Se tabula entera porque el número *es* el hallazgo, y porque es la segunda vez
que esta KB mide un techo así (la primera fue el plano de la libertad, pase 16).

| Agente / servidor MCP | Licencia (leída) | Región | Descripción | Stars | Último commit |
|------------------------|------------------|--------|-------------|-------|---------------|
| [KevinRabun/GDPRShiftLeftMCP](https://github.com/KevinRabun/GDPRShiftLeftMCP) | MIT | Global | Servidor MCP que lleva conocimiento RGPD al IDE (enfoque Azure). Es herramienta de *conocimiento*, no de tramitación. | **2** | 2026-02-21 |
| [CSOAI-ORG/gdpr-compliance-ai-mcp](https://github.com/CSOAI-ORG/gdpr-compliance-ai-mcp) | MIT | Global | Expone RGPD por MCP: automatización de EIPD, registro del art. 30, auditoría de decisiones automatizadas del art. 22 y flujo de solicitudes del titular. **Es el que declara la cobertura funcional más cercana a este plano.** | **1** | 2026-10-08 |
| [zavora-ai/mcp-compliance](https://github.com/zavora-ai/mcp-compliance) | **SIN FICHERO DE LICENCIA** | Global | Servidor de cumplimiento regulatorio (RGPD, SOX, HIPAA, ISO27001, PCI-DSS, SOC2, NIST; 27 herramientas) con seguimiento de SLA de 30 días para DSAR. Sin licencia, no es adoptable pese a ser el de mayor alcance declarado. | **1** | 2026-08-13 |
| [AiAgentKarl/privacy-dsar-mcp-server](https://github.com/AiAgentKarl/privacy-dsar-mcp-server) | MIT | Global | Creación de DSAR con seguimiento de plazos, chequeo de cumplimiento con puntuación y panel. Se publicita como alternativa abierta a Transcend. Publicado también en PyPI. | **0** | 2026-04-04 |
| [JimmyBoy-Git/doubleaigents-dsar-mcp](https://github.com/JimmyBoy-Git/doubleaigents-dsar-mcp) | MIT | EMEA | Plazos de DSAR, reloj de brecha y plantillas de carta para UK/EU/CH. **De solo lectura por diseño:** devuelve un enlace `mailto` y no almacena nada, así que no gestiona la solicitud. | **0** | 2026-10-18 |
| [secureprivacy/secure-privacy-mcp](https://github.com/secureprivacy/secure-privacy-mcp) | **SIN FICHERO DE LICENCIA** | Global | Integra banners de consentimiento conformes al RGPD en un sitio con una orden. Único del grupo con dueño corporativo. | **0** | 2025-12-05 |

**Lectura, y es una predicción falsable:** seis servidores, **suma total de 4 estrellas**, dos sin
fichero de licencia y el de mayor alcance declarado entre esos dos. **Ninguno es adoptable.** La
conclusión operativa es la misma que la KB ya sostiene para siete planos: **la plataforma se adopta,
el agente se construye** — con el refuerzo de que aquí ni siquiera hay plataforma abierta viva que
adoptar (ver `repos/trending.md`, pase 17), así que **se adopta el catálogo y se construye todo lo demás**.

**Lo que sí es sustrato agéntico real en este plano** ya está en esta KB y no se re-tabula:
[`data-privacy-stack/presidio`](https://github.com/data-privacy-stack/presidio) (MIT, **12.109★**,
push 2026-11-28 — slug canónico tras el renombrado documentado en el pase 3) para detectar y redactar,
y Databunker para custodiar. El agente útil de este plano no clasifica texto: **orquesta la solicitud
y acredita el plazo**, y esa pieza hay que escribirla.

---

## 🆕 Pase 18 (2026-11-30) — el plano de la **obligación fiscal**: la capa agéntica se formó sobre la API del Estado, no sobre la del proveedor

Plano nuevo, elegido por grep de control **antes** de buscar sobre las 13.693 líneas del corpus:
`Peppol` 0, `e-invoic` 0, `VAT` 0, `transfer pricing` 0, `withholding` 0, `tax compliance` 0,
`Factur-X` 0, `ZUGFeRD` 0, `UBL` 0, `SII` 0, `AFIP` 0, `DIAN` 0, `SUNAT` 0, `Peppol` 0. `CFDI` y
`NF-e` aparecían **una sola vez cada uno**, y en la misma frase de prosa de otro plano
(«factura electrónica fiscal de cada país —CFDI en México, NF-e/NFS-e en Brasil—»): la KB **sabía los
nombres y nunca había abierto el plano**, igual que el pase 16 citaba el decreto peruano como fecha
sin saber qué prohibía.

> 🔴 **Trampa de recuento cazada antes de elegir, y es la peor de las seis consecutivas de la flota:**
> `ViDA` daba **17** con `grep -iw` y **0** con búsqueda sensible a mayúsculas — los 17 son la palabra
> española **«vida»**. ViDA (*VAT in the Digital Age*) es el instrumento fiscal europeo central de este
> plano; el recuento ingenuo habría declarado **ya cubierto** precisamente lo único que faltaba.
> `SAT` igual (0 con límites de palabra). **Primera trampa de la flota en la que la colisión es con una
> palabra del idioma en que está escrita la KB**: hay que comprobar el plegado de caso contra el
> español, no solo contra el inglés.

### El hallazgo que reencuadra la capa agéntica de siete planos anteriores

Esta KB sostiene desde el pase 3 «la plataforma se adopta, el agente se construye», y la flota
registró en automoción que **una superficie agéntica se forma donde ya hay horas facturables** (es
decir, pegada a la herramienta de pago del cliente: MCP de MATLAB, de ANSYS, de CATIA). **En este
plano ocurre lo contrario y es medible:** la capa agéntica existe, está viva, es permisiva, y **se
formó sobre el endpoint del ESTADO**. Ninguno de los servidores MCP de abajo se conecta a Avalara,
Vertex, Sovos ni ONESOURCE: hablan con **ELSTER** (portal fiscal alemán), con **e-Gov y las
circulares 通達 de la NTA** japonesa, con **SEFAZ/CNPJ/SPED**, con el **IRP** indio o implementan el
estatuto coreano directamente.

| Agente / servidor | Repo | Licencia (bytes leídos) | Región · jurisdicción | Qué hace | ★ | Último push |
|---|---|---|---|---|---|---|
| MCP Fiscal Brasil | [DeHor-Labs/mcp-fiscal-brasil](https://github.com/DeHor-Labs/mcp-fiscal-brasil) | MIT (1.070 B / `5d26779c5835`) | **LATAM** · Brasil | **El mejor artefacto agéntico del plano.** Servidor MCP fiscal brasileño: CNPJ, NF-e, NFS-e, CT-e, SPED, eSocial, Simples Nacional **y «Reforma 2026»** — es decir, nombra explícitamente la reforma cuyo esquema cambió este año. | 444 | 2026-11-15 |
| OpenAccountants | [openaccountants/openaccountants](https://github.com/openaccountants/openaccountants) | **AGPL-3.0 (34.523 B / `0d96a4ff68ad`)** ⚠️ copyleft de red | Global | «Open tax skills for AI»: 2.000+ *skills* para 190+ países y estados, **cada cifra citada a su fuente**. El mayor alcance declarado del plano y **la licencia que impide empaquetarlo en un servicio propietario**. | 520 | 2026-11-29 |
| Korean Tax Calc MCP | [UpstageAI/korean-tax-calc-mcp](https://github.com/UpstageAI/korean-tax-calc-mcp) | MIT (1.064 B / `7f088face15a`) | **APAC** · Corea | Cálculo de impuesto de sociedades, renta, IVA y **retención a no residentes**. Publicado por Upstage, laboratorio coreano de IA — no por un despacho ni un proveedor fiscal. | 102 | 2026-11-27 |
| Tax Law MCP | [kentaroajisaka/tax-law-mcp](https://github.com/kentaroajisaka/tax-law-mcp) | MIT (1.093 B / `c3fe78a313a9`) | **APAC** · Japón | MCP sobre **derecho tributario japonés**: API e-Gov y **circulares administrativas 通達 de la NTA**. Nota de capa: expone *la norma*, no el cálculo — es recuperación jurídica, no determinación. | 98 | 2026-11-25 |
| Norman MCP | [norman-finance/norman-mcp-server](https://github.com/norman-finance/norman-mcp-server) | MIT (1.071 B / `626152334827`) | **EMEA** · Alemania | Facturación, contabilidad completa, cierre de ejercicio e impuestos para autónomos y pymes. Respaldado por empresa (Norman Finance). | 66 | 2026-11-29 |
| ELSTER MCP | [lukasschwarz/elster-mcp-server](https://github.com/lukasschwarz/elster-mcp-server) | MIT (1.087 B / `2402c660bda7`) | **EMEA** · Alemania | **Presenta la UStVA (declaración-liquidación de IVA) contra ELSTER**, el portal fiscal alemán, y prepara EÜR/ESt. El caso más claro de «el agente se formó sobre la API del Estado». | 40 | 2026-07-13 |
| Dichiarino MCP | [gsaccardi/dichiarino-mcp](https://github.com/gsaccardi/dichiarino-mcp) | ⚠️ **Apache-2.0 por referencia** (9.984 B / `1b29dc489bb7`); API: `NOASSERTION` | **EMEA** · Italia | Asistente para cumplimentar la declaración de la renta italiana. Ver T39: el fichero abre con un bloque de copyright y remite a una URL. | 25 | 2026-09-01 |
| jdg-ksiegowy | [dithiothreitol/jdg-ksiegowy](https://github.com/dithiothreitol/jdg-ksiegowy) | MIT | **EMEA** · Polonia | Asistente contable para autónomos polacos: facturas, **KSeF 2.0**, JPK_V7M/EWP, ZUS, *ryczałt*. Creado contra el mandato polaco que entra este año. | 15 | 2026-11-23 |
| MCP e-Invoicing AE | [cmendezs/mcp-einvoicing-ae](https://github.com/cmendezs/mcp-einvoicing-ae) | Apache-2.0 (11.338 B / `61830d422a1d`) | **EMEA** · EAU | MCP para la factura electrónica de Emiratos (**PINT AE / Peppol**). Mismo autor que el de Singapur: ver abajo. | 3 | 2026-11-22 |
| MCP InvoiceNow SG | [cmendezs/mcp-invoicenow-sg](https://github.com/cmendezs/mcp-invoicenow-sg) | Apache-2.0 | **APAC** · Singapur | MCP para **InvoiceNow / PINT SG**. 0★. | 0 | 2026-11-22 |
| ZATCA MCP | [DoubleH10/zatca-mcp](https://github.com/DoubleH10/zatca-mcp) | ⚠️ **licencia por hipervínculo**, 738 B / `2f70333a2bcf` (ver **T39**); API: `NOASSERTION` | **EMEA** · Arabia Saudí | Genera facturas conformes a ZATCA Fase 2 para agentes. | 5 | 2026-03-03 |
| GST e-Invoice MCP | [411sst/gst-einvoice-mcp](https://github.com/411sst/gst-einvoice-mcp) | MIT (1.076 B / `a7a1dafb1fe2`) | **APAC** · India | Convierte facturas GST indias en **JSON INV-01** del Gobierno «y te dice exactamente qué no pudo resolver». **0★**, y es lo más completo que existe en abierto para el mandato de mayor población del mundo. | 0 | 2026-09-16 |
| Median Compliance Skill | [median-labs/median-compliance-skill](https://github.com/median-labs/median-compliance-skill) | MIT | **North America** · EEUU | *Skill* + MCP que deduce qué debe presentar realmente una sociedad estadounidense y localiza la evidencia. 4★ — y es de los pocos artefactos NA del plano (ver T35). | 4 | 2026-09-30 |

**Trece filas, trece repos reales, trece URLs re-resueltas por `ls-remote` después de escribirlas.**
Diez de las trece están en **MIT o Apache-2.0**; las dos excepciones están marcadas y una (AGPL) es
precisamente la de mayor alcance.

### Lo que la distribución dice, y es una predicción falsable

La capa agéntica de este plano **se organiza por JURISDICCIÓN, no por función**: no hay «un agente
fiscal» con adaptadores de país, hay **un servidor por país escrito por alguien de ese país**. Es la
forma inversa del plano de ingeniería de automoción, donde un adaptador por *proveedor* se cuelga de
una plataforma global. La razón es la misma que explica toda la oferta de este plano (ver **T34** en
`intel/trends.md`): **lo que se puede automatizar es lo que el Estado publica, y cada Estado publica
lo suyo.**

**Falsable:** si aparece un agente fiscal **multi-jurisdicción** permisivo y mantenido con >100★ que
no sea un simple enrutador hacia servidores nacionales, esta lectura cae y la capa se estaría
consolidando. Hoy el único candidato de alcance global —OpenAccountants, 520★— es **AGPL**, es decir,
consolida el alcance **y cierra la puerta comercial a la vez**.

## 🆕 Pase 19 (2026-11-30) — el plano de la **competencia**: la capa agéntica es **adversaria**, y el único arnés con licencia está dormido

**Plano elegido por grep de control ANTES de buscar: 34 términos del derecho de la competencia en
CERO** sobre 14.669 líneas (`antitrust`, `cartel`, `bid rigging`, `collusion`, `colusión`, `merger`,
`price fixing`, `leniency`, `clemencia`, `dawn raid`, `market definition`, `DMA`, `FTC`, `CMA`,
`CADE`, `COFECE`, `JFTC`, `KFTC`, `SAMR`, `HSR`, `RealPage`, `algorithmic pricing`, `monopol`,
`licitación`, `procurement`…). Los tres no-ceros se inspeccionaron y son **otros planos**:
`screening` 10 = cribado de **sanciones** (AML, ya held), `DOJ` 6 = *AI Litigation Task Force* y
preempción federal de IA, `competencia` 3 = **rivalidad comercial y competencia procesal**.

🔴 **La inversión que define esta capa y no tiene precedente en los 18 pases anteriores de esta KB:
aquí la IA no es la HERRAMIENTA del trabajo jurídico, es la CONDUCTA INVESTIGADA.** Lo que se
construye no es un copiloto que redacta: es un **banco de pruebas que demuestra si dos agentes de
fijación de precios se coordinaron**. Consecuencia directa para el estudio: **esta capa se vende
como evidencia, no como productividad** — y por eso ninguno de sus artefactos tiene comprador
todavía.

### Capa de colusión algorítmica — 7 filas permisivas verificadas (de 19 repos medidos)

Verificado el 2026-11-30: existencia por `git ls-remote`, metadatos por `gh api search/repositories`
(con `fork:true`, por T94), licencia por lectura byte a byte en `raw.githubusercontent.com` sondeando
`default_branch`/`main`/`master`/`develop` × 9 nombres de fichero.

| Repo | Licencia (bytes leídos) | ★ | Último push | Qué hace | Región |
|---|---|---|---|---|---|
| [luciasauer/algorithmic_pricing_llms](https://github.com/luciasauer/algorithmic_pricing_llms) | MIT (1.099 B) | 8 | 2025-07-09 | **Arnés upstream** de simulación multi-agente LLM en oligopolio (Peist, Romero & Sauer). 5 forks. ⚠️ **dormido ~17 meses** | EMEA |
| [CGosK/evaluation-before-regulation](https://github.com/CGosK/evaluation-before-regulation) | MIT (1.187 B, **2 titulares apilados**) | 0 | 2026-11-10 | Cómo llegan a coludir los agentes LLM y qué lo detiene; juez LLM sobre las notas del agente | Global |
| [kauelopes/algorithmic-collusion-without-deterrence](https://github.com/kauelopes/algorithmic-collusion-without-deterrence) | MIT (1.099 B) | 0 | 2026-10-13 | Replica Calvano et al. (AER 2020) con Q-learning tabular en duopolio Bertrand-logit + **tests de auditoría** (re-emparejado con política congelada, mejor respuesta) | LATAM |
| [wguo7/llm-cartel-monitoring](https://github.com/wguo7/llm-cartel-monitoring) | MIT (1.068 B) | 0 | 2026-10-29 | Cárteles LLM entrenados **engañan a jueces LLM pero no a cribados de precios ocultos**; logs y predicciones selladas | Global |
| [RahulPulidindi/BERTrand](https://github.com/RahulPulidindi/BERTrand) | MIT (1.072 B) | 0 | 2026-11-08 | Colusión tácita en juego de precios repetido: causas y **qué tests la cazan** | Global |
| [Thesimpleex/mergerlab](https://github.com/Thesimpleex/mergerlab) | MIT (1.074 B) | 0 | 2026-10-29 | Simulación **calibrada** de concentraciones: efectos en precio, sinergias requeridas y cribados de guidelines desde cuotas/precios/márgenes | Global |
| [sanjay5422/AIKOSH-TENDER-CARTEL-PROJECT](https://github.com/sanjay5422/AIKOSH-TENDER-CARTEL-PROJECT) | MIT (1.067 B) | 1 | 2026-01-23 | Normaliza licitaciones de **GeM, CPPP y Railways (India)**; rotación de ganador y similitud de precios | APAC |

### 🔴 Los 12 que NO se tabulan como base, y por qué — rechazo CON evidencia, no por omisión

Doce de los diecinueve repos medidos **no tienen fichero de licencia alguno** (sondeados en 4 ramas
× 9 nombres). Se nombran para que ningún pase futuro los re-sondee ni los importe por descuido:

`mattriemer/LLMCartel` (**4★**, 2026-05-28, posición ICML 2026 con *activation steering*) ·
`smojha/collusive-llm-agents` (**8★**, 2024-10-02, división de mercado en Cournot multi-producto) ·
`leobgdn/apart-collusion-research-sprint` (2★) · `stzle/algo-collusion-lab` ·
`M-e-e-n-a/llm-pricing-agents-collusion` · `PranavKasetty/llm-pricing-agents-collusion-offer-tests` ·
`allekzia/llm-agent-market-simulator` · `OliverMoreland/GroupCollusion` ·
`kirakorenkov/cartel-detection-ml` (15.138 subastas, concentra cárteles 10,6× sobre revisión
aleatoria) · `mamofah21-ops/procurement-collusion-detection` (grafos + anomalías) ·
`dchappy20k/cartelnet` · `marek-chadim/empirical-io` (BLP + simulación de fusiones).

**Todos están VIVOS y varios son técnicamente interesantes. Ninguno es presupuestable.** La
distinción importa: *no es que no exista oferta, es que la oferta no concede derechos.*

### 🔴 T116 — la licencia permisiva **no se propagó aguas abajo: 6 de 9 derivados no conceden nada**

El arnés upstream es MIT. De sus 9 derivados medidos, **6 no tienen licencia**. No es «publicar ≠
licenciar» (T36), ni «el fork es más restrictivo» (energy T98): es **una concesión que se pierde en
el derivado**, lo que es incompatible con la propia MIT (exige retener la nota). **Decisión: no se
importa ningún derivado del sprint; se parte del upstream dormido y se re-implementan los tests, y
ese coste va como partida en la propuesta.**

Y el único derivado que lo hace bien **corrige la banda MIT de esta KB**: `CGosK` sirve **1.187 B**
con dos líneas de copyright apiladas (`2025 Moritz Peist, Julian Romero & Lucia Sauer` + `2026 Chris
Graham (additions made…)`). La banda era **1.048–1.183 B** (T43); **techo revisado a 1.187 B, con
mecanismo medido: el exceso es la atribución del derivado, no el texto de la concesión.**

### 📏 Techo de la capa: **8 estrellas**, y lo empata un MIT con un sin-licencia

19 repos · 7 permisivos · 12 sin licencia · **ningún artefacto supera 8★** (`luciasauer` MIT 8★ y
`smojha` sin licencia 8★). Para contraste medido en el mismo pase: la capa de **estimación**
econométrica llega a **297★** (`pyblp`, MIT) y la de **fontanería** de datos a 23★ institucionales.
**La señal social y la higiene de licencia caen juntas a medida que uno se acerca al dictamen
jurídico.**

🗓️ **Hay curva y tiene nombre y fecha:** 9 de los 19 se empujaron entre el 13-oct y el 19-nov de
2026 y **al menos 5 declaran el mismo origen — el *AI Collusion Research Sprint* de Apart Research,
octubre de 2026**. Segunda vez que esta KB ve una capa organizarse por un eje que no es la función
(en el pase 18 era *una jurisdicción por servidor*): **la unidad de curaduría es la cohorte, no el
repo**, y una cohorte hereda licencia, calidad y abandono en bloque.

**Falsador pre-registrado:** un agente de competencia permisivo, mantenido y **>50★** que sirva a un
comprador (autoridad, licitador, compliance) y no a un investigador.

---

## 🆕 Pase 20 (2026-12-01) — el plano de la **autorización de trabajo transfronteriza**: el Estado publica un **VOLCADO**, no un trámite

**Censo de virginidad ANTES de buscar** (32 anclas sobre 15.662 líneas): `right to work` **0**,
`E-Verify` **0**, `I-9` **0**, `H-1B` **0**, `LCA` **0**, `OFLC` **0**, `USCIS` **0**,
`posted worker` **0**, `96/71` **0**, `2018/957` **0**, `A1 certificate` **0**, `FRRO` **0**,
`work permit` **0**, `LMIA` **0**, `secondment` **0**, `expatriate` **0**, `global mobility` **0**,
`Lei 13.445` **0**, `prevailing wage` **0**, `Schengen` **0**, `residence permit` **0** …
**31 de 32 anclas a cero.** La única no-cero, `immigration` **1**, resultó estar **dentro de un
script de censo** en `compose/patterns.md:1520` — un término que un pase anterior listó y **nunca
construyó**. Plano virgen con prueba.

> 🪤 **Trampa de subcadena cazada en el primer censo (cuarta KB consecutiva en que el censo ingenuo
> miente).** `visa` daba **54** y parecía plano cubierto. Desglosado: `revisar` 12, `revisa` 10,
> `revisada` 9, `revisado` 8, `avisa` 4, `revisarse` 2, `supervisadas` 1 — y **`visa` como palabra: 1**.
> En castellano `re-visa-r` contiene la ancla. `notar` **27** es el caso inverso: ahí sí había dominio
> real (`notarial` 9, `notarización` 5, `notarios` 5, `notary` 3), más `notarum` 9 que no lo es.

> ⚠️ **LO QUE NO ERA VIRGEN, DECLARADO EN VEZ DE REVENDIDO.** `hmcts` **64**, `ccd` **68**,
> `AssemblyLine` **15**, `docassemble` **44**, `CourtListener` **50**, `SuffolkLITLab` **8**.
> El clúster de HMCTS **ya está tabulado desde el pase 14**, `hmcts/ia-case-api` incluido
> (`repos/foundations.md:975`), y el pase 14 ya registró que `hmcts/ia-ccd-definitions` —
> la **definición de la jurisdicción de inmigración** — da 404 en los 6 nombres mientras el motor es
> MIT. Este pase **no reclama ese clúster**: aporta sus satélites de inmigración todavía sin tabular
> y, sobre todo, **el otro extremo del deber** — el lado del EMPLEADOR, no el del tribunal.

### 🟢 Agentes y servidores MCP con concesión leída por bytes

| Agente / MCP | Licencia (byte-read) | Región | ★ | push | Qué hace |
|---|---|---|---|---|---|
| [`ujjwalredd/H1B-Sponsor-MCP`](https://github.com/ujjwalredd/H1B-Sponsor-MCP) | MIT (1.084 B `dcb867587d7a`) | North America | 2 | 2026-06-20 | MCP que expone información de empleadores de USCIS |
| [`passim-ai/passim-antigravity-plugin`](https://github.com/passim-ai/passim-antigravity-plugin) | MIT (1.065 B `020e1b11cbe0`) | North America | 0 | 2026-11-19 | MCP de derecho migratorio de EEUU |
| [`CSC392-CSC492-Building-AI-ML-systems/mcp-canada-server`](https://github.com/CSC392-CSC492-Building-AI-ML-systems/mcp-canada-server) | MIT (1.066 B `f2fc7149a66d`) | North America | 0 | 2026-11-26 | MCP de datos del gobierno canadiense, **266 herramientas bilingües** |
| [`RosenAdvertising/docketwise-mcp`](https://github.com/RosenAdvertising/docketwise-mcp) | MIT (1.073 B `8388c267ac60`) | North America | 0 | 2026-11-27 | MCP sobre la API de Docketwise (gestión de casos migratorios) |
| [`protomated/claude-immigration-filing-drafter`](https://github.com/protomated/claude-immigration-filing-drafter) | MIT (1.066 B `eb8f32aff4de`) | North America | 2 | 2026-11-01 | Redactor de escritos a partir de hechos aportados por el abogado |
| [`Daemon-Craft/openomi`](https://github.com/Daemon-Craft/openomi) | MIT (1.068 B `ac31568ac96d`) | North America | 0 | 2025-11-27 | Agente de verificación para organismos (cita IRCC): auditoría de integridad financiera del solicitante |
| [`eladkishon/schengen-calculator`](https://github.com/eladkishon/schengen-calculator) | MIT (1.067 B `8e8e38f2a24d`) | EMEA | 0 | 2026-11-10 | Calculadora Schengen 90/180 y de días por entrada |
| [`gabrielmahia/diaspora-mcp`](https://github.com/gabrielmahia/diaspora-mcp) | MIT (1.086 B `e209b4433554`) | EMEA | 0 | 2026-11-10 | MCP para la diáspora keniana: inmigración, doble nacionalidad, fiscalidad |
| [`mdzaheerjk/Global-Mobility-Application-Analyzer`](https://github.com/mdzaheerjk/Global-Mobility-Application-Analyzer) | MIT (1.093 B `76009b46efe3`) | Global | 2 | 2026-10-24 | Análisis y tramitación automatizada de expedientes de movilidad global |
| [`AshwinSanthanakrishnan/immigration-intake-Form-Agent`](https://github.com/AshwinSanthanakrishnan/immigration-intake-Form-Agent) | Apache-2.0 (11.302 B `1af074a1398e`) | Global | 0 | 2026-11-07 | Automatización del formulario de admisión migratoria |

**Diez filas, diez repos reales, diez concesiones leídas por bytes.** Las dos últimas quedan en
`Global` **porque no se pudo ubicar región**: se buscaron marcadores de país en sus README
(`Mexico|Brazil|Australia|India|Malaysia|Canada|IRCC|USCIS|UK|Home Office|EU|…`) y **no hay ninguno**.
Es un `Global` medido, no un `Global` por defecto.

### 🔴 Lo que NO se puede entregar, y por qué (el chequeo bidireccional del pase 19 de automotive, aplicado)

| Repo | ★ | Estado real de la concesión |
|---|---|---|
| [`dungnotnull/visa-immigration-application-support-agent-skill`](https://github.com/dungnotnull/visa-immigration-application-support-agent-skill) | 6 | 🆕 **DELEGACIÓN CIRCULAR — forma nueva.** Badge `license-MIT` + sección `## License` que dice *«Released under the MIT License. See the repository for details»* … y **el repositorio no tiene fichero de licencia** (11 nombres × 3 ramas, todos 404). Remite a sí mismo. |
| [`mirabello-consultancy/mcp-server`](https://github.com/mirabello-consultancy/mcp-server) | 0 | **`NOASSERTION` que es PROPIETARIA.** 705 B `5d7f030e14e6`: «Copyright © Mirabello Consultancy Ltd. **All rights reserved**». Sólo los *snippets* de configuración son libres; servidor, compilación de datos y marca son propiedad suya. |
| [`gmdavid91/myspainvisa-mcp`](https://github.com/gmdavid91/myspainvisa-mcp) | 0 | Sin fichero de licencia y **sin concesión en README**. Es el **único activo de reglas de visado de España** del plano y no es entregable. |
| [`uapply1/uapply-agent`](https://github.com/uapply1/uapply-agent) | 0 | Sin fichero y sin concesión. |

> 🧪 **`NOASSERTION` volvió a dar dos respuestas distintas en una sola ventana, y ninguna coincide con
> las de los pases anteriores.** Aquí fue **propietaria** (Mirabello) y **CC BY 4.0**
> ([`Garylauchina/global-mobility-handbook`](https://github.com/Garylauchina/global-mobility-handbook),
> 479 B `d90a52812b28`, licencia declarada **en prosa**, más una reserva explícita: *«External source
> material remains subject to … its respective publisher»*). En automotive dio BSL-1.1,
> *all-rights-reserved* y propietaria de proveedor; en education, MIT y LGPL. **La etiqueta no sirve
> ni como prior.** Y CC BY 4.0 no es licencia de software: sirve para el contenido, no para el código.

---

## 🆕 2026-12-01 (pase 21) — el plano de la PRESENTACIÓN: **la capa agéntica existe del lado de la LECTURA y casi no existe del lado de la ESCRITURA**

Segundo pase del 2026-12-01 (el primero fue el plano de la autorización de trabajo). Plano nuevo por
censo de ancla **antes** de buscar, sobre 16.163 líneas: `ECF` 0, `CM/ECF` 0, `e-CODEX` 0,
`service of process` 0, `Hague Service` 0, `court interpreter` 0, `LegalXML` 0, `EFSP` 0,
`e-justice` 0, `lodgement` 0, `filing fee` 0, `XJustiz` 0, `EGVP` 0, `beBPo` 0, `beA` 0,
`Anwaltspostfach` 0, `Akteneinsicht` 0, `MNI` 0, `Oficina Judicial` 0, `Projudi` 0. Y `e-filing`
daba **1** solo hit: **una palabra dentro de un comando `grep` en `compose/patterns.md:1518`** — un
término que la KB se había listado para buscar y nunca desarrolló.

**Lo que NO era virgen se declara en vez de revenderlo:** `CourtListener` 51, `docassemble` 52,
`DataJud` 27, `insolvenc` 25, `notar` 29, `AML` 31, `docket` 23, `PAdES` 23, `AssemblyLine` 19,
`WIPO` 13, `eIDAS` 12. Esa asimetría **es el hallazgo**: la KB tenía el expediente que se **lee**
(CourtListener, `juriscraper` 667★, DataJud) y **nada** del escrito que se **presenta**.

### Agentes del plano (7 filas, 7 repos reales, 7 licencias leídas por bytes)

| Agente | Repo | Licencia (verificada por bytes) | Región | ★ / forks | Último push | Qué hace |
|---|---|---|---|---|---|---|
| 🆕 **a2j XJustiz Bridge** | [digitalservicebund/a2j-xjustiz-bridge](https://github.com/digitalservicebund/a2j-xjustiz-bridge) | **MIT** (1.071 B `284e1e700c13`, *Copyright (c) 2023 DigitalService*) | EMEA | 4★ / 0 | **2026-11-30** | **La pieza del lado de la escritura, y la publica el Estado federal alemán.** Composición asistida de mensajes XJustiz **que se garantizan válidos**. `a2j` = *access to justice*. Es el único repo del plano que **construye** el mensaje que entra al tribunal en vez de leer el que ya está. |
| 🆕 **eNoVa Editor** | [it-at-m/eNoVa-Editor](https://github.com/it-at-m/eNoVa-Editor) | **MIT** (1.061 B `2c14f416cef8`, *Copyright (c) 2026 it@M*) | EMEA | 14★ / 5 | **2026-12-01** | Abre ficheros del esquema `XJustiz.enova.2900003` ya presentados. Lo firma **it@M, el departamento de informática de la ciudad de Múnich**: un municipio publicando MIT sobre el formato judicial federal. 27 *issues* abiertas = mantenimiento real, no volcado. |
| 🆕 **判例検索 MCP** | [hellboy84/hanreikensaku-mcp](https://github.com/hellboy84/hanreikensaku-mcp) | **MIT** (1.068 B `c92312b63cf8`, *Copyright (c) 2026 S.HASHIMOTO*) | APAC | 0★ / 0 | 2026-11-27 | Servidor MCP sobre el servicio **«裁判例検索» del propio poder judicial japonés**. 0★ y seis días de vida: es la primera pieza agéntica japonesa de este plano que esta KB ubica, y se tabula **por pertinencia, no por tracción**. |
| 🆕 **LexGuard MCP** | [SeoNaRu/lexguard-mcp](https://github.com/SeoNaRu/lexguard-mcp) | ⚠️ **MIT + cláusula de aviso en venta** (1.546 B `6dd72cc50f0f`) — **no es MIT simple**, ver aviso abajo | APAC | **135★ / 48** | 2026-08-11 | MCP coreano de consulta legal para no juristas: búsqueda de normas (법령), de artículos (조문) y de jurisprudencia (판례). El repo con más tracción de la capa agéntica del plano. |
| 🆕 **korean-contracts** | [kimlawtech/korean-contracts](https://github.com/kimlawtech/korean-contracts) | **Apache-2.0** (10.293 B `cb3734cc8c17` — **forma recortada**, ~1 KB menos que el texto canónico) | APAC | 62★ / 11 | 2026-08-29 | *Skill* de Claude Code que genera **9 tipos de contrato** para empresas coreanas (laboral, parcial, flexible, diario, *freelance*, subcontrata…). Generación documental, no presentación. |
| 🆕 **bharat-courts** | [iamshouvikmitra/bharat-courts](https://github.com/iamshouvikmitra/bharat-courts) | **MIT** (1.083 B `987f39bb7780`, *Copyright (c) 2025 bharat-courts Contributors*) | APAC | 32★ / 14 | 2026-11-28 | Acceso programático a datos de tribunales indios: búsqueda de casos y descarga de resoluciones. Lado de la **lectura**, permisivo — y la alternativa MIT al `openjustice-in/ecourts` que es GPL-3.0. |
| 🆕 **法燕 contract review** | [Nakoem/fayan-contract-review](https://github.com/Nakoem/fayan-contract-review) | **MIT** (1.064 B `972c31a5c004`) | APAC | 5★ / 0 | 2026-11-26 | Revisión de contratos en chino con **supervisor que coordina 5 agentes** especializados (consulta normas, busca jurisprudencia, analiza cláusula a cláusula) sobre LangGraph. |

> ⚠️ **`lexguard-mcp` NO es MIT simple, y la diferencia es operativa para un entregable de cliente.**
> El fichero (1.546 B frente a los 1.069–1.083 B de un MIT estándar) añade sobre el texto MIT un
> párrafo propio: *«If you sell this Software, or sell a product or service that incorporates or
> bundles this Software (including as part of a larger offering), you must include the copyright
> notice above and this permission notice in materials normally provided to paying or end users — for
> example: product documentation, license or credits screen, package metadata, or an equivalent
> notice»*. El MIT canónico sólo exige el aviso *«in all copies or substantial portions»*; **esto lo
> extiende a los materiales que ve el cliente final de una oferta comercial.** Si entra en un
> entregable facturado hay que **presupuestar una pantalla de créditos o una nota en la documentación
> de producto**, no sólo un fichero `THIRD-PARTY`.

> 🧪 **El registro de `NOASSERTION` de esta flota: la etiqueta dio DOS formas nuevas en esta ventana,
> y una de ellas es el extremo permisivo del espectro.**
> Aquí resolvió a (a) **MIT con cláusula añadida** (`lexguard-mcp`) y (b) **Apache-2.0 recortado**
> (`korean-contracts`). Sumado a lo ya registrado — BSL-1.1, *all-rights-reserved* y propietaria de
> proveedor (automotive); MIT y LGPL (education); propietaria y CC BY 4.0 (pase 20); **dominio
> público de los EE. UU.**, **términos IPR de OASIS**, **fichero de CERO BYTES** y **doble licencia
> GPL-2.0-only OR BSD-3-Clause** (este pase, ver `repos/foundations.md`) — la etiqueta ha dado ya
> **once resultados distintos que van de «todos los derechos reservados» a «dominio público»**.
> **No sirve ni como *prior*.** Con una excepción que conviene anotar porque es la primera:
> en `lexguard-mcp` el `NOASSERTION` **era informativo** — marcaba correctamente un MIT modificado
> que un `grep -i mit` habría tabulado como MIT simple.

## 🆕 Pase 22 (2026-12-02) — la capa agéntica del plano de la **PRUEBA**: el agente *es* el envoltorio que una licencia de este plano **define como obra derivada**

> **Plano**: la prueba digital — la capa que convierte un fichero en algo que un tribunal acepta.
> Virgen por censo *case-insensitive* antes de abrir el pase: `forensic` 0 ficheros, `digital evidence` 0,
> `record seal` 0, `criminal record` 0, `chain of custody` 1, `legal deposit` 0, `guardianship` 0.
> Lo que **no** era virgen se declara y **no se presenta como hallazgo**: `opensanctions`, `AML`,
> `notar*`, `insolven*`, `cadastr*`, `apostille` y `UBO` ya estaban en 6–8 ficheros cada uno.

### El hallazgo central (T111): una licencia que alcanza al **ORQUESTADOR**, no a la obra derivada

`volatilityfoundation/volatility3` —el estándar de facto del análisis de memoria— **no es GPL**, aunque
se le cite así de rutina. Lleva la **Volatility Software License 1.0** (fechada 3-oct-2019), leída por
bytes: **3.910 B `sha256:6e905a859f6d`**, primera línea `Volatility Software License`. Su cláusula
`Copyleft` define *Additions* así, literalmente:

> «*"Additions" also includes any software designed to execute the software and parse its results,
> such as a wrapper written for the software, but does not include shell or execution menu software
> designed to execute software generally.*»

**Un agente de IA que ejecuta volatility3 y parsea su salida es, por la definición de la propia
licencia, una Addition** — y las Additions hay que publicarlas en código fuente «*through a freely
accessible distribution system widely used for similar source code*». No es copyleft por enlazado ni
por derivación: **es copyleft que se propaga por EJECUCIÓN**. En 22 pases de esta KB no había aparecido
un grant que atrape al envoltorio; es una clase de mecanismo nueva.

La excepción del *shell genérico* es lo que decide el caso: una terminal vale, **un MCP server escrito
a propósito para volatility no**.

### La asimetría del pase: el badge permisivo y el deber copyleft sobre el MISMO entregable

| Agente / arnés | Repo | Licencia **medida por bytes** | Qué hace y qué lo condiciona |
|---|---|---|---|
| **Mulder** | [calebevans/mulder](https://github.com/calebevans/mulder) | **Apache-2.0** · 11.357 B `c71d239df917` | Da al agente casos de investigación y **35+ herramientas forenses como 140+ operaciones MCP tipadas**: Volatility 3, Sleuthkit, Plaso, Hayabusa, YARA. Su propio grant es permisivo; **al ejecutar-y-parsear volatility3 entra en la definición de *Addition* de la VSL**. Publicado en abierto ⇒ de hecho cumple. **El fork privado para un cliente, no.** |
| **mcp_dfir** | [androsh7/mcp_dfir](https://github.com/androsh7/mcp_dfir) | **SIN FICHERO DE LICENCIA** (8 nombres × 3 ramas) | MCP server que corre forense de memoria/disco/artefactos en contenedor Docker aislado, transporte stdio. El más directamente útil del eslabón y **sin grant: no adoptable**. |
| **AgentDFIR** | [efij/AgentDFIR](https://github.com/efij/AgentDFIR) | **MIT** · 1.069 B `ac45ec33c302` | Invierte el objeto: es forense **DE los agentes**. Ingiere spans OpenTelemetry GenAI, logs de servidor MCP, logs de vector-store, OAuth y egress, con **log de auditoría encadenado por hash**; auditoría de cadena de suministro MCP en sólo-lectura. |
| **Section63_Plus** | [P-Prajwal1973/Section63_Plus](https://github.com/P-Prajwal1973/Section63_Plus) | **MIT** · 1.066 B `a5f588e8a3ed` | Detecta manipulación/IA en vídeo-imagen-documento, mantiene custodia encadenada por hash y **redacta el certificado del art. 63(4) de la BSA india** (PDF por ReportLab/WeasyPrint). |
| **Attesta** | [evinbrijesh/Attesta](https://github.com/evinbrijesh/Attesta) | **SIN FICHERO DE LICENCIA** | Exporta el PDF del §63(4) y un *bundle* a prueba de manipulación, para revisión y firma de un experto humano. |
| **section63bsa** | [novadibyne/section63bsa](https://github.com/novadibyne/section63bsa) | **SIN FICHERO DE LICENCIA** | App web: calcula SHA-256 y produce borradores de Parte A / Parte B. Declara que **sólo prepara borradores, no certifica**. |

**Seis filas, seis repos reales, cero filas de ejemplo.** Las seis direcciones re-resueltas con
`git ls-remote` en el momento de publicar.

### La inversión regional, y es lo contrario de lo que se supone

**Existe capa agéntica de salida legal SÓLO donde el Estado publicó un FORMULARIO.** India prescribió
el *Schedule* del §63 (Parte A / Parte B, con valor hash y algoritmo declarado) y hay **tres** proyectos
abiertos que lo rellenan. Para la **FRE 902(14)** estadounidense —misma función: certificar por hash—
**cero herramientas abiertas** en búsqueda dirigida. No es que NA tenga más: es que **India tiene un
formulario y EEUU tiene una práctica**.

> **Declarado como RECONFIRMACIÓN, no como hallazgo**: esto reproduce la lección del pase 21 de esta
> misma KB («la oferta abierta sigue al FORMATO PUBLICADO»), ahora en un plano distinto. La
> reproducción en un plano nuevo es evidencia; no se cuenta dos veces como descubrimiento.

### Mortalidad medida, con control negativo real

**7 direcciones muertas** frente a 34 vivas, y las muertas no son erratas mías: son *renombrados* y
*retiradas*. `ANSSI-FR/DFIR-ORC` **no resuelve** mientras `DFIR-ORC/dfir-orc` **sí** (la herramienta del
Estado francés se movió de organización). `StrangeBeeCorp/TheHive` no resuelve mientras
`TheHive-Project/TheHive` sí. `manojmallick/find-evil` —que una fuente describía con «metadata Apache 2.0
y creación en junio de 2026»— **no resuelve**: las entradas de hackathon DFIR de 2026 son efímeras y
**no entran en esta KB**. Controles negativos deliberados: `sleuthkit/sleuthkit-toolkit` MUERTO con
`sleuthkit/sleuthkit` VIVO; `casework/CASE-ontology-spec` MUERTO con `casework/CASE` VIVO.

> **Cifras de estrellas**: marcadas `n/v` en este pase. El canal `gh api` está denegado para repos
> fuera de la sesión y los *roundups* dan cifras inconsistentes; **no se inventa precisión**.

---

## 🆕 Pase 23 (2026-12-04) — el plano de la **EJECUCIÓN**: del título al activo

> **Frontera declarada antes de buscar, porque tres pases vecinos podrían confundirse con este.**
> El **pase 21** cubrió la *presentación*: meter un documento **dentro** del sistema del tribunal
> (ECF 5.01, MNI, XJustiz). El **pase 22** cubrió la *prueba*: los hechos **antes** de la sentencia.
> El **pase 19** cubrió el derecho sustantivo de la competencia. **Este pase empieza donde la
> sentencia ya existe y nadie ha pagado**: el reconocimiento transfronterizo del título y la
> localización del patrimonio del deudor. Censo de ancla **ejecutado antes de la primera búsqueda
> web**, sobre los ocho ficheros de esta KB: `exequatur` **0**, `Brussels I` **0**, `1215/2012` **0**,
> `805/2004` **0**, `European Enforcement Order` **0**, `Hague Judgments` **0**, `2019 Hague` **0**,
> `European Account Preservation` **0**, `655/2014` **0**, `1896/2006` **0**, `small claims` **0**,
> `asset tracing` **0**, `garnish` **0**, `writ of execution` **0**, `ejecución de sentencia` **0**,
> `reconocimiento de sentencia` **0**. **Cero solape de vocabulario, medido.**
> `e-CODEX` tiene 8 apariciones y **todas son del pase 21**, que ya lo declaró como hueco de oferta
> abierta; aquí se cita como contexto y no se recuenta como cobertura.

### ⚠️ El censo ingenuo de este plano habría dado COBERTURA donde hay CERO — y la causa es nueva

Esta KB ya lleva registradas cuatro trampas de homónimo de la flota (`tenan`→*multi-tenant*,
`egress`→red, `GloBE`→el icono, `lien`⊂`c-lien-te`). **Las cuatro eran colisiones del lenguaje
ordinario. Las de este plano no: son colisiones con el vocabulario de la IA AGÉNTICA de 2026.**

| Consulta en `search/repositories` | Total | Qué son realmente los aciertos (muestreados, no contados) |
|---|---|---|
| `enforcement of judgments` | **19** | ~11 son **guardarraíles de agentes de IA**: «*enforces rules*», «*judgment layer*», «*judgment engine*», *sovereign core*. **Ni uno es ejecución procesal.** |
| `garnishment` | **143** | El acierto **más estrellado es `Aeastr/Garnish`, 244★ MIT: un selector de COLOR para contraste de texto**. Le siguen «*garnish for your sassy css cocktails*» y un widget de Ratatui. |
| `bailiff` | **115** | El más estrellado (23★) es un **asistente de reuniones con transcripción**. Hay un *sidecar* de microservicios y un repo de Ethereum. **Cero agentes judiciales.** |
| `monitorio` | **111** | **Todos** son `Monitor-IO` (monitorización de E/S). El *proceso monitorio* europeo es **invisible** porque la palabra se parte en `monitor`+`io`. |
| `zwangsvollstreckung` | **0** | **El control limpio.** Término alemán inequívoco y de una sola palabra para todo el plano: **GitHub no tiene ni un repositorio.** |
| `european enforcement order` | **1** | Y es un **informe de mercado de ROBÓTICA**. |
| `european account preservation order` | **0** | — |
| `exequatur` | **5** | Tres son la web de un despacho peruano, uno la de un despacho chileno y **uno es «un cortafuegos para agentes de pago con IA»**. |

> **REGLA NUEVA PARA LA FLOTA, Y CORRIGE LA FORMULACIÓN ANTERIOR DE LA SONDA DE CONTROL.** Hasta
> ahora la regla era «usa el término no ambiguo del plano como sonda de control». **Insuficiente: en
> un plano jurídico, el término inglés no ambiguo DE HOY puede estar consumido MAÑANA, porque el
> vocabulario de seguridad de agentes está colonizando activamente las palabras
> `enforce` / `judgment` / `guardrail` / `authority`.** La sonda de control tiene que ser **un término
> legal de UNA palabra y en lengua NO INGLESA** (aquí `zwangsvollstreckung`), que es justamente lo
> que el tooling de IA no consume. **Esta trampa EMPEORA con el tiempo; las cuatro anteriores eran
> estáticas.**

### Los agentes reales del plano — y son del lado del ACTIVO, no del TÍTULO

Hallazgo que manda en este pase: **no existe ni un agente que toque el título ejecutivo.** Lo que
existe, y existe de verdad, está en el paso adyacente: **descubrir qué patrimonio tiene el deudor**,
leyendo los volcados de subastas judiciales que publica el Estado. **Son 10 direcciones vivas
medidas, y se escriben las 10 porque hay 10, no para llegar a un mínimo.**

| Agente / herramienta | Repo | Licencia **medida por bytes** | Región | ★ | Último push | Qué hace |
|---|---|---|---|---|---|---|
| 🆕 **auction-scraper** | [josebarnetche/auction-scraper](https://github.com/josebarnetche/auction-scraper) | **MIT** · 1.077 B `be9edd601bf7` | LATAM | 3★ | **2026-12-03** | Monitoriza subastas **judiciales y privadas de Argentina** con comparación de precios. **El repo más fresco del plano** y uno de los tres permisivos. |
| 🆕 **judicial-auction** | [lombana-camilo/judicial-auction](https://github.com/lombana-camilo/judicial-auction) | **MIT** · 1.076 B `958f7e8c9ce1` | LATAM | 0★ | **2026-12-01** | Scrapy + Postgres sobre el **portal de publicaciones de la Rama Judicial de Colombia**: catálogo de juzgados. |
| 🆕 **garnishedwages.org** | [openbankruptcyproject/garnishedwages.org](https://github.com/openbankruptcyproject/garnishedwages.org) | **MIT** · 1.079 B `4572f44659c5` | North America | 0★ | 2026-09-29 | **El único activo permisivo del plano en NA**: embargo de salario y protección frente al embargo. Es del lado del **deudor**, no del acreedor. |
| 🆕 **AsteGiudiziarie** | [Chry1911/AsteGiudiziarie](https://github.com/Chry1911/AsteGiudiziarie) | **Unlicense** · 1.210 B `88d9b4eb6057` en `LICENSE.md` | EMEA | 0★ | 2024-07-18 | Front+back Vaadin con cliente de API contra `astegiudiziarie.it`. 🪦 **Sin commits desde 2024-07**: se cita como referencia, no como base viva. |
| 🆕 **italy-judicial-auctions-scraper** | [ayrtondavoli97/italy-judicial-auctions-scraper](https://github.com/ayrtondavoli97/italy-judicial-auctions-scraper) | ⚠️ **SIN FICHERO DE LICENCIA** (6 nombres probados) | EMEA | 0★ | 2026-06-09 | Actor de Apify que cubre **140+ tribunales italianos**. La cobertura declarada más amplia del plano **y no se puede redistribuir**. |
| 🆕 **aste-italia** | [gerardpepper/aste-italia](https://github.com/gerardpepper/aste-italia) | ⚠️ **SIN FICHERO DE LICENCIA** | EMEA | 0★ | **2026-12-03** | Subastas activas en Italia desde el **Portale Vendite Pubbliche**, filtrables por territorio y tipo. |
| 🆕 **aste-data** | [dedoitalia/aste-data](https://github.com/dedoitalia/aste-data) | ⚠️ **SIN FICHERO DE LICENCIA** | EMEA | 0★ | 2026-06-27 | Volcado del PVP **por municipio, regenerado con GitHub Actions**. El patrón «volcado del Estado → dataset versionado» del pase 20, reaparecido. |
| 🆕 **subastas-boe** | [jmt-es/subastas-boe](https://github.com/jmt-es/subastas-boe) | ⚠️ **SIN FICHERO DE LICENCIA** | EMEA | 0★ | 2026-09-06 | Análisis de las **subastas judiciales del BOE** español con un modelo generativo. |
| 🆕 **subastas-boe-web** | [INFIGE/subastas-boe-web](https://github.com/INFIGE/subastas-boe-web) | ⚠️ **SIN FICHERO DE LICENCIA** | EMEA | 0★ | 2026-03-02 | Panel Next.js 15 sobre las mismas subastas del BOE. Dos equipos, el mismo volcado, **ningún grant**. |
| 🆕 **judicial-auction-valuator** | [kscheng5201/judicial-auction-valuator](https://github.com/kscheng5201/judicial-auction-valuator) | ⚠️ **SIN FICHERO DE LICENCIA** | APAC | 1★ | 2026-08-13 | Valoración de **subastas judiciales de inmuebles en Taiwán** agregando datos de los tribunales. **El único repo del plano en APAC.** |

> **LA CIFRA QUE DECIDE LA VENTA: de 10 repos vivos del plano, SÓLO 3 SON PERMISIVOS (MIT) y 1 es
> Unlicense; 6 NO TIENEN NINGÚN FICHERO DE LICENCIA.** Y de los tres MIT, **dos son de LATAM
> (Argentina y Colombia) y son además los dos más recientes del plano** — 2026-12-03 y 2026-12-01.
> Esto no es cortesía regional: es el dato.

> 🪦 **Control negativo del pase, deliberadamente muerto.** El **único** repositorio de GitHub cuya
> descripción literal es «*Enforcement of Judgments (Macedonia)*» —  `executorPulejkov/Civil-Enforcement`,
> sin licencia, último push 2016-10-22 — **responde 404 a `git ls-remote`**. Se publica **sólo como
> código en línea y sin enlace**, porque un 404 no es un hallazgo. Que el repo más on-topic del plano
> esté muerto desde 2016 **es, en sí mismo, la medida del plano.**

### La capa agéntica legal general — verificada en este pase, con un defecto de licencia que manda

Estos no son del plano de la ejecución; son la capa agéntica legal transversal que cualquier
*engagement* usaría como base. **Se verificaron por los dos canales** (`search/repositories` para
existencia/★/`pushed_at`/rama + **lectura por bytes del LICENSE sobre `/HEAD/`**).

| Agente | Repo | Licencia **medida por bytes** | ★ | Último push | Qué hace |
|---|---|---|---|---|---|
| 🆕 **Mike** | [open-legal-products/mike](https://github.com/open-legal-products/mike) | **MIT** · 1.082 B `f938640f1f70` | **4.552★** | **2026-12-03** | Plataforma legal de IA open source. **El líder de la categoría por estrellas Y permisivo** — ver la corrección de abajo. |
| 🆕 **claude-legal-skill** | [evolsb/claude-legal-skill](https://github.com/evolsb/claude-legal-skill) | **MIT** · 1.076 B `a26fb63ec9f3` | 527★ | 2026-07-23 | Revisión de contratos con detección de riesgo **CUAD** y *benchmarks* de mercado. |
| 🆕 **legal-assistant-skills** | [zh-xx/legal-assistant-skills](https://github.com/zh-xx/legal-assistant-skills) | **Apache-2.0** · 11.357 B **`c71d239df917`** — **canónico byte a byte** | 183★ | 2026-04-18 | *Skills* legales portables entre Claude Code, Codex y otras plataformas. |
| 🆕 **claude-for-legal-finland** | [akunikkola/claude-for-legal-finland](https://github.com/akunikkola/claude-for-legal-finland) | **MIT** · 1.068 B `c6e1bdada786` | 121★ | 2026-10-11 | *Skills* y *plugins* para el **derecho finlandés**. Localización nacional real, no traducción. |
| 🆕 **claude-para-abogados** | [betobetico/claude-para-abogados](https://github.com/betobetico/claude-para-abogados) | **Apache-2.0** · 11.358 B `cfc7749b96f6` (**canónico + 1 línea en blanco inicial**) | 50★ | 2026-09-30 | Agentes legales para el **ordenamiento español**, adaptación declarada de `claude-for-legal`. |
| 🆕 **deslop** | [fayerman-source/deslop](https://github.com/fayerman-source/deslop) | **MIT** · 1.089 B `aa15de787bb4` | 31★ | 2026-10-23 | *Skill* de redacción jurídica en lenguaje claro para agentes. **El techo de la banda MIT de este pase.** |
| 🆕 **courtlistener-mcp** | [blakeox/courtlistener-mcp](https://github.com/blakeox/courtlistener-mcp) | **MIT** · 1.069 B `ae33d084484e` | 16★ | 2026-11-19 | Servidor MCP que puentea un LLM con la API de CourtListener. |
| 🆕 **courtlistener-mcp (Vaquill)** | [Vaquill-AI/courtlistener-mcp](https://github.com/Vaquill-AI/courtlistener-mcp) | 🚫 **MIT declarado · 1.237 B `ccecbe46f73c` — PERO EL *UPSTREAM* QUE ÉL MISMO CITA ES NO COMERCIAL. NO USAR.** | 5★ | 2026-09-06 | MCP sobre CourtListener (tribunales federales/estatales de EEUU, PACER, eCFR) con auth BYOK. |
| 🆕 **courtlistener-mcp-server** | [cyanheads/courtlistener-mcp-server](https://github.com/cyanheads/courtlistener-mcp-server) | **Apache-2.0** · 11.317 B `7915fc5b0477` (**placeholder RELLENADO**) | 4★ | 2026-11-21 | Opiniones, *dockets*, jueces y redes de citación de EEUU. |
| 🆕 **Legal-Agent-Skills** | [code-lawyer/Legal-Agent-Skills](https://github.com/code-lawyer/Legal-Agent-Skills) | **MIT** · 1.074 B `6c42c938eecf` | 7★ | 2026-08-22 | Paquetes de *skills* de revisión contractual e investigación legal. |
| 🆕 **professional-legal-prompts** | [bidaul/professional-legal-prompts](https://github.com/bidaul/professional-legal-prompts) | **MIT** · 1.067 B `e071471d763b` | 0★ | 2026-07-05 | Revisión contractual y redacción de demandas para **derecho japonés**. **El suelo de la banda MIT.** |
| 🆕 **awesome-legal-skills** | [lawve-ai/awesome-legal-skills](https://github.com/lawve-ai/awesome-legal-skills) | **CC0-1.0** · 19.122 B `7683cdb3058c` | **992★** | 2026-10-19 | Censo curado de *skills* legales. **Es CONTENIDO, no código** — y la API lo etiquetaba `NOASSERTION`. |
| 🆕 **ai-legal-claude** | [zubair-trabzada/ai-legal-claude](https://github.com/zubair-trabzada/ai-legal-claude) | 🚫 **SIN FICHERO DE LICENCIA** (6 nombres probados) | **1.877★** | 2026-03-27 | Revisión contractual, análisis de riesgo, generación de NDA. **Ver abajo: es el defecto que manda.** |

> 🚫 **EL DEFECTO QUE DECIDE: EL SEGUNDO AGENTE LEGAL MÁS ESTRELLADO QUE SE LOCALIZÓ —1.877★— NO
> TIENE NINGÚN FICHERO DE LICENCIA.** `zubair-trabzada/ai-legal-claude` está vivo y es el que un
> cliente va a encontrar primero buscando «AI legal assistant Claude». **Sin grant no hay
> redistribución, no hay fork y no hay entregable.** Se publica precisamente para que no se proponga.
> La señal social y la utilizabilidad **van en direcciones opuestas** en la cabeza de esta categoría.

> ✅ **CORRECCIÓN A UNA FUENTE SECUNDARIA, MEDIDA.** Un *write-up* de octubre de 2026 describía
> `open-legal-products/mike` como **AGPL-3.0**. **Es falso: su `LICENSE` son 1.082 B y es MIT**
> (`f938640f1f70`, leído byte a byte sobre `/HEAD/`), y la API de GitHub coincide. La diferencia no es
> cosmética: **AGPL habría excluido a Mike de cualquier entregable propietario, y MIT lo convierte en
> el mejor punto de partida permisivo de la categoría.** Tercer pase consecutivo de esta KB en que un
> *roundup* de proveedor se equivoca en la licencia del activo principal.

> ★★★ **DEFECTO DE LICENCIA Nº 14 PARA ESTA KB, Y ES EL MÁS GRAVE DEL PASE: EL MIT DE AGUAS ABAJO
> ES MÁS AMPLIO QUE EL GRANT DE AGUAS ARRIBA — Y LO DELATA SU PROPIA ATRIBUCIÓN.**
>
> `Vaquill-AI/courtlistener-mcp` mide **1.237 B**, unos **160 B por encima de la banda MIT** (medida
> este pase en **1.067–1.089 B sobre 9 muestras**). El motivo no es un MIT modificado: son **DOS
> líneas de copyright** que documentan la cadena del fork **dentro del propio fichero de licencia** —
> *Copyright (c) 2024 Travis Prall (original work, `Travis-Prall/court-listener-mcp`)* y *Copyright
> (c) 2026 Vaquill AI (modifications: BYOK auth, hosted endpoint, /health route, packaging)*.
>
> **Se siguió el puntero, que es lo que hay que hacer, y ahí está el problema.** El *upstream*
> `Travis-Prall/court-listener-mcp` está **VIVO** (14★, push 2026-11-26), la API de GitHub lo etiqueta
> **`NOASSERTION`**, y su `LICENSE.md` son **4.565 B** que dicen, en su primera línea:
> **`# PolyForm Noncommercial License 1.0.0`**. PolyForm NC permite obras derivadas **sólo para fines
> permitidos, y «permitido» es exclusivamente NO COMERCIAL**, además de obligar a transmitir los
> mismos términos a quien reciba el software. **Un derivado redistribuido bajo MIT —que autoriza
> expresamente el uso comercial y el sublicenciamiento— es, en sus propios términos, más amplio que lo
> que el upstream concede.**
>
> **OPERATIVO, SIN RODEOS: NO se usa `Vaquill-AI/courtlistener-mcp` en ningún entregable.** Para MCP
> sobre CourtListener hay dos sustitutos limpios y verificados en este mismo pase:
> `blakeox/courtlistener-mcp` (**MIT** 1.069 B `ae33d084484e`, 16★) y
> `cyanheads/courtlistener-mcp-server` (**Apache-2.0** 11.317 B `7915fc5b0477`). **No hay que
> renunciar a la capacidad; hay que cambiar de repo.**
>
> **LO QUE ESTO ENSEÑA, Y ES INCÓMODO: LA ATRIBUCIÓN BIEN HECHA ES LA QUE DELATA LA CADENA ROTA.** Si
> Vaquill hubiera escrito un MIT desnudo de una sola línea de copyright —1.070 B, dentro de la banda,
> invisible— **nadie habría encontrado nunca el upstream ni el conflicto**. Los 160 B de honradez son
> exactamente la prueba del defecto. De modo que la regla operativa **no cambia de signo, se agranda**:
> un MIT por encima de la banda **se LEE y luego SE SIGUE EL PUNTERO HASTA EL UPSTREAM Y SE LEE
> TAMBIÉN ÉSE**. Esto **refina la regla de `enterprise` 36** («lo único variable en MIT es la línea de
> copyright, así que el tamaño es función de la longitud del nombre del titular»): la variable también
> puede ser **el NÚMERO de titulares**, y entonces el tamaño no es una curiosidad métrica sino
> **el único indicio visible de que hay un grant anterior que puede contradecir al actual**.
>
> ⚠️ **Y DEJA UNA REGLA DURA SOBRE `NOASSERTION` EN ESTE VERTICAL.** En un solo pase, `NOASSERTION` en
> la API de GitHub ha escondido **tres familias de licencia distintas e incompatibles entre sí**:
> **AGPL-3.0** (`freelawproject/courtlistener`, 35.139 B), **PolyForm Noncommercial 1.0.0**
> (`Travis-Prall/court-listener-mcp`, 4.565 B) y **CC0-1.0** (`lawve-ai/awesome-legal-skills`,
> 19.122 B). **`NOASSERTION` NO significa «sin licencia» ni «formato raro»: es una moneda al aire entre
> copyleft fuerte, prohibición de uso comercial y dominio público.** En este vertical **se leen los
> bytes siempre, sin excepción.**

## 🆕 Pase 24 (2026-12-04) — el plano de la **ACCIÓN COLECTIVA**: el reclamante escribe código, el administrador no

> **Frontera declarada con el pase 19 (competencia).** El pase 19 cubrió la **detección** y el
> cumplimiento (cribado de cárteles, control de concentraciones) y registró que el organismo que
> detecta no puede abrir su código sin publicar un manual de evasión. Este plano es **el otro lado
> del mismo hecho**: la **reclamación agregada de daños** — quién puede demandar en nombre de un
> grupo, qué artefacto exige el tribunal, y quién cobra. Censo de solape anclado **antes** de buscar
> en la web: `class action` 0, `collective redress` 0, `representative action` 0, `2020/1828` 0,
> `litigation funding` 0, `antitrust damages` 0, `2014/104` 0, `Rule 23` 0, `acciones colectivas` 0,
> `ação civil pública` 0, `common fund` 0, `PACCAR` 0, `Merricks` 0. **Cero solape de vocabulario.**

### ⚠️ El censo ingenuo de este plano habría dado COBERTURA MASIVA donde hay CERO, y la causa es la peor de la flota

Cuarta trampa de homónimo consecutiva de la flota, y por primera vez **afecta a los DOS términos
centrales del plano a la vez**, porque ambos están construidos con las dos palabras más sobrecargadas
que existen en programación: `class` y `action`.

| Consulta (`search/repositories`) | Total | Aciertos reales **al muestrear** | Qué devuelve de verdad |
|---|---|---|---|
| `cy pres` | **920** | **0** | `cyber*`, **Cypress**, `cygwin`, `cypher`, `cyberverse` — el tokenizador trata `cy` como prefijo |
| `class certification` | **1229** | **0** | `spatie/ssl-certificate` (743★), PKI de Dogtag (517★), certificados de HackerRank |
| `damages based agreement` | 28 | **0** | volcados del *Google Analytics ToS* y ficheros de licencia sueltos |
| `funder return calculator` | 14 | **0** | calculadoras de **fondos de inversión** (mutual funds) de la India |
| `class action settlement` | 52 | ~12 | **aquí sí hay plano** — pero el hit más estrellado (98★) es el guion de *Bee Movie* |
| `collective redress` | 1 | **0** | una plataforma india de quejas municipales |
| `QDMTT`-equivalente de control → `proof_required` | — | — | sonda de control no ambigua: **sí** discrimina |

**`cy pres` es el caso más grave que ha medido la flota.** Es la doctrina que decide **a dónde va el
dinero que nadie reclama** — el término con más dinero asociado de todo el plano — y es
**literalmente invisible en GitHub**: 920 resultados, ninguno sobre la doctrina. Y
`class certification`, que es **la puerta procesal** de la que depende que un grupo exista o no,
devuelve librerías de certificados SSL.

> **Regla reforzada para la flota (confirma `retail` 23, `enterprise` 35 y 36, y las endurece):**
> cuando el término del plano está hecho de palabras que son **tipos o verbos del lenguaje**
> (`class`, `action`, `certificate`, `claim`, `fund`), el recuento no es ruidoso: es **inservible**.
> Hay que anclar sobre un término **que no exista en informática** (aquí `proof_required`,
> `opt-out notice`, `ação civil pública`) y **muestrear siempre, nunca contar**.

### ★★★ Los agentes reales del plano — y están TODOS del lado del RECLAMANTE

Verificados en este pase: URL re-resuelta con `git ls-remote` (el canal HTML da 403 por el proxy, no
404 — **un 403 del proxy no es un hallazgo de repo muerto**), licencia **leída byte a byte** por
`raw.githubusercontent.com` probando **diez** nombres de fichero
(`LICENSE`/`.md`/`.txt`, `LICENCE`, `LICENSE-MIT`, `COPYING`, `UNLICENSE`, `NOTICE`/`.txt`/`.md`).

| Agente / herramienta | Repo | Licencia **medida por bytes** | Región | ★ | Último push | Qué hace |
|---|---|---|---|---|---|---|
| class-action-finder | [`yingying-chu/class-action-finder`](https://github.com/yingying-chu/class-action-finder) | **MIT** (1.069 B, `bf084db9fe81`) | North America | 5 | 2026-10-20 | *Skill* para Claude/Codex/ChatGPT: rastrea el correo del usuario buscando avisos de *settlement* y cruza con convocatorias abiertas. **El activo permisivo más maduro del plano.** |
| ClaimScout | [`TheWiderLensInitiative/claimscout`](https://github.com/TheWiderLensInitiative/claimscout) | **Apache-2.0** (11.358 B, `cfc7749b96f6`) + **NOTICE** (1.685 B, `0944fddba963`) | Global | 0 | 2026-10-11 | Buscador autoalojado: servidor en el PC del usuario + app Android con escáner QR. **Su `NOTICE` es el hallazgo de licencia del pase (ver abajo).** |
| ClaimScout (sitio) | [`TheWiderLensInitiative/claimscout-site`](https://github.com/TheWiderLensInitiative/claimscout-site) | **Apache-2.0** (11.358 B, `cfc7749b96f6`) | Global | 0 | 2026-10-11 | Web del anterior. Mismo `sha` de licencia: **mismo titular, mismo fichero**. |
| Free Money Hunter AI | [`MoreSalamander/free-money-hunter`](https://github.com/MoreSalamander/free-money-hunter) | **Apache-2.0** (10.759 B, `665fc521add2` — **cuarta longitud distinta**, *grant* íntegro) | North America | 2 | 2026-08-07 | Agente que busca propiedad no reclamada, devoluciones de impuestos y *settlements*. |
| CLAIMR | [`atlassynapseai/CLAIMR`](https://github.com/atlassynapseai/CLAIMR) | **MIT** (1.073 B, `7bb1adb055a1`) | North America | 0 | 2026-05-22 | Recuperación automatizada de dinero para titulares de terrenos (*landowners*). |
| unclaimed | [`adityashashidhar55-cpu/unclaimed`](https://github.com/adityashashidhar55-cpu/unclaimed) | **MIT** (1.079 B, `31ef47969788`) | APAC | 1 | **2026-12-04** | Localiza dinero público al que el usuario tiene derecho y no reclama. **Push el día del pase.** |
| Virasat | [`usv240/virasat`](https://github.com/usv240/virasat) | **MIT** (1.065 B, `06eb3207dfda`) | APAC | 0 | 2026-09-22 | Búsqueda y reclamación de dinero no reclamado de una familia (India). |
| claimdb | [`sno2/claimdb`](https://github.com/sno2/claimdb) | **The Unlicense** (1.211 B, `7e12e5df4bae`) | North America | 0 | 🪦 2023-09-24 | *Scraper* de demandas colectivas. **Dominio público — la licencia más permisiva del plano — y está dormido desde hace ~3 años.** |
| Class-Action notice reader | [`deepank01/Class-Action-notice-reader-corporate-action-`](https://github.com/deepank01/Class-Action-notice-reader-corporate-action-) | ⚠️ **SIN FICHERO DE LICENCIA** (10 nombres probados) | APAC | 0 | 2026-10-13 | **Lee el AVISO de *settlement* y extrae sus términos clave.** Es el único que ataca el artefacto obligatorio — y no se puede redistribuir. |
| ClassActionLawsuit-Automation | [`Prem-ium/ClassActionLawsuit-Automation`](https://github.com/Prem-ium/ClassActionLawsuit-Automation) | ⚠️ **SIN FICHERO DE LICENCIA** | North America | 2 | 2025-04-01 | Envío automatizado de reclamaciones en Python. |
| settlecare | [`zapajono-rgb/settlecare`](https://github.com/zapajono-rgb/settlecare) | ⚠️ **SIN FICHERO DE LICENCIA** | **APAC (Australia)** | 0 | 2026-04-22 | Buscador **australiano** de *settlements*: elegibilidad en 6 pasos. **Único activo del plano anclado en APAC por jurisdicción.** |
| find-my-lost-money | [`ccokonkwojnr-hue/find-my-lost-money`](https://github.com/ccokonkwojnr-hue/find-my-lost-money) | ⚠️ **SIN FICHERO DE LICENCIA** | **EMEA (Reino Unido)** | 0 | 2026-05-21 | Buscador británico de dinero no reclamado sobre registros oficiales. |
| chariot-claims | [`bemall/chariot-claims`](https://github.com/bemall/chariot-claims) | ⚠️ **SIN FICHERO DE LICENCIA** | North America | 6 | 🪦 2025-08-05 | Sistema de **pago** de *settlements* de acción colectiva y masiva. El más estrellado del plano con función real. |
| claims-admin | [`adamtracyattorney/claims-admin`](https://github.com/adamtracyattorney/claims-admin) | ⚠️ **SIN FICHERO DE LICENCIA** | North America | 0 | 🪦 **2015-08-09** | **«Class Action Claims Administration Software Beta». EL ÚNICO REPO DEL LADO DEL ADMINISTRADOR QUE EXISTE EN GITHUB, Y LLEVA 11 AÑOS MUERTO.** |

**Son 14 filas porque hay 14 activos reales medidos, no porque el mínimo del brief sean 5.** De los
21 repos del plano barridos con el matcher completo, **13 no tienen NINGÚN fichero de licencia**.
Lo utilizable se reduce a **8 permisivos**: 4 MIT (1.065–1.079 B), 3 Apache-2.0 y 1 Unlicense.

### ★★★ El hallazgo central del plano, y **CORRIGE la regla de `enterprise` 36 en vez de repetirla**

`enterprise` 36 formuló, sobre el impuesto mínimo global: **«el artefacto obligatorio recluta a la
parte que debe PROCESARLO, no a la que debe presentarlo»** — HMRC publicó 10 repos Apache-2.0 para
ingerir la GIR, mientras los obligados a presentarla no publicaron nada utilizable.

**Este plano tiene exactamente la misma forma y el resultado es el OPUESTO.** Los artefactos de la
acción colectiva son tan obligatorios y tan estandarizados como la GIR: el **aviso de *opt-out***,
el **formulario de reclamación**, la **divulgación del financiador** y el **informe de
administración del *settlement***. Hay plazo, hay ámbito nacional, hay un tribunal que los aprueba.
Y la medición dice:

- **Lado del reclamante (el que presenta): 14 repos reales, 8 permisivos, 3 con push esta semana.**
- **Lado del administrador y del tribunal (el que procesa): CERO.** `settlement administrator claims
  processing` **0**, `claims administrator deduplication` **0**, `escheat unclaimed settlement`
  **0**, `litigation funding disclosure` **0**, `claimant onboarding KYC mass claim` **0**,
  `book building claimants` **0**. El único repo administrador que existe es de **agosto de 2015**.

> **FORMULACIÓN CORREGIDA PARA LA FLOTA — y es mejor porque explica los dos casos con una sola
> variable: EL ARTEFACTO OBLIGATORIO RECLUTA AL PROCESADOR *SOLO SI EL PROCESADOR RINDE CUENTAS
> PÚBLICAMENTE*.** No es «presentador contra procesador»: es **público contra privado**. HMRC y
> Skatteetaten construyen en abierto porque son administraciones con mandato legal, plazo y
> rendición de cuentas —y política de *coding in the open*—. El **administrador de un *settlement*
> es un proveedor privado al que se le paga por tramitar**, su ventaja competitiva *es* su
> tramitación, y **no publica una línea**. Mismo tipo de artefacto, mismo tipo de obligación,
> naturaleza del procesador distinta → oferta abierta invertida.

**Y el mecanismo económico cierra el argumento, porque está medido (ver `intel/trends.md` T119):**
el administrador cobra por tramitar, **no por maximizar reclamaciones**. La tasa de reclamación
mediana en *settlements* de consumo es de **~9 %** (informe del *staff* de la FTC, 2019 — **no se
localizó ninguna cifra de 2026**). El 91 % que nadie reclama no es un fallo del sistema para el
procesador: es el estado estacionario. **Por eso el código aparece en el lado del reclamante y solo
ahí** — es la única parte con un incentivo no atendido. Esto **confirma la regla de `retail` 23**
(el código aparece donde hay una **suma recuperable y computable** para quien reclama) y acota la de
`enterprise` 36 a su caso real: el procesador público.

## 🆕 Pase 25 (2026-12-05) — la capa agéntica del plano de la **SUCESIÓN**: el Estado publica el trámite, el particular no, y la *skill* que parece abierta es propietaria

**Verificación de este pase:** existencia y rama por `git ls-remote --symref` (22/22); licencia por
`raw.githubusercontent.com` con comprobación de `http_code`; identidad del texto de licencia por
hash invariante al replegado; realidad del código por `git clone --depth 1` y recuento de ficheros
de fuente. **`curl -sI https://github.com/<repo>` sigue siendo ciego aquí** (403 del proxy para
repos reales e inventados por igual).

### ★★★ Tier permisivo del plano — filas reales, todas verificadas hoy

| Agente / servicio | Repo | Rama | Licencia | Fuente | Qué resuelve del plano |
|---|---|---|---|---|---|
| Probate back office (CCD) | [`hmcts/probate-back-office`](https://github.com/hmcts/probate-back-office) | `master` | **MIT** (1.104 B → 1.020/`fe2a9817987f`) | **1.670 fich.** | el expediente de *grant of probate* de Inglaterra y Gales, en producción |
| Probate frontend | [`hmcts/probate-frontend`](https://github.com/hmcts/probate-frontend) | `master` | **MIT** | — | solicitud del ciudadano |
| Orquestador | [`hmcts/probate-orchestrator-service`](https://github.com/hmcts/probate-orchestrator-service) | `master` | **MIT** | — | coordina *submit* ↔ *back office* |
| Servicio de negocio | [`hmcts/probate-business-service`](https://github.com/hmcts/probate-business-service) | `master` | **MIT** | — | reglas de negocio y generación de documentos |
| Caveats | [`hmcts/probate-caveats-frontend`](https://github.com/hmcts/probate-caveats-frontend) | `master` | **MIT** | — | oposición registral (*caveat*) |
| Submit | [`hmcts/probate-submit-service`](https://github.com/hmcts/probate-submit-service) | `master` | **MIT** | — | persistencia de la solicitud |
| Commons | [`hmcts/probate-commons`](https://github.com/hmcts/probate-commons) | `master` | **MIT** | — | modelo compartido |
| *Dead man's switch* auto-hospedado | [`alpyxn/aeterna`](https://github.com/alpyxn/aeterna) | `main` | **GPL-3.0** (35.149 B) | 138 | 315★ — **el activo más estrellado del plano**; entrega diferida tras el fallecimiento |
| Planificador de fin de vida | [`w0rldart/lifebinder`](https://github.com/w0rldart/lifebinder) | `master` | **MIT** (1.081 B) | 60 | 45★ — *local-first* y cifrado; inventario y voluntades |
| Bóveda de patrimonio | [`slavhate/legacy-vault`](https://github.com/slavhate/legacy-vault) | `main` | **MIT** (1.082 B) | 18 | 14★ — bóveda cifrada auto-hospedada para datos financieros |
| Testamento cripto (DApp) | [`elgallodev/Ethernia`](https://github.com/elgallodev/Ethernia) | `main` | **MIT** (1.071 B) | 157 | sucesión de activos digitales on-chain |
| MCP — *heir search* | [`nbandan/heirpros-mcp`](https://github.com/nbandan/heirpros-mcp) | `main` | **MIT** (1.065 B) | 0 (plugin) | estima horas de búsqueda de herederos |
| MCP — **ITCMD brasileño** | [`emmiudos/mcp-itcmd-custas`](https://github.com/emmiudos/mcp-itcmd-custas) | `main` | **MIT** (1.067 B) | 1 | **único activo de código de LATAM en el plano** |
| MCP — EstateTrace | [`palunallc/mcp-server-estatetrace`](https://github.com/palunallc/mcp-server-estatetrace) | `main` | **MIT** (1.082 B) | 1 | rastreo de activos del causante |
| Biblioteca de *skills* | [`ThomasMoreAI/legal-skills-open`](https://github.com/ThomasMoreAI/legal-skills-open) | `main` | **Apache-2.0** | 41.766 fich. | **cobertura sucesoria medida: ver el desglose por jurisdicción abajo** |

**Las 14 filas de licencia MIT/Apache/GPL de arriba son las que Globant puede usar. Son 14 reales,
no rellenadas.**

### ★★★ `legal-skills-open` cubre la sucesión — y el reparto por jurisdicción está INVERTIDO respecto a lo que un *engagement* necesita

Medido **dentro del árbol clonado** (no por el README): 14 ficheros con `succession` en el nombre,
16 con `testament`, 73 con `estate`, 2 con `probate`.

| Región | Jurisdicciones con *skill* sucesoria | Densidad |
|---|---|---|
| **EMEA** | **DE** (`de/trusts-and-estates/`: 7 *skills* — `testament-auslegen-anfechten`, `testament-erbvertrag-gestalten`, `ehegattentestament-erbvertrag-bindung-pruefen`, `testamentsvollstreckung-fuehren`, `testamentsvollstrecker-kontrolle-haftung`, `testamentsvollstrecker-verguetung-pruefen`, `testament-pruefung`), **FR** (`notaire`: `succession.md`, `workflow-succession.md`, `declaration-succession-checklist.md`, `testament-olographe.md`, `abattements-succession-donation.json`), **LU** (4), **CH** (`notaire-cantonal`, `succession-reform-2023.md`), **EE** (1), **ES** (1: `es/family/skills/testamento-jaimebs2`), **IT** (1) | **ALTA** |
| **North America** | **US** únicamente: `us/trusts-and-estates/skills/last-will-and-testament`, `us/litigation/.../CRC-Title-7-Probate-Rules.md` (California), `us/real-estate/.../tx-probate.md` (Texas) | **BAJA (3)** |
| **APAC** | **NINGUNA** | **CERO** |
| **LATAM** | **NINGUNA** | **CERO** |

> **Alemania sola tiene más *skills* sucesorias (7) que todo el continente americano (3), y APAC y
> LATAM están a CERO en una biblioteca que se anuncia con 39 jurisdicciones.** Ése es el hueco más
> limpio y más barato de cerrar que este plano ofrece: el molde ya existe y es Apache-2.0.

### 🔴 La *skill* que PARECE abierta y es propietaria — **NO USAR**

| Repo | API de GitHub | Fichero `LICENSE` leído |
|---|---|---|
| [`DerechoVirtual/formularios-herencias-y-donaciones`](https://github.com/DerechoVirtual/formularios-herencias-y-donaciones) | `NOASSERTION` | **693 B: «Todos los derechos reservados»** |
| `…-demandas-2`, `…-actas-y-contratos`, `…-escritos-y-documentos` | `NOASSERTION` | mismo molde |

Los cuatro se empujaron el **2026-12-04**. Cubren litigio sucesorio español real (petición de
herencia, reclamación y reducción de legítima, nulidad de acta notarial, alimentos de legado) y
**prohíben expresamente copiar, modificar, redistribuir, sublicenciar y vender «el plugin o sus
skills, en todo o en parte», sin autorización escrita**, atados al servicio comercial
*Jurisprudenciator*. **Segunda ocurrencia en esta KB de un `NOASSERTION` genuinamente propietario
(la primera, pase 17): confirma la regla.**

### 🪦 Sin licencia — medidos, reales, e inusables tal cual

| Repo | ★ | Ficheros / fuente | Nota |
|---|---|---|---|
| [`premii/death-binder`](https://github.com/premii/death-binder) | 16 | **1 / 0** | sólo `README.md`: lista de comprobación de fin de vida. **Documento, no software** |
| [`maidirepelle/Successioni`](https://github.com/maidirepelle/Successioni) | 0 | 7 / 6 | **el único calculador de cuotas de legítima que se halló** (`motore.js`, `frazioni.js`), Italia, empujado 2026-11-30 |
| [`Elefantat/executor-101`](https://github.com/Elefantat/executor-101) | 0 | 4 / 4 | guía del albacea, **Australia** |
| [`dof-dss/nicts-probate-eligibility-checker`](https://github.com/dof-dss/nicts-probate-eligibility-checker) | 0 | 106 / 33 | **segundo Estado del plano (Irlanda del Norte) y éste NO pone licencia**; dormido desde 2022 |
| [`Lishhhh07/Estate-Vault`](https://github.com/Lishhhh07/Estate-Vault) | 0 | 138 / 116 | extrae activos de PDF de banco y seguro |
| [`triplee12/EstateTrust`](https://github.com/triplee12/EstateTrust) | 0 | 102 / 82 | planificación patrimonial |
| [`dougalbob/estate-tracking`](https://github.com/dougalbob/estate-tracking) | 0 | 144 / 93 | organizador de una sola herencia (Inglaterra) |
| [`siftikaur12/settle`](https://github.com/siftikaur12/settle) | 0 | 81 / 38 | agente ejecutor UK. **Su «`LICENSE` de 14 B» es el cuerpo `404: Not Found`** |
| [`biniama/…Succession-Law-of-Ethiopia`](https://github.com/biniama/Legal-Expert-System-on-Succession-Law-of-Ethiopia) | 1 | — | sistema experto, 2018 |

**Ocho de los nueve del lado del particular no tienen licencia. El lado del Estado (HMCTS) pone MIT
en los nueve repos vivos.** Ésa es la asimetría del plano, y está en `intel/trends.md` como `T125`.

## 🆕 Pase 26 (2026-12-05) — la capa agéntica del plano de la **INSOLVENCIA TRANSFRONTERIZA**: once servidores para preguntar «¿está insolvente?» y **uno solo** para responder «¿cuánto me toca?»

**Verificación de este pase:** existencia y rama por `git ls-remote -h` (**42/42 URLs vivas**) con
**CUATRO controles negativos inventados que dieron DEAD los cuatro**; licencia por lectura de bytes
desde `raw.githubusercontent.com` con `http_code` y `sha256` (**36 ficheros leídos, 7 ausencias
probadas**); **control positivo EXACTO antes de creer cualquier negativo** —`apache/.github` =
**11.357 B / `c71d239df917`**, idéntico al canónico heredado de `enterprise` 39 y `gaming` 38—; y
censo de virginidad con `grep -rwFio` sobre **20.209 líneas** con **atribución de todo no-cero**.
**Ninguna fecha legal de este pase es de primera mano** (ver el hueco de canal en `intel/trends.md`).

### 🔴 EL HALLAZGO DEL PLANO, Y ES ESTRUCTURAL: **el ecosistema abierto sirve al OBSERVADOR, no a la PARTE**

Este plano tiene dos lados y esta KB sólo tenía uno. `P18` (pase 13) cubrió **«¿está insolvente mi
contraparte?»** — vigilancia de registros. Lo que nadie había medido es el otro lado: **«soy
acreedor en un procedimiento abierto: presento mi crédito, lo discuten, y alguien calcula el
reparto»**. Medido hoy, la asimetría es casi total:

| Lado del plano | Qué hace | Repos medidos | Licencia |
|---|---|---|---|
| **OBSERVADOR** (vigila avisos ajenos) | «¿está X insolvente?» | **11 servidores MCP** (`insolvency MCP` = 21 total, 11 empujados desde el 2026-11-01) + **10 raspadores alemanes** + envoltorios de registro CZ/NL/UK | **abrumadoramente MIT** |
| **PARTE** (actúa en el procedimiento) | presentar el crédito, el reconocimiento, la **tabla de reparto** | **UNO en todo GitHub** | **MIT** |

⇒ **El trabajo que decide quién cobra —el registro de créditos y el reparto— tiene exactamente un
implementador abierto en el mundo. El trabajo de mirar desde fuera tiene once de este mes.**

### ★★★ ★ EL ACTIVO DEL PASE: `hasan-haitou` — el registro de créditos y la tabla de reparto, **MIT, 0★, empujado HOY**

[`Ordinarylawyer/hasan-haitou`](https://github.com/Ordinarylawyer/hasan-haitou) · rama `main` ·
**MIT** (1.071 B → **1.020 / `fe2a9817987f`**) · **0 ★** · `pushed_at` **2026-12-05**

Aplicación web japonesa que hace **gestión de créditos en la quiebra** (届出 presentación · 認否
reconocimiento/denegación · 確定 firmeza), produce el **破産債権者表** (*tabla de acreedores de la
quiebra* = el registro de créditos) y calcula las **tablas de reparto**: 最後配当 (final), 簡易配当
(simplificado, en sus tres variantes), 同意配当 (por acuerdo), 中間配当 (intermedio) y 追加配当
(adicional), más el **按分弁済 del art. 152** (pago a prorrata de los créditos contra la masa cuando
la masa es insuficiente). Está escrita **para que la use indistintamente el administrador concursal
(破産管財人) o el letrado de la administración de justicia (裁判所書記官)**.

**Por qué es el activo y no una curiosidad — tres propiedades medidas en el repo, no prometidas:**

1. **No puede exfiltrar el documento más sensible del plano, y lo demuestra con un test.** El
   registro de créditos contiene la identidad, el importe y **la cuenta bancaria** de cada acreedor.
   La respuesta de este repo es **arquitectónica, no contractual**: todo el cálculo y la generación
   de Excel ocurren en el navegador; el `index.html` lleva una **CSP con `connect-src 'none'`**; no
   usa CDN, ni fuentes externas, ni analítica, ni `localStorage`, ni *cookies*; la cuenta de abono
   se guarda sólo en el JSON y **no sale ni en la impresión ni en el Excel**. Y todo eso **está
   verificado por `tests/privacy.mjs` en CI**. ⇒ **Es el único activo de esta KB que convierte la
   confidencialidad en un invariante probado por una prueba automática en vez de en una cláusula.**
2. **Trae su propio razonamiento jurídico citado.** `docs/論点整理.md` lleva, punto por punto,
   conclusión + fundamento (artículo, jurisprudencia, doctrina) + estado; `docs/設例の計算過程.md`
   despliega **25 supuestos** con el orden de cálculo; y los valores esperados de esos 25 supuestos
   **están bajo test** (`node tests/run.mjs`). Las formas siguen el formulario de 野村剛司 *et al.*,
   «破産管財実践マニュアル».
3. **Declara lo que NO hace** (`論点整理` §8): no genera los datos de transferencia bancaria ni los
   documentos del acuerdo de reparto simplificado.

Única dependencia empaquetada: **JSZip 3.10.1 (MIT)**. Hermanos del mismo autor, mismo molde:
`saiken-haitou` (reparto en ejecución de créditos) y `kenu-haitou` (reparto en ejecución
inmobiliaria). ⇒ **Un profesional publicó la pieza que ningún Estado de los cuatro medidos publicó,
y nadie la ha encontrado: cero estrellas el día en que se empujó.**

### ★★★ Tier permisivo del plano — filas reales, todas verificadas hoy

| Agente / servicio | Repo | Rama | Licencia | ★ | Qué resuelve del plano |
|---|---|---|---|---|---|
| **Registro de créditos + tabla de reparto (JP)** | [`Ordinarylawyer/hasan-haitou`](https://github.com/Ordinarylawyer/hasan-haitou) | `main` | **MIT** (1.071 B → 1.020/`fe2a9817987f`) | 0 | **el lado PARTE del plano, entero** |
| Agente de liquidación concursal (CN) | [`Attorney-Zhang/china-bankruptcy-liquidation-agent`](https://github.com/Attorney-Zhang/china-bankruptcy-liquidation-agent) | `main` | **MIT** (1.081 B → constante) | 8 | liquidación concursal china; titular **persona física** (张浩男) |
| MCP — avisos de insolvencia FR (BODACC) | [`Marcoco27/sentinelle-creances-mcp`](https://github.com/Marcoco27/sentinelle-creances-mcp) | `main` | **MIT** (1.068 B → constante) | 0 | avisos BODACC por empresa |
| MCP — registros oficiales FR/UE | [`DataX-Oracles-MCP/datax-france-eu-mcp`](https://github.com/DataX-Oracles-MCP/datax-france-eu-mcp) | `main` | **MIT** (1.074 B → constante) | 1 | puente stdio sin dependencias |
| MCP — **The Gazette (registro público UK)** | [`pipeworx-io/mcp-uk-gazette`](https://github.com/pipeworx-io/mcp-uk-gazette) | `main` | **MIT** (1.070 B / `42501667035e`) | 0 | insolvencias y **peticiones de disolución** |
| MCP — subastas de liquidación UE | [`pipeworx-io/mcp-troostwijk`](https://github.com/pipeworx-io/mcp-troostwijk) | `main` | **MIT** (1.070 B / `42501667035e` — **idéntico byte a byte al anterior**) | 0 | realización de activos industriales |
| MCP — KYB 36 países | [`prometiam/prometiam-risk-mcp`](https://github.com/prometiam/prometiam-risk-mcp) | `main` | **MIT** (1.066 B → constante) | 0 | eventos societarios y registro oficial |
| MCP — verificación empresa FR | [`YILDIZ-TOLGA/verif-entreprise-mcp`](https://github.com/YILDIZ-TOLGA/verif-entreprise-mcp) | `main` | **MIT** (1.069 B → constante) | 0 | estado e insolvencia (BODACC) |
| MCP — riesgo de crédito UK | [`lorquaid/black-flag-alert-mcp`](https://github.com/lorquaid/black-flag-alert-mcp) | `main` | **MIT** (1.089 B → constante **sin línea de título**, ver `intel/trends.md` `T137`) | 0 | *R-Score* de empresa UK |
| Datos de registro para agentes | [`Nolpak14/getregdata`](https://github.com/Nolpak14/getregdata) | `master` | **MIT** (1.064 B → constante) | 8 | KYC/AML, UBO e insolvencia |
| *Due diligence* CZ/UE | [`martinhavel/cz-agents-mcp`](https://github.com/martinhavel/cz-agents-mcp) | `main` | **MIT** (1.069 B) | 6 | **ya en esta KB (pase 13)**: sanciones + ISIR |

**Son 11 filas reales con URL, rama, licencia leída por bytes y estrellas medidas hoy. No hay
ninguna fila de cabecera ni de ejemplo en esta tabla.**

### 🔴 Dos filas que parecen del tier permisivo y NO lo son

| Repo | ★ | Lo que dice la API | Lo que dicen los BYTES | Consecuencia |
|---|---|---|---|---|
| [`Justinjchen-Cornell/NPA-Investing-Agent`](https://github.com/Justinjchen-Cornell/NPA-Investing-Agent) | 3 | `CC-BY-4.0` | **18.657 B / `9ba9550ad484`**, primera línea «Attribution 4.0 International» | biblioteca de *skills* de activos deteriorados (46 capítulos, chino) bajo **licencia de CONTENIDO**: atribución obligatoria, **no hay concesión de patente ni de software** |
| [`GLICON/uk-sme-distress-ews`](https://github.com/GLICON/uk-sme-distress-ews) | 0 | `NOASSERTION` | **MIT íntegro + 231 B** que excluyen los DATOS (Companies House y The Gazette bajo **OGL v3.0**) | el código es MIT; **los datos NO**. La reserva es correcta y la API la castiga (ver `T136`) |

### 🪦 Capa agéntica: lo que el censo dice que NO existe

`insolvency agent LLM` **0** · `defect` → `insolvency court filing` **0** · `e-justice insolvency`
**0** · `insolvency interconnection` **0** · `proof of claim bankruptcy` **0** ·
`creditor claim register` **0** · `claims register insolvency` **1** · `insolvency ontology` **0** ·
`restructuring agent LLM` **8** (ninguno del procedimiento) · `creditor agent` **7** (ninguno del
procedimiento). ⇒ **No existe un agente del PROCEDIMIENTO. `hasan-haitou` no es un agente: es el
motor determinista que un agente debería llamar, y por eso es la pieza y no el competidor.**

## 🆕 Pase 27 (2026-12-06) — la capa agéntica del plano del **DESAHUCIO**: hay **un** agente desplegado en producción para el inquilino, y la licencia del plano la decide a quién rinde cuentas el que publica

**Verificación de este pase:** existencia y ramas por `git ls-remote -h` (**36/36 URLs vivas**) con
**CUATRO controles negativos inventados que dieron DEAD los cuatro**; licencia por lectura de bytes
desde `raw.githubusercontent.com` con `http_code`, `wc -c` y `sha256` (**29 cuerpos leídos, 12
ausencias probadas** con 7 nombres de fichero cada una **más un segundo control de ruta**, ver
`intel/trends.md` `T145`); **control positivo EXACTO antes de creer cualquier negativo** —
`apache/.github` = **11.357 B / `c71d239df917`**, idéntico al canónico de `gaming` 38, `enterprise`
39 y el pase 26 de esta KB, **y el control cazó un fallo de mi propio script** (`T143`)—; y censo de
virginidad con `grep -rwFio` sobre **21.073 líneas** con **atribución de todo no-cero**.
**Ninguna fecha legal de este pase es de primera mano**: seis URLs primarias probadas, seis HTTP 000.

### 🔴 EL HALLAZGO DEL PLANO, Y CORRIGE A ESTA KB: **la licencia sigue a la RENDICIÓN DE CUENTAS, no a la juridicidad de la capa**

`T40` de esta KB sostiene que «la licencia se degrada a medida que la capa se vuelve jurídica». Este
plano la invierte, y se puede medir porque los dos lados están publicados el mismo día por
organizaciones distintas:

| Capa | Publicador | Licencia medida | Lectura |
|---|---|---|---|
| **El formulario que entra en el juzgado** (máxima juridicidad) | **Suffolk LIT Lab**, clínica de facultad de Derecho | **MIT** en las 4 entrevistas de desahucio | su producto *es* ser copiado por otro juzgado |
| **Mapas, titularidad, cribas** (mínima juridicidad) | **JustFix**, organización de inquilinos de NYC | **GPL-3.0 / AGPL-3.0** en 5 de 6 repos | el copyleft es defensa contra el *landlord tech* |

⇒ **Pregunta operativa para cualquier engagement: ¿este publicador quiere ser COPIADO o quiere
EVITAR SER ENCERRADO? Lo primero da permisivo, lo segundo copyleft — y ocurre en la misma capa
jurídica del mismo plano.** Detalle y falsador en `intel/trends.md`, `T139`.

### ★★★ ★ EL ACTIVO DEL PASE: `tenantfirstaid` — el único agente de desahucio **en producción**, MIT, con CI/CD

[`codeforpdx/tenantfirstaid`](https://github.com/codeforpdx/tenantfirstaid) · rama `main` ·
**MIT** (**1.064 B / `eb548e556636`**) · **15 ★** · **21 forks** · `pushed_at` **2026-11-21** ·
creado 2025-05-03

*Chatbot* que da información jurídica sobre **vivienda y desahucio en Oregón**, y la propiedad que
lo separa de todo lo demás del plano: **está desplegado y servido al público en
`tenantfirstaid.com`**, con *badges* de **CI de PR y de CI/CD a producción** en el propio `README`
(12.783 B, leído hoy). No es una demo de *hackathon*: es un servicio vivo.

**Por qué es el activo — propiedades leídas en el repo, no prometidas:**

1. **Es un RAG jurídico con el modelo cambiado en caliente, y lo documenta.** El `README` dice
   literalmente que **«the chatbot now uses Google Gemini (previously OpenAI's ChatGPT)»** y describe
   la pieza como *«API calls to the chat LLM and RAG agent»*. ⇒ **El plano ya tiene un precedente de
   migración de proveedor de modelo en producción**, que es exactamente el riesgo que un cliente
   pregunta primero.
2. **Monorepo reproducible de verdad.** `mise` provisiona y fija toda la cadena (`uv` para el
   backend Python, `node`/`npm` para el frontend); los tipos del frontend **se generan desde los
   modelos Pydantic del backend** (`src/types/models.ts`) y desde un **catálogo de derivaciones
   validado** (`src/generated/referrals.ts`). ⇒ **Un catálogo de derivación a recursos de ayuda
   legal, validado y tipado, es una pieza reutilizable por sí sola en cualquier jurisdicción.**
3. **El lint y el typecheck se ejecutan contra la imagen de CI**, no contra el `node_modules` local
   (`mise run lint --container`), **para que el error local coincida con el de CI**.
4. **Organización ya validada por esta KB.** `codeforpdx` es la misma que publica
   `recordexpungPDX`, que esta KB ya tabula (MIT, 1.052 B, 56★). ⇒ **Repo NUEVO de un publicador
   CONOCIDO y ya medido: es el puente entre la cancelación de antecedentes y el desahucio, los dos
   planos de alto volumen del acceso a la justicia en EE. UU.**

⚠️ **Límite declarado:** la capa sustantiva es **derecho de Oregón** (ORS cap. 90). Se trasplanta la
arquitectura —RAG + catálogo de derivaciones tipado + CI a producción—, **no las reglas**.

### ★★★ Tier permisivo del plano — filas reales, todas verificadas hoy

| Agente / pieza | Repo | Rama | Licencia (bytes) | ★ | Qué resuelve del plano |
|---|---|---|---|---|---|
| **Agente de desahucio en producción (Oregón)** | [`codeforpdx/tenantfirstaid`](https://github.com/codeforpdx/tenantfirstaid) | `main` | **MIT** (1.064 B / `eb548e556636`) | **15** | **el único agente del plano servido al público** |
| Memorándum previo al juicio de desahucio (MA) | [`SuffolkLITLab/docassemble-MATenantEvictionPretrialMemo`](https://github.com/SuffolkLITLab/docassemble-MATenantEvictionPretrialMemo) | `main` | **MIT** (1.079 B / `8f5e2abfb312`) | 2 | el escrito que fija los hechos antes de la vista · **empujado 2026-12-01** |
| Moción de suspensión del desahucio (MA) | [`SuffolkLITLab/docassemble-MotionToStayEviction`](https://github.com/SuffolkLITLab/docassemble-MotionToStayEviction) | `main` | **MIT** (1.078 B / `307325c41008`) | 2 | para el Tribunal de Apelación de Massachusetts |
| Sellado del expediente de desahucio (MA) | [`SuffolkLITLab/docassemble-MAPetitionToSealEviction`](https://github.com/SuffolkLITLab/docassemble-MAPetitionToSealEviction) | `main` | **MIT** (1.073 B / `e181dea1cb16`) | 0 | **borra el antecedente**, que es lo que impide realquilar |
| Registro de búsqueda de vivienda | [`SuffolkLITLab/docassemble-HousingSearchLog`](https://github.com/SuffolkLITLab/docassemble-HousingSearchLog) | `main` | **MIT** (1.076 B / `9e662e3f3d11`) | 0 | prueba documental de la búsqueda |
| **Contenido jurídico reutilizable (EN/ES), por directorio** | [`lobojoel2003/Tenantkit`](https://github.com/lobojoel2003/Tenantkit) | `main` | **CC-BY-4.0** en `content/` (17.848 B / `0e0ca3e29ccd`) · **AGPL-3.0** el código (34.523 B / `8486a10c4393`) | 0 | reglas, cartas y plazos — **la parte CC-BY sí es adoptable**, ver `T144` |
| **66 *skills* de práctica jurídica alemana** | [`borghei/AI-Skills-German-Law`](https://github.com/borghei/AI-Skills-German-Law) | `main` | **Apache-2.0 O MIT, a elección** (selector 446 B / `0a90be9d0c4e`; cuerpos 10.731 B y 1.075 B) | **70** | la API dice `NOASSERTION` y **es el repo más permisivo del pase**, ver `T142` |
| Calculadora de plazos de desistimiento (DACH) | [`DACHDigitalwerk/mietvertrag-kuendigung-uebergabeprotokoll-dach`](https://github.com/DACHDigitalwerk/mietvertrag-kuendigung-uebergabeprotokoll-dach) | `main` | **MIT** (1.073 B / `19f8419310b1`) | 0 | plazos del **§ 573c BGB** + protocolo de entrega |
| Comentario a la LAU española | [`LexaurinTheDog/Komentar-ES-LAU-29-1994`](https://github.com/LexaurinTheDog/Komentar-ES-LAU-29-1994) | `main` | **Apache-2.0** (11.346 B / `78e30c388f94`, `APPENDIX`=1) | 0 | corpus citable de la Ley 29/1994 |
| Mapa de vivienda de España (incl. desahucios) | [`pedri77/mapa-vivienda-espana`](https://github.com/pedri77/mapa-vivienda-espana) | `main` | **MIT** (1.067 B / `bc8cfa6c07f7`) | 1 | **empujado 2026-12-05** |
| Raspador del RTB irlandés | [`extendedppr/rtb-scraper`](https://github.com/extendedppr/rtb-scraper) | `main` | **MIT** (1.043 B / `1b76d843de89`, **sin línea de título y sin titular**) | 0 | Residential Tenancies Board (IE) |
| *Dashboard* de prevención de desahucios | [`cofundable/eviction-prevention`](https://github.com/cofundable/eviction-prevention) | `main` | **MIT** (1.067 B / `79d93a9e2f11`) | 1 | patrones de desahucio para intervención temprana |
| Generador de contrato AST (UK) | [`nizamanimohammadimadudin-web/uk-tenancy-agreement-generator`](https://github.com/nizamanimohammadimadudin-web/uk-tenancy-agreement-generator) | `main` | **MIT** (1.085 B / `a8293c456325`) | 0 | lo **único** que devuelve el token británico, y es pre-contractual |

**Son 13 filas reales con URL, rama, licencia leída por bytes hoy y estrellas medidas hoy. No hay
ninguna fila de cabecera ni de ejemplo en esta tabla.**

### 🔴 Tres filas que parecen del tier permisivo y NO lo son

| Repo | ★ | Lo que dice la API | Lo que dicen los BYTES | Consecuencia |
|---|---|---|---|---|
| [`tobyf99/docassemble-fairscreening`](https://github.com/tobyf99/docassemble-fairscreening) | 4 | `NOASSERTION` | **`LICENSE` de 3 B: la palabra `MIT`, sin salto final** (`e5dcffe836b6`) | **no hay concesión**: ni permiso, ni renuncia de garantía, ni titular. Es una etiqueta. **Pide la licencia al autor antes de usarlo** (`T141`) |
| [`JustFixNYC/who-owns-what`](https://github.com/JustFixNYC/who-owns-what) | **219** | `GPL-3.0` | **confirmado: `LICENSE.md` 34.494 B / `198fa22b0f27`** | la pieza más estrellada del plano es **copyleft fuerte**: se consulta y se cita, **no se empaqueta** |
| [`evictionresearch/extract-text`](https://github.com/evictionresearch/extract-text) | 0 | `AGPL-3.0` | **confirmado: 34.523 B / `8486a10c4393`** | extrae texto de **imágenes de expedientes** de desahucio (creado 2026-10-20, empujado **2026-12-02**): AGPL ⇒ si lo sirves como web, publicas tu fuente |

### 🪦 Capa agéntica: lo que el censo dice que NO existe

`rent arrears early warning` **0** · `eviction diversion` **3** (ninguno del procedimiento) ·
`eviction MCP` **18** (**ninguno de vivienda**: todos de caché) · `section 21 notice` **8** (cero de
desahucio) · `possession claim` **39** (cero de desahucio) · `algorithmic rent pricing` **65** (cero
sobre fijación algorítmica de renta; ML de bicicletas y de crédito). ⇒ **No existe servidor MCP de
este plano, no existe motor de causas tasadas del régimen inglés post-Section-21, y no existe
alerta temprana de impago doméstico aunque la UE la nombre como instrumento.** ⚠️ **Y OJO AL CENSO
POR TOKEN: `eviction` da 4.005 repos y 11 de los 12 primeros son desalojo de CACHÉ. Censa siempre
con calificador jurídico (ver `T140`).**

## 🆕 Pase 28 (2026-12-06) — la capa agéntica del plano de la **OBLIGACIÓN DE ALIMENTOS**: la ley publica una **fórmula aritmética** y la capa agéntica la implementa en **tres jurisdicciones de más de cincuenta**

**Por qué este plano.** Elegido por censo de ancla **antes** de tocar la web, con `grep -rwF` sobre
los 8 ficheros: de 23 anclas de derecho de familia, **20 daban CERO** — `patria potestad` 0,
`régimen de visitas` 0, `visitation` 0, `parental responsibility` 0, `child custody` 0,
`manutención` 0, `pensión` 0, `Brussels II` 0, `Hague Convention` 0, `abducción` 0, `sustracción` 0,
`matrimonio` 0, `marriage` 0, `conyugal` 0, `domestic violence` 0, `protective order` 0,
`orden de protección` 0, `child support` 0, `online dispute resolution` 0, `poder notarial` 0.

⚠️ **Y el falso positivo que casi me hace descartar el plano: `custodia` daba 30 hits.** Los abrí uno
a uno antes de concluir: **los 30 son «cadena de custodia»** del plano de la PRUEBA (pases 22 y
siguientes) y de `hmcts/darts-api`. **Cero son custodia de menores.** Igual que los 4 de `divorcio` y
los 10 de `menores`, que son los artefactos de tribunal de `hmcts`/`ministryofjustice` tabulados en
el pase 14 **como sistemas de tribunal, nunca como el plano sustantivo**. ⇒ **CENSAR NO ES CONTAR:
ES CONTAR Y LUEGO LEER LOS HITS.** Cuarta confirmación del método en esta KB.

**Lo que hace único a este plano, y es la razón de que valga un pase entero:** en casi todos los
planos anteriores la obligación jurídica era un deber de conducta que había que interpretar. **Aquí
el Estado publica una FÓRMULA ARITMÉTICA** —las *guidelines* de alimentos de cada estado de EE. UU.,
la fórmula del Child Maintenance Service británico, los porcentajes de los códigos
latinoamericanos—. Es el caso en que **el open source debería existir por construcción**. Se midió
cuánto existe.

### Los ocho agentes del plano, verificados por dos canales

Licencias **leídas por bytes** sobre `raw.githubusercontent.com/<slug>/HEAD/<fichero>` con
`wc -c` + `sha256sum`, y existencia por `git ls-remote` con control negativo.

| Agente | Repo | Licencia (bytes + `sha256`) | ★ | `pushed` | Región | Qué hace |
|---|---|---|---|---|---|---|
| **CLARA** | [LemmaLegalConsulting/CLARA](https://github.com/LemmaLegalConsulting/CLARA) | **MIT** · 1.091 B `b19d2bd3a5c6` | 2 | **2026-12-06** | North America | Asistente de redacción de litigio de **Cleveland Legal Aid**, con funciones agénticas. La pieza permisiva más viva del plano: empujada el día de este pase. |
| **Legal-Aid-Eligibility-Agent** | [infinitule/Legal-Aid-Eligibility-Agent](https://github.com/infinitule/Legal-Aid-Eligibility-Agent) | **MIT** · 1.102 B `f6f394f87475` | 2 | 2026-07-26 | APAC | Agente **offline** de cribado de elegibilidad de asistencia jurídica gratuita (NALSA / Legal Services Authorities, India). |
| **familia-pro** | [neimaciel/familia-pro](https://github.com/neimaciel/familia-pro) | **MIT** · 1.067 B `bfdf6e17e6fd` | 1 | 2026-07-02 | LATAM | *Direito de família* brasileño: divorcio (*cartório* contra *juízo*) y **alimentos con planilla**. **El único artefacto permisivo de LATAM en este plano.** |
| **divorce-ct** | [sboghossian/divorce-ct](https://github.com/sboghossian/divorce-ct) | 🔴 **AGPL-3.0** · 34.523 B `0d96a4ff68ad` | 1 | 2026-06-30 | North America | Asistente guiado de divorcio de **Connecticut**, nueve modos. Copyleft fuerte: inservible para un *build* propietario. |
| **Family-Judgment-Agent** | [Maryam024/Family-Judgment-Agent](https://github.com/Maryam024/Family-Judgment-Agent) | ⛔ **SIN LICENCIA** | 2 | 2026-08-17 | APAC | RAG de precedentes de derecho de familia **paquistaní** con generación de borradores. |
| **marriage_agent** | [6zhenpi/marriage_agent](https://github.com/6zhenpi/marriage_agent) | ⛔ **SIN LICENCIA** | 1 | 2026-04-30 | APAC | *Fayuantong*: RAG de derecho matrimonial y de familia **chino** sobre Chroma. |
| **custody-ai-assistant** | [kimberly-smart/custody-ai-assistant](https://github.com/kimberly-smart/custody-ai-assistant) | ⛔ **SIN LICENCIA** | 0 | 2026-06-24 | North America | Asistente de co-parentalidad que revisa acuerdos de custodia. |
| **formularios-familia-y-divorcio** | [DerechoVirtual/formularios-familia-y-divorcio](https://github.com/DerechoVirtual/formularios-familia-y-divorcio) | ⛔ **PROPIETARIA** · 693 B `34ebfd7bfc10` | 0 | 2026-12-04 | EMEA | Formularios de separación, divorcio y medidas de **España**. «Todos los derechos reservados», atado al servicio comercial *Jurisprudenciator*. **NO USAR.** |

**8 filas, 8 repos reales, 3 permisivos (MIT), 1 copyleft, 3 sin licencia, 1 propietaria declarada.**
Las cuatro regiones están representadas y **ninguna fila es de relleno**.

### 🥇 El titular del pase: la fórmula existe, la implementación cubre dos jurisdicciones

De las piezas que de verdad **calculan** la obligación (no las que redactan ni las que buscan
precedente), **el inventario permisivo mundial del plano es éste**:

- [JJWren/FairShare](https://github.com/JJWren/FairShare) — **Apache-2.0**, 11.344 B
  `f844b0c10596`, `APPENDIX` = 1. ★2. Cubre **Alabama (formularios CS-42 / CS-42-S) y Oregón
  (OAR 137-050)**, y su README declara que contrasta la salida **línea por línea contra el
  formulario oficial**. **Dos jurisdicciones.**
- [mbeznoshchenko78/Child-support-georgia-2026](https://github.com/mbeznoshchenko78/Child-support-georgia-2026)
  — **MIT**, 1.073 B `62709a88ce7d`. ★0. **Y su propio autor declara que NO es la calculadora
  oficial de la comisión de Georgia y que no produce una hoja presentable ante el tribunal.**
- [SuffolkLITLab/docassemble-MATC1ADivorceJointPetition](https://github.com/SuffolkLITLab/docassemble-MATC1ADivorceJointPetition)
  — **MIT**, 1.061 B `8b4247359201`. Petición conjunta 1A de **Massachusetts**, y **sí incluye la
  hoja de cálculo de alimentos** entre los anexos cuando hay hijos.

⇒ ***!!! **TRES jurisdicciones con implementación permisiva (Alabama, Oregón, Massachusetts) y una
cuarta sólo como estimador no presentable (Georgia), frente a más de CINCUENTA jurisdicciones
estadounidenses que publican una fórmula obligatoria.** La oferta no es que falte: es que existe y
**no escala**, porque cada jurisdicción reescribe la aritmética y nadie ha publicado el motor
parametrizado. **Ésta es la nominación de producto del pase y está en la Receta `P100`** !!!***

⛔ **Y los que NO se tabulan, declarados:** `tlfjar/childsupportcalculator` (Arkansas) está **VIVO**
por `ls-remote` pero **SIN LICENCIA** y sin empujar desde **2022-08-30** 🪦;
`NCB-git/support-calculator` **declara en su propio README que no usa las tablas oficiales**;
`bryndukes/ChildMaintenanceCalculator` ★0 sin licencia, parado desde 2022-12-08;
`mjquinlan2000/child-support`, `richardthorek/CCS-Calculator` (**archivado**) y
`taspeotis/mychildcaresubsidy.au` sin licencia. **Y `vectorforge21/sg-parenting-costs`
(Singapur), que apareció en resultados de búsqueda web, NO EXISTE**: `search/repositories` 422 y
`git ls-remote` AUSENTE, con control negativo correcto.

### 🆕 Regla de método que este pase deja escrita: **un contador medido sobre una muestra filtrada no es un contador**

El pase 25 de esta KB publicó «**los cuatro repos de `DerechoVirtual`**» y, en
`verticals/solutions.md`, «**4 son los `DerechoVirtual` propietarios**». **El dueño tiene 176
repos.** El pase 25 midió los que devolvía su consulta —`testamento+herencia`, que da 6— y escribió
el número de la consulta como si fuera el número del dueño. De los 100 servidos (hay corte),
**nueve están en este plano**, uno de ellos llamado literalmente
`formularios-hijos-custodia-y-alimentos`.

**La lección no es sobre ese publicador, es sobre el método, y es la misma que `gaming` 40 tuvo que
aplicar a sus series `T` y `Receta`:** un contador se mide **sobre el universo que se va a nombrar**,
no sobre la muestra que devolvió la consulta. Si vas a escribir «el dueño tiene N», la consulta es
`user:<dueño>`, y **hay que comparar `items` con `total_count` para detectar el corte de 100**.
Ver `T155`.

**Contadores siguientes libres tras este pase: pase 29, `T157`, ordinal 95, `P105`.**


## 🆕 PASE 29 (2026-12-07) — el pase en que **el canal de verificación se rompió, el sustituto resultó MÁS fuerte, y un repo «legal LATAM» de 38★ resultó ser un cebo de malware**

Tres resultados, y el orden importa porque el primero condiciona a los otros dos.

### 1. 🔴 **Me fabriqué un falso negativo de canal, y `P24` lo cazó antes de que entrara en la KB** — el canal `raw` está VIVO

Esto es un resultado sobre **mi propio método**, y se publica porque el error estuvo a punto de
escribirse como hallazgo.

**Lo que hice mal.** Sondeé la licencia con
`raw.githubusercontent.com/<slug>/<rama>/<fichero>`, probando `main` y `master` como rama. **Ninguna
de las 18 sondas devolvió `200`**, y con `curl -sI github.com/<slug>` devolviendo `403` además,
la lectura inmediata —y equivocada— fue *«el canal de verificación de esta KB se ha cerrado»*.

**Lo que pasa de verdad.** La forma que esta KB tiene prescrita desde el pase 6 no lleva el nombre de
la rama, lleva **`/HEAD/`**. Resondeado con el par conocido-bueno / conocido-malo que exige `P24`:

| Sonda | HTTP | Lectura |
|---|---|---|
| `raw…/ykarapazar/fontes/HEAD/LICENSE` | ✅ **200** | **11.358 B** |
| `raw…/UpstageAI/korean-tax-mcp/HEAD/LICENSE` | ✅ **200** | **1.064 B** |
| `raw…/legaldatahunter/skills/HEAD/LICENSE` | ✅ **200** | 1.080 B |
| `raw…/hasanimer/karar-derlemeleri/HEAD/LICENSE` | **404** | **404 verdadero**: ese repo no tiene licencia |
| `raw…/ykarapazar/fontes/HEAD/NOSUCHFILE_XYZ` | **404** | control negativo correcto |
| `raw…/zzz-nonexistent-org-999/zzz-nope-999/HEAD/LICENSE` | **404** | control negativo correcto |

**El canal discrimina perfectamente. El roto era mi sonda, no el canal.** Y el `403` de
`curl -sI github.com` **no es noticia**: `repos/trending.md` lo lleva midiendo cinco pases
consecutivos — con este, **seis**. Presentarlo como novedad del pase 29 habría sido falso.

| Canal | Estado real hoy | Nota |
|---|---|---|
| `raw…/<slug>/HEAD/<fichero>` | 🟢 **VIVO**, oráculo positivo de licencia | **con `/HEAD/`**, nunca con `main`/`master` |
| `curl -sI github.com/<slug>` | 🔴 `403` de política | **sexto pase** consecutivo así; cero información |
| `gh api search/repositories -f q='repo:<slug>'` | 🟢 vivo | ★, SPDX, `pushed_at`, topics |
| `gh api repos/<o>/<n>` | 🔴 `403` | fuera del alcance de la sesión |
| `git ls-remote <url>` | 🟢 vivo | refs + **SHA de HEAD** |
| `git clone --depth 1` + `wc -c` | 🟢 vivo | **ve todos los ficheros de licencia a la vez** |

**🟢 Y el resultado útil, que sólo existe por haberme equivocado: ahora hay DOBLE CANAL concordante
para los bytes de licencia.** `clone + wc -c` y `raw/HEAD + wc -c` se midieron por separado y
**coinciden exactamente**: `fontes` 11.358 B por los dos, `korean-tax-mcp` 1.064 B por los dos. Las
cifras de licencia de este pase quedan corroboradas por dos canales independientes, que es más de lo
que tenía cualquier pase anterior.

**La aportación real al método, entonces, no es un canal nuevo sino una ampliación barata:** el
`clone --depth 1` **complementa** a `raw/HEAD` en el único punto en que `raw` es ciego — **cuando no
se sabe cómo se llama el fichero**. `raw` obliga a acertar el nombre (de ahí el barrido de 19 nombres
del pase 28 para encontrar `LICENCE.txt` en `dwp/cms-options`); el `clone` **lista el directorio y el
nombre aparece solo**, y por eso vio de una vez el **doble** `LICENSE-MIT` + `LICENSE-APACHE` de
`stetdoc`. Los dos canales, no uno en lugar del otro.

⚠️ **Regla que este pase añade a `P24`, y es la lección transferible:** cuando una sonda falla **en
bloque** (18 de 18), la primera hipótesis debe ser **la sonda**, no el mundo. Un canal realmente caído
y una sonda mal formada son indistinguibles sin el **control positivo**. El par conocido-bueno /
conocido-malo no es una formalidad: hoy fue la diferencia entre un hallazgo y una mentira.

### 2. 🟢 Dos divergencias API-vs-fichero este pase, y **las DOS en la dirección favorable**: la API SUBESTIMA la concesión

Esta KB lleva 28 pases documentando que la API de GitHub exagera o enmascara el copyleft. Hoy pasó lo
contrario, dos veces:

| Repo | `license.spdx_id` de la API | Lo que dice el fichero, leído | Por qué divergen |
|---|---|---|---|
| [clauseo-ai/stetdoc](https://github.com/clauseo-ai/stetdoc) | `Apache-2.0` | 🟢 **MIT OR Apache-2.0** (`LICENSE-MIT` 1.064 B **y** `LICENSE-APACHE` 10.834 B; `Cargo.toml:9`) | El clasificador elige **un** fichero. Ante el doble grant de la convención Rust, se queda con el más restrictivo de los dos y **descarta la opción MIT** |
| [Emet-afik/jewish-legal-assistant](https://github.com/Emet-afik/jewish-legal-assistant) | `NOASSERTION` | 🟢 **MIT** canónica (1.112 B) | El texto es MIT íntegra, pero lleva **una segunda línea de copyright** (`Portions Copyright (c) 2026 Skills IL (Yootech)`). Eso basta para que el clasificador no reconozca la plantilla y degrade a `NOASSERTION` |

⚠️ **Y por tanto hay que revisar la práctica del pase 5 sobre `NOASSERTION`.** Ese pase concluyó, con
razón, que `NOASSERTION` **no** equivale a «sin licencia». Hoy se añade el mecanismo concreto y el
coste: **`NOASSERTION` puede ser MIT íntegra con un titular de copyright de más**, y un filtro que
descarte `NOASSERTION` automáticamente **tira repos plenamente utilizables por Globant**. El fichero
manda; la API es una pista.

### 3. ⛔⛔ EL HALLAZGO QUE HAY QUE BLOQUEAR: `abogado-resp-chile-skill` — 38★, topics `legal-ai`, **y es un cebo de distribución de malware**

Lo encontró la búsqueda de `abogado ia`. Por metadatos es exactamente lo que esta KB lleva seis pases
buscando — la plaza de **Chile**:

- **Nombre:** `NyxAlongNymph49529/abogado-resp-chile-skill`
- **Descripción:** «Skill de IA para Claude y Gemini que orienta sobre derecho chileno y redacta borradores de escritos, recursos, cartas y reclamos. No reemplaza a un abogado…» — *incluye hasta el descargo de responsabilidad profesional correcto*
- **Topics:** `legal`, `legal-ai`, `derechos`, `derechos-humanos`, `claude-code-plugin`, `agent-skills`
- **38★**, creado 2026-11-23, `HTML`

**El repo entero son DOS ficheros y ninguno tiene nada que ver con derecho chileno:**

| Fichero | Bytes | Qué contiene de verdad |
|---|---|---|
| `initial.html` | 485 | **Código C++**, no HTML: un `main()` que mete `"README.md"`, `"CONTRIBUTING.md"`, `"SECURITY.md"` en un `vector<string>`, los ordena y los imprime. Señuelo sin función |
| `CONTRIBUTING.md` | 6.186 | **El cebo.** Insignias falsas (`Downloads 40K+`, `User Rating 4.8/5`, `Latest Version 3.2.0`), un botón «Download Latest Release» a un **acortador de enlaces**, e instrucciones: descargar, **extraer con la contraseña `respocket`**, y **«Run as Administrator»** |

🔴 **Y la señal que lo delata sin abrir nada: NO TIENE `README.md`.** El censo de URLs de este pase
sondeó `raw.githubusercontent.com/<slug>/HEAD/README.md` sobre los 16 repos nuevos: **15 devuelven
`200` y éste devuelve `404` — es el único**. Un repo cuya única documentación vive en
`CONTRIBUTING.md`, con el `README` ausente, es un repo **diseñado para que el visitante acabe en el
fichero equivocado**: GitHub no renderiza nada en la portada y el único texto que queda es el cebo.

`grep -ril 'chile|derecho|abogado|skill'` sobre el árbol de trabajo **no devuelve una sola
coincidencia**: los únicos aciertos están en `.git/config` y en los logs de refs, es decir **en el
nombre del repo, no en su contenido**. No hay `SKILL.md`, ni prompt, ni corpus, ni una línea sobre el
ordenamiento chileno.

**El patrón es el infostealer clásico:** archivo protegido con contraseña —la contraseña no protege al
usuario, **impide el escaneo antivirus**—, distribución por acortador, y elevación a Administrador
pedida en el paso 3. **No clonar, no descargar, no ejecutar.** Aquí se nombra para que pueda ser
bloqueado, y deliberadamente **sin reproducir el enlace de descarga**.

#### 🔴 Por qué esto es un hallazgo de KB y no una anécdota

**Cada señal en la que un ingestor automático confía estaba presente y era favorable:** nombre
vertical plausible, descripción profesional con descargo, topics correctos del dominio, 38★ (más que
`fontes`, `stetdoc`, `korean-tax-mcp` y `legalize-mx-mcp` **juntos** en el momento de medir), y
`created_at` reciente. El `P15` (gate de PERTINENCIA) de `compose/patterns.md` es exactamente el
control que lo detiene — y este pase prueba que **P15 no es opcional ni es higiene: es seguridad**.
Se amplía en el nuevo **P26**.

⚠️ **Y la consecuencia regional es la incómoda:** el hueco de cobertura legal abierta de **Chile**
sigue abierto. Si este repo se hubiera ingerido, la KB habría *declarado cerrada* una plaza que en
realidad no tiene nada, y además habría recomendado un cebo de malware a un engagement de LATAM. **Un
hueco declarado es información; un hueco tapado con basura es un pasivo.**

---

## 🧮 Pase 30 (2026-12-08) — los agentes del plano de la **CLÁUSULA ABUSIVA**, y por qué sólo uno de los doce es utilizable

**Método de esta tabla.** Dos canales, como manda el fichero: **API de búsqueda de GitHub**
(existencia, SPDX, ★, `archived`, `pushed_at`, rama) + **lectura byte a byte del `LICENSE`** en
`raw.githubusercontent.com` sobre **16 nombres × la rama por omisión**, y **ruta de control
`README.md` → 200 en cada ausencia que afirmo**. **17/17 URLs publicadas en este pase resuelven por
`git ls-remote --exit-code … HEAD`**, con **3 controles negativos frescos muertos**.

| Agente / repo | SPDX API | Licencia **leída en bytes** | ★ | `push` | Región | Qué hace y si entra en un *build* |
|---|---|---|---|---|---|---|
| [he-yufeng/ContractGuard](https://github.com/he-yufeng/ContractGuard) | `MIT` | 🟢 **MIT** · 1.066 B · `1a3a659f5188` (titular *Yufeng He*, 2026) | **154** | 2026-10-22 | Global | Agente que lee la letra pequeña y devuelve riesgos. **SÍ**, fijando *commit*. El techo permisivo del plano. |
| [k1lst1x/LexisGuide](https://github.com/k1lst1x/LexisGuide) | `MIT` | 🟢 **MIT** · 1.062 B · `c5402fa67e41` (titular *saint*, 2026) | 4 | 2026-12-05 | Global | Halla cláusulas injustas y las explica en llano. **SÍ con reservas**: 4★. |
| [tosdr/tosdr-android](https://github.com/tosdr/tosdr-android) | `MIT` | 🟢 **MIT** · 1.087 B · `9da739a5a351` (titular *Terms of Service; Didn't Read*, 2022) | 74 | 2025-03-30 | EMEA | Cliente de las valoraciones de ToS;DR. **SÍ** — única pieza permisiva de un ecosistema AGPL. |
| [MBadriNarayanan/TermsOfServiceClassification](https://github.com/MBadriNarayanan/TermsOfServiceClassification) | `Apache-2.0` | **Apache-2.0** · 11.357 B · `c71d239df917` | 0 | 2023-06-06 | APAC | Destilación en dos etapas sobre BERT para ToS injustos. **NO: `archived`.** |
| [ypanagis/uterms](https://github.com/ypanagis/uterms) | `MIT` | ⚠️ **MIT · 1.078 B · `4876b2ae2cbc`, titular de un TERCERO** (*Michael Rose*, tema Jekyll) | 1 | 2017-06-30 | EMEA | Resalta cláusulas potencialmente abusivas. **NO sin preguntar**: el grant cubre la plantilla. |
| [SirDann-sys/lupa-do-aluguel](https://github.com/SirDann-sys/lupa-do-aluguel) | `NOASSERTION` | ❌ **NEGATIVA EXPRESA** · 554 B · `58938fb355f5` — «Isto não é software de código aberto» | 0 | 2026-11-30 | LATAM | Cláusulas abusivas en alquiler (FastAPI + LLM). **NO. Prohibido por escrito.** |
| [Shervinrtd/Claudette-RAG](https://github.com/Shervinrtd/Claudette-RAG) | — | ❌ **sin fichero** (control `README.md` → 200) | 0 | 2026-11-24 | Global | Detección explicable con RAG sobre el corpus CLAUDETTE. **NO.** |
| [snthibaud/unfair-clause-search](https://github.com/snthibaud/unfair-clause-search) | — | ❌ **sin fichero** (control → 200) | 0 | 2026-10-26 | EMEA | Búsqueda semántica sobre el corpus CLAUDETTE. **NO.** |
| [elenamolino/unfair-terms-detector-app](https://github.com/elenamolino/unfair-terms-detector-app) | — | ❌ **sin fichero** (control → 200) | 1 | 2026-08-25 | EMEA | App web con BERT afinado sobre LexGLUE. **NO.** |
| [PlatRama/NLPUnfairToS](https://github.com/PlatRama/NLPUnfairToS) | — | ❌ **sin fichero** (control → 200) | 0 | 2026-05-11 | EMEA | LEGAL-BERT semisupervisado para ToS injustos. **NO.** |
| [jhondados/clausulas-abusivas](https://github.com/jhondados/clausulas-abusivas) | — | ❌ **sin fichero** (control → 200) | 1 | 2026-08-05 | LATAM | NLP de cláusulas abusivas en contratos de consumo (pt-BR). **NO.** |
| [KarenSaraiMoralesMontiel/contract_analysis](https://github.com/KarenSaraiMoralesMontiel/contract_analysis) | — | ❌ **sin fichero** (control → 200) | 0 | 2024-12-11 | LATAM | Análisis de los **contratos de adhesión del RPCA mexicano 2018-2024**. **NO** como código; **SÍ** como señal de que el dato oficial es explotable. |

**Saldo del plano: doce agentes reales, DOS utilizables** (`ContractGuard`, `LexisGuide`) **más uno
de ecosistema** (`tosdr-android`). **Nueve se caen por licencia, no por calidad**: ocho no traen
fichero y uno lo trae para prohibir. ⇒ **El cuello de botella de este plano es el grant, no el
modelo** — y es la quinta vez que esta KB lo mide en un plano distinto.

### 🔢 Y el censo que casi me hizo elegir mal el plano (vale más que la tabla)

Mi primer candidato fue **contratación pública**. Censo en castellano, antes de buscar:
`contratación pública` **0**, `licitación` 8, `impugnación` **0**, `recurso especial` **0**,
`contrato público` **0**, `bid protest` **0**, `public procurement` **0**. **Parecía virgen.**
Censadas las palabras **sueltas y los nombres propios**: `procurement` **38**, `OCDS` **25**,
`Prozorro` **11**, `tender` **22** — y el plano está **trabajado a fondo** (OpenProcurement, Prozorro,
`ocdskit`, `cardinal-rs`, con el adaptador OCDS como entregable ya identificado).

Peor aún: uno de esos aciertos es **el censo de una pasada anterior declarando `procurement` = 0.**
⇒ ***!!! Un censo de FRASE puede dar cero mientras cada una de sus palabras da alto. Y un censo
HEREDADO caduca: la frase «aquí no hay nada» envejece a «aquí no había nada el día que lo mediste».
CÉNSESE la frase, las palabras sueltas Y los NOMBRES PROPIOS del plano, y fechese todo censo que se
escriba. Me ahorró repetir un plano entero. !!!***

Se amplía en **`P108`**.

## 🆕 Pase 31 (2026-12-09) — los agentes del plano del **CANAL INTERNO DE DENUNCIA**: el primer plano de esta KB en que las cuatro regiones **no están de acuerdo en que el artefacto deba existir**, y donde **no hay una sola implementación permisiva**

> **Plano elegido y frontera declarada.** El pase 30 hizo **la cláusula abusiva**; los pases 23-29
> hicieron ejecución, acción colectiva, sucesión, insolvencia, desahucio, alimentos y fuente oficial.
> `whistleblow` / `denuncia` aparecían en esta KB **sólo como una fila de censo incidental** en
> `verticals/solutions.md:745`, y el propio fichero declaraba el hueco («daban 0 menciones en los 9
> ficheros antes de hoy»). **Este pase convierte ese hueco en el plano.** No repito el plano del
> pase 30.

### ⚖️ El deber, y la razón por la que este plano es distinto a los treinta anteriores

En los treinta planos anteriores la pregunta regional era *¿quién va por delante?*. Aquí la pregunta
es otra y es más incómoda: **¿debe existir el canal?** Tres regiones dicen que sí y lo imponen; una
—la mayor por facturación— **no lo obliga en absoluto y en cambio castiga que el canal se presente
como obligatorio**. El mismo software, configurado igual, es cumplimiento en tres regiones y
**superficie de sanción en la cuarta**.

| Región | ¿Canal interno obligatorio? | Instrumento | El deber real que se vende |
|---|---|---|---|
| EMEA | **SÍ** — ≥50 empleados (privado) + **todo** el sector público | Directiva (UE) 2019/1937 | Tener el canal, acusar recibo y responder en plazo |
| APAC | **SÍ** — >300 trabajadores (Japón) | 公益通報者保護法 reformada, **en vigor 2026-12-01** | **No represaliar: desde hace 8 días es DELITO** |
| LATAM | **SÍ** — empresas con CIPA (Brasil) | Lei 14.457/2022, art. 23 | Canal **con anonimato**, atado a la NR-1 |
| North America | **NO** — no hay mandato general federal | SEC Rule 21F-17 (prohibición de **impedir**) | **Que el canal no estorbe la vía al regulador** |

⚠️ **La consecuencia de producto, y es la frase que se le dice al cliente:** en EMEA/APAC/LATAM el
entregable es **el canal**; en North America el entregable es **la prueba de que el canal no bloquea
la salida al regulador**. Un «reporta internamente primero» embebido en el flujo es buena práctica
en tres regiones y **exactamente la conducta que la SEC ha sancionado 32 veces desde 2015**.

### 🏆 La capa agéntica/producto del plano — 9 artefactos reales, verificados uno por uno

Todas las cifras por `gh api search/repositories` el **2026-12-09T02:4xZ**; los bytes de licencia por
`raw.githubusercontent.com` **filtrando por HTTP 200 antes de medir**.

| Agente / producto | ★ | Licencia **declarada por la API** | Licencia **medida en el fichero** | Repo | Rama | Último push | Para qué sirve en el plano |
|---|---|---|---|---|---|---|---|
| **SecureDrop** | 3.904 | ⚠️ `NOASSERTION` | **AGPL-3.0 verbatim + 109 B de copyright antepuesto** (34.629 B) | [freedomofpress/securedrop](https://github.com/freedomofpress/securedrop) | `develop` | 2026-12-04 | Buzón anónimo sobre Tor. El más estrellado del plano, y su insignia **no dice su licencia** |
| **GlobaLeaks** | 1.535 | `AGPL-3.0` | **AGPL-3.0 + §7 ADDITIONAL TERMS** (41.172 B, +6.652 B) | [globaleaks/globaleaks-whistleblowing-software](https://github.com/globaleaks/globaleaks-whistleblowing-software) | `stable` | 2026-12-08 | **El «Odoo» del plano: existe.** Estándar de facto, multi-tenant, usado por reguladores |
| **SecureDrop Workstation** | 189 | `AGPL-3.0` | AGPL-3.0 **byte-idéntica al canónico** (34.520 B) | [freedomofpress/securedrop-workstation](https://github.com/freedomofpress/securedrop-workstation) | `main` | 2026-12-08 | Estación Qubes para que el receptor abra lo recibido sin infectarse |
| **Hush Line** | 140 | `AGPL-3.0` | AGPL-3.0 **byte-idéntica al canónico** (34.523 B) | [scidsg/hushline](https://github.com/scidsg/hushline) | `main` | 2026-12-08 | Línea de aviso cifrada E2E **para organizaciones e individuos**: el más cercano a PyME |
| **SecureDrop Client** | 59 | `AGPL-3.0` | ⚠️ **`/LICENSE` da 404** — el grant no está en la raíz | [freedomofpress/securedrop-client](https://github.com/freedomofpress/securedrop-client) | `main` | 2026-12-07 | GUI del periodista/instructor para triar denuncias |
| **OpenWhistle** | 11 | `GPL-3.0` | GPL-3.0 canónica (35.149 B / 5.644 pal. / 674 lín.) | [openwhistle/OpenWhistle](https://github.com/openwhistle/OpenWhistle) | `main` | 2026-12-08 | 🥇 **EL ÚNICO repo del mundo que nombra la Directiva 2019/1937 en su propia descripción** |
| **Verisphere** | 25 | `MIT` | MIT (1.072 B / 169 pal. / 21 lín.) | [mrhjayeed/verisphere](https://github.com/mrhjayeed/verisphere) | `main` | 2026-08-02 | ⚠️ Rendición de cuentas **cívica**, no corporativa. Creado 2026-07-30, push 2026-08-02: **3 días de vida** |
| **hinweis (DIHAG)** | **0** | **ninguna** | — | [DihagHOL/hinweis](https://github.com/DihagHOL/hinweis) | — | — | Canal E2E **según la HinSchG alemana**. Cero estrellas, cero licencia |
| **okfn-brasil/whistleblower** | 47 | ⚠️ `NOASSERTION` | — | [okfn-brasil/whistleblower](https://github.com/okfn-brasil/whistleblower) | `master` | 2018-09-18 | ⚠️ **ARCHIVADO** y además **no es un canal**: es un bot de Twitter que publica sospechas |

🔴🔴🔴 **EL HALLAZGO COMERCIAL DEL PLANO, Y ES UN CERO: NO HAY UNA SOLA IMPLEMENTACIÓN PERMISIVA DEL
ARTEFACTO OBLIGATORIO.** De los nueve artefactos, **seis son AGPL-3.0, uno es GPL-3.0, uno no tiene
licencia y uno está archivado**. Los dos únicos MIT del censo —`verisphere` (25★, 3 días de vida) y
`onymochat` (19★, MIT, último push **2021-10-16**)— **no son canales de cumplimiento**: son
herramientas cívicas y de mensajería. ⇒ ***!!! **UNA CONSULTORA NO PUEDE ENTREGAR ESTE ARTEFACTO
COMO PRODUCTO CERRADO. Las cuatro regiones obligan (o incentivan) a tener un canal, y el 100 % del
software que lo implementa de verdad es copyleft. La venta de este plano NO es licencia: es
despliegue, integración y la **prueba de cumplimiento**.*** !!!***

### 🔵 Los señuelos de este plano, y uno invierte la regla que `gaming` publicó ayer

Denominadores de `search/repositories` medidos el **2026-12-09T02:43Z**:

| Consulta | Repos | ¿Usable? | Qué ocupa realmente el token |
|---|---|---|---|
| `whistleblowing` | **307** | ✅ **limpio** | El producto. 4 de los 5 primeros son canales reales |
| `whistleblower` | 671 | ⚠️ mixto | 2º = `snowden-archive` (1.448★, **documentos, no software**); 3º = `Repello-AI/whistleblower` (180★) = **herramienta ofensiva de fuga de *system prompt*** |
| `whistleblow` | 568 | ⚠️ mixto | Igual que el anterior |
| `internal reporting channel` | **38** | ⛔ **SEÑUELO TOTAL** | **SDK de robótica FIRST Tech Challenge, un clon de GitHub docs, una página de retribución de Swedbank, un informe de fallos de Minecraft y *spam* de estudios de mercado. CERO canales.** |
| `ethics hotline` | **6** | ⛔ cementerio | 1★, 0★, 0★, 0★, 0★, 0★. **Ninguno con licencia**, varios sin descripción, y **dos casi duplicados del mismo autor** |
| `compliance hotline` | **3** | ⛔ cementerio | Una rueda de prensa del COVID en Kogi (Nigeria), un repo vacío y una línea de una universidad rusa |
| `2019/1937` | **9** | ✅ señal pura | El número de la Directiva |
| `whistleblowing directive` | **2** | ✅ señal pura | — |
| `Hinweisgebersystem` | **2** | ✅ señal pura | **Alemania entera**: OpenWhistle (11★) + un repo de 0★ |
| `vigil mechanism` | **6** | ✅ señal pura | El término del art. 177(9) de la Companies Act india |
| `grievance redressal` | **1.313** | ⛔ **SEÑUELO** | **Trabajos de clase**: quejas de residencia de estudiantes, Smart India Hackathon 2020, portales universitarios. **Ninguno es un canal societario** |
| `canal de denuncias` | 146 | ⛔ casi vacío | El 1º (7★) es **ESPAÑOL (RD-ley 8/2019) ⇒ EMEA, no LATAM**; el resto 2★,2★,1★,1★,1★ sin licencia, y dos son plataformas de violencia doméstica |
| `denuncia` | 3.005 | ⛔ señuelo | «Denuncia» en castellano/portugués es cualquier queja |
| `speak up` | 2.400 | ⛔ señuelo | Frase común |
| `secure drop` | 2.292 | ⛔ señuelo | Tokeniza a «subida de ficheros» |
| `anonymous reporting` | 1.404 | ⛔ señuelo | Genérico |
| `integrity line` | 375 | ⛔ señuelo | Genérico |
| `sapin II` | **0** | — | La ley francesa **no existe como token** |

⇒ ***!!! **EL PATRÓN, Y ES EL INVERSO DEL QUE `gaming` ANCLÓ EN SU CYCLE 44.** Allí la regla medida
fue: «los ACRÓNIMOS son todos señuelos y los TÉRMINOS DE ARTE COMPLETOS son limpios». **Aquí pasa lo
contrario: el término de arte completo del artefacto obligatorio (`internal reporting channel`, 38
repos) es un señuelo del 100 %, y lo limpio es el NOMBRE DE PRODUCTO (`whistleblowing`, 307) y el
NÚMERO DEL INSTRUMENTO (`2019/1937`, 9).** ⇒ **No existe UNA ley del vocabulario: existe una ley por
plano, y hay que medirla en cada uno. Las dos observaciones son correctas y se contradicen, lo que
refuta que cualquiera de las dos sea general.*** !!!***

🥇 **Y el cero más vendible del plano: el vocabulario del COMPRADOR está vacío.** El cliente no
compra un «whistleblowing framework»: compra una **«ethics hotline»** o una **«compliance
hotline»** — y esos dos nombres suman **9 repos, ninguno con licencia, ninguno con más de 1
estrella**. **El producto existe (307 repos) pero no bajo el nombre por el que se paga.**

### 🪦 Lo que busqué en este plano y NO encontré (hueco informado, no silencio)

1. ⚠️ **Chile (Ley 21.595 de delitos económicos) y México: NO MEDIDOS.** La búsqueda regional de
   LATAM devolvió **exclusivamente material de Brasil**; ni Chile ni México aparecieron. **Es un
   hueco declarado, no una ausencia probada**, y es el ítem más barato que dejo abierto.
2. ⚠️ **Oriente Medio y África: 13.º pase consecutivo sin cobertura** en esta KB.
3. ⚠️ **Corea del Sur y la India** tienen instrumento (vigil mechanism, art. 177(9)) pero **no medí
   su capa de producto más allá del denominador**.
4. ⚠️ **Ningún repo de este plano se ejecutó ni se leyó por dentro.** Todo se verificó por
   metadatos de la API y por bytes del fichero de licencia.

## 🆕 Pase 32 (2026-12-10) — los agentes del plano del **CONTROL DE CONFLICTO DE INTERESES**: hay **UN** agente publicado en el mundo para un deber que rige en las cuatro regiones, y lo mejor que hace es **negarse a dictar el veredicto**

**El deber es unánime y el artefacto está desatendido.** A diferencia del pase 31 —donde las cuatro
regiones discrepaban sobre si el canal de denuncia debía existir— aquí **las cuatro regiones y además
Oriente Medio imponen comprobar el conflicto antes de aceptar un asunto**. Nadie discute el deber. Lo
que divide a las jurisdicciones es **a quién se imputa el conflicto**, es decir **sobre qué conjunto hay
que buscar**, y ese es exactamente el parámetro que ninguna pieza abierta expone.

### La capa agéntica completa del plano: una pieza

| Agente | Repo | Licencia | Región | ★ | Qué hace y por qué importa |
|---|---|---|---|---|---|
| **Conflict-of-Interest Checker** (plugin de Claude Desktop) | [protomated/claude-conflict-of-interest-checker](https://github.com/protomated/claude-conflict-of-interest-checker) | **Apache-2.0** — pero el fichero mide 11.338 B y tiene el **§ 4(d) reescrito** (`T174`) | Global | 1 | Una sola *skill*, `/conflict-check`: coteja los nombres de las partes de un asunto nuevo contra la lista de clientes y asuntos del despacho resolviendo **apodos, variantes de sufijo societario y errores de escritura**, y devuelve un informe de **conflicto POSIBLE**. **Declara explícitamente que no exonera ni rechaza: la determinación la hace el abogado** |

🥇🥇🥇 **Y esa última frase es el hallazgo comercial del plano, no una nota al pie.** Su README dice
literal: *«Never clears or declines a matter; the attorney makes every conflict determination»*. ⇒ ***En
las ocho jurisdicciones medidas la determinación del conflicto es juicio profesional no delegable; en
Alemania el § 356 StGB la convierte en materia PENAL con pena de tres meses a cinco años, y de un año
como mínimo si se actúa de acuerdo con la contraparte. Un agente que «diera por limpio» un asunto
asumiría un deber que ninguna jurisdicción le permite sostener, y el único agente del mundo para este
deber está diseñado para no hacerlo.*** 📌 **Es la frontera de UPL dibujada DENTRO del artefacto, y es
el patrón que Globant debe copiar en cualquier agente de este plano.**

🔵 **La filosofía opuesta existe y no es utilizable:**
[itssaharsh/clearance](https://github.com/itssaharsh/clearance) (0★, **SIN FICHERO DE LICENCIA**: 404 en
`LICENSE`, `LICENSE.md`, `LICENSE.txt` y `COPYING`, y la API dice `NONE`) se describe como
*«Conflicts-of-interest gate for small law firms: the firm's history in FalkorDB, deterministic Cypher
verdicts, a gate that fails closed»* — **sí dicta veredicto y falla cerrado**. Arquitectura interesante
(grafo + Cypher determinista), **licencia inexistente**: no se puede construir encima.

### Los ocho instrumentos del deber, y los cinco dominios de búsqueda que generan

| Región · país | Instrumento | Dominio que hay que barrer | Sanción |
|---|---|---|---|
| North America | ABA Model Rules **1.7 / 1.9 / 1.10**; NYC Bar **Formal Opinion 2026-1** (pantalla del lateral); Texas Bar Journal, ene-2026 | **Todo el despacho (imputación)** + **re-barrido en cada contratación lateral** | Inhabilitación en el asunto, responsabilidad civil |
| EMEA · Reino Unido | **SRA Code 6.1** (interés propio, **sin excepción de consentimiento**) y **6.2** (entre clientes, dos excepciones estrechas) | Despacho **+ los intereses comerciales propios de la firma** | Disciplinario SRA / SDT |
| EMEA · Alemania | **§ 356 StGB *Parteiverrat*** (delito especial de abogado) | El abogado; el berufsrecht cubre al despacho | **3 meses – 5 años**; Abs. 2 **mínimo 1 año, *Verbrechen*** |
| APAC · Japón | **弁護士法 § 25**, nueve supuestos; disciplina § 57 | Despacho **+ CONSULTAS QUE NO LLEGARON A ENCARGO (§ 25.2)** | **Sin pena criminal**: disciplina del colegio + exclusión judicial de los actos |
| APAC · Corea | **변호사법 § 31** (수임제한); § 31-2 reformado por la Ley n.º 21857, promulgada 2026-08-04, **en vigor 2026-10-02** | **El abogado individual, NO el despacho** (Colegio de Seúl) | Disciplinario |
| LATAM · Brasil | **Código de Ética da OAB, art. 19 y 20** | Despacho **+ socios de cooperación permanente (aliados)** | Censura vía Estatuto |
| MEA · EAU | **Resolución del Consejo de Ministros n.º 9 de 2025**; **Decreto-Ley Federal 34/2022** | **El despacho como UNA SOLA ENTIDAD**, y el estándar es **prospectivo**: «posibilidad real de que surja un conflicto en el FUTURO» | Deber de rechazar el encargo |
| MEA · Arabia Saudí | Reglas de Conducta Profesional del Ministerio de Justicia | Despacho, con **consentimiento escrito** como excepción; 🔴 y una secundaria sostiene que **el conflicto CADUCA: 3 años / 5 años** (`3032-G2`) | Prohibición de actuar |

⇒ 🥇🥇 **CINCO DOMINIOS PARA UNA PREGUNTA.** Estados Unidos barre el despacho y lo re-barre al contratar;
Corea barre sólo al abogado y barrer el despacho **sobre-bloquea**; Japón exige un dominio **más ancho
que la cartera** (las consultas rechazadas); Reino Unido mete **el interés propio de la firma**; Brasil
mete **a los despachos aliados**; EAU añade un estándar **de futuro** que ningún cotejo de nombres puede
evaluar; y Arabia Saudí, si la secundaria acierta, añade **caducidad**. ***El mismo software con la misma
configuración es correcto en una jurisdicción y defectuoso en la siguiente, y el defecto va en los dos
sentidos: en Corea sobre-bloquea y en Japón sub-detecta.***

### El censo agéntico del plano, por consulta

| Consulta | Repos | Veredicto |
|---|---|---|
| `conflict check in:name,description` | **1.746** | ⛔ señuelo: conflictos de **fusión y dependencias** (top 6: SDK de robótica FTC, clon de GitHub docs, plugin Gradle de Android, panel de agentes, `pipenv-setup`, volcado de notas de versión) |
| `"conflicts of interest" law firm in:name,description` | **4** | ✅ la consulta útil — **ratio 436 : 1** frente a la anterior |
| `"ethical wall" in:name,description` | 21 | 🟡 7 reales; **6 de 0★ y 3 sin licencia** |
| `conflict-of-interest in:name` | 46 | 🟡 el primero es un detector de sesgo en artículos de prensa, no un despacho |
| `利益相反 in:name,description` | 21 | ⛔ **cero relevantes** en el top 8 por estrellas |
| `コンフリクトチェック` · `Parteiverrat` · `Interessenkollision` | **0 · 0 · 0** | 🔴🔴 el término japonés de producto y **el delito alemán** no existen en GitHub |
| `"lateral screening" in:name,description` | **0** | 🔴 la pantalla certificable de la Regla 1.10(a)(2) |
| `"conflict waiver"` · `"adverse party"` · `"new matter" conflict law firm` | **0 · 0 · 0** | 🔴 la dispensa, la contraparte y el disparador: ninguno |
| `"bar association" ethics` | **0** | 🔴 el regulador |
| `"private set intersection" in:name,description` | **211** | 🟢 el primitivo para preguntar **entre** despachos sin revelar cartera: abundante y maduro |

🔴 **CAPA AGÉNTICA DEDICADA: UNA PIEZA, 1★, y su propia licencia está parafraseada.** Compáralo con el
pase 31 (nueve artefactos, cero permisivos) y con el pase 28 (la fórmula aritmética implementada en tres
jurisdicciones de más de cincuenta): **este plano es el primero donde el PRIMITIVO está resuelto y
publicado con licencia permisiva de primer nivel, y lo que falta es el cableado al deber.**


## 🆕 PASE 33 (2026-12-10) — el plano del **DERECHO DE ACCESO (DSAR)**: ocho piezas agénticas verificadas, **ninguna por encima de 4★ salvo una con la licencia editada**, y el orquestador de referencia archivado

**Verificación de este pase:** doble canal, igual que los anteriores. (1) `search/repositories` de la API de
GitHub para existencia, `spdx_id`, estrellas, `archived`, `pushed_at` y **rama por defecto**; (2) lectura
**byte a byte** del fichero de licencia por `raw.githubusercontent.com/<slug>/HEAD/<fichero>`, con el residuo
de la igualdad MIT (`bytes − 1057 − bytes(titular)`) calculado para **los 13 MIT del plano**: **12 con residuo
0 y 1 con +170** (ver `3033-R2` en `agents/trending.md`). 🔴 **El HTML de `github.com` NO se usó: devuelve 403
del proxy para todo slug** y por tanto no distingue ausente de renombrado.

| Nombre | Repo | Licencia (leída) | País / región | Descripción | Stars | `archived` | Rama | Último push |
|--------|------|------------------|---------------|-------------|-------|-----------|------|-------------|
| **fides** (🪦 referencia histórica) | [ethyca/fides](https://github.com/ethyca/fides) | Apache-2.0 (11.357 B, **canónica**) | EE. UU. · North America | **El orquestador DSAR canónico del open source, Y ESTÁ ARCHIVADO.** *Privacy Engineering & Compliance Framework*: conectores a bases de datos dispares para ejecutar acceso y borrado bajo GDPR, CCPA y LGPD. 🔴 `archived: true` — **no es base de código viva; es la arquitectura de referencia y el punto de partida de un fork que alguien debe mantener.** | **484** | 🔴 **true** | `main` | 2026-08-06 |
| privacy-skills (⚠️ licencia editada) | [mukul975/Privacy-Data-Protection-Skills](https://github.com/mukul975/Privacy-Data-Protection-Skills) | ⚠️ **Apache-2.0 REESCRITA** (10.759 B ≠ 11.357) | n/d · Global | 282+ *skills* estructuradas de privacidad para agentes: GDPR, CCPA, EU AI Act, HIPAA, LGPD, PIPL, DPDP. **La pieza más estrellada del plano.** ⚠️ Tres ediciones en el texto operativo, una **en la cláusula de atribución § 4(d)**; APÉNDICE eliminado; titular `Copyright 2025 Mahipal` ≠ handle del propietario. Ver `3033-R3`. 🟡 Estrellas sin auditar (`3033-G5`). | **367** | false | `main` | 2026-03-16 |
| pipa-guard | [jjudop11/pipa-guard-public](https://github.com/jjudop11/pipa-guard-public) | MIT (1.065 B, residuo **0**) | Corea del Sur · APAC | **La pieza más interesante del plano y tiene 0★.** Plugin Java/Kotlin que inspecciona `Write`/`Edit` de Claude Code y `apply_patch` de Codex **contra las reglas coreanas de datos personales**, en el bucle del desarrollador. Es prevención en el commit, no auditoría a posteriori. | 0 | false | `main` | 2026-09-21 |
| pipa-graph-rag | [23tae/pipa-graph-rag](https://github.com/23tae/pipa-graph-rag) | ⚠️ **MIT + grant partido** (1.238 B, residuo **+170**) | Corea del Sur · APAC | Graph RAG sobre la **개인정보 보호법** (Ley de Protección de Datos Personales). ⚠️ **La licencia MIT cubre SÓLO EL CÓDIGO**: un añadido de 170 B en coreano excluye el texto normativo del 법제처. **El corpus NO es redistribuible con el repo.** Ver `3033-R2`. | 0 | false | `main` | 2026-11-09 |
| elabftw-gdpr | [harrytyp/elabftw-gdpr](https://github.com/harrytyp/elabftw-gdpr) | MIT (1.060 B, titular **TUM**, residuo **0**) | Alemania · EMEA | CLI que **contesta DSARs reales sobre una plataforma en producción** (eLabFTW, 1.513★ AGPL-3.0). Procedencia institucional: **Technische Universität München**. El único caso medido del plano en que la herramienta de acceso se acopla a un sistema vertical existente. | 4 | false | `main` | 2026-11-23 |
| dpdp-interop-spec | [tsi-coop/dpdp-interop-spec](https://github.com/tsi-coop/dpdp-interop-spec) | Apache-2.0 (11.372 B) | India · APAC | Protocolo de **interoperabilidad entre *Consent Managers*** del DPDP indio. 🥇 **Se publica 18 meses ANTES de que la obligación entre en vigor** (derechos del titular: **13-05-2027**; registro de *Consent Managers*: 13-11-2026). Construir contra el calendario, no contra el presente. | 0 | false | `main` | 2026-12-02 |
| privacy-compliance MCP | [itssaeedyari/mcp-server-privacy-compliance-assistant](https://github.com/itssaeedyari/mcp-server-privacy-compliance-assistant) | Apache-2.0 (11.358 B) | n/d · Global | Servidor MCP multi-región: GDPR, UK GDPR, CCPA/CPRA y leyes estatales de EE. UU., LGPD, PIPL, DPDP. 🔵 Su propio README fija la frontera: «*operational guidance, **not legal advice***» — el límite de UPL declarado por el autor, igual que el agente del pase 32. ⚠️ Rama por defecto **`develop`**, no `main`. | 0 | false | ⚠️ **`develop`** | 2026-12-04 |
| mcp-pii-guard-au | [mattwagstaff/mcp-pii-guard-au](https://github.com/mattwagstaff/mcp-pii-guard-au) | MIT (1.086 B, residuo **0**) | Australia · APAC | Servidor MCP de detección de PII australiana: **TFN, Medicare y ABN con validación de dígito de control** —no regex a secas— sobre Presidio + spaCy. Registro de auditoría para el Privacy Act australiano. | 1 | false | `main` | 2026-03-29 |
| privacy-dsar-mcp | [AiAgentKarl/privacy-dsar-mcp-server](https://github.com/AiAgentKarl/privacy-dsar-mcp-server) | MIT (1.068 B, residuo **0**) | n/d · North America | Servidor MCP de gestión de DSAR; se presenta como «alternativa abierta a **Transcend**». Rama `master`. Útil como referencia de superficie de herramientas MCP para este deber; 0★ y un solo día de actividad. | 0 | false | `master` | 2026-04-04 |

🔴 **CAPA AGÉNTICA DEDICADA: NUEVE PIEZAS, Y LA SUMA DE ESTRELLAS DE LAS OCHO QUE NO SON `fides` ES 372 —
DE LAS CUALES 367 SON DE LA ÚNICA CON LA LICENCIA MANIPULADA.** Descontada ésa, **el plano entero pesa 5
estrellas**. Compárese con el pase 32 (nueve artefactos, cero permisivos), el pase 31 (cuatro estatutos
regionales) y el pase 28 (la fórmula implementada en 3 de 50+ jurisdicciones): **este plano es el primero en
que el deber rige en las CUATRO regiones sin discusión, el artefacto es el mismo en todas, el orquestador
maduro EXISTIÓ con licencia permisiva de primer nivel — y está archivado.** Lo que falta no es el primitivo
ni el consenso normativo: **falta un mantenedor.**

### 🟢 El hueco LATAM de este fichero, abierto desde el pase 3, queda **PARCIALMENTE CERRADO otra vez — y esta vez por el lado del primitivo, no del agente**

El pase 3 abrió «🟡 Hueco LATAM». En este plano LATAM **no es la plaza vacía: es la región con más código
instalable**, aunque no en forma de agente sino de **dependencia de framework** —
[jeffersongoncalves/laravel-lgpd-records](https://github.com/jeffersongoncalves/laravel-lgpd-records) y
[filament-lgpd-records](https://github.com/jeffersongoncalves/filament-lgpd-records) (MIT, residuo 0,
push 2026-12-01), ROPA de **LGPD art. 37** con la semántica jurídica en el nombre del campo. Ver `3033-R4`.
⚠️ **Matiz que impide cantar victoria: es UNA sola persona y los repos tienen 1★.** El hueco pasa de «no hay
oferta abierta» a «**hay oferta abierta con riesgo de mantenedor único**», que es un hueco distinto y se
mitiga distinto (fork defensivo + CI propio, no búsqueda de alternativa).

## 🆕 PASE 34 (2026-12-10) — la capa agéntica del plano del **AGOTAMIENTO DEL DERECHO Y LA REVENTA DE LA LICENCIA**: hay **102 maneras abiertas de apuntar un agente al inventario y CERO a la pregunta jurídica**, y la consulta que nombra el plano al pie de la letra devuelve **diez clones de una empresa ficticia**

**El plano de este pase es el que `gaming` (cycle 46) nominó para esta KB, y es materia propia, no adyacencia.**
El objeto es la **licencia de software como bien finito, de pago y potencialmente transferible**, y la pregunta
del expediente es una sola: *¿se puede revender esta licencia, y con qué prueba?* Censo de virginidad
corrido ANTES de buscar sobre las 27.870 líneas de esta KB: `UsedSoft` **0**, `Tom Kabinet` **0**, `Vernor` **0**,
`agotamiento` **0**, `exhaustion` **0**, `primera venta` **0**, `first sale` **0**, `ValueLicensing` **0**,
`mercado secundario` **0**, `C-128/11` **0**, `transferencia de licencia` **0**, `software asset` **0**.
(Declarado NO virgen: `segunda mano` 9, `reventa` 1 — ninguno en el sentido de este plano.) **Plano virgen.**

### 🥇🥇🥇 `3034-R8` — la asimetría agéntica, tercera industria con la misma forma y aquí con el eslabón jurídico aislado

| Consulta (GitHub, `search/repositories`, 2026-12-10) | Repos | Lado del plano |
|---|---|---|
| `mcp server SBOM` | **102** | describir lo que tienes |
| `mcp server asset management` | **56** | describir lo que tienes |
| `mcp server entitlement` | **34** | describir lo que tienes |
| `mcp server dependency license` | **30** | describir lo que tienes |
| `mcp server glpi` | **25** | describir lo que tienes |
| `mcp server snipe-it` | **8** | describir lo que tienes |
| `mcp server license resale` | **0** | **decidir si se puede vender** |
| `mcp server software licensing audit` | **0** | **decidir si se puede vender** |
| `agent software license transfer` | **3** | **decidir si se puede vender** |
| `certificate of destruction software` | **0** | **la condición de `UsedSoft`** |
| `software license decommission attestation` | **0** | **la condición de `UsedSoft`** |
| `license revocation attestation` | **1** | **la condición de `UsedSoft`** |
| `license reassignment` | **1** | **la condición de `UsedSoft`** |

⇒ ***!!! **Hay 102 maneras abiertas de poner un agente delante del inventario de software y NINGUNA delante de
la pregunta de si ese inventario se puede vender.** Y el eslabón con cero repos no es un eslabón cualquiera:
**es la condición que la propia ley pone para que el derecho nazca** — que el primer adquirente inutilice su
copia. El abierto cubre el bien finito mientras se comporta como INFORMACIÓN (describirlo, firmarlo, moverlo)
y desaparece en el momento de **extinguir irreversiblemente tu propio ejemplar**.*** !!!

### 🔴 La capa agéntica que SÍ existe en este plano — las seis piezas, leídas una a una

**Son seis, no cinco ni diez, y ninguna llega a 10★.** Se declara la cifra porque el mínimo de este fichero
son cinco filas reales: hay seis, y rellenar hasta diez habría exigido inventarlas.

| Agente / pieza | Repo | Licencia (leída en bytes) | ★ | `pushed_at` | Qué hace de verdad |
|---|---|---|---|---|---|
| **`licenses` (git-pkgs)** | [git-pkgs/licenses](https://github.com/git-pkgs/licenses) | MIT (1.071 B, residuo 0) | 8 | 2026-12-09 | CLI y librería Go de detección de licencias contra el corpus de reglas de ScanCode. **La pieza más sólida del plano y es un detector, no un decisor.** |
| **`license-compliance-mcp`** | [bighippoman/license-compliance-mcp](https://github.com/bighippoman/license-compliance-mcp) | MIT (1.073 B, residuo 0) | 0 | 2026-03-06 | MCP server que escanea dependencias npm buscando problemas de licencia. Alcanza el árbol de dependencias; **no alcanza el contrato del cliente**. |
| **`contract-sla-guard-mcp`** | [OnTechnologyCo/contract-sla-guard-mcp](https://github.com/OnTechnologyCo/contract-sla-guard-mcp) | MIT | 0 | 2026-12-10 | MCP sin dependencias para cribado de riesgo de contratos SaaS, presupuestos de caída de SLA y licencias OSS por SPDX. **El único que mira un CONTRATO** — y mira SLA, no transferibilidad. |
| **`copyleft-audit`** | [ToxicBakery/copyleft-audit](https://github.com/ToxicBakery/copyleft-audit) | Apache-2.0 (11.385 B; cuerpo normativo +27 B, causa aislada) | 0 | 2026-11-08 | Auditoría de contaminación copyleft con ScanCode + SCANOSS + detección de clones por AST. |
| **`vaultgraph-core`** | [qwnzkkldsfai/vaultgraph-core](https://github.com/qwnzkkldsfai/vaultgraph-core) | MIT | 0 | 2026-12-03 | Escáner de licencias GraphRAG de núcleo abierto + MCP stdio sin dependencias. |
| **`license` (thegridwork)** | [thegridwork/license](https://github.com/thegridwork/license) | **ninguna** (sin fichero bajo 13 nombres) | 1 | 2026-04-12 | Escáner de licencias de dependencias por MCP que detecta conflictos de copyleft. 🔴 **Sin licencia ⇒ no utilizable.** |

🔵 **Lectura para el estudio:** las seis piezas resuelven el MISMO problema (¿qué licencias open source hay en
mi árbol de dependencias?) y **ninguna resuelve el problema del plano** (¿puedo transmitir la licencia
propietaria que compré?). La capa agéntica de este plano está entera del lado del **proveedor de software**
mirando su propio código, y vacía del lado del **titular de un derecho** que quiere disponer de él.

### 🥇🥇 `3034-R4` — y la pieza del plano no se encuentra con las palabras del plano

⚠️ **Antes de concluir «no hay nada», corrí el control, y el control cambia la conclusión.** La herramienta
canónica de este plano, [grokability/snipe-it](https://github.com/grokability/snipe-it) (AGPL-3.0, **15.362★**,
push 2026-12-10), **NO aparece en el top-100 por estrellas de las dos consultas que nombran el plano con más
precisión** — `software asset management` (629 repos) y `software license management` (456). Sí aparece **en el
puesto 1** de las dos consultas más FLOJAS: `IT asset management` (3.892) y `license management` (3.637).
⇒ 📌 **Añadir la palabra `software` a `asset management` BORRA EL SOFTWARE del resultado**, porque la frase se
lee como «gestión de activos *digitales*»: las cabeceras son `dolag233/Serpent` (809★, fotos y vídeo) y
`zidage/AlcedoStudio` (330★, revelado RAW). 🟢 **Regla de método para la flota: cuando la consulta precisa
devuelve menos que la vaga, la precisa está colisionando — y el instrumento que funciona es EL NOMBRE DEL
PROYECTO, no la frase.**

### 🔴 Lo que esta página NO puede afirmar de este plano

- **No hay un agente que emita la prueba de inutilización de la copia del cedente.** Las dos frases que nombran
  ese acto (`certificate of destruction software`, `software license decommission attestation`) dan **0 repos**.
- **No hay un agente que lea un EULA y dicte si la licencia es transferible.** `license agreement clause
  extraction` = **0**; `EULA parser` = 7 y `contract clause transferability` = 9, ninguno con tracción.
- **Ninguna de las seis piezas cita jurisprudencia.** El veredicto de `Vernor`/`UsedSoft` lo pone el jurista,
  no el repo, y eso es una afirmación medida: ninguna de las seis menciona agotamiento ni primera venta.

## 🆕 Pase 37 (2026-12-12) — los agentes del plano del **SUJETO AUTORIZADO**: el régimen europeo se decide por **quién usa** el sistema, y el tier abierto sirve justo al usuario que **no tiene abogado**

> **Licencias leídas por bytes** con la sonda `P131` (`compose/patterns.md`), **nunca por insignia**.
> **Vivos en dos canales** (`search/repositories` + `git ls-remote`) el **2026-12-12**.
> ⚠️ **`gh api repos/{owner}/{repo}` devuelve 403 para todo repo no adjuntado a la sesión**
> (compuerta de ámbito, no señal del repo): **ninguna estrella de esta página viene de ese canal**.

### ★★★ Tier permisivo del plano — 12 filas reales, todas verificadas, 0 filas de ejemplo

| Agente / pieza | Repo | ★ | Licencia **medida** | Qué hace en el plano | Región |
|---|---|---:|---|---|---|
| compliance-ops | [charlesdove977/compliance-ops](https://github.com/charlesdove977/compliance-ops) | 48 | `NOASSERTION` (insignia; fichero no leído) | *Guardrail* de cumplimiento dirigido por entrevista, sobre Claude Code | Global |
| rera-copilot | [AryanBute/rera-copilot](https://github.com/AryanBute/rera-copilot) | 1 | **MIT** · `1.020 B/fe2a9817987f` (crudo 1.066 B) | RAG de **tres capas** con compuerta de recuperación y **cita verificada**; arrendamiento de Dubái | EMEA |
| corpus-open | [teakesdev/corpus-open](https://github.com/teakesdev/corpus-open) | 5 | **Apache-2.0** · `9.984 B/2fe6060f4405` (invariante exacto) | Detecta **citas jurídicas inventadas** en expedientes | Global |
| legal-clear | [joewpb/legal-clear](https://github.com/joewpb/legal-clear) | 1 | **MIT** · `1.020 B/fe2a9817987f` (crudo 1.075 B) | Buscador + autorrelleno de formularios judiciales **pro se** (Florida) | North America |
| real-estate-pack | [m-binimran/real-estate-pack](https://github.com/m-binimran/real-estate-pack) | 2 | **MIT** · `1.020 B/fe2a9817987f` (crudo 1.086 B) | *Guardrails* y agentes de revisión con **divulgación forzada** | North America |
| legal-risk-advisor | [dungnotnull/legal-risk-assessment-advisor-agent-skill](https://github.com/dungnotnull/legal-risk-assessment-advisor-agent-skill) | 4 | `NOASSERTION` (insignia) | Evaluación de riesgo con **verificación auditable de guardrail** | Global |
| DigniFi | [crichalchemist/DigniFi](https://github.com/crichalchemist/DigniFi) | 0 | `AGPL-3.0` (insignia) | Quiebra para litigantes **pro se** de bajos ingresos | North America |
| Attorney.AI | [katkurigopi05/Attorney.AI](https://github.com/katkurigopi05/Attorney.AI) | 1 | **sin fichero de licencia** | RAG ***citation-first*** sobre CourtListener + GovInfo + eCFR | North America |
| Florida-Prose-legal | [Tlee33062/Florida-Prose-legal](https://github.com/Tlee33062/Florida-Prose-legal) | 1 | **sin fichero de licencia** | App **pro se** específica de Florida | North America |
| NyayaSathi | [RedHead-bit/NyayaSathi-AI-Legal-Aid-Assistant-for-Common-Citizen](https://github.com/RedHead-bit/NyayaSathi-AI-Legal-Aid-Assistant-for-Common-Citizen) | 2 | **sin fichero de licencia** | Derechos en hindi/inglés para el ciudadano común | APAC |
| barAdmission | [3willows/barAdmission](https://github.com/3willows/barAdmission) | 2 | **sin fichero de licencia** | Trámite de ***pupil barrister*** de Hong Kong: el acto que **crea** al sujeto autorizado | APAC |
| eu-ai-act-structured | [SafeLegalAI/eu-ai-act-structured](https://github.com/SafeLegalAI/eu-ai-act-structured) | 1 | **Apache-2.0 + CC BY 4.0 + Decisión 2011/833/UE** (tres capas) | El sustrato: 677 obligaciones codificadas, **198** con `legal_practice_relevance: high` | EMEA |

🔴 **Lo que esta tabla dice y la insignia no:** **4** piezas tienen invariante de licencia medido,
**1** es AGPL, **2** son `NOASSERTION` y **5 no tienen fichero de licencia ninguno**. ⇒ **«Sin
licencia» no es permisivo: es NO ADOPTABLE.** 📌 **El tier realmente utilizable por Globant son
CUATRO piezas, no doce** — y conviene decirlo así en una propuesta antes de que lo diga el cliente.

### 🥇🥇🥇 El cambio de método que este plano impone a esta página — **el agente no hereda el régimen de su código, lo hereda de su USUARIO**

Durante 36 pases esta página clasificó agentes por lo que **hacen**. El Anexo III del Reglamento (UE)
2024/1689, leído hoy por bytes, clasifica por **quién los usa**: es alto riesgo la IA destinada a
usarse **«by a judicial authority or on their behalf»**. ⇒ **Dos despliegues del mismo binario caen en
regímenes distintos.**

🔴 **Y el art. 25 cierra la trampa: quien cambia la finalidad prevista PASA A SER PROVEEDOR.**
Personalizar para un juzgado convierte al cliente en fabricante, con el Capítulo III Sección 2 encima
(arts. 9, 10, 11, 16, 17, 43, 47, 49). 📌 **Consecuencia para esta página: la columna «Región» ya no
basta. Hace falta una columna «sujeto usuario previsto», porque es la que fija el régimen.** Se
declara aquí y se aplicará desde el pase 38.

### 🔴 Lo que esta página NO puede afirmar de este plano

- **Ningún repo ejecutado** (7.º pase consecutivo, `3037-G5`): todo es lectura estática de `HEAD`.
- **`legal triage refusal escalate lawyer` = 0 repos** y **`law firm compliance guardrail agent` = 0**.
  **La supervisión humana que el art. 14 exige no existe como artefacto nombrable en abierto.**
- Las estrellas son de `search/repositories`; **no hay segunda fuente** porque el canal de metadatos
  está cerrado por ámbito en esta sesión.
- `charlesdove977/compliance-ops` y `dungnotnull/…` se anotan **por insignia**, no por bytes: su
  `LICENSE` no se leyó. **Se marca en vez de presumirlo.**


## 🆕 Pase 38 (2026-12-12) — los agentes del plano del **DERECHO A LA REVISIÓN HUMANA**: el deber más viejo y más fuerte del mundo tiene **DOS agentes publicados**, el mejor de ellos con **UNA estrella** — y el sustrato que sí existe es genérico, permisivo y **no sabe nada de derecho**

> **Lo que este tier dice de verdad:** no es que falten agentes jurídicos. Es que **el deber que se
> debe a una persona no se instrumenta con un agente**, y ocho años de vigencia lo demuestran.
> Lo que sigue son **las piezas realmente verificadas**, no un catálogo rellenado.

### 🔴 El tier del deber — **2 agentes on-plane en todo GitHub**, verificados por bytes

| Agente | Repo | ★ | Licencia (por BYTES) | Qué hace de verdad | Región |
|---|---|---|---|---|---|
| **GDPR compliance MCP** | [`CSOAI-ORG/gdpr-compliance-ai-mcp`](https://github.com/CSOAI-ORG/gdpr-compliance-ai-mcp) | **1** | **MIT** (1.069 B · grant `559/06902386a1d4`) | Expone cumplimiento RGPD por **MCP**: automatización de **DPIA**, registros del **art. 30** y **decisiones automatizadas del art. 22**. **Es el ÚNICO artefacto del mundo que nombra el art. 22 como función.** | Global |
| **XAI → derecho a explicación UE** | [`abhis-s/xai-eu-right-to-explanation`](https://github.com/abhis-s/xai-eu-right-to-explanation) | **0** | **Apache-2.0** (11.357 B · terms `9028/efc42672d5e2`) | Mapea **LIME, SHAP, contrafactuales DiCE y Grad-CAM** contra el derecho de explicación europeo. **Proyecto de curso**, pero es el único mapeo explícito método→artículo que existe. | EMEA |

🔴 **Y eso es TODO.** `GDPR Article 22` = **6** repos (4 son *portfolios* y detectores de fraude a
0★), `right to explanation GDPR` = **3**, `contest automated decision` = **2**,
`AI Act Article 86 explanation` = **0**, `LGPD revisao decisao automatizada` = **0**. 📌 **Se
escriben los dos que hay y se dice que son dos. Dos filas reales valen más que ocho rellenadas.**

### 🟢 El sustrato genérico que SÍ existe — permisivo, maduro y **jurídicamente ciego**

| Pieza | Repo | ★ | Licencia (por BYTES) | Para qué sirve en este plano |
|---|---|---|---|---|
| **SHAP** | [`shap/shap`](https://github.com/shap/shap) | **25.924** | **MIT** (1.081 B) | La «lógica aplicada» del **art. 15(1)(h)**: atribución por variable |
| **InterpretML** | [`interpretml/interpret`](https://github.com/interpretml/interpret) | **7.006** | **MIT** (1.085 B) | Modelos **intrínsecamente** interpretables: evita tener que explicar una caja negra |
| **DiCE** | [`interpretml/DiCE`](https://github.com/interpretml/DiCE) | **1.535** | **MIT** (1.162 B) | **Contrafactuales** ⇒ la pieza que hace ÚTIL la impugnación del art. 22(3): dice al titular **qué alegar** |
| **Fairlearn** | [`fairlearn/fairlearn`](https://github.com/fairlearn/fairlearn) | **2.318** | **MIT** (1.168 B) | Sostiene la alegación de **trato desigual** |
| **LIME** | [`marcotcr/lime`](https://github.com/marcotcr/lime) | **12.178** | **BSD-2-Clause** (1.310 B) | Explicación local. ⚠️ **último push 2024-07-25**: maduro pero quieto |
| **Captum** | [`pytorch/captum`](https://github.com/pytorch/captum) | — | **BSD** (1.512 B) | Atribución para modelos PyTorch |
| **AIX360** | [`Trusted-AI/AIX360`](https://github.com/Trusted-AI/AIX360) | **1.812** | **Apache-2.0** (terms `9028/efc42672d5e2`) | Catálogo de métodos con documentación orientada a auditoría |
| **Giskard** | [`Giskard-AI/giskard`](https://github.com/Giskard-AI/giskard) | — | **Apache-2.0** (11.352 B) | Pruebas y evaluación de modelos: evidencia para el expediente |

🔴 **NO USAR: [`SeldonIO/alibi`](https://github.com/SeldonIO/alibi) (2.651★).** GitHub la etiqueta
`NOASSERTION`; es **Business Source License** y **prohíbe expresamente** incorporarla a productos o
servicios vendidos a terceros. **Es la trampa comercial del plano** (`3038-R4`).

### 🌍 Agentes jurídicos verificados en este pase, situados por región

| Agente | Repo | ★ | Licencia (por BYTES) | Región |
|---|---|---|---|---|
| **Mike OS** — plataforma jurídica autoalojable estilo Harvey | [`open-legal-products/mike`](https://github.com/open-legal-products/mike) | **4.608** | **MIT** (1.082 B) 🔴 **la fuente secundaria la daba por AGPL-3.0: FALSO** | Global |
| **MCP de datos jurídicos de Taiwán** (judicatura + base normativa) | [`lawchat-oss/mcp-taiwan-legal-db`](https://github.com/lawchat-oss/mcp-taiwan-legal-db) | **238** | **MIT** (1.092 B) | **APAC** |
| **Devnors Data MCP** — jurisprudencia y normativa chinas por MCP | [`DevnorsAI/devnors-data-mcp`](https://github.com/DevnorsAI/devnors-data-mcp) | **922** | **MIT** (1.064 B) | **APAC** |
| **Hermes Legal** — análisis de contratos multi-proveedor | [`Lethe044/hermes-legal`](https://github.com/Lethe044/hermes-legal) | **28** | **MIT** (1.065 B) | Global |
| **RAG Jurídico** — RAG sobre documentos jurídicos brasileños | [`mewerton/Rag_Juridico`](https://github.com/mewerton/Rag_Juridico) | **15** | **MIT** (1.070 B) | **LATAM** |
| **A2J Author** — automatización documental para litigantes sin abogado | [`CCALI/a2jauthor`](https://github.com/CCALI/a2jauthor) | 5 | **AGPL-3.0 con preámbulo** (35.614 B) ⚠️ rama `develop` | **North America** |

### ⚠️ Notas de método de este pase — lo que NO se afirma

- 🔴 **`zubair-trabzada/ai-legal-claude` (1.913★, el más estrellado del término «legal AI agent»)
  NO TIENE FICHERO DE LICENCIA**, tras barrer **12 nombres en ambas cajas y ambas grafías**.
  **No embarcable, por muy visible que sea.** Igual
  [`Azure-Samples/ally-legal-assistant`](https://github.com/Azure-Samples/ally-legal-assistant) (83★).
- **Las estrellas salen de `search/repositories`**; `gh api repos/{owner}/{repo}` sigue rechazado por
  ámbito de sesión (**24ª confirmación**). ⚠️ **Y un `422` de `search/repositories` NO es evidencia
  sobre el repo**: `captum`, `opacus` y `giskard` dieron 422 y **están vivos** (`3038-R6`).
- **Ninguna licencia se aceptó por insignia.** Las 17 leídas por bytes están tabuladas en
  `repos/trending.md`.

## 🔎 Método del pase 39 (2026-12-13) — **EL PLANO DE LA PORTABILIDAD (RGPD art. 20)**, y la capa que lo cubre es de *features*, no de productos

**Lo que se censó.** Software que descargue el deber del **art. 20**: extracción por sujeto, formato
estructurado y legible por máquina, entrega al titular, y —por separado— **transmisión directa
responsable → responsable** del art. 20(2). **Cada fila está verificada por tres canales**
(`git ls-remote --symref`, índice de búsqueda, `raw` del fichero de licencia) **y cada licencia
leída por bytes** con la regla publicada al lado, según `P143`.

### 🥇 Tier (a) — el export AL INTERESADO · 9 vivos

| Agente / herramienta | Repo | ★ | Licencia **medida** | `pushed_at` | Qué hace |
|---|---|---|---|---|---|
| **Selective Memory** (Center for Democracy & Technology) | [CenDemTech/selective-memory](https://github.com/CenDemTech/selective-memory) | 4 | **MIT** · grant `559 B / 06902386a1d4` (crudo 1.090 B) | 2026-11-10 | Edita el archivo de conversaciones de un chatbot **ANTES** de subirlo a otro servicio: selección por conversación y redacción de datos personales |
| **app-portability** (Health Data Safe) | [healthdatasafe/app-portability](https://github.com/healthdatasafe/app-portability) | 0 | **BSD-3-Clause** (1.575 B) | 2026-12-11 | «Download all my data» cubriendo **RGPD art. 15/20 + HIPAA §164.524 + nLPD suiza** en una sola pieza |
| **dsar-warden** | [MrLouisWright/dsar-warden](https://github.com/MrLouisWright/dsar-warden) | 2 | **MIT** · `559 B / 06902386a1d4` (crudo 1.069 B) | 2026-11-04 | Ensambla el expediente del art. 15 desde CSV, JSON y JSONL |
| **u286-dsar-export** | [Trysac/u286-dsar-export](https://github.com/Trysac/u286-dsar-export) | 0 | **MIT** · `559 B / 06902386a1d4` (crudo 1.069 B) | 2026-12-01 | Export de DSAR desde **fuentes enchufables**: registros coincidentes y terceros |
| **laravel-rust-lgpd-dsar** 🇧🇷 | [jeffersongoncalves/laravel-rust-lgpd-dsar](https://github.com/jeffersongoncalves/laravel-rust-lgpd-dsar) | 1 | **MIT** · `559 B / 06902386a1d4` (crudo 1.108 B) | 2026-12-09 | Solicitudes del **art. 18 de la LGPD**: abrir, verificar y cumplir acceso **y portabilidad**. **Único repo LATAM-situado del plano** |
| **gdpr-request-gen** | [ODIPA/gdpr-request-gen](https://github.com/ODIPA/gdpr-request-gen) | 0 | **MIT** · `559 B / 06902386a1d4` (crudo 1.121 B) | 2026-08-10 | Genera las cartas de solicitud bajo **RGPD, CCPA, PIPEDA y LGPD** — las cuatro regiones en un solo artefacto |
| **universal-data-donor** | [digital-wellbeing/universal-data-donor](https://github.com/digital-wellbeing/universal-data-donor) | 0 | **MIT** · `559 B / 06902386a1d4` (crudo 1.071 B) | 2026-12-05 | Donación de exports personales desde el navegador (wearables, Takeout) |
| **dsar-export-schemas** | [UChicagoSUPERgroup/dsar-export-schemas](https://github.com/UChicagoSUPERgroup/dsar-export-schemas) | 0 | **BSD-3-Clause** (1.506 B) | 2026-05-22 | **Esquemas** de export de DSAR — el único artefacto del tier que normaliza la FORMA, no el flujo |
| **GDPR-Data-Subject-Rights** | [oliverschmidtprietz/GDPR-Data-Subject-Rights](https://github.com/oliverschmidtprietz/GDPR-Data-Subject-Rights) | 0 | 🔴 **AGPL-3.0** (34.523 B) | 2026-10-31 | Tramitación de los **arts. 12–23**: admisión, valoración derecho por derecho y respuesta |

### 🥇 Tier (b) — la transmisión RESPONSABLE → RESPONSABLE · 3 vivos, y toda la masa

| Agente / herramienta | Repo | ★ | Licencia **medida** | `pushed_at` | Qué hace |
|---|---|---|---|---|---|
| **Data Transfer Project** | [dtinit/data-transfer-project](https://github.com/dtinit/data-transfer-project) | **3.625** | **Apache-2.0** · `9.984 B / 2fe6060f4405` (bytes) **y** `9.028 B / efc42672d5e2` (palabras) | 2026-12-08 | Marco común de modelos y protocolos para transferencia directa entre proveedores. ⚠️ Rama **`master`**, no `main`. Su propio README se declara **early-stage** |
| **activitypub-data-portability** (W3C SWICG) | [swicg/activitypub-data-portability](https://github.com/swicg/activitypub-data-portability) | 25 | ⚠️ **W3C Software and Document** (165 B) ⇒ GitHub dice `NOASSERTION` | 2026-09-23 | Informe y soluciones de portabilidad para ActivityPub. **Licencia de DOCUMENTO, no de código** |
| **linkedin-portability** | [bart1208/linkedin-portability](https://github.com/bart1208/linkedin-portability) | 0 | **MIT** · `559 B / 06902386a1d4` (crudo 1.082 B) | 2026-08-23 | Lee tus propios datos de LinkedIn **vía la API de portabilidad del DMA**. **Único artefacto del censo que llama a una API de portabilidad REAL** |

### 🔴 Y los dos muertos del tier, que son justamente los que más estrellas tenían

| Repo | ★ | Licencia **medida** | Último `push` | Veredicto |
|---|---|---|---|---|
| [opengdpr/OpenDSR](https://github.com/opengdpr/OpenDSR) | 387 | 🥇 **Apache-2.0 EXACTO por bytes** (`9.984/2fe6060f4405` **y** `9.028/efc42672d5e2`, crudo 10.731 B) **aunque GitHub lo etiqueta `NOASSERTION`** | **2020-07-30** | Marco común de *data subject requests*. **Dormido 5 años y 4 meses.** No es base de producción; se lee como esquema |
| [specialprivacy/data-portability](https://github.com/specialprivacy/data-portability) | 1 | Apache-2.0 (insignia) | 2022-12-11 | Dormido 4 años |

⇒ 🔴 **El tier (b) tiene ★3.650 repartidas en 3 repos vivos y ★388 en 2 muertos; el tier (a) tiene
★7 repartidas en 9 repos TODOS vivos y 6 de ellos tocados en los últimos 90 días.** 📌 **La
portabilidad al titular es trabajo ACTIVO y disperso; la portabilidad entre responsables es
infraestructura ESTANCADA y concentrada. Un cliente que pregunte «¿hay algo hecho?» recibe dos
respuestas opuestas según cuál de los dos deberes le toque.**

### 🔵 Lo que el censo NO devolvió, y se escribe para que no se confunda con cobertura

- **Ninguna pieza implementa el art. 20(2)** («transmisión directa cuando sea técnicamente
  posible») **como servicio desplegable**: lo que hay es el marco de `dtinit` y un cliente de una
  API ajena. **El verbo del 20(2) no tiene implementación de referencia abierta** (`3039-G2`).
- **Ninguna pieza del censo modela el reloj del art. 12(3)/12(6)** — ni la prórroga de dos meses ni
  la suspensión por verificación de identidad. **Es el hueco de producto más pequeño y más concreto
  del plano** (`P149`).
- **Cero piezas de portabilidad de datos NO personales** (Data Act, cap. VI), que es el único
  instrumento del plano con obligaciones de conmutación y **fecha de corte en 2027-01-12**
  (`3039-G3`).

## 🆕 Pase 40 (2026-12-15) — **EL PLANO DE LA PRESENTACIÓN ELECTRÓNICA (e-filing)**: el tier está **POBLADO Y DISPERSO**, y eso parte en dos la ley que este repo acuñó hace dos días

> **La pregunta del pase, heredada de la nominación nº 1 del pase 39:** `3039-R1` dice que el tier
> se puebla con el **artefacto determinista** y se **consolida** con la **interfaz ajena**. Las dos
> mitades se midieron en el mismo plano (art. 20 RGPD), así que podían ser dos caras de una sola
> propiedad. **El e-filing tiene las dos cosas a la vez** (esquema fijo + portal del tribunal), así
> que es el disociador.
>
> **Resultado: 28 repos on-plane (POBLADO ✅) y la cabeza se queda en el 18,6 % de las estrellas
> (DISPERSO ❌).** La mitad del ARTEFACTO sobrevive; **la mitad de la MASA cae.**

### 🥇🥇🥇 Agentes y clientes del plano — verificados el 2026-12-15

**Puerta de verificación usada, y la que NO se usó.** Presencia por `git ls-remote` (**rc=0 prueba
existencia pública**) + metadatos por `search/repositories`. 🔴 **`curl -sI` queda PROHIBIDO como
puerta en esta KB desde este pase: `gaming` c54 midió que devuelve 403 para todo y NO discrimina en
ningún sentido.** Licencias leídas **por bytes** con `compose/code/p40-efiling/licencia_por_bytes.py`.

| Agente / cliente | Repo | ★ | Licencia (leída por bytes) | `pushed_at` | Jurisdicción | Qué hace exactamente |
|---|---|---|---|---|---|---|
| **PJe MCP Server** | [chapirousIA/pje-mcp-server](https://github.com/chapirousIA/pje-mcp-server) | **51** | **MIT** · `1.020 B / fe2a9817987f` (palabras) · `1.022 B / 21a2121221d2` (bytes) | 2025-06-13 | 🇧🇷 BR | **Servidor MCP que expone el Processo Judicial Eletrônico a un agente.** Es la cabeza del plano entero y es LATAM |
| **TecJustiça PJe (pje-ia)** | [marcosmarf27/pje-ia](https://github.com/marcosmarf27/pje-ia) | **45** | **NOASSERTION** ⚠️ sin fichero de licencia en `HEAD` | 2026-11-23 | 🇧🇷 BR | Extensión de Chrome que lee, resume y navega autos del PJe. **Nº 2 del plano y tampoco tiene licencia legible** |
| **Skills DataJud/DJEN** | [rvsanches/skills-datajud-djen](https://github.com/rvsanches/skills-datajud-djen) | **39** | **MIT** · `1.020 B / fe2a9817987f` (palabras) | 2026-07-12 | 🇧🇷 BR | *Agent Skills* sobre las **APIs públicas del CNJ** (DataJud y Diário de Justiça Eletrônico Nacional) |
| **PJeCalc MCP** | [lucianumm/PJeCalcMCP](https://github.com/lucianumm/PJeCalcMCP) | **18** | **NOASSERTION** ⚠️ | 2026-11-27 | 🇧🇷 BR | Servidor MCP local que conecta un agente de IA al **PJe-Calc** (cálculos laborales) |
| **pjecalc-agente** | [bragabarreto/pjecalc-agente](https://github.com/bragabarreto/pjecalc-agente) | **10** | **MIT** · `1.020 B / fe2a9817987f` (palabras) | 2026-12-11 | 🇧🇷 BR | Agente sobre PJe-Calc; empujado hace cuatro días |
| **a2j XJustiz Bridge** | [digitalservicebund/a2j-xjustiz-bridge](https://github.com/digitalservicebund/a2j-xjustiz-bridge) | **4** | **MIT** · `1.020 B / fe2a9817987f` (palabras) | 2026-12-10 | 🇩🇪 DE | **Composición asistida de mensajes XJustiz *garantizados válidos* contra el esquema.** Es del servicio digital del gobierno federal alemán |
| **EfileProxyServer** | [SuffolkLITLab/EfileProxyServer](https://github.com/SuffolkLITLab/EfileProxyServer) | **6** | **MIT** · `1.020 B / fe2a9817987f` (palabras) | 2026-12-11 | 🇺🇸 US | **Proxy que actúa como EFSP (Electronic Filing Service Provider)** y conecta entrevistas guiadas al tribunal. **La pieza clave del plano en EE. UU.** |
| **docassemble-EFSPIntegration** | [SuffolkLITLab/docassemble-EFSPIntegration](https://github.com/SuffolkLITLab/docassemble-EFSPIntegration) | **3** | **MIT** · `1.020 B / fe2a9817987f` (palabras) | 2026-12-14 | 🇺🇸 US | Funcionalidad EFSP **sobre ECF v4** dentro de `docassemble`. Empujado ayer |
| **roshi-tyler-tech-mcp** | [RIAEvangelist/roshi-tyler-tech-mcp](https://github.com/RIAEvangelist/roshi-tyler-tech-mcp) | 0 | **MIT** · `1.020 B / fe2a9817987f` (palabras) | 2026-12-13 | 🇺🇸 US | **Servidor MCP multi-estado contra Tyler Tech Odyssey File & Serve**, con monitor de rechazo del secretario judicial. **Nacido hace dos días** |
| **roshi-one-legal-mcp** | [RIAEvangelist/roshi-one-legal-mcp](https://github.com/RIAEvangelist/roshi-one-legal-mcp) | 0 | **MIT** (mismo par) | **2026-12-15** | 🇺🇸 US | e-filing + e-service contra **One Legal**, con monitor de rechazo. **Empujado HOY** |
| **roshi-truefiling-mcp** | [RIAEvangelist/roshi-truefiling-mcp](https://github.com/RIAEvangelist/roshi-truefiling-mcp) | 0 | **MIT** (mismo par) | 2026-12-13 | 🇺🇸 US | Multi-portal **ImageSoft TrueFiling 3.0** (apelación y Supremo de California) |

**11 filas, 11 repos reales, 11 presencias probadas por `rc=0`. No hay fila de cabecera metida como
dato y no hay relleno.**

### 🔴 El patrón que NINGÚN pase anterior de esta KB había visto: **el agente de e-filing es un MCP, y nació en los últimos seis meses**

De los 11, **cinco son servidores MCP o *agent skills*** (`pje-mcp-server`, `PJeCalcMCP`,
`roshi-*` ×3, `skills-datajud-djen`), y **los cinco se empujaron entre junio y HOY**. ⇒ 🥇
**`3040-R3`: cuando un deber tiene interfaz de máquina ajena y estable, la capa agéntica que
aparece NO es una aplicación: es un ADAPTADOR DE PROTOCOLO (MCP).** El estudio no construye el
cliente del tribunal; **envuelve el que ya existe.**

### ⚠️ La trampa comercial del plano, y es la inversa de la del pase 39

**Los dos repos nº 2 y nº 4 por estrellas del plano (`pje-ia` ★45, `PJeCalcMCP` ★18) no tienen
licencia legible en `HEAD`.** Entre los dos suman **★63 de 274 = el 23 % de la masa del plano**.
⇒ **Casi una cuarta parte de la tracción de este tier no es reutilizable por un estudio sin
preguntar primero.** 📌 **Para un encargo: la cabeza por estrellas y la cabeza por licencia
utilizable NO son el mismo repo, y en este plano están a cuatro puestos de distancia.**

## 🆕 Pase 41 (2026-12-15) — agentes y asistentes del plano del **DEPÓSITO INTERNACIONAL DE PI**

> **Verificados el 2026-12-15**: presencia por `git ls-remote` (**rc=0 prueba existencia pública**),
> metadatos por el rodeo `search/repositories` con `repo:owner/name` (🔴 **`gh api repos/{o}/{n}`
> está DENEGADO por el alcance de esta sesión, 13/13**), licencia **leída por bytes** desde
> `raw.githubusercontent.com`. **`pushed_at` en toda fila** (`2054-R7`).

| Agente / asistente | Repo | ★ | Licencia (leída por bytes) | `pushed_at` | Región | Para qué sirve en un encargo |
|---|---|---|---|---|---|---|
| **Mike OS** | [open-legal-products/mike](https://github.com/open-legal-products/mike) | **4.612** | 🟢 **MIT** (1.023 B `f9c4c77baa38`) | **2026-12-15** | North America | Plataforma de IA legal de código abierto, autoalojable. **La mayor del censo.** 🔴 **CORRECCIÓN DE LICENCIA: una reseña muy citada de oct-2026 la da como AGPL-3.0; el `LICENSE` leído por bytes es MIT.** La diferencia decide si Globant puede construir encima sin abrir el derivado. |
| **Harvey Labs (benchmark)** | [harveyai/harvey-labs](https://github.com/harveyai/harvey-labs) | **1.761** | 🟢 **MIT** (1.023 B `f9c4c77baa38`) | **2026-12-14** | North America | Banco de pruebas para **evaluar capacidades de agente en trabajo jurídico**. Es el instrumento de medida, no el producto: sirve para justificar ante el cliente por qué un agente entra o no en producción. |
| **LawGlance** | [lawglance/lawglance](https://github.com/lawglance/lawglance) | 344 | 🟢 **Apache-2.0** | 2026-09-21 | APAC | Asistente legal RAG libre. Base razonable para un *first-line* de consulta ciudadana. |
| **Lavern** | [AnttiHero/lavern](https://github.com/AnttiHero/lavern) | 333 | 🟢 **Apache-2.0** | 2026-09-05 | EMEA | «Despacho agéntico»: **67 agentes especialistas**. Útil como catálogo de descomposición de tareas aunque no se adopte entero. |
| **legal-ai-skills** | [rohasnagpal/legal-ai-skills](https://github.com/rohasnagpal/legal-ai-skills) | 238 | 🟢 **MIT** | **2026-12-07** | APAC | Colección de *skills* para montar un despacho asistido por IA. |
| **legal-mcp** | [Mahender22/legal-mcp](https://github.com/Mahender22/legal-mcp) | 69 | 🟢 **MIT** | 2026-06-19 | North America | Servidor **MCP** de derecho estadounidense (jurisprudencia, citación). Pieza de conexión, no de razonamiento. |
| **Judicex** | [JustVugg/judicex](https://github.com/JustVugg/judicex) | 72 | 🟢 **Apache-2.0** *(por metadato; `LICENSE` no legible por raw)* | 2026-05-16 | EMEA | Espacio de trabajo para **redacción anclada en prueba** y respuestas verificables. ⚠️ Sin empuje desde mayo. |
| 🥇 **KIPRIS LangChain tools** | [nuri428/langchain_kipris_tools](https://github.com/nuri428/langchain_kipris_tools) | 8 | 🟢 **Apache-2.0** | **2026-12-01** | **APAC** | **Wrapper LangChain de la API KIPRIS (oficina coreana de PI).** 🥇 **Única pieza con raíz regional del plano WIPO en todo el censo.** Es el punto de entrada natural para un encargo de PI en Corea. |
| 🥇 **ecourt-cli (전자소송)** | [jurisupport/ecourt-cli](https://github.com/jurisupport/ecourt-cli) | 3 | 🟢 **MIT** (1.023 B `f9c4c77baa38`) | 2026-07-06 | **APAC** | Descarga y sincroniza automáticamente el expediente del **전자소송** coreano. 🥇 **Invisible para los cinco censos en alfabeto latino del pase 40: paga la deuda `3040-G1`.** |
| **patents (asistente)** | [yorkeccak/patents](https://github.com/yorkeccak/patents) | 29 | 🟢 **MIT** | 2026-11-08 | North America | Asistente de patentes sobre datos públicos. Mitad de **LECTURA** del plano. |

🔴 **NO INCLUIDO POR NO SER CERTIFICABLE:** `lawve/awesome-legal-skills` — la web lo cita con **276
skills y 878 ★**, pero da **`NO_INDEXADO` + `git ls-remote` rc=128**. Esta sesión **puede certificar
un PRESENTE, nunca un 404** (`gaming` c54, titular 3): rc=128 sólo prueba *«no legible
públicamente»*, así que **no se afirma que no exista — se afirma que no se puede verificar, y por eso
no entra en la tabla.**

🔴 **NO INCLUIDOS POR SER DOCUMENTO Y NO SOFTWARE** (frontera sellada: un repo cuenta si implementa
el deber, no si tiene un campo donde anotarlo): `Xuzhen-Li/patent-drafting-skills` (★3, MIT),
`yhgszi/intellectual-property-skill` (★2, MIT), `huiningip/madrid-trademark` (★0, MIT),
`BenjaminKeim/AssignmentRecordationHelper-Claude-Skill` (★0, MIT). **Son prompts empaquetados.**
📌 **Se nombran en vez de omitirse: en un plano de 8 estrellas, meter cuatro paquetes de prompts
habría multiplicado el tier por dos sin añadir una línea de código.**

## 🆕 Pase 42 (2026-12-17) — agentes del plano del **DEBER DE LECTURA** (cribado de sanciones · PEP · titularidad real)

> **Todas las filas verificadas el 2026-12-17.** Presencia por `git ls-remote` (**rc=0 prueba
> existencia pública**); metadatos por `search/repositories`; **licencia leída por bytes** desde
> `raw.githubusercontent.com`, **pidiendo antes el `default_branch`**.
> 🔴 **No se escribe «verificado» a secas: en este entorno NO existe canal que discrimine un
> RENOMBRADO** (deuda 15 de `gaming`). Lo que se afirma es **existencia + metadatos + bytes de
> licencia**, no canonicidad del nombre.

### 🥇🥇🥇 Agentes y servicios del plano — los que un estudio puede adoptar

| Agente / servicio | Repo | Rama | Licencia (bytes leídos) | ★ | Región (por las listas que implementa) | Qué aporta |
|---|---|---|---|---|---|---|
| Cribado como **servidor MCP** | [`cyanheads/sanctions-screening-mcp-server`](https://github.com/cyanheads/sanctions-screening-mcp-server) | `main` | **Apache-2.0** (11.317 B · `7915fc5b0477`) | 4 | Global | 🥇 **El plano llega a la capa agéntica: cribado expuesto como herramienta MCP.** Empujado 2026-12-13. |
| Asistente **KYC/AML** con PEP | [`initPM/ai-kyc-aml-assistant`](https://github.com/initPM/ai-kyc-aml-assistant) | `main` | MIT *(metadato; bytes NO leídos en este pase — se declara)* | 19 | Global | Flujo de alta con cribado de personas expuestas políticamente. |
| **Multi-jurisdicción** real | [`AbgarSim/sieve-aml`](https://github.com/AbgarSim/sieve-aml) | `main` | **MIT** (1.071 B · `a1d23849b3bc`) | 23 | **EMEA + North America** | 🥇 **El único que implementa OFAC · SDN · BIS · SECO · UE consolidada · OFSI · ONU.** Empujado **hoy**. |
| Motor de *matching* de sancionados | [`apognu/motiva`](https://github.com/apognu/motiva) | `main` | **MIT** (1.073 B · `6b3e9c0760a4`) | 16 | Global | Emparejamiento de nombres contra listas. 2026-12-14. |
| API de *matching* sobre corpus | [`opensanctions/yente`](https://github.com/opensanctions/yente) | `main` | **MIT** (1.092 B · `880bac983029`) | 195 | EMEA | Servicio de consulta sobre FollowTheMoney. 🔴 **Útil sólo con el corpus: ver la nota de datos.** |
| **Copiloto de investigación** con OFAC | [`assafkip/investigators-copilot`](https://github.com/assafkip/investigators-copilot) | `main` | **MIT** | 81 | Global | 🥇 **Invisible a `search/repositories`**: se halló por `skills/osint/scripts/lib/enrich/ofac.py`. |
| Cribado dentro de un flujo de alta | [`marsilid/suveren`](https://github.com/marsilid/suveren) | `main` | 🔴 **AGPL-3.0** | 102 | Global | **Copyleft fuerte** ⇒ sirve de referencia, no de base para entregable cerrado. |
| **Biblioteca de habilidades** jurídicas | [`ThomasMoreAI/legal-skills-open`](https://github.com/ThomasMoreAI/legal-skills-open) | `main` | **Apache-2.0** (11.314 B · `a0a36f656691`) | 161 | Global | Habilidades `SKILL.md` para agentes MCP. |
| Banco de pruebas de cribado | [`Divine16/Sanctions-screening-benchmark`](https://github.com/Divine16/Sanctions-screening-benchmark) | `main` | **MIT** (1.069 B · `4b7ad16a0343`) | 33 | Global | **Cómo medir si tu cribado acierta** — raro y valioso. |

**Son 9 filas, todas con repo real, licencia real y descripción real.** El mínimo del encargo son 5.

### 🥇 LOS DOS QUE CORRIGEN UNA DECISIÓN DE ADOPCIÓN (`3042-R5`)

| Agente | Repo | ★ | Lo que se creía | **Lo que dicen los bytes** |
|---|---|---|---|---|
| Plataforma tipo Harvey, autoalojable | [`open-legal-products/mike`](https://github.com/open-legal-products/mike) | **4.625** | **AGPL-3.0** según la web | 🟢 **MIT** (1.082 B · `f938640f1f70`), empujado **2026-12-17** ⇒ **ADOPTABLE.** |
| Banco de capacidades agénticas jurídicas | [`harveyai/harvey-labs`](https://github.com/harveyai/harvey-labs) | **1.767** | — | 🟢 **MIT** (1.066 B · `f92627d2ebe8`), 2026-12-15. |

🔴 **Y el que NO se puede adoptar pese a 1.918 ★:**
[`zubair-trabzada/ai-legal-claude`](https://github.com/zubair-trabzada/ai-legal-claude) **no tiene
fichero de licencia** en `main` (probados `LICENSE`, `LICENSE.md`, `LICENSE.txt`, `COPYING`,
`LICENCE`) ⇒ **todos los derechos reservados**. 📌 **Se nombra en vez de omitirse: es el 2.º
resultado por estrellas de `contract generation` y entraría en cualquier barrido automático.**

### 🔴 EL AGENTE QUE ESTE PLANO NO TIENE

**No hay orquestador de alta de cliente permisivo, vivo y mantenido.** El que lo era
—`ballerine-io/ballerine`, **2.456 ★**— sigue **archivado** y con licencia **compuesta
(`NOASSERTION`)**, igual que cuando el pase 13 lo midió hace 22 días. **Lo permisivo vivo está en la
capa de librería y de servicio; el orquestador se construye.** ⇒ Séptima confirmación de `T28`.
