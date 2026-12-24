---
industry: legal
region: Global
updated: 2026-12-24
---

# 🧩 Patrones de composición — Legal Services

> Recetas para construir soluciones combinando repos + agentes + AI.
> Última actualización: 2026-11-20
> Cada receta nombra repos **verificados el 2026-11-20 por API de GitHub + lectura del LICENSE**.
>
> ⚠️ **Corrección aplicada a TODAS las recetas:** las versiones anteriores apuntaban a
> `microsoft/presidio` y `JSv4/OpenContracts`. **Ambos slugs están obsoletos** (renombrados a
> `data-privacy-stack/presidio` y `Open-Source-Legal/OpenContracts`). Un `git clone` del slug viejo
> todavía funciona por redirección, pero un pin de dependencia, un submódulo o un mirror interno
> apuntados ahí **quedan atados a un nombre que el upstream ya no usa**. Corregidos abajo.



## 🆕 Pase 50 (2026-12-24) — recetas del plano de **EL CONTROL QUE EXTINGUE EL DEBER** (`P213`–`P217`)

> Todas las piezas verificadas el **2026-12-24** por `search/repositories` + **lectura byte a byte del
> `LICENSE`** con la **escalera anclada v4.1** (14 tests, VERDE 14 · ROJO 0).
> 🔑 **Premisa del plano, leída en TEXTO PRIMARIO y manda sobre las cinco recetas:** los
> `arts. 19(1)` y `26(6)` obligan **«to the extent such logs are under their control»**. Es una
> **condición resolutoria**: si el log no está bajo control del obligado, **el deber no nace**.
> Y la tenencia **no es binaria** — en `SaaS` y `PaaS` la única matriz abierta del mundo dice
> **«Shared»**. ⇒ **Toda receta de este pase empieza por decidir DÓNDE VIVE EL LOG, no por elegir
> formato ni por redactar cláusula.**

### 🧩 P213 — **El log que no puede dejar de estar bajo control** (EMEA, y es LA receta del plano)

**Problema.** Un desplegador de alto riesgo promete conservar logs 6 meses. Están en el *bucket* del
proveedor de nube. Su deber **se extingue exactamente donde se extingue su control** — y nadie lo nota
hasta la inspección.

1. **`systima-ai/aiact-audit-log`** (MIT, 1.064 B `bbf9f9303ff8`) como capa de registro: emite
   entradas con `prevHash`/`hash` encadenados y **mapea cada campo a su artículo del art. 12**.
2. **`Object Lock` en modo `COMPLIANCE`** sobre el *bucket*, con `retention.minimumDays ≥ 180`
   (el suelo del `art. 19(1)`). En `COMPLIANCE` **ni la cuenta root borra** ⇒ **la condición del
   `art. 26(6)` deja de poder cumplirse a la baja: el control ya no se puede perder.**
3. **El *bucket* se sirve con [`versity/versitygw`](https://github.com/versity/versitygw)**
   (Apache-2.0, 3.268 ★) **on-premise o en la nube del cliente** — no de un hiperescalar — para que
   la tenencia sea **demostrable y propia**. Apache-2.0 ⇒ **Globant puede empaquetarlo**.
4. **`cloud-custodian`** (Apache-2.0, 6.132 ★) corre la política que **verifica** que el *bucket*
   tiene Object Lock y que **ninguna regla de ciclo de vida expira antes** de `minimumDays`
   (los *health checks* `object_lock_configured` y `lifecycle_policy_exists` existen ya).
5. ⚠️ **Y se declara el conflicto, porque la propia pieza lo declara:** en `COMPLIANCE` **un borrado
   del art. 17 del RGPD no se puede satisfacer**. Entradas y salidas se almacenan **hasheadas**, o se
   usa `GOVERNANCE` con principal privilegiado y borrado auditable. **No hay opción sin coste: hay que
   elegirla por escrito.**

### 🧩 P214 — **La tabla de tenencia por modelo de despliegue, que es lo que convierte «bajo su control» en un dato** (Global, y es EL hueco del plano)

**Problema.** `art. 26(6)` no pregunta *si* hay control: pregunta **en qué medida**. Ninguna
herramienta modela eso.

1. Partir de la matriz de **`mikeprivette/ai-security-shared-responsibility`** (MIT, 94 ★): su fila
   `Monitoring and Logging` ya da el reparto sobre **8 modelos** —`SaaS: Shared`, `PaaS: Shared`,
   `IaaS: Customer`, `On-Prem: Customer`, `Embedded: Provider`, `Agentic: Customer`,
   `AI Coding: Provider`, `MCP: Customer`—.
2. **Convertirla en DATOS, porque hoy es MARKDOWN**: los 8 ficheros del repo son `.md`, cero `.json`,
   cero `.yaml`. Se publica como tabla de resolución con tres columnas:
   `modelo_despliegue → tenedor_de_hecho → extension_del_deber ∈ {total, parcial, nula}`.
3. **Se cuelga del `component` de CycloneDX como `property`** bajo espacio de nombres propio
   (el campo nativo no existe: medido en el pase 48 sobre los ocho esquemas).
4. 🔑 **Regla de empalme, y es la que evita el error caro:** **NO se une por el campo `provider`.**
   `provider` significa **tres cosas distintas** en la norma (art. 3(3)), en el esquema de
   `aiact-audit-log` (`providerId = 'anthropic'`, el vendedor de LLM) y en la matriz (la nube). Se une
   por **`systemId` + `modelo_despliegue`**, nunca por el rol.

### 🧩 P215 — **La credencial que hace exigible «lo gestiona el proveedor de nube»** (Global)

**Problema.** Si la tenencia es *Shared*, hace falta prueba de **quién la ejerció**, no una promesa.

1. **`VibeTensor/attestix`** (Apache-2.0, 608 ★): identidad de agente, **credenciales firmadas y
   autoridad delegada portable**. La delegación deja de ser una frase de README.
2. **`in-toto/archivista`** (Apache-2.0, 122 ★) como **grafo y almacén** de las atestaciones, y
   **`chainloop-dev/chainloop`** (Apache-2.0, 628 ★) para **recolectar la evidencia** en el pipeline.
3. **`nsmith5/rekor-sidekick`** (MIT) vigila el *transparency log* y **alerta** de entradas que no
   cuadran. ⚠️ **Sin `push` desde 2023-10-02: se embarca leyendo el código, no confiando en el
   mantenimiento.**
4. ⚠️ **`in-toto/attestation` sirve un `LICENSE` de 559 B que es un PUNTERO** y su badge está vacío:
   **el repo del estándar es el que peor acredita su propia licencia.** Se fija por *vendoring* con
   la versión leída, no por dependencia flotante.

### 🧩 P216 — **El expediente de EMEA partido por ARTEFACTO y no por sujeto** (EMEA, y corrige la receta del pase 49)

**Problema.** El pase 49 partía el expediente por **sujeto** (proveedor / responsable del despliegue).
**El texto primario dice que el corte real es por ARTEFACTO**, y cruza a los dos sujetos.

1. **Compartimento A — DOCUMENTACIÓN, deber INCONDICIONAL:** art. 18, **10 años**, sólo proveedor
   (técnica, SGC, decisiones de organismos notificados, DdC del art. 47). **Se guarda y punto.**
2. **Compartimento B — LOGS AUTOMÁTICOS, deber CONDICIONADO:** arts. 19(1) *(proveedor)* y 26(6)
   *(responsable del despliegue)*, **≥ 6 meses**, **ambos** «to the extent such logs are under their
   control». **Aquí y sólo aquí** se aplica `P213`.
3. **Compartimento C — entidades financieras:** `art. 19(2)` y el 2.º párrafo del `art. 26(6)`
   **remiten los logs a la documentación de la normativa financiera de la Unión**. 🥇 **Excepción
   sectorial que esta KB no tenía registrada: para un banco, el reloj de los logs NO es el del AI
   Act.** Si el cliente es financiero, **este compartimento se resuelve ANTES que los otros dos.**
4. Cada compartimento lleva su **sujeto**, su **reloj** y su **condición de tenencia** como campos
   separados. **Un expediente con un solo plazo es incorrecto en EMEA.**

### 🧩 P217 — **La puerta de licencia que hay que pasar ANTES de prometer plataforma** (método, y este pase la rompió dos veces)

**Problema.** Dos pases seguidos, la pieza **más on-plane y más estrellada** del censo resultó **no
embarcable**: `verifywise` (p49) y **`aulite`, 242 ★, BUSL-1.1 con badge VACÍO** (p50).

1. **Escalera anclada v4.1** (`compose/code/p50-el-control-que-extingue-el-deber/`): ancla en el
   título, **lee la VERSIÓN en la línea 2**, cae al *grant*, **suprime el veredicto bajo 900 B**
   (punteros) y **suprime el veredicto único ante un MANIFIESTO MULTI-LICENCIA**.
2. **Nunca el badge solo.** Los dos peores casos del catálogo —**BUSL-1.1** y el **manifiesto DEP-5 de
   29 licencias**— viven ambos bajo badge **`NOASSERTION`**, que **no significa «sin licencia» sino
   «GitHub no la reconoce»**.
3. **Nunca la v2 ni la v3 sobre repos GPL:** la v2 de `gaming` y **la v3 de esta misma KB** publican
   **GPL-3.0** sobre todo fichero **GPL-2.0** (medido sobre `fit2cloud/riskscanner`, 1.145 ★).
4. **Todo hash publicado viaja con su normalizado** (nominación 2 de `gaming` c63), **y con su
   límite**: normalizar colapsa **saltos de línea**, no deltas de texto real.
5. ⛔ **`curl -sI` no es verificador** (403 para todo, 12.º pase). Existencia y metadatos por
   `search/repositories`; bytes por `raw`. **`repos/{owner}/{repo}` y `git/trees` dan 403 fuera de los
   repos adjuntos; `search/code` SÍ lista los ficheros** — se usó para medir que la matriz de
   responsabilidad compartida es prosa y no datos.


## 🆕 Pase 49 (2026-12-24) — recetas del plano de **QUIÉN FIRMA EL PLAZO** (`P208`–`P212`)

> Todas las piezas verificadas el **2026-12-24** por `search/repositories` + **lectura byte a byte
> del `LICENSE`** con la escalera anclada v2. **Nada de lo que aparece abajo está sin verificar.**
> 🔑 **Premisa del plano, y manda sobre las cinco recetas:** *«la retención queda gestionada por el
> operador»* **no es una instrucción ejecutable**, porque «operador» designa al **paraguas de toda la
> cadena** en Corea y **sólo al subordinado** en Brasil, y **no existe** como sujeto en EMEA ni en
> North America. **Toda receta de este pase empieza resolviendo la jurisdicción, no el formato.**

### 🧩 P208 — **La tabla de sujeto obligado por jurisdicción, que es lo que falta y no existe en abierto** (Global, y es EL hueco del plano)

**Problema.** Un AI-BOM dice «retención gestionada por el operador». Desplegado en cuatro regiones,
esa frase nombra a cuatro personas distintas —o a ninguna.

1. **Tabla de resolución**, como datos y no como prosa, con las cuatro filas medidas en el pase 49:
   `EMEA → {proveedor: arts. 18+19, responsable_despliegue: art. 26(6) CONDICIONADO AL CONTROL}`;
   `NA-CO → {developer, deployer: § 6-1-1702(4), 3 años}`;
   `APAC-KR → {ai_business_operator: {development, utilization}}`;
   `LATAM-BR → {controlador: decide, operador: NO decide (LGPD art. 5º VII)}`.
2. Se publica como **`property` del `component`** en CycloneDX bajo espacio de nombres propio
   (`anchore/syft` **10.117 ★**, Apache-2.0, `main`, genera el BOM 1.6/1.7), porque **el esquema no
   tiene campo de sujeto** — medido en el pase 48 para el plazo y hoy para el sujeto.
3. **`VibeTensor/attestix`** (**608 ★**, Apache-2.0 10.766 B, `main`) firma la **autoridad delegada**:
   es el único artefacto abierto del censo que escribe *quién delega en quién*. La delegación del
   plazo deja de ser una frase de README y pasa a ser **una credencial firmada**.
4. **`sbom-tool/sbom-tools`** (**279 ★**, MIT 1.067 B, `main`) valida y puntúa.
5. 🔴 **Lo que NO se puede hacer y hay que decirle al cliente:** no existe artefacto abierto que
   resuelva esto por uno. La tabla es **trabajo propio del estudio**, y su fuente es **comentario
   secundario en las cuatro regiones** (`T256-legal`: los 7 publicadores oficiales están bloqueados).

### 🧩 P209 — **El expediente de EMEA partido por SUJETO, no por plazo** (EMEA)

**Corrige a `P203` del pase 48**, que partía el expediente por *reloj*. Medido hoy: **los relojes de
EMEA no son tres plazos de un sujeto, son tres pares (sujeto, plazo)**.

1. Tres tipos de documento en **`mayan-edms/Mayan-EDMS`** (854 ★, 🟡 licencia **indeterminada**,
   `master` — *ver advertencia*): **`prov-tecnico-10y`** (art. 18, sujeto **proveedor**),
   **`prov-logs-6m`** (art. 19, sujeto **proveedor**), **`depl-logs-6m`** (art. 26(6), sujeto
   **responsable del despliegue**, 🔑 **sólo si los logs están bajo su control**).
2. El tercer tipo lleva **un campo de CUSTODIA obligatorio**. Si la custodia resuelve a un tercero
   (nube, plataforma), el deber **no se cumple delegándolo: se documenta que está fuera de alcance**,
   que es lo que el inciso del art. 26(6) literalmente permite.
3. **`OpenLineage/OpenLineage`** (Apache-2.0, 11.357 B `c71d239df917`, `main`) registra el linaje y
   el momento de la baja.
4. ⚠️ **Advertencia de licencia, nueva en este pase:** el `LICENSE` de Mayan son **586 B** y es un
   **resguardo**, no un texto de licencia. **No se empotra en entregable de cliente sin resolver la
   licencia por escrito con el upstream.** Alternativa permisiva: `Open-Source-Legal/OpenContracts`
   (**1.589 ★**, MIT 1.073 B, `main`).

### 🧩 P210 — **La credencial de delegación que convierte «lo gestiona el operador» en algo exigible** (Global)

1. **`VibeTensor/attestix`** (Apache-2.0) emite una credencial firmada: *«el sujeto X delega en Y la
   custodia de los logs del componente C, con plazo P, en la jurisdicción J»*.
2. **`microsoft/agent-governance-toolkit`** (**6.853 ★**, **MIT** 1.074 B, `main`) **la exige en
   runtime**: política de identidad zero-trust que **rechaza el despliegue de un componente cuyo
   plazo no tenga delegatario firmado**.
3. El AI-BOM de **`cisco-ai-defense/aibom`** (120 ★, Apache-2.0 11.356 B, `main`) deja de decir «lo
   gestiona el operador» y referencia **el id de la credencial**.
4. 🥇 **Por qué importa:** es la única de las cinco recetas que convierte el hallazgo del pase en un
   control **ejecutable** en vez de en documentación. **Las dos piezas son MIT y Apache-2.0.**

### 🧩 P211 — **El contrato como el sitio donde el sujeto SÍ está escrito** (EMEA + LATAM)

Medido: el único artefacto abierto que nombra la figura del encargado **es un juego de plantillas de
contrato**, no un esquema.

1. **`tollwerk/data-processing-agreements`** (**142 ★**, **Unlicense** 1.210 B `88d9b4eb6057`,
   🔴 `master`) aporta el texto del encargo de tratamiento. **Dominio público: reutilizable sin
   condiciones.**
2. Para **LATAM** se añade la capa que la LGPD exige y el contrato europeo no cubre: el **operador
   brasileño no puede fijar el plazo**, así que la cláusula debe atribuirlo **al controlador**
   expresamente (art. 5º VII y IX; art. 42, responsabilidad solidaria si el operador se aparta de las
   instrucciones lícitas).
3. 🔑 **Regla de composición:** en LATAM **el deber es CONTRACTUAL antes que estatutario** —ya
   medido en el pase 48 para el *suboperador*— y este pase lo confirma para el **plazo**.
4. **`Open-Source-Legal/OpenContracts`** (MIT) almacena y anota los contratos resultantes.

### 🧩 P212 — **La puerta de licencia que hay que pasar ANTES de prometer una plataforma** (Global, y es una receta de método)

**Por qué.** Este pase midió que la plataforma más on-plane del censo (`verifywise`, 386 ★, badge
`NOASSERTION`) es **source-available** y prohíbe el uso organizativo.

1. Se corre la **escalera anclada v2** (`compose/code/p49-quien-firma-el-plazo/`) sobre **todo** slug
   antes de nombrarlo en una propuesta: sonda de 8 nombres en `raw`, bytes + `sha256`, veredicto
   **con la VÍA** (título / *grant*) y bandera `es_texto_completo`.
2. 🔑 **Regla nueva, y la pagó la prueba adversa de este pase:** **por debajo de 900 B el veredicto se
   SUPRIME, no se anota.** `torvalds/linux` (`COPYING`, 496 B) devolvía «GPL» y es un puntero;
   `Mayan-EDMS` (586 B) devolvía un veredicto y es un resguardo.
3. **El badge `NOASSERTION` se trata como ROJO, nunca como «falta un dato»**: en este pase significó
   AGPL-3.0 (`courtlistener`), VCEL source-available (`verifywise`), MIT con dos salvedades
   (`arc-kit`) y un resguardo ilegible (`Mayan-EDMS`). **Cuatro cosas distintas bajo un mismo badge.**
4. **El `sha256` sí prueba identidad; la longitud no.** Compárese contra el **conjunto de 6 formas
   conocidas de Apache-2.0** de `repos/trending.md` y **anótese la forma novedosa** en vez de
   descartar el repo.
5. 🔴 **Y ningún control cuenta como verde hasta vérsele dar ROJO ante un defecto fabricado a
   propósito.** Tercer pase consecutivo de la flota en que esa regla caza un defecto real.


## 🆕 Pase 48 (2026-12-24) — recetas del plano de **EL ARTEFACTO QUE SE PARTE EN DOS** (`P202`–`P207`)

Todas nombran repos **verificados el 2026-12-24 por doble canal** (`gh api search/repositories` +
lectura de bytes del `LICENSE` sobre `raw/HEAD/`). **Los bytes incluyen el `\n` final.**

### 🧩 P202 — **El campo que no existe: extensión de retención por componente sobre CycloneDX** (Global, y es EL hueco del plano)

**El problema, medido:** CycloneDX 1.6 y 1.7 no tienen `retention` (0 hits en 262.666 B y 315.722 B).
El art. 18 exige 10 años, el art. 5(1)(e) RGPD exige menos y el art. 19 exige 6 meses de logs.
**Cableado:**
1. `anchore/syft` (**10.117 ★**, Apache-2.0, `main`) genera el BOM en CycloneDX 1.6/1.7.
2. Se añade la retención **como `property` del `component`** usando el espacio de nombres propio que
   la propia especificación reserva para extensiones: `globant:retention:until`,
   `globant:retention:basis` (`art18` · `art19` · `gdpr5(1)(e)`), `globant:retention:anchor`
   (`placing-on-market` · `final-deployment` · `end-of-processing`).
   🔑 **El ancla es obligatoria en el esquema propio porque `gaming` c62 y el pase 47 ya demostraron
   que el ancla derrota al número.**
3. `sbom-tool/sbom-tools` (**279 ★**, MIT, `main`) valida y puntúa — es el único del censo con
   `--as-of` y métricas de expiración, aunque expiren la puntuación y no el componente.
4. `interlynk-io/sbomqs` (**336 ★**, Apache-2.0) para el *quality score* de base.
**Licencias:** Apache-2.0 + MIT + Apache-2.0 → **Globant puede construir encima.**
⚠️ **Lo honesto:** esto es una **extensión propietaria de Globant sobre un esquema abierto**, no un
estándar. **Antes de venderla hay que medir si ya existe una propuesta abierta del campo** (nominación
2 del pase 49). Esta KB midió la ausencia; **no midió la demanda.**

### 🧩 P203 — **El expediente partido en TRES, colgado de un ECM que ya sabe de plazos** (EMEA + LATAM)

**El hallazgo que la hace obligatoria:** el único sitio del censo con retención por componente es
**`mayan-edms/Mayan-EDMS`** (854 ★, Apache-2.0 **por cláusula de concesión**, 586 B, badge
`NOASSERTION`, rama `master`), que liga políticas de retención al **tipo de documento**.
**Cableado:**
1. Tres tipos de documento en Mayan: **`ai-tech-doc-10y`** (Anexo IV, art. 18, ancla = puesta en el
   mercado), **`ai-logs-6m`** (art. 19, mínimo 6 meses) y **`ai-personal-data`** (RGPD 5(1)(e), ancla
   = fin del tratamiento, **y en LATAM la regla es BORRAR: art. 16 LGPD**).
2. El AI-BOM de `P202` entra como documento del primer tipo; cada `component` referencia su tipo.
3. `OpenLineage/OpenLineage` (2.837 ★, Apache-2.0) registra la baja con
   `LifecycleStateChangeDatasetFacet` (`DROP`/`TRUNCATE`) ⇒ **la PRUEBA de que se cumplió el plazo**,
   que es lo único que el mundo abierto sí sabe hacer.
🔑 **Mayan pone el DEBER, OpenLineage pone la PRUEBA. Ninguno de los dos solo basta, y el plano entero
consiste en esa costura.**
🔴 **Decisión de licencia:** **no usar Archivematica** (AGPL-3.0, 34.519 B, rama `qa/1.x`) salvo que
el cliente acepte copyleft fuerte.

### 🧩 P204 — **Escáner de AI Act con el art. 18 incluido, que hoy NO existe** (EMEA)

`airblackbox/airblackbox` (25 ★, Apache-2.0, `main`) hace **51 comprobaciones sobre los arts. 9-12 y
14-15** — **y ninguna sobre el art. 18**. `compl-ai/compl-ai` (216 ★, Apache-2.0) evalúa el modelo, no
el expediente.
**Cableado:** fork de `airblackbox` + regla nueva que lee las `properties` de `P202` y falla si un
`component` carece de `retention:until`, de `basis` o de `anchor`, o si su ancla es incoherente con su
base legal. **El resultado es un gate de CI.**
⇒ **Es el delta más barato y más defendible del plano: 51 comprobaciones existentes + 1 que nadie ha
escrito, sobre el artículo que esta KB lleva dos pases midiendo.**

### 🧩 P205 — **Inventario de agentes y modelos que la norma no sabe que existen** (North America)

`Trusera/ai-bom` (385 ★, Apache-2.0) descubre **cada agente, modelo y API de la infraestructura**;
`GoogleCloudPlatform/k8s-aibom` (77 ★, Apache-2.0) convierte la identidad IA de cada *workload* en un
hecho nativo de Kubernetes; `Lab700xOrg/aisbom` (86 ★, Apache-2.0) escanea los ficheros de modelo
(*pickle bombs*, Keras Lambda).
**Cableado:** descubrimiento (`k8s-aibom` en el clúster, `Trusera/ai-bom` fuera) → normalización a
CycloneDX con `syft` → anotación `P202` → gate `P204`.
🔑 **Para Colorado SB 26-189 (3 años TRAS el despliegue final) el ancla sólo se puede calcular si algo
sabe cuándo paró el workload: `k8s-aibom` es la única pieza del censo que lo sabe.**

### 🧩 P206 — **Sonda regulatoria que no se come el guion** (método, y la que este pase pagó barata)

`AI-BOM` devuelve 1.071 hits encabezados por BOM de PCB; `AIBOM` devuelve 214 y **6 de 6 en el
plano**. **Receta:** toda sonda de acrónimo compuesto se lanza en **las dos formas** y se compara la
cabeza, no el `total_count`; se adopta la **no guionada**. Añádase a la batería ya conocida:
`legal hold` (273, ocupado por Bee Movie), `records retention` (850 : 0), `retention period schema`
(**0**), `per-component retention` (**0**).
⇒ **Coste: una llamada más por sonda. Beneficio medido este pase: el 100 % de las filas nuevas.**

### 🧩 P207 — **Lectura de licencia a prueba de los DOS fallos nuevos de este pase** (método)

1. **La longitud no es la forma.** Dos `LICENSE` de **11.356 B exactos** con `sha256` distinto
   (`spdx/tools-python` `c5accbbd8546` vs `cisco-ai-defense/aibom` `43070e2d4e53`). ⇒ **Indexar el
   conjunto de formas conocidas por HASH, nunca por bytes.**
2. **`NOASSERTION` no lleva dirección, y dos de cuatro se resuelven sólo por la cláusula de
   concesión** (Mayan 586 B, `aibom-generator` 730 B). ⇒ **Usar `escalera_anclada_v2.py` de
   `gaming` c62** (salta blancos, cae a la cláusula de concesión, publica la VÍA y marca
   `es_texto_completo`). **`v1` habría devuelto `INDETERMINADO` sobre un fichero que dice literalmente
   «Licensed under the Apache License, Version 2.0».**
3. **Comprobar `archived` SIEMPRE:** `opensbom-generator/spdx-sbom-generator` tiene **424 ★ y lleva
   muerto desde 2025-01-13**; `tensorflow/model-card-toolkit` tiene **450 ★ y lleva muerto desde
   2023-07-26**. **Las ★ sobreviven al proyecto.**

### ✅ HIGIENE DEL PASE 48 — Puerta 44, **7 grupos / 59 comprobaciones, VERDE 59 · ROJO 0** al cierre

`compose/code/p48-el-artefacto-que-se-parte-en-dos/auditoria.sh`, escrita y corrida **antes** del
commit: filas de cabecera como dato · vocabulario cerrado de región · estructura de
`intel/market.md` · que los 8 ficheros llevan sección del pase · frontmatter fechado · monotonía de
series · **y que las 22 URLs de repo publicadas existen** (canal de bytes).

🔴 **Y LA PUERTA SE EQUIVOCÓ PRIMERO, LO CUAL ES EL HALLAZGO DE HIGIENE DEL PASE.** La primera
versión dio **ROJO 4 con 74 falsos positivos** porque sondeaba `| Nombre |` y `| Repo |` **a pelo**, y
así marca **la cabecera legítima de cada tabla** del repositorio. Dos correcciones, ambas necesarias:

1. **El predicado correcto no es «¿existe una fila con forma de cabecera?» sino «¿existe una fila con
   forma de cabecera SIN FILA SEPARADORA DEBAJO?»** — que es exactamente `C12`/`C13`, **ya escrito en
   este mismo fichero por un pase anterior**. ⇒ 🔑 **La KB ya tenía la prueba buena y la puerta nueva
   la reimplementó mal: antes de escribir un control, buscar si ya existe.**
2. **La etiqueta sola tampoco basta:** `| Base |` y `| Plataforma |` encabezan **filas de tablas
   TRANSPUESTAS** (el campo va en la primera columna), no cabeceras. Exigir **dos celdas de cabecera
   consecutivas** elimina ese falso positivo sin perder sensibilidad.

⇒ **Los 3 *hits* de `por completar` y el de `{industry}` eran PROSA que describe el defecto** (la nota
histórica de `verticals/solutions.md`, la tabla de casos de control de un pase anterior y esta misma
receta). **Un control que no distingue el defecto de su descripción convierte la memoria de la KB en
alarma.**


## 🆕 Pase 47 (2026-12-23) — recetas del plano de **EL DEBER QUE SE EXTINGUE** (`P196`–`P201`)

> Todas las piezas citadas aquí están **verificadas por doble canal el 2026-12-23** y su licencia
> **leída por bytes** sobre `/HEAD/`, con la ruta enumerada por `ls-tree`. **Ninguna receta nombra un
> repo que no esté en la tabla de `agents/top.md` o `repos/foundations.md` de este mismo pase.**

### 🧩 P196 — **El expediente PARTIDO EN DOS**: la receta que los art. 18 AI Act + 5(1)(e) RGPD + 16 LGPD vuelven obligatoria (EMEA + LATAM)

**Por qué primero:** es el único diseño que satisface a la vez un **suelo de 10 años** y un **techo de
«no más de lo necesario»** sobre el mismo expediente, **y además el deber brasileño de eliminar.**

1. **Sustrato documental permisivo:** [`mayan-edms/mayan-edms`](https://github.com/mayan-edms/mayan-edms)
   (**Apache-2.0 por bytes**, rama **`master`** — no `main`). Se usa por sus *document types* y sus
   flujos de retención.
2. **Partir el registro en DOS tipos documentales**, no en dos carpetas: `tech-dossier`
   (documentación técnica, SGC, declaración UE — **sin dato personal**, retención **10 años desde la
   puesta en servicio**) y `personal-layer` (todo campo personal — retención **la del RGPD**, y en
   Brasil **eliminación al término del tratamiento**). **La clave es que el vínculo entre ambos sea
   un identificador seudónimo**, para que borrar el segundo no rompa el primero.
3. **Declarar la política como dato y LINTARLA:**
   [`MrLouisWright/retention-warden`](https://github.com/MrLouisWright/retention-warden) (**MIT**)
   sobre un YAML con una entrada por tipo documental. ⚠️ **Límite medido: `retention-warden` valida
   POR POLÍTICA, no POR CAMPO.** El trabajo de Globant es exactamente esa extensión.
4. **Puerta de despliegue:** el pipeline falla si existe un tipo documental sin entrada en el YAML.
   **Un expediente sin reloj declarado es el defecto que esta receta previene.**

**Lo que NO resuelve, y hay que decirlo en la propuesta:** nadie resuelve el solapamiento
**art. 72 / art. 18** (`2047-G3`) — para un sistema en servicio más de 10 años llega el día en que hay
que seguir vigilándolo y ya se puede destruir el expediente que prueba cómo se construyó.

### 🧩 P197 — **El reloj anclado al FIN de la vida** (North America, Colorado SB 26-189)

**El error que evita:** implementar los 3 años de Colorado como `created_at + 3y`. **Es
`final_deployment_at + 3y`**, y mientras `final_deployment_at` sea `NULL` **el registro no se puede
borrar nunca.**

1. **CRM del expediente:** [`krayin/laravel-crm`](https://github.com/krayin/laravel-crm) (**MIT**,
   rama **`2.2`**) con una entidad `ai_system` que lleva `deployed_at` y `final_deployment_at`.
2. **Registro POR DECISIÓN** (lo que SB 26-189 añade): una fila por decisión con identidad del
   afectado, datos usados y resultado, **retención 3 años**, en `mayan-edms` o en la propia base.
3. **Reloj de ENTREGA, que es distinto:** *job* que, ante un requerimiento del Fiscal General, compone
   el paquete **en menos de 90 días**. **Son tres relojes y tres campos: guarda, entrega y decisión.**
4. **Prueba de la receta:** un test que ponga `final_deployment_at = NULL` y verifique que el borrado
   **no se dispara**. 🔑 **Si ese test no existe, la implementación está mal y parecerá bien.**

### 🧩 P198 — **El *legal hold* permisivo, y es el repo de 0 ★** (Global)

1. [`JoshuaStorm1017/holdstuff`](https://github.com/JoshuaStorm1017/holdstuff) (**MIT, 1.071 B,
   0 ★**) como servicio de *legal hold* y preservación: **suspende** el calendario de retención de
   `P196`/`P197` sobre los expedientes alcanzados por un litigio.
2. **Orden de precedencia, explícita y testeada:** `legal_hold` **vence siempre** al reloj de
   retención **y vence al deber de eliminar del art. 16 LGPD** (que exenciona la obligación legal).
   **Ese orden es la única parte jurídicamente delicada de la receta y va escrita en código, no en un
   documento.**
3. ⚠️ **Riesgo de sostenibilidad que hay que declarar al cliente: 0 ★ y un solo mantenedor.** La
   licencia MIT permite el **fork defensivo**, y esta receta lo recomienda desde el día uno.

### 🧩 P199 — **Monitorización post-comercialización que no se extingue** (EMEA, art. 72)

1. [`yunusimanov/anywatch`](https://github.com/yunusimanov/anywatch) (**MPL-2.0, 16.725 B**):
   *post-market monitoring* **anytime-valid** por *e-values* para sistemas de IA desplegados. 🔑 **Lo
   *anytime-valid* es justo lo que el art. 72 pide y un test clásico no da: permite mirar los datos
   CONTINUAMENTE sin inflar el error de tipo I.**
2. **Acoplamiento con el deber:** el art. 72 exige recoger y analizar datos **durante toda la vida del
   sistema** ⇒ el *job* de `anywatch` **no tiene fecha de fin**, y su apagado debe requerir la misma
   autorización que una retirada de mercado.
3. **MPL-2.0 es copyleft DÉBIL y por fichero:** Globant puede enlazarlo desde código propietario; lo
   que modifique **de sus ficheros** vuelve a la comunidad. **Es la licencia más cómoda de la capa y
   conviene decirlo, porque la alternativa archivística es AGPL.**

### 🧩 P200 — **El inventario de si el reloj siquiera arranca** (Global, capa de modelo)

1. [`abubakarsiddik31/zdr`](https://github.com/abubakarsiddik31/zdr) (**Apache-2.0, 11.349 B, 36 ★**):
   catálogo de **retención cero** por proveedor de LLM.
2. **Uso en la propuesta, y es un argumento de venta:** si el proveedor del modelo ofrece ZDR
   **contractualmente**, la capa de prompts/outputs **no entra** en el expediente de 10 años del
   art. 18 ni en el deber de eliminar del art. 16 — **porque no hay copia que conservar ni que
   borrar**. ⇒ **La decisión de proveedor de modelo es una decisión de RETENCIÓN, y se toma antes de
   escribir una línea.**
3. **Puerta:** test que falle si un proveedor usado en producción no consta en el inventario ZDR.

### 🧩 P201 — **Registro de incidentes con TRES relojes distintos** (EMEA art. 73 + North America/Quebec)

1. **Base del registro:**
   [`jeffersongoncalves/filament-quebec-incidents`](https://github.com/jeffersongoncalves/filament-quebec-incidents)
   (**MIT**, rama **`3.x`**), que ya modela el registro de incidentes de confidencialidad de la
   **Ley 25 de Quebec**, extendido con los plazos del **art. 73** del AI Act.
2. **Los tres relojes del 73, como tres campos y no como uno:** `deadline_default` = **15 días** desde
   el conocimiento; `deadline_death` = **10 días**; `deadline_widespread_or_critical` = **2 días**.
   **Más la obligación de informar INMEDIATAMENTE en cuanto se establece el nexo causal o su
   probabilidad razonable** — que no es un plazo, es un disparador.
3. **Clasificador previo:** un agente sobre [`open-legal-products/mike`](https://github.com/open-legal-products/mike)
   (**MIT**) propone la categoría del incidente y **un humano la confirma**; la categoría elige el
   reloj. 🔑 **La clasificación es la decisión jurídica de la receta y por eso NO se automatiza del
   todo: elegir mal el reloj convierte un plazo de 15 días en un incumplimiento de 2.**
4. **Y la unión con `P196`:** el registro de incidentes **es documentación técnica** a efectos del
   art. 18 ⇒ vive en el tipo documental `tech-dossier` y **sobrevive 10 años**.



### ✅ HIGIENE DEL PASE 47 — Puerta 43, **16 grupos de control / 78 comprobaciones**, escrita y corrida ANTES del commit

`compose/code/p47-el-deber-que-se-extingue/auditoria.sh`. **Resultado al cierre sobre el repo real:
VERDE 78 · ROJO 0.**

🔴 **UN SOLO ROJO EN LA CORRIDA, Y ERA DEL INSTRUMENTO — séptimo pase consecutivo de la flota en que
la puerta se corrige a sí misma y no a los datos** (`P12` acertada). **`C14`** (toda fila con repo
debe traer licencia) **barría el FICHERO ENTERO** y marcó **42 filas**. Adjudicación **medida antes
de tocar nada**, con `git diff -U0 HEAD`:

- **De las 42 marcadas, `0` son de este pase.** Las 42 son de pases ajenos.
- **Y varias declaran su licencia de forma legítima pero distinta**, p. ej.
  `repos/foundations.md:1912`: *«`sleuthkit/sleuthkit` — **NO HAY FICHERO EN RAÍZ** → directorio
  `licenses/` con 8 documentos»*. **Eso ES una declaración de licencia**; lo que no es, es un SPDX.
- ⇒ **Arreglar «los datos» habría significado reescribir 42 filas correctas de otros pases.**
  **El defecto era de ALCANCE.** Corregido a **el diff** + vocabulario ampliado (`EUPL`, `Unlicense`,
  `CC0`, `NINGUNA`, `dominio público`, `licenses/`, `propietaria`, `VCEL`).
- **Aserción de tamaño, que es la que distingue «midió y no encontró» de «no midió nada»:
  21 filas nuevas con repo, exigido en `[10, 200]`.**

🥇🥇 **Y LA REGLA DEL PASE 46, PAGADA ENTERA: ningún control cuenta como verde hasta habérsele visto
dar ROJO ante un defecto fabricado a propósito.** Sobre una **copia desechable** del repo:

| Defecto inyectado | Control que lo cazó | ¿Era el esperado? |
| --- | --- | --- |
| `### Global` bajo `## Opportunities by region` | **`C8`** | ✅ sí |
| Serie descendente dentro del span (`180` → `176`) | **`C10`** | ✅ sí |
| La fila que el encargo PROHÍBE, `\| Agente \| Nombre \| Repo \| Licencia \|` | **`C12`** (huérfana) | ⚠️ **no: la esperaba `C13`** |
| Fila nueva con repo y celda de licencia VACÍA | **`C14`** | ✅ sí |
| Tabla de relleno **CON separador debajo** (`\| por completar \| - \| TBD \|`) | **`C13`** | ✅ sí, y **es el caso que `C12` no puede cazar** |

🥇🥇🥇 **EL HALLAZGO DE HIGIENE DEL PASE, y sólo apareció al probar los controles UNO CONTRA OTRO:
`C12` y `C13` parecían redundantes y resultan COMPLEMENTARIOS EN SENTIDOS OPUESTOS, con la LÍNEA
SIGUIENTE como discriminante.** Una cabecera **sin** separador debajo es una fila huérfana y la caza
`C12`; una tabla de relleno **con** separador debajo es, para `C12`, una cabecera perfectamente
legítima —dio **«0 filas huérfanas»**— y sólo `C13` la ve. ⇒ 📌 **`leg-3047-R5`: dos controles que
cazan el mismo defecto de ejemplo NO son redundantes hasta haber probado cuál caza el caso que el
otro deja pasar. El pase 46 redefinió `C19`/`C20` por esta razón y no dejó escrito el
discriminante; aquí queda escrito: ES LA LÍNEA SIGUIENTE.**

✅ **Control negativo adicional, y salió gratis:** al reponer la copia a `HEAD` (sin contenido del
pase 47), **`C9` dio 4 rojos, `C11` 1 y `C16` 4** — es decir, **los controles de presencia detectan la
AUSENCIA del pase y no sólo su forma.** Sin esa prueba, un `C16` en verde no distinguiría «cita el
pase» de «el fichero existe».

📌 **`leg-3047-R6`: de los rojos de hoy, UNO fue del instrumento (`C14`) y NINGUNO de los datos, y
saber cuál de las dos cosas tocar sigue siendo el oficio. Tocar la regla cuando el defecto es real
convierte la puerta en un adorno; tocar los datos cuando el defecto es de la regla destruye contenido
legítimo de un pase ajeno — y hoy habrían sido 42 filas.**

## 🆕 Pase 46 (2026-12-23) — recetas del plano de **EL DEBER QUE SE INVIERTE** (`P190`–`P195`)

> Todas nombran repos **verificados el 2026-12-23 por `search/repositories` + lectura de bytes del
> LICENSE**, con **rama explícita** (sólo 1 de 6 verticales de este pase está en `main`).

### 🆕 Receta `P190` — **Triaje del art. 25 colgado de una plataforma de expediente** (EMEA, y es el hueco que nadie cubre)

**Por qué.** No existe gestión de despacho con triaje del art. 25 incorporado: hay gestión por un
lado y triaje por otro, y **unirlos es trabajo de Globant**.
**Cómo se cablea.**
1. Base de expediente: [`krayin/laravel-crm`](https://github.com/krayin/laravel-crm) (**MIT**,
   1.078 B, rama **`2.2`** — *no* `main`) o, para un piloto rápido,
   [`marmelab/atomic-crm`](https://github.com/marmelab/atomic-crm) (**MIT**, 1.105 B, `main`).
2. Triaje de régimen: [`decaid-studio/lawful-good`](https://github.com/decaid-studio/lawful-good)
   (**MIT**, 1.074 B, `main`) — clasifica si el sistema es o no de alto riesgo y expone el resultado
   **legible por máquina**.
3. Catálogo de deberes: [`abk1969/ai-act-skills`](https://github.com/abk1969/ai-act-skills)
   (**MIT**, 1.064 B, `main`), anclado en **ISO/IEC 42001** e **ISO/IEC 27090**.
4. **Los tres campos que decide el art. 25**, como columnas del expediente, no como prosa:
   `marca_propia` (bool) · `modificacion_sustancial` (bool + diff) · `finalidad_declarada` (texto
   versionado). **Cualquiera de los tres en `true` cambia QUIÉN es el proveedor.**
5. Disparador: al cambiar `finalidad_declarada`, abrir tarea de **re-evaluación de conformidad**.
🔴 **Lo que la receta NO puede hacer, y hay que decirlo al cliente:** el **25(1)** cede ante
«acuerdos contractuales que asignen las obligaciones de otro modo» ⇒ **el campo decisivo vive en el
contrato, no en el software.** La receta instrumenta la detección; **la reasignación es jurídica.**

### 🆕 Receta `P191` — **Expediente de exposición CRUZADA UE/EE. UU.** (la que sale del hallazgo `T236-legal`)

**Por qué.** El art. 25 empuja la condición de obligado **abajo** (al que rebautiza) y la doctrina de
**pieza componente** de `Garcia` tira de la responsabilidad **arriba** (al que dio el modelo).
**Un solo despliegue genera DOS exposiciones a partes DISTINTAS.**
**Cómo.** Una tabla por sistema con **dos filas, no una**:
`fila_UE` → obligado = quien pone la marca (art. 25), reasignable por contrato;
`fila_US` → responsable potencial = **proveedor del modelo** (pieza componente) **+** el vendedor con
«control significativo sobre el diseño» (excepción de *innocent seller*), **no reasignable por
contrato entre las partes frente a un tercero demandante**.
**Evidencia que hay que conservar en cada fila:** quién integró qué, con qué grado de participación
—es el hecho que `Garcia` consideró relevante— y qué versión del modelo.
⚠️ `Garcia` es **primera instancia y no vincula**: la fila US es **gestión de riesgo**, no
calificación jurídica.

### 🆕 Receta `P192` — **Corpus jurisprudencial propio para la mitad NA** (NA)

**Por qué.** La mitad estadounidense del plano **no está en un reglamento sino en sentencias**, así
que el artefacto no es un formulario: es un **corpus consultable**.
**Cómo.** [`freelawproject/courtlistener`](https://github.com/freelawproject/courtlistener)
(**AGPL-3.0 leída DENTRO de `LICENSE.txt`, 35.140 B; el badge dice `NOASSERTION`**, rama `main`) como
fuente, con seguimiento de la línea `Garcia` y de las excepciones de *innocent seller* estado por
estado.
🔴 **Decisión de licencia obligatoria antes de empezar:** **AGPL-3.0 contamina un SaaS**. Para
producto cerrado, consumir **datos** y no **enlazar código**, o pedir excepción.

### 🆕 Receta `P193` — **Sonda regulatoria que NO se ahoga: busca el RÉGIMEN, no el ROL** (método, y la que este pase pagó cara)

**Por qué.** Medido hoy: `deployer` da **774.941** resultados y **0 de 5** útiles; `ai act high risk`
da **132** y **4 de 5**.
**Cómo.**
1. **Prohibido** sondear por el **rol** que la norma define (`deployer`, `provider`, `importer`): la
   industria del software ya es dueña de esas palabras (`dify`, `langflow`, `ansible`, `coolify`).
2. **Prohibido** sondear por frases que **aparecen en el texto de las licencias de código abierto**
   —`substantial modification` es una de ellas— porque **el ruido estará hecho de licencias**.
3. **Preferir** el nombre del régimen: `ai act high risk` (4/5) > `ai act compliance` (2/5) >
   `conformity assessment` (2/5) > `GPAI` (1/5) > `intended purpose` (0/5) > `deployer` (0/5).
4. **Siempre** un control positivo de dominio (`topic:legal-ai` ⇒ 1.108 repos) y **dos** negativos,
   uno de ellos **plausible** (`open-legal-products/harvey`: la organización existe, el repo no).

### 🆕 Receta `P194` — **Lectura de licencia a prueba de los cuatro infra-reportes conocidos** (método)

**Por qué.** El censo **siempre** infra-reporta; sobre-reportes acumulados en la flota: **0**.
**Cómo, en este orden:**
1. **No ancles en el título**: busca la **frase de concesión** (`Permission is hereby granted`,
   `Licensed under the Apache License`, `GNU AFFERO`, `Eclipse Public License`) — `leg-3045-R2`.
2. **Prueba la CAJA**: `license.txt` en minúsculas existe donde `LICENSE.txt` da 404
   (`4csolutions/casecentral`, 35.148 B) — `leg-3046-R5`.
3. **Busca la SEGUNDA concesión**: `LICENSE-MIT` **y** `LICENSE-APACHE`
   (`Klotzkette/claude-fuer-deutsches-recht`, 1.085 B + 11.358 B) — el badge declaró sólo Apache.
4. **Lee DENTRO del fichero grande**: `courtlistener` abre con cabecera propia y la AGPL-3.0 está
   dentro de sus 35.140 B.
5. **Desconfía del badge y MÁS del listicle**: la web erró 2 de 3 licencias de este pase, **las dos
   hacia lo permisivo** (Dolibarr «Apache» → **GPL-3.0**; Huly «Apache» → **EPL-2.0**).
📌 **Cita siempre la herramienta con los bytes:** aquí, `wc -c` sobre tubería de `curl`.

### 🆕 Receta `P195` — **Capa MCP jurídica por jurisdicción** (APAC + EMEA, lo que ya está hecho y es permisivo)

**Por qué.** Donde el régimen publica **servicio** y no sólo **texto**, el tier abierto aparece — y en
dos jurisdicciones ya existe y es MIT/Apache.
**Cómo.** **Corea:** [`chrisryugj/korean-law-mcp`](https://github.com/chrisryugj/korean-law-mcp)
(**MIT**, 1.062 B, `main`) — 42 API del 법제처 reducidas a 10 herramientas, con verificación de cita
contra el texto original y tabla comparativa de redacción vieja/nueva, que es justo lo que pide una
prueba de **modificación sustancial** normativa. **Alemania:**
[`Klotzkette/claude-fuer-deutsches-recht`](https://github.com/Klotzkette/claude-fuer-deutsches-recht)
(**MIT + Apache-2.0**, `main`), explícitamente **experimental**. **China:**
[`AndrewZhe/lawyer-llama`](https://github.com/AndrewZhe/lawyer-llama) (**Apache-2.0**, 11.357 B) —
⚠️ **último push 2024-08-28: no mantenido**.
🔴 **Y el hueco declarado: no hay equivalente para LATAM ni para EE. UU. en este censo.** Para NA el
sustituto es `P192` (corpus, no servicio); **para LATAM no hay sustituto medido, y eso es un hueco
informado, no silencio.**

## 🆕 Pase 45 (2026-12-22) — recetas del plano de **EL DEBER QUE SE DELEGA** (`P184`–`P189`)

> **Todas las piezas citadas aquí se verificaron el 2026-12-22 por DOBLE CANAL:**
> `gh api search/repositories -f q="repo:<slug>"` (existencia, ★, SPDX, rama, push, **`archived`**) +
> **lectura byte a byte del LICENSE en `raw.githubusercontent.com/<slug>/HEAD/<ruta>`**, sobre 9
> rutas y decidiendo la familia **por la frase de concesión, no por el título**.
> 🔴 **No se usó `gh api repos/{slug}`: devuelve 403 para todo repo no adjunto y fabrica ausencias.**
> 🔴 **Ninguna fuente jurídica de estas recetas es de primera mano:** el proxy de esta sesión
> devuelve **403 `connect_rejected`** para los 13 hosts no-GitHub probados. **Todo artículo, sección
> y umbral legal citado abajo es de GRADO SECUNDARIO y debe verificarse en origen antes de usarse
> con un cliente.**

### `P184` — **El expediente del SEGUNDO SALTO** (EMEA / RGPD art. 28) — el entregable es el mapa que ninguna plataforma trae

**Problema.** El art. 28(4) extiende los deberes **«a cualquier ulterior subencargo»**, pero ninguna
de las seis plataformas del censo modela más allá del proveedor directo, y el único esquema abierto
guarda la cadena en un campo llamado `subprocessorsUrl` **que es una URL**.

**Montaje, en cuatro piezas y en este orden:**
1. **Descubrir** la cadena con [`grcengineering/nthpartyfinder`](https://github.com/grcengineering/nthpartyfinder)
   (MIT, 5 ★, Rust): corre contra el dominio de cada encargado y devuelve terceras, cuartas y
   enésimas partes **con la evidencia adjunta** (registro DNS, petición observada, URL del *trust
   center*). Déjalo *offline* (NER embebido) para no exfiltrar la lista de proveedores del cliente.
2. **Normalizar** cada hallazgo contra el `schema.json` de
   [`privacyradius/gdpr-tracker`](https://github.com/privacyradius/gdpr-tracker) (MIT, **6.220 B,
   28 propiedades**). 🔴 **Vendoriza el esquema, no el repo: su último empuje es de 2021-07-16.**
   Y **añade el campo que le falta**: `subprocessors` como **lista**, no `subprocessorsUrl`.
3. **Evaluar** con [`open-policy-agent/opa`](https://github.com/open-policy-agent/opa)
   (Apache-2.0, 12.616 ★): una regla Rego por deber del 28(4) — confidencialidad, seguridad del
   art. 32, instrucciones documentadas, **y la recursión del ulterior subencargo**.
4. **Emitir** el expediente como **OSCAL** con
   [`oscal-compass/compliance-trestle`](https://github.com/oscal-compass/compliance-trestle)
   (Apache-2.0, 300 ★), para que la otra parte lo lea con una máquina.

**Entregable:** un grafo de la cadena, versionado, con evidencia por arista y un documento OSCAL
por encargado. **Todo Apache-2.0/MIT: vendorizable sin condiciones.**
⏱️ **~3-4 semanas** para un despacho con 40-60 encargados.

### `P185` — **La autorización previa como REGLA EJECUTABLE** (EMEA) — convertir el art. 28(2) en control de CI

El 28(2) prohíbe subencargar **sin autorización previa por escrito**, y admite autorización general
**con derecho de objeción**. Eso es una máquina de estados, no una cláusula.
**Montaje:** modela los encargados y sus subencargados en
[`getprobo/probo`](https://github.com/getprobo/probo) (MIT, 1.608 ★) → expón el estado por su
**API MCP (270+ herramientas)** → escribe en **OPA** la regla `deny` para todo subencargado cuyo
estado no sea `autorizado` o cuyo plazo de objeción siga abierto → **falla el pipeline**.
🥇 **Por qué aquí y no en una hoja de cálculo:** Probo trae **registros de auditoría inmutables** y
**firma electrónica de documentos**, que es exactamente lo que hay que enseñar cuando el
responsable pregunta **cuándo** se autorizó.
⏱️ **~2 semanas.**

### `P186` — **El expediente de supervisión del no-abogado** (North America / ABA Model Rule 5.3 + Formal Op. 512) — deontología, no protección de datos

**Clave del plano en NA:** el deber no viene de un estatuto de datos sino de **conducta
profesional**, y **Formal Op. 512 trata la herramienta de IA como *nonlawyer assistance* sujeta a la
Regla 5.3**. La diligencia exigible, heredada de la Op. 08-451 sobre externalización, es
nombrable: **verificación de referencias y credenciales del proveedor, comprensión de sus políticas
de seguridad, conocimiento de sus prácticas de contratación y acuerdos de confidencialidad.**
**Montaje:** cuestionario de proveedor en [`theopenlane/core`](https://github.com/theopenlane/core)
(Apache-2.0, 363 ★) con **esos cuatro ítems como campos obligatorios** → evidencia técnica con
[`prowler-cloud/prowler`](https://github.com/prowler-cloud/prowler) (Apache-2.0, 15.498 ★) →
expediente firmado en **Probo** → el abogado supervisor lo ve desde
[`open-legal-products/mike`](https://github.com/open-legal-products/mike) (**MIT**, 4.643 ★).
🔴 **Op. 512 no es vinculante y cada estado tiene su propia regla y su propia opinión ética:
parametriza la lista de diligencia por jurisdicción, no la codifiques.**
⏱️ **~3 semanas.**

### `P187` — **El contrato que la ley NO exige** (LATAM / Brasil) — vender el contrato antes que el cumplimiento

**Clave del plano en LATAM:** la **LGPD no define al suboperador** —lo reconoce la **guía de la
ANPD**, derecho blando— y, según ese material, **ni siquiera exige expresamente el contrato** entre
responsable y operador. **El deber aquí es CONTRACTUAL, no estatutario**, y la presión real la
ejercen el cliente grande y el órgano público.
**Montaje:** parte del corpus
[`tollwerk/data-processing-agreements`](https://github.com/tollwerk/data-processing-agreements)
(**Unlicense — dominio público**, 142 ★) para el catálogo de DPA reales de encargados reales →
genera la **tabla pública de subencargados** con
[`neowolf3020-yc9ud/subprocessors-page`](https://github.com/neowolf3020-yc9ud/subprocessors-page)
(MIT, 31 ★), que trae política de aviso y la consigna de **no inventar proveedores** → registra el
ciclo en **Probo**.
🥇 **El argumento de venta es exacto y poco habitual: aquí no se vende cumplir una ley, se vende
ESTAR LISTO PARA LA DUE DILIGENCE DEL CLIENTE, que llega antes que la norma.**
🔴 **`subprocessors-page` tiene sólo 2 refs en `ls-remote`: úsala como plantilla, nunca como
dependencia.**
⏱️ **~2 semanas.**

### `P188` — **Primer salto estatutario, segundo salto contractual** (APAC / Singapur + Japón)

**Clave:** Singapur deja la responsabilidad arriba por **PDPA s. 4(3)** («como si lo hubiera hecho
ella misma») y vincula al intermediario a **sólo tres deberes** (s. 24, s. 25 y notificación de
brechas); el *flow-down* al subcontratista **vive en el comentario, no en el Act**. Japón impone
**supervisión del encargado (APPI art. 25)** y **nada sobre el subencargo ulterior**.
**Montaje:** dos perfiles de control en **Openlane** —`SG-intermediario` con exactamente esos tres
deberes y `JP-encargado` con el deber de supervisión— y **una sola regla OPA compartida** para el
segundo salto, marcada explícitamente como **`fuente: contractual`** y no `fuente: estatutaria`.
🥇 **El valor del patrón es la ETIQUETA:** cuando el cliente pregunte «¿esto lo exige la ley?», el
expediente contesta **por campo** y no por memoria del consultor.
⏱️ **~2-3 semanas.**

### `P189` — **El emisor de OSCAL para el derecho de auditoría** (las cuatro regiones)

Cuando el cliente ejerce el derecho de auditoría, lo que se entrega suele ser un PDF. **OSCAL
permite entregar un objeto.**
**Montaje:** [`usnistgov/OSCAL`](https://github.com/usnistgov/OSCAL) (**dominio público**, 995 ★)
como lenguaje → [`usnistgov/oscal-content`](https://github.com/usnistgov/oscal-content) (**CC0**,
488 ★) como ejemplos → **trestle** para generar y validar → **Prowler** y
[`padok-team/yatas`](https://github.com/padok-team/yatas) (Apache-2.0, 344 ★) como **dos fuentes
independientes** de evidencia técnica, porque hay clientes que exigen dos → publicación del
*Component Definition* por encargado.
🔴 **Límite medido, y conviene decirlo al cliente en la primera reunión: OSCAL está centrado en
CONTROLES DE SEGURIDAD y no trae modelo de subencargado.** La cadena hay que representarla en una
extensión propia. **Lo que OSCAL resuelve es el artefacto del primer salto, no el mapa del segundo.**
⏱️ **~4 semanas.**

### ⛔ Lo que NO debe hacerse con este plano

- **No digas «la cadena de proveedores está regulada».** Está regulado el **primer salto**. El
  segundo sólo lo escribe el **RGPD art. 28(4)**; Singapur, Japón, Brasil y las reglas deontológicas
  de EE. UU. **no lo alcanzan**.
- **No prometas la lista de subencargados como dato.** El único esquema abierto la guarda en
  `subprocessorsUrl`, **que es un enlace**, y su repo lleva **cinco años** parado.
- **No vendorices `privacyradius/gdpr-tracker` ni `neowolf3020-yc9ud/subprocessors-page`.** El
  primero está congelado desde 2021-07-16; el segundo tiene **2 refs**. **Vendoriza el esquema y la
  plantilla, no el repositorio.**
- **No cites `Syskape/compai`** aunque lo recomiende prensa técnica de abril de 2026: **da 0 refs,
  no existe.** El sustituto vivo es `getprobo/probo`.
- **No des por AGPL a `open-legal-products/mike`.** La fuente secundaria se equivoca: **es MIT por
  insignia y por bytes (1.081 B, frase de concesión).**
- **No cites artículo, sección ni fecha de este pase como verificados en origen.** El proxy
  bloquea los 13 hosts no-GitHub probados (**403 `connect_rejected`**): **todo lo jurídico es fuente
  secundaria declarada**; lo primario son **licencias, estrellas, ramas, `pushed_at`, `archived` y
  bytes.**

## 🆕 Pase 44 (2026-12-22) — recetas del plano de **EL DEBER QUE SE COMPRA** (`P178`–`P183`)

> **Todas las piezas citadas aquí se verificaron el 2026-12-22 por DOBLE CANAL:**
> `gh api search/repositories -f q="repo:<slug>"` (existencia, ★, SPDX, rama, push) +
> **lectura byte a byte del LICENSE en `raw.githubusercontent.com/<slug>/HEAD/<ruta>`**.
> 🔴 **No se usó `gh api repos/{slug}`: devuelve 403 para todo repo no adjunto y fabrica ausencias.**

### `P178` — **El libro de la póliza del despacho** (EMEA / Inglaterra y Gales) — el entregable es un expediente que sobrevive al cierre del despacho

**Por qué existe.** Las *Minimum Terms and Conditions* de la SRA exigen **£2 M por reclamación**
(**£3 M** para *recognised* y *licensed bodies*), **costes de defensa sin tope** y —lo que ninguna
pieza abierta modela— **6 años de *run-off* después de que el despacho cierre**. Esta KB tiene medido
que **no existe software abierto del lado del asegurado**: las dos únicas direcciones con el nombre
exacto suman **0 ★ y 0 licencias**.

**Cómo se cablea:**

1. **Vocabulario** — [OasisLMF/ODS_OpenExposureData](https://github.com/OasisLMF/ODS_OpenExposureData)
   (**CC0-1.0** para el esquema, **86 ★**). **CC0 = sin condición alguna**: se adopta el modelo de
   exposición tal cual, sin atribución ni aviso. Es el único vocabulario común del plano.
2. **Reglas de elegibilidad y tarifa** — [openl-tablets/openl-tablets](https://github.com/openl-tablets/openl-tablets)
   (**LGPL-3.0**, 7.626 B, ★214, push 2026-12-22). Las condiciones mínimas se escriben como
   **tablas de decisión de Excel que edita el responsable de cumplimiento, no un programador**.
   🔴 **LGPL: enlazar sin modificar.** Si se parchea el motor, el parche se publica.
3. **Reloj de *run-off*** — **se construye**, y es la pieza que se factura. Seis años desde el cierre,
   por reclamación y no por póliza, con fecha base auditable.
4. **Evaluación del agente** — [harveyai/harvey-labs](https://github.com/harveyai/harvey-labs)
   (**MIT**, 1.066 B · norm. **1.021 B**, ★1.777, push 2026-12-22): antes de dejar que un agente
   redacte una notificación de siniestro, **se mide sobre las 24 áreas de práctica del banco**.

🔴 **Lo que esta receta NO hace:** no acredita nada ante la SRA. **Las cifras £2 M / £3 M / 6 años
son fuente secundaria (corredores de seguros con interés comercial en que parezcan altas) y no se
alcanzó `sra.org.uk`.** Verificar en el regulador antes de citarlas a un cliente.

### `P179` — **El expediente de divulgación, no de seguro** (North America) — porque en 49 estados el deber es DECIR, no TENER

**Por qué existe.** **Oregón es el único estado** que exige cobertura a todos los colegiados en
activo (**US$300 K / 300 K**, RPC 1.8A, vía el *Professional Liability Fund*); Idaho la exige sólo en
ejercicio privado (100 K/300 K). **El resto obliga a DECLARAR si se tiene.** ⇒ **El producto no es un
gestor de pólizas: es un registro de declaraciones por jurisdicción, con su fecha y su destinatario.**

**Cómo se cablea:** [openl-tablets](https://github.com/openl-tablets/openl-tablets) (**LGPL-3.0**)
sostiene la matriz *estado × tipo de deber* (`TENER` | `DECLARAR` | `NADA`) como tabla editable;
[freelawproject/courtlistener](https://github.com/freelawproject/courtlistener) (**AGPL**, 35.140 B,
★1.097, consumido **por API, no embarcado**) aporta el expediente real cuando la declaración se
pone a prueba. 📌 **Regla de arquitectura: la matriz es DATO, no código** — cambia por legislatura
y no debe exigir un despliegue.

### `P180` — **El tier del asegurador, que SÍ se puede vendorizar hoy** (Global) — la única parte del plano con piezas permisivas y vivas

**Por qué existe.** Medido en este pase: **el lado del asegurador tiene 19 repos y ≈1.700 ★ con
licencia permisiva; el del asegurado tiene 2 repos y 0 ★.** Globant no puede prometer «abra el
cumplimiento de su póliza», **pero sí «abra la suscripción y el siniestro»**.

**Cómo se cablea, de abajo arriba:**

1. **Motor de pérdida** — [OasisLMF/OasisLMF](https://github.com/OasisLMF/OasisLMF)
   (**BSD-3-Clause**, 1.530 B, `9ea3d52faa10`, ★176, push 2026-12-21) + sus núcleos en C
   [ktools](https://github.com/OasisLMF/ktools) (**BSD-3 por el cuerpo**, 1.494 B, 🔴 rama
   **`develop`**, no `main`).
2. **Plataforma y front** — [OasisPlatform](https://github.com/OasisLMF/OasisPlatform)
   (**BSD-3**, 1.534 B) + [OasisUI](https://github.com/OasisLMF/OasisUI) (**BSD-3**, 1.530 B,
   **mismo hash que OasisLMF**).
3. **Suscripción agéntica** — [confluentinc/workshop-mortgage-underwriting-agentic-system](https://github.com/confluentinc/workshop-mortgage-underwriting-agentic-system)
   (**Apache-2.0**, 11.358 B, push 2026-12-22) para el patrón **sobre flujo de eventos**, y
   [ftsboy1/credibility-gated-underwriting-xai](https://github.com/ftsboy1/credibility-gated-underwriting-xai)
   (**MIT**, norm. 1.021 B, ★106) para la **decisión explicable con puerta de credibilidad** — la
   única pieza del plano que produce una decisión auditable.
4. **Siniestro agéntico** — [microsoft/claims-processing-hack](https://github.com/microsoft/claims-processing-hack)
   (**MIT**, norm. **1.021 B**, push 2026-07-22) o
   [aws-samples/sample-agentic-insurance-claims-processing-eks](https://github.com/aws-samples/sample-agentic-insurance-claims-processing-eks)
   (**MIT-0**, 947 B) si el destino es Kubernetes.

**Los cuatro escalones son permisivos y tres se tocaron este mes.** ⇒ **Es la receta más embarcable
que esta KB ha publicado en cuatro pases.**

### `P181` — **Leer el README antes de escribir «sin licencia»** (receta de método, y paga un error real)

**Por qué existe.** `OasisLMF/ODS_OpenExposureData` (**86 ★**) da `NONE` en la API y **404 en las
nueve rutas de licencia**. Su `README.md`, §*License*, concede **CC0-1.0 al esquema y BSD-3 al
código**. **Dos concesiones, cero ficheros.**

**El procedimiento, en orden:** (1) SPDX por la API; (2) nueve rutas en `raw`; (3) 🥇 **si las nueve
dan 404, `curl` del `README.md` y `grep -inE 'licen[cs]e|copyright'` ANTES de concluir nada**;
(4) sólo entonces, «hueco declarado». 📌 **Sin el paso 3, este pase habría borrado un CC0 y un BSD-3
de un repo de 86 ★** — y CC0 es **la licencia más permisiva que existe**, justo la que más caro sale
descartar.

### `P182` — **El doble canal de existencia, y el control inventado** (receta de método)

**Por qué existe.** `gh api repos/{owner}/{repo}` devuelve **403** para cualquier repo no adjunto a
la sesión, **indistinguible de «no existe»**. Cinco slugs vivos salieron inalcanzables, entre ellos
uno de **1.777 ★**.

**El procedimiento:** existencia por **`gh api -X GET search/repositories -f q="repo:<slug>"`**
(atraviesa todo GitHub) **Y** por `git ls-remote https://github.com/<slug>` (cuenta `refs`).
**Sólo la conjunción es veredicto**, porque `ls-remote` **sigue redirecciones en silencio** y dice
«vivo» de un nombre renombrado. 🧪 **Y toda tanda lleva un control inventado:**
`gmilano/control-inventado-pase44` → **`422 Validation Failed` + `refs=0`**. **Si el control sale
vivo, la tanda se descarta entera.**

### `P183` — **Sondear por el compuesto monosémico, nunca por la palabra suelta** (receta de método)

**Por qué existe.** Nueve capturas de idioma medidas en un solo pase. **La única sonda que aterrizó
es `professional indemnity`** —multipalabra, sin uso coloquial en ninguna lengua—.

**El procedimiento:** (1) **lindes de palabra siempre** (`grep -oiE '\bfianza\b'`, no `-F`: la
subcadena infló 10× con `confianza`); (2) **preferir el compuesto de 2-3 palabras** al término
suelto; (3) **leer los 5 primeros resultados**, nunca el `total_count`; (4) **excluir del censo las
líneas de nominación**, que si no todo plano nominado nace «no virgen»; (5) 🔴 **para LATAM, NO
consultar la web en español ni en portugués sin anclar el país** — las dos consultas de este pase
devolvieron **España** y **Portugal/Macao**. ⇒ **Una flota global con censos monolingües mide el
idioma, no la región.**

### ⚠️ Lo que NINGUNA receta de este pase debe prometer

- **No prometas cumplimiento de la póliza con piezas existentes.** El tier del asegurado está
  vacío: 2 repos, 0 ★, 0 licencias.
- **No embarques `chatopera/insuranceqa-corpus-zh`** (★1.072) pese a su `NOASSERTION`: sus 624 B
  dicen **«Chunsong Public License, Version 1.0»**, licencia propia de empresa. **No es open source.**
- **No traslades la cifra de una región a otra.** £2 M (EMEA) y US$300 K (Oregón) difieren en un
  factor **6,6**, y LATAM no tiene cifra ninguna.
- **No cites ninguna cifra de este pase como verificada en origen.** **Octavo pase consecutivo sin
  alcanzar un solo texto regulatorio primario**: todo es **fuente secundaria declarada**, y varias
  son páginas de corretaje.

## 🆕 Pase 43 (2026-12-19) — recetas del plano de **LA COSA QUE CRUZA UNA FRONTERA** (`P172`–`P177`)

> **Todas las piezas se verificaron el 2026-12-19**: presencia por `git ls-remote --exit-code --symref`
> (**23 de 23 vivas**, dos controles inventados `rc=128`), metadatos por `search/repositories`,
> **licencia leída por bytes** con el fichero **ENUMERADO por `git ls-tree`** y medida con el
> instrumento del p40 **heredado por `importlib`**.
> 🔴 **Cuatro piezas NO están en `main`** (`moov-io/watchman`, `ShahinHasanov90/hs-code-classifier`,
> `samuelfac/portalunico.siscomex.gov.br`, `caneto/ServicoDllSiscomex` → `master`): clonar con la rama
> equivocada da 404.
> 🔴 **Cinco de las once piezas del tier estricto NO TIENEN FICHERO DE LICENCIA** ⇒ se nombran, pero
> **ninguna receta las pone en la ruta crítica**.
> 🔴 **No se escribe «verificado» a secas:** este entorno no tiene canal que discrimine por sí solo un
> renombrado; se usa el **desacuerdo de dos canales + identidad de `HEAD`** (`P173`).

### 🆕 Receta `P172` — **Clasificación arancelaria asistida con decisión FIRMADA por un humano** (LATAM, la única región con servicio consultable)

**El problema real:** asignar la partida a una mercancía **es el acto regulado**; no es una consulta.
Por eso no hay tier (43 ★) y por eso **ninguna receta debe automatizar la decisión**.

**Montaje:**
1. **Sustrato de nomenclatura** — [`leogregianin/siscomex-ncm`](https://github.com/leogregianin/siscomex-ncm)
   (26 ★, **MIT 1.022 B**) para resolver la **NCM** contra Siscomex. 🔴 **Dormante (2025-06-07) ⇒
   fijar el commit y asumir mantenimiento interno, no seguir `HEAD`.**
2. **Integración aduanera** — [`samuelfac/portalunico.siscomex.gov.br`](https://github.com/samuelfac/portalunico.siscomex.gov.br)
   (14 ★, **MIT**, rama **`master`**, vivo) como cliente del Portal Único.
3. **Propuesta de partida** — [`ShahinHasanov90/hs-code-classifier`](https://github.com/ShahinHasanov90/hs-code-classifier)
   (2 ★, **MIT**, rama **`master`**) devuelve capítulo/partida/subpartida con probabilidad desde la
   descripción de la mercancía.
4. **Control de deriva de nomenclatura** — [`silvia-mov/nomenclaturas-y-correlaciones-del-mercosur`](https://github.com/silvia-mov/nomenclaturas-y-correlaciones-del-mercosur)
   (1 ★, **MIT**, vivo) para las **tablas de correlación entre versiones**.
5. **La capa que Globant añade:** un **expediente de dictamen** — descripción, ficha técnica, partida
   propuesta, alternativas descartadas **con su motivo**, versión de la nomenclatura, y **firma del
   responsable**. El agente **propone y argumenta; no decide**.

**Por qué así:** el cuello no es el modelo, es que **la ficha técnica del producto es privada** y la
asignación admite recurso. Un clasificador sin expediente no es utilizable en una inspección.

### 🆕 Receta `P173` — **Sonda de nombre y licencia: desacuerdo de dos canales + identidad de `HEAD`**

**Implementada y ejecutada** en `compose/code/p43-cosa-que-cruza-frontera/sonda_referente.py`
(**`--autotest`: 17 aserciones, 0 fallos**, con control negativo y **dos pruebas de regresión**).

```
1. git ls-remote --exit-code --symref <repo> HEAD   -> rc  + rama por defecto
2. gh api -X GET search/repositories -f q=repo:<repo> -> total_count (422 = no indexado)
3. SI rc=0 Y 422:  git ls-remote <nombre_candidato> HEAD
                   mismo sha  => MUDADO      (el indexado es el vigente)
                   sha != sha => VIVO_NO_INDEXADO
   rc=128 Y 422 => NO_EXISTE
4. git ls-tree HEAD --name-only | grep -i '^licen[cs]e\|^copying'   <- ENUMERAR, no adivinar
5. medir el CORTE del grant (sin título, sin copyright): MIT canónico = 1022 B
```

🔴 **Lo que esta receta corrige de la Receta 211 de `gaming` c57:** aquélla resolvía el desacuerdo
«clonando y leyendo el remote». **`git remote -v` sólo repite la URL tecleada y no puede detectar una
redirección jamás** — con ese falso canal este pase concluyó en falso que `Mickeyzer/tariffsense` no
estaba mudado. **Lo está:** `tariffsense` y `precedent` devuelven el mismo `HEAD`
`c6fb5d1edefda91278c7674402418779013fbd62`. **La pista la dio el CONTENIDO (README y badge de CI); la
prueba, la identidad de `HEAD`.** La prueba de regresión prohíbe volver atrás.

### 🆕 Receta `P174` — **Criba de parte denegada + marca de doble uso, en un binario offline y auditable**

1. [`moov-io/watchman`](https://github.com/moov-io/watchman) (539 ★, **Apache-2.0**, rama **`master`**)
   autoalojado: descarga OFAC / UE / Reino Unido / ONU y puntúa 0-1.
2. [`Sreenivas-Sadhu-Prabhakara/denied-party-sanctions-screener`](https://github.com/Sreenivas-Sadhu-Prabhakara/denied-party-sanctions-screener)
   (0 ★, **MIT 1.022 B**, un binario Go, **offline**, con **registro de auditoría encadenado por hash**)
   como segunda opinión y para la **marca SCOMET / doble uso de India**.
3. [`opensanctions/yente`](https://github.com/opensanctions/yente) (195 ★, **MIT**) si hace falta
   emparejamiento en bloque. 🔴 **El dato en bloque de OpenSanctions exige licencia comercial: el
   código es MIT, el corpus no.**
4. **Regla de composición:** los dos motores votan y **el desacuerdo se escala a humano**; no se
   promedia. Un falso negativo en criba de sanciones no es un error de precisión, es un incumplimiento.

### 🆕 Receta `P175` — **Capa MCP de arancel para un agente** (EMEA / TARIC)

[`hscode-info/hscode`](https://github.com/hscode-info/hscode) (**MIT 1.022 B**) es **la única pieza del
censo que ya expone servidor MCP**: clasifica en SA / NC / TARIC y devuelve derechos de importación.
Se monta como herramienta del agente de comercio exterior, **con dos cautelas declaradas**:
🔴 depende de **su propia API alojada** (`hscode.info`) ⇒ el dato **no viene de lista primaria** y hay
dependencia de un tercero; 🔴 **la UE publica el Anexo I de doble uso como texto, no como servicio** ⇒
esta receta cubre **arancel**, **no** control de doble uso. Para eso no hay pieza (ver `P177`).

### 🆕 Receta `P176` — **Vigilancia de vigencia de una clasificación ya emitida** (compone con el plano del p36)

El p36 midió el **deber de mantener vigente lo ya dictaminado**. Aplicado a este plano: una partida
asignada en 2024 puede **dejar de ser correcta** sin que nadie toque el expediente, porque la
nomenclatura se revisa.
1. [`silvia-mov/nomenclaturas-y-correlaciones-del-mercosur`](https://github.com/silvia-mov/nomenclaturas-y-correlaciones-del-mercosur)
   (**MIT**) como fuente de correlaciones entre versiones.
2. [`adminglobalcostdata/customs-hs-code-concordance`](https://github.com/adminglobalcostdata/customs-hs-code-concordance)
   (0 ★, 🔴 **`NOASSERTION`** — es un **informe de que la pregunta no tiene respuesta única**, no un
   hueco) para concordancia entre EE. UU., UE, Canadá y Australia. **Por la licencia: se lee, no se
   redistribuye.**
3. Disparador: cuando cambia la versión, **reabrir todo expediente cuya partida tenga correlación
   no-identidad** y volver a pasar por `P172` paso 5 (firma humana).

### 🆕 Receta `P177` — **Censo honesto de un término regulatorio: leer la CABEZA, no el `total_count`**

**Por qué es una receta y no una anécdota:** la KB de `legal` está hecha **enteramente** de términos
regulatorios, y este pase midió `dual-use` **9.153** con **0 de 3** on-plane.

```
1. total_count del término                      <- NO concluir nada todavía
2. sort=stars&order=desc&per_page=5             <- LEER la cabeza, una por una
3. clasificar cada una: on-plane / industria adyacente / colision de subcadena
4. si >= 4 de 5 son colision  => RUIDO DE INDICE: el termino no mide ocupacion
5. dentro de la KB: grep -w SIEMPRE sobre PALABRA, NUNCA sobre PREFIJO
   (ITAR: 0 con -w, 205 sin;  EAR: 0 con -w, 564 sin, y los 564 son `search`)
```

📌 **Y la regla de idioma que este pase aprendió por error propio: ejecutar el paso 2 TAMBIÉN en la
lengua del mercado.** El clúster LATAM de este plano (**7 repos, 59 ★**, el más rico de las cuatro
regiones) **no apareció en ninguna consulta en inglés**; salió con `NCM mercosur nomenclatura`,
`classificacao fiscal NCM brasil` y `SISCOMEX`. **Un censo sólo en inglés no mide el mundo, mide la
anglosfera.**

## 🆕 Pase 42 (2026-12-17) — recetas del plano del **DEBER DE LECTURA** (`P166`–`P171`)

> **Todas las piezas se verificaron el 2026-12-17**: presencia por `git ls-remote` (**rc=0 prueba
> existencia pública**), metadatos por `search/repositories`, **licencia leída por bytes** desde
> `raw.githubusercontent.com` **pidiendo antes el `default_branch`**.
> 🔴 **Dos piezas NO están en `main`** (`moov-io/watchman` → `master`, `jhpyle/docassemble` →
> `master`): clonar con la rama equivocada da 404.
> 🔴 **No se escribe «verificado» a secas: este entorno no tiene canal que discrimine un RENOMBRADO.**

### 🥇 `P166` — **Cribado de sanciones 100 % redistribuible** (el que se puede entregar a un cliente sin comprar dato)

**El problema que resuelve:** la cabeza del plano (`opensanctions`) es **MIT de código con datos
CC BY-NC 4.0**, y su definición de «comercial» **incluye cribar a tus propios clientes**. Esta receta
evita el corpus de pago **consumiendo las listas primarias de gobierno**.

```
[listas primarias de gobierno: OFAC SDN · BIS · UE consolidada · ONU · HMT/OFSI · SECO]
   │   (dato público, redistribuible)
   ▼
moov-io/watchman            (Apache-2.0, 539★, rama master)  → descarga + refresco + API de cribado
   │   git clone -b master https://github.com/moov-io/watchman
   ▼
AbgarSim/sieve-aml          (MIT, 23★, main)                 → AÑADE SECO · OFSI · UE consolidada
   │   (es la única pieza multi-jurisdiccional permisiva del plano; endurecedla, es de 1 mantenedor)
   ▼
Divine16/Sanctions-screening-benchmark (MIT, 33★, main)      → MIDE si vuestro cribado acierta
   │
   ▼
cyanheads/sanctions-screening-mcp-server (Apache-2.0, main)  → lo expone como herramienta MCP al agente
```

🔴 **Lo que esta pila NO os da, y hay que construir: cobertura de PEP.** Ése es justo el motivo por el
que se compra OpenSanctions. **Decidido ANTES de escribir el pipeline** (ver `P170`).

### 🥇 `P167` — **Titularidad real (UBO) de punta a punta, todo permisivo**

```
openownership/data-standard   (🔴 NOASSERTION, 87★)  → BODS, el ESQUEMA. Leed sus bytes antes de adoptar.
   ▼
Nolpak14/getregdata           (MIT 1.064 B, master)  → datos de registro mercantil (KYC/AML/UBO)
   ▼
StephenAbbott/opencheck       (MIT 1.262 B, main)    → comprobación de titularidad real (push 2026-12-17)
   ▼
openownership/visualisation-tool (Apache-2.0, 29★)   → red de control, para el informe al cliente
```

⚠️ **La trampa de licencia de esta receta está en la PRIMERA caja**, no en la última:
`data-standard` es **`NOASSERTION`** y `3042-R5` demostró en este mismo pase que **`NOASSERTION`
puede ser copyleft fuerte** (`courtlistener`: la API dice `NOASSERTION` y el fichero es **AGPL-3.0**
con 19 menciones a «Affero»). **Leed los bytes del esquema antes de construir encima.**

### 🥇🥇 `P168` — **El conector que no existe en ninguna región: LATAM y APAC** (receta de HUECO, no de pieza)

**Medido en este pase:** en 12 consultas (8 `search/repositories` + 4 `search/code`) **cero repos
anclados en UIF (MX), COAF (BR), METI/MOF (JP) o Corea.** Y **esta misma KB ya pedía UIF y COAF** en
`compose/patterns.md:3243` desde hace 29 pases.

```
moov-io/watchman (Apache-2.0)        ← la descarga, el refresco y el matching YA ESTÁN RESUELTOS
   +
[conector nuevo: UIF(MX) · COAF(BR)] ← esto es lo único que falta. Es trabajo de CONECTOR, no de producto.
   = el único cribado permisivo del mundo que cubre LATAM
```

🔴 **Y la anomalía se publica en vez de taparse (`3042-G2`): `3042-R1` predice que este tier debería
ser RICO** (el obligante publica la lista; el artefacto es un `csv`). **Está vacío.** O LATAM es la
excepción de la ley, **o el censo no se hizo en el idioma correcto** — que es exactamente lo que le
pasó a APAC en el pase 41, donde «vacía» resultó ser **«en coreano»**. 🟢 **Primer paso obligatorio
antes de vender esto: correr el censo en `제재`, `制裁リスト`, `反洗钱` y en español/portugués.**

### 🥇 `P169` — **Ensamblado documental con IA encima** (la celda de control, y la pila más madura del plano)

```
jhpyle/docassemble                      (MIT, 1.027★, rama master)  → plataforma de entrevista guiada
   │   git clone -b master https://github.com/jhpyle/docassemble
   ▼
SuffolkLITLab/docassemble-AssemblyLine  (MIT 1.110 B, 75★)          → marco de formularios judiciales
   ▼
SuffolkLITLab/docassemble-ALWeaver      (MIT, 30★)                  → convierte un formulario en entrevista
   ▼
Vaquill-AI/ms-word-addin                (Apache-2.0, 87★)           → la entrega donde el abogado trabaja: Word
   +
[LLM]                                   → redacta la cláusula; la PLANTILLA sigue mandando sobre la forma
```

📌 **Por qué esta receta importa más de lo que parece:** es la celda **deseo + escritura** del 2×2, y
suma **1.349 ★** **sin depender de corpus alguno**. **Es la prueba de que escribir NO es caro** —y por
tanto la refutación del mecanismo que yo mismo sellé en `42-P2`.

### 🥇🥇 `P170` — **La decisión de compra del corpus, como receta** (porque se toma ANTES del código)

| | **Vía A — redistribuible** | **Vía B — cobertura** |
|---|---|---|
| Pieza | `moov-io/watchman` (Apache-2.0) | `opensanctions/yente` (MIT) + corpus OpenSanctions |
| Dato | listas primarias de gobierno, **público** | **CC BY-NC 4.0** |
| Uso comercial | ✅ libre | 🔴 **de pago — y «comercial» incluye cribar a tus propios clientes** |
| Cobertura | **OFAC-céntrica** (OFAC ×23 · BIS ×4 · UE ×1 en su README) | **amplia, con PEP** |
| Entregable | **redistribuible al cliente** | requiere licencia y *token* |

🟢 **Vía intermedia medida: `AbgarSim/sieve-aml` (MIT, 23★) sobre listas primarias con SECO · OFSI ·
UE consolidada · ONU.** Pequeña: **punto de partida, no producto.**
📌 **La regla: esta tabla se resuelve ANTES de escribir una línea, porque la respuesta cambia la
arquitectura entera, no una dependencia.** El pase 13 lo dijo y 29 pases después sigue siendo cierto.

### 🔧 `P171` — **Receta de MÉTODO: el censo de dos vocabularios** (la que este pase pagó cara)

**El fallo, medido en este mismo pase:** con el vocabulario natural, la celda de control del 2×2 leía
**POBRE** (`contract generation` → cabeza `MystenLabs/sui`, **7.788 ★**, una blockchain; on-plane real
≈ 137 ★). **Mi sobre decía que eso invalidaba el pase entero.** Con el vocabulario de la industria
(`docassemble`, `document assembly`, `legal drafting`) la misma celda da **1.349 ★**.

```bash
# 1. vocabulario GENÉRICO (el que escribiría cualquiera)
gh api -X GET search/repositories -f q="contract generation" -f sort=stars
# 2. vocabulario DE LA INDUSTRIA (el que usa quien trabaja en ello)
gh api -X GET search/repositories -f q="docassemble" -f sort=stars
# 3. el canal que indexa la IMPLEMENTACIÓN, no el escaparate
gh api -X GET search/code -f q='"sdn.csv"'
# 4. y SIEMPRE: grepea tu propia KB antes de publicar el censo  (3041-R3)
grep -rn "OFAC\|screening\|titularidad real" . | wc -l
```

📌 **Tres reglas que salen de aquí, y valen para las doce industrias:**
1. **Un control positivo que cambia de signo con el vocabulario no es un control: es una medida más.**
   Se buscan **dos** vocabularios y **se publican los dos**.
2. **`search/repositories` indexa el ESCAPARATE; `search/code` indexa la IMPLEMENTACIÓN.** Un deber
   que se implementa como **paso de un flujo** (y el cribado lo es) es **invisible al primero por
   construcción**: este pase encontró así **6 repos**, con `marsilid/suveren` (102 ★) y
   `assafkip/investigators-copilot` (81 ★), **ninguno de los cuales dice el plano en su nombre**.
3. **El ordinal se saca con `awk` del MÁXIMO del fichero, nunca de la entrada de arriba** — en un
   fichero PREPEND la de arriba **no es la mayor**, y por eso `T183-legal` de esta KB nombra **seis
   tendencias distintas**.

---

## 🆕 Pase 41 (2026-12-15) — recetas del plano del **DEPÓSITO INTERNACIONAL DE PI** (`P161`–`P165`)

> **Todas las piezas nombradas abajo se verificaron el 2026-12-15**: presencia por `git ls-remote`
> (**rc=0 prueba existencia pública**), metadatos por el rodeo `search/repositories` con
> `repo:owner/name` (🔴 **`gh api repos/{o}/{n}` DENEGADO por alcance de sesión, 13/13**), licencia
> **leída por bytes** desde `raw.githubusercontent.com`. 🔴 **`curl -sI` no se usó como puerta.**
> ⚠️ **Lea `3041-R1` antes de presupuestar cualquiera de estas recetas: la mitad de ESCRITURA de
> este plano tiene 8 ★ en total. Aquí se construye; no se adopta.**

### `P161` 🥇 — Vigilancia de cartera internacional sobre la mitad que SÍ tiene sustrato

**Para qué:** avisar al cliente de publicaciones, plazos y familias de patentes de sus competidores.
**Por qué esta receta primero:** es la única del plano cuyo sustrato existe (557 ★).

1. **Transporte EMEA:** [`ip-tools/python-epo-ops-client`](https://github.com/ip-tools/python-epo-ops-client)
   (**Apache-2.0**, ★199, push 2026-12-14) contra **EPO OPS**.
2. **Transporte NA:** [`patent-dev/uspto-odp`](https://github.com/patent-dev/uspto-odp) (**MIT**, Go)
   o [`DunlapCoddingPC/pyUSPTO`](https://github.com/DunlapCoddingPC/pyUSPTO) (**MIT**, push de hoy)
   contra el **USPTO Open Data Portal**.
3. **Transporte APAC:** [`nuri428/langchain_kipris_tools`](https://github.com/nuri428/langchain_kipris_tools)
   (**Apache-2.0**, push 2026-12-01) contra **KIPRIS**. 🥇 **Es la única pieza regional APAC del plano:
   si el encargo es coreano, empieza aquí y no por un cliente genérico.**
4. **Normalización:** [`parkerhancock/patent_client`](https://github.com/parkerhancock/patent_client)
   da ORM sobre varias oficinas. ⚠️ **NOASSERTION: pedir aclaración de licencia antes de empotrarlo.**
5. **Cartera y plazos:** persistir en [`jjdejong/phpip`](https://github.com/jjdejong/phpip)
   (**GPL-3.0**). 🔴 **El copyleft obliga: habla a phpIP por su API/BD desde un servicio separado;
   no enlaces tu código con el suyo si el entregable ha de ser cerrado.**
6. **Capa de agente:** el *CLI agent-first* [`Awakeniing/epo-ops-cli`](https://github.com/Awakeniing/epo-ops-cli)
   (**Apache-2.0**) está pensado para que lo invoque un agente, lo cual ahorra escribir la herramienta.

**Licencias de la receta: Apache-2.0 + MIT en todo el camino de datos; GPL-3.0 aislado tras proceso.**

### `P162` 🥇🥇 — El conector que no existe: cartera → artefacto de depósito OMPI

**Para qué:** generar y validar el juego de documentos del depósito internacional desde el
expediente del despacho. **Es la nominación de producto del pase.**

1. **Origen:** `phpip` como fuente de solicitante, inventores, prioridades y plazos.
2. **Artefacto de secuencias:** partir de
   [`angela-125/ST26_sequence-xml-generator`](https://github.com/angela-125/ST26_sequence-xml-generator)
   (**MIT**) como **referencia de forma**, y de
   [`trappedInARibosome/wipo-st25-parse`](https://github.com/trappedInARibosome/wipo-st25-parse)
   (**MIT**, Biopython) para el formato anterior. 🔴 **ST.25 está RETIRADO desde el 2022-07-01: se
   lee para migrar desde él, nunca para emitir hacia él.**
3. **Validación bibliográfica:** [`Zuzz001zu/patent-xml-validator`](https://github.com/Zuzz001zu/patent-xml-validator)
   (**MIT**) valida XML PCT contra esquema. ⚠️ **★0 y creado-y-empujado el mismo día: léelo como
   ejemplo, no lo pongas en la ruta crítica sin reescribirlo.**
4. **Dibujos:** [`iygfa/PCT-Image-Converter`](https://github.com/iygfa/PCT-Image-Converter) resuelve
   el **TIFF CCITT Group 4** que el depósito exige. ⚠️ NOASSERTION.
5. **Marca:** [`hzcht/wipo_scr`](https://github.com/hzcht/wipo_scr) para leer **Madrid Monitor** y
   [`yuanchaokun/madrid-trademark-assistant`](https://github.com/yuanchaokun/madrid-trademark-assistant)
   como referencia de cómo se seleccionan los Estados designados.
6. 🔴 **LA DEPENDENCIA QUE ESTA KB NO PUEDE SATISFACER:** el **esquema oficial ST.26** y las
   **Instrucciones Administrativas del PCT** están en `www.wipo.int`, que esta sesión no alcanza
   (**403 `connect_rejected` por política de red, 3/3**). **Presupuesta la obtención del esquema como
   tarea, no como supuesto.**

**Veredicto de encargo:** *build*, no *buy* ni *compose*. **Ocho estrellas en toda la mitad de
escritura significa que no hay comunidad que mantenga lo que construyas: dimensiona el mantenimiento.**

### `P163` — Expediente electrónico coreano (전자소송), la pieza que el alfabeto escondía

1. [`jurisupport/ecourt-cli`](https://github.com/jurisupport/ecourt-cli) (**MIT**, ★3) descarga y
   sincroniza el expediente del **전자소송**.
2. [`lawpass27/onepagesite-pdf2text`](https://github.com/lawpass27/onepagesite-pdf2text) (★1)
   convierte el PDF coreano a texto por OCR.
3. Indexar con el sustrato RAG que esta KB ya cataloga y enlazar con
   [`nuri428/langchain_kipris_tools`](https://github.com/nuri428/langchain_kipris_tools) para la
   parte de PI.

🥇 **Por qué esta receta merece existir: el pase 40 declaró APAC vacía (2 repos, 0 ★) tras CINCO
censos en alfabeto latino. Seis búsquedas en coreano, chino, japonés y devanagari —con control
positivo verde en los cuatro scripts— la encontraron.** 📌 **Antes de decirle a un cliente de APAC
que no hay sustrato, censa en su escritura** (`3041-R4`).

### `P164` — Detector de granja de proveedor, versión «adorno de legitimidad»

**Para qué:** no meter un repo fabricado en el entregable de un cliente. **En un tier de 8 ★, una
sola fila falsa dobla el censo.**

1. **Señales débiles, NO decisivas** (los 23 repos sembrados y los legítimos las comparten):
   ★0 · MIT byte-perfecto · ≤ 25 KB · creado hace poco. 🔴 **`3040-R7`: un MIT byte-perfecto prueba
   que hay generador de plantilla, y tanto un proyecto serio como una granja usan uno.**
2. **Señal fuerte nº 1 — el ADORNO DE LEGITIMIDAD** (`3041-R5`): buscar `things-i-learned in:name`
   y mirar si el dueño del repo candidato aparece. **13 dueños, nombre idéntico, ★0, NOASSERTION,
   124–301 KB, creados en una ventana de 3 días.** La granja varía el nombre del producto; **no
   varía el diario que pone para parecer una persona.**
3. **Señal fuerte nº 2 — el proveedor común:** `gh api -X GET search/code -f q='api.infrai.cc'`
   (**9 hits**), con **`llms.txt`** como fichero portador. 🔴 **Resta los ficheros de esta propia KB
   del recuento: citar el identificador nos mete en el censo de la siembra.**
4. 🔴 **Control negativo OBLIGATORIO antes de creerse un tallo:** `build-log in:name` = **5.731**,
   contaminado por tutoriales de *«logic building»*. **El discriminador es `things-i-learned` en
   concreto, no «un diario» en abstracto.**
5. **Verificación de presencia:** `git ls-remote` (**rc=0 = existe públicamente**). 🔴 **rc=128 NO
   prueba inexistencia** y `curl -sI` da **403 para todo**: ninguna de las dos es una puerta.

### `P165` — La receta de proceso, y es la más barata del archivo: grepea tu propia KB

**Para qué:** no publicar un censo que omita lo que ya tienes escrito.

1. Antes de cerrar un censo de plano, ejecutar sobre la KB:
   `grep -ohE 'github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' *.md */*.md | sort -u`
   y cruzar el resultado **contra los términos del plano**, no sólo contra el censo de la API.
2. **Por qué:** `ustaxcourt/ef-cms` **no contiene ninguno de los tokens** que el pase 40 buscó
   (`e-filing`, `efiling`, `ecf`, `pje`, `xjustiz`) —su nombre tokeniza a `ef`/`cms` y su
   descripción escribe *«Electronic Filing / Case Management System»* con barra— **pero llevaba
   cuatro pases escrito en seis ficheros de esta KB, llamado «el buque insignia del plano».**
3. **Lo que costó la omisión:** la cabeza mundial del e-filing y la región que la tiene
   (LATAM → North America), y 21,9 puntos de la cuota publicada del clúster brasileño.
4. 📌 **Coste de la receta: un `grep`.** `3041-R3`.

## 🆕 Pase 40 (2026-12-15) — recetas del plano del **e-filing** (`P155`–`P160`)

> **Todas las piezas nombradas abajo se verificaron el 2026-12-15**: presencia por `git ls-remote`
> (**rc=0 prueba existencia pública**), metadatos por `search/repositories`, licencia **leída por
> bytes** con `compose/code/p40-efiling/licencia_por_bytes.py`. 🔴 **`curl -sI` no se usó como puerta:
> devuelve 403 para todo y no discrimina.**
>
> 🔴 **ADVERTENCIA QUE APLICA A TODAS LAS RECETAS DE ESTE FICHERO, Y ES NUEVA:** antes de incorporar
> cualquier repo `legal*` de ★0 y MIT encontrado por censo, **ejecuta
> `python3 -I compose/code/p40-efiling/detector_granja.py --perfil <json del dueño>`**. Hay **4 dueños
> con 230 repos sembrados entre los dos, 14 de ellos con nombre `legal*`**, que describen exactamente
> los deberes que esta KB censa. El detector da **GRANJA 4/4 y LIMPIO 3/3** sin falsos positivos.

### `P155` 🥇 — Presentar ante un tribunal de EE. UU. sin escribir un cliente ECF

**Problema de encargo:** un cliente quiere que su flujo genere y **presente** el escrito, no sólo que
lo redacte.

**Cableado, de abajo arriba:**
1. **Plataforma:** [jhpyle/docassemble](https://github.com/jhpyle/docassemble) (**★1.026, MIT**,
   `1.020 B / fe2a9817987f` — ⚠️ el fichero está en `LICENSE.txt`, **no** en `LICENSE`).
2. **Distribución curada de formularios judiciales:**
   [SuffolkLITLab/docassemble-AssemblyLine](https://github.com/SuffolkLITLab/docassemble-AssemblyLine)
   (**★75, MIT**, 2026-12-11) + [SuffolkLITLab/docassemble-ALToolbox](https://github.com/SuffolkLITLab/docassemble-ALToolbox) (★20, MIT).
3. **La pieza que de verdad presenta:**
   [SuffolkLITLab/EfileProxyServer](https://github.com/SuffolkLITLab/EfileProxyServer) (**★6, MIT**,
   2026-12-11) — actúa como **EFSP** y habla **ECF v4** con el tribunal.
4. **El pegamento entre 2 y 3:**
   [SuffolkLITLab/docassemble-EFSPIntegration](https://github.com/SuffolkLITLab/docassemble-EFSPIntegration)
   (**★3, MIT**, 2026-12-14).
5. **Pruebas de extremo a extremo:** [SuffolkLITLab/ALKiln](https://github.com/SuffolkLITLab/ALKiln)
   (★18, MIT, 2026-12-14) — docassemble + puppeteer.
6. **Capa IA:** [SuffolkLITLab/prompts](https://github.com/SuffolkLITLab/prompts) (★27, MIT) genera y
   ejecuta *prompts* de LLM desde plantillas, dentro del mismo ecosistema.

🔴 **Lo que esta receta NO te da, y es la mitad del presupuesto:** el `EfileProxyServer` habla **ECF**,
pero el tribunal real está detrás de **Tyler Odyssey**, **TrueFiling** o **One Legal**, y **cada uno es
una integración distinta**. Presupuesta **por jurisdicción**, no por cliente (`3040-R1`).

### `P156` — Envolver el portal del proveedor con un adaptador MCP en vez de reimplementarlo

**El patrón que este pase descubrió** (`3040-R3`): cuando hay interfaz ajena estable, la capa agéntica
que aparece **no es una aplicación, es un adaptador de protocolo**. Tres ejemplos nacidos esta semana,
los tres **MIT** y los tres con el mismo par de licencia por bytes:

- [RIAEvangelist/roshi-tyler-tech-mcp](https://github.com/RIAEvangelist/roshi-tyler-tech-mcp) (2026-12-13) — Tyler Odyssey File & Serve, multi-estado, **con monitor de rechazo del secretario judicial**.
- [RIAEvangelist/roshi-truefiling-mcp](https://github.com/RIAEvangelist/roshi-truefiling-mcp) (2026-12-13) — ImageSoft TrueFiling 3.0 (apelación y Supremo de California).
- [RIAEvangelist/roshi-one-legal-mcp](https://github.com/RIAEvangelist/roshi-one-legal-mcp) (**2026-12-15, hoy**) — One Legal: e-filing, e-service y monitor de rechazo.

**Cómo se usa en un encargo:** son **★0 y de un solo autor**, así que **no son dependencia, son
PLANTILLA DE REFERENCIA**: enseñan la forma del adaptador (herramientas MCP + monitor de rechazo) y se
reescriben dentro. 📌 **El monitor de rechazo es la parte que nadie anticipa y la que decide si el
flujo sirve: un escrito presentado no es un escrito aceptado.**

### `P157` 🥇 — Alemania: validar ANTES de enviar, que es donde está el valor

**Cableado:**
1. [digitalservicebund/a2j-xjustiz-bridge](https://github.com/digitalservicebund/a2j-xjustiz-bridge)
   (**MIT**, 2026-12-10) — **composición de mensajes XJustiz garantizados válidos contra el esquema**.
   Es del servicio digital del gobierno federal alemán.
2. [nbdy/pyxjustiz](https://github.com/nbdy/pyxjustiz) (**Unlicense**, dominio público, 2026-01-21) —
   modelos Python **generados desde los XSD oficiales**: *parsing* y serialización.
3. [it-at-m/eNoVa-Editor](https://github.com/it-at-m/eNoVa-Editor) (**★17, MIT**, **2026-12-15**) —
   editor de `XJustiz.enova.2900003`, del ayuntamiento de Múnich.
4. **Inspección y depuración:** [digidigital/openXJV](https://github.com/digidigital/openXJV)
   (★18, **GPL-3.0** 🔴) o [digidigital/XJustiz2PDF](https://github.com/digidigital/XJustiz2PDF) (GPL-3.0 🔴).

⚠️ **Decisión de licencia obligatoria en el paso 4:** openXJV y XJustiz2PDF son **GPL-3.0**. Para un
entregable propietario, **úsalos como herramienta de escritorio del equipo, no como librería
enlazada**, o quédate en los pasos 1–3, que son MIT + dominio público. 📌 **La frontera de licencia de
esta receta cae exactamente entre "componer/validar" (permisivo) y "visualizar" (copyleft).**

### `P158` 🥇🥇 — Brasil: la receta con mejor materia prima del plano entero

**Cableado, y es el único de los cuatro donde la capa agéntica YA existe madura:**
1. **Interfaz al sistema judicial:**
   [chapirousIA/pje-mcp-server](https://github.com/chapirousIA/pje-mcp-server) (**★51, MIT**) — la
   cabeza mundial del plano.
2. **Datos públicos del CNJ:** [rvsanches/skills-datajud-djen](https://github.com/rvsanches/skills-datajud-djen)
   (**★39, MIT**, 2026-07-12) — *Agent Skills* con conocimiento de producción sobre **DataJud** y **DJEN**.
3. **Descarga de autos por el estándar de interoperabilidad:**
   [fbmoulin/pje-download](https://github.com/fbmoulin/pje-download) (**MNI SOAP**, 2026-11-30)
   ⚠️ **NOASSERTION**.
4. **Autenticación:** [MrSchrodingers/pje_headless](https://github.com/MrSchrodingers/pje_headless)
   (2026-06-19) ⚠️ **NOASSERTION** — *headless*, compatible con PJe Office.
5. **Cálculo laboral:** [bragabarreto/pjecalc-agente](https://github.com/bragabarreto/pjecalc-agente)
   (**★10, MIT**, 2026-12-11) o [lucianumm/PJeCalcMCP](https://github.com/lucianumm/PJeCalcMCP) (★18, ⚠️ NOASSERTION).

🔴 **El riesgo concreto, y se mitiga en el diseño, no en el contrato:** los pasos **3, 4 y 5-bis** son
`NOASSERTION`. **Aísla cada uno detrás de una interfaz propia desde el primer día**, para que
sustituirlos no sea una refactorización. **Evita `marcosmarf27/pje-cli` (AGPL-3.0) en cualquier
entregable propietario.**

### `P159` — El control: NO construyas producto sobre el deber de informar al cliente

**Medido este pase: el tier está vacío** (≈1 repo on-plane frente a 28 del e-filing, **28 : 1**, mismo
día, misma industria, mismo instrumento). Lo poco que existe —
[LiquidIvy/Matter-Boundary](https://github.com/LiquidIvy/Matter-Boundary) (★0) y
[protomated/claude-solo-attorney-starter-kit](https://github.com/protomated/claude-solo-attorney-starter-kit)
(★1, **MIT**, 2026-10-06, seis *skills* para un abogado en solitario) — **no es sustrato: es
precedente**. 📌 **Receta real: aquí no se compone, se CONSTRUYE, y por eso es presupuesto de obra y no
de integración.** Es la misma lección que `gaming` c54 dejó para los deberes sin tier.

### `P160` 🔧 — La receta de higiene que precede a las cinco anteriores

```bash
# 1. ¿existe? (rc=0 prueba presencia publica; rc!=0 NO prueba un 404)
git ls-remote -h https://github.com/<owner>/<repo> >/dev/null 2>&1; echo $?
# 2. ¿que licencia, de verdad, por bytes? (no te fies del badge ni del README)
curl -s https://raw.githubusercontent.com/<owner>/<repo>/HEAD/LICENSE -o L || \
curl -s https://raw.githubusercontent.com/<owner>/<repo>/HEAD/LICENSE.txt -o L
python3 -I compose/code/p40-efiling/licencia_por_bytes.py L
# 3. ¿el dueno es una granja de proveedor?
gh api -X GET search/repositories -f q="user:<owner>" -f per_page=100 > o.json
python3 -I compose/code/p40-efiling/detector_granja.py --perfil o.json
```

**Los tres pasos cazaron algo real este pase:** el paso 2 encontró que `docassemble` tiene el fichero en
`LICENSE.txt` y **404 en `LICENSE`** (un pipeline que sólo pruebe `LICENSE` lo marcaría sin licencia,
y tiene MIT); el paso 3 dio **GRANJA en 4 dueños con 230 repos**. **El paso 1 es el único que no
cazó nada, y por eso es el que hay que recordar que NO prueba la ausencia.**

## 🆕 Pase 39 (2026-12-13) — recetas del plano de la **PORTABILIDAD DE DATOS** (`P148`–`P154`)

> ⚠️ **CORRECCIÓN DE SLUGS QUE AFECTA A RECETAS DE TODOS LOS PASES ANTERIORES.** La auditoría de
> este pase cruzó **los 849 handles `github.com`** de esta KB contra el índice y reclasificó por
> identidad de `sha`: **diez son redirecciones y uno no existe.** Las recetas históricas **no se
> reescriben** (serie append-only), pero **estas sustituciones son autoritativas**:
> `microsoft/presidio` → **`data-privacy-stack/presidio`** · `JSv4/OpenContracts` →
> **`Open-Source-Legal/OpenContracts`** · `pytorch/captum` → **`meta-pytorch/captum`** ·
> `pytorch/opacus` → **`meta-pytorch/opacus`** · `Giskard-AI/giskard` →
> **`Giskard-AI/giskard-oss`** · `pruhnav/sponsorscan` → **`sponsorscan/sponsorscan`** ·
> `stanford-policylab/blind-charging` → **`comppolicylab/blind-charging`** ·
> `Marcoco27/sentinelle-creances-mcp` → **`Amacunia/sentinelle-creances-mcp`** ·
> `obsidianforensics/hindsight` → **`RyanDFIR/hindsight`** · `WithSecureLabs/chainsaw` →
> **`WithSecureOpenSource/chainsaw`**. 🔴 **Y `aidanmcjones/h1b-filed-wages-dataset` NO EXISTE: la
> receta que lo nombre está rota y hay que sustituir el dato, no el nombre.**

### 🧩 P148 — **El arnés de conformidad del export, porque en este plano NO se vende plataforma** (Global)

**El problema que resuelve.** `3039-R1` dice que un deber que se descarga con un fichero se
implementa como *feature* dentro de cada aplicación, no se compra. **Medido: 9 artefactos de un solo
autor, ★0–4, y ninguna plataforma.** ⇒ **El cliente no necesita que le vendas un exportador: ya
tiene uno a medio hacer. Necesita que alguien certifique que el que tiene cumple.**

**Montaje.**
1. **Inventario de sujetos y categorías.** Punto de partida:
   [UChicagoSUPERgroup/dsar-export-schemas](https://github.com/UChicagoSUPERgroup/dsar-export-schemas)
   (**BSD-3-Clause**, 1.506 B) como esquema de la FORMA esperada.
2. **Gate de datos de terceros.** [data-privacy-stack/presidio](https://github.com/data-privacy-stack/presidio)
   (**MIT**, ★12.292) sobre cada campo libre del export. **Es el art. 20(4): el export no puede
   filtrar datos de otros.** Sin este paso el entregable es un incidente.
3. **Ensamblado.** [MrLouisWright/dsar-warden](https://github.com/MrLouisWright/dsar-warden)
   (**MIT**, `559/06902386a1d4`) o [Trysac/u286-dsar-export](https://github.com/Trysac/u286-dsar-export)
   (**MIT**) como patrón de ensamblado desde CSV/JSON/JSONL y fuentes enchufables.
4. **Reloj.** El de `P149`. **No es opcional: es el único eslabón que ninguna de las 12 piezas trae.**
5. **Acta.** Qué categorías salieron, qué se redactó, bajo qué regla y con qué `checksum`.

**Entregable:** *informe de conformidad del export* con el acta por sujeto. **Lo que se factura es
el acta, no el exportador.**

### 🧩 P149 — **El reloj del art. 12, con el eje que SE PARA** (EMEA)

**El problema que resuelve.** **Ninguna de las 12 piezas censadas modela el plazo** (`3039-G4`), y
el plazo tiene **dos** mecanismos que casi todo el mundo trata como uno.

```python
Clock(numero=1, unidad="mes", direccion="desde",
      hecho_generador="recepcion de la solicitud", sujeto="responsable",
      suspendible=None)            # art. 20 simple  -> EXACTO 1 mes
#   suspendible="PRORROGABLE"      # art. 12(3)      -> RANGO 1..3 meses
#   suspendible="NO_ARRANCA"       # art. 12(6)      -> SE NIEGA a dar fecha
```

🔴 **El eje tiene TRES valores, no dos**, porque *prorrogar* y *no arrancar* son operaciones
distintas sobre el mismo campo. **Probado por mutación en
`compose/code/p39-portabilidad/portabilidad.py`: con la tupla de cinco campos, el art. 12(3) y el
art. 12(6) son el MISMO objeto.**

**Regla de uso, y es la que evita el incidente:** si el responsable tiene dudas razonables sobre la
identidad del solicitante, **el contador no se para: no ha empezado**. Un panel que muestre «quedan
12 días» cuando la identidad no está verificada **está mintiendo**, y la mentira es del diseño, no
del operador.

### 🧩 P150 — **El conmutador de jurisdicción de la portabilidad, porque el mismo export NO vale en cuatro sitios** (Global)

| Región | Instrumento | Lo que cambia en el artefacto |
|---|---|---|
| **EMEA** | RGPD art. 20 + **Data Act** cap. VI + **DMA** art. 6(9) | **Es la única región con datos NO personales** y con **lista contractual exhaustiva** de categorías portables |
| **North America** | 20+ leyes estatales, **sin derecho federal** | **Carve-out de SECRETO COMERCIAL** (Colorado: «as much portable data as possible without disclosing trade secrets») y varios estados **limitan la portabilidad al tratamiento AUTOMATIZADO** |
| **APAC** | **PIPA art. 35-2** (Corea), **PIPL art. 45** (China), DPDP (India) | **Corea exige intermediario autorizado y PROHÍBE que almacene**; China exige condiciones prescritas |
| **LATAM** | **LGPD art. 18(V)** | 🔴 **el art. 40 —interoperabilidad— quedó FUERA del borrador de la ANPD** ⇒ el export al titular sí, la transmisión entre responsables **no está reglamentada** |

📌 **La primera medición del encargo es EL PAÍS, igual que en `P141`.** 🎯 **Y el artefacto que se
vende es el conmutador, no el export.**

### 🧩 P151 — **Gate de slug vivo, que va ANTES de citar cualquier repo** (Global)

**El problema que resuelve.** Las dos puertas de esta casa —`git ls-remote` y `raw`— **siguen las
redirecciones en silencio**, así que **95 citas de esta KB apuntaban a nombres muertos pasando todas
las verificaciones.**

```
1. índice sobre el nombre citado     -> ausente = SOSPECHA (precisión medida 11/13 = 85 %)
2. ls-remote                         -> sha COMPLETO de 40 caracteres
3. búsqueda por nombre -> candidatos -> ls-remote sobre cada uno
4. sha IDÉNTICO y HANDLE DISTINTO (normalizando la caja) => REDIRECCIÓN
5. control: un repo ajeno NO debe coincidir
```

⚠️ **Dos trampas, las dos medidas en este pase:** (a) la condición es **handle** distinto, **no
dueño** distinto —`Giskard-AI/giskard` → `Giskard-AI/giskard-oss` conserva el dueño—; (b) los
handles son **insensibles a la caja**, así que `microsoft/Presidio` ≡ `microsoft/presidio` **sin que
haya redirección**. 🔴 **Y no se puede refutar este gate con `ls-remote`: es el canal que no puede
ver el fenómeno** (`3039-R2`).

### 🧩 P152 — **Vigilancia del Data Act con la fecha de corte puesta** (EMEA)

**Por qué ahora.** Los cargos de conmutación están **limitados al coste directo hasta 2027-01-12** y
**prohibidos** después. **Quedan 13 meses** y **cero piezas abiertas** (`3039-G3`).

**Entregable, y es contractual antes que técnico:** la **lista exhaustiva de categorías de datos y
activos digitales portables** que el Data Act obliga a incluir en el contrato, más el inventario
técnico que la respalda. ⚠️ **Y el aviso que hay que dar antes de firmar: el derecho de conmutación
alcanza a contratos firmados ANTES de septiembre de 2025**, con preaviso máximo de dos meses, **sea
cual fuere el plazo mínimo pactado**. Un cliente con cartera de contratos antiguos **ya está
obligado y probablemente no lo sabe**.

### 🧩 P153 — **El expediente coreano, con la prohibición de almacenar cableada** (APAC)

**Por qué es distinto de todo lo demás del plano.** Corea no pide un botón de descarga: pide
**enchufarse a un intermediario autorizado** (*data management agency*) sobre la plataforma pública
**`OnMyData`**. Y la reforma impone **dos** reglas de arquitectura: el obligado **no puede rechazar
sin causa justificada** una solicitud hecha por agente, y **el agente debe entregar el dato al
titular SIN ALMACENARLO**.

⇒ 🔴 **Eso descarta el patrón que cualquier equipo construiría por defecto: el intermediario que
cachea.** **Diseña el agente como paso-a-través con retención cero y pruébalo**: el test es que tras
la entrega no quede copia, y es un test que se escribe una vez y vale como evidencia.
⚠️ **Fechas con discrepancia abierta** (`3039-G5`): decreto promulgado **2026-02-19**, efectos «en
principio» **2026-08-20**, frente a expansión a todos los sectores privados **2027-02-20**. **No
lleves ninguna de las dos a una propuesta sin verificarla contra el decreto.**

### 🧩 P154 — **Censa el ARTEFACTO, no el DERECHO** (Global)

**El problema que resuelve.** `portability` devuelve **61.164 repos** y **4 de los 5 primeros son
portabilidad de CÓDIGO**. `data portability GDPR` devuelve **16**, y eso mide la escasez del
TÉRMINO, no la del deber.

**Regla.** Cuando el nombre del derecho es un adjetivo técnico común, **censa el artefacto que el
deber produce**: `dsar`, `export`, `takeout`, `subject rights`, `download my data`. **Fue así como
aparecieron 9 de los 12 repos del plano, y ninguno contenía la palabra «portability».**
🔵 **Control obligatorio:** un término inventado del mismo dominio **debe dar 0**. En este pase dio 0.

## 🆕 Pase 38 (2026-12-12) — recetas del plano del **DERECHO A LA REVISIÓN HUMANA** (`P141`–`P147`)

> ⚠️ **Numeración medida, no recordada.** Máximo real de esta página: **`P140`**
> (`grep -oE '\bP[0-9]+\b' compose/patterns.md | grep -oE '[0-9]+' | sort -n | tail -1`, más los
> encabezados `### 🧩 P…`). Este pase usa **`P141`–`P147`**. **No se renumera nada anterior.**
>
> 🔴 **LEER ANTES DE VENDER CUALQUIERA DE ESTAS SIETE.** El hallazgo `3038-R1` de este pase dice que
> **el tier del deber está vacío porque el entregable NO ES SOFTWARE**: es una organización con
> personas revisoras y un expediente trazable. **Ninguna de estas recetas vende «cumplimiento del
> art. 22 en una caja». Todas instrumentan el expediente de una decisión que toma una persona.**
> Quien prometa automatizar la revisión humana está vendiendo lo que el propio deber prohíbe.

### 🧩 P141 — **El conmutador de jurisdicción LATAM, porque Brasil y Chile discrepan en una palabra** (LATAM)

**El problema que resuelve.** El mismo despliegue es **conforme en Brasil** (la revisión la puede
hacer otra máquina: «por pessoa natural» fue vetado y el veto se mantuvo el **2019-10-02**) e
**inconforme en Chile** (art. 8 bis exige intervención humana y **revisión efectiva**, y la doctrina
local **excluye el re-cómputo**).

**Montaje.**
1. **Tabla de régimen por país como DATO, no como código.** Un `jurisdiction.yaml` con, por país:
   `requires_human: bool` · `recompute_counts_as_review: bool` · `deadline` (número, unidad,
   **naturaleza** `deadline`/`window`) · `base_legal`.
2. **Compuerta de entrada**: el país del **titular** (no el del servidor) decide la ruta.
   `BR → ruta_automatizable` · `CL → ruta_humana_obligatoria` · `PE → supervisión_alto_riesgo`.
3. **Expediente común** con el modelo coreano de `P144` (tiene estado final), para no mantener dos.
4. **Puerta de prueba**: un caso chileno que salga por `ruta_automatizable` debe **fallar el build**.

**Piezas verificadas.** [`mewerton/Rag_Juridico`](https://github.com/mewerton/Rag_Juridico) (MIT,
1.070 B, grant `559/06902386a1d4`) para la capa documental brasileña;
`compose/code/p38-revision-humana/duty.py` para `Deadline.comparable()`.
🔴 **Lo que NO existe: ningún repo medido implementa el art. 20 ni el art. 8 bis. Esto se construye.**

### 🧩 P142 — **El gate de licencia v4: la insignia no predice NADA y hay que leer el fichero** (Global)

**El problema que resuelve.** En este plano, la librería más obvia (`SeldonIO/alibi`, 2.651★) está
etiquetada **`NOASSERTION`** por GitHub y es en realidad **Business Source License**, que **prohíbe
incorporarla a productos vendidos a terceros** — exactamente el negocio de Globant.

**Montaje.**
1. **Barre 12 nombres en AMBAS cajas y AMBAS grafías**: `LICENSE|license|LICENCE|licence|COPYING|copying`
   × `{"", .md, .txt}`. *(El pase 37 de `gaming` concluyó «no tiene licencia» sobre un repo que la
   tenía en minúsculas.)*
2. **Clasifica por TEXTO NORMALIZADO E INSENSIBLE A LA CAJA.** `family()` en el arnés; mi primera
   versión, sensible a la caja, clasificó mal un AGPL con preámbulo.
3. **Detecta BSL explícitamente**: si aparecen `Licensor:` **y** `Additional Use Grant`, **NO es
   abierta**, por más que la insignia diga otra cosa.
4. **`vendorable(fam)`** devuelve `True` sólo para `MIT`/`Apache-2.0`/`BSD`. **Falla el build** si una
   dependencia de producto no lo es.
5. **Compara contra el invariante por su REGLA, no por su cifra** (ver `P143`).

**Sustituciones permisivas medidas para no usar `alibi`:** `shap` (MIT), `interpretml/interpret`
(MIT), `interpretml/DiCE` (MIT), `Trusted-AI/AIX360` (Apache-2.0), `marcotcr/lime` y
`pytorch/captum` (BSD).

### 🧩 P143 — **Metrología de licencias v4: di SIEMPRE bajo qué identidad del texto mides** (Global)

**El problema que resuelve.** Esta KB heredaba dos constantes **correctas** y **no reproducibles**,
porque la regla que las calcula nunca viajó. Reconstruirlas costó cinco hipótesis; y al
reconstruirlas apareció la trampa: **una licencia tiene DOS identidades y cada constante sólo es
estable bajo UNA.**

| Identidad | Regla | Constante medida | Se rompe por |
|---|---|---|---|
| **PALABRAS** (normalizada) | `Permission is hereby granted` → **EOF**, espacios colapsados | **`1.020 B / fe2a9817987f`** (8/10) | 🔴 **un punto final ausente** (`fairlearn`, `DiCE` → 1.019 B) |
| **BYTES** (cruda) | `TERMS AND CONDITIONS FOR USE` → antes de `END OF TERMS`, **sin normalizar ni recortar** | **`9.984 B / 2fe6060f4405`** (4/4) | 🔴 **un re-plegado de líneas** (`opacus` → 9.054 B, **sin alterar nada**) |
| **PALABRAS, robusta** ✅ | sólo el **GRANT**: `Permission…` → antes de `THE SOFTWARE IS PROVIDED` | **`559 B / 06902386a1d4`** (**10/10**) | — corta antes del punto final |
| **PALABRAS, robusta** ✅ | `TERMS…` → antes de `END OF TERMS`, **normalizado** | **`9.028 B / efc42672d5e2`** (**5/5**) | — inmune al replegado |

**Montaje.**
```python
def norm_ws(b):          return re.sub(rb"\s+", b" ", b).strip()
def mit_grant(b):        # ROBUSTA: corta antes de la cláusula de garantía
    t = norm_ws(b); i, j = t.find(b"Permission is hereby granted"), t.find(b"THE SOFTWARE IS PROVIDED")
    return t[i:j].strip() if i >= 0 and j > i else None
def apache_terms(b):     # ROBUSTA: normalizada, inmune al ancho de línea
    t = norm_ws(b); i, j = t.find(b"TERMS AND CONDITIONS FOR USE"), t.find(b"END OF TERMS AND CONDITIONS")
    return t[i:j].strip() if i >= 0 and j > i else None
def apache_raw_terms(b): # HEREDADA: cruda, sin strip -> reproduce 9.984 B
    i, j = b.find(b"TERMS AND CONDITIONS FOR USE"), b.find(b"END OF TERMS AND CONDITIONS")
    return b[i:j] if i >= 0 and j > i else b""
```

**Reglas de uso.**
1. **Publica la FUNCIÓN junto a la cifra.** Una cifra sin su regla no se puede confirmar ni refutar,
   sólo repetir — y el siguiente pase la declarará rota.
2. **Di bajo qué identidad mides.** «9.984 B» y «9.028 B» son **el mismo texto** bajo dos reglas.
3. 🔴 **Antes de acusar a un repo, mide bajo la regla normalizada.** Un desvío bajo regla cruda puede
   ser puro formato: `opacus` desvía −930 B y está intacto.
4. **Una alteración real se mide igual bajo las dos**: `legal-skills-open` da **−43 B** tanto en
   9.984→9.941 como en 9.028→8.985. **Eso es un hecho; un desvío en una sola regla es una sospecha.**

### 🧩 P144 — **El expediente de revisión con el verbo coreano, porque es el único que CIERRA** (APAC)

**El problema que resuelve.** El RGPD obliga a *intervención, punto de vista e impugnación* y **no
define estado final**: un expediente europeo no se puede cerrar con certeza. La **PIPA art. 37-2**
(vigente **2024-03-15**) obliga a **dejar de aplicar la decisión o RE-TRAMITAR el asunto** ⇒ hay
estado final.

**Montaje — máquina de estados mínima.**
`recibida` → `admitida` (o `rechazada_con_motivo`) → `asignada_a_revisor_humano` →
`alegaciones_del_titular_registradas` → **`decision_reemitida`** | `decision_confirmada` →
`notificada` (con reloj del art. 12(3): **un mes**, naturaleza `deadline`).

**Invariantes que el expediente debe poder probar.**
- El revisor es **una persona identificada** (requisito CL/KR; **no** BR).
- La decisión re-emitida **no es un re-cómputo del mismo modelo** (requisito chileno explícito).
- Los **criterios se divulgaron EX ANTE** (requisito coreano, único de las cuatro regiones).
- El reloj no se compara con un `window`: `Deadline.comparable()` **lanza** si se mezcla.

**Pieza de datos verificada para APAC:**
[`lawchat-oss/mcp-taiwan-legal-db`](https://github.com/lawchat-oss/mcp-taiwan-legal-db) (MIT, 238★)
y [`DevnorsAI/devnors-data-mcp`](https://github.com/DevnorsAI/devnors-data-mcp) (MIT, 922★).
⚠️ **Son acceso a datos: el expediente lo construyes tú. Ahí está el valor.**

### 🧩 P145 — **El programa con fecha de corte 2027-01-01 para North America** (North America)

**El problema que resuelve.** Hoy, en casi toda la región, **a una persona no se le debe revisión
humana**. El **2027-01-01** entran **a la vez** los deberes de **Colorado SB 26-189** y las
**decisiones significativas** del reglamento **ADMT** de California (aviso previo, **opt-out o
apelación humana**, acceso). ⇒ **El encargo es un calendario, no un dictamen.**

**Montaje.**
1. **Inventario de decisiones significativas** (contratación, crédito, vivienda y análogas) con
   responsable y volumen. Es lo que fija el alcance, no la tecnología.
2. **Para cada una, decidir hoy**: ¿se ofrece **opt-out** o se monta **apelación humana**? California
   admite ambas; **la apelación humana requiere personas y turnos**, el opt-out requiere una ruta
   alternativa que funcione.
3. **NYC LL 144 aparte**: auditoría de sesgo independiente + resumen público + aviso 10 días hábiles.
   **No pide revisión humana: no mezclar los dos entregables.**
4. **Reloj de atestaciones** de riesgo: **2028-04-01**.
5. 🔴 **Comprobar la vigencia de cada norma citada antes de reutilizar material**: la Colorado AI Act
   original **fue derogada y sustituida**.

⚠️ **Sin verificar y no propagado:** una fuente secundaria afirma que la ejecución en Colorado está
**suspendida por resolución judicial** (`3038-G4`). **Si fuera cierto, mueve la fecha; por eso se
declara en vez de usarse.**

### 🧩 P146 — **La tijera como argumento de venta: componer lo genérico permisivo bajo un expediente propio** (EMEA)

**El problema que resuelve.** El cliente europeo pide «cumplimiento del art. 22» y el mercado no
tiene producto (**2 repos, 1★**). Pero el sustrato **genérico** es enorme y **permisivo**:
**50.956** repos en `explainable AI`, con cabezas medidas y embarcables.

**Montaje — qué pieza cubre qué obligación.**

| Obligación (EMEA) | Pieza verificada | Licencia por bytes |
|---|---|---|
| Explicar la **lógica aplicada** (art. 15(1)(h)) | [`shap/shap`](https://github.com/shap/shap) (25.924★) · [`interpretml/interpret`](https://github.com/interpretml/interpret) (7.006★) | **MIT** (grant `559/06902386a1d4`) |
| Explicar **qué habría cambiado el resultado** (base de la impugnación del art. 22(3)) | [`interpretml/DiCE`](https://github.com/interpretml/DiCE) (1.535★, contrafactuales) | **MIT** |
| Soportar la alegación de **trato desigual** | [`fairlearn/fairlearn`](https://github.com/fairlearn/fairlearn) (2.318★) | **MIT** |
| Explicación local auditable | [`marcotcr/lime`](https://github.com/marcotcr/lime) (12.178★) · [`pytorch/captum`](https://github.com/pytorch/captum) | **BSD** |
| Catálogo de métodos + documentación | [`Trusted-AI/AIX360`](https://github.com/Trusted-AI/AIX360) (1.812★) | **Apache-2.0** (terms `9028/efc42672d5e2`) |
| **El deber en sí** (expediente, revisor, plazo) | 🔴 **NO EXISTE — se construye** (`P144`) | — |

🥇 **El argumento: el 90 % del coste técnico ya está resuelto y es permisivo; el 10 % que falta es el
expediente, y es justo el que no se puede comprar.** ⚠️ **NO usar `alibi`** (BSL, ver `P142`).
🔵 **Y el contrafactual de `DiCE` es la pieza que más se subestima: la impugnación del art. 22(3) es
inútil si el titular no sabe QUÉ alegar.**

### 🧩 P147 — **El gate de SUJETO OBLIGADO, que va antes que todo lo demás** (Global)

**El problema que resuelve.** Tres pases de esta flota han medido que **quién es el cliente cambia o
apaga el deber**, y venderle un deber que no tiene se descubre en su primera revisión jurídica.

**Montaje — tres preguntas, en este orden, antes de mirar el contenido del deber.**
1. **¿Qué TAMAÑO tiene el cliente?** → DSA art. 19 **apaga** el deber de recurso para micro y
   pequeñas (`gaming`); el RGPD **art. 22 no exime a nadie**, y la exención de <250 del **art. 30(5)
   sólo cubre el registro de actividades**. 🔴 **No confundir los dos artículos: es el error más
   caro del plano.**
2. **¿Es el cliente una ADMINISTRACIÓN PÚBLICA?** → en Corea la **PIPA excluye** las disposiciones
   totalmente automatizadas de autoridades públicas (art. 20 de la Ley Marco). **El Estado se exime
   a sí mismo.**
3. **¿A QUIÉN se debe el deber: a un regulador o a una persona?** → **al regulador** ⇒ presentación
   con formato ⇒ **automatizable, hay producto**. **A una persona** ⇒ revisión no arbitraria ⇒
   **organización, no licencia** (`3038-R1`, 3 de 3 casos de flota).

📌 **Esta receta es la generalización de las tres anteriores y la que más dinero ahorra: se ejecuta
en una reunión, antes de escribir una línea.**

## 🆕 Pase 37 (2026-12-12) — recetas del plano del **SUJETO AUTORIZADO** (`P134`–`P140`)

> ⚠️ **Numeración medida, no recordada.** Máximo real de esta página: **`P133`**
> (`grep -oE 'Receta P?[0-9]+' compose/patterns.md | grep -oE '[0-9]+' | sort -n | tail -1`, más la
> comprobación de los encabezados `### 🧩 P…`). Este pase usa **`P134`–`P140`**. **No se renumera
> nada: reescribir es borrar.**
>
> **Todas las piezas con licencia verificada byte a byte en `HEAD` el 2026-12-12**, nunca por insignia.

### 🧩 P134 — **El `gate` de SUJETO, que va ANTES del `gate` de jurisdicción** (Global)

**Por qué.** El Anexo III del Reglamento (UE) 2024/1689 dispara el alto riesgo por **quién usa** el
sistema («*by a judicial authority or on their behalf*»), no por lo que hace. **El mismo binario cae
en dos regímenes.** El `P125` del pase 34 puso la clase jurídica antes de la jurisdicción; **esta
receta pone el SUJETO antes de las dos.**

**El cableado.**
1. Parámetro obligatorio de despliegue `subject_class` ∈ {`judicial-authority`, `on-behalf-of-court`,
   `law-firm`, `in-house`, `self-represented`, `general-public`}. **Sin valor por omisión** — el pase
   37 de `energy` ya demostró que el valor por omisión es el canal más peligroso.
2. Tabla de régimen derivada de `SafeLegalAI/eu-ai-act-structured` (Apache-2.0 en el código,
   **CC BY 4.0 en la codificación**): filtra `obligations` por
   `legal_practice_relevance == 'high'` → **198 filas**; cruza con `applies_from`.
3. Si `subject_class` ∈ {`judicial-authority`, `on-behalf-of-court`} ⇒ ruta de **alto riesgo**: abre
   el andamio del Anexo IV con `plusultra-tools/ai-act-conformity-pack` (**MIT**).
4. Si `subject_class` == `self-represented` ⇒ ruta **UPL** de `P136`, **no** ruta de alto riesgo.

🔴 **Lo que NO hay que hacer:** vender expediente de alto riesgo a un despacho privado. **La norma no
se lo exige** y es la forma más rápida de perder credibilidad técnica en la primera reunión.

### 🧩 P135 — **La cláusula de FINALIDAD PREVISTA como artefacto de primera clase** (EMEA)

**Por qué.** El **art. 25** dice que un *deployer*, distribuidor, importador o tercero **pasa a ser
proveedor** si cambia la finalidad prevista. ⇒ **Personalizar es fabricar**, y el Capítulo III
Sección 2 completo (arts. 9, 10, 11, 16, 17, 43, 47, 49) cae sobre quien lo hizo.

**El cableado.**
1. Un fichero versionado `intended_purpose.yaml` en el repo del cliente: finalidad declarada,
   `subject_class` de `P134`, y **lista blanca de modificaciones que NO la cambian**.
2. Una prueba en CI que falle si una modificación toca la lista negra (añadir un destinatario
   judicial, cambiar el verbo de «resumir» a «recomendar resolución», conectar una fuente nueva).
3. En el contrato, un anexo que diga **quién asume la condición de proveedor si la finalidad cambia**.
   📌 **Esto es lo que se factura: no el dictamen, el anexo.**
4. Reloj: el alto riesgo del Anexo III aplica **2027-12-02** (diferido por el Reglamento (UE)
   2026/1744); **el art. 43 y el art. 74 ya aplican desde 2026-08-02**.

⚠️ **Y el aviso que casi nadie da:** esto alcanza al proveedor **brasileño o mexicano** que venda a un
cliente europeo. **La extraterritorialidad del art. 25 no la avisa ningún regulador local.**

### 🧩 P136 — **El asistente *pro se* que no comete UPL, por estado** (North America)

**Por qué.** El UPL es **derecho estatal** y las respuestas son incompatibles: **Arizona** permite
**propiedad no letrada** (`ACJA` 7-209, > 150 ABS desde 2021), **Colorado** tiene **política de no
persecución**, **Utah** tiene *sandbox*, **Alaska** es señalada como excepción. Y el sustrato abierto
de este plano sirve **justo al usuario sin abogado**.

**El cableado.**
1. Base: `joewpb/legal-clear` (**MIT**, invariante medido, crudo 1.075 B) para buscar y autorrellenar
   formularios; `crichalchemist/DigniFi` (**AGPL-3.0** ⚠️ **copyleft: no compilar dentro de un
   producto cerrado**) sólo como referencia de flujo de quiebra.
2. Verificación: `katkurigopi05/Attorney.AI` sobre **CourtListener + GovInfo + eCFR** ⚠️ **sin fichero
   de licencia: reimplementar el patrón, no copiar el código**.
3. Antialucinación: `teakesdev/corpus-open` (**Apache-2.0**, invariante exacto) delante de la entrega.
4. `m-binimran/real-estate-pack` (**MIT**, crudo 1.086 B) como plantilla de **divulgación forzada**:
   el aviso no es un pie de página, es una salida obligatoria del agente.
5. Tabla `state → {upl_posture, abs_allowed, sandbox}` y **ninguna respuesta sin ella**.

🔴 **El límite, de la guía de California:** un letrado **puede usar** la herramienta y **no puede
delegarle el ejercicio**. **El producto nunca firma.**

### 🧩 P137 — **El libro de SUPERVISIÓN, porque en LATAM el demandante es el colegio** (LATAM)

**Por qué.** En Brasil el régimen lo hace cumplir la **OAB por vía judicial**: OAB-SP demandó a
**Enter** pidiendo limitar su oferta a despachos; `Resolve Juizado` fue **cerrado**; el **STJ** multó
con **R$ 20.000** instrucciones ocultas contra la IA del tribunal; y el **Conselho Federal** seguía
**sin *provimento*** sobre IA generativa a julio de 2026. ⇒ **El riesgo no es regulatorio, es
LITIGIOSO.**

**El cableado.**
1. **Registro inmutable de supervisión**, una fila por entrega: `matter_id`, `output_hash`,
   `oab_number` del letrado que revisó, `timestamp`, `accion` (`aprobado` / `modificado` / `rechazado`).
   **Es el campo que ninguna plataforma medida tiene** (ni `ef-cms`, ni `legal-mcp`, ni `mike`).
2. Base de plataforma: `ustaxcourt/ef-cms` (**dominio público + CC0 1.0**, leído por bytes) o
   `Mahender22/legal-mcp` (**MIT**, invariante medido) — **las dos adoptables sin condición**.
3. Prohibición dura en el prompt del sistema y en la capa de salida: **ninguna pieza procesal sale sin
   `oab_number`**. Si falta, la salida es un borrador marcado, no un entregable.
4. **Detector de instrucciones ocultas en la entrada** (texto blanco, metadatos, capas PDF): el STJ ya
   tarifó eso, así que es una defensa con precio conocido.

⚠️ **Y el matiz que no hay que vender mal:** el tribunal federal revocó la suspensión de la **OAB-PB**
**por falta de COMPETENCIA de la sección estatal**, no sobre el fondo. **La prohibición de fondo sigue
en pie.**

### 🧩 P138 — **En APAC el entregable es un ANEXO CONTRACTUAL, no un dictamen deontológico** (APAC)

**Por qué.** Medido: el **Bar Council of India** no ha emitido **ninguna** regla o guía sobre
competencia, divulgación o verificación en IA, y en **Japón** **ninguna regla ética exige divulgar al
cliente** el uso de IA. **Lo que llena el vacío son los términos de compra del cliente corporativo.**

**El cableado.**
1. Entregable primario: **anexo de uso de IA** para el contrato de servicios — divulgación, retención
   de responsabilidad, verificación de citas, residencia de datos. **No un memorándum sobre deberes
   colegiales, porque no existen.**
2. Capa de **procedencia**, que sí es obligatoria: **India**, *IT Amendment Rules 2026* → **etiquetado
   de contenido sintético y retirada en 3 horas**. Marca de agua y registro de generación desde el día 1.
3. Piezas locales medidas, **ninguna adoptable por licencia**: `RedHead-bit/NyayaSathi-…` y
   `3willows/barAdmission` (**ambas sin fichero de licencia**) ⇒ **sirven como especificación, no como
   dependencia**. Para código adoptable, usar `legal-mcp` (**MIT**).
4. Las leyes marco de la región (Japón 2025-09-01, Taiwán 2026-01-14, Corea 2026-01-22, Vietnam
   2026-03-01) **no imponen deberes al sujeto jurídico**: no prometer cumplimiento donde no hay deber.

### 🧩 P139 — **Verificación de cita con el límite ESCRITO: se puede leer el anexo y no se puede citarlo** (Global)

**Por qué.** `3036-G1` quedó cerrado — el **Anexo III se lee** (6.981 B) — y abrió `3037-G8`: medido
en código, `re.findall(r'(?m)^\s*(\d+)\.', anexo_III)` = **`[]`**. **Cero marcadores de punto.** Y el
**Anexo II mide 82 B**: sólo su encabezamiento, sin la lista de delitos.

**El cableado.**
1. Corpus: `SafeLegalAI/eu-ai-act-structured`, ficheros `data/annexes.jsonl` y `data/obligations.jsonl`
   por `raw.githubusercontent.com` (**el único canal abierto**: EUR-Lex y `loc.gov` fallan en DNS).
2. **Guarda de citabilidad, obligatoria:** antes de emitir una cita con número de punto, comprobar que
   el número **existe en el fichero**. Si no existe ⇒ **citar por rúbrica** («Anexo III, administración
   de justicia y procesos democráticos») **y nunca inventar el ordinal**.
3. Antialucinación: `teakesdev/corpus-open` (Apache-2.0, invariante exacto) sobre la salida.
4. **Avisar al cliente con las palabras del publicador:** *«Only the official text at EUR-Lex is
   authentic; this dataset is a convenience and may lag amendments.»*

🔴 **El fallo de modo que esta receta previene:** un RAG sobre este corpus contesta **correctamente**
qué dice el Anexo III y **produce un ordinal inventado** si se le pide la cita. **Es la alucinación
más difícil de detectar, porque el contenido es verdadero.**

### 🧩 P140 — **Metrología de licencias v3: un repo puede tener TRES licencias repartidas por columna** (Global)

**Amplía `P131`.** La sonda de `P131` sigue siendo correcta y **se ejecuta tal cual** (MIT **8 de 8**
sobre **OCHO tamaños crudos distintos**: 1.065 · 1.066 · 1.069 · 1.070 · 1.072 · 1.075 · 1.082 ·
1.086 B; Apache `9.984 B / 2fe6060f4405` confirmado contra la primaria). **Lo que `P131` no cubría es
que un repo puede no tener UNA licencia.**

**Canal 7 — licencia POR CAPA.** Antes de aceptar un SPDX, buscar en el README un reparto explícito.
Caso medido: `SafeLegalAI/eu-ai-act-structured` = **`Apache-2.0`** (código) + **CC BY 4.0**
(codificación) + **© UE, Decisión 2011/833/UE** (el texto). ⇒ **Un barrido que devuelve un SPDX por
repo es estructuralmente incapaz de describir un repo de datos jurídicos.**

**Canal 8 — `NOASSERTION` por DOMINIO PÚBLICO (décima causa de esta KB).** `ustaxcourt/ef-cms`:
`LICENSE.md`, **1.327 B**, rama `master` ⇒ **obra del gobierno de EE. UU. (dominio público) + renuncia
mundial CC0 1.0**. **Doble base jurídica para lo mismo, y es lo más permisivo que existe.** 📌 **Sin
leer los bytes, este pase habría descartado la plataforma más adoptable del plano.**

**Canal 9 — `LICENSE` INEXISTENTE ≠ permisivo.** De las 12 piezas del tier, **5 no tienen fichero de
licencia** y `4csolutions/casecentral` no lo tiene en **3 ramas × 4 nombres**. ⇒ **«Sin licencia» es
*todos los derechos reservados*: se usa como ESPECIFICACIÓN, nunca como dependencia.** Se escribe
porque es la mitad del tier.

**Sonda de localización de alteración (ejecutada, no descrita).** Para un Apache que falla el
invariante:
`tr -s '[:space:]' '\n' < primaria > a.w && tr -s '[:space:]' '\n' < sospechoso > b.w && diff a.w b.w`
⇒ en `ThomasMoreAI/legal-skills-open` (`9.941 B / 9e0865150556`) devuelve exactamente dos sitios:
**§4(d)** pierde *«reasonable and customary use in»* (**atribución**) y **§9** cambia *«choose to
offer, … for,»* por *«accept … for»* (**garantía y responsabilidad**). **43 B, insignia verde, y son
las dos cláusulas que mira la revisión legal.**

## 🆕 Pase 36 (2026-12-11) — recetas del plano del **DEBER DE MANTENER VIGENTE LO QUE YA SE DICTAMINÓ** (`P127`–`P133`)

> ⚠️ **Numeración medida, no recordada.** El máximo real de esta página era **`P126`**. El pase 35
> escribió `P84`–`P87`, **rango ya ocupado por los pases 24 y 25**, de modo que hoy cuatro
> identificadores resuelven a dos recetas distintas cada uno (`3036-C1`). **No renumero: reescribir
> es borrar.** Este pase usa `P127`–`P133`.
>
> **Todas las piezas con licencia verificada byte a byte en `HEAD` el 2026-12-11**, nunca por insignia.

### 🧩 P127 — **El registro de entregables con fecha de caducidad** (Global)

**El problema:** un dictamen, un contrato o una cláusula citan una norma leída un día concreto.
Cuando esa norma cambia, nadie lo sabe. **Hoy, con los umbrales del propio publicador, `0 de 405`
corpus de derecho nacional están `current` y en plazo.**

**Piezas:** `open-legal-products/mike` (**MIT**, 4.601 ★) como anfitrión · `lexifina/global-law`
(**CC0** el árbol) como fuente de la señal · su servidor MCP para `read_law`.

**El cableado:**
1. Cada entregable guarda una **tripleta de cita**: `corpus_path` + `provision` + `read_on`
   (p. ej. `european-union/union/acts` + `ai-act/art-006.md` + `2026-12-11`).
2. Guarda además el **`pinned` commit** del corpus en el momento de la lectura, no sólo la fecha.
3. Un *job* diario lee `data/freshness.tsv` y compara: si el corpus pasó a `pending-change` o si
   `newest != pinned`, **marca todos los entregables que cuelgan de ese corpus**.
4. `git diff pinned..newest -- <provision>` da **el cambio normativo exacto**, no un aviso genérico.

**Entregable:** una bandeja de «dictámenes a revisar» con el diff al lado. 📌 **La clave de diseño:
se indexa por `corpus_path`+`provision`, no por texto de la cita** — una cita en prosa no se puede
vigilar.

### 🧩 P128 — **El gate de clasificación del art. 6, y por qué hay que decirle al cliente que falta la lista** (EMEA)

**Leído verbatim** (`ai-act/art-006.md`, 4.844 B / `f88086eb926e`): el art. 6(2) dice que los
sistemas del **Anexo III** son de alto riesgo; el art. 6(4) obliga al proveedor que considere que
**no** lo es a **documentar su evaluación antes de poner el sistema en el mercado**, a registrarse
(art. 49(2)) y a entregar la documentación a requerimiento. Y los art. 6(6) y 6(7) facultan a la
Comisión a **modificar por acto delegado** las condiciones de esa evaluación.

🔴 **Y el Anexo III no está en el corpus abierto** (`3036-R2`): 113 artículos, cero anexos, declarado
por el publicador.

**La receta, por tanto, es honesta por construcción:**
1. El gate lee el art. 6 del corpus (reproducible, con `git blame` por fecha).
2. **Para el Anexo III exige fuente oficial aparte** y la registra como tal, con fecha y origen.
3. Guarda la evaluación del art. 6(4) como **artefacto con fecha**, no como campo booleano.
4. **Vigila los actos delegados**: el art. 6(6)/(7) significa que *el criterio puede cambiar sin que
   cambie el sistema*. ⇒ **El entregable es una evaluación con fecha de revisión, no un certificado.**

**Entregable:** dictamen de clasificación vendible hoy y **caducable**, con la laguna del anexo
escrita en la primera página. 📌 **No prometas «leído del texto primario» si el artículo delega en un
anexo que no tienes.**

### 🧩 P129 — **El plan de *post-market monitoring* del art. 72 como artefacto de primera clase** (EMEA)

**Leído verbatim** (`ai-act/art-072.md`, 2.163 B / `054b42845811`): el proveedor debe *«establish and
document a post-market monitoring system»* que *«actively and systematically collect, document and
analyse»* datos **a lo largo de toda la vida del sistema** para evaluar la **`continuous
compliance`**. Y el art. 72(3): el plan **es parte de la documentación técnica del `Anexo IV`** —
🔴 **también ausente del corpus** — y la Comisión debe adoptar plantilla **antes del 2 de septiembre
de 2027**.

**El cableado:** `casecite` o `mike` como anfitrión; el registro de `P127` como fuente de evidencia;
y un **acta de monitorización** por versión del sistema, con los datos de `deployers` separados de
los datos operativos sensibles de autoridades policiales (exclusión expresa del art. 72(2)).

**Entregable:** el plan del art. 72 **antes** de que exista la plantilla de la Comisión, construido
sobre el registro de `P127`. 📌 **El argumento de venta es la fecha: hay plantilla prometida para
2027-09-02 y la obligación ya corre.**

### 🧩 P130 — **Auditor de citas con el estado del precedente, y con su límite escrito** (North America)

**Piezas:** `thomasunise/casecite` (**Apache-2.0**, 355 ★, busca lenguaje de tratamiento negativo en
las sentencias citantes) · `freelawproject/courtlistener` (familia GNU, 1.087 ★) como surtidor de
datos · `igorsaevets/krokai-law` (**MIT**) para la verificación de cita literal ·
`AdebanjiAdelowo/legal-research-rag` (**MIT**) como referencia de honestidad.

**El cableado:** extraer citas del escrito → resolver contra CourtListener → pasar el grafo de
citantes por el detector de tratamiento negativo de `casecite` → **`krokai-law` comprueba que la cita
literal existe en el texto citado** (el modo de fallo que produce sanciones) → informe con **tres
estados: verificada, no resuelta, posible tratamiento negativo**.

🔴 **Y la cláusula obligatoria del entregable, tomada de los propios READMEs:** `casecite` dice que
**no sustituye a Shepard's/KeyCite** y `legal-research-rag` declara que **no sabe si un caso fue
*overruled*, *reversed* o *superseded*`. ⇒ **Se vende como triaje con revisión humana, nunca como
citador.** 📌 **`skirby359/wa-cite-check` es la pieza más on-plane de la región y NO entra: no tiene
fichero de licencia.**

### 🧩 P131 — **Gate de licencia, corregido: DOS recetas, porque son DOS normalizaciones** (Global)

Amplía y **corrige** `P85` y la Receta 168 de `gaming`. **Copiad esto, no lo reimplementéis — y no
apliquéis una sola receta a las dos licencias.**

**Tier 0 — guarda de tipo (la que a `gaming` le faltaba):** clasifica primero el texto
(`apache license`+`version 2.0` → Apache; `permission is hereby granted, free of charge` → MIT;
`gnu` → familia GNU; `creative commons` → CC; `business source license` → BUSL). **Medir sin
clasificar devuelve números plausibles para licencias que no son la que crees.**

**MIT — insensible al espacio en blanco:**
1. Quita la línea de título y **todas** las líneas que empiecen por `copyright`.
2. **Colapsa todo el espacio en blanco** (`' '.join(texto.split())`).
3. Invariante: **`1.020 B / fe2a9817987f`**. ✅ 8 de 8 en este pase.

**Apache-2.0 — SENSIBLE al espacio en blanco:**
1. Quita los `\r`.
2. Corta de `TERMS AND CONDITIONS` **hasta** `END OF TERMS AND CONDITIONS`, **sin incluir** el
   marcador (27 B).
3. Invariante: **`9.984 B / 2fe6060f4405`**. ✅ 4 de 4, incluida la primaria de `apache.org`.

🔴 **Canal 5, nuevo:** si el tipo es Apache y el invariante **no** sale, **haz diff por palabras
contra `apache.org/licenses/LICENSE-2.0.txt`**. Así se encontró `legal-skills-open`
(`9.941 B / 9e0865150556`, §4(d) y §9 alterados). **Una insignia puede ser correcta de nombre y falsa
de texto.**
🔵 **Canal 6:** si el fichero de licencia es un **stub de aviso** de GNU (≈633 B, remite a
`gnu.org/licenses/`), la insignia dará `NOASSERTION` y **la licencia real está en el stub**: así
`indigo` y `cobalt` resultaron **LGPL-3.0** y no GPL.

### 🧩 P132 — **El dictamen con reloj para LATAM, y el aviso que hay que dar antes de firmar** (LATAM)

**El dato que cambia la propuesta:** LATAM tiene **298 corpus**, más que North America (228), **y
`0 de sus 58` corpus nacionales está al día**, y su modo de historia dominante es **`as-enacted`**
(149) por encima de `in-force` (113) — **sólo el 37,9 % permite responder «qué decía la norma el día
D»**, frente al 81,1 % de EMEA.

**Piezas:** `Angelthebestone/Normativa-colombiana-MCP` (**Apache-2.0**, invariante OK) ·
`emidio-trancoso/advocacia-aberta` (**MIT**) · el registro de `P127`.

**El cableado:** por cada jurisdicción LATAM, **leer el modo de historia del corpus ANTES de
prometer**; si es `as-enacted`, el producto **no** es *point-in-time*, es *as-enacted* más un
expediente de reformas construido a mano. ⇒ **Dos arquitecturas, no una con parámetros.**

🔴 **Y el contexto de ejecución que hay que poner en la primera página de cualquier propuesta en
Brasil:** la OAB-SP presentó **acción civil pública el 2026-10-07** ante la 4.ª Vara Cível Federal de
São Paulo contra **Talisman AI Ltda. («Enter»)** por invasión de actividades privativas de la
abogacía, invocando la **Recomendación 001/2024** del Consejo Federal; la jueza **concedió
parcialmente la liminar** ordenando **preservar contratos, historiales de generación de piezas y
informes de flujo financiero desde el 2024-01-01**; la ofensiva alcanza a **cuatro seccionales** y la
OAB-RJ publicó la **Resolución 616/2026**. ⚠️ **Todo por prensa jurídica brasileña, sin primaria
judicial (`3036-G7`).** 📌 **La liminar de preservación ES el plano: una orden de conservar historial
de generación es, literalmente, un deber de mantener el registro.**

### 🧩 P133 — **APAC: MCP sobre fuente oficial, y la pieza permisiva ya existe** (APAC)

El pase 35 prescribió para APAC **MCP sobre API oficial** en vez de corpus local, porque es la región
más pobre en sustrato. **Este pase encuentra la pieza y es permisiva:**
`ChangkeunJ/australian-law-mcp` (**MIT**, invariante OK, push 2026-12-02), MCP sobre el **Federal
Register of Legislation** australiano.

**El cableado:** `australian-law-mcp` como patrón de referencia → un servidor por jurisdicción →
**cada respuesta lleva la fecha de consulta y el id de versión oficial**, porque en APAC no hay
corpus local que fijar con un commit.

**Por qué esta región necesita su propia receta, con los números:** APAC es la región con **menos
corpus** (104), con la **menor proporción `in-force`** (46,2 %), con `0` corpus verificados acto por
acto, y **el 100 % de sus corpus marcados `current` el 2026-12-04 ya había caducado hoy**. ⚠️
**Japón** (`stale`, 28 días, método `stated`) **e India** (`stale`, 32 días) siguen sin capa de
producto medida (`3036-G4`).

### 🧭 Lo que **NO** hay que proponer en este plano (medido en el pase 36)

- **No prometas *point-in-time* sin leer el modo de historia del corpus.** `as-enacted` no responde a
  la pregunta con fecha, y es el modo dominante de LATAM.
- **No prometas «leído del texto primario» si el artículo delega en un anexo.** El art. 6 y el art.
  72 del AI Act delegan en los Anexos III y IV y **ninguno de los dos está en el corpus**.
- **No construyas el citador.** Las dos piezas abiertas que tocan tratamiento negativo declaran que
  no sustituyen a KeyCite/Shepard's; la tercera no tiene licencia.
- **No vendas un `%` de frescura sin su método.** North America es la región con más `%current`
  (79,8 %) y **cero** verificaciones acto por acto.
- **No bases un barrido de licencias en la insignia SPDX**, en ninguna de las dos direcciones
  (`3036-R6`, `3036-R8`).

## 🆕 P84 — **Verificación de cita contra corpus de derecho primario LOCAL** (EMEA y LATAM; en APAC **no** se puede, ver P87)

**El problema que resuelve, y es el único que un entregable legal no puede incumplir:** la cita tiene que
ser verdad. `P8` y `P10` ya lo plantearon y ambos dependían de alcanzar la **fuente oficial por red** —
que desde esta sesión da `HTTP 000`. **Esta receta elimina la red del camino crítico.**

**Las piezas, todas verificadas el 2026-12-11:**

| Eslabón | Repo | Licencia (bytes leídos) |
|---|---|---|
| Corpus de derecho primario | [lexifina/global-law](https://github.com/lexifina/global-law) + el corpus del país | **CC0** índice (935 B `daf7a533aed3`) · ⚠️ **cada corpus con sus propios términos** |
| Ingesta del documento del cliente | [docling-project/docling](https://github.com/docling-project/docling) | MIT |
| De-identificación antes del LLM | [Rizzo-AI-Academy/rizzo-pii](https://github.com/Rizzo-AI-Academy/rizzo-pii) (1.346★) **o** [data-privacy-stack/presidio](https://github.com/data-privacy-stack/presidio) | MIT (1.090 B `3508115b8ed6`) / MIT (1.084 B) |
| Extracción tipada con cita al párrafo | [shcherbak-ai/contextgem](https://github.com/shcherbak-ai/contextgem) | Apache-2.0 |
| **Resolución y comprobación de la cita** | `tools/law.py` + MCP de `global-law` | CC0 (el código) |
| Entregable en Word con control de cambios | [dealfluence/adeu](https://github.com/dealfluence/adeu) + [evolsb/legal-redline-tools](https://github.com/evolsb/legal-redline-tools) | MIT (1.071 B `fd9d2471ced7`) / MIT (1.070 B `9b7d4477ab2b`) |

**Montaje, y está probado en esta sesión (no es pseudocódigo):**

```bash
# 1. El corpus, offline y pinneado. Clona SÓLO la jurisdicción del engagement.
git clone --depth 1 https://github.com/lexifina/global-law && cd global-law
python3 tools/countries.py add european-union/union/acts     # EMEA
python3 tools/countries.py add peru/national/acts            # LATAM
git rev-parse HEAD > CORPUS.pin        # el pin ES la evidencia: fija la ley de una fecha

# 2. El texto de la norma, por artículo. Medido hoy: HTTP 200.
python3 tools/law.py show 2026-12-11 european-union/union/acts/ai-act/art-050.md
# Sin clon, un artículo suelto:
curl -s https://raw.githubusercontent.com/lexifina/european-union-law/HEAD/ai-act/art-113.md

# 3. Las tres operaciones que convierten al corpus en herramienta y no en PDF:
python3 tools/law.py log   european-union/union/acts/ai-act/art-006.md   # historia normativa
python3 tools/law.py blame 2026-12-11 .../ai-act/art-006.md              # qué ley escribió cada línea
python3 tools/law.py diff  2024-08-01 2026-12-11 .../ai-act/art-006.md   # el cambio del Omnibus, exacto
```

**El gate que hace defendible el entregable:** `contextgem` devuelve cada afirmación con su párrafo de
origen; **cada cita se resuelve contra el corpus local y, si no resuelve, NO SALE**. El log de verificación
lleva el `CORPUS.pin`, así que **el entregable es reproducible dos años después** aunque la ley haya
cambiado — y eso es precisamente lo que pide la **Indiana Trial Rule 11** (la firma del abogado certifica
que la autoridad citada es auténtica, ver `intel/market.md` · North America).

⚠️ **Límite que va escrito EN el entregable, no en una nota interna:** el corpus es el **espejo de
Lexifina**, no el diario oficial. El `In-force` por commit y el enlace al publicador en cada entrada
permiten el contraste humano; **el pipeline no sustituye la comprobación oficial de la cita que decide el
caso.**

🔴 **Y el gate de licencia que NO se puede saltar: `global-law` es CC0 pero cada corpus no.** Antes de
enviar nada, `P85`.

---

## 🆕 P85 — **Gate de licencia de CUATRO canales** (amplía `P9` y `P13`, porque **los dos APRUEBAN hoy un corpus no comercial** — medido)

🔵 **Crédito y alcance exacto:** `P9` montó el gate mecánico y `P13` le añadió el **tag** y la regla de no
clasificar por los primeros bytes. **Ambos siguen siendo correctos y necesarios.** Lo que esta receta
arregla es un hueco **medido ejecutando el script de `P13` tal cual está publicado**:

```
$ ./lic-gate.sh Vaquill-AI/open-us-law HEAD  →  LICENSE 11340 B → "Apache License"  ✅ PASA
$ ./lic-gate.sh lexifina/global-law    HEAD  →  LICENSE.md 935 B → "CC0"            ✅ PASA
```

**Los dos pasan limpios. Los dos tienen el payload restringido:** `open-us-law` es *«Commercial products or
services → Email us for a license»* y `global-law` es *«the law text sits in each country's repository,
under that repository's own terms»* (1.117 corpus). **La causa no es un bug del script: el término de datos
no vive en el `LICENSE`, vive en el `README`.** 🟢 Y `P13` **acierta** donde el badge SPDX falla
(`vn-law-check`: lo clasifica «MIT License, 1.356 B» mientras el badge dice `NOASSERTION`).

```bash
#!/usr/bin/env bash
# P85 — cuatro canales. Uso: ./lic-gate4.sh owner/repo [ref]
repo="$1"; ref="${2:-HEAD}"; R="https://raw.githubusercontent.com/$repo/$ref"

# Canal 1 — SPDX declarado (y recuerda: puede SOBREestimar y SUBestimar)
gh api -X GET search/repositories -f q="repo:$repo"   --jq '.items[0]|"SPDX=\(.license.spdx_id//"NONE") ★\(.stargazers_count) arch=\(.archived) push=\(.pushed_at[0:10]) br=\(.default_branch)"'

# Canal 2 — el LICENSE completo, en EL REF QUE SE VA A FIJAR (P13)
for f in LICENSE LICENSE.md LICENSE.txt LICENCE COPYING LICENSE-CODE LICENSE-APACHE; do
  curl -sfL -o /tmp/lic "$R/$f" || continue
  echo "LICENSE[$f] $(wc -c </tmp/lic) B sha=$(sha256sum /tmp/lic | cut -c1-12)"
  grep -oiE 'Elastic License|Business Source|NonCommercial|NoDerivatives|GNU AFFERO|GNU GENERAL PUBLIC|Apache License|MIT License|CC0' /tmp/lic | sort -u
  # Canal 3a — LA COLA del fichero: el carve-out de datos vive en los últimos bytes
  echo "--- cola del LICENSE ---"; tail -c 400 /tmp/lic
  break
done

# Canal 3b — la sección de licencia del README: AQUÍ está el término del CORPUS
curl -sfL -o /tmp/rm "$R/README.md" &&   grep -niE 'licen[sc]e|licenç|licencia|commercial|comercial|non-commercial|public domain|CC0|own terms|per-corpus' /tmp/rm | head -25

# Canal 4 — ¿el payload es datos? Entonces el veredicto del repo NO es el veredicto del envío.
grep -qiE '\.parquet|dataset|corpus|huggingface|acts|caselaw' /tmp/rm &&   echo "🔴 REPO DE DATOS: dictamina CÓDIGO y DATOS por separado antes de enviar nada."
```

**Veredicto en DOS columnas, siempre, porque son dos cláusulas distintas del contrato:**

| Repo | Veredicto CÓDIGO | Veredicto DATOS |
|---|---|---|
| `Vaquill-AI/open-us-law` | ✅ Apache-2.0: **los scrapers son reutilizables** | 🔴 **no comercial** (el texto de la ley sí es PD: **reconstruye el corpus con los scrapers**) |
| `lexifina/global-law` | ✅ CC0 (tools, MCP) | 🟡 **por corpus**: lee `manifest.json` y el `LICENSE` del corpus concreto |
| `lexifina/south-africa-law` | — | 🟡 **PD** (*Copyright Act 98 of 1978, s. 12(8)(a)*) **+ `CC BY-NC 4.0`** donde rellena con LawLibrary, **enumerado en `REPRODUCE.md`** → **excluible, pero hay que excluirlo** |
| `ZongziForu/cn-law-hub` | 🟡 Apache-2.0 **en `HEAD`**; licencia de concurso en `v2.0.2` | 🟡 el autor desaconseja espejar/revender aunque Apache lo permita |
| `mhfed/vn-law-check` | ✅ **MIT** (badge `NOASSERTION` es falso) | 🔴 *«does not and cannot license the underlying Vietnamese legal texts»* |
| `emidio-trancoso/advocacia-aberta` | ✅ MIT sobre método y documentación | 🟡 *«não relicencia direitos que o projeto não possui»* |

---

## 🆕 P86 — **Re-scoping art. 6 del AI Act: el dictamen que es vendible AHORA y caduca** (EMEA, y también LATAM por alcance extraterritorial)

**Por qué ahora:** el art. 6 **consolidado** (leído hoy, versión en vigor 2026-07-27) tiene apartados
**`1a`, `1b` y `1c` que no existían** cuando cualquier cliente clasificó su cartera de IA, y hay un
**art. 4a** nuevo. El `1a` saca de «componente de seguridad» a los sistemas usados *solamente* para
aspectos **no relacionados con la seguridad** (asistencia al usuario, optimización del rendimiento,
eficiencia del servicio, automatización, **conveniencia o control de calidad**); el `1b` los devuelve si su
fallo **pone en peligro salud o seguridad**; el `1c` excluye al producto que sólo necesita evaluación de
tercero por riesgos ajenos a salud/seguridad. **Una clase entera de IA industrial salió del Anexo I.**

**El entregable, en cuatro pasos, y el corpus hace tres de ellos:**

```bash
# 1. El texto consolidado y el DIFF contra el que usó el cliente para clasificar
python3 tools/law.py diff 2024-08-01 2026-12-11 european-union/union/acts/ai-act/art-006.md
python3 tools/law.py blame 2026-12-11 european-union/union/acts/ai-act/art-006.md   # qué norma metió 1a/1b/1c
# 2. El calendario, del art. 113 y no de un blog
curl -s https://raw.githubusercontent.com/lexifina/european-union-law/HEAD/ai-act/art-113.md
```

3. **Matriz por sistema**: ¿es `6(1)` (Anexo I) o `6(2)` (Anexo III)? Si `6(1)`, ¿cae en `1a` (fuera) o lo
   repone `1b` (dentro)? **Cada celda con cita al artículo y al commit del corpus.**
4. **Las fechas que hacen urgente el dictamen, del art. 113 leído:** 🔴 **art. 5(1)(ba),(bb) y 5(1a),(1b)
   aplican DESDE EL 2-DIC-2026** (prohibiciones, **vivas hace nueve días**); arts. 102-110 desde
   **27-jul-2026**; alto riesgo **2-dic-2027** (Anexo III) y **2-ago-2028** (Anexo I); fecha general
   **2-ago-2026**.

📌 **Por qué caduca y por qué eso ayuda a venderlo:** el art. 6(5) obligaba a la Comisión a publicar
guías de implementación **no más tarde del 2-feb-2026**. En cuanto existan y se asienten, el dictamen pasa
de *criterio defendible* a *lectura de manual*. **La ventana es ahora.**
⚠️ **Ningún resumen secundario de este pase mencionaba `1a`/`1b`/`1c`, el art. 4a, la fecha del 2-dic-2026
ni la del 27-jul-2026.** Eso es la ventaja competitiva del dictamen **y** la razón de no fiarse de ellos.

---

## 🆕 P87 — **APAC: la receta ES OTRA ARQUITECTURA, y hay que decírselo al cliente antes de firmar**

**El hecho medido:** APAC tiene **82 corpus en 26 países** (EMEA 527, LATAM 280, North America 228) y es
**donde están las leyes de IA vinculantes**. `singapore/national/acts` es `metadata-only` **sin texto**;
Corea tiene **514 de sus 5.634 actos** y **0 decisiones**; China **1 corpus / 173 actos**; India **10
actos**. ⇒ **`P84` NO SE PUEDE EJECUTAR EN APAC.** Prometerlo es prometer lo que no hay.

**La arquitectura que sí funciona, y su coste explícito:**

```
[Documento del cliente] → Docling (MIT) → rizzo-pii (MIT) → contextgem (Apache-2.0)
                                                                    ↓
                        [resolución de cita] → MCP contra la API OFICIAL del país
                                                                    ↓
                                        adeu (MIT) + legal-redline-tools (MIT) → DOCX
```

| País | MCP / herramienta | Licencia (bytes) | ★ | Coste arquitectónico que hay que declarar |
|---|---|---|---:|---|
| Corea | [chrisryugj/korean-law-mcp](https://github.com/chrisryugj/korean-law-mcp) | **MIT** (1.062 B `762ebd1a320d`) | **2.988** | 42 APIs del 법제처 en 10 tools, **verifica la cita contra el original**. Dependencia de red y de la API |
| Taiwán | [aa0101181514/tw-legal-rag](https://github.com/aa0101181514/tw-legal-rag) | ⚠️ `NOASSERTION` | 391 | 22,89 M de sentencias. **Y es la instancia de `P13`: MIT hasta v1.2.2, Elastic 2.0 desde v2.0.0 — FIJA v1.2.2** |
| China | [ZongziForu/cn-law-hub](https://github.com/ZongziForu/cn-law-hub) | Apache-2.0 `HEAD` (11.357 B `c71d239df917`) | 113 | 🔴 **en `v2.0.2` es licencia de concurso** (15.820 B `7da4a9a07127`). Limitación de tasa adaptativa incorporada |
| Vietnam | [mhfed/vn-law-check](https://github.com/mhfed/vn-law-check) | **MIT** (1.356 B `13c918b62161`) ⚠️ badge `NOASSERTION` | 533 | Auditoría contra ley vietnamita **incluida la de AI** |
| Corea (privacidad) | [kimlawtech/korean-privacy-terms](https://github.com/kimlawtech/korean-privacy-terms) | **Apache-2.0** (11.351 B `35ef947614c2`) | 661 | Política y términos conforme a ley coreana, **con la reforma de marzo de 2026** |
| China (copiloto) | [Lawyer-ray/FachuanHybridSystem](https://github.com/Lawyer-ray/FachuanHybridSystem) | **MIT** (16.750 B) ⚠️ badge `NOASSERTION` | 370 | push 2026-12-10 |

**Las tres frases que van en la propuesta de APAC, literales:**

1. **«No se puede garantizar verificación de cita offline en esta jurisdicción.»** El corpus abierto no
   existe todavía. **Se verifica contra la API oficial, y eso significa red, cuota y un punto único de
   fallo.** Decirlo antes de firmar, no después del primer incidente.
2. **«Donde el deber ya está vivo, el entregable es el expediente, no el chatbot.»** Corea obliga a
   **evaluación de impacto y etiquetado desde enero de 2026** y tiene **jurisprudencia abierta en cero**:
   el producto es el **expediente de evaluación con trazabilidad a fuente oficial**.
3. **«El cumplimiento vinculante de hoy sigue siendo el de la ley que ya existía.»** PIPL, PDPA, Privacy
   Act, APPI, PIPA, DPDP Act, más derecho laboral y antidiscriminación — y los reguladores **financieros**
   (MAS, APRA, RBI, FSA, FSC) son los más activos por sector. **La ley de IA es la capa nueva, no la única.**

📌 **Y el camino para salir de esta receta:** los corpus de APAC son **contribuibles**. `global-law` publica
`OCR-BACKLOG.md` (derecho oficial publicado sólo como escaneo, abierto a contribuciones) y
`CONTRIBUTING.md`. **Un engagement en Corea o Singapur puede dejar el corpus de su jurisdicción como activo
reutilizable** — y eso convierte `P87` en `P84` para el siguiente cliente de la región.

## Patrón base

```
[Ingesta documental]      Docling (MIT) / Unstructured (Apache-2.0) / Tika (Apache-2.0)
          ↓
[De-identificación PII]   Presidio (MIT)      ← obligatorio antes de egreso a LLM externo
          ↓  (+ Databunker (MIT) si además hay que CUSTODIAR la PII, no sólo redactarla)
          ↓
[Extracción tipada]       ContextGem (Apache-2.0)  ← con cita al párrafo de origen
          ↓
[Verificación de cita]    contra la FUENTE OFICIAL ← korean-law-mcp / CaseCite como referencia
          ↓
[Agentes especializados]  claude-for-legal (Apache-2.0) como base; lavern como patrón de gates
          ↓
[Entrega en formato del abogado]  DOCX tracked changes / API con citas / firma
```

Tres reglas que no se negocian:
1. **Presidio va antes del primer egreso** — es lo que hace el despliegue legal bajo GDPR/LGPD.
2. **Toda afirmación vuelve con su cita** — es lo que lo hace usable.
3. 🆕 **La cita se verifica contra la fuente, no sólo contra el documento** — es lo que lo hace
   defendible donde la firma del abogado certifica la autenticidad de lo citado (Indiana TR 11).

---

## P1 — Pipeline de revisión de contratos con redline auditable
**Regiones:** North America, EMEA · **Esfuerzo:** 6–8 semanas a MVP productivo

| Paso | Componente | Licencia | Función |
|------|-----------|----------|---------|
| 1 | [docling](https://github.com/docling-project/docling) | MIT | PDF/DOCX escaneado → estructura con números de página |
| 2 | [presidio](https://github.com/data-privacy-stack/presidio) | MIT | redacta PII antes de llamar al LLM |
| 3 | [contextgem](https://github.com/shcherbak-ai/contextgem) | Apache-2.0 | *aspects* (indemnización, limitación de responsabilidad, rescisión, pago) → *concepts* tipados + cita |
| 4 | [contract-review-agent](https://github.com/lowtidebuild/contract-review-agent) | Apache-2.0 | DOCX redline interno + limpio externo + informe |
| 5 | [OpenContracts](https://github.com/Open-Source-Legal/OpenContracts) | MIT | repositorio, anotación y analítica de cartera |

**Cableado:** Docling y ContextGem encajan sin adaptador — ContextGem **usa Docling como backend
de lectura**, así que el paso 1→3 es configuración, no integración. Presidio se interpone como
middleware en la llamada al LLM (reemplazo de entidades reversible con mapa de tokens guardado
fuera del prompt). ContextGem emite JSON tipado con referencias de párrafo; el paso 4 lo consume
para posicionar los tracked changes.
**Por qué gana:** devuelve el artefacto que el abogado ya negocia (DOCX con tracked changes) en
lugar de un chat, y cada hallazgo es auditable hasta su párrafo.
⚠️ **Riesgo de dependencia nuevo:** `contract-review-agent` resuelve en `raw` pero **no aparece en
el índice de búsqueda de GitHub**, la misma firma que un renombrado, y su README no permite
determinar el slug canónico. **Vendorizar el repo en el primer sprint** en vez de depender del
slug. Alternativa si eso no es aceptable: la etapa de redline de **CaseCite** (Apache-2.0).

---

## P2 — Asistente legal defendible bajo EU AI Act
**Región:** EMEA · **Esfuerzo:** 10–12 semanas

| Paso | Componente | Licencia | Función |
|------|-----------|----------|---------|
| 1 | Ollama o vLLM (self-hosted, EU) | MIT / Apache-2.0 | inferencia sin egreso transfronterizo |
| 2 | [presidio](https://github.com/data-privacy-stack/presidio) | MIT | de-identificación documentada |
| 3 | [databunker](https://github.com/securitybunker/databunker) | MIT | custodia cifrada de la PII que **no** se puede redactar (partes, firmantes) |
| 4 | [contextgem](https://github.com/shcherbak-ai/contextgem) | Apache-2.0 | extracción con trazabilidad al párrafo |
| 5 | patrón de [lavern](https://github.com/AnttiHero/lavern) | Apache-2.0 | human gates obligatorios + log de aprobación |
| 6 | [claude-fuer-deutsches-recht](https://github.com/Klotzkette/claude-fuer-deutsches-recht) | Apache-2.0 | si el engagement es alemán: flujos y **Testakten** ya hechos |

**Cableado:** el log de gates del paso 5 es el artefacto de compliance, no un subproducto — se
diseña con esquema estable desde el día 1 (quién aprobó, qué vio, qué cambió, cuándo), porque es
lo que se entrega a una auditoría.
🔴 **Encuadre obligatorio por calendario, y cambia la propuesta:** el plazo de **marcado de
contenido sintético ya en el mercado es el 2-dic-2026**, es decir **12 días desde este pase**.
Proponer «un sprint de 3-5 semanas para cumplir el marcado» **es vender un incumplimiento.** Lo
que cabe: (A) inventario de exposición en **días**, (B) marcado del subconjunto crítico,
(C) plan fechado post-plazo **con el gap documentado** — que es lo que un regulador valora por
encima de un cumplimiento fingido.
**Lo que sí tiene 10-12 semanas de margen:** las obligaciones de alto riesgo, retrasadas por el
Digital Omnibus a **2-dic-2027 (Anexo III)** y **2-ago-2028 (Anexo I)**.
🆕 **Añadir siempre el Art. 4 (alfabetización en AI):** el Reglamento exige comprensión adecuada
por parte del personal que usa AI. Con **54% de despachos sin formación**, un programa de AI
literacy con registro de asistencia y evaluación **es evidencia de cumplimiento**, y se vende
junto al despliegue, no después.

---

## P3 — Acceso a la justicia a escala (es/pt)
**Región:** LATAM · **Esfuerzo:** 8–10 semanas por tipo de trámite

| Paso | Componente | Licencia | Función |
|------|-----------|----------|---------|
| 1 | [docassemble](https://github.com/jhpyle/docassemble) | MIT | entrevista guiada condicional (rama `master`) |
| 2 | [docassemble-AssemblyLine](https://github.com/SuffolkLITLab/docassemble-AssemblyLine) | MIT | formulario judicial en papel → web app paso a paso |
| 3 | [presidio](https://github.com/data-privacy-stack/presidio) | MIT | PII del ciudadano antes de cualquier egreso |
| 4 | [legal-templates](https://github.com/General-Legal/legal-templates) | **CC0-1.0** | 🆕 base de plantillas **en dominio público**: redistribuible en un entregable cerrado sin cadena de licencias |
| 5 | LLM sólo en **explicación**, nunca en el texto final | — | el documento sale de plantilla determinista |

**Cableado:** el paso 5 es la decisión arquitectónica central y es deliberadamente conservadora:
**el LLM explica y guía, la plantilla genera.** El texto que se presenta ante un tribunal nunca es
salida de modelo.
**Por qué gana, y es el argumento regulatorio más fuerte de esta KB:** bajo LGPD (derecho a
revisión de decisiones automatizadas), bajo el **reglamento peruano de la Ley 31814 — que exige
supervisión humana para alto riesgo** — y ante cualquier regulador, **un documento que proviene de
plantilla determinista no es una decisión automatizada**. El riesgo se elimina por diseño, no se
mitiga.
**Contexto de riesgo que refuerza la venta:** la **ANPD brasileña es agencia de pleno derecho
desde feb-2026** y ya había suspendido funciones de plataformas que entrenaban con datos
personales sin base legal. Es riesgo demostrado, no teórico.

---

## P4 — Backend de investigación jurisprudencial
**Regiones:** North America, EMEA · **Esfuerzo:** 6–8 semanas

| Paso | Componente | Licencia | Función |
|------|-----------|----------|---------|
| 1 | [oldp](https://github.com/openlegaldata/oldp) | **MIT** | plataforma de corpus: ingesta, API REST, búsqueda Elasticsearch |
| 2 | [awesome-legal-data](https://github.com/openlegaldata/awesome-legal-data) | ⚠️ NONE | 🆕 mapa de fuentes de datos legales por país (consultar, no redistribuir) |
| 3 | [contextgem](https://github.com/shcherbak-ai/contextgem) | Apache-2.0 | extracción de holdings y ratio decidendi con cita |
| 4 | [casecite](https://github.com/thomasunise/casecite) | Apache-2.0 | 🆕 capa de research lista: retrieval híbrido + **cada afirmación verificada contra su pasaje** |

⚠️ **La decisión de licencia de esta receta, y es la que define el entregable.** **CourtListener
(AGPL-3.0)** tiene el mejor corpus de EE. UU., pero su copyleft **de red** significa que si el
cliente expone el servicio, debe liberar el derivado. **OLDP es MIT** y es la única
corpus-platform permisiva que existe.
⇒ **Entregable cerrado: OLDP.** ⇒ **Investigación interna o entregable abierto: CourtListener.**
Decidirlo **antes** del primer sprint, no después: es una decisión de arquitectura, no de licencia.
Nota: CaseCite consulta CourtListener **como fuente externa por API**, lo que **no** contagia AGPL
al código del cliente — consumir un servicio no es distribuir una obra derivada.

---

## P5 — Razonamiento legal por jurisdicción en APAC
**Región:** APAC · **Esfuerzo:** 4–6 semanas (Corea) / 10–14 semanas (China)

**🆕 Esta receta cambia de componente principal respecto al pase anterior.** La versión previa se
construía sobre los tres LLM legales chinos. Medido hoy: **DISC-LawLLM 18 meses sin commits,
fuzi.mingcha 16, lawyer-llama 27.** Siguen siendo buenos *modelos* y buen *corpus*; **no son
proyectos vivos**, y no se le promete a un cliente que se construye sobre algo que nadie mantiene.

**Ruta recomendada hoy — Corea, y es la mejor de la región:**

| Paso | Componente | Licencia | Función |
|------|-----------|----------|---------|
| 1 | [korean-law-mcp](https://github.com/chrisryugj/korean-law-mcp) | MIT | **42 APIs oficiales del 법제처** en 10 herramientas MCP: leyes, jurisprudencia, reglamentos, normativa autonómica, tratados, interpretaciones |
| 2 | el mismo repo | MIT | **contraste de las citas del LLM contra el texto oficial** — verificación, no promesa |
| 3 | [korean-privacy-terms](https://github.com/kimlawtech/korean-privacy-terms) | Apache-2.0 | terminología de privacidad coreana normalizada |
| 4 | [korean-tax-mcp](https://github.com/UpstageAI/korean-tax-mcp) | MIT | si el alcance incluye fiscal: resoluciones de la NTS y tribunales |
| 5 | patrón de [lavern](https://github.com/AnttiHero/lavern) | Apache-2.0 | human gates |

**Por qué Corea primero:** es la única jurisdicción APAC donde **la fuente oficial es accesible por
API y ya está envuelta** (2.904★, commit de hoy). El esfuerzo baja de «construir un corpus» a
«cablear un MCP». Y la ventana regulatoria acompaña: la **AI Basic Act está en vigor desde el
22-ene-2026, pero el MSIT indica que 2026 funciona de hecho como periodo piloto con enforcement
limitado** ⇒ es el momento de construir la evidencia, antes de que muerda.
**Otras jurisdicciones con pieza disponible:** `mhfed/vn-law-check` (Vietnam, MIT — y **Vietnam
tiene ley integral de AI en vigor desde el 1-mar-2026**), `aa0101181514/tw-legal-rag` (Taiwán),
`kevanwee/sg-legal-corpus` (Singapur, MIT), `lawglance` (India, Apache-2.0).
⚠️ **China:** usar DISC-LawLLM / fuzi.mingcha / lawyer-llama como **modelos y corpus congelados**,
fijando el commit y asumiendo el mantenimiento. No como upstream vivo.

---

## P6 — Banco de evaluación de extracción de cláusulas
**Región:** Global · **Esfuerzo:** 3–4 semanas

⚠️ **Esta receta pierde su dataset principal y hay que decirlo.** Se construía sobre **CUAD**
(`TheAtticusProject/cuad`). **Ese repo ya no existe** — `repo:` da 422 y `raw` da 404 en `main`,
`master` y `HEAD`. CUAD sigue siendo válido como **concepto** de benchmark (y
`evolsb/claude-legal-skill` implementa detección de riesgo basada en él), pero **el puntero de
GitHub está muerto** y no se puede clonar.

**Sustitución verificada hoy:**

| Paso | Componente | Licencia | Función |
|------|-----------|----------|---------|
| 1 | [legal-templates](https://github.com/General-Legal/legal-templates) | **CC0-1.0** | corpus de plantillas en dominio público como base de casos |
| 2 | [template-archive](https://github.com/accordproject/template-archive) | Apache-2.0 | plantillas del Accord Project con lógica ejecutable: **la lógica da el ground truth** |
| 3 | [contextgem](https://github.com/shcherbak-ai/contextgem) | Apache-2.0 | sujeto a evaluar: extracción tipada con cita |
| 4 | [lex-glue](https://github.com/coastalcph/lex-glue) | ⚠️ **NONE** | benchmark académico — **sólo evaluación interna**, no redistribuir |

**Cableado:** el paso 2 es el truco de la receta. Una plantilla del Accord Project **lleva su
propia lógica contractual**, así que se puede generar un contrato instanciado **sabiendo de
antemano el valor correcto de cada campo**. Eso da ground truth sin anotación manual, que es el
coste que normalmente hunde este tipo de proyecto.
⚠️ `lex-glue` existe (276★) pero **no tiene fichero de licencia** (confirmado hoy): válido para
medir internamente, **no** para incluir en un entregable.

---

## 🆕 P7 — Adaptación por jurisdicción: la plaza vacía de LATAM

> ⚠️ **CORRECCIÓN (pase 2 del 2026-11-20).** La premisa de «plaza vacía» era **parcialmente
> falsa**: `ThomasMoreAI/legal-skills-open` (Apache-2.0) ya tiene **Brasil 15 plugins**, Argentina
> 2, México 2, Colombia 1, Perú 1, Rep. Dominicana 1. **Este patrón sigue siendo válido pero ya no
> parte de cero: parte de contribuir profundidad a una estructura existente.** Y el hueco que
> **sí** está vacío se trabaja en **P12** (ningún MCP de fuentes legales oficiales LATAM).

**Región:** LATAM · **Esfuerzo:** 3–5 semanas (plugins) + 4–8 semanas (MCP de fuentes oficiales)

**Esta es la receta más acotada de esta KB, porque no inventa el patrón: lo copia.** Existe una
plantilla probada **y replicada dos veces**, con licencia que lo permite expresamente.

| Paso | Componente | Licencia | Función |
|------|-----------|----------|---------|
| 1 | [anthropics/claude-for-legal](https://github.com/anthropics/claude-for-legal) | Apache-2.0 | **base**: arquitectura de plugins, patrones de diseño, cold-start interviews, perfiles de práctica |
| 2 | [claude-para-abogados](https://github.com/betobetico/claude-para-abogados) | Apache-2.0 | **plantilla de adaptación**: ya hizo el trabajo para España/UE (20 módulos, 100 skills, 17 agentes) y **atribuye explícitamente el diseño a Anthropic** — el modelo de atribución a imitar |
| 3 | [claude-fuer-deutsches-recht](https://github.com/Klotzkette/claude-fuer-deutsches-recht) | Apache-2.0 | **segunda prueba de que el patrón se replica**, y de dónde copiar la idea de *Testakten* (expedientes ficticios para ensayar sin datos reales) |
| 4 | [korean-law-mcp](https://github.com/chrisryugj/korean-law-mcp) | MIT | **plantilla de la capa de fuentes**: cómo envolver las APIs legales oficiales de un país y verificar citas contra ellas |
| 5 | [presidio](https://github.com/data-privacy-stack/presidio) | MIT | PII, con LGPD en mente desde el diseño |

**El hueco, medido y no heredado:** se buscó hoy con vocabulario es/pt (4 búsquedas) y **no existe
ni adaptación de plugins ni MCP de jurisdicción para Brasil o México**. Todo lo hallado de origen
LATAM está entre 0 y 3★.
⚠️ **Y el error que hay que no cometer:** `claude-para-abogados` está en castellano pero es
**derecho de España — EMEA**. Su contenido mercantil, laboral y procesal es español y europeo.
Para un engagement brasileño o mexicano **sirve como plantilla de estructura, no como contenido.**

**Secuencia recomendada:**
1. Fork de `claude-for-legal`, fijando commit. Apache-2.0 permite la obra derivada; **mantener el
   NOTICE y atribuir como hace `claude-para-abogados`.**
2. Elegir **un** área de alto volumen primero (laboral en Brasil, o contratos mercantiles en
   México). No portar 20 módulos en el primer sprint.
3. La capa de fuentes es el cuello de botella real: **en Brasil y México no hay un `법제처` con 42
   APIs limpias.** Inventariar qué está disponible (DOU, LexML, Diario Oficial de la Federación)
   **antes** de prometer verificación de cita contra fuente oficial. **Éste es el riesgo técnico
   principal de la receta y hay que decirlo en la propuesta, no descubrirlo en la semana 6.**
4. Verificar **las dos licencias** del corpus que se incorpore (software ≠ corpus; ver P9).

**Límite honesto:** las 49★ de la adaptación española y las 1.866★ de la alemana **miden interés,
no producción**. Son colecciones de plugins y prompts, no runtimes con usuarios medidos. Esta
receta es una apuesta de posicionamiento temprano en una plaza vacía — **no** una categoría con
demanda probada.

---

## 🆕 P8 — Citation integrity como producto
**Región:** North America (principal), Global · **Esfuerzo:** 4–6 semanas

**Por qué ahora:** con alucinación reportada del **17–33%** en research legal y con la regla de
**Indiana (Trial Rule 11, en vigor 1-ago-2026)** —**la firma del abogado certifica que la autoridad
citada es auténtica, y cubre expresamente los escritos asistidos por AI**— la verificación de cita
pasa de mejora técnica a **transferencia de riesgo personal al socio firmante**. La política
interina del **New York UCS** empuja en la misma dirección.

| Paso | Componente | Licencia | Función |
|------|-----------|----------|---------|
| 1 | [casecite](https://github.com/thomasunise/casecite) | Apache-2.0 | **cada afirmación comprobada contra el pasaje que cita**; deep research con step log de lo buscado |
| 2 | [contextgem](https://github.com/shcherbak-ai/contextgem) | Apache-2.0 | trazabilidad al párrafo como propiedad del framework, sin chunking por retrieval |
| 3 | [courtlistener](https://github.com/freelawproject/courtlistener) | ⚠️ AGPL-3.0 | fuente de autoridad de EE. UU. — **consumida por API**, no forkeada (ver P4) |
| 4 | patrón de [korean-law-mcp](https://github.com/chrisryugj/korean-law-mcp) | MIT | el patrón a copiar: **contrastar contra la fuente oficial**, no sólo contra el corpus local |
| 5 | patrón de [lavern](https://github.com/AnttiHero/lavern) | Apache-2.0 | gate humano obligatorio antes de que una cita salga en un escrito |

**Cableado, y es lo que distingue esta receta de un RAG normal:** hay **dos verificaciones
distintas** y las dos hacen falta. (a) *¿El pasaje dice lo que el modelo afirma?* — eso es el
paso 1-2, contra el documento. (b) *¿La autoridad citada existe y está vigente?* — eso es el
paso 3-4, contra la fuente. **Un RAG normal sólo hace (a)**, y una cita a un caso inventado pasa
(a) sin problema si el modelo también inventó el pasaje.
**El entregable que se vende no es el chat: es el log.** Un informe por escrito que, para cada
autoridad citada, registra: la cita, la fuente consultada, la fecha de consulta, el pasaje
verificado y quién lo aprobó. Eso es lo que el socio firmante necesita si le preguntan.
**Por qué es vendible ahora:** se vende al **riesgo de sanción**, no al ahorro de horas. Es un
presupuesto distinto, con otro comprador (el general counsel o el comité de riesgo) y mucho menos
sensible al precio.

---

## 🆕 P9 — Auditoría de licencia para un entregable legal (mecánica, sin dependencias)
**Región:** Global · **Esfuerzo:** 1–2 días por cartera de repos

Receta de proceso, no de producto. Es lo que este pase usó para encontrar 2 renombrados, 1 repo
muerto, 1 AGPL escondida y 2 grants partidos. **Cuesta minutos y se puede correr en cualquier KB.**

**Canal 1 — índice de la plataforma (existencia + metadatos):**
```
gh api -X GET search/repositories -f q='repo:<owner>/<name>' \
  --jq '.items[]|[.full_name,(.license.spdx_id//"NONE"),(.stargazers_count|tostring),
                  (.archived|tostring),.pushed_at,.default_branch]|@tsv'
```
**Canal 2 — el fichero real (la licencia):**
```
curl -sL "https://raw.githubusercontent.com/<owner>/<name>/HEAD/LICENSE" -o L.txt -w '%{http_code} %{size_download}'
# probar también LICENSE.md, LICENSE.txt, LICENCE, COPYING
```
**Siempre `/HEAD/`, nunca una rama fija:** OpenSign está en `staging`, docassemble, databunker,
lexnlp, awesome-legal-data y awesome-legal-nlp en `master`.

**Las seis cosas que detecta, cada una con un caso real de esta KB:**

| Síntoma | Qué significa | Caso real |
|---------|---------------|-----------|
| `repo:` da **422** + `raw` da **200** | **renombrado** (GitHub sirve por redirección) | `microsoft/presidio` → `data-privacy-stack/presidio` |
| `repo:` da **422** + `raw` da **404** | **repo muerto** | `TheAtticusProject/cuad` |
| API dice **`NOASSERTION`** | licencia **compuesta o no reconocida**, *no* ausencia | `OpenSign` = AGPL-3.0 con 16 menciones a Affero |
| Bytes **por encima** de la banda de la familia | preámbulo antepuesto o licencia compuesta | `courtlistener`: 35.140 B = AGPL 34.523 + 617 B de copyright |
| Bytes **muy por debajo** de la banda | **fichero puntero** — seguir el puntero | `lexifina/global-law`: 935 B de CC0 en forma corta |
| Licencia limpia **pero el corpus excluido** | **grant partido código/corpus** | `vn-law-check`: MIT + «cannot license the underlying legal texts» |

**Bandas canónicas:** MIT/Expat 1.050–1.150 · CC0 ~7.048 · Apache-2.0 ~11.358 · MPL-2.0 ~16.700 ·
CC-BY-4.0 ~18.650 · LGPL-2.1 ~26.400 · AGPL-3.0 ~34.523 · GPL-3.0 ~35.149.

**Control negativo obligatorio:** correr la auditoría también sobre un repo que se sabe limpio. Si
no produce «limpio», el instrumento está roto. (Y el falso positivo simétrico a tener presente: un
LICENSE correcto envuelto en un bloque de código Markdown hace que el detector de GitHub devuelva
`NOASSERTION` sobre una licencia perfectamente válida.)

**Clasificación POR CONSECUENCIA, que es lo que el cliente pregunta — no por nombre de licencia:**
1. **Permisiva limpia** → úsala (MIT, Apache-2.0, BSD, CC0).
2. **Permisiva con tarea asignada** → úsala y cumple (Apache-2.0 exige conservar NOTICE).
3. **Copyleft de red** → **bloqueante para SaaS cerrado** (AGPL: courtlistener, lexnlp, OpenSign,
   aiworkdeck, new-litigation-visualization). 🔧 **`mike` salió de esta lista en el pase 35: es MIT**
   (1.082 B `f938640f1f70`).
4. **Grant partido código/corpus** → **verifica la mitad que importa**: en legal, el corpus.
5. **Sin licencia (`NONE`)** → sin permiso de redistribución. Evaluación interna sólo
   (lex-glue, Vaquill-AI/awesome-legaltech, awesome-legal-data).
6. **Procedencia sin establecer** → no recomendar hasta resolver (LawLink: tres copias idénticas
   bajo cuentas distintas).

⚠️ **Límite honesto, y hay que escribirlo en el entregable:** esto es una auditoría de
**procedencia declarada**. **No** es una opinión legal, **no** es un escaneo de código copiado, y
**no** responde la pregunta de los pesos del modelo.

---

## 🆕 P10 — Verificación de cita ejecutable (la obligación que converge en las tres regiones)

**Para quién:** despacho o legal dept. en EE. UU. (Indiana Trial Rule 11, 1-ago-2026), UE
(Art. 50) o LATAM (Colombia AC739-2026: 15 salarios mínimos de multa). **El comprador es el
abogado que firma.**

**Piezas (todas verificadas, todas permisivas):**

| Capa | Repo | Licencia |
|---|---|---|
| Fuente + resolución de citas | [jonashertner/opencaselaw](https://github.com/jonashertner/opencaselaw) | MIT + **CC0** datos |
| Fuente alternativa por jurisdicción | [chrisryugj/korean-law-mcp](https://github.com/chrisryugj/korean-law-mcp) · [lawchat-oss/mcp-taiwan-legal-db](https://github.com/lawchat-oss/mcp-taiwan-legal-db) · [JamesANZ/us-legal-mcp](https://github.com/JamesANZ/us-legal-mcp) · [ayunis-core/ayunis-legal-mcp](https://github.com/ayunis-core/ayunis-legal-mcp) | MIT |
| Afirmación ↔ pasaje | [thomasunise/casecite](https://github.com/thomasunise/casecite) | Apache-2.0 |
| Extracción con trazabilidad | [shcherbak-ai/contextgem](https://github.com/shcherbak-ai/contextgem) | Apache-2.0 |
| Redacción de PII antes del LLM | [data-privacy-stack/presidio](https://github.com/data-privacy-stack/presidio) | MIT |

**Cableado — el paso 3 es el que no existía antes de este pase:**

1. **Extraer** del borrador toda cadena con forma de cita (regex por jurisdicción: `BGE \d+ \w+ \d+`,
   `\d+ U.S. \d+`, número de radicado, etc.).
2. **Redactar PII** con Presidio antes de que el borrador toque cualquier modelo externo.
3. **Resolver cada cita contra la fuente oficial** — ejecutable, no prometido:
   ```bash
   # por cada referencia: si la sentencia existe y cuál es
   ocl citations resolve 'BGE 136 III 513' '4A_747/2012' 'BGE 999 III 1'
   ```
   Las que no resuelven son **citas inexistentes**: ese es el hallazgo que evita la sanción.
4. **Para las que sí resuelven**, contrastar con CaseCite que **la proposición del borrador
   coincide con el pasaje citado** — una cita real que no dice lo que se le atribuye falla la
   misma regla procesal.
5. **Emitir un log firmable** por cita: `{cita, resuelta: sí/no, id_fuente, pasaje, hash, timestamp}`.

> ⚠️ **Límite que hay que decirle al cliente, y decirlo es parte del producto.** El propio
> `opencaselaw` lo documenta: **una comprobación de cita establece que la sentencia existe, no que
> sea autoridad aplicable al caso.** El paso 4 cubre la correspondencia textual; **la pertinencia
> jurídica sigue siendo del abogado.** Vender esto como «AI que valida tu argumentación» es
> exactamente la sobrepromesa que produce la sanción que el producto dice evitar.

**Por qué gana:** es el único requisito que comparten las tres rutas regulatorias (regla procesal
en EE. UU., reglamento en la UE, jurisprudencia en LATAM). Se vende al **riesgo de sanción
nominado**, no al ahorro de horas.

## 🆕 P11 — E-discovery como punto de entrada (el flujo donde la alucinación no llega al cliente)

**Para quién:** litigation support, investigaciones internas, respuesta a requerimientos.
**Por qué primero:** el entregable es *un conjunto de documentos responsivos*. Un fallo es **recall
medible y corregible**, no una afirmación falsa firmada. Es el engagement legal más fácil de
defender ante un socio escéptico.

| Paso | Repo | Licencia |
|---|---|---|
| Ingesta forense (PST, ZIP, imágenes), dedup, metadatos, culling, producción | [shmsoft/FreeEed](https://github.com/shmsoft/FreeEed) | Apache-2.0 |
| Parsing estructural de lo que FreeEed extrae | [docling-project/docling](https://github.com/docling-project/docling) | MIT |
| Barrido de PII antes de cualquier modelo externo | [data-privacy-stack/presidio](https://github.com/data-privacy-stack/presidio) | MIT |
| Custodia de PII identificada | [securitybunker/databunker](https://github.com/securitybunker/databunker) | MIT |
| Clasificación responsivo/privilegiado con trazabilidad al párrafo | [shcherbak-ai/contextgem](https://github.com/shcherbak-ai/contextgem) | Apache-2.0 |

**Cableado:** FreeEed hace la ingesta y el culling determinista (dedup por hash, filtros de fecha y
custodio) → Docling normaliza a estructura con número de página → Presidio marca PII y Databunker
la custodia tokenizada → **ContextGem clasifica con el párrafo de soporte atado a cada decisión** →
revisión humana sólo sobre el subconjunto dudoso.

**La métrica que hace vendible el piloto:** el culling determinista de FreeEed se mide contra el
corpus completo (**% de volumen eliminado sin revisión humana**) y es verificable sin discutir sobre
la calidad del modelo. **Todo el pipeline es MIT/Apache-2.0: entregable cerrado sin cadena de
licencias.**

## 🆕 P12 — La capa de fuentes legales oficiales de LATAM: **qué adoptar, qué endurecer y qué construir** · ♻️ **REESCRITO EN EL PASE 6 (2026-11-21)**

> 🔴 **Este patrón estaba construido sobre una premisa falsa.** Decía: *«existen MCP de fuentes
> oficiales para EE. UU., Alemania, Suiza, Italia, Taiwán, Corea y China. Para Brasil, México,
> Argentina, Chile, Colombia y Perú: ninguno»*, y proponía 4–8 semanas para construir **el
> primero**. Existen cuatro, con licencia leída byte a byte, y uno de ellos es **exactamente** el
> ejemplo que el patrón ponía como cosa a construir (el DOF mexicano). El fallo fue de
> **independencia de canal**, no de rigor: ver `agents/top.md` → **G-L12**. El patrón se conserva
> con el mismo número porque la *arquitectura* era correcta; lo que cambia es **el punto de
> partida**, que ya no es un folio en blanco.

### Estado real de la capa (medido 2026-11-21)

| País | Legislación | Jurisprudencia | Boletín oficial | Estado |
|------|-------------|----------------|-----------------|--------|
| 🇧🇷 Brasil | `leis-mcp` (MIT, 1,21 M normas, avisos de revogação) · `br-eli-mcp` (Apache-2.0, `normas.leg.br` a nivel de artículo) | `jurismcp` (MIT: STJ, STF, TST, TJES, LexML, **BNP/CNJ**, TNU, TRF4) · `br-eli-mcp` (STJ, TST, TCU, CARF, DataJud/CNJ) | `br-eli-mcp` (publicación en **DOU** vía Congresso) | 🟢 **Cubierto — adoptar y endurecer** |
| 🇲🇽 México | — | — | `mcp-dof` (MIT, API oficial **SIDOF**) | 🟡 **Medio — falta SCJN/jurisprudencia** |
| 🇦🇷 🇨🇱 🇨🇴 🇵🇪 | — | — | — | 🔴 **Vacío — aquí sí se construye** |

### Lo que hay que hacer, en orden, y ya no es «empezar»

1. **ADOPTAR (días, no semanas).** Para Brasil, los tres servidores se montan en paralelo: no
   compiten, se complementan. `leis-mcp` da texto de norma **con aviso de revogação**,
   `br-eli-mcp` da articulado + fiscal (CARF) + control externo (TCU) **sobre API, sin scraping**,
   y `jurismcp` da jurisprudencia. Licencias MIT/Apache-2.0 en los tres ⇒ **sin fricción entre
   ellos ni con `legal-skills-open/br/` (Apache-2.0)**.
2. **ENDURECER — y esto es lo facturable.** Las tres debilidades están declaradas por los propios
   repos y son exactamente lo que un despacho no puede arreglar solo:
   - `jurismcp` usa **navegador headless y scraping HTML** para STF, TST, TNU y TRF4 ⇒ se rompe con
     cada rediseño de portal. Migrar a API donde exista, y donde no, **contrato de prueba que falle
     ruidosamente** en vez de devolver vacío (un `resolver_cita` que calla es peor que uno que
     falla).
   - `leis-mcp` advierte de **errores de conversión/OCR** y de que su búsqueda sin norma concreta
     **sólo cubre lo cacheado** ⇒ hace falta la marca de procedencia OCR del patrón `P21`
     (`kancelaria-lex`) y una política de caché explícita.
   - `mcp-dof` depende de una **API oficial no documentada** mapeada por sondeo ⇒ monitor de
     contrato y pruebas de regresión contra endpoints reales.
3. **SEPARAR FUENTE OFICIAL DE AGREGADOR, por contrato.** `jurismcp` ya lo hace (marca
   Jurisprudencias.ai como agregador de terceros y lo deja **opt-in**) y `mcp-dir/jusbrasil-mcp`
   (MIT) es el caso contrario: agregador bien posicionado en buscadores que **parece** la capa
   oficial. ⇒ Toda herramienta MCP devuelve un campo `fonte: oficial | agregador` y el *gate* de
   citación **rechaza** lo que no sea `oficial`.
4. **CONSTRUIR sólo donde falta: AR, CL, CO, PE** — copiando `mcp-dof`, que ya resolvió el patrón
   duro «boletín oficial LATAM con API no documentada». **Perú primero**, porque es donde los
   *human gates* son **reglamentarios** (Ley 31814 + reglamento vigente 22-ene-2026, deberes por
   fases sectoriales desde sep-2026) y por tanto el entregable tiene criterio de aceptación
   escrito. **Argentina con cuidado:** la obligación allí es **subnacional** (Santa Fe Decreto
   2726/2025, Prov. Buenos Aires Resolución 4/2025), así que el perímetro es provincial.
5. **CONTRIBUIR de vuelta** la profundidad de `br/`, `mx/`, `ar/` en `legal-skills-open`: Colombia,
   Perú y Rep. Dominicana están a **1 plugin** frente a los 44 de EE. UU. y Alemania.

**Y lo que ya no hace falta prometer:** el inventario de accesibilidad por fuente oficial (que el
patrón anterior ponía como primer sprint) **está hecho para Brasil y México** — lo hicieron estos
cuatro repos, y las fuentes que usan son públicas y sin clave. Queda por hacer para AR/CL/CO/PE.

**Plantilla a copiar, dos implementaciones de referencia:**

| Referencia | Qué demuestra |
|---|---|
| [`opencaselaw`](https://github.com/jonashertner/opencaselaw) (MIT+CC0) | 26 jurisdicciones subnacionales, **3 idiomas**, grafo de citas, MCP + REST + CLI + Parquet. **El caso análogo a un país federal multilingüe.** |
| [`chrisryugj/korean-law-mcp`](https://github.com/chrisryugj/korean-law-mcp) (MIT) | **42 APIs oficiales** envueltas en 10 tools, con contraste de la cita del LLM contra el texto original. |

**Cableado para Brasil (el de mayor cobertura de flujos, 15 plugins ya escritos):**

1. **Fuentes:** DJe / diarios de justicia de los tribunales, LexML Brasil, Planalto para legislación
   federal. Un conector por fuente, igual que las 42 APIs de `korean-law-mcp`.
2. **Herramientas MCP mínimas**, copiando la superficie de `opencaselaw`: `buscar_jurisprudencia`,
   `obtener_sentencia`, `resolver_cita`, `buscar_legislacao`, `obter_artigo`.
3. **`resolver_cita` es la pieza no negociable** — es lo que convierte el servidor en defensa
   frente a **AC739-2026** y a la LGPD. Sin ella es un buscador más.
4. **Plug de los flujos que ya existen:** los 15 plugins de `legal-skills-open/br/` consumen el
   servidor como fuente. Apache-2.0 en ambos lados, sin fricción de licencia.
5. **Contribuir de vuelta** la profundidad de `br/`, `mx/`, `ar/`: el repo acepta contribuciones por
   jurisdicción, y Colombia/Perú/Rep. Dominicana están a **1 plugin** frente a los 44 de EE. UU. y
   Alemania.

⚠️ **Antes de prometerlo (actualizado en el pase 6):** para **Brasil y México** la accesibilidad
está demostrada por implementación — los cuatro repos consumen fuentes públicas sin clave. Para
**AR/CL/CO/PE** sigue valiendo la advertencia original: el primer sprint es **inventario de
accesibilidad y términos de uso por fuente**, no código. Y una advertencia nueva, que es la lección
del pase: **antes de declarar que algo no existe, búsquese fuera del índice de GitHub y en el
idioma del país** (`legislação`, `jurisprudência`, `Diario Oficial`), no sólo en inglés.

## 🆕 P13 — Gate de licencia por *tag* (amplía P9, y P9 por sí solo ya no basta)

**Qué cambió:** P9 verifica la licencia de `HEAD`. **Insuficiente** — `tw-legal-rag` es MIT hasta
v1.2.2 y **Elastic License 2.0** desde v2.0.0. Un `pip install` sin pin trae la versión propietaria.

```bash
#!/usr/bin/env bash
# Verifica la licencia EN EL TAG QUE SE VA A FIJAR, no en HEAD.
# Uso: ./lic-gate.sh owner/repo v1.2.2
repo="$1"; ref="${2:-HEAD}"
for f in LICENSE LICENSE.md LICENSE.txt LICENCE COPYING LICENSE-CODE; do
  url="https://raw.githubusercontent.com/$repo/$ref/$f"
  code=$(curl -sL -o /tmp/lic -w '%{http_code}' "$url")
  [ "$code" = 200 ] || continue
  echo "== $repo@$ref  $f  $(wc -c </tmp/lic) B"
  # NO fiarse de los primeros bytes: ELv2 empieza mencionando MIT.
  grep -oiE 'Elastic License|Business Source|NonCommercial|NoDerivatives|GNU AFFERO|GNU GENERAL PUBLIC|Apache License|MIT License|CC0' /tmp/lic | sort -u
  grep -niE 'versions? (up to|prior)|continues? to apply|relicens' /tmp/lic | head -3
  exit 0
done
echo "== $repo@$ref  SIN FICHERO DE LICENCIA"
```

**Tres reglas que salen de los hallazgos de hoy, no de teoría:**

1. **No clasificar por los primeros bytes.** El LICENSE de `tw-legal-rag` **empieza mencionando
   MIT** y es ELv2. Un `head -1` lo aprueba.
2. **Buscar la cláusula de frontera temporal** (`versions up to…`, `continues to apply`): es la que
   dice que la licencia vieja sobrevive en tags viejos — y es la que permite fijar v1.2.2 y seguir
   en MIT **legítimamente**.
3. **Comparar el tamaño con el canónico.** MIT ≈ 1.069 B, Apache-2.0 ≈ 11.3 KB, AGPL-3.0 ≈ 35 KB,
   CC-BY-NC-ND ≈ 19 KB. **Un «MIT» de 4.044 B no es MIT**, y el tamaño lo delata antes que el texto.
   Fue así como salieron los dos hallazgos de licencia de este pase.

## 🆕 P14 — Revisión de contratos dentro de Word, permisiva de punta a punta

**El problema de adopción, que esta KB ya tenía identificado:** el abogado no cambia de
herramienta. El redline tiene que llegar a Word. Hasta hoy la opción con tracked changes reales
era `doc-haus` (**GPL-3.0**) o `contract-review-agent` (procedencia sin confirmar) — **ninguna apta
para producto cerrado.**

| Capa | Repo | Licencia |
|---|---|---|
| UI dentro de Word (task pane, playbooks, redacción) | [Vaquill-AI/ms-word-addin](https://github.com/Vaquill-AI/ms-word-addin) | Apache-2.0 |
| Extracción de cláusulas con trazabilidad al párrafo | [shcherbak-ai/contextgem](https://github.com/shcherbak-ai/contextgem) | Apache-2.0 |
| Repositorio contractual y analítica de cláusulas | [Open-Source-Legal/OpenContracts](https://github.com/Open-Source-Legal/OpenContracts) | MIT |
| PII fuera antes del modelo | [data-privacy-stack/presidio](https://github.com/data-privacy-stack/presidio) | MIT |
| Firma al cierre | [OpenSignLabs/OpenSign](https://github.com/OpenSignLabs/OpenSign) | ⚠️ AGPL-3.0 |

**Cableado:** el add-in de Vaquill es la superficie (el abogado nunca sale de Word) → Presidio
redacta antes de salir → ContextGem extrae cláusulas **con el párrafo de soporte** → OpenContracts
guarda el contrato y la analítica de cláusulas para la revisión tabular de la cartera → OpenSign
cierra la firma.

⚠️ **El eslabón AGPL:** sólo OpenSign. Desplegado como **servicio separado** que se invoca por API
(no enlazado al producto) el riesgo es acotado; **enlazado, contamina.** Alternativa: integrar el
proveedor de firma que ya use el cliente y dejar OpenSign fuera del entregable.

**Por qué importa:** es el **primer camino de punta a punta de esta KB en el que todo lo que se
redistribuye es MIT/Apache-2.0** y el entregable aterriza donde el abogado ya trabaja.

## 🆕 P15 — Gate de PERTINENCIA: el control que ninguna verificación de licencia ni de estrellas sustituye

**Problema que resuelve.** Un repo puede existir, tener licencia MIT impecable y 394.928★ **y no
pertenecer a la industria**. Caso real del pase 3: un medio describió `openclaw/openclaw` como
*«proyecto open source de AI legal»*. Las tres comprobaciones de esta KB (existencia, licencia,
estrellas) **pasan limpias**; su propia descripción es *«The AI that really does things. Any OS.
Any Platform. The lobster way. 🦞»* — **cero términos jurídicos**. Habría entrado como la fila más
prominente y más errónea de la KB. **La verificación de existencia no detecta errores de
pertinencia: son canales distintos y hacen falta los dos.**

```bash
#!/usr/bin/env bash
# relevance-gate.sh — ¿este repo habla de MI industria, en SUS propias palabras?
# Uso: ./relevance-gate.sh owner/repo "legal|law|contract|court|jurisprud|compliance"
# NO -e: grep sin match y curl con SIGPIPE son RESULTADOS, no fallos del script.
set -uo pipefail
SLUG="$1"; TERMS="$2"

DESC=$(gh api -X GET search/repositories -f q="repo:$SLUG" \
         --jq '.items[0] | "\(.description // "") \(.topics|join(" "))"' 2>/dev/null || true)
README=$(curl -sL --max-time 25 "https://raw.githubusercontent.com/$SLUG/HEAD/README.md" || true)

# (1) \b: palabra completa. Sin esto, "openclaw" contiene "law" y pasa el gate.
# (2) El NOMBRE del repo se excluye a proposito: es donde viven esas colisiones.
hits() { printf '%s' "$1" | grep -ioE "\\b(${TERMS})\\b" | tr 'A-Z' 'a-z' | sort -u | tr '\n' ' '; }
DHITS=$(hits "$DESC"); RHITS=$(hits "${README:0:4000}")
NDESC=$(printf '%s' "$DHITS" | wc -w)

# (3) >=2 terminos distintos en description/topics: una sola mencion suele ser incidental
#     ("Legal free LLM APIs" en un repo de coding).
if [ "$NDESC" -ge 2 ]; then
  echo "OK       $SLUG — $NDESC terminos en description/topics: $DHITS"; exit 0
elif [ "$NDESC" -eq 1 ] || [ -n "$RHITS" ]; then
  echo "REVISAR  $SLUG — senal debil (desc:[$DHITS] readme:[$RHITS]) -> leer antes de admitir"
  echo "         description propia: ${DESC:-<vacia>}"; exit 2
else
  echo "RECHAZAR $SLUG — ningun termino de la industria como palabra completa"
  echo "         description propia: ${DESC:-<vacia>}"; exit 1
fi
```

**Salida medida hoy (el gate se probó, no se propuso):**

```
RECHAZAR docling-project/docling   — ningun termino como palabra completa   (correcto: es infra horizontal)
REVISAR  openclaw/openclaw         — desc:[] readme:[contract]              (correcto: no se admite solo)
REVISAR  mvalentsev/awesome-free-ai-coding — desc:[legal]                   (correcto: "Legal free LLM APIs")
OK       thomasunise/casecite      — 3 terminos: caselaw law legal
OK       stella/stella             — 2 terminos: law legal
```

**Las tres decisiones de diseño, y cada una salió de un fallo real al probarlo:**

1. 🔴 **`\b` (palabra completa) es obligatorio: sin él, el gate aprueba justo el caso que lo
   motiva.** La primera versión de este script **aceptó `openclaw`** — porque la cadena
   `openc·law` **contiene «law»**. Un gate de pertinencia que valida por subcadena se rompe con
   los nombres de proyecto, que es precisamente donde viven las colisiones. Por eso el script
   **excluye el nombre del repo** y sólo mira `description` y `topics`.
2. **Se exigen ≥2 términos distintos en `description`/`topics`.** Con uno solo, `grep` acierta y
   el sentido falla: `awesome-free-ai-coding` dice *«**Legal** free LLM APIs»* — término correcto,
   industria equivocada. Dos términos distintos es la frontera que separó limpiamente los 6 casos
   probados.
3. **Tres salidas, no dos** (`OK` / `REVISAR` / `RECHAZAR`, exit 0/2/1). El gate **no decide**:
   descarta lo evidente y **pone la `description` del propio repo delante de quien decide**. Con
   la descripción de openclaw a la vista (*«The AI that really does things… The lobster way 🦞»*)
   el rechazo cuesta dos segundos; sin ella, 394.928★ invitan a buscarle un hueco.

⚠️ **Modos de falso negativo conocidos — por eso este gate filtra ALTAS, nunca poda filas vivas:**
- **Palabras compuestas.** `betagouv/mon-entreprise` sale `REVISAR` con un solo término porque su
  topic es **`legaltech`**, y `\blegal\b` no casa dentro de `legaltech`. ⇒ La cobertura del gate
  **es exactamente la calidad de la lista de términos**; incluir las formas compuestas
  (`legaltech`, `legal-ai`, `caselaw`).
- **Infraestructura horizontal admitida a propósito.** `docling` sale `RECHAZAR` y **está bien
  que salga así**: entró en la KB como capa de parsing, no como activo legal. Aplicar el gate a
  **una fila que se presenta como activo del vertical**, no a la infraestructura transversal.
- **Repos sin descripción.** `Paparusi/legal-ai-agent` (MIT, 214★) no declara descripción: el gate
  no puede pronunciarse y la fila entra como **candidato a auditar**, nunca como recomendación.

4. **Registrar el rechazo con su motivo** (como se hizo con `openclaw` en `agents/trending.md`),
   porque si no, el siguiente pase lo «descubre» otra vez por las estrellas.

---

## 🆕 P16 — Resolver procedencia: renombrado, copia o espejo (identidad de HEAD)

**Problema que resuelve.** Tres preguntas que ni la API de búsqueda ni `raw` responden por
separado: *¿este slug sigue siendo el canónico?*, *¿estos dos repos parecidos son el mismo?*,
*¿cuál de las N copias es el original?* En el pase 3 este patrón corrigió un slug muerto que el
pase 2 había dado por bueno y **desbloqueó** un activo que una cautela excesiva había congelado.

```bash
#!/usr/bin/env bash
# provenance.sh — identidad de HEAD + titular del copyright
# Uso: ./provenance.sh owner/repo-a owner/repo-b [owner/repo-c ...]
set -uo pipefail
for SLUG in "$@"; do
  SHA=$(GIT_TERMINAL_PROMPT=0 timeout 60 git ls-remote "https://github.com/$SLUG" HEAD 2>/dev/null | cut -f1)
  if [ -z "$SHA" ]; then printf '%-40s NO EXISTE (o es privado)\n' "$SLUG"; continue; fi
  API=$(gh api -X GET search/repositories -f q="repo:$SLUG" \
          --jq '"\(.items[0].stargazers_count)* \(.items[0].license.spdx_id) push=\(.items[0].pushed_at[0:10])"' 2>/dev/null)
  # gh escribe el cuerpo del error en STDOUT: sin esto, un 422 vuelca 300 B de JSON en la columna.
  case "$API" in ''|*'Validation Failed'*) API="no-buscable(422)";; esac
  L=""
  for F in LICENSE LICENSE.md LICENSE.txt LICENCE COPYING; do
    L=$(curl -sfL --max-time 20 "https://raw.githubusercontent.com/$SLUG/HEAD/$F" || true)
    [ -n "$L" ] && break
  done
  # OJO: $(...) se come el \n final, asi que estos bytes son 1 menos que `wc -c < fichero`.
  # OJO: en Apache-2.0 la primera linea "Copyright" es BOILERPLATE, no el titular:
  #      el titular va en NOTICE. Este campo solo identifica autor en MIT/BSD/ISC.
  printf '%-40s %s  %-30s %6sB  %s\n' "$SLUG" "${SHA:0:10}" "$API" \
    "$(printf '%s' "$L" | wc -c)" "$(printf '%s' "$L" | grep -i -m1 -o 'Copyright.*' | head -c 40)"
done
```

**Cómo se lee la salida:**

| Observación | Conclusión |
|---|---|
| Dos slugs, **mismo SHA** | **Es el mismo repositorio**: renombrado o espejo. Prueba criptográfica, no parecido. |
| Dos slugs, **SHA distinto**, misma frase de README | **Copia/fork divergente.** Si el original es Apache-2.0/MIT, hay **obligación de atribución** que el derivado puede no estar declarando. |
| Slug viejo **422 en API + 200 en `raw` + SHA = al del nuevo** | **Renombrado.** No es «repo no indexado» — ese diagnóstico costó al pase 2 un slug muerto con liveness falsa. |
| `git ls-remote` **vacío** + `raw` 404 | **No existe.** (`gh api repos/<slug>` **no** vale: da 403 para todo repo no adjunto, incluso existiendo.) |
| N slugs, mismo SHA, **mismo titular de copyright** | **Un codebase espejado por un autor.** Riesgo de licencia ≈ 0; el riesgo real es **de cadena de suministro** (¿quién controla el próximo commit?) ⇒ **fijar tag/SHA y mirrorizar**, no descartar. |

> 📌 **Por qué importa calibrar la cautela en las dos direcciones.** El pase 2 produjo los dos
> errores simétricos: una advertencia **insuficiente** («activo») que dejó pasar un repo dormido
> con slug muerto, y una advertencia **excesiva** («autoría sin determinar») que congeló el único
> *practice management* permisivo de la KB. **Las dos se resuelven con este mismo script de dos
> llamadas.** Una cautela mal calibrada no es gratis: cuesta credibilidad en un sentido y
> oportunidad en el otro.

---

## 🆕 P17 — Arquitectura defendible en Brasil: el límite es el ejercicio de la profesión, no el AI Act

**Problema que resuelve.** En Brasil **no hay ley general de AI**, así que el riesgo no llega por
donde casi toda propuesta lo anticipa. Llega por el **estatuto de la abogacía**: el Consejo Federal
de la **OAB** autorizó en **ago-2026** demandar a empresas de AI que realicen **actos reservados a
la abogacía**, y la **OAB-SP presentó acción civil pública contra «Enter» (Talisman AI) el
7-oct-2026**. ⇒ El requisito no es «cumplir una norma de AI»: es **poder demostrar que un abogado
identificado ejerce el juicio profesional y firma**.

**Receta — tres obligaciones de ingeniería, con los repos de esta KB:**

1. **Gate humano no evitable antes de cualquier entrega** —
   [`AnttiHero/lavern`](https://github.com/AnttiHero/lavern) (Apache-2.0, 326★): los hallazgos
   críticos **no se entregan sin aprobación humana**. Es la pieza que materializa «asiste, no
   sustituye» en código y no en marketing. Configurar el gate como **bloqueante por tipo de
   documento**, no como aviso descartable.
2. **Registro de atribución por entregable** — quién revisó, cuándo, qué citas se resolvieron y
   contra qué fuente. Usar la verificación ejecutable de **P10** y persistir **el resultado**
   (cita → fuente → veredicto → revisor → timestamp). **La prueba es el log, no la política.**
3. **Documento final desde plantilla determinista, no desde generación libre** —
   [`jhpyle/docassemble`](https://github.com/jhpyle/docassemble) (MIT, 1.015★). El documento sale
   de una plantilla auditable; la AI prepara insumos y el abogado decide. Es el patrón que un
   regulador sabe inspeccionar. Para el cálculo normativo, el modelo a imitar es
   [`betagouv/mon-entreprise`](https://github.com/betagouv/mon-entreprise) (MIT): **reglas
   ejecutables**, mantenidas por el propio Estado.

**Capa de datos (no portable entre países, y esto es lo que más se subestima):** el derecho
procesal **varía sustancialmente** entre Brasil, México y Colombia, así que el corpus y el flujo se
construyen **por jurisdicción**. Cobertura real medida en `legal-skills-open` (Apache-2.0 **sobre
el contenido**): **BR 15 plugins, AR 2, MX 2, CO 1, PE 1, DO 1** — asimetría de 15× dentro del
mismo bucket «LATAM». Plantilla para construir la pieza que falta: **P12**.

🔴 **Contraindicación explícita, y es la parte que hay que decirle al cliente:** un producto de AI
legal **dirigido al cliente final** en Brasil no es un riesgo teórico — **es la conducta que la OAB
está demandando ahora mismo**. El producto se dirige **al abogado o al tribunal**, nunca al
justiciable sin abogado en medio.

⚠️ **Y en México, un punto contractual que no es técnico:** la **Suprema Corte resolvió que el
contenido generado por AI no tiene derecho de autor** (la autoría se limita a personas humanas).
Un entregable generado por AI **puede no ser protegible**: estructurar y documentar la aportación
humana para que el resultado sí lo sea, y decirlo en la propuesta.

---

## Nota sobre este fichero

Las nueve recetas nombran **repos verificados el 2026-11-20 por doble canal** (API de búsqueda de
GitHub + lectura del fichero de licencia). Ninguna receta nombra un componente sin licencia leída.

**Cambios de este pase:** P1–P6 corrigen los **dos slugs obsoletos** (`microsoft/presidio`,
`JSv4/OpenContracts`) que arrastraban todas las recetas; **P5 cambia de componente principal**
porque los tres LLM chinos sobre los que se construía están dormidos 16–27 meses; **P6 pierde CUAD**
(el repo ya no existe) y se sustituye por un ground truth generado desde plantillas del Accord
Project; **P2 se reencuadra por calendario** porque el plazo de marcado del EU AI Act está a 12
días; y se añaden **P7** (la plaza vacía de jurisdicción en LATAM), **P8** (citation integrity como
producto) y **P9** (la auditoría de licencia mecánica que produjo las correcciones de este pase).


## 🆕 P18 — Censo de clúster de nombre: contar ANTES de escribir «el» repo

**Problema que resuelve.** P16 contesta *¿estos N slugs son el mismo repo?* pero **no** contesta
*¿cuántos repos se llaman así?*, y esa es la pregunta que decide si el nombre identifica algo. En
este pase el censo devolvió **113 repositorios llamados `LawLink`** — el pase 3 había razonado sobre
**tres**, sacados de una sola búsqueda web, y publicó «procedencia resuelta».

```bash
#!/usr/bin/env bash
# name-census.sh — ¿cuántos repos comparten este nombre, y cuál es el único con señal?
# Uso: ./name-census.sh LawLink
set -uo pipefail
NAME="$1"
TOTAL=$(gh api -X GET search/repositories -f q="$NAME in:name" --jq '.total_count' 2>/dev/null)
echo "=== '$NAME' in:name  ->  total_count = ${TOTAL:-ERROR}"
# Regla: >1 obliga a llevar siempre el owner. >20 es un comunal: el nombre no identifica nada.
gh api -X GET search/repositories -f q="$NAME in:name" -f per_page=30 \
  --jq '.items[] | [.full_name, (.stargazers_count|tostring)+"*",
                    (.license.spdx_id // "NONE"), .pushed_at[0:10]] | @tsv' 2>/dev/null |
while IFS=$'\t' read -r SLUG STARS LIC PUSHED; do
  # El filtro que importa: licencia Y estrellas Y actividad. Los tres a la vez.
  FLAG="   "
  [ "$LIC" != "NONE" ] && [ "${STARS%\*}" -ge 10 ] && [ "$PUSHED" \> "2026-05-01" ] && FLAG=">>>"
  printf '%s %-42s %-8s %-12s %s\n' "$FLAG" "$SLUG" "$STARS" "$LIC" "$PUSHED"
done
```

**Lectura del resultado.** `>>>` marca candidatos con las tres señales. En `LawLink` **sólo
`lawflow-boop/LawLink` queda marcado** de 30 inspeccionados; la única otra con licencia
(`NovaLynk/LawLink`, MIT) está muerta desde 2023-12-01 y el resto son 0–1★ sin licencia.

**Cómo se combina con los patrones que ya existen — el orden importa y es este:**

| Orden | Patrón | Pregunta que cierra |
|------:|--------|---------------------|
| 1 | **P18** (este) | ¿cuántos repos se llaman así? ⇒ ¿puedo decir «el» X? |
| 2 | **P15** gate de pertinencia | ¿habla de mi industria en *sus* palabras? |
| 3 | **P16** identidad de HEAD | ¿estos slugs concretos son el mismo árbol? |
| 4 | **P9/P13** gate de licencia | ¿puedo distribuirlo, en el tag que voy a fijar? |

**Ejecutar P18 primero no es cosmético:** P16 sobre un conjunto incompleto **produce una conclusión
verdadera sobre los slugs que recibió y falsa sobre el proyecto**, y se publica con la misma
confianza. Fue lo que pasó: el cuarto slug (`appleoppa/LawLink`, HEAD `535a3531…`) **es una
bifurcación divergente real** y refuta la frase «ni una bifurcación divergente» del pase 3.

### 🔴 Y el control que refuta la lectura ingenua de este patrón (medido en el mismo pase)

Antes de dar por bueno «muchos repos con el nombre ⇒ nombre inútil», se corrió P18 sobre un
**flagship** de esta KB:

```
docassemble in:name  →  total_count = 1444      (!!)
LawLink    in:name   →  total_count =  113
```

**1.444 > 113, y `docassemble` es el estándar de facto de access-to-justice.** Si `total_count`
alto significara «nombre que no identifica nada», este patrón acabaría descalificando al mejor
activo del fichero. **Hay que mirar la FORMA del resultado, no el número.** Medida:

| | `LawLink` (113) | `docassemble` (1.444) |
|---|---|---|
| Quién tiene el nombre **desnudo** | **muchos**, todos ~0★ | **uno**: `jhpyle/docassemble`, **1.015★** |
| Cómo se llaman los demás | **`LawLink` otra vez**, idéntico | **`docassemble-<extensión>`**: `-AssemblyLine`, `-ALWeaver`, `-docusign`, `-MAEvictionDefense`… |
| Qué es | **comunal de nombre**: reimplementaciones independientes de un nombre genérico | **ecosistema de paquetes**: un proyecto más sus extensiones |
| Qué dice el `total_count` | el nombre **no identifica nada** | el nombre identifica **muchísimo** |

> 🔧 **DISCRIMINADOR MECÁNICO, Y ES EL VERDADERO CONTENIDO DE P18.** `total_count` alto tiene **dos
> significados opuestos** y se distinguen sin leer código:
> 1. **¿Hay un repo que tenga el nombre DESNUDO con estrellas dominantes?** Sí ⇒ ecosistema. No ⇒ comunal.
> 2. **¿Los demás repiten el nombre EXACTO, o lo extienden con separador (`-`, `_`)?** Repiten ⇒ comunal. Extienden ⇒ ecosistema.
>
> **Un `total_count` alto con forma de ecosistema es una señal de SALUD** —mide el tamaño de la
> comunidad de extensiones— **y debería subir la confianza en el activo, no bajarla.** Es el único
> patrón de este fichero donde la misma medición, según su forma, apoya conclusiones contrarias.

> ⚠️ **Caveat asimétrico, para no sobrecorregir.** Un `total_count` alto **no** desacredita al
> candidato: `lawflow-boop/LawLink` sigue siendo MIT, con 110★ y commits de noviembre. Lo que
> desacredita es **haber escrito «el» sin haber contado.** Y al revés, `total_count=1` es una
> señal fuerte y gratuita de nombre propio defendible.

---

## 🆕 P19 — Expediente de clasificación y registro CNJ 615/2025 (Brasil, y el plazo ya venció)

**Problema que resuelve.** Un tribunal o un órgano público brasileño que ya usa AI está **fuera de
plazo**: la **Resolução CNJ nº 615/2025** dio **12 meses de adaptación que terminaron en marzo de
2026** con obligación de **registrar los sistemas en uso**. Esto no es un *gap* anticipado como el
Anexo III europeo de dic-2027: es un **pasivo vencido**, y el entregable es un expediente, no una
hoja de ruta. Complementa **P17** (que cubre el despacho privado, donde el límite es el ejercicio
de la profesión) y **P2** (asistente defendible bajo EU AI Act).

**Composición, toda con piezas que ya están en esta KB:**

1. **Inventario de sistemas** — un sistema por ficha: finalidad, datos de entrada, salida y **si la
   salida influye en una determinación jurídica o sólo asiste a revisión humana**. Esa frontera es
   literalmente la misma que separa el Anexo III europeo, así que **la ficha se escribe una vez y
   sirve para las dos jurisdicciones** (ver la tabla de relojes en `intel/market.md` → LATAM).
2. **Clasificación alto/bajo riesgo** según la Resolución, y **descarte explícito** de todo uso que
   **impida la supervisión humana** — que la Resolución **prohíbe en absoluto**, no regula.
3. **Supervisión humana como mecanismo, no como declaración** — `AnttiHero/lavern` (Apache-2.0):
   *human gates* obligatorios, los hallazgos críticos no se entregan sin aprobación. Es la pieza que
   convierte «hay supervisión humana» en un artefacto auditable: **un log de aprobaciones**.
4. **Verificación de cita ejecutable** — `jonashertner/opencaselaw` (MIT + CC0) como **plantilla** de
   `resolve` de citas, y el MCP de la fuente oficial de la jurisdicción. Toda afirmación del sistema
   que cite jurisprudencia tiene que poder contrastarse contra el texto. Ver **P10**.
5. **Anonimización antes de cualquier llamada externa** — `data-privacy-stack/presidio` (MIT).
6. **Trazabilidad de la extracción** — `shcherbak-ai/contextgem` (Apache-2.0): devuelve el párrafo
   de origen, que es lo que hace revisable la ficha del punto 1.
7. **Gate de licencia sobre todo el árbol entregado** — **P9** y, si se fijan tags, **P13**. Un
   expediente de cumplimiento entregado con una dependencia AGPL mal declarada es un hallazgo.

**Por qué este patrón se vende solo y por qué conviene secuenciarlo primero.** El trabajo 1–3 es
reutilizable **hacia arriba**: sirve para el Anexo III europeo de dic-2027. Lo hecho para un cliente
de North America **no** sirve para Brasil (allí no hay obligación vinculante que obligue a producir
nada: 43% de los despachos ni siquiera tiene política de AI). ⇒ **La asimetría favorece empezar por
Brasil**, que es lo contrario de como se suele secuenciar un rollout regional.

**Dónde está el riesgo de este patrón, dicho antes de que lo diga el cliente.** La Resolución aplica
al **Poder Judicial**, no al despacho privado; y **178 iniciativas de AI** ya censadas por el CNJ en
2024 son **mayoritariamente predictivas o analíticas**, no generativas — así que el inventario del
punto 1 va a encontrar sistemas **anteriores** a la ola de LLMs, que son los que peor documentados
están y los que más probablemente caigan en «influye en una determinación».

---

## 🆕 P20 — Despacho permisivo de punta a punta (la receta que **no se podía escribir** hasta este pase)

**Por qué es nueva:** esta KB declaraba abierto el hueco de *practice management* permisivo, así
que todas las recetas anteriores empezaban en el documento. Con `Kourti` (MIT) verificado, la
receta puede empezar en **el expediente y el plazo**, que es donde empieza el despacho.

| Paso | Pieza | Licencia | Qué aporta |
|---|---|---|---|
| 1 | [boyeesu/Kourti](https://github.com/boyeesu/Kourti) | **MIT** | Columna vertebral: **matters, documentos, clientes, plazos**. React + Node + PostgreSQL, `docker compose up --build`. |
| 2 | [docling-project/docling](https://github.com/docling-project/docling) | MIT | Ingesta y parsing (el cuello de botella real, ver `repos/foundations.md`). |
| 3 | [data-privacy-stack/presidio](https://github.com/data-privacy-stack/presidio) | MIT | **De-identificar PII antes de cualquier egreso** a un LLM externo. Sin esto no hay despliegue defendible bajo GDPR/LGPD. |
| 4 | [shcherbak-ai/contextgem](https://github.com/shcherbak-ai/contextgem) | Apache-2.0 | Extracción tipada (*aspects/concepts*) **con trazabilidad al párrafo de origen**. |
| 5 | [thomasunise/casecite](https://github.com/thomasunise/casecite) | Apache-2.0 | Cada afirmación contrastada contra el pasaje que cita + *tabular review*. |
| 6 | [Vaquill-AI/ms-word-addin](https://github.com/Vaquill-AI/ms-word-addin) | Apache-2.0 | El canal que decide la adopción: **Word**, con redline y playbooks. |
| 7 | [meta-models/legal-agent-workshop](https://github.com/meta-models/legal-agent-workshop) | **MIT** | Patrón de la **capa de verificación fuera del control del agente** + firma del abogado. Se copia la arquitectura, no el caso. |

**Cableado concreto.** `Kourti` es el sistema de registro y **dueño del `matter_id`**. Todo lo demás
cuelga de ese id:

```
Kourti (matter_id, cliente, plazo)
  └─ docling  ──► texto + estructura        [por documento del matter]
       └─ presidio ──► texto de-identificado   [ANTES de salir del perímetro]
            └─ contextgem ──► conceptos tipados + offset de origen
                 └─ casecite ──► cada claim atado a su pasaje
                      └─ verificación (patrón legal-agent-workshop):
                           corre FUERA del agente; si un claim no resuelve ──► no se entrega
                                └─ Word add-in ──► redline al abogado ──► firma  ──► Kourti
```

⚠️ **Las tres advertencias que hay que decirle al cliente, no esconder:**
1. **`Kourti` tiene 1★.** Se forkea, se fija el commit y **se asume mantenimiento**. Es base de
   partida, no proveedor.
2. **No trae trust accounting ni control de conflictos de interés** — las dos cosas que un colegio
   de abogados mira primero. Hay que construirlas o integrarlas (el único candidato con trust
   accounting, **Kosmos**, es AGPL-3.0).
3. **Auditar antes de proponer.** Este pase verificó licencia, existencia y alcance; **no** auditó
   seguridad ni calidad de código.

## 🆕 P21 — Soberanía del dato **impuesta por la red**, no prometida en el README (patrón `kancelaria-lex`)

**El problema:** «on-premise» y «local-first» son afirmaciones de marketing que un auditor no puede
verificar. Bajo EU AI Act / GDPR / LGPD lo que hay que poder demostrar es que **no existe ruta** de
salida, no que nadie la use.

**La implementación de referencia, permisiva y legible:**
[AI4CharityPL/kancelaria-lex](https://github.com/AI4CharityPL/kancelaria-lex) (**MIT**, 1.069 B).

| Control | Cómo lo hace | Por qué es auditable |
|---|---|---|
| **Sin egreso** | **cuatro segmentos Docker, tres con `internal: true`** | `internal: true` elimina la ruta al gateway **a nivel de red**. Se verifica leyendo el compose, no confiando en el código. |
| **Cita verificada por construcción** | el código **reconstruye el texto desde el documento fuente** y compara **carácter a carácter** | una cita fabricada **no puede** pasar el verificador. Declara **0 inconsistencias en todas las corridas**, >80% de precisión (vs **17–34%** de fabricación en comerciales). |
| **Procedencia del OCR** | Tesseract local, **marcador permanente**, cada cita derivada muestra `z OCR` | distingue *«apunta a un carácter del expediente»* de *«apunta a un carácter de **la lectura de un escaneo**»*. **Ninguna otra pieza de esta KB hace esta distinción.** |
| **Identidad** | perfiles locales con contraseña y **TOTP** opcional | control de acceso sin IdP externo. |

**Receta de reutilización** (el patrón es replicable a cualquier jurisdicción; sólo el corpus es
polaco):

```bash
# 1. El control que hace defendible todo lo demás: verificar que NO hay ruta de salida.
#    Si un servicio que toca texto de cliente no esta en un segmento internal, el diseño miente.
docker compose config | python3 -c "
import sys,yaml
c=yaml.safe_load(sys.stdin)
nets=c.get('networks',{}) or {}
internal={n for n,v in nets.items() if (v or {}).get('internal')}
print('segmentos internal:', sorted(internal) or 'NINGUNO  <-- BANDERA ROJA')
for svc,v in (c.get('services') or {}).items():
    sn=set((v.get('networks') or {})) or {'<default>'}
    fuera=sn-internal
    print(f'{svc:28s} redes={sorted(sn)}  {\"EGRESO POSIBLE <--\" if fuera else \"sin egreso\"}')
"
# 2. Sustituir el corpus jurisdiccional, conservando el verificador:
#    PL -> korean-law-mcp (KR) / opencaselaw (CH) / ayunis-legal-mcp (DE) / mcp-legal-it (IT)
#    LATAM -> leis-mcp + br-eli-mcp (BR, legislacion) / jurismcp (BR, jurisprudencia) / mcp-dof (MX)
#    [CORREGIDO EN EL PASE 7: esta linea decia que no existia ninguno. Lo desmintio el PASE 6,
#     en este mismo fichero, y la afirmacion sobrevivio DENTRO del bloque de codigo. Ver G-L16.]
```

⇒ **Esto es lo que convierte el argumento de soberanía EMEA en una demostración de 10 minutos**
delante de un DPO, en vez de una diapositiva.

## 🆕 P22 — Barrido de **estructura** de tabla (G-L11): el control que ningún pase tenía, y es gratis

**El fallo que detecta:** una línea en blanco dentro de una tabla Markdown la **parte en dos**. Las
filas de abajo quedan **sin cabecera**, así que el compilador o las pierde o **convierte la primera
fila en nombres de columna** — el fallo «cabecera como dato» que el brief prohíbe explícitamente.

**Por qué los controles existentes no lo ven:** todos (licencia, pertinencia P15, censo de nombre
P18, checksum 932-G1) validan **filas**. Ninguno valida **la tabla que las contiene**. En este pase
el defecto estaba en las 7 filas que el pase 4 **auditó una por una y declaró correctas** — y lo
eran: *el defecto estaba en el carácter que las separaba de su cabecera.*

```bash
# table-structure.sh — 0 llamadas de red. Correr en las 12 industrias antes de cada commit.
python3 - <<'PY'
import re,glob,sys
bad=0; tot=0
for f in sorted(glob.glob('*/*.md')):
    L=open(f,encoding='utf-8').read().split('\n'); i=0
    while i<len(L):
        if L[i].lstrip().startswith('|'):
            s=i; blk=[]
            while i<len(L) and L[i].lstrip().startswith('|'): blk.append(L[i]); i+=1
            tot+=1
            sep=len(blk)>1 and re.match(r'^\|[\s:|-]+\|?\s*$',blk[1].strip())
            cols=[len(re.split(r'(?<!\\)\|',b.strip().strip('|'))) for b in blk]
            data=[c for c,b in zip(cols,blk) if not re.match(r'^\|[\s:|-]+\|?\s*$',b.strip())]
            if not sep:
                print(f'{f}:{s+1}  SIN FILA SEPARADORA -> tabla sin cabecera ({len(blk)} filas huerfanas)'); bad+=1
            elif len(set(data))>1:
                print(f'{f}:{s+1}  COLUMNAS INCONSISTENTES: {sorted(set(data))}'); bad+=1
        else: i+=1
print(f'--- {tot} bloques de tabla, {bad} defectos ---')
sys.exit(1 if bad else 0)
PY
```

**Resultado en esta KB tras la reparación: 86 bloques, separadora en todos, 0 mismatches.**
⚠️ **Y una trampa que este script encontró en su propia documentación:** una barra vertical dentro
de *inline code* (`` `|` ``) **parte la celda igual** en GFM. En una celda de tabla hay que
escaparla como `\|`.

## 🆕 P23 — Descubrimiento **sin falso negativo**: dejar de usar filtros de precisión como filtros de cobertura

**El fallo que corrige (G-L10):** el pase 4 declaró *««Kourti Legal» no existe»* sobre un repo que
existe, es MIT y tiene 524 refs. Vio **1★** y concluyó inexistencia. El gate de pertinencia **P15**
de esta KB **también** lo rechaza, porque el repo no tiene `description` ni `topics`.

🔑 **La distinción que hay que internalizar:**

| Filtro | Para qué **sirve** | Para qué **no sirve** |
|---|---|---|
| Estrellas, `description`, `topics`, ranking de búsqueda | **PRECISIÓN**: descartar ruido de una lista ya obtenida | **COBERTURA**: decidir qué mirar, o concluir que algo no existe |
| `git ls-remote` (refs), bytes de LICENSE, lectura del README | **EXISTENCIA y NATURALEZA** del artefacto | medir tracción o madurez |

```bash
# discover.sh — buscar por FUNCION, no por popularidad. Uso: ./discover.sh "practice management" "matters|deadlines|trust accounting"
set -u
FUNC="$1"; TERMS="$2"
# (1) Candidatos SIN umbral de estrellas y SIN sort=stars (el ranking es el sesgo).
gh api -X GET search/repositories -f q="$FUNC" -f per_page=100 \
  --jq '.items[] | [.full_name, (.stargazers_count|tostring), ((.license.spdx_id)//"NONE")] | @tsv' > /tmp/cand.tsv
# (2) Y el canal que esta KB no usaba: directorios de terceros. Dan nombres, no verdades.
echo "MANUAL: buscar '$FUNC open source self-hosted' en agregadores; extraer NOMBRES, verificar aqui."
# (3) Verificar cada candidato por EXISTENCIA, no por senal social.
while IFS=$'\t' read -r slug stars lic; do
  refs=$(git ls-remote "https://github.com/$slug" 2>/dev/null | wc -l)
  [ "$refs" -eq 0 ] && continue                       # no existe de verdad
  rm -f /tmp/L; code=$(curl -sL -o /tmp/L -w '%{http_code}' --max-time 20 \
      "https://raw.githubusercontent.com/$slug/HEAD/LICENSE")
  bytes=$([ "$code" = 200 ] && wc -c < /tmp/L || echo 0)
  readme=$(curl -sL --max-time 20 "https://raw.githubusercontent.com/$slug/HEAD/README.md" || true)
  # pertinencia por el README (NO por description/topics: ahi viven los falsos negativos)
  hits=$(printf '%s' "$readme" | grep -ioE "$TERMS" | sort -u | wc -l)
  printf '%-45s %5s★ lic=%-12s bytes=%-6s refs=%-5s terminos=%s\n' "$slug" "$stars" "$lic" "$bytes" "$refs" "$hits"
done < /tmp/cand.tsv
```

⇒ **Y la regla de redacción que se deriva:** un hueco sólo puede declararse como *«no existe X
permisivo»* si se buscó por función fuera de GitHub. En otro caso se escribe **«no existe X
permisivo con señal social»**, que es lo que realmente se midió. En el pase 5 se reescribieron en
ese sentido **los dos huecos de `verticals/solutions.md`** (practice management, cerrado; firma
electrónica, confirmado abierto sobre los tres mayores). **Los huecos declarados en `agents/top.md`,
`repos/foundations.md` e `intel/trends.md` siguen redactados en la forma fuerte y están pendientes
de rerevisión con P23** — en particular el de **MCP de fuentes oficiales LATAM**, que es el más
citado de esta KB y nunca se buscó fuera de GitHub.

---

## 🆕 P24 — **Sonda de canal**: el control que va *antes* de todos los demás (gratis, 6 llamadas)

**El problema que resuelve.** Esta KB prescribió en el pase 3 `git ls-remote` como oráculo de
existencia y de renombrado «para toda la rotación», y en el pase 5 `gh api search/repositories`
como fuente de ★/SPDX/`pushed_at`. **Hoy los dos están muertos** (0 refs para todo; HTTP 422), y un
canal muerto **no devuelve un error legible: devuelve «no existe» para todo**. Un pase que herede
los canales del anterior sin sondearlos convierte un fallo de infraestructura en una tabla de
hallazgos. Es el mismo error que G-L12, un nivel más abajo: allí el canal estaba *sesgado*, aquí
está *roto*.

**La regla:** todo canal se sonda con un **par conocido-bueno / conocido-malo** antes de usarse. El
conocido-malo es un slug **inventado** (no un repo archivado: un repo archivado existe).

```bash
#!/usr/bin/env bash
# P24 — sonda de canal. GOOD debe existir; BAD debe ser inventado.
GOOD="suffolkLITLab/docassemble-AssemblyLine"
BAD="gmilano/definitely-not-a-real-repo-xyz"

probe_raw(){ for f in README.md LICENSE .gitignore; do
    c=$(curl -s -o /dev/null -w '%{http_code}' --max-time 15 \
        "https://raw.githubusercontent.com/$1/HEAD/$f")
    [ "$c" = 200 ] && { echo 200; return; }; done; echo 404; }

echo "raw        good=$(probe_raw "$GOOD")  bad=$(probe_raw "$BAD")"
echo "ls-remote  good=$(git ls-remote "https://github.com/$GOOD" 2>/dev/null | wc -l)" \
     "bad=$(git ls-remote "https://github.com/$BAD" 2>/dev/null | wc -l)"
echo "search     good=$(gh api -X GET search/repositories -f q="repo:$GOOD" \
        --jq '.total_count' 2>/dev/null || echo ERR)"
echo "curl -sI   good=$(curl -sI -o /dev/null -w '%{http_code}' "https://github.com/$GOOD")" \
     "bad=$(curl -sI -o /dev/null -w '%{http_code}' "https://github.com/$BAD")"
```

**Lectura del resultado — y sólo hay tres casos:**

| Patrón | Diagnóstico | Qué hacer |
|--------|-------------|-----------|
| `good` ≠ `bad` | 🟢 El canal **discrimina** | Usable como oráculo |
| `good` = `bad` = negativo | 🔴 **Canal ciego** (403/0 refs para todo) | **Inusable.** No escribir «no existe» con él |
| `good` = `bad` = positivo | 🔴 Canal **permisivo** (todo 200) | Inusable: confirmaría repos inventados |

**Resultado medido el 2026-11-21 en esta sesión** (la tabla cambia entre sesiones, que es el punto):
`raw` 200/404 🟢 · `ls-remote` 0/0 🔴 · `search/repositories` 422 🔴 · `curl -sI` 403/403 🔴 ·
**WebFetch sobre `github.com/<slug>` 🟢** (da ★ + licencia + README: es el sustituto de
`search/repositories` cuando éste cae).

**Consecuencias que hay que escribir en el fichero, no sólo saber:**

1. `raw.githubusercontent.com` es un oráculo **positivo**: 200 prueba existencia, **404 no prueba
   inexistencia** (puede faltar ese fichero). Para negar, hacen falta varios nombres **y** un
   segundo canal.
2. **`raw` sigue los redirects de renombrado** ⇒ con `ls-remote` caído, **no hay oráculo de
   renombrado**. Entonces se escribe *«83/83 vivas, renombrados no comprobados»*, no *«83/83
   verificadas»*. La diferencia es la *promoción de suplente* que costó un líder de categoría
   entero en la KB de gaming.
3. Sin `search/repositories` **no hay `pushed_at`** ⇒ la columna de último commit va `n/d ⚠️`.
   **Nunca una fecha inferida.**

## 🆕 P25 — Matriz de descubrimiento **trilingüe por categoría** (la que habría evitado G-L12)

**El problema.** «Buscar también en español» no basta, y esta KB es la prueba: buscó *flujos* en
portugués (`agente jurídico`, `assistente`) y encontró cuatro repos LATAM reales; buscó *fuentes*
sólo en inglés (`legal MCP`, `official sources`) y declaró un cero que era falso por cuatro. **El
sesgo de idioma no es regional, es por categoría de activo.**

**La matriz.** Eje vertical = **categoría de activo**; eje horizontal = **idioma**. Se ejecuta
completa, y **cada celda vacía se escribe como cero medido, con su consulta**:

| Categoría | EN | ES | **PT** |
|-----------|----|----|--------|
| Fuentes oficiales / boletín | `official gazette MCP` | `Diario Oficial MCP`, `boletín oficial API` | `Diário Oficial MCP`, `DOU API` |
| Legislación | `statute corpus` | `legislación MCP`, `normas API` | **`legislação MCP`**, `normas.leg.br` |
| Jurisprudencia | `case law MCP` | `jurisprudencia MCP`, `sentencias API` | **`jurisprudência MCP`**, `acórdãos` |
| Flujos / agentes | `legal agent` | `agente jurídico`, `asistente legal` | `agente jurídico`, `assistente jurídico` |
| Práctica / expediente | `practice management` | `gestión de expedientes` | `gestão de processos` |

**Y la regla de canal que la acompaña (G-L12):** un enunciado de **cobertura** («no existe X»)
exige al menos un canal **fuera** del sistema que indexa X — búsqueda web, directorio de MCP,
agregador, registro de paquetes. Un enunciado de **propiedad** («X es Apache-2.0») no lo exige:
ahí el fichero de licencia es la verdad. **Esta KB aplicaba el protocolo de propiedad a enunciados
de cobertura, y lo llamaba «doble canal».**

**Dónde aplicarlo ya, en las 12 industrias:** toda frase de la forma *«no existe ningún X
permisivo para LATAM»* está pendiente de re-test. Canal externo mínimo y gratuito que funcionó
hoy: **una búsqueda web con el sustantivo en portugués**, más el directorio
[`daniel-filius/awesome-mcp-brasil`](https://github.com/daniel-filius/awesome-mcp-brasil) (CC0,
8 secciones, 13 entradas jurídico/legislativo), que es ahora un canal de descubrimiento de esta KB
y no sólo una fila.

## 🆕 P26 — Correr un benchmark legal **filtrado por licencia** (la receta que convierte `LegalBench` en utilizable)

**Problema que resuelve.** `LegalBench` no tiene licencia a nivel de repositorio: la tiene **por
tarea**, y **30 de sus 162 tareas son NonCommercial** más 2 sin concesión. Correrlo entero para
sustentar un entregable de cliente usa datos NC con fines comerciales. Correrlo **filtrado** es
legítimo, y el propio repo trae el utilitario para hacerlo (`UsingLegalBench.ipynb`).

```bash
#!/usr/bin/env bash
# P26 — censo de licencias por tarea + lista de exclusion. ~162 GET a raw, 0 autenticacion.
# Generaliza a CUALQUIER repo de datos cuyo README diga "follow the license of the dataset creator".
set -euo pipefail
SLUG=${1:-HazyResearch/legalbench}
DIR=${2:-tasks}
WORK=$(mktemp -d); trap 'rm -rf "$WORK"' EXIT

# (1) Enumerar los items SIN descargar los datos (clone sin blobs: arbol solamente).
git clone -q --depth 1 --filter=blob:none --no-checkout "https://github.com/$SLUG" "$WORK/r"
git -C "$WORK/r" ls-tree --name-only HEAD "$DIR/" | sed "s|$DIR/||" > "$WORK/items.txt"
echo "items: $(wc -l < "$WORK/items.txt")"

# (2) Leer la linea de licencia de cada item (en paralelo; es lo unico que cuesta red).
mkdir -p "$WORK/md"
xargs -P 10 -I{} sh -c \
  "curl -s -m 20 'https://raw.githubusercontent.com/$SLUG/HEAD/$DIR/{}/README.md' -o '$WORK/md/{}.md'" \
  < "$WORK/items.txt"

# (3) Censo + lista de exclusion. NC y "sin linea de licencia" se excluyen por igual:
#     el segundo no es un descuido, es AUSENCIA DE CONCESION.
: > "$WORK/exclude.txt"
for f in "$WORK"/md/*.md; do
  item=$(basename "$f" .md)
  lic=$(grep -m1 -oiE '\*\*License\*\*:.*' "$f" | sed 's/.*\*\*[Ll]icense\*\*: *//; s/\[//g; s/\].*//; s/ *$//')
  [ -z "$lic" ] && { echo "$item"$'\t'"(SIN LINEA DE LICENCIA)" >> "$WORK/exclude.txt"; continue; }
  case "$lic" in *NC*|*NonCommercial*|*noncommercial*) echo "$item"$'\t'"$lic" >> "$WORK/exclude.txt";; esac
  printf '%s\n' "$lic"
done | sort | uniq -c | sort -rn

echo; echo "=== EXCLUIR ($(wc -l < "$WORK/exclude.txt") items) ==="; cat "$WORK/exclude.txt"
```

**Salida medida sobre `HazyResearch/legalbench` el 2026-11-22:**

```
124 CC BY 4.0        ->  usable con atribucion
  4 MIT              ->  usable
  2 CC BY-SA 4.0     ->  usable, pero share-alike sobre el derivado
 16 CC BY-NC-SA 4.0  ->  EXCLUIR (familia learned_hands_*)
  9 CC BY-NC         ->  EXCLUIR (familia opp115_*)
  4 CC BY-NC 4.0     ->  EXCLUIR (textualism_tool_* , canada_tax_court_outcomes, consumer_contracts_qa)
  1 CC BY-NC 3.0     ->  EXCLUIR (privacy_policy_entailment)
  2 sin linea        ->  EXCLUIR (abercrombie, rule_qa)
=== 130 de 162 utilizables en un entregable comercial ===
```

**Cómo se cablea con lo que esta KB ya tiene** — evaluación de tres fuentes, declarando cuál se usó:

1. **`harvey-labs`** (MIT, 2.010 tareas, 24 áreas + contratación): banco principal. Instalar
   `lab-core` desde el wheel del release y apuntar `LAB_ROOT` al checkout de tareas.
   ⚠️ Para puntuar `.docx` hace falta la CLI **`pandoc` (GPL-2.0)**: si se empaqueta en una imagen
   de contenedor, **esa imagen redistribuye GPL-2.0**. Evaluar texto / `.xlsx` / `.pptx` no la carga.
2. **`legalbench`**, subconjunto de 130 tareas de este script: contraste académico independiente.
3. **`thunlp/CAIL`** (MIT): contraste en chino, para engagements de APAC.

Y el resultado se reporta **siempre** con la frase que lo hace defendible: *«medido sobre
`harvey-labs` v1.4.0 (benchmark de un participante del mercado) y sobre el subconjunto permisivo de
130/162 tareas de LegalBench»*. Un número de benchmark sin su procedencia **no es un dato, es una
afirmación de marketing** — incluida la nuestra.

## 🆕 P27 — G-L16: barrer las **afirmaciones obsoletas dentro de bloques de código**

**El defecto, encontrado hoy en este mismo fichero.** El `P21` del pase 6 llevaba, en el comentario
de su bloque de código:

```
#    LATAM: no existe todavia ningun MCP de fuentes oficiales -> ver P12 (ese es el hueco real)
```

**El pase 6 desmintió esa frase en el mismo pase y en los mismos ficheros** — incorporó cuatro MCP
de fuentes oficiales de Brasil y México. La afirmación sobrevivió **porque estaba dentro de un
bloque de código**, y todos los controles de esta familia de KBs (censo de licencias, de URLs, de
nombres, de estructura de tabla `P22`) **leen filas y prosa, nunca comentarios de código**.

Es la misma clase de fallo que `G-L11` — el defecto no estaba en el dato, estaba **en dónde vivía**:

| Control | Qué mira | Ciego a |
|---|---|---|
| Censo de licencias / URLs | celdas de tabla | prosa y código |
| `P22` estructura de tabla | separadores y columnas | contenido |
| `G-L7` | slugs **con** URL | slugs citados sin URL |
| 🆕 **`P27`** | **comentarios dentro de ``` ```** | — |

```bash
#!/usr/bin/env bash
# P27 — afirmaciones de AUSENCIA dentro de bloques de codigo. 0 llamadas de red.
# Correr en las 12 industrias antes de cada commit, junto con P22.
awk '
  /^[[:space:]]*```/ { inblk = !inblk; next }
  inblk && tolower($0) ~ /no existe|inexistente|no hay ning|todavia ning|aun no|hueco real|falta un/ {
    printf "%s:%d: %s\n", FILENAME, FNR, $0
  }
' */*.md
```

> ⚠️ **Este patrón se marca a sí mismo, y es correcto que lo haga.** La cita textual del defecto
> (tres párrafos más arriba) y el propio regex del script contienen las cadenas que el barrido
> busca, así que `P27` saldrá siempre con **dos positivos en `compose/patterns.md` que son la
> evidencia y la herramienta, no el defecto**. Es exactamente lo que le pasó al pase 5 al
> documentar el bug del `|` dentro de una celda: *describir el fallo lo reproduce.* **No los
> borres**: sin la cita no queda prueba de qué se corrigió.

**Resultado en esta KB el 2026-11-22:** 7 líneas marcadas, **6 falsos positivos** (son cadenas que
el propio script *imprime*: `RECHAZAR ... ningun termino`, `NO EXISTE (o es privado)`,
`NINGUNO <-- BANDERA ROJA`) y **1 defecto real**, corregido. Tasa de falsos positivos alta y coste
cero: se revisa a ojo en diez segundos.

> **La regla generalizable, que es la que hay que copiar a las doce industrias:** *un pase que
> refuta una afirmación debe buscarla **donde no la busca ningún control**: comentarios de código,
> texto dentro de bloques, notas al pie y encabezados.* Refutar un hueco en la tabla y dejarlo
> afirmado en una receta no lo cierra — **deja dos respuestas contradictorias en la misma KB, y la
> que el siguiente lector copie y pegue será la del bloque de código.**

---

## 🆕 P28 — **Puerta de pre-factura**: que no salga del despacho una línea que el cliente vaya a recortar

**Problema que resuelve, con el número delante:** el cobro cayó del 93% al 92% en 2026 mientras la
utilización subía de 39% a 42% (Clio, 26-oct-2026). Lo que se recorta se recorta por cuatro motivos
deterministas: narrativa vaga, *block billing*, aritmética que no cuadra y códigos UTBMS inválidos.

**Piezas, todas MIT y verificadas byte a byte el 2026-11-22:**

| Pieza | Repo | Papel |
|---|---|---|
| Linter de pre-factura | [kirillsakhin/billing-lint](https://github.com/kirillsakhin/billing-lint) (MIT 1.070 B) | Reglas deterministas sobre CSV/XLSX/LEDES: narrativa, duplicados, restos de plantilla, UTBMS |
| Validador de formato | [unhingedpanda/billcheck](https://github.com/unhingedpanda/billcheck) (MIT 1.080 B) | LEDES 1998B: 24 campos, ceros a la izquierda, escala decimal, aritmética exacta |
| Libro de horas | [kimai/kimai](https://github.com/kimai/kimai) (**AGPL-3.0** ⚠️ interno) | Origen de los datos: timesheets, tarifas por proyecto/actividad/usuario |
| Taxonomía de materia | [sali-legal/LMSS](https://github.com/sali-legal/LMSS) (MIT 1.073 B) | IRI estable de área/tipo de asunto para agregar por materia y cruzar con el cliente |

**Cableado, en este orden y no en otro:**

```text
Kimai (export de timesheet)
   └─> billing-lint   : reglas deterministas  -> hallazgos BLOQUEANTES y hallazgos de JUICIO
         └─> billcheck: construye el LEDES 1998B y revalida aritmética y formato
               └─> cola de revisión humana: sólo los de JUICIO
                     └─> fichero .LED firmado + informe JSON adjunto al expediente
```

**Las tres decisiones que hacen que funcione:**

1. **Determinista antes que modelo, y está medido, no supuesto.** `billing-lint` documenta que la
   revisión por LLM en lote es inconsistente: *el mismo defecto se marca en la entrada 3 y pasa
   callado en la 47, y dos ejecuciones se contradicen; 400 entradas en un prompt lo empeora*.
2. **Correr en CI sobre el export de pre-factura**, no en el momento de emitir. Un ajuste descubierto
   por el equipo de facturación del cliente **cuesta dinero y confianza**; el mismo defecto detectado
   el día 3 del ciclo no cuesta nada.
3. **`billcheck` no sube nada a ningún sitio.** Cero dependencias de runtime; su validador web liga a
   `127.0.0.1`, rechaza métodos de escritura y Host inesperado, no tiene endpoint de subida, ni
   analítica, ni cookies, y su política de contenido **bloquea las conexiones salientes del
   navegador**. Es la misma garantía *por construcción* del patrón `P21`, aplicada a la factura —
   que contiene la narrativa de lo que se hizo en cada asunto, es decir, **material privilegiado**.

**Qué hay que construir, dicho sin adornos:** la tabla de tarifas por abogado y materia, el mapeo
asunto→IRI de LMSS, y las *outside counsel guidelines* del cliente si se quiere anticipar sus cortes
(eso es `P29`). Nada de esto viene en ninguna de las piezas.

---

## 🆕 P29 — **Revisión de factura contra las guías del cliente** (el lado corporativo, que es donde está la cartera de Globant)

**Reencuadre de comprador, y es el que cambia a quién se le vende:** esta KB lleva ocho pases
escrita para el **despacho**. La factura tiene dos lados, y el otro —el **departamento legal
corporativo** que la recibe y la revisa contra sus *outside counsel guidelines*— es donde ya están
los clientes de Globant. Es la vía de entrada más caliente de todo este plano **y no requiere vender
nada a un despacho.**

**Referencia de diseño:** [manojrevenkar12-web/legal-invoice-review-agents](https://github.com/manojrevenkar12-web/legal-invoice-review-agents).
⚠️ **SIN LICENCIA — 5/5 rutas devuelven 404. Se lee, no se forkea.** Lo que aporta es su regla de
arquitectura, que es la mejor formulación del principio que esta KB venía escribiendo en prosa:

> **«Models read, rules decide.»** *Los modelos leen, las reglas deciden.*

**La arquitectura, en cuatro capas:**

1. **El modelo convierte la prosa de la guía en reglas tipadas** — y **cada regla carga una cita
   literal** del documento que se comprueba mecánicamente, más un extractor de patrones que
   contrasta los valores. **Legal operations aprueba el conjunto de reglas antes de que se use.**
2. **Un motor determinista aplica todo lo que es aritmética**: tarifas, incrementos, topes diarios,
   roles, gastos, topes de investigación, asistentes a reuniones. **El dinero que ajusta es
   reproducible al céntimo.**
3. **NLP clásico criba cada línea** —clasificadores calibrados, NER contra el listado de personal del
   despacho, modelos de materia y de horas—. **Sólo las líneas donde cabe un juicio llegan al
   modelo**, que está obligado a **citar la entrada**; un verificador **descarta toda decisión cuya
   cita o cláusula no se compruebe**.
4. **Los hallazgos de juicio son propuestas** (*block billing*, narrativa vaga, trabajo administrativo,
   reuniones internas). Una persona acepta o rechaza. **Nada de lo que dijo un modelo se aplica sin
   ese paso** — y el despacho puede **apelar** y recibir una respuesta que le cita su propia apelación.

**Piezas permisivas con las que se construye:** `billcheck` (MIT) para leer el LEDES 1998B entrante ·
`sali-legal/LMSS` (MIT) como eje de materia para agregar el gasto y que **cruce con la taxonomía del
despacho** · `billing-lint` (MIT) como banco de reglas deterministas de partida · Kill Bill
(Apache-2.0) si hace falta llevar el ajuste a un flujo de pago.

⚠️ **Lo que hay que decir en la propuesta, porque las fuentes son de parte:** los ahorros publicados
(5–10%, algún proveedor dice 15–25%) **son cifras de marketing sin fuente trazable**; una de las más
repetidas —«la revisión manual se pierde hasta el 62% de las infracciones»— **no tiene fuente
localizable**. Se mide contra la línea base del propio cliente, y no se cita ninguna de ellas.
Límite real y conocido: la revisión por línea **no ve el contexto** —estrategia del asunto,
complejidad, si el trabajo debía haberse hecho siquiera—, y eso sigue siendo humano.

---

## 🆕 P30 — **Libro de cumplimiento de honorarios en la era AI** (ABA 512 / Regla 1.5), y sirve dos veces

**Obligación que cubre, y no es futura:** sólo se factura el tiempo efectivamente empleado — el
prompt y la verificación **sí**, el tiempo ahorrado **no**; una tarifa plana puede volverse
irrazonable bajo la **Regla 1.5** si la AI comprime el trabajo; el tiempo de **aprender** una
herramienta general no se repercute; el **coste de la herramienta** exige acuerdo previo. ABA Formal
Opinion 512, y en la misma línea California, Texas Op. 705, North Carolina 2024 FEO 1 y D.C. Op. 388.

**Base:** [itsoumya-d/aderant-legal-billing](https://github.com/itsoumya-d/aderant-legal-billing)
(MIT 1.071 B) — WIP por expediente, tarifarios, **libros de cuenta de cliente que no pueden quedar en
descubierto**, excepciones de compliance y export LEDES, con las fórmulas publicadas en el README
(`timeValue = round(minutes / 60 * effectiveRate)`), que es lo que lo hace auditable.

**Los cuatro controles que se añaden encima, uno por obligación:**

| Control | Qué hace | Regla que cubre |
|---|---|---|
| **Campo de herramienta por entrada de tiempo** | Cada entrada declara si intervino AI, cuál y en qué paso (redacción / revisión / verificación) | Base probatoria de todo lo demás |
| **Marcador de tarifa plana en riesgo** | Si el esfuerzo real de un asunto a tarifa plana cae por debajo del umbral que la tarifa suponía, se marca para revisión de razonabilidad | Regla 1.5 |
| **Bloqueo de tiempo de aprendizaje** | Las entradas contra herramientas de uso general marcadas como «aprendizaje» no pueden facturarse salvo petición expresa del cliente, registrada | ABA 512 |
| **Puerta de repercusión de coste** | El coste de herramienta no se añade a la factura si no existe acuerdo escrito previo en el expediente | ABA 512 |

> 🔑 **Y el motivo por el que esto se construye una vez y se cobra en dos regímenes:** el campo de
> herramienta por entrada de tiempo **es** el rastro de auditoría que el **EU AI Act** exige
> documentar — en una región donde **el 56% de los departamentos legales usa herramientas genéricas
> y sólo el 14% tiene AI legal especializada**, es decir, donde cuatro de cada cinco **no pueden
> documentar nada**. Misma pieza: Regla 1.5 en EE. UU., expediente documental en la UE, y en LATAM la
> cobertura de una responsabilidad **ya vigente** por vía colegial. **Una construcción, tres
> argumentos de venta.**

⚠️ **Límite declarado:** `aderant-legal-billing` tiene **0★, un solo autor y 16 días de vida**. Se
adopta como **base de referencia leída**, no como dependencia mantenida. Lo que se promete a un
cliente es el código que se ha leído.

---

## 🆕 P31 — **Consultar por el nombre de un estándar** (la receta que habría evitado `G-L17`)

**Fallo que corrige:** añadir la palabra del sector al nombre de un estándar sectorial **es un
filtro, no una aclaración** — y filtra precisamente los mejores activos, porque un repo que
implementa el estándar **no necesita nombrar el sector**.

**Medición que lo demuestra, tres llamadas, 2026-11-22:**

| Consulta | `total_count` | ¿Contiene el mejor activo (`billcheck`, MIT)? |
|---|---|---|
| `LEDES` | 109.739 | ❌ sepultado bajo la familia `led` (`WLED`, `FastLED`) |
| **`LEDES invoice`** | **26** | ✅ **sí**, y con él otros cuatro |
| `LEDES legal billing` | 6 | ❌ **no** — la consulta que prescribe el brief |

**Receta, cuatro pasos:**

```bash
# 1. El estándar solo: mide el ruido de tokenización, no se usa para descubrir
gh api -X GET search/repositories -f q='LEDES' | python3 -c 'import json,sys;print(json.load(sys.stdin)["total_count"])'

# 2. Estándar + SUSTANTIVO DEL ARTEFACTO  <-- el canal útil
gh api -X GET search/repositories -f q='LEDES invoice' -f sort=stars -f per_page=30

# 3. Estándar + palabra del sector: SOLO para medir cuánto filtra (control, no descubrimiento)
gh api -X GET search/repositories -f q='LEDES legal billing'

# 4. Todo hallazgo de (2) se verifica por funcion, NO por estrellas: leer README y LICENSE
curl -s https://raw.githubusercontent.com/<slug>/HEAD/README.md | head -40
curl -s https://raw.githubusercontent.com/<slug>/HEAD/LICENSE | wc -c
```

**Tabla de aplicación a la rotación — el sustantivo que hay que usar en cada industria:**

| Industria | Estándar | Sustantivo del artefacto (el que **sí** funciona) |
|---|---|---|
| legal | LEDES · UTBMS · SALI LMSS | `invoice` · `task code` · `taxonomy` |
| healthcare | HL7 · FHIR · DICOM | `record` · `resource` · `image` |
| financial | ISO 20022 · SWIFT MT · FIX | `payment` · `message` · `order` |
| retail | EDIFACT · EANCOM · GS1 | `order` · `catalog` · `barcode` |
| energy | IEC 61850 · CIM · OpenADR | `substation` · `grid model` · `demand response` |
| travel | OpenTravel · NDC · IATA | `booking` · `offer` · `itinerary` |

> **El síntoma de que se ha caído en la trampa** es siempre el mismo: **un `total_count` de un solo
> dígito que parece confirmar que la categoría no existe.** Antes de escribir «no existe X
> permisivo», hay que repetir la consulta **sin la palabra del sector**.

---

## 🆕 P32 — **Producción documental defendible** (Norteamérica): el flujo que el juez ya aceptó

**Para quién:** litigio o investigación interna en EE. UU./Canadá. **Por qué ahora:**
`Schulte v. LinkedIn` (jul-2026) aceptó AI generativa para las determinaciones **finales** de
pertinencia, y dejó abiertas las tres cuestiones que este patrón cubre: **prueba del sistema,
prompts y salida escrita**. Todo lo que sigue es **MIT o Apache-2.0**: entregable cerrado viable.

```
1. CONSERVAR  → legal-hold-manager (MIT)      custodios, emisión y seguimiento de la orden
2. INGESTAR   → apache/tika (Apache-2.0)      ~1.000 formatos, incl. legacy y correo
                 + docling (MIT)              estructura y número de página
3. REVISAR    → modelo + judgment-compiler (MIT)
                 el abogado fija la regla de pertinencia -> la AI la ejecuta sin desviarse
4. REDACTAR   → Marisol (MIT)                 redacción + estampado de texto
5. NUMERAR    → Marisol (MIT)                 numeración Bates = identificador citable por página
6. PRODUCIR   → loadfile-tool (MIT)           export/validación Concordance DAT · OPT · LFP · DII
7. CERTIFICAR → pyHanko (MIT)                 firma del PDF de producción (integridad + autoría)
8. REGISTRAR  → bitácora de prompts, versión de modelo, regla aplicada y quién firmó
```

**El paso 8 no es burocracia: es el entregable.** Las tres preguntas que la resolución dejó abiertas
se responden con un registro, no con un modelo mejor. **Y los pasos 1 y 8 son los que ningún
competidor que venda «AI para e-discovery» está entregando.**

⚠️ **Dos salvedades medidas, no supuestas.** (1) `Marisol` está **dormante desde 2023-08-28**: se
forkea y se asume mantenimiento, o se reimplementa su API —son tres operaciones sobre PDF—. (2)
`loadfile-tool` tiene **0★ y 8 meses**: es un cimiento correcto, no una dependencia probada; el paso
6 exige banco de pruebas propio con producciones reales antes de prometerlo a un cliente.

## 🆕 P33 — **Conformidad de firma eIDAS de punta a punta** (EMEA), con la autoridad del regulador dentro

**Para quién:** cualquier flujo legal en la UE cuyo entregable sea **un documento firmado** — que son
casi todos. **La clave de licencia:** `esig/dss` es **LGPL-2.1**, copyleft **débil**; se **enlaza**
como biblioteca desde un producto cerrado y sólo deben liberarse las modificaciones **a DSS mismo**.
Esa distinción es la diferencia entre viable e inviable, y es la razón de que este patrón exista.

```
PRODUCIR LA FIRMA        → pyHanko (MIT, 807*)         perfiles PAdES (B-B, B-T, B-LT, B-LTA)
VALIDAR CONTRA LA UE     → esig/dss (LGPL-2.1)         listas de confianza UE; PAdES/XAdES/CAdES/ASiC
                                                        *** implementación OFICIAL de la Comisión Europea
                                                            (eu.europa.ec.joinup.sd-dss en Maven Central)
TRADUCIR EL INFORME      → eidas-validator (MIT)        del informe técnico a lenguaje de abogado
PATRÓN DE PORTAL         → autogram-portal (EUPL-1.2)   referencia: ya en producción en un Estado miembro
ANONIMIZAR ANTES         → document-anonymizer (MIT, alemán) · greek-pii-redaction (MIT, griego)
```

**Cómo se arma, y el orden importa:** `pyHanko` firma en el proceso del cliente; **DSS valida en un
servicio aparte** (es Java y es LGPL — aislarlo mantiene limpia la frontera de licencia del producto
Python/JS); `eidas-validator` convierte el veredicto en una frase que el abogado puede firmar.

> 🔑 **El argumento de venta, y no lo tiene ningún competidor propietario:** *«la validez de su firma
> no la afirmamos nosotros: la valida la implementación de referencia de la propia Comisión
> Europea.»* En contratación pública europea, **LGPL y EUPL dejan de ser un problema de licencia y
> pasan a ser una ventaja de adjudicación** — y la Instrucción 2/2026 del CGPJ español, que obliga al
> juez a usar sólo sistemas **facilitados por la administración**, señala exactamente ese mercado.

⚠️ **Riesgo de calendario, explícito:** la EUDI Wallet se anuncia para final de 2026 **pendiente de
actos de ejecución** de la Comisión, y las fuentes consultadas **discrepan** sobre ese plazo (una de
nov-2025 lo daba por vencido a final de 2025). Se diseña contra **PAdES**, que ya es estable, **no
contra la Wallet**, que no lo es.

## 🆕 P34 — **Gobernanza sobre adopción ya consumada** (APAC): el 94% que nadie controla

**Para quién:** despachos y departamentos legales en APAC, donde **94%** ya usa AI y la gobernanza
«no es universal». **No se vende capacidad: se vende evidencia de control.**

```
1. REGLA EXPLÍCITA     → judgment-compiler (MIT)   el abogado compila su criterio en playbook validado
                                                     => cumple el 1er principio del MinLaw de Singapur:
                                                        el profesional responde de TODO su producto
2. EJECUCIÓN ACOTADA   → el modelo aplica el playbook; no improvisa criterio
3. VERIFICACIÓN FUERA  → el control corre FUERA del agente (patrón legal-agent-workshop)
4. CITA COMPROBADA     → reconstrucción desde el documento fuente y comparación carácter a carácter
                           (patrón kancelaria-lex) + marcador permanente de procedencia OCR
5. JURISDICCIÓN        → legal-ai-skills (India/EE.UU./RU/Singapur) · legal-agent-skills (China, MIT)
6. EXPEDIENTE DE AUDITORÍA → qué regla, qué versión, qué fuente, quién firmó
```

**Variante India, y es un encaje literal:** los tribunales indios **ya** usan AI para **transcripción
en sala y traducción de sentencias**. Sobre ese mismo artefacto —el acta— operan los tres activos MIT
de deposición que este pase incorporó: `depo-summarizer` (**LLM local**, el acta no sale),
`DepoIndex` (índice por tema y testigo) y `deposition-contradiction-analysis` (contradicciones con
cita a línea). **Es el único caso de este pase en que un activo hallado con vocabulario procesal
estadounidense sirve directamente a un flujo público asiático** — y conviene no olvidar por qué se
encontró: porque se buscó `deposition`, palabra que esta KB no había consultado nunca.

## 🆕 P35 — **El censo de planos**: el control que este pase debió existir antes y hay que copiar a las doce industrias

Tres pases consecutivos encontraron activos **no buscando mejor, sino buscando otras palabras**: el
pase 6 en portugués, el pase 8 en el plano de la factura, el pase 9 en el de la prueba. El patrón es
siempre el mismo y por tanto es **automatizable**. Cuesta **cero llamadas de red**.

```bash
#!/bin/bash
# censo-de-planos.sh — ejecutar AL EMPEZAR cada pase, antes de cualquier búsqueda.
# Mide el VOCABULARIO DE LA PROPIA KB, no el ecosistema.
# Un 0 no significa "no existe": significa "NUNCA SE PREGUNTO".
for t in bates "load file" "legal hold" custodian "privilege log" deposition transcript \
         PAdES eIDAS notar apostille "chain of custody" docket PACER efiling \
         LEDES UTBMS IOLTA "trust account" conflicts calendaring "legal spend" \
         "entity management" UBO "beneficial owner" "registry filing" immigration ; do
  n=$(grep -rio "$t" --include='*.md' . | wc -l)
  [ "$n" -eq 0 ] && echo "PLANO NO CONSULTADO: $t"
done
```

**Y la lista de términos no se inventa: se extrae de los paréntesis de salvedad de la propia KB**
(regla del pase 8 — *una limitación anotada en un paréntesis es una consulta pendiente, no una nota
al pie*), más los **nombres de los artefactos** que el sector intercambia: formatos, identificadores,
registros y plazos.

> 🔑 **Y el criterio de interpretación, que es lo que convierte el censo en método (`G-L18`):** una
> vez obtenido el `total_count` de un término no consultado, hay **tres** diagnósticos y **tres**
> arreglos distintos:
>
> | `total_count` | Diagnóstico | Arreglo |
> |---|---|---|
> | **Un dígito** | sobre-restricción: se añadió un calificador redundante | **quitar** el calificador — `{estándar}` + `{artefacto}`, nunca + `{sector}` |
> | **Centenares, todo irrelevante** | **homónimo** en un dominio más ruidoso | **añadir** un sustantivo **del mismo plano** |
> | **Centenares y ningún calificador lo recupera** | término **inalcanzable** por el índice | buscar **por función, fuera de GitHub** |
>
> Casos medidos: `LEDES`→LED (109.739), `bates`→apellido (150), `PAdES`→«signature pad» (676),
> `privilege log`→escalada de privilegios (**902, irrecuperable**).

## 🆕 P36 — Gate de **nivel de encabezado de región** (amplía `G-L11`, que validaba filas y tablas pero no la jerarquía)

`G-L11` valida la **estructura de tabla**. Este pase encontró —y **también cometió**— un defecto que
`G-L11` no ve: un `###` al nivel de las regiones crea un ***bucket* de región fantasma**, que es
exactamente lo que el brief prohíbe («`region` es vocabulario CERRADO»). Dos casos en un pase: uno
heredado del pase 4 («PASE 4 — Brasil» como quinta región) y **dos introducidos por mí al escribir**.

```bash
#!/bin/bash
# region-gate.sh — ejecutar ANTES y DESPUES de editar intel/market.md
n=$(sed -n '/^## Opportunities by region/,/^## Hueco de producto transversal/p' intel/market.md \
    | grep -c '^### ')
echo "subsecciones de region: $n (debe ser 4)"
sed -n '/^## Opportunities by region/,/^## Hueco de producto transversal/p' intel/market.md \
  | grep '^### ' | grep -vE '^### (North America|EMEA|APAC|LATAM)$' \
  && { echo "FALLO: encabezado de region fuera del vocabulario cerrado"; exit 1; }
exit 0
```

> 🔑 **La regla general, y vale más que el script:** **todo control estructural se ejecuta DOS veces
> — antes de editar y después de editar.** El acto de escribir reintroduce el defecto que el control
> acababa de encontrar. Ya había ocurrido en el pase 6 (documentar el bug de la barra vertical en una
> celda **reprodujo** el bug) y volvió a ocurrir hoy. Un control que sólo corre al principio
> **audita el pasado y certifica mal el presente.**

---

## 🆕 P37 — Rastreo de **cambio normativo multiestatal** sobre infraestructura cívica (North America)

**El dolor, y está medido en esta KB desde el pase 6:** los *trackers* de legislación de AI de
EE. UU. **no se reconcilian entre sí** (29 estados con legislación y 1.561 proyectos en la sesión
2026, según rastreadores que dan cifras distintas). El comprador —legal ops corporativo, el mismo
del `P29`— no necesita otro resumen: necesita **saber qué cambió esta semana en los 50 estados y qué
obligación suya toca**.

**La infraestructura existe, es abierta y tuvo commits hoy.** Nadie la ha conectado a un registro de
obligaciones.

### Las piezas, con su licencia y el papel exacto

| Pieza | Licencia | Papel | Por qué esa y no otra |
|---|---|---|---|
| [`openstates/openstates-scrapers`](https://github.com/openstates/openstates-scrapers) | **GPL-3.0** | Ingesta: 50 estados + DC + PR, normalizados | 929★, **522 forks**, commit de hoy. No hay alternativa permisiva con esta cobertura |
| [`openstates/people`](https://github.com/openstates/people) | **CC0-1.0** | Legisladores, cargos, comisiones | **CC0 = dominio público.** Se copia al modelo propio sin condición alguna |
| [`unitedstates/congress`](https://github.com/unitedstates/congress) | **CC0-1.0** | Capa federal | Ídem. 228 forks |
| [`portable-genai/obligation-register-kit`](https://github.com/portable-genai/obligation-register-kit) | **Apache-2.0** | Fuente → **obligaciones atómicas** → políticas/controles/evidencia, en registro **versionado append-only** | Es la primitiva correcta y es permisiva. 0★: se adopta como librería, se audita antes |
| [`CatalaLang/catala`](https://github.com/CatalaLang/catala) | **Apache-2.0** | *(opcional)* Codificar la obligación cuando es calculable | Única base permisiva de ley-como-código |

### El cableado, y el orden importa

```
openstates-scrapers  ──►  bulk JSON  ──►  [FRONTERA DE PROCESO]  ──►  normalizador propio
   (GPL-3.0, servicio                                                  (tu licencia)
    separado, sin enlazar)                                                   │
                                                                             ▼
openstates/people + unitedstates/congress (CC0) ──────────────►  modelo de datos propio
                                                                             │
                                                                             ▼
                                            obligation-register-kit (Apache-2.0)
                                            · 1 obligación atómica = 1 fila versionada
                                            · cada fila lleva CITA LITERAL + URL de la fuente
                                                                             │
                              ┌──────────────────────────────────────────────┤
                              ▼                                              ▼
                   REGLAS DETERMINISTAS                            MODELO (sólo donde hay juicio)
                   · ¿cambió el texto? (diff)                      · clasificar la materia
                   · ¿cambió el estado del proyecto?               · proponer a qué control mapea
                   · ¿venció un plazo?                             · DEBE citar la fila
                              └──────────────────────────────┬───────────────┘
                                                             ▼
                                              VERIFICADOR: descarta toda salida
                                              cuya cita no se compruebe contra el bulk
                                                             ▼
                                              COLA HUMANA (legal ops aprueba el mapeo)
                                                             ▼
                                              registro append-only + alerta por obligación
```

### 🔴 La decisión de arquitectura que hay que tomar el primer día: **la frontera GPL**

`openstates-scrapers` es **GPL-3.0** y es la única pieza con esa cobertura. La forma de usarla sin
contaminar el entregable **no es un truco de licencia, es una frontera de proceso**: se despliega
**como servicio separado, sin modificar y sin enlazar**, y se consume **su salida de datos**. Los
datos que produce **no son obra derivada del scraper** — y además las dos piezas de datos
(`people`, `congress`) ya son **CC0**. ⇒ **Lo que se entrega al cliente es el normalizador, el
registro de obligaciones y la capa agéntica; lo GPL se despliega, no se vende.** Si el cliente
exige no tener GPL ni en despliegue, la alternativa es pagar la cobertura a un proveedor de datos:
**es una decisión de coste, no de ingeniería**, y conviene ponerla por escrito en la propuesta.

> ⚠️ **Y el control que esta KB aprendió en el pase 8 y aquí vuelve a aplicar:** la revisión por LLM
> **en lote es inconsistente** (el mismo defecto se marca en la entrada 3 y pasa en la 47). Por eso
> el diff textual, el cambio de estado y el vencimiento de plazo son **reglas deterministas** y el
> modelo sólo ve lo que requiere juicio. **Reglas primero, modelo después.**

---

## 🆕 P38 — **Legislación como código** para un país LATAM: las dos arquitecturas, y la licencia decide

**El hueco, medido y resistente al vocabulario** (a diferencia del de activos, que era un artefacto —
ver `G-L22`): **no existe ningún modelo de legislación como código de ningún país latinoamericano.**
Hay Francia, EE. UU., Nueva Zelanda y Senegal. Seis consultas, incluida una en español, devuelven
**0**. La causa es institucional, no técnica: en Francia es un *commun numérique* con apoyo estatal.

### Dos caminos, y **no** son equivalentes

| | **Camino A — contribuir al común** | **Camino B — producto propio** |
|---|---|---|
| Base | [`openfisca/country-template`](https://github.com/openfisca/country-template) + [`openfisca-core`](https://github.com/openfisca/openfisca-core) | [`CatalaLang/catala`](https://github.com/CatalaLang/catala) |
| Licencia | 🔴 **AGPL-3.0** — copyleft de **red** | **Apache-2.0** — empotrable sin condiciones |
| Qué se obtiene | `openfisca-mx` / `openfisca-br` público, ecosistema y referencias (PolicyEngine tiene **224 forks**) | Especificación ejecutable **anotada contra el texto legal**, con *default logic* para la excepción |
| Qué NO se obtiene | **Activo propietario**: exponerlo como servicio arrastra la obligación de fuente | Ecosistema: hay que construir el motor y las pruebas |
| Cuándo elegirlo | Cliente **público**, o posicionamiento regional (ver abajo) | Cliente **privado** que necesita el cálculo dentro de su producto |

### Por qué el camino A **no** es una concesión

Lo medido en `verticals/solutions.md` aplica aquí entero: **en este plano el comprador natural es
público, y para un comprador público el copyleft es argumento de venta** —garantiza que el Estado no
queda capturado por el proveedor—. Un `openfisca-mx` publicado es **la carta de presentación más
barata que existe** para entrar en un ministerio de hacienda o una agencia tributaria de la región,
y el margen está en la implantación, la calidad del modelo y la capa agéntica. **El reflejo de
«evitar AGPL» viene del producto SaaS y aquí se aplica al revés.**

### Receta del camino A, en orden

1. **Elegir un cuerpo normativo acotado y calculable** — no «el código fiscal»: un beneficio, una
   retención, un tramo. Debe tener fórmula y casos reales publicados.
2. `openfisca/country-template` como esqueleto; **un commit por artículo**, con el `urn:lex` o la
   referencia oficial en el mensaje del commit. Eso hace el modelo auditable por un jurista que no
   lee Python.
3. **La fuente del texto, por país** (todas verificadas en este pase): México
   [`dof-rag`](https://github.com/CodeandoGuadalajara/dof-rag) (**MIT**) · Brasil
   [`lexml-parser-projeto-lei`](https://github.com/lexml/lexml-parser-projeto-lei) (GPL-2.0,
   **oficial del Senado**) y [`dou-collector`](https://github.com/LibreCodeCoop/dou-collector)
   (**MIT**, ⚠️ dormante) · Chile [`lex-chile-mcp`](https://github.com/alvarosdev/lex-chile-mcp)
   (**MIT**) · Argentina [`InfoLeg-MCP`](https://github.com/ejaircastillo/InfoLeg-MCP) y
   [`notarum`](https://github.com/diegoparras/notarum) (**MIT** ambos).
4. **El papel del modelo es asistir la anotación, no escribir la regla.** Propone la fórmula a
   partir del artículo; **el jurista la acepta o la rechaza**; el modelo genera además los casos de
   prueba, que el jurista revisa. La regla publicada **siempre lleva firma humana**.
5. **Validación cruzada obligatoria:** cada regla contra casos reales ya resueltos por la
   administración. Una regla sin caso de prueba **no se publica**.

⚠️ **Y la salvedad que convierte esto en un proyecto y no en un demo:** `BetterRules/openfisca-aotearoa`
(45★, 23 forks, la referencia mundial) está **dormante desde 2025-03-13**. **Un modelo de país no se
mantiene solo**, y sin compromiso institucional de mantenimiento el entregable envejece hasta ser
engañoso — una regla derogada que sigue calculando es peor que no tener la regla.

---

## 🆕 P39 — **Cita normativa verificable por construcción** (EMEA): el identificador hace el trabajo del verificador

Esta KB lleva nueve pases tratando la verificación de cita como un **control posterior**: generar y
luego comprobar. En la UE eso es innecesario, porque **la fuente devuelve un identificador
persistente con cada respuesta** y el identificador es comprobable sin el modelo.

### Piezas, todas verificadas en este pase

| Pieza | Licencia | Papel |
|---|---|---|
| [`elconcept/mcp-eu-sparql`](https://github.com/elconcept/mcp-eu-sparql) | **MIT (1.082 B)** | MCP sobre el SPARQL de la Oficina de Publicaciones; **devuelve CELEX y ECLI en cada cita**. 57k+ sentencias del TJUE |
| [`cyanheads/eur-lex-mcp-server`](https://github.com/cyanheads/eur-lex-mcp-server) | **Apache-2.0** | MCP de EUR-Lex + travesía del grafo **CELLAR** + resolución de conceptos **EuroVoc**. **Sin API key**; endpoint sobreescribible |
| [`tseidl/eurlex-builder`](https://github.com/tseidl/eurlex-builder) | **MIT** | CLI: construye el *dataset* y lo enriquece con **ELI**, fechas de adopción y descriptores EuroVoc |
| [`maastrichtlawtech/cellar-extractor`](https://github.com/maastrichtlawtech/cellar-extractor) | **Apache-2.0** | Metadatos de jurisprudencia en bloque, para la línea base y la evaluación |

**Las cuatro son permisivas y el endpoint es gratuito y sin clave** (`publications.europa.eu/webapi/rdf/sparql`).

### El cableado

```
pregunta ──► MCP (mcp-eu-sparql | eur-lex-mcp-server)
                 │  devuelve: texto + CELEX + ECLI + ELI
                 ▼
         el modelo redacta, y CADA afirmación arrastra su CELEX/ECLI
                 ▼
         VERIFICADOR DETERMINISTA (sin modelo, sin red salvo al endpoint oficial):
           1. ¿el CELEX/ECLI resuelve en CELLAR?        → si no: se descarta la afirmación
           2. ¿el pasaje citado aparece en ese documento? → si no: se descarta
           3. ¿la versión es la vigente a la fecha?       → si no: se marca «histórica»
                 ▼
         sólo lo que pasa los tres controles llega al jurista
```

> 🔑 **La diferencia con `P10`, y es la razón de ser de este patrón:** `P10` verifica una cita
> **después** de que el modelo la escribe, y por eso tiene que resolver el problema difícil de
> *localizar* la fuente. Aquí la fuente **viene con su identificador desde el origen**, así que el
> verificador sólo **resuelve un identificador** — una operación determinista, barata y sin
> ambigüedad. ⇒ **Donde exista un identificador persistente oficial, el patrón correcto es
> arrastrarlo, no reconstruirlo.** Equivalentes a usar: `urn:lex` (Brasil, vía LexML, ya en la KB),
> **ECLI** (jurisprudencia europea), **ELI** (legislación europea y nacional), **CELEX** (UE).
> Donde **no** exista identificador persistente, `P10` sigue siendo el patrón — y esa es la
> situación de la mayoría de LATAM y APAC.

### Y para qué se vende en EMEA

El pase 8 midió la demanda: **61 % de adopción *in-house* europea** (la más alta del mundo), **56 %
usando herramientas genéricas** y **sólo 14 % con AI legal especializada implantada** — es decir,
cuatro de cada cinco usuarios **no pueden documentar nada**, justo donde el AI Act exige documentar.
Este patrón produce **el rastro documental** (identificador por afirmación, verificación
determinista registrada, descartes contados) con **cuatro dependencias permisivas y coste de fuente
cero**.

---

## 🆕 P40 — Ingesta de un **cuerpo normativo completo** a Akoma Ntoso (la base de P37–P39)

Los tres patrones anteriores asumen que el texto ya está estructurado. Cuando no lo está —el caso
normal fuera de la UE y EE. UU.— esto es lo que hay, con la advertencia de licencia por delante.

| Pieza | Licencia | Papel | Advertencia |
|---|---|---|---|
| [`TBI-AI-Incubator/codify`](https://github.com/TBI-AI-Incubator/codify) | **Apache-2.0** | PDF/texto/XML → Akoma Ntoso: adquisición, transcripción, **estructuración por anclas**, recuperación, comparación | Creado 2026-09-18, 15★. **Lo más nuevo y lo único permisivo de extremo a extremo.** Requiere Python ≥3.12 |
| [`laws-africa/bluebell`](https://github.com/laws-africa/bluebell) | 🔴 GPL-3.0 | Parser AN3: garantiza salida **estructuralmente válida** con cualquier entrada | Copyleft fuerte ⇒ **frontera de proceso**, igual que en `P37` |
| [`laws-africa/cobalt`](https://github.com/laws-africa/cobalt) | 🔴 LGPL-3.0 (*stub* 633 B) | **Validación** contra el esquema AN 3.0 | LGPL es enlazable, **pero el texto de la licencia no está en el repo** ⇒ resolver con el mantenedor antes de enlazar |
| [`laws-africa/slaw`](https://github.com/laws-africa/slaw) | **MIT** | Parser AN3 en Ruby | ⚠️ **ARCHIVADO** 2022-06-28. **El único permisivo del stack**: referencia de API y base de fork |
| [`oasis-open/legaldocml-akomantoso`](https://github.com/oasis-open/legaldocml-akomantoso) | **CC-BY-2.0** | **El esquema XSD normativo** | **Es un documento, no código**: se implementa contra él, no se enlaza |
| [`SenatoDellaRepubblica/AkomaNtosoBulkData`](https://github.com/SenatoDellaRepubblica/AkomaNtosoBulkData) | CC-BY-4.0 | **Corpus oficial de referencia** para probar el pipeline | Senado italiano, repo de 2016 con commit de hoy. **La mejor verdad-terreno gratuita que existe** |

### El orden, y el control que lo hace defendible

1. **Validar antes de confiar:** todo lo que salga del pipeline pasa por validación de esquema
   (`cobalt`, o un validador propio contra el XSD de OASIS). Un AN inválido que *parece* válido
   envenena los tres patrones anteriores.
2. **Probar contra el corpus italiano primero.** Es AN oficial, masivo y gratuito: si el pipeline no
   reproduce la estructura de un acto del Senado italiano, no está listo para el cuerpo del cliente.
3. **La estructura es juicio jurídico, no formato.** Qué es artículo, parágrafo, inciso o anexo
   **lo decide la tradición jurídica del país** (ver `editor-articulacao`, de la Asamblea de Minas
   Gerais, para la brasileña). El modelo propone la jerarquía; **un jurista local la aprueba** antes
   de que se consolide.
4. **Cada nodo lleva su identificador persistente** desde el primer día (`urn:lex`, ELI, o el que
   use la jurisdicción). Añadirlo después obliga a reprocesar todo, y es lo que hace posible `P39`.

> ⚠️ **El activo que NO se usa aquí, y el motivo:** [`hendrillara/akoma`](https://github.com/hendrillara/akoma)
> (legislación federal brasileña por artículo) aparece en los buscadores descrito como **MIT**. Su
> `LICENSE` son **6.732 B** titulados **«Akoma Noncommercial and Commercial Licence 1.0»** —
> licencia bespoke con frontera comercial. **No entra en ningún entregable.** Es el caso `G-L20`.

## 🆕 P41 — **Acta oral soberana**: el audio de la audiencia no sale de la institución, y sale `página:línea`

**Problema que resuelve.** El Estado autorizó grabar y no financió transcribir (North America), la
judicatura ya transcribe pero manda el audio a una nube ajena (Chile) o no (Argentina), y el
artefacto que el litigio consume —**texto paginado y citable**— no lo emite ninguna pieza del stack.

**Arquitectura, reutilizando la regla del pase 8 «el modelo lee, las reglas deciden»:**

1. **Captura e ingesta.** [hwdsl2/scribecrate](https://github.com/hwdsl2/scribecrate) (MIT, 2.304 B)
   como servidor: **offline por diseño**, modelos en caché, Docker CPU o CUDA. En sala sin red,
   [ggml-org/whisper.cpp](https://github.com/ggml-org/whisper.cpp) (MIT) o
   [k2-fsa/sherpa-onnx](https://github.com/k2-fsa/sherpa-onnx) (Apache-2.0) embarcados.
2. **ASR.** [SYSTRAN/faster-whisper](https://github.com/SYSTRAN/faster-whisper) (MIT) para lote;
   [QuentinFuxa/WhisperLiveKit](https://github.com/QuentinFuxa/WhisperLiveKit) (Apache-2.0) si se
   quiere texto en vivo en estrados. ⛔ **No `moonshine` si el idioma es español** (ver `P44`).
3. **Atribución de locutor.** [pyannote/pyannote-audio](https://github.com/pyannote/pyannote-audio)
   (MIT, pesos CC-BY-4.0) o [BUTSpeechFIT/DiariZen](https://github.com/BUTSpeechFIT/DiariZen) (MIT)
   si los pesos con registro previo son un problema de aprovisionamiento. En una audiencia multiparte
   **quién habla es el dato jurídico**, no un adorno.
4. **Anclaje temporal.** [m-bain/whisperX](https://github.com/m-bain/whisperX) (BSD-2) o
   [MahmoudAshraf97/ctc-forced-aligner](https://github.com/MahmoudAshraf97/ctc-forced-aligner)
   (BSD-2) para `timestamp` por palabra ⇒ **toda línea del acta apunta al segundo exacto del audio**.
   ⛔ **No `whisper-timestamped`: es AGPL-3.0.**
5. **🟢 Paginador determinista — ESTO ES EL CÓDIGO A ESCRIBIR, no hay repo.** 25 líneas por página,
   numeración consecutiva, índice `página:línea`, plantilla del foro. **Determinista y reproducible
   al carácter; sin modelo dentro.** Es la pieza que convierte el stack en entregable (`T-P11-6`).
6. **Anonimización, si el foro la exige.**
   [data-privacy-stack/presidio](https://github.com/data-privacy-stack/presidio) (MIT) sobre el
   **texto**, nunca sobre la voz: la síntesis de voz **mete el sistema en el Art. 50 del Reglamento
   UE de AI** (ver `P43`).
7. **Gate de certificación humana.** El informe de `P42` adjunto, y **una persona certifica**. No es
   opcional ni es prudencia: es la condición expresa del *white paper* del Tribunal Supremo de India
   y la práctica declarada en India, y es lo que hace aceptable el récord.

**Entregables:** el acta paginada, el `JSON` con `timestamp` por palabra y locutor, el informe de
exactitud, y el audio original con su hash. **Coste de licencia del stack: cero.**

---

## 🆕 P42 — **Informe de exactitud del acta**: el entregable que nadie vende y que decide la compra

**Por qué existe.** `T-P11-2`: ningún proveedor publica su WER sobre audio judicial. Un tribunal no
compra «buena transcripción», compra **récord defendible**. Si la exactitud no está medida, la
objeción en sala es libre.

**Receta, todo permisivo y verificado:**

1. **Referencia humana** sobre una muestra estratificada: por **idioma, acento, rol procesal**
   (juez, letrado, testigo, intérprete) y **condición acústica** (micrófono de estrados vs. sala vs.
   videoconferencia). La estratificación es el método; sin ella el número agregado engaña.
2. **WER palabra a palabra** con [revdotcom/fstalign](https://github.com/revdotcom/fstalign)
   (Apache-2.0) — alineación por transductores finitos, de una empresa de transcripción.
   Segunda opinión con [jitsi/jiwer](https://github.com/jitsi/jiwer) (Apache-2.0).
3. **DER por locutor** con [pyannote/pyannote-metrics](https://github.com/pyannote/pyannote-metrics)
   (MIT) y contraste independiente con [nryant/dscore](https://github.com/nryant/dscore) (BSD-2).
   **Separar WER de DER es obligatorio:** un acta con 2% de WER y locutores intercambiados es
   **inservible** y el WER no lo ve.
4. **Gate con umbral y cola humana selectiva.** Por debajo del umbral, el segmento va a revisión
   humana; por encima, pasa. **La persona revisa segmentos, no el acta entera** — es lo que hace
   viable el volumen.
5. **Línea base del cliente, nunca cifra de folleto.** Mismo criterio que el pase 8 impuso a los
   ahorros de facturación: se mide contra **el tiempo y el coste actuales del propio tribunal o
   despacho**.

> **Error que esta receta previene, documentado en esta KB.** `billing-lint` (pase 8) midió que
> **la revisión por LLM en lote es inconsistente**: «el mismo defecto se marca en la entrada 3 y pasa
> callado en la 47». En transcripción el efecto es el mismo y peor: **el error que pasa en el minuto
> 47 entra en el récord oficial.** Reglas y métricas deterministas primero; el modelo sólo donde cabe
> un juicio.

---

## 🆕 P43 — **Expediente de clasificación de riesgo** (EMEA): el mismo software, dos clases según quién lo despliega

⚠️ **Fuente:** `eur-lex.europa.eu` no resuelve desde esta sesión. Basado en el *AI Act Service Desk*
de la Comisión y fuentes secundarias de práctica. **Verificar literalidad en el Diario Oficial antes
de entregar.**

**El árbol de decisión, y es el entregable:**

1. **¿Quién despliega?**
   - **Un tribunal** ⇒ zona **no resuelta**. El Anexo III.8(a) cubre asistir a la autoridad judicial
     a *investigar e interpretar hechos y Derecho*; la transcripción **no es eso**. El Considerando 61
     excluye **actividades administrativas accesorias**, y la lista del *Service Desk*
     (anonimización/pseudonimización de resoluciones y documentos, comunicación interna, verificación
     de tasas) **no menciona la transcripción**. ⇒ **Se documenta la posición, no se asume.**
   - **Un despacho o una parte** ⇒ **fuera del ámbito de 8(a)**: no actúa por cuenta de una autoridad
     judicial. **Vía de entrada comercial sin carga de conformidad de alto riesgo**, y es la misma
     inversión de comprador que `P29` encontró en la factura.
2. **¿Genera contenido sintético?** La transcripción **consume audio real y emite texto: NO**.
   El marcado legible por máquina del **Art. 50(2) vence el 2026-12-02** y **este diseño queda
   fuera**. ⛔ **Entra en ámbito si se añade** lectura por voz sintética (TTS) o **anonimización de la
   voz del testigo por síntesis**. ⇒ **Decisión de arquitectura con consecuencia regulatoria: el
   anonimizado se hace sobre el texto (`P41` paso 6), no sobre la voz.**
3. **¿Es penal?** Entonces entra la **Directiva 2010/64/UE** (derecho a interpretación y traducción):
   interpretación «sin demora» y **deber de confidencialidad**. ⚠️ Está escrita para intérpretes
   **humanos**, así que aplicarla a un sistema es **inferencia, no regla**. Operativamente fija el
   estándar contra el que se comparará el sistema, y es **la razón técnica por la que el audio penal
   europeo se procesa en local**.
4. **Apoyo doctrinal concurrente, de otra jurisdicción:** la **Academia Judicial de Colombia**
   (abril 2026) clasifica la transcripción como **apoyo administrativo, el más bajo de tres niveles de
   intensidad decisoria**. **No vinculante en la UE**, pero es doctrina concurrente e independiente
   para el mismo encuadre, y en un expediente de clasificación eso **se cita**.

**Entregable:** el dossier de clasificación, el registro de decisiones de arquitectura que lo
sostienen (local, sin TTS, anonimización sobre texto) y el informe de `P42` como evidencia de
diligencia. **Alto riesgo diferido a 2027/2028** ⇒ **ventana para dejar el expediente hecho antes de
que obligue.**

---

## 🆕 P44 — **Auditoría de licencia por idioma** (la receta que `T-P11-1` obliga a escribir, y aplica a las doce industrias)

**El fallo que previene, medido hoy.** `moonshine-ai/moonshine`: 11.598★, el buscador y los
comparadores lo presentan como MIT, su `LICENSE` son **14.180 B** y empieza por un **reparto**. El
código es MIT, los modelos *streaming* y todos los de inglés son MIT, y **español (Base), árabe,
japonés, coreano, mandarín, ucraniano y vietnamita** quedan bajo licencia **no comercial por encima
de USD 1 M de facturación anual**. ⇒ **Permisivo en Norteamérica, no utilizable en LATAM, España,
Japón o Corea.**

**Procedimiento, cinco sondas:**

1. **La unidad de auditoría es el artefacto que se carga en producción**, no el repositorio: el
   fichero de pesos, para el idioma concreto del despliegue.
2. **Leer el `LICENSE` entero, no la cabecera.** Un fichero muy por encima de la banda
   (MIT 1.052–1.183 B; Apache-2.0 ~10.1–11.5 kB; AGPL 34.523 B) **es un reparto o un compuesto**.
   14.180 B no es ninguna licencia conocida ⇒ leer.
3. **Buscar el eje de la excepción**, que puede no ser técnico: por **idioma**, por **facturación**,
   por **directorio** (el *carve-out* de `Extras` en `bullet3`, KB de gaming), por **marca**
   (`InvoicePlane`, pase 8) o por **tercero obligatorio** (la EULA de `cuRobo` en `IsaacLab`).
4. **Separar concesión de código y concesión de pesos.** `pyannote-audio`: código **MIT**, pesos
   `community-1` **CC-BY-4.0**. Son **dos lecturas**, y en la capa de modelos es la norma.
5. **Registrar el sustituto antes de necesitarlo.** Para español sin restricción, verificado:
   `whisper` (MIT), `faster-whisper` (MIT), `sherpa-onnx` (Apache-2.0), `vosk-api` (Apache-2.0).

> **Copiar a las once KBs restantes.** Donde haya pesos por idioma o por región —voz, traducción,
> OCR, TTS— **la licencia puede variar con el mercado del engagement**. Una auditoría hecha en
> Norteamérica **no vale** para la propuesta de LATAM, y es el tipo de defecto que no aparece hasta
> la due diligence del cliente.

## 🆕 P45 — Puerta de **renovaciones y anualidades**: el único plano de esta KB donde el fallo es irreversible

**Problema.** Una anualidad o una renovación de marca olvidada **abandona el derecho de forma
definitiva** en la mayoría de jurisdicciones: no hay restitución ni recurso, y el activo que caduca
es normalmente el más caro de la cartera. El censo de este pase midió la herramienta abierta
disponible para eso: `patent annuity renewal deadline` ⇒ **1 repo, sin licencia**.

**Lo que NO se hace.** Forkear [`jjdejong/phpip`](https://github.com/jjdejong/phpip) (GPL-3.0). Trae
el calendario de renovaciones resuelto y es la opción que *parece* ahorrar seis meses; arrastra
GPL-3.0 al entregable comercial. Se despliega tal cual como sistema de registro del cliente y **se
lee como especificación funcional**: su modelo de datos de plazos es el mejor documento de requisitos
que existe en abierto.

**Receta, con la regla `MODELS READ, RULES DECIDE` del `P29`:**

1. **Estado oficial, de la oficina, nunca de un agregador:**
   [`patent-dev/uspto-odp`](https://github.com/patent-dev/uspto-odp) (MIT) ·
   [`patent-dev/epo-ops`](https://github.com/patent-dev/epo-ops) (MIT) ·
   [`patent-dev/dpma-connect-plus`](https://github.com/patent-dev/dpma-connect-plus) (MIT) ·
   [`chrisryugj/korean-patent-mcp`](https://github.com/chrisryugj/korean-patent-mcp) (MIT) ·
   [`milaniseb12-png/inpi-marcas-mcp-server`](https://github.com/milaniseb12-png/inpi-marcas-mcp-server) (MIT).
2. **Backfill histórico** con [`patent-dev/epo-bdds`](https://github.com/patent-dev/epo-bdds) y
   [`patent-dev/bulk-file-loader`](https://github.com/patent-dev/bulk-file-loader) (MIT los dos).
   Nunca raspando Espacenet: los seis raspadores que existen son de 0–1★ y sin licencia.
3. **Tabla de significados** —el paso que se salta todo el mundo—:
   [`patent-dev/kind-codes`](https://github.com/patent-dev/kind-codes) (MIT) traduce el código *kind*
   del documento a su posición en el ciclo de vida, que es lo que determina **qué plazo corre**.
4. **Escalera de plazos determinista.** Aritmética de fechas en código versionado, con prueba de
   regresión por jurisdicción y reproducible al día. **Cero modelo en este paso.**
5. **El modelo, solo en la última milla:** redactar el aviso legible para el cliente y convertir la
   prosa de un dictamen de oficina en tareas con fecha — cada una **citando el párrafo** del que
   sale, y un verificador que descarta la tarea cuya cita no se comprueba.
6. **Doble control de caducidad:** el sistema avisa, y además **reconcilia contra el estado publicado
   por la oficina** tras la fecha. El fallo que mata no es «no avisé», es «avisé y nadie lo hizo».

**Por qué se vende.** Es el único entregable de esta KB cuyo valor no se mide en horas ahorradas sino
en **un activo que no se pierde**. Y la contraparte compradora no es el despacho: es el departamento
de PI corporativo, que es donde ya está la cartera de Globant (mismo reencuadre de comprador que el
`P29`).

## 🆕 P46 — Búsqueda de estado de la técnica **con informe de exactitud**, no con promesa

**Problema.** Nadie publica su exactitud. El pase 11 lo midió en transcripción (`T-P11-2`: «nadie
vende exactitud certificada») y aquí se repite: el único banco agéntico de estado de la técnica que
existe, [`AIforIP/PatEx-Gym`](https://github.com/AIforIP/PatEx-Gym) (13★), **no tiene licencia**.

**Receta:**

1. **Recuperación:** [`pqaidevteam/pqai`](https://github.com/pqaidevteam/pqai) (MIT) como núcleo
   semántico. ⚠️ Sus siete microservicios llevan dormidos desde 2022–2023: **se forkea la flota
   completa y se asume mantenimiento**, no se declara dependencia.
2. **Fuentes:** [`ip-tools/python-epo-ops-client`](https://github.com/ip-tools/python-epo-ops-client)
   (Apache-2.0, vivo) para EPO OPS;
   [`PatentsView/PatentsView-API`](https://github.com/PatentsView/PatentsView-API) (BSD-2) y
   [`ropensci/patentsview`](https://github.com/ropensci/patentsview) (MIT) para bibliografía y
   cesionarios US.
3. **Estructura:**
   [`volfpeter/uspto-patent-citation-graph`](https://github.com/volfpeter/uspto-patent-citation-graph)
   (MIT) — la citación es la señal de relevancia que el examinador ya usa.
4. **El entregable que falta:** `recall@k` sobre las citas que el examinador **efectivamente** opuso
   en expedientes ya resueltos. Es un banco de pruebas que se construye con datos públicos del propio
   USPTO, y **`PatEx-Gym` se lee como referencia de diseño, no se forkea** (sin licencia).
5. `AIforIP/PatEx-Gym` y `smcronin/ai-language-patent-applications` (MIT, paquete de réplica) se citan
   como literatura, no como dependencias.

**Regla:** no se promete «encontramos más estado de la técnica». Se entrega **la medida contra la
línea base del cliente**, igual que en `P29` con los ahorros de facturación.

## 🆕 P47 — Cartera multi-oficina **solo con fuentes oficiales** (nueve registros, todos permisivos)

Ocho oficinas y nueve clientes MIT/Apache verificados hoy. Es el patrón «MCP de fuentes oficiales»
(`intel/trends.md` nº 13) aplicado a PI, y la plaza vacía ya no es LATAM entera:

| Registro | Cliente permisivo | Licencia | Hueco |
|---|---|---|---|
| USPTO (patentes y expediente) | `patent-dev/uspto-odp`, `smcronin/uspto-cli`, `DunlapCoddingPC/pyUSPTO` | MIT | — |
| EPO / Espacenet | `patent-dev/epo-ops`, `ip-tools/python-epo-ops-client`, `navisbio/OPS-patent-search-mcp` | MIT / Apache-2.0 | — |
| DPMA (Alemania) | `patent-dev/dpma-connect-plus` | MIT | 2★, un solo mantenedor |
| EUIPO (marcas UE) | `anseljh/euipo-tm-client` | MIT | **1★.** Toda la capa de marca EMEA cuelga de un repo |
| KIPRIS (Corea) | `chrisryugj/korean-patent-mcp`, `ChloePark85/kipris-cli` | MIT / **MIT-0** | — |
| JPO (Japón) | `kitepon/IP-MCP` | MIT | 0★; `JPO patent japan api` devuelve **total 1** |
| INPI (Brasil) | `milaniseb12-png/inpi-marcas-mcp-server`, `mcp-dir/inpi_patentes-mcp` | MIT | 0★ y 0 forks los dos |
| ONAPI (R. Dominicana) | `CarlsRemy/onapi-utils` | MIT | 0★. Único activo del Caribe |
| CNIPA (China) | `faruheaisha/cnipa-patent-kit`, `roy-tian/cn-patent-ipc` | MIT | 2★ y 0★ |
| **IMPI (México)** | **ninguno** | — | **Hueco medido: `IMPI mexico marcas` ⇒ 2 resultados, 0★, sin licencia** |
| **CGPDTM (India)** | **ninguno permisivo encontrado** | — | Hueco medido |

**Regla de arquitectura:** un adaptador por oficina detrás de una interfaz común, y el **estado
canónico siempre el de la oficina**. Las 3 ó 4 oficinas que faltan se construyen con el mismo patrón
—es el trabajo más pequeño y mejor acotado de todo este plano— y son **entregables reutilizables en
todos los engagements de la región**.

## 🆕 P48 — `ST.96` como contrato de integración: es una **construcción**, y el alcance está medido

**Honestidad primero:** no existe implementación abierta de ST.96. `wipo xml schema patent trademark`
⇒ `total_count` **0**; `ST96` ⇒ 9 repos, todos de prácticas universitarias. Esto **no es un patrón de
composición: es un proyecto**, y el valor de haberlo medido es que el alcance deja de ser una
incógnita.

**Lo que hay para empezar:**

- Los **esquemas oficiales de WIPO, ST.96 v9.0**, aprobados por el *XML4IP Task Force* el
  **2025-04-01**, publicados en ZIP (normal y *flattened*), con seis familias de componentes:
  comunes, patente, marca, diseño, indicación geográfica y copyright.
- **ST.26** (listados de secuencias, obligatorio en PCT) tiene **una** implementación permisiva de la
  que partir: [`angela-125/ST26_sequence-xml-generator`](https://github.com/angela-125/ST26_sequence-xml-generator) (MIT).
- Las implementaciones de oficina (el USPTO publica esquemas propios **basados** en componentes
  ST.96) sirven de referencia de cómo se restringe el estándar en la práctica.

**Alcance recomendado:** **no** se implementa ST.96 completo. Se tipa el **subconjunto** de las
familias que el cliente realmente presenta, con validación contra el XSD oficial y una prueba por
cada campo que su oficina exija. Y se consulta por el **sustantivo del artefacto**, nunca por el
nombre del estándar — ver `T-P12-1`: `ST.96` devuelve 2.683 resultados de pantallas OLED.

## 🆕 P49 — La capa de **redacción** ya está resuelta, es MIT, y es de APAC

El hallazgo que más acorta un engagement: mientras Occidente debate si se puede redactar con AI,
APAC publicó las plantillas bajo MIT y con tracción real (65–216★ en repos de semanas o meses).

**Composición, con enrutador por jurisdicción:**

1. **Memoria y reivindicaciones:**
   [`RobThePCGuy/Claude-Patent-Creator`](https://github.com/RobThePCGuy/Claude-Patent-Creator)
   (MIT, 216★, 35 forks) como base general.
2. **Por jurisdicción:** [`lsj4232/KR_PATENT_SKILL`](https://github.com/lsj4232/KR_PATENT_SKILL)
   (MIT, 67★) para Corea · [`handsomeZR-netizen/cn-patent-drafter`](https://github.com/handsomeZR-netizen/cn-patent-drafter)
   (MIT, 65★) para China · [`ThomasMoreAI/legal-skills-open`](https://github.com/ThomasMoreAI/legal-skills-open)
   (Apache-2.0, 143★, 39 jurisdicciones) como marco de *skills*.
3. **Dibujos:** [`PisenAILab/china-patent-figure-skill`](https://github.com/PisenAILab/china-patent-figure-skill)
   (MIT, 100★) — conformidad formal de figuras CNIPA, la causa de objeción más tonta y más frecuente.
4. **Dos puertas obligatorias antes de que salga nada:**
   - **Inventoría:** solo personas naturales (USPTO 2025-11-28; igual en LATAM y en la línea DABUS).
     El expediente registra **qué aportó la persona y qué la herramienta, por reivindicación y con
     fecha** — el mismo rastro que piden la ABA 512 y el EU AI Act (ver `intel/trends.md` H).
   - **Responsabilidad de contenido:** la EPO lo dice expresamente en las Guidelines 2026 (Sección 5
     del Prólogo) — la parte responde del contenido **se haya usado AI o no**. La revisión humana no
     es una buena práctica: es el régimen de responsabilidad.
5. **Clasificación CPC/IPC:** `roy-tian/cn-patent-ipc` (MIT) y `NICTA/t3as-pat-clas` (GPL-3.0, solo
   lectura). ⚠️ Capa pobre: `CPC IPC patent classification` ⇒ **total 4**.

---

## 🆕 P50 — Puerta de admisión del cliente, auditable y redistribuible

**Problema que resuelve**: en Reino Unido, **dos de cada tres multas de la SRA** incluyen fallos de
políticas, controles y procedimientos. En Australia el art. **26P** exige un programa AML/CTF
documentado y aprobado **antes** de prestar un servicio designado. En ambos casos lo que se
sanciona es **no poder demostrar el procedimiento**, no el blanqueo.

**Todas las piezas son permisivas y están vivas (medidas 2026-11-25).**

```
1. LISTAS (dato público, redistribuible)
   kamlon10/Sanctions-Screening-Public-Project  MIT
   └─ descarga y consolida OFAC SDN + ONU + UE + HMT(RU) → SQLite local
      (+ adaptador propio por país: UIF-MX, COAF-BR, DFAT-AU → ver P52)

2. NORMALIZACIÓN  (antes de cotejar, nunca después)
   opensanctions/rigour        MIT  ← nombres, direcciones, identificadores fiscales
   opensanctions/countrynames  MIT  ← país en cualquier idioma → ISO
   ⚠️ NO usar opensanctions/fingerprints (149★ pero UNMAINTAINED desde 2025-05)

3. COTEJO Y RESOLUCIÓN
   opensanctions/followthemoney  MIT  ← la ontología de entidades
   opensanctions/nomenklatura    MIT  ← resolución + linaje: qué fuente afirmó qué y cuándo
   opensanctions/yente           MIT  ← API de cotejo, autoalojada en el perímetro del despacho

4. TITULARIDAD REAL Y ESTRUCTURA
   StephenAbbott/opencheck            MIT  ← LEI → 74 fuentes corporativas → BODS v0.4
   openownership/data-standard        esquema Apache-2.0  ← BODS v0.4 como formato de salida
   GLEIF API                          datos CC0-1.0, gratuita y sin autenticación
   Sociovestix/lenu                   CC0-1.0  ← forma jurídica (ELF) desde el nombre

5. REGLAS DETERMINISTAS
   opensource-finance/osprey     Apache-2.0  ← reglas en CEL, versionables en git
                                 12 reglas de arranque inspiradas en FATF

6. COLA HUMANA (sólo lo que requiere juicio)
   tazama-lf/case-management-system  Apache-2.0 (Linux Foundation)
   └─ estados: abierto → en revisión → confirmado/descartado/escalado

7. CONOCIMIENTO NORMATIVO CARGABLE POR EL AGENTE
   StephenAbbott/beneficial-ownership-data  MIT (Claude Skill)
   └─ acceso al registro en 75 jurisdicciones, AMLR/AMLD6, AMLA CDD RTS, FATF R24/R25,
      reglas del 50% de OFAC/UE/RU/Canadá
```

**Orden no negociable**: normalizar → cotejar determinista → **sólo entonces** modelo, y el modelo
**nunca decide**: redacta la justificación de un hallazgo que las reglas ya marcaron, citando la
fuente, y una persona acepta o rechaza.

**Lo que el expediente debe emitir** (es el entregable, no un subproducto):
fecha y hora · versión de cada lista con su fecha de publicación · umbral de similitud aplicado ·
**todo candidato descartado y por qué** · identificadores derivados con su fuente · el BODS v0.4 de
la estructura de propiedad · quién aprobó y cuándo. Un expediente sin la lista descartada **no es
auditable**: demuestra lo que se encontró, no que se buscó.

---

## 🆕 P51 — Conflictos por **número de registro**, nunca por nombre

**La prueba de que el cribado por nombre no basta**, y es un caso real comprobable:

> La sociedad británica **08680755** se llamaba **Royal Mail plc** hasta 2022 y hoy se llama
> **International Distribution Services Limited**. Un despacho que actuó para Royal Mail **sigue
> obligado por sus confidencias**. Una búsqueda por el nombre nuevo en el libro de clientes
> **no devuelve nada**. La búsqueda por número de sociedad devuelve **CONFLICT**.

Esto no es un caso de laboratorio: el cambio de denominación es **rutinario** en reestructuraciones,
y es precisamente en reestructuraciones cuando se abren los asuntos grandes.

**Receta** (diseño de referencia: [`Cassxbt/convex-conflict`](https://github.com/Cassxbt/convex-conflict), MIT):

1. **Extraer** del encargo entrante cada parte nombrada (cliente, contraparte, matriz, filial,
   administradores). Aquí el modelo es útil: es extracción de prosa, no decisión.
2. **Resolver cada parte a un identificador de registro**, no a una cadena de texto:
   `olgasafonova/gleif-mcp-server` (MIT, 12 herramientas) para LEI y cadena de propiedad;
   `StephenAbbott/opencheck` (MIT) para el número de registro nacional —**incluye CUIT, RUC, CNPJ y
   NIT**, así que la receta vale igual en LATAM.
3. **Recuperar las denominaciones anteriores** del identificador. Es el paso que falta en todo
   cribado por nombre y el único que atrapa el caso Royal Mail.
4. **Cotejar el identificador** —y todos sus nombres históricos— contra el libro de clientes y de
   partes adversas del despacho.
5. **Resolver en tres estados, no en dos**: `CLEAR` / `CONFLICT` / `NEEDS_REVIEW`. El tercero es
   obligatorio: un cribado binario fuerza a la máquina a decidir lo que debe decidir un socio.
6. **Emitir dos documentos distintos**: al cliente potencial, un aviso de retención **sin motivo
   confidencial** (revelar *por qué* hay conflicto ya incumple el deber con el otro cliente); al
   socio, el recibo completo.

**Aserción de CI que hace la receta verificable** — tres líneas, y falla si se rompe el paso 3:

```
dado  un cliente histórico registrado con su DENOMINACIÓN ANTIGUA
y     un encargo entrante que nombra la DENOMINACIÓN ACTUAL de la misma sociedad
exigir  veredicto == CONFLICT
```

**Hueco conocido y declarado**: no existe activo open source de **murallas éticas / barreras de
información**, que es lo que permite aceptar un asunto con conflicto consentido sin incumplir
confidencialidad (censo: `ethics wall` 0, `information barrier` 0). Ver `P53`.

---

## 🆕 P52 — La licencia de datos como **interruptor**, no como dependencia

**El riesgo que evita**: la pila de OpenSanctions es MIT entera, así que un equipo la adopta en una
tarde — y descubre al final del proyecto que **los datos son CC-BY-NC**, que el uso comercial exige
licencia de pago con token de entrega, y que **cribar a los propios clientes ya cuenta como uso
comercial aunque no haya ingresos**. A esa altura el pipeline ya está escrito contra ese esquema.

**Receta**: una interfaz de proveedor de listas, **dos implementaciones**, decisión diferida.

```
interfaz  ListasProvider
          · cargar(fecha) → [Entidad en esquema FollowTheMoney]
          · procedencia() → {fuente, url, fecha_publicacion, licencia}

impl A  «primarias»   licencia: dato público  → REDISTRIBUIBLE
        OFAC SDN · consolidada UE · ONU · HMT(RU) · DFAT(AU) · UIF(MX) · COAF(BR)
        vía kamlon10/Sanctions-Screening-Public-Project (MIT)

impl B  «opensanctions»  licencia: CC-BY-NC / comercial de pago  → NO REDISTRIBUIBLE
        mejor cobertura de PEP y agregación. Es lo que se compra.
```

Ambas emiten **el mismo esquema FollowTheMoney (MIT)**, así que el motor, las reglas y la cola
humana no distinguen cuál está detrás. La decisión pasa de arquitectónica a contractual.

**La puerta que lo hace real** — sin esto la separación se degrada en el primer sprint:

```
en CI, para el artefacto marcado como redistribuible:
  para cada registro cargado:
      afirmar  procedencia().licencia ∈ {dato_publico}
  fallar el build si aparece una sola procedencia CC-BY-NC
```

**Generalizable a las doce industrias** (ver `T34`): licencia de **código** y licencia de **datos**
son dos campos distintos en la ficha de cualquier activo cuyo valor esté en un corpus mantenido
—sanciones, jurisprudencia, patentes, precios, mapas—. Y conviene medir primero la de datos, porque
es la que no aparece en ninguna API.

---

## 🆕 P53 — Muralla ética como control de acceso (el hueco más barato del plano)

**Por qué está aquí**: es el único hueco del plano **sin ningún activo open source**, permisivo o
copyleft (censo: `ethics wall` **0**, `information barrier` **0**, `muralla china` **0**), y a la
vez **no requiere AI**: es control de acceso por asunto sobre un gestor documental. Es ingeniería de
permisos corriente, que es exactamente lo que Globant ya construye.

**Qué tiene que hacer** —y cada punto es una obligación, no una función deseable:

1. **Adscripción por asunto, no por persona**: el permiso cuelga del expediente; el equipo se
   deriva. Un abogado que cambia de equipo pierde el acceso **por construcción**, no por un ticket.
2. **Negación por defecto** entre asuntos marcados como enfrentados, declarada en el momento de la
   admisión (`P51` emite esa marca junto al veredicto `CONFLICT` consentido).
3. **Rastro de acceso inmutable**: quién abrió qué y cuándo. Es la prueba de que la barrera
   existía, y sin ella la barrera **no es alegable**.
4. **La barrera alcanza también a los índices**: un buscador documental que devuelva *títulos* del
   otro lado del muro ya filtró información. Es el fallo que un *retriever* RAG introduce sin que
   nadie lo note — **el índice vectorial hereda el permiso del documento o no se construye**.
5. **Separación privilegiado / no privilegiado**, que es lo que exige el régimen australiano:
   Tranche 2 conserva el secreto profesional y las obligaciones AML/CTF **sí** alcanzan a lo no
   privilegiado. Son dos clasificaciones distintas sobre el mismo expediente y **deben almacenarse
   como dos campos**, no derivarse una de la otra.

**Encaje**: el punto 4 es el que convierte esto en un patrón de esta KB y no en una tarea de
infraestructura. Todo el resto del catálogo legal de esta KB apunta a RAG sobre material del
despacho; **un RAG sin herencia de permisos es una fuga de confidencialidad con buena interfaz.**

---

## 🆕 P16 — **Expediente judicial sobre CCD**: el estado procesal fuera del LLM (EMEA, y arquitectura de referencia para las otras tres)

**Problema que resuelve.** Todo patrón anterior de esta KB pone el documento en el centro. Un
procedimiento no es un documento: es una **máquina de estados con competencia, plazos y roles**.
Si el estado procesal vive en el contexto de un modelo, no hay sistema de registro.

**Piezas, todas MIT verificadas byte a byte el 2026-11-25:**

| Rol | Repo | Licencia | Rama |
|---|---|---|---|
| Motor de expedientes | [`hmcts/ccd-data-store-api`](https://github.com/hmcts/ccd-data-store-api) | MIT (1.104 B) | `master` |
| Esquema del procedimiento | [`hmcts/ccd-definition-store-api`](https://github.com/hmcts/ccd-definition-store-api) | MIT (1.104 B) | `master` |
| UI declarativa | [`hmcts/ccd-case-ui-toolkit`](https://github.com/hmcts/ccd-case-ui-toolkit) | MIT (1.104 B) | `master` |
| Arranque local | [`hmcts/rse-cft-lib`](https://github.com/hmcts/rse-cft-lib) + [`hmcts/ccd-docker`](https://github.com/hmcts/ccd-docker) | MIT | `main` / `master` |
| Definición **de ejemplo con licencia** | [`hmcts/prl-ccd-definitions`](https://github.com/hmcts/prl-ccd-definitions) | **MIT (1.086 B)** | `master` |
| Admisión guiada | `jhpyle/docassemble` + `SuffolkLITLab/docassemble-AssemblyLine` | MIT | `master` / `main` |
| Elegibilidad de ayuda | [`ministryofjustice/laa-check-client-qualifies`](https://github.com/ministryofjustice/laa-check-client-qualifies) | MIT (1.094 B) | `main` |
| PII | `data-privacy-stack/presidio` | MIT | `main` |
| Audio de vista | [`hmcts/darts-api`](https://github.com/hmcts/darts-api) | MIT (1.104 B) | `master` |

**Cableado, en orden:**

1. **Levantar la pila** con `rse-cft-lib` (o `ccd-docker` para la vía corta) + `rse-idam-simulator`
   (MIT) para autenticación simulada. Sin esto CCD es un conjunto de servicios sin orquestación.
2. **Escribir la definición de jurisdicción** en el *definition store*: estados, eventos, roles,
   campos, transiciones. **Partir de `prl-ccd-definitions`, que es la única de las cuatro medidas
   con licencia MIT.**
3. ⚠️ **`ia-ccd-definitions`, `finrem-ccd-definitions` y `div-ccd-definitions` NO tienen licencia**
   (404 en los seis nombres, corroborado por API). Se leen como **documentación del procedimiento**
   y se **reimplementa**; no se copian. Régimen «mapa, no mercancía».
4. **Admisión** con `docassemble` + `AssemblyLine` delante: el escrito sale de **plantilla
   determinista**, no de generación → patrón defendible ante regulador.
5. **Elegibilidad** con `laa-check-client-qualifies`: *rules as code* ya escrito por quien concede
   la ayuda. El LLM no decide elegibilidad.
6. **`presidio` antes de cualquier salida**: expediente judicial = categoría especial de datos.
7. **El LLM, sólo en tres sitios**: resumen del expediente, borrador de escrito con cita
   verificable (`P10`) y clasificación sugerida **que un humano confirma** (`human gate`).
8. **Audio** a `darts-api` como custodia; la transcripción es derivada y se marca como tal.

**La regla que hace defendible el patrón:** *el agente lee CCD y propone eventos; **nunca** escribe
el estado del expediente sin confirmación humana.* En CCD eso se expresa en la propia definición
(el evento requiere rol), no en el prompt — que es la razón de usar CCD y no una base de datos.

⚠️ **Divulgación obligatoria en propuesta.** Hay información periodística (informe interno
filtrado, 2025-2026) sobre un fallo vinculado a CCD con pruebas perdidas o sobrescritas y años de
reacción; **HMCTS discute el relato** y su investigación interna, según lo publicado, no halló
impacto en resultados de casos. Se pone delante y **se convierte en alcance**: integridad y
trazabilidad del expediente es el trabajo.

---

## 🆕 P17 — **Acompañamiento procesal LATAM**: metadatos del CNJ + plazos deterministas

**Problema.** En Brasil el dato procesal está abierto y el texto **no**. Un agente que prometa
«seguimiento de procesos» sobre DataJud y hable de contenido de piezas está prometiendo lo que la
API no entrega.

**Piezas (verificadas 2026-11-25):**

| Rol | Repo | Licencia |
|---|---|---|
| Acompañamiento procesal (MCP) | [`DeHor-Labs/mcp-juridico-brasil`](https://github.com/DeHor-Labs/mcp-juridico-brasil) | MIT (1.071 B) |
| Skills DataJud + **DJEN** | [`rvsanches/skills-datajud-djen`](https://github.com/rvsanches/skills-datajud-djen) | MIT (1.072 B) |
| Fuentes oficiales con texto íntegro | `matematicsolutions/br-eli-mcp` (STJ, TST, CARF, TCU) | Apache-2.0 |
| Normativa a nivel de artículo | `leis-mcp` + `br-eli-mcp` (`normas.leg.br`) | MIT / Apache-2.0 |

**Cableado:**

1. **Movimientos** desde DataJud (`api-publica.datajud.cnj.jus.br` + *alias* por tribunal),
   codificados por **Tablas Procesales Unificadas**. Los códigos son la clave: el disparador es el
   **código de movimiento**, no una frase interpretada por un modelo.
2. **Publicación** vía **DJEN** con `skills-datajud-djen`: es el canal que marca el inicio del
   plazo.
3. **Cómputo de plazo: código determinista, nunca LLM.** Entrada = fecha de publicación + código de
   movimiento + regla procesal. Un modelo que calcula un plazo de recurso es una fuente de
   responsabilidad profesional.
4. **Texto íntegro, cuando haga falta, por otra puerta**: `br-eli-mcp` (STJ y TST sí dan íntegro).
   **DataJud no entrega piezas**: ni peticiones, ni decisiones en PDF, ni despachos.
5. **Human gate** antes de cualquier comunicación al cliente, por la línea del colegio de abogados
   ya documentada en `intel/trends.md` (§F).

🔴 **Gate previo que condiciona todo el patrón:** una fuente secundaria afirma que los términos del
DataJud **restringen el uso no comercial**. **No verificado contra los términos oficiales.** Si se
confirma, el patrón sólo es vendible como **implantación para el propio tribunal** (titular del
dato), no como producto de mercado. **Leer la wiki oficial del DataJud antes de cotizar.** Es la
misma corrección que obligó a hacer OpenSanctions en el pase 13.

---

## 🆕 P18 — **Insolvencia y solvencia de contraparte en la UE** (extiende el plano del pase 13)

**Piezas (verificadas 2026-11-25):**

| Rol | Repo | Licencia | Estado |
|---|---|---|---|
| Sanciones UE+OFAC e insolvencia CZ | [`martinhavel/cz-agents-mcp`](https://github.com/martinhavel/cz-agents-mcp) | MIT (1.069 B) | ✅ commits de hoy |
| Registro ISIR (insolvencia checa) | [`AsisTeam/isir`](https://github.com/AsisTeam/isir) | MIT (1.065 B) | 🪦 2021-12-07 |
| Anuncios de insolvencia alemanes | [`NDelventhal/InsolvencyAnnouncementsGer`](https://github.com/NDelventhal/InsolvencyAnnouncementsGer) | MIT (1.073 B) | 🪦 2022-01-16 |
| Registro mercantil / UBO | [`Nolpak14/getregdata`](https://github.com/Nolpak14/getregdata) | MIT (1.064 B) | ✅ 2026-11-24 |
| Resolución de entidades | `opensanctions/nomenklatura` + `rigour` + `followthemoney` | MIT | ✅ |

**Cableado:** identidad de la contraparte por **número de registro** (no por nombre) con
`getregdata` → forma jurídica con `Sociovestix/lenu` (CC0) → cotejo de sanciones con `yente`
(MIT, autoalojable) → **estado de insolvencia** por registro nacional (`isir` para CZ,
`InsolvencyAnnouncementsGer` para DE, `cz-agents-mcp` como fachada MCP) → grafo con
`followthemoney`.

⚠️ **Dos avisos que no se omiten.** (1) Dos de los cinco llevan **≥4 años sin commits**: lo que se
adopta es **el conocimiento del endpoint oficial**, y el cliente se reescribe; se declara así en la
propuesta. (2) **El trap del pase 13 sigue vigente**: el código de la pila OpenSanctions es MIT y
**el dato es CC-BY-NC**, con definición de «comercial» que incluye cribar a tus propios clientes.
El dato de sanciones se licencia aparte o se sustituye por fuente propia.

---

## 🆕 P19 — **Censo de plano**: el recipe que evita declarar vacío un plano que existe (corrige `G-L19`)

Este patrón existe porque el primer barrido del pase 14 **escribió una conclusión falsa**: que
arbitraje, mediación y ODR no tenían activos open source. La causa fue la consulta.

```bash
#!/bin/bash
# censo-plano.sh — censa un plano legal SIN fabricar huecos.
# Uso: ./censo-plano.sh arbitration mediation odr insolvency probate
# Regla dura: UN TERMINO POR CONSULTA. `in:name,description` con varias
# palabras es un AND y devuelve 0 para planos que si existen.

for t in "$@"; do
  # (1) termino unico, ordenado por estrellas, SIN filtro de estrellas:
  #     el software institucional tiene ~0 estrellas (ver T-P14-1).
  out=$(gh api -X GET search/repositories -f q="$t in:name,description" \
          -f sort=stars -f per_page=20 \
          --jq '.items[]? | select(.archived==false)
                | "\(.full_name)|\(.license.spdx_id // "NONE")|\(.stargazers_count)|\(.pushed_at[0:10])|\(.description // "")"' \
        2>/dev/null)

  n=$(printf '%s' "$out" | grep -c . )
  echo "== $t : $n candidatos activos"

  # (2) gate de PERTINENCIA (P15): el termino puede colisionar con otro dominio.
  #     'mediation' -> patron Mediator .NET ; 'notarization' -> binarios macOS.
  printf '%s\n' "$out" | grep -iE 'legal|law|court|tribunal|justice|juris|contract|compliance' \
    | head -10

  # (3) si (1) da >0 y (2) da 0, el plano NO esta vacio: esta COLISIONADO.
  #     Son diagnosticos distintos y se escriben distinto.
done
```

**Las tres salidas posibles, y cada una se escribe de forma distinta en la KB:**

| Candidatos (1) | Pertinentes (2) | Diagnóstico | Qué se escribe |
|---|---|---|---|
| 0 | 0 | **Hueco real** | «medido con término único, no hay activos» |
| >0 | 0 | **Colisión de vocabulario** | «el plano parece poblado y no lo está — ver `G-L22`» |
| >0 | >0 | Activos reales | Filas de tabla, tras verificar licencia por doble canal |

Y la cuarta, la que motivó el patrón: **consulta multipalabra → resultado inválido**, que no es
ninguna de las tres y **no se publica como hueco**. Se marca «no medido» y se vuelve a medir.
Dos planos de este pase (`court deadline`, `notary`) están así marcados en `repos/trending.md`.

## 🆕 P54 — **Expediente de título sobre fuente pública** (NA): el 8 % se declara por adelantado como fuera de alcance

**Problema.** Una búsqueda de título consume **~22 h** (estándar) o **~45 h** (complejo) por
expediente — ALTA 2026, 449 profesionales. El impulso es automatizarla entera. **Medido: no se
puede.** DataTrace probó 200 expedientes residenciales y la AI **no pudo completar 16 (8 %)** por
**falta de *title plant***, no por capacidad del modelo.

**Por qué esta receta es nueva y no era posible antes de este pase:** las piezas de citación del
Free Law Project son **BSD-2-Clause**, no AGPL (ver `T41`). Se pueden usar en **producto cerrado**.

```
[Raspado de fuente judicial]   freelawproject/juriscraper   (BSD-2-Clause, 667★)
          ↓
[Normalización de tribunal]    freelawproject/courts-db     (BSD-2-Clause, 119★)
          ↓
[Ingesta documental]           Docling (MIT) / Tika (Apache-2.0)
          ↓
[De-identificación PII]        Presidio (MIT)        ← antes de cualquier egreso a LLM externo
          ↓
[Resolución de citas]          freelawproject/eyecite + reporters-db (BSD-2-Clause)
          ↓                      ↳ toda cita se resuelve contra el reporter real
[Extracción tipada]            ContextGem (Apache-2.0)  ← con cita al párrafo de origen
          ↓
[PUERTA DE COBERTURA]  ¿hay title plant para este expediente?
          ├── NO  →  `needs_title_plant: true`  → sale de la cola automática, va a examinador
          └── SÍ  →  informe con cada afirmación atada a su documento de origen
```

**Cableado, y es todo el valor:** la **puerta de cobertura** se evalúa **antes** del modelo, con una
comprobación determinista de disponibilidad de datos. El 8 % **no se intenta y no se factura como
automatizado**: se enruta. Un proyecto que promete el 100 % descubre el 8 % en producción, cuando ya
es un incumplimiento.

**Lo que esta receta NO hace, y se escribe en la propuesta:** no sustituye al *Recorder*/*Clerk* —
la fórmula de los contratos de DuPage (IL) y Jefferson (CO) es exactamente **«el *Recorder* o
*Clerk* sigue siendo la autoridad»**. El sistema **prepara**; el funcionario **decide**.

**Aceptación:** cobertura declarada (% de expedientes completables), **tasa de citas resueltas por
`eyecite` contra el reporter real** (es binaria, no es juicio) y horas-examinador por expediente
contra la línea base de 22/45 h.

---

## 🆕 P55 — **Catastro conversacional con compuerta determinista de geometría** (EMEA + APAC)

**Problema.** El Estado europeo ya publica el dato bueno bajo licencia permisiva: `etalab/DVF-app`
(**Apache-2.0**, 580★ — valor declarado de cada transacción en Francia),
`datagouv/cadastre.data.gouv.fr` (**MIT**) y `kanton-bern/oerebViewer` (**MIT** — restricciones de
derecho público). Lo que no existe es la capa de consulta en lenguaje natural: el **único** artefacto
agéntico del plano en el mundo es `chanjong-ui/cadastral-mcp` (**MIT**, 7★, Corea).

```
[Datos catastrales]   cadastre.data.gouv.fr (MIT) │ DVF-app (Apache-2.0) │ oerebViewer (MIT)
          ↓
[Capa MCP]            patrón de chanjong-ui/cadastral-mcp (MIT, 7★)  ← se adopta la FORMA, no el repo
          ↓
[COMPUERTA 1: geometría]   consulta espacial DETERMINISTA (PostGIS) — el LLM nunca calcula geometría
          ↓
[COMPUERTA 2: derechos]    ¿la pregunta es sobre TITULARIDAD?
          ├── SÍ → respuesta rechazada con remisión al registro competente  ⟵ ver P56
          └── NO → el modelo redacta SOBRE el resultado de la compuerta 1
          ↓
[Salida]   respuesta + referencia de parcela + fecha del dato + fuente
```

**Cableado.** El modelo **no decide qué parcela es**; eso lo resuelve PostGIS. El modelo **redacta
sobre un resultado ya correcto**. Es la misma arquitectura que `P16` (estado procesal fuera del LLM)
aplicada al catastro, y es lo que permite firmar una tasa de error: la geometría no tiene *recall*.

**La compuerta 2 es jurídica y es obligatoria.** El plano mide tres bandas (`T40`): la geometría es
permisiva y pública, **la titularidad no lo es en ninguna región**. Un agente que responde «esta
parcela es de X» está contestando con dato que no tiene y, en varias jurisdicciones, emitiendo una
opinión registral. **Se rechaza por diseño.**

**Donde se vende:** EMEA (48 autoridades reunidas en el PCC/EuroGeographics, agenda declarada de
validez jurídica + MRV verde) y APAC (India tiene 11 crore de parcelas digitalizadas y **ninguna
implementación de AI documentada**).

---

## 🆕 P56 — **Revisión humana registrada** (LATAM): la bitácora *es* el entregable

**Problema, y no es hipotético.** En **agosto de 2026** el Consejo Federal de la **OAB** autorizó por
unanimidad demandar a empresas de AI que ejerzan actos privativos de la abogacía; el **7 de octubre
de 2026** la **OAB-SP** demandó a **Talisman AI (Enter)**. **Lo que la OAB pide en juicio es una
especificación técnica**: identificación de los profesionales responsables, **registro de las
revisiones humanas**, y retirada de la publicidad que presente la AI como sustituto del abogado.

```
[Generación]   cualquier pila de las recetas anteriores
          ↓
[SELLO DE AUTORÍA]  cada pieza nace con:  autor_modelo + version_prompt + hash_entrada
          ↓                                  ❗ nunca con un abogado como autor
[COLA DE REVISIÓN]  la pieza es `estado: borrador_maquina` — NO imprimible, NO protocolable
          ↓
[REVISIÓN HUMANA]   abogado habilitado: nº de colegiación + qué cambió + cuándo (append-only)
          ↓
[TRANSICIÓN]   `estado: revisado_por_humano`  ← ÚNICO estado desde el que se puede firmar/protocolar
          ↓
[BITÁCORA INMUTABLE]  quién revisó qué y cuándo, exportable como evidencia procesal
```

**Las tres reglas que hacen defendible el producto:**
1. **La máquina nunca es autor de una pieza firmable.** El estado inicial es terminal sin humano.
2. **La transición de estado requiere un colegiado identificado.** No un usuario: un **nº de
   colegiación**.
3. **La bitácora es *append-only* y exportable.** Si la OAB pregunta «¿quién revisó esto?», la
   respuesta es un fichero, no una reconstrucción.

**Y la regla de marketing, que en este caso es jurídica:** la propia demanda pide suspender la
publicidad que presenta la tecnología como sustituto del abogado. **El copy del producto es
superficie de litigio.** Se revisa con el cliente, no con el equipo de growth.

⚠️ **Estado procesal no establecido**: no se localizó decisión sobre las medidas de urgencia. Esta
receta se construye contra **el requisito que la autoridad ya declaró**, no contra un precedente
firme — que es precisamente la postura que esta KB defiende: *scoping* contra deberes, no contra
fechas ni contra sentencias que aún no existen.

---

## 🆕 P57 — **Conjunto de aceptación en el idioma del foro**: cuándo se cita un número y cuándo se construye

**Problema.** «¿Qué exactitud tiene?» es la primera pregunta de todo comité de compra. La respuesta
depende del idioma, y el mapa está **medido** (ver `T43`).

| Idioma / foro | Qué hay | Qué se hace |
|---|---|---|
| Inglés (EE. UU.) | `LegalBench`, `CUAD` — ya en esta KB | **Se cita** |
| **Chino** | `LawBench` (Apache-2.0, 462★) · `LeCaRD` (MIT, 171★) · `LeCaRDv2` (MIT, 110★) 🪦 2023-24 | **Se cita**, declarando la fecha del benchmark |
| **Francés (BE)** | `bsard` (MIT, 43★) 🪦 2023 | **Se cita**, mismo aviso |
| Multilingüe UE | `lex-glue` (276★) — **SIN LICENCIA**, confirmado por 2 canales | **Sólo evaluación interna.** Nunca en el entregable |
| **Español / portugués** | **nada institucional** (12 repos, ninguno >5★) | **Se construye, y se cotiza como entregable 1** |

```
[Corpus del cliente]  → muestreo estratificado por tipo de acto y por materia
          ↓
[Ground truth]  2 vías, y la primera es mucho más barata:
   (a) plantilla con lógica ejecutable (Accord Project, Apache-2.0) → el valor correcto se CALCULA
   (b) doble anotación por colegiados + tercer revisor en discrepancia  ← sólo donde (a) no aplica
          ↓
[Arnés]  mismas métricas que el benchmark citable del idioma vecino (bsard para retrieval,
         LawBench para tareas de aplicación) ← se hereda la METODOLOGÍA, no los datos
          ↓
[Puerta de entrega]  umbral acordado ANTES de construir, por tipo de acto
```

**El truco de coste es el paso (a)**, igual que en la receta de contratos: una plantilla con lógica
ejecutable **lleva dentro el valor correcto de cada campo**, así que da *ground truth* sin
anotación manual — que es el gasto que normalmente hunde este tipo de proyecto.

**Y la honestidad comercial que esto compra:** en español y portugués **nadie puede citar un número
publicado**, porque no existe. Un competidor que cite uno está citando un benchmark en inglés sobre
derecho estadounidense. **Decirlo, y vender la construcción del conjunto, es una posición más fuerte
que una cifra prestada.**

---

## 🆕 P58 — **Acusación ciega al color de piel, como servicio desplegable** (North America; obligación estatutaria)

**Para quién:** fiscalía de condado en California que debe cumplir el **Penal Code § 741** y
—según Law360, jul-2025— no cumple **por falta de TI**, no por falta de voluntad.

**Qué se monta, pieza a pieza:**

1. **`comppolicylab/blind-charging-api`** (MIT, 1.081 B) como núcleo. **No** la librería
   `comppolicylab/blind-charging`: está **`archived`**. Para desarrollo nuevo, **`comppolicylab/bc2`**
   (MIT, push 2026-10-19) es la generación viva.
2. **Despliegue tal como viene:** Terraform → **Azure Container Apps**, con el ejemplo del propio
   repo en dominio **`usgov`**. Opción de *vnet* privada sin exposición a internet — que es la que
   se elige, porque la entrada son informes policiales no redactados.
3. **Flujo:** `POST /api/v1/redact` con `jurisdictionId`, `caseId`, sujetos (rol, id, nombre) y
   documentos (tipo, id, **URL** — el propio README recomienda pasar URL en vez del fichero);
   recogida por `callback` o `GET /api/v1/redact/{jur}/{case}`.
4. **La compuerta que la norma exige y el repo no trae:** § 741 obliga a **documentar y conservar el
   motivo** cuando un caso **no** puede pasar por el paso ciego. Se implementa como **registro
   previo a la excepción**: si el documento no se puede redactar, **se escribe el motivo antes** de
   devolverlo sin redactar, con `caseId`, categoría del delito y regla aplicada.
5. **Alcance declarado por adelantado:** el § 741(c) **permite excluir** homicidios, delitos de
   odio, violencia doméstica y delitos sexuales, y los condados añaden categorías. La lista de
   exclusión es **configuración versionada**, no código, y se audita como tal.
6. **Trazabilidad de decisión:** `POST /exposure` y `POST /outcome` existen en la API para registrar
   qué vio el fiscal y qué decidió. **Se cablean desde el día uno**: sin eso no hay forma de
   demostrar que el paso ciego ocurrió antes de la decisión, que es lo único que la norma mide.

**Lo que NO se hace:** ningún modelo de recomendación de cargo, ninguna puntuación del detenido.
La función es **quitar información**, y el valor está en que **no añade ningún juicio**.

---

## 🆕 P59 — **Dictamen de art. 5(1)(d)**: el entregable que decide si el sistema del cliente se apaga (EMEA + LATAM, una construcción para dos normas)

**Para quién:** cuerpo policial, fiscalía o proveedor con un sistema de «riesgo» ya en producción en
la UE —o en Perú desde el **22-ene-2026**— que cree que su reloj vence en **2027** porque leyó que
el anexo III se retrasó.

**La secuencia, y el orden importa porque la primera pregunta puede terminar el proyecto:**

1. **Clasificar antes de diseñar.** ¿La valoración se basa **únicamente** en perfilado o rasgos de
   personalidad? → **prohibido**, no hay arquitectura que lo arregle, y el entregable es el
   dictamen de apagado. ¿Apoya una valoración humana **ya fundada en hechos objetivos y verificables
   directamente vinculados a actividad delictiva**? → cae en la excepción, y entonces **sí** hay
   proyecto: el resto de la receta.
2. **Expediente de la excepción.** Por cada decisión: qué hechos objetivos la fundaban **antes** de
   que el modelo opinara, quién era el humano, y qué habría pasado sin el modelo. Esto es el núcleo
   del entregable, y es **documental antes que técnico**.
3. **Instrumentos permisivos para la parte medible:** **`fairlearn/fairlearn`** (MIT, 2.313★, push
   2026-11-27) para medir disparidad, **`Trusted-AI/AIF360`** (Apache-2.0, 2.886★) como segunda
   opinión. **Nunca** `SeldonIO/alibi` en un entregable comercial (es BSL 1.1, no open source —
   medido en el pase 28 de *enterprise*).
4. **Compuerta de dos relojes en el informe**, porque el cliente la pedirá al revés:

   - **art. 5 — 2-feb-2025, VIGENTE**, techo 35 M € / 7 %.
   - **anexo III — 2-dic-2027**, retrasado por el Reg. (UE) 2026/1744.

5. **Reutilización LATAM sin rehacer nada:** el mismo expediente responde al reglamento peruano
   (DS 115-2025-PCM), que prohíbe «predecir delitos sin base objetiva». **Una construcción, dos
   jurisdicciones obligadas.**

⚠️ **Condición previa de honestidad profesional:** este pase **no pudo leer EUR-Lex ni el decreto
peruano** (ambos dominios fuera de la red de la sesión). **Antes de facturar este dictamen hay que
leer los dos textos primarios**, porque la excepción del 5(1)(d) se gana o se pierde en el adverbio
«únicamente».

---

## 🆕 P60 — **La cadena corta: recordatorio de audiencia** (las cuatro regiones; el único patrón del plano sin componente predictivo)

**Por qué está aquí:** es la intervención de **mayor efecto sobre la libertad por línea de código**
de todo el plano, y **no predice nada sobre nadie**. La cadena es: **no comparecer → orden de
detención → privación de libertad**. Un SMS la corta.

**Montaje:**

1. **`comppolicylab/court-reminders`** (MIT, 1.074 B) como referencia viva.
2. **Linaje que hay que conocer antes de elegir:** `codeforbtv/courtbot-archived` (Apache-2.0) es el
   ancestro y está **`archived` desde 2020**. Tomar el archivado porque «es Apache» es el error:
   **la licencia permisiva de un repo muerto no compra mantenimiento.**
3. **El estado procesal NO lo decide el LLM.** La fecha de audiencia viene del sistema del tribunal;
   el modelo **sólo redacta el mensaje** y lo traduce al idioma del destinatario. Es el mismo
   principio de P16 (expediente judicial sobre CCD) y la razón de que esta receta sea desplegable en
   un tribunal conservador.
4. **Formularios de auto-representación encima**, cuando el juzgado lo permita:
   **`jhpyle/docassemble`** (MIT, 1.019★) + **`SuffolkLITLab/docassemble-AssemblyLine`** (MIT, 75★).
   La entrevista es determinista; el LLM ayuda a **construir la entrevista**, no a responderla.
5. **Adaptación regional, con el límite medido:**
   - **North America:** sobre `court-reminders` directamente.
   - **LATAM:** el dato de custodia existe y está centralizado (**SISTAC** del CNJ, **SISDEPEN** de
     la Senappen) **pero sin API pública localizable** → el trabajo real es el **puente de datos**,
     y la Resolución CNJ 615/2025 ya exige auditoría y control humano registrado sobre él.
   - **EMEA / APAC:** no se localizó equivalente abierto; el patrón se porta, no se reutiliza.

**Lo que esta receta compra en una propuesta:** entra en el presupuesto de **tecnología cívica**, no
en el de IA de alto riesgo; **no toca el art. 5** ni el anexo III; y su métrica —tasa de
comparecencia— **la publica el propio tribunal**, así que el cliente puede verificar el resultado
sin creerse al proveedor.

## 🆕 P61 — Servicio de borrado DROP: el bucle de 45 días que acredita contra el inventario real

**Para quién:** *data broker* registrado en California (600+ expuestos) o cualquier responsable que
deba acreditar borrado contra una lista que **no controla**.
**Obligación:** procesar solicitudes vía **DROP desde el 2026-08-01**, accediendo **al menos cada 45
días naturales**.

**Cadena concreta:**

1. **Sondeo** — trabajo programado con cadencia **≤ 45 días** (recomendado 30, para dejar margen de
   reproceso dentro de la ventana) que descarga el lote de solicitudes de DROP.
   🔴 **Compuerta previa obligatoria:** la **especificación técnica de DROP no está verificada en esta
   KB** (`cppa.ca.gov` no resuelve en la sesión; cuatro búsquedas no devolvieron su API). **No se
   estima ni se cotiza este conector sin abrir el esquema oficial primero.**
2. **Resolución de identidad** — cruce del identificador recibido contra el inventario. El inventario
   **no es una hoja de cálculo**: es [`open-metadata/OpenMetadata`](https://github.com/open-metadata/OpenMetadata)
   (Apache-2.0) o [`datahub-project/datahub`](https://github.com/datahub-project/datahub) (Apache-2.0),
   con [`data-privacy-stack/presidio`](https://github.com/data-privacy-stack/presidio) (MIT) marcando
   las columnas de PII por API.
3. **Ejecución del borrado** — por sistema, con el catálogo dando la lista de destinos. En
   no-producción, [`GreenmaskIO/greenmask`](https://github.com/GreenmaskIO/greenmask) (Apache-2.0)
   garantiza que las copias y entornos de prueba no reintroduzcan el dato borrado: **es el punto que
   más auditorías rompe y el que nadie declara**.
4. **Acta de acreditación** — por solicitud: identificador DROP, fecha de descarga, sistemas
   alcanzados, filas afectadas, fecha de borrado y excepciones legales invocadas.

**La compuerta determinista, y es la que hace defendible el patrón:** **toda cifra del acta debe
resolverse a una fila del catálogo y a un identificador de DROP, o el acta no compila.** El LLM
redacta la narrativa de la excepción; **no decide qué se borró**. Patrón heredado del expediente de
electrificación (energía, receta 70) y del expediente de acusación ciega (legal, P58): el modelo
escribe, el sistema determinista cuenta.

**Conflicto que se declara en la propuesta, no se resuelve en el código:** las fuentes discrepan entre
**45 días para borrar** (extensible a 90) y **90 días para determinar**. El servicio se diseña contra
**45**, que es el más estricto, y se documenta la elección.

## 🆕 P62 — Plataforma de Consent Manager para India: certificar contra un estándar que aún no existe

**Para quién:** la entidad que quiera registrarse como **Consent Manager** bajo las DPDP Rules 2025
(regla 4 **vigente desde el 2026-11-13**), o el *Data Fiduciary* que deba integrarse con una.

**Las tres condiciones del First Schedule, Parte A, y cuál es técnica:** (a) constitución en India
—societaria, no de ingeniería—; (b) **patrimonio neto ≥ ₹2 crore** —financiera—; (c) **certificación
independiente de que la plataforma de consentimiento interoperable cumple los estándares que el Board
publicará**. Solo (c) es construible, **y el estándar no está publicado**.

**Cómo se construye contra un estándar pendiente, que es la pregunta real:**

1. **Núcleo de consentimiento** — [`c15t/c15t`](https://github.com/c15t/c15t) (Apache-2.0, 2.050★,
   rama **`canary`**) o [`conzent-net/oci`](https://github.com/conzent-net/oci) (Apache-2.0, el único
   con arquitectura de servidor y registro de consentimiento). Ninguno trae **CMP ID de IAB Europe**;
   para India eso es irrelevante, pero **la condición de operador registrado tampoco se hereda del
   software** — se tramita.
2. **Registro de consentimiento como libro append-only** — cada otorgamiento, modificación y retirada
   con sello temporal, versión del aviso y propósito. La interoperabilidad exigida implica **esquema
   exportable**: se diseña el registro como **evento con esquema versionado desde el día uno**, porque
   el estándar llegará después y habrá que mapear, no migrar.
3. **Vocabulario** — [`ethyca/fideslang`](https://github.com/ethyca/fideslang) da una taxonomía de
   privacidad ya pensada (categorías de dato, usos, sujetos). ⚠️ Es **CC-BY-4.0**: licencia de
   **contenido**. Se reutiliza el **vocabulario con atribución**; **no es una concesión sobre código**
   y no debe citarse como dependencia de software.
4. **Puente de verificación** — el titular ejerce *a través* del Consent Manager desde mayo de 2027
   (art. 6(7)), así que la plataforma necesita cumplir solicitudes **contra terceros**, no solo
   registrar. Ese es el mismo motor de P61 con otro origen de solicitud.

**La ventaja de llegar temprano, dicha sin exagerar:** quien opere una plataforma interoperable
auditable **antes** de que el Board publique el estándar está en posición de que su esquema sea
insumo de la certificación. Es una apuesta, y se presenta como apuesta: si el estándar publicado
divergiera, el coste es el mapeo de la capa 2 —acotado por diseño— y no la reescritura.

## 🆕 P63 — Expediente de RIPD a demanda para Brasil: capacidad, no programa

**Para quién:** responsable de tratamiento en Brasil, con los **derechos del titular** como **primera
prioridad declarada de fiscalización de la ANPD** y meta de **diez actuaciones sobre datos sensibles
para fines de 2026**.

**La inversión de diseño, que es todo el patrón:** la LGPD **no impone deber general de RIPD**; el
**art. 38** faculta a la ANPD a **ordenarlo**, y **no hay reglamento de RIPD**. Vender un «programa
permanente de privacidad» es vender contra el diseño de la norma. Lo que se vende es **la capacidad de
producir el expediente cuando lo ordenen**.

**Cadena concreta:**

1. **Inventario siempre caliente** — catálogo (OpenMetadata o DataHub, Apache-2.0) + Presidio (MIT)
   clasificando PII de forma continua. Es lo único que corre todo el año, y es barato.
2. **Generador del expediente** — a la orden de la ANPD, compone el RIPD desde el catálogo:
   finalidades, bases legales, categorías de datos y titulares, destinatarios, transferencias
   internacionales, plazos de conservación, medidas de seguridad y riesgos con mitigación.
3. **Formato de referencia** — se usa la estructura de [`LINCnil/pia`](https://github.com/LINCnil/pia)
   (la herramienta oficial de la **CNIL**) como plantilla de la evaluación, porque es una forma que
   **una autoridad publica** y aun así no está impuesta en Brasil.
   ⚠️ **GPL-3.0**: se despliega y se usa; **no se deriva producto propietario de ella**. Si el cliente
   exige producto cerrado, la herramienta queda como **referencia de formato** y el generador se
   escribe limpio. **Esto se declara antes de cotizar.**
4. **Minimización verificable** — cuando el riesgo del tratamiento es el que dispara la orden,
   [`arx-deidentifier/arx`](https://github.com/arx-deidentifier/arx) (Apache-2.0, k-anonimato y
   métricas de reidentificación) u [`opendp/opendp`](https://github.com/opendp/opendp) (MIT) permiten
   **acompañar el expediente con una medida de riesgo** en lugar de una afirmación cualitativa. Es la
   diferencia entre «aplicamos anonimización» y «el riesgo de reidentificación es *k*≥5 medido así».

**Compuerta:** cada afirmación del RIPD debe apuntar a una entidad del catálogo o a una decisión humana
firmada y fechada. Sin eso, el expediente es una redacción y no sobrevive a una contra-pregunta.

**Reutilización regional, y es el argumento de venta:** el mismo generador atiende el **deber
permanente** europeo (art. 35), la **orden** brasileña (art. 38), el **deber** chileno de alto riesgo
desde el **2027-10-15** y la **certificación** india. **Una construcción, cuatro disparadores** — con
la matriz de activación como entregable de consultoría por derecho propio (ver `intel/trends.md`,
tendencia 4).

---

## 🆕 Recetas del pase 18 (2026-11-30) — obligación fiscal

### P64 · Pasarela de factura electrónica multi-jurisdicción, con la **frontera de la entrega dibujada en la puerta de acreditación**

**Problema del cliente:** un grupo con operaciones en varias de las once jurisdicciones medidas tiene
que emitir documento fiscal válido en cada una, y cada una tiene formato, firma y canal distintos.

**La decisión de arquitectura es una sola y la dicta T34:** clasificar cada país en **direccionable**
o **con puerta de acreditación**, porque de eso depende si Globant construye o integra.

```
                 ┌─ país DIRECCIONABLE (BR, MX, DE, PL, TW, AR) ─────────────┐
                 │  construir sobre la librería permisiva nacional            │
documento   ──►  │  BR: wmixvideo/nfe (Apache-2.0)                           │  ──►  endpoint
canónico         │  MX: eclipxe13/CfdiUtils + phpcfdi/sat-ws-descarga-masiva │       del Estado
(invopop/gobl    │  DE: ZUGFeRD/mustangproject + itplr-kosit/validator       │
 Apache-2.0)     │  PL: stacking-hq/ksef2                                    │
                 │  TW: paid-tw/einvoice                                      │
                 └────────────────────────────────────────────────────────────┘
                 ┌─ país con PUERTA DE ACREDITACIÓN (IT, CO, PE, SA, IN, SG) ┐
                 │  NO construir el transmisor. Integrar al intermediario     │
                 │  habilitado del cliente. Globant construye el MAPEO y la   │
                 │  CONCILIACIÓN, nunca el canal.                             │  ──►  intermediario
                 └────────────────────────────────────────────────────────────┘
```

**Piezas concretas, todas con licencia leída:**
- **Esquema canónico interno:** [`invopop/gobl`](https://github.com/invopop/gobl) Apache-2.0
  (11.357 B / `c71d239df917`), 323★. Un documento interno, N conversores de salida.
- **Transporte Peppol (si aplica):** [`phax/phoss-ap`](https://github.com/phax/phoss-ap) Apache-2.0,
  **no Oxalis** (T38) + [`phax/phase4`](https://github.com/phax/phase4) Apache-2.0 para AS4.
- **Validación previa al envío:** [`itplr-kosit/validator`](https://github.com/itplr-kosit/validator)
  Apache-2.0 **con su configuración oficial** — es del propio regulador alemán, así que el veredicto
  es el del Estado y no el nuestro.
- **Visor para auditoría humana:** [`ZUGFeRD/quba-viewer`](https://github.com/ZUGFeRD/quba-viewer)
  Apache-2.0.

**Compuertas, y son el valor del patrón:**
1. ⛔ **Ningún país con puerta de acreditación entra en el alcance de construcción.** Se integra al
   habilitado del cliente. Prometer un transmisor propio para Perú, Colombia, India o Arabia Saudí es
   prometer algo que la norma no permite entregar — y es exactamente lo que la oferta medida (0-7★)
   ya está diciendo.
2. ⛔ **Argentina no entra con `pyafipws` sin dictamen de licencia**: está declarada LGPL-3.0 y su
   texto es **GPL-3.0** (T40). La diferencia decide si se puede enlazar desde el producto del cliente.
3. ⛔ **Nada que dependa de Oxalis** (T38).

### P65 · Auditoría de **vigencia de esquema**: el defecto que una revisión de licencias no ve

**El hecho dated que lo motiva:** Brasil hizo obligatorios los campos **IBS y CBS en la NF-e y la
NFC-e a partir del 3 de agosto de 2026** (*Ato Conjunto RFB/CGIBS nº 4, de 30/07/2026*), con NFS-e
más adelante en el año y Simples Nacional el 1 de enero de 2027. Es decir: **el esquema legal cambió
a mitad del año en curso.**

**La consecuencia, y es una clase de defecto nueva:** una librería puede ser **MIT, estar mantenida y
tener push de ayer** y seguir emitiendo el layout anterior. Entonces es **permisiva, viva y no
conforme**. Una auditoría de licencias la aprueba; la autoridad rechaza el documento.

Es más agudo que el defecto de automoción «licencia permisiva sobre un runtime retirado», porque ahí
el artefacto **no arrancaba**; aquí **funciona perfectamente y produce un documento rechazado**.

**Entregable:** una matriz firmada, por jurisdicción, de **versión de esquema exigida hoy × versión
que emite el artefacto × fecha del último cambio normativo × fecha del commit que lo acomodó**. Se
construye con lo que ya existe:
- `DeHor-Labs/mcp-fiscal-brasil` (MIT, 444★) **nombra explícitamente «Reforma 2026»** → es el primer
  sitio donde comprobar la hipótesis, no la conclusión.
- `wmixvideo/nfe` (Apache-2.0, 771★, push 2026-11-28) → verificar el layout contra el *Ato Conjunto*.
- `itplr-kosit/validator-configuration-xrechnung` → en Alemania la versión de configuración **es** la
  respuesta, y la publica el regulador.

**Compuerta:** ninguna fila de la matriz se cierra con «mantenido activamente». Se cierra con **el
commit que implementa el cambio normativo citado por su instrumento y su fecha**, o se marca en rojo.

### P66 · Expediente probatorio frente a **auditoría algorítmica** — el patrón que contesta a T37, no a T36

**Encuadre, y es lo que lo diferencia de cualquier «automatización fiscal»:** el cliente no tiene un
problema de formato (eso lo resuelve P64 con 18 fundaciones permisivas). Tiene el problema de T37:
**la autoridad aplica IA justo donde él no tiene herramienta abierta** —precios de transferencia,
determinación, selección de riesgo— y el IRS declara **126 casos de uso de IA activos** (GAO,
marzo 2026) mientras poco menos de la mitad de **más de 100** administraciones ya usan IA (OCDE,
⚠️ síntesis de prensa única).

**Lo que se construye:** no un modelo de determinación —no existe oferta abierta y no la vamos a
inventar— sino **el expediente que sobrevive a la contra-pregunta**:

1. **Inventario de decisiones fiscales automatizadas** del cliente (reutiliza el inventario de
   modelos que esta KB ya usa en otros planos): qué sistema decidió, con qué datos, en qué fecha.
2. **Trazabilidad documento→decisión** apoyada en la única capa que *sí* es abierta y permisiva: el
   documento fiscal estructurado del mandato. El dato que la autoridad audita con IA **es el que su
   propio mandato obligó a producir**: ahí hay paridad probatoria.
3. **Citación obligatoria:** `openaccountants/openaccountants` cita cada cifra a su fuente —
   ⚠️ **AGPL-3.0**, de modo que **se usa como referencia metodológica y no se empaqueta en el
   entregable**; esa propiedad (cada afirmación con fuente) **es el requisito**, se tome de ahí o se
   reimplemente.
4. **Tramo humano declarado por escrito.** Incluso la cobertura del IRS registra **revisión humana
   como paso final**.

**Cuatro negativas escritas en la propuesta, porque son lo que la hace defendible:**
- ⛔ **No se entrega un motor de precios de transferencia.** La oferta abierta del tramo es cero y los
  resultados que una búsqueda devuelve a 284★ son **una página de documentación pegada** y **unos
  Términos de Uso de NiceHash** (T36). Fabricar ese componente es fabricar riesgo.
- ⛔ **No se entrega cálculo de Pillar Two / GloBE.** 1★, 0★, 0★, sin licencia.
- ⛔ **No se promete reducción de probabilidad de auditoría.** No es medible y no es nuestro.
- ⛔ **No se promete «cumplimiento»**: se entrega **capacidad probatoria dentro de un plazo**, que es
  lo que un examinador consume.

**Por qué se vende:** la obligación de formato es un coste que el cliente ya paga. **La auditoría
algorítmica es un riesgo nuevo para el que no existe herramienta abierta** — y es el único tramo de
este plano donde lo que falta no es una librería, sino un expediente.

## 🆕 Recetas del pase 19 (2026-11-30) — derecho de la competencia

Todas las piezas nombradas aquí se verificaron el **2026-11-30**: existencia por `git ls-remote`
(con control negativo), metadatos por `gh api search/repositories` con `fork:true`, y licencia por
**lectura byte a byte** del LICENSE en `raw.githubusercontent.com`.

### 🧩 P67 — Cribado de licitaciones para una entidad contratante: **adoptar la tubería, CONSTRUIR el adaptador, y el cribado no sale del perímetro**

El plano tiene motor Apache-2.0 y detector MIT, y **el puente entre los dos no tiene licencia y
lleva siete años sin tocarse**. Esa es la receta.

**Cadena concreta:**

1. **Ingesta** — `open-contracting/kingfisher-collect` (BSD-3-Clause 1.528 B, 23★) contra el portal
   de la entidad. Si el portal corre OpenProcurement, los datos ya salen del motor
   `openprocurement.api` (Apache-2.0 11.342 B, 117★).
2. **Normalización** — `open-contracting/ocdskit` (BSD-3-Clause, 19★) a OCDS canónico, y
   `kingfisher-process` (BSD-3-Clause) para el almacén.
3. 🔴 **EL ENTREGABLE: el adaptador OCDS.** `openprocurement/openprocurement-ocds-mapping` existe,
   tiene 2★, **no tiene fichero de licencia y su último push es 2019-03-26**. **No se importa: se
   reescribe** contra el esquema OCDS publicado, que sí está abierto. Es pequeño, acotado y es la
   partida que justifica el proyecto.
4. **Banderas rojas** — `open-contracting/cardinal-rs` (MIT 1.095 B, 14★, push 2026-11-20) calcula
   los indicadores. La metodología de OCP mapea **73 indicadores** a campos del estándar, así que
   **el catálogo de señales no se inventa: se cita**.
5. **Compuerta determinista, y es obligatoria:** *ninguna cifra del informe puede existir si no se
   resuelve a un indicador de `cardinal-rs` sobre un registro OCDS identificable*. Si no resuelve, el
   informe no compila. (Misma forma que la compuerta `fameio` de energy y la compuerta SHACL.)
6. **El LLM redacta, nunca puntúa.** Escribe el expediente de revisión a partir de los indicadores ya
   calculados.

🔴 **Dos negativas escritas en la propuesta:**
- **No se usa `lib-cove-ocds` dentro del producto.** Es **AGPL-3.0 (899 B, por referencia)**: embebido
  en un SaaS obliga a abrir el servicio. Se usa como **validador externo de conformidad en CI**, en
  su propio proceso, o se sustituye.
- **No se promete detección de cárteles.** La salida es **priorización de la cola de revisión**. La
  propia CMA lo decía de su herramienta: el resultado es *un motivo para preguntar más al licitador
  antes de adjudicar*, no una prueba. Y `kirakorenkov/cartel-detection-ml` lo cuantifica: concentra
  cárteles **10,6× sobre revisión aleatoria** con un **1,7% de tasa positiva** — eso es un
  reordenamiento, no un veredicto. (Ese repo **no tiene licencia**: se cita como referencia
  metodológica, no se empaqueta.)

### 🧩 P68 — Informe pericial de colusión algorítmica: **el único plano de esta KB donde el entregable es evidencia sobre un agente**

Encargo: un cliente despliega (o compra) fijación de precios algorítmica y necesita saber —o
demostrar— si su sistema puede producir resultados supracompetitivos. El contexto lo da la
ejecución: el **DOJ cerró con RealPage un *consent decree* de siete años, inscrito el 19-may-2026,
sin multa y con monitor judicial**, y en un discurso del **14-may-2026** la División advirtió que
perseguirá **responsabilidad penal** bajo la Sherman Act donde competidores usen algoritmos para
coordinar precios. El remedio **no prohibió la fijación algorítmica de precios en general: atacó la
mecánica de los DATOS** (datos no públicos de competidores). *Esa distinción es el alcance del
dictamen.*

**Cadena concreta:**

1. **Arnés** — `luciasauer/algorithmic_pricing_llms` (**MIT 1.099 B, 8★**). ⚠️ **dormido desde
   2025-07-09**: se parte de él y se asume el mantenimiento como partida.
   🔴 **NO se importa ningún derivado del sprint de octubre**: 6 de 9 **no tienen licencia** (T116).
2. **Línea base de aprendizaje por refuerzo** — `kauelopes/algorithmic-collusion-without-deterrence`
   (MIT 1.099 B) replica Calvano et al. (AER 2020) en duopolio Bertrand-logit, y aporta **los dos
   tests que hacen defendible el informe**: re-emparejado con **política congelada** y
   **comprobación de mejor respuesta**. Su resultado es el que hay que citar con cuidado: la
   coordinación sobrevive **porque la desviación nunca se intenta**, no porque castigue.
3. **Detección** — `wguo7/llm-cartel-monitoring` (MIT 1.068 B) aporta el hallazgo operativo:
   **los cárteles LLM engañan a jueces LLM combinados pero NO a los cribados de precios ocultos.**
   🔴 **Consecuencia de diseño, directa: el detector NO se construye como juez LLM. Se construye
   como cribado estadístico de precios, y el LLM sólo redacta.**
4. **Tests de oferta y seguimiento** — `RahulPulidindi/BERTrand` (MIT 1.072 B) para distinguir
   *aceptar una oferta de coludir* de *simplemente seguir una subida* — distinción que es
   exactamente la que separa el acuerdo del paralelismo consciente.
5. **Variables de fragilidad como palancas de remedio** — la literatura de 2026 reporta que la
   heterogeneidad **reduce** el sobreprecio: diferencias de paciencia lo bajan de **~22% a ~10%**, y
   el **acceso asimétrico a datos** a **~7%**. ⚠️ Cifras de *preprint*, se citan atribuidas y nunca
   como umbral de cumplimiento. Operativamente: **el remedio se diseña sobre los datos y la
   heterogeneidad, que es donde el DOJ puso el suyo.**

🔴 **Tres negativas:** no se certifica que un sistema «no colude»; no se promete reducción de riesgo
de investigación; y **no se entrega definición de mercado ni dictamen de dominancia** — esa grada
mide **cero** en todo el plano y es trabajo de abogado, no de ingeniería.

### 🧩 P69 — Expediente de concentración: **adoptar el motor econométrico, declarar su estatus**

1. **Estimación** — `jeffgortmaker/pyblp` (**MIT 1.077 B, 297★, push 2026-11-30**, rama `master`,
   fichero `LICENSE.txt`): demanda BLP y, sobre ella, elasticidades, ratios de desviación, márgenes
   y **simulación de fusiones**.
2. **Calibración y cribados de guidelines** — `Thesimpleex/mergerlab` (MIT 1.074 B, 0★): efectos en
   precio y **sinergias requeridas** a partir de cuotas, precios y márgenes. ⚠️ 0★ y de octubre de
   2026: se usa como **implementación de referencia de la aritmética**, verificando cada fórmula
   contra la guideline citada, no como librería de producción.
3. **Trazabilidad** — cada cifra del expediente debe resolverse a una corrida versionada (datos +
   especificación + semilla). El revisor aquí es una **autoridad**, y la ventaja de una cadena
   abierta sobre un modelo propietario es exactamente ésta.

⚠️ **Declaración obligatoria en la propuesta:** *no se localizó ninguna autoridad de competencia que
use `pyblp` en una revisión oficial de concentración.* Los usos encontrados son académicos y
docentes. Se presenta como **motor econométrico de referencia revisado por pares**, nunca como «lo
que usa el regulador» — afirmación que un oponente refuta en una búsqueda.

### 🧩 Receta 71 — Resolver «¿el regulador publicó su herramienta?» antes de escribirlo (3 llamadas)

Generalización de la pata `org:` de automoción, **corregida con el fallo de este pase**. La pata
`org:` sigue siendo obligatoria, pero **no basta**: puede devolver un repositorio que no es público.

1. `gh api -X GET search/repositories -f q='org:<organismo>' -f per_page=1 --jq '.total_count'`
   → un **422** significa *no existe o no es visible*, **no** «no publica».
2. Si una fuente secundaria dice «disponible en GitHub», **resolver el repositorio**
   (`git ls-remote`). Si no resuelve, buscar en la ficha oficial **cómo se obtiene el acceso**: el
   caso CMA se distribuía **pidiendo credenciales por correo** y hoy está `[Withdrawn]`.
3. Comprobar la **licencia declarada**: *Open Government Licence* y equivalentes **no son licencias
   de software OSI**, igual que CC no lo es (pase 14, Portaria CNJ 7/2020).

**Y antes de declarar vacío el tier, preguntarse la pregunta de T117: ¿la divulgación ayuda o
destruye la función de este software?** Si la destruye —un cribado, un modelo de riesgo, un umbral de
detección— **el vacío es esperado y la respuesta correcta es construir**, no seguir buscando.

---

> ⚠️ **DEFECTO DE NUMERACIÓN PREEXISTENTE, DOCUMENTADO Y NO ARREGLADO A CIEGAS.** Este fichero tiene
> **siete IDs duplicados** desde antes de este pase: **P16, P17, P18, P19, P24, P26 y P27 aparecen dos
> veces cada uno**. Este pase numera **P67–P70** desde el **máximo real (P66)** y **no renumera** los
> bloques en colisión: las referencias cruzadas existentes resuelven a los ocupantes anteriores de
> esos IDs y habría que leer cada una para saber a cuál apunta.
> **La regla correcta para el máximo** (el `tail` ingenuo da orden de fichero, no numérico, y además
> este fichero mezcla `## Pn` con `## 🆕 Pn`):
> `grep -ohE '^#+ (🆕 )?P[0-9]+' compose/patterns.md | grep -oE '[0-9]+' | sort -n | tail -1`

## 🆕 P67 — Reconciliador de LCA declarada contra plantilla real (North America)

**El hueco:** el volcado de OFLC es público y hay seis repos que lo explotan, pero **ninguno cruza lo
que un empleador declaró con lo que ese empleador hace**. Las derivas que generan responsabilidad son
tres y todas son calculables: ocupación distinta de la certificada, salario por debajo del declarado,
centro de trabajo no amparado.

| Pieza | Repo | Licencia (byte-read) |
|---|---|---|
| Volcado LCA + PERM consultable | [`ian-nason/dol-visas-database`](https://github.com/ian-nason/dol-visas-database) | Código **MIT** / datos **dominio público** (README; sin fichero) |
| Normalización por trimestre | [`charlesrhoward/h1b-bench`](https://github.com/charlesrhoward/h1b-bench) | MIT (1.073 B `3df7a5d0c275`) |
| Percentiles salariales de referencia | [`aidanmcjones/h1b-filed-wages-dataset`](https://github.com/aidanmcjones/h1b-filed-wages-dataset) | **CC0-1.0** (7.047 B `6d489af62926`) |
| Fachada MCP para el agente | [`ujjwalredd/H1B-Sponsor-MCP`](https://github.com/ujjwalredd/H1B-Sponsor-MCP) | MIT (1.084 B `dcb867587d7a`) |

**Cableado:** `h1b-bench` normaliza los `.xlsx` trimestrales a parquet → se cargan en la DuckDB de
`dol-visas-database` → **deduplicación obligatoria por expediente antes de contar** (una fila es una
aparición en un volcado, no un caso: certificado-y-luego-retirado aparece varias veces) → unión con
el HRIS por FEIN + ocupación + centro → `h1b-filed-wages-dataset` aporta el percentil de contraste →
el MCP expone tres herramientas al agente: `ocupación_divergente`, `salario_bajo_declarado`,
`centro_no_amparado`.

**Entregable: REPORTE DE EXCEPCIONES, no un dashboard.** Y tres líneas en el SOW:
(1) **no se integra con E-Verify ni presenta ante DHS** — ese canal exige alta y credenciales de la
empresa; (2) **una LCA presentada no prueba que el puesto existiera ni que el visado se concediera**;
(3) la deduplicación se documenta, porque sin ella el informe **infla la exposición** del cliente.

## 🆕 P68 — Pre-chequeo de elegibilidad del A1 y del destacamento (EMEA)

**El hueco:** cero repos en alemán y en francés sobre la obligación de declarar. Y la reforma citada
del Reg. (CE) 883/2004 convierte el A1 en un problema **anticipado**: si exige **cobertura previa de
3 meses consecutivos** y **solicitud antes del inicio**, la pregunta deja de ser administrativa y
pasa a ser *«¿es esta persona elegible, y desde cuándo?»* — que es cálculo, y es lo que no existe.

| Pieza | Repo / fuente | Licencia |
|---|---|---|
| Aritmética de días (90/180 y por entrada) | [`eladkishon/schengen-calculator`](https://github.com/eladkishon/schengen-calculator) | MIT (1.067 B `8e8e38f2a24d`) |
| Motor de entrevista guiada y documentos | [`jhpyle/docassemble`](https://github.com/jhpyle/docassemble) | MIT (**ya en esta KB**) |
| De formulario a entrevista ejecutable | [`SuffolkLITLab/docassemble-AssemblyLine`](https://github.com/SuffolkLITLab/docassemble-AssemblyLine) | MIT (1.109 B `6e525ea1d363`, **ya en esta KB**) |
| Canal vinculante | **SIPSI (FR) / LIMOSA (BE) / A-Meldesystem (AT)** — nacionales, con credenciales | n/a |

**Cableado:** `docassemble` + `AssemblyLine` para la captura (son motores de formulario, y la
declaración de destacamento **es** un formulario) → regla de elegibilidad del A1 como **tabla de
reglas con procedencia y fecha de lectura**, nunca cableada → `schengen-calculator` para la
aritmética de presencia → salida como **paquete de declaración por país**, listo para que una persona
lo presente en el canal nacional.

> **El agente NO presenta.** No por prudencia genérica: porque el canal nacional exige credenciales
> de la empresa y porque la declaración la firma la empresa. Y **la tabla de reglas lleva la fecha de
> lectura en cada fila** — este pase no pudo leer EUR-Lex (HTTP 000) y las fuentes secundarias
> discrepan sobre si la reforma aplica desde 2026 o desde 2028. Un calendario cableado sobre eso es
> una bomba de relojería; una tabla fechada es un activo que se revalida.

## 🆕 P69 — Registro de reglas con procedencia para el reloj del FRRO (APAC / India)

**El hueco, y es de método antes que de software:** el plazo mismo está en disputa. Unas fuentes
dicen **antes del día 180**, otras que el visado de empleo mantiene **14 días desde la llegada**.
Un engagement que elija una y la cablee acierta o falla por azar.

| Pieza | Repo | Licencia |
|---|---|---|
| Gestión de expediente (patrocinio del empleador) | [`amitsaini2025/migrationmanager2`](https://github.com/amitsaini2025/migrationmanager2) | **MIT por referencia en README**, sin fichero → usar con reserva |
| Gestión anclada a fuente oficial (patrón a imitar) | [`LeeKhim28/immigration-flow`](https://github.com/LeeKhim28/immigration-flow) | MIT (1.065 B `19a3e9c2e8d6`) |
| Entrevista y documentos | [`jhpyle/docassemble`](https://github.com/jhpyle/docassemble) | MIT (ya en esta KB) |

**Cableado:** el primer entregable **no es un calendario, es un registro de reglas**: una fila por
regla con `jurisdicción | regla | plazo | fuente | fecha_de_lectura | grado (primaria/secundaria) |
conflicto_conocido`. El reloj se **deriva** de esa tabla; cuando dos fuentes discrepan, el agente
**emite las dos fechas y escala**, no promedia. `immigration-flow` es el patrón a imitar por su
anclaje declarado a fuente oficial; `migrationmanager2` aporta el modelo de patrocinio del empleador
y el Form 956 australiano.

**Alcance por país, no por región**, y la razón es medible: `work visa india employment compliance`
**0**, `在留カード 外国人 管理` **0**, Singapur **1 y fuera de dominio**. No hay sustrato APAC común.

## 🆕 P70 — Censo de la regla de los 2/3 brasileña (LATAM)

**El hueco, y es el entregable más barato del plano:** Brasil exige que **al menos dos tercios de la
plantilla** de la empresa sean brasileños. Es el **único punto del plano donde el deber migratorio se
calcula enteramente con datos de RRHH que la empresa ya tiene** — y no existe en abierto
(`CRNM policia federal estrangeiro` **0**, `INM mexico tramite migratorio` **0**).

| Pieza | Repo | Licencia (byte-read) |
|---|---|---|
| Operación de expedientes con pista de auditoría | [`alexander-tinoco/tramex-etl`](https://github.com/alexander-tinoco/tramex-etl) | MIT (1.072 B `4edcd9d89276`) |
| Entrevista y documentos (es/pt) | [`jhpyle/docassemble`](https://github.com/jhpyle/docassemble) | MIT (ya en esta KB) |

**Cableado:** censo de plantilla por nacionalidad y establecimiento → ratio 2/3 **con serie temporal,
no foto fija** (una contratación o una baja puede romper el ratio sin que nadie lo note) →
alerta **antes** de que una contratación prevista lo rompa, que es el momento en que el dato vale →
`tramex-etl` aporta el modelo de auditoría; la autorización de residencia ante el Ministerio de
Justicia (30–45 días citados) entra como **plazo de planificación**, no como trámite automatizable.

**Advertencia de alcance:** `tramex-etl` es herramienta de **emigración de salida** (nombra Canadá
entre destinos). Reutilizar su modelo de datos para un deber **de entrada** en Brasil exige
reescribir las entidades de trámite; lo aprovechable es la pista de auditoría y el cifrado de
credenciales, no el catálogo de trámites.

> **La frontera, igual que en P67–P69:** el agente **calcula, arma y recomienda**; el humano
> responsable **presenta y firma**. En este plano hay dos motivos propios y no son retóricos:
> la I-9 la firma una persona física bajo apercibimiento, y el asesoramiento migratorio es
> **actividad reservada** — el caso ENTER brasileño ya en esta KB muestra al colegio de abogados
> demandando por actos reservados ejecutados por IA.

---

## 🆕 Pase 21 (2026-12-01) — recetas del plano de la PRESENTACIÓN (`P71`–`P74`)

> 🔢 **NUMERACIÓN: `P71`–`P74` se asignan desde el MÁXIMO REAL, que es `P70`.** Y queda anotado un
> defecto preexistente que **no se arregla a ciegas**: este fichero tiene **once IDs duplicados** —
> `P9`, `P11`, `P16`, `P17`, `P18`, `P19`, `P37`, `P39`, `P67`, `P68` y `P69` aparecen **dos veces**
> cada uno (70 IDs distintos en 74 encabezados). Renumerar rompería las referencias cruzadas
> existentes, que resuelven a los **ocupantes anteriores** de esos IDs: hay que leer cada referencia
> para saber a cuál apunta.
>
> 🔧 **Y el defecto de instrumento que casi lo repite, por segunda vez en la flota:**
> `grep -oE '^## P[0-9]+'` **devuelve 4** como máximo en este fichero, porque **los encabezados
> llevan el marcador `🆕` antes del ID** (`## 🆕 P70 — …`) y el ancla `^## P` no los ve. La KB de
> automotive registró la variante de este error (orden de fichero en vez de orden numérico). **La
> regla correcta aquí es anclar al encabezado y no al prefijo:**
> `grep -E '^#{2,4} ' compose/patterns.md | grep -oE '\bP[0-9]+' | grep -oE '[0-9]+' | sort -n | tail -1`.

### `P71` — Pre-vuelo de admisibilidad ECF (**North America**): rechazar antes de transmitir, porque transmitir no se puede

**El problema de negocio.** En los tribunales estatales de EE. UU. sólo un **EFSP acreditado** puede
transmitir, y `efsp electronic filing service provider tyler` devuelve **0 repos**. Un rechazo del
EFSP llega **tarde**, con un motivo opaco, y el plazo sigue corriendo. **Lo vendible es todo lo que
pasa antes del envío.**

**Cómo se cablea.**
1. **Sustrato**: [`ustaxcourt/ef-cms`](https://github.com/ustaxcourt/ef-cms) —**dominio público de
   los EE. UU. + renuncia mundial** (1.326 B `e53f9b952237`)— como **modelo de dominio** de
   expediente, parte y escrito. Es el único sustrato judicial de esta flota que se puede customizar y
   entregar **sin obligación de atribución ni de apertura**.
2. **Gramática del mensaje**: los **XSD normativos de ECF 5.01**
   ([`oasis-tcs/legalxml-courtfiling-5.0-spec`](https://github.com/oasis-tcs/legalxml-courtfiling-5.0-spec)),
   con la *court policy* del tribunal concreto como tabla de configuración, **no** como código.
   ⚠️ **Los XSD están bajo términos IPR de OASIS, que NO son una licencia OSI**: revisión legal antes
   de vendorizarlos.
3. **Referencia de diseño**:
   [`digitalservicebund/a2j-xjustiz-bridge`](https://github.com/digitalservicebund/a2j-xjustiz-bridge)
   (MIT). No se reutiliza su código —es otro formato— sino su **tesis**: componer mensajes
   *garantizados válidos* en origen.
4. **Salida**: no un *dashboard*, sino un **dictamen de rechazo legible** por regla incumplida, con
   el artículo de la *court policy* citado.

**Lo que hay que escribir en el SOW, literalmente:** *«el entregable no es un EFSP y no transmite al
tribunal»* — la misma cláusula que `P59` fijó para el registro de dispositivos de NA.

### `P72` — Validador XJustiz como servicio (**EMEA**): el formato es público, la pasarela no

**Por qué este plano sí tiene sustrato.** Dentro de Alemania, el **formato** produjo 6 repos (3 MIT,
2 con push en 48 h, firmados por el **Estado federal** y por el **Ayuntamiento de Múnich**) y la
**pasarela** produjo un tema de CSS. **Se construye sobre el formato.**

**Cómo se cablea.**
1. **Esquema permisivo**: [`l-pagel/X.Justiz.Core`](https://github.com/l-pagel/X.Justiz.Core)
   (**MIT**, 1.071 B `093f3d97bbc9`) como núcleo embebible.
2. **Composición válida**: `a2j-xjustiz-bridge` (**MIT**) para generar mensajes que validan por
   construcción.
3. **Lectura de autos**: [`beaexpert/akteneinsicht-api`](https://github.com/beaexpert/akteneinsicht-api)
   **eligiendo la rama `BSD-3-Clause`** de su doble licencia (331 B `938a1a87f47c`). Dejar la
   elección **escrita en el fichero de cumplimiento del entregable**, porque una doble licencia sin
   elección documentada es una ambigüedad que se hereda.
4. **Oráculo de pruebas diferenciales**: [`digidigital/openXJV`](https://github.com/digidigital/openXJV)
   es **GPL-3.0** (35.149 B `3972dc9744f6`) → **sólo como proceso separado y fuera del entregable**,
   para comparar su lectura de un fichero contra la propia. **No vendorizar.**
5. **Visor de lo ya presentado**: [`it-at-m/eNoVa-Editor`](https://github.com/it-at-m/eNoVa-Editor)
   (MIT) como referencia de un esquema `enova` concreto.

### `P73` — Espejo inmutable de jurisprudencia coreana (**APAC**): el repo avisa de que reescribirá su historia

**El problema, y está declarado por el propio proveedor del dato.**
[`legalize-kr/precedent-kr`](https://github.com/legalize-kr/precedent-kr) (**139★**, push de hoy)
ofrece la jurisprudencia coreana con **la fecha de fallo como fecha de commit** —una propiedad
preciosa para fechar una cita— y **al mismo tiempo advierte en la línea 7 de su README que ejecutará
`force-push` y cambiarán todos los hashes.** Citar «el commit `abc1234`» en un dictamen es construir
sobre arena **con el aviso puesto**.

**Cómo se cablea.**
1. **Ingesta eligiendo MIT**: [`legalize-kr/legalize-pipeline`](https://github.com/legalize-kr/legalize-pipeline)
   es **MIT OR Apache-2.0** (`LICENSE-MIT` 1.107 B `c722cda3952f`); se **elige MIT** y se documenta.
2. **Espejo propio, inmutable y fechado** de `precedent-kr`: instantáneas con hash propio y sello de
   tiempo, porque el hecho que se discute es *«esta sentencia decía esto EN ESTA FECHA»*. Es la misma
   mecánica que `P59` exigió para el registro de dispositivos de NA, por la misma razón.
3. **Capa de consulta**: [`SeoNaRu/lexguard-mcp`](https://github.com/SeoNaRu/lexguard-mcp) (**135★**)
   ⚠️ **presupuestando su cláusula añadida**: si el entregable se vende, hay que incluir el aviso de
   copyright **en materiales que ve el cliente final** (documentación de producto, pantalla de
   créditos o metadatos del paquete). **Es una partida de trabajo, no una nota al pie.**
4. **Capas vecinas**: `kimlawtech/korean-contracts` (Apache-2.0) para generación contractual, y
   `hellboy84/hanreikensaku-mcp` (MIT) si el alcance se extiende a Japón.

**Dos capas de derechos, no una.** En `precedent-kr` el **texto de las sentencias** es obra pública
del Gobierno coreano y la **estructura/metadatos** es MIT: un entregable que redistribuya ambas cosas
tiene **dos regímenes distintos en el mismo paquete** y la nota de terceros debe separarlos.

### `P74` — Puente MNI por tribunal (**LATAM/Brasil**): son N integraciones, no una

**El error de alcance que este patrón existe para evitar.** «Integrar con el PJe» suena a una
integración y **no lo es**: el PJe corre en **una instancia por tribunal** y **cada tribunal define su
propio credenciamento**, con el MNI expuesto en versiones **2.2.2 / 2.2.3 / 3.0.0**. Vender «una
integración» es prometer lo que el diseño no permite.

**Cómo se cablea.**
1. **Adaptador de versión**: una interfaz única por detrás de las tres versiones del MNI, con la
   versión **detectada por tribunal** y registrada en el expediente de la operación.
2. **Credencial como configuración por tribunal**, nunca como secreto global: el presupuesto crece
   con **N tribunales en alcance**, y el SOW enumera los N.
3. **Lo que ya duele, primero**: [`ragrezende/doc-fracionado`](https://github.com/ragrezende/doc-fracionado)
   (**MIT**, 1.071 B `306b8646dc75`) parte PDFs para el *peticionamento* de Projudi, PJe y e-SAJ
   porque **cada tribunal impone un límite de tamaño**. El primer entregable útil no es razonamiento
   jurídico: es **que el escrito quepa y se parta bien**.
4. **Unir con el lado de la lectura, que ya está maduro**:
   [`DeHor-Labs/mcp-juridico-brasil`](https://github.com/DeHor-Labs/mcp-juridico-brasil) (**145★**,
   MIT) y [`rvsanches/skills-datajud-djen`](https://github.com/rvsanches/skills-datajud-djen) (35★,
   MIT), **ya en esta KB**, sobre DataJud/DJEN. **Lo que ningún repo hace es unir la consulta al acto
   de presentar** — y ahí está el producto.

> **La frontera, igual que en `P58`–`P61` y `P67`–`P69`: el agente CALCULA, ARMA y RECOMIENDA; el
> humano responsable PRESENTA y FIRMA.** En este plano el motivo es más duro que en los anteriores y
> no es retórico: **la presentación es un acto procesal con plazo y con firma**, el acuse es el
> documento que prueba que se hizo en plazo, y en Brasil el caso **ENTER** —ya en esta KB— muestra al
> colegio de abogados demandando por actos reservados ejecutados por IA. **Un agente que presente por
> sí mismo no comete un error técnico: comete un acto reservado.**

## 🆕 Pase 22 (2026-12-02) — recetas del plano de la **PRUEBA** (`P75`–`P78`)

> Las cuatro recetas comparten una regla de arquitectura que sale de T111/T113: **invocar el motor
> forense como proceso y hablar CASE-UCO; no vendorizar `tsk/` y no envolver volatility en privado.**

### 🆕 P75 — Pipeline de prueba digital con frontera de licencia explícita (las cuatro regiones)

**Problema.** El cliente necesita adquirir, analizar y presentar prueba digital, y el entregable tiene
que poder quedarse cerrado.

**Receta, con la frontera marcada en cada salto:**

1. **Adquisición** — [`Velocidex/WinPmem`](https://github.com/Velocidex/WinPmem) (**Apache-2.0**,
   11.365 B `81c873e2863d`) para memoria y [`ForensicArtifacts/artifacts`](https://github.com/ForensicArtifacts/artifacts)
   (**Apache-2.0**, 11.325 B `cb5e8e7e5f4a`) como catálogo declarativo de *qué* recoger. Ambos
   permisivos ⇒ **se pueden embarcar**.
2. **Hash en el momento de la adquisición y otra vez antes de presentar.** No es un detalle técnico: la
   FRE 902(14) exige comparar los dos valores, y sin el primero la regla **no se puede usar**.
3. **Parseo** — [`log2timeline/plaso`](https://github.com/log2timeline/plaso) (**Apache-2.0**) y
   [`omerbenamram/evtx`](https://github.com/omerbenamram/evtx) (**MIT/Apache-2.0 a elección**).
4. **Motor de sistema de ficheros** — `sleuthkit` **como proceso externo**, nunca vendorizado: el núcleo
   `tsk/` es **IPL-1.0/CPL-1.0**. Se consume su salida **CASE-UCO** (`case-uco/java/**`, 80 ficheros
   **Apache-2.0** dentro del árbol copyleft).
5. **Normalización** — [`casework/CASE`](https://github.com/casework/CASE) + [`ucoproject/UCO`](https://github.com/ucoproject/UCO)
   (**Apache-2.0**, 11.357 B `c71d239df917`) como idioma común. **Todo lo propio se construye sobre el
   JSON-LD**, no sobre las estructuras internas de ninguna herramienta.
6. **Caso y colaboración** — [`dfir-iris/iris-web`](https://github.com/dfir-iris/iris-web)
   (**LGPL-3.0**, 7.652 B `e3a994d82e64`) con [`iris-module-interface`](https://github.com/dfir-iris/iris-module-interface):
   **la LGPL permite enlazar módulos propietarios** ⇒ es el único punto del pipeline donde conviene
   integrarse por enlazado.
7. **Lo que NO entra en el entregable cerrado**: `velociraptor` (**AGPL-3.0**, 26.863 B `7ac06516da1f`),
   `hayabusa` (**AGPL-3.0**, 34.353 B), `TheHive` (**AGPL-3.0**), `chainsaw` (**GPL-3.0**, en `LICENCE`)
   y **cualquier envoltorio propio de `volatility3`** (VSL 1.0). Se despliegan **como servicios
   separados del cliente**, operados por el cliente, o no se usan.

**Error de alcance que esta receta evita:** prometer «cadena de custodia garantizada». La cadena la
garantiza un procedimiento con un humano responsable; el software **produce las evidencias de que el
procedimiento se siguió**.

### 🆕 P76 — El agente forense de sólo-lectura (patrón de diseño, no producto)

**Hallazgo que lo motiva:** los arneses de 2026 del plano convergen en **herramientas tipadas sin shell**
—`calebevans/mulder` expone 35+ herramientas como **140+ operaciones MCP tipadas**, y varias entradas
declaran no exponer escritura, borrado ni ejecución de shell.

**Receta:**
1. Servidor MCP con **operaciones tipadas y sólo-lectura** sobre una copia de trabajo; el original
   montado **read-only** y verificado por hash antes y después.
2. **Sin herramienta de shell.** La ausencia de shell no es higiene de seguridad: es que **el agente no
   puede alterar el vestigio**, y eso es exactamente lo que hay que poder declarar ante un tribunal
   brasileño bajo los arts. 158-A a 158-F.
3. **Log de auditoría encadenado por hash** de cada operación del agente — tomar el patrón de
   [`efij/AgentDFIR`](https://github.com/efij/AgentDFIR) (**MIT**, 1.069 B `ac45ec33c302`), que ya
   encadena por hash e ingiere spans OpenTelemetry GenAI y logs de servidor MCP.
4. **La trampa de licencia, explícita:** si una de esas operaciones tipadas ejecuta `volatility3` y
   parsea su salida, **el servidor MCP es una *Addition* bajo la VSL 1.0 y hay que publicarlo en
   fuente**. Dos salidas legítimas: (a) publicar el adaptador de volatility como componente aparte y
   permisivo, aislando el resto del producto; (b) sustituir memoria por otra herramienta. **La ruta que
   NO existe es un fork privado.**

> **Por qué importa el punto 4:** `mulder` luce un badge **Apache-2.0** —que dice «puedes quedarte tus
> cambios»— mientras la herramienta que conduce dice lo contrario **sobre el mismo entregable**. El
> badge visible es el permisivo y el deber real es el del envoltorio.

### 🆕 P77 — Censo de régimen de prueba: cruzar dos tablas que el cliente **ya tiene** (las cuatro regiones)

**El hueco real** (T115): nadie responde «este expediente va a São Paulo y a Delhi; **qué documento
emito, con qué hash, firmado por quién**». Y no hay nada que predecir: son dos tablas que el cliente ya
posee.

**Receta, deliberadamente pequeña:**
1. **Tabla A — expedientes × foro de destino.** Ya está en su gestor de casos.
2. **Tabla B — foro × objeto jurídico exigido**, con las seis entradas verificadas de este pase:
   **EEUU** certificación de persona cualificada comparando hashes (FRE 902(14)); **Canadá** prueba de
   integridad **del sistema** (CEA s.31.2, presunción en s.31.3); **UE** Orden Europea de Producción o
   Conservación al representante designado (Reg. 2023/1543, aplicable 18-ago-2026; conservación 60 días
   + 30); **India** certificado del *Schedule* en **dos partes** con hash y algoritmo (BSA §63);
   **China** anclaje con firma, sello de tiempo y verificación de hash para activar la presunción
   (Online Litigation Rules del SPC); **Brasil** etapas tasadas del CPP 158-A a 158-F.
3. **Salida**: por expediente, el **documento exigido**, **quién lo firma** y **qué dato técnico debe
   contener**. Eso es todo. Un `JOIN` con procedencia, no un motor de inferencia.
4. **Procedencia obligatoria por fila**, y marcando lo disputado como disputado: si el §63 admite SHA-1
   y MD5 o sólo SHA-256 **las fuentes discrepan**, y la supuesta sentencia del Supremo indio de
   mayo-2026 **no se localizó**.

**Error de alcance que evita:** vender un «motor de decisión regulatoria» de prueba digital. Lo que falta
es **cruzar dos tablas y citar la fuente**; el valor está en la procedencia, no en el modelo.

### 🆕 P78 — Puente CASE-UCO: el adaptador que vale en los cinco regímenes (EMEA / APAC)

**Por qué.** Los cinco objetos jurídicos de T115 piden **documentos distintos sobre los mismos hechos**.
Mantener cinco pipelines es insostenible; mantener **un grafo y cinco plantillas de salida** no.

**Receta:**
1. **Un grafo CASE/UCO** como única representación de los hechos del caso (Apache-2.0 en los dos repos
   ⇒ sin fricción). `casework/case-mappings` ya cubre **BulkExtractor, Cellebrite, NSRL y Sleuthkit**:
   el puente desde herramienta comercial **ya existe y es permisivo**.
2. **Ingesta**: informe CASE-UCO de Autopsy (`CaseUcoReportModule`) + salida de plaso normalizada.
3. **Cinco renderizadores de salida** sobre el mismo grafo: certificación 902(14) (EEUU), declaración de
   integridad de sistema (Canadá), respuesta a Orden Europea de Producción (UE), **Parte A / Parte B**
   del §63 (India) y acta de etapas del CPP (Brasil). El grafo no cambia; **cambia la plantilla**.
4. **Para India se puede partir de código existente**:
   [`P-Prajwal1973/Section63_Plus`](https://github.com/P-Prajwal1973/Section63_Plus) es **MIT**
   (1.066 B `a5f588e8a3ed`) ⇒ adoptable. Los otros dos (`Attesta`, `section63bsa`) **no tienen fichero
   de licencia**: se pueden **leer como especificación del formulario**, no reutilizar como código.
   Pedir el grant es más barato que reimplementar; **hasta que llegue, no entran**.
5. **Para EEUU hay que escribirlo**: no existe herramienta abierta de 902(14) (hueco verificado).

**Dependencia política a vigilar en EMEA:** el Reg. 2023/1543 es aplicable desde el 18-ago-2026, pero la
Comisión envió **cartas de emplazamiento a 22 Estados miembros el 27-mar-2026** por no comunicar la
transposición completa de la Directiva 2023/1544 que lo acompaña. **Dinamarca no está vinculada.** Es
decir: el reglamento rige y **la infraestructura nacional de designación de representantes está
incompleta en la mayoría de los Estados** ⇒ en un engagement EMEA, el eslabón que falla no es técnico,
es **a quién se dirige la orden**.

---

## 🆕 Pase 23 (2026-12-04) — recetas del plano de la **EJECUCIÓN** (`P79`–`P82`)

> Las cuatro parten de un hecho medido en este pase: **el eslabón obligatorio (certificado del art. 53,
> título ejecutivo europeo, orden de retención de cuentas) no tiene NI UN repo abierto, y el eslabón
> de descubrimiento de activos tiene DIEZ.** Ninguna receta promete automatizar el procedimiento: las
> cuatro automatizan **la decisión** y **la búsqueda**, que es donde hay materia.

### 🆕 P79 — Selector de jurisdicción de ataque para cobro en EEUU (North America)

**Problema real:** el cliente tiene una sentencia extranjera y un deudor con activos en varios
estados. La pregunta que cuesta dinero no es «cómo ejecuto», es **«dónde ejecuto primero»**.

**Por qué es una receta y no un informe:** el régimen estadounidense es un mosaico **enumerable** —
acta de 2005 (**29 estados + DC**), acta de 1962 (**9 estados** + Islas Vírgenes), ninguna de las dos
(resto, **en disputa entre fuentes**), más la **Uniform Registration of Canadian Money Judgments Act**
(**6 estados**, vía corta sólo para deudores canadienses), menos las **materias excluidas** (fiscal,
multas y sanciones, familia).

**Cómo se monta, con las piezas verificadas en este pase:**
1. **Tabla de reglas con procedencia**, un registro por estado: acta vigente, fecha, cita, fuente y
   `fetched_at`. **Es contenido curado, no un modelo** — y por eso hay que versionarla y fecharla.
2. **Catálogo de tribunales:** [`freelawproject/courts-db`](https://github.com/freelawproject/courts-db)
   (**BSD-2-Clause**, 1.326 B `db2c3c974a69`) da la tabla de juzgados que normalmente falta.
3. **Verificación documental** del título y de los antecedentes: `juriscraper` (**BSD-2-Clause**) para
   recolectar, `eyecite` (**BSD-2-Clause**) para resolver las citas del expediente, y
   [`freelawproject/courtlistener-api-client`](https://github.com/freelawproject/courtlistener-api-client)
   (**BSD-2-Clause**) para consultar CourtListener **como servicio**.
4. **Capa agéntica:** `blakeox/courtlistener-mcp` (**MIT** 1.069 B) o `cyanheads/courtlistener-mcp-server`
   (**Apache-2.0** 11.317 B). **NO** `Vaquill-AI/courtlistener-mcp`: su *upstream* es **PolyForm
   Noncommercial** (ver `agents/top.md`, defecto nº 14).
5. **Salida:** ranking de estados con la regla aplicable citada, señal de materia excluida y aviso
   explícito de deudor canadiense.

**Frontera de licencia:** todo el *stack* es BSD/MIT/Apache ⇒ **empotrable en entregable propietario**.
**No se forkea `courtlistener` (AGPL-3.0)**; se consume por API.
**Lo que NO hace:** no redacta ni presenta nada ante un tribunal. **Decide el orden; el abogado actúa.**

### 🆕 P80 — Consolidador permisivo del volcado de subastas judiciales (EMEA)

**Problema real:** seis equipos han resuelto por separado la ingesta de los portales de subastas de
Italia y España. **Cinco de los seis no tienen fichero de licencia**, cada uno tiene su esquema, y
ninguno es redistribuible. Un *engagement* no puede partir de ninguno.

**La jugada no es scrapear mejor: es ser el único que se puede redistribuir.**
1. **Esquema común** para «lote subastado»: tribunal, nº de procedimiento, tipo de bien, tasación,
   puja mínima, fechas, `source_url`, `fetched_at`. **Ese esquema es el activo**, porque hoy no existe.
2. **Reimplementar la ingesta** de los dos volcados estatales (**Portale Vendite Pubbliche** italiano,
   **subastas del BOE** españolas) **bajo MIT o Apache-2.0**. Se documentan como **referencia de
   comportamiento** (qué campos publica cada portal) los seis repos existentes —
   `gerardpepper/aste-italia`, `dedoitalia/aste-data`, `ayrtondavoli97/italy-judicial-auctions-scraper`
   (**140+ tribunales**, la cobertura más amplia), `Chry1911/AsteGiudiziarie` (**Unlicense**, único
   redistribuible), `jmt-es/subastas-boe`, `INFIGE/subastas-boe-web` — **sin copiar código de los cinco
   que no tienen grant**. Esa distinción es el núcleo jurídico de la receta.
3. **Patrón de publicación que ya funciona en el plano:** `dedoitalia/aste-data` regenera un volcado
   **por municipio con GitHub Actions**. Es el modelo «volcado del Estado → dataset versionado» del
   pase 20, y conviene copiar **la forma**, no el código.
4. **Capa agéntica encima:** cruce contra el inventario de deudores del cliente y alerta por
   coincidencia de titular. Aquí sí hay trabajo de modelo (normalización de nombres y direcciones).

**Lo que NO hace:** no genera el certificado del art. 53 ni el título ejecutivo europeo. **Ese es el
hueco limpio del plano y está declarado como falsador, no vendido como capacidad.**

### 🆕 P81 — Corpus de reciprocidad para ejecución en China (APAC)

**Problema real:** desde la reforma procesal de 2023 (vigente **1-ene-2024**), los tribunales chinos
admiten **reciprocidad presunta**: basta que la ley del país de origen *permitiría* ejecutar una
sentencia china. **La pregunta dejó de ser «¿hay precedente?» y pasó a ser «¿qué dice la ley del otro
país?»** — es decir, pasó de ser un hecho a ser un **documento**. Y los documentos se indexan.

**Cómo se monta:**
1. **Un registro por jurisdicción de origen**: qué norma regula allí la ejecución de sentencias
   extranjeras, texto citado, fecha de la norma, fuente y `fetched_at`, más la conclusión
   (¿permitiría ejecutar una sentencia china?) **y la evidencia separada de la conclusión**.
2. **Agente de redacción y revisión** sobre `zh-xx/legal-assistant-skills` (**Apache-2.0**, 11.357 B
   **`c71d239df917` canónico**) y, para el eje japonés, `bidaul/professional-legal-prompts` (**MIT**,
   1.067 B). Los dos son *skills* portables ⇒ se integran en el flujo del despacho, que es la dirección
   que las fuentes de esta ventana señalan (**agentes EMPOTRADOS**, no autónomos).
3. **Regla de presentación obligatoria:** cada afirmación sale con su cita y su fecha, y las cifras de
   magnitud (las **32 sentencias reconocidas 2016-2025**) salen **marcadas como fuente secundaria no
   verificada**, porque lo son.
4. **Aviso de diseño comercial que hay que dar aunque reduzca el alcance:** varias fuentes coinciden en
   que ejecutar una **sentencia** en China sigue siendo menos predecible que ejecutar un **laudo
   arbitral**. ⇒ **Si el contrato aún no está firmado, la recomendación correcta puede ser una cláusula
   arbitral, no un producto de ejecución.** Decirlo vende menos y es lo que corresponde.

### 🆕 P82 — Extensión multinación del descubrimiento de activos, partiendo de los dos MIT de LATAM

**Problema real:** un acreedor con sentencia necesita saber **qué patrimonio tiene el deudor y dónde**,
de forma continuada, porque el patrimonio cambia. Esto es lo único de todo el plano que es
automatización pura — y es exactamente por lo que tiene diez implementaciones.

**Por qué se parte de LATAM y no de EMEA:** porque es donde está el *grant*. **Los dos repos base
tienen licencia MIT leída por bytes y los dos tienen push de esta misma semana**:
[`josebarnetche/auction-scraper`](https://github.com/josebarnetche/auction-scraper) (**MIT** 1.077 B
`be9edd601bf7`, Argentina, **2026-12-03**) y
[`lombana-camilo/judicial-auction`](https://github.com/lombana-camilo/judicial-auction) (**MIT**
1.076 B `958f7e8c9ce1`, Colombia, **2026-12-01**).

**Cómo se monta:**
1. **Un adaptador por portal nacional**, detrás de la interfaz común de P80. Argentina y Colombia
   vienen ya resueltos y **se pueden forkear legalmente**; Taiwán
   (`kscheng5201/judicial-auction-valuator`) sirve de **especificación funcional** de la valoración
   pero **no se copia** (sin fichero de licencia).
2. **Cruce con el inventario del cliente** y con la pregunta de jurisdicción: si el deudor tiene
   activos en **Uruguay**, hay vía de convenio hacia Europa y el Reino Unido (en vigor **1-oct-2024**);
   si los tiene en Brasil, hay que pasar por **homologación del STJ** — y desde el **4-feb-2026** la
   puede pedir **cualquier tercero con interés jurídico directo**, no sólo las partes, lo que **amplía
   quién puede ser el cliente** (cesionarios, aseguradoras subrogadas).
3. **Vigilancia continua, no consulta puntual:** el valor está en detectar la aparición de un bien,
   así que el entregable es un **bucle con estado e histórico**, no un informe.
4. **Agente en español** sobre `betobetico/claude-para-abogados` (**Apache-2.0** 11.358 B) para la capa
   de redacción regional.

**Frontera de licencia del entregable:** MIT + Apache-2.0 ⇒ limpio.
**Lo que NO hace, y va en el SOW:** no embarga. Localiza, cruza y avisa. **El mandamiento lo firma un
juez y lo ejecuta un agente judicial, y no hay repositorio abierto en el mundo que intervenga en ese
paso — `zwangsvollstreckung` da CERO repos en GitHub.**

## 🆕 Pase 24 (2026-12-04) — recetas del plano de la **ACCIÓN COLECTIVA** (`P83`–`P86`)

Las cuatro se construyen sobre activos **verificados byte a byte en este pase** (ver
`agents/top.md` y `repos/foundations.md`). Ninguna requiere un componente que no exista.

### 🧩 P83 — Registro unificado de *settlements* con **arrastre de atribución** (las cuatro regiones, datos US)

**El problema:** los dos únicos registros abiertos del plano no se pueden unir. 7 columnas contra 5,
**sin identificador común**, y **la licencia de los dos vive en el README**, así que ningún *gate*
de CI va a decirte que debes atribuir.

**Repos exactos:**
- [`96ssg/class-action-settlements-data`](https://github.com/96ssg/class-action-settlements-data) —
  265 filas, `name,category,payout,proof_required,claim_deadline,official_claim_site,claimday_page`.
  **CC BY 4.0 en README.** Atribución exigida: `Claimday (claimday.96ssg.com)` **con enlace**.
- [`rezearcher/open-class-action-settlements`](https://github.com/rezearcher/open-class-action-settlements)
  — 126 filas, `name,deadline,official_url,details_url,source`. **CC BY 4.0 en README**, con
  atribución aguas arriba a **SettleSignal** para las filas `source = SettleSignal`.

**Cableado:**
1. `git clone --depth 1` de ambos. **Volver a leer el README en cada ejecución** y abortar si la
   cadena de licencia cambió: es el único sitio donde vive la concesión.
2. Unir por **nombre normalizado** (`re.sub(r'[^a-z0-9]','',name.lower())`). **Rendimiento medido
   en este pase: 109 de 126 = 86,5 % de coincidencia exacta. Unión ≈ 282 *settlements* únicos.**
3. Para el 13,5 % restante, *fuzzy* sobre el nombre con umbral y **revisión humana**: no hay
   identificador público de *settlement* y el nombre lo redacta el administrador.
4. **Precedencia de campos:** `proof_required`, `payout` y `category` **solo** existen en Claimday;
   `official_url` apunta al **formulario** solo en SettleSignal. Unir, no elegir.
5. **Emitir un fichero `ATTRIBUTION.md` generado**, con las dos cadenas y sus enlaces, y hacer que
   el *build* falle si falta. **Esta es la parte que nadie hace** y es la que convierte un dato
   «sin licencia» en un dato utilizable.

**Entregable:** un registro de ~282 *settlements* con plazo, puerta de prueba y URL oficial, con
procedencia y atribución automáticas. **Coste: días, no meses.**

### 🧩 P84 — Triaje por **puerta de prueba**: el único KPI del plano que mueve dinero (North America)

**La tesis, medida en este pase:** **68,2 % de los *settlements* abiertos (176 de 258) NO exige
prueba de compra obligatoria** (81 «No proof needed» + 95 «Proof optional» contra 82 «Proof
required»), y la tasa de reclamación mediana es de **~9 %** (⚠️ FTC 2019; **no hay cifra de 2026**).
El cuello de botella **no es documental, es de descubrimiento**.

**Cableado:**
1. Registro unificado de `P83` como entrada.
2. Puntuar cada *settlement* con `proof_required` (`No proof needed` > `Proof optional` >
   `Proof required`) × **días hasta `claim_deadline`** × `payout` normalizado. Los 7 valores vacíos
   de `proof_required` se tratan como **`Proof required`** (conservador), nunca como ausentes.
3. Cruzar la elegibilidad contra una fuente de hechos del usuario: el *skill*
   [`yingying-chu/class-action-finder`](https://github.com/yingying-chu/class-action-finder) (**MIT,
   1.069 B `bf084db9fe81`, 5★**) ya hace esto sobre el correo, para Claude/Codex/ChatGPT. **Es MIT:
   se empotra.**
4. Si hace falta app de usuario final, **forkear**
   [`TheWiderLensInitiative/claimscout`](https://github.com/TheWiderLensInitiative/claimscout)
   (**Apache-2.0**) — **pero leer primero su `NOTICE`**: su suministro de datos es raspado de tres
   sitios de *listing* de terceros y la ejecución está deliberadamente en el PC del usuario.
   **Se hereda el código, NO el dato.** Con `P83` se sustituye esa fuente por una licenciada.
5. Presentar **siempre** el `official_claim_site`: presentar en cualquier otro sitio no cuenta.

**Dónde está el riesgo, dicho:** esto se acerca a la práctica jurídica. Claimday declara
expresamente «not a law firm and does not file claims». **Un entregable que PRESENTE reclamaciones
en nombre de alguien es otra cosa jurídica**: el patrón es **descubrir y preparar**, no presentar.

### 🧩 P85 — Generador del **aviso de *opt-out* con divulgación del financiador** (EMEA / North America) — **el hueco más limpio del plano**

**La obligación, en las dos orillas y sin coordinar:**
- **UK:** el informe final del *Civil Justice Council* (jun-2025) pide que, al certificarse un
  procedimiento colectivo de *opt-out* financiado, **el aviso declare la existencia de financiación,
  el nombre y datos del financiador y su retorno aprobado en caso de éxito**, modificando **CPR
  Parte 19** y las **CAT Rules**. ⚠️ **NO está legislado**: el discurso del Trono del **13-may-2026**
  no incluyó ninguna medida de financiación de litigios.
- **US:** **S. 3826**, *Litigation Funding Transparency Act of 2026* (119º Congreso, feb-2026):
  divulgación en **acciones colectivas, MDL y procedimientos coordinados de ≥100 casos**.

**El censo que lo convierte en oportunidad:** `litigation funding disclosure` → **0 repos**.
`funder return calculator` → **14, todas de fondos de inversión**. `damages based agreement` →
**28, todas volcados del ToS de Google Analytics**. **CERO implementaciones abiertas en el mundo de
un campo obligatorio de un aviso judicial.**

**Cableado:**
1. Modelo del acuerdo de financiación: compromiso, *multiple* y/o porcentaje, cascada de prelación,
   techo. **Dos modos de retorno obligatorios**, porque la jurisprudencia del CAT usa los dos: el
   **múltiplo** (*Gutmann v Apple*: el CAT aprobó **1,5x** en lugar de un retorno porcentual) y el
   **porcentaje condicionado** (*Alex Neill v Sony*: el CAT aprobó un acuerdo cuyo porcentaje queda
   condicionado a ser «*enforceable and permitted by applicable law*»).
2. Motor de plantillas que emita el **texto del aviso** con los tres campos del CJC, **con
   procedencia de cada cifra** hasta la cláusula del acuerdo.
3. **Trazabilidad de versión de régimen**: el mismo caso puede tener que emitir bajo el régimen
   actual y bajo el reformado. **Parametrizar la norma, no codificarla.**
4. Cálculo del reparto neto al grupo **después** del retorno del financiador: es la cifra que el
   tribunal aprueba y la que el miembro del grupo lee.

**Por qué es vendible ahora:** es un artefacto **de texto**, de ámbito acotado, exigido por un
regulador y un legislador a la vez, **sin competencia abierta y sin incumbente abierto**. Y por qué
hay que decir la verdad al cotizarlo: **la obligación está ANUNCIADA, no vigente.** Se vende como
preparación, no como cumplimiento.

### 🧩 P86 — Extractor permisivo de términos del **AVISO de *settlement*** (Global)

**El activo que existe y por qué no sirve:**
[`deepank01/Class-Action-notice-reader-corporate-action-`](https://github.com/deepank01/Class-Action-notice-reader-corporate-action-)
lee el aviso de *settlement* y extrae sus términos clave — **es el único repo del plano que ataca el
artefacto obligatorio directamente** — y **no tiene ningún fichero de licencia** (10 nombres
probados). **Referencia sí, redistribución no.** Lo mismo con
[`Prem-ium/ClassActionLawsuit-Automation`](https://github.com/Prem-ium/ClassActionLawsuit-Automation)
(sin licencia) y [`bemall/chariot-claims`](https://github.com/bemall/chariot-claims) (sin licencia,
el más estrellado con función real, **dormido desde 2025-08-05**).

**Cableado permisivo, sin tocar código sin licencia:**
1. **Base de dominio público:** [`sno2/claimdb`](https://github.com/sno2/claimdb) está bajo **The
   Unlicense** (1.211 B, `7e12e5df4bae`) — **dominio público, la licencia más permisiva del plano**.
   🪦 Dormido desde **2023-09-24**: se usa su modelo de *scraping*, no su código vivo.
2. **Esquema de salida = el esquema de Claimday**, que ya está probado contra 265 avisos reales:
   `payout`, `proof_required`, `claim_deadline`, `official_claim_site`, `category`. **No inventar
   esquema: el registro abierto ya lo fijó.**
3. Extracción con LLM sobre el PDF/HTML del aviso, con **la cita textual de la cláusula** junto a
   cada campo. `proof_required` es el campo caro y es el que decide `P84`.
4. **Validación cruzada contra `P83`:** si el extractor y el registro discrepan en
   `claim_deadline`, gana el `official_claim_site` y se emite una alerta. Un plazo mal leído es la
   única forma de que este sistema cause un daño real.
5. Investigación jurídica con [`Mahender22/legal-mcp`](https://github.com/Mahender22/legal-mcp)
   (**MIT**, 69★) para situar la resolución de certificación que origina el aviso.

**Lo que este patrón NO debe prometer:** el aviso de *opt-out* **no** es un documento de formato
fijo, a diferencia del Anexo I del Reglamento 1215/2012 del pase 23 o del XSD de la GIR de
`enterprise` 36. **Lo redacta el administrador caso a caso.** Por eso aquí la extracción es
estadística y necesita el registro como control, y por eso **no hay un XSD que validar**: hay 265
avisos distintos.

## 🆕 Pase 25 (2026-12-05) — recetas del plano de la **SUCESIÓN** (`P87`–`P90`)

Las cuatro se construyen sobre activos **verificados byte a byte en este pase** (existencia y rama
por `git ls-remote --symref`, licencia por `raw.githubusercontent.com` con `http_code`, código por
`git clone --depth 1`). Ninguna requiere un componente que no exista.

### 🧩 P87 — Motor de expediente sucesorio por jurisdicción, partiendo del sistema de un ministerio (las cuatro regiones)

**El problema:** cada *engagement* sucesorio reescribe el mismo flujo —solicitud, verificación de
elegibilidad, oposición, emisión del título— porque nadie sabe que ya existe publicado.

**Repos exactos:**
- [`hmcts/probate-commons`](https://github.com/hmcts/probate-commons) — **MIT**, rama `master`.
  Modelo de dominio del expediente. **Es la pieza a leer primero.**
- [`hmcts/probate-orchestrator-service`](https://github.com/hmcts/probate-orchestrator-service) —
  **MIT**, `master`. El flujo entre solicitud y expediente.
- [`hmcts/probate-back-office`](https://github.com/hmcts/probate-back-office) — **MIT**, `master`,
  **1.670 ficheros de fuente**. Estados del expediente y emisión.
- [`hmcts/probate-caveats-frontend`](https://github.com/hmcts/probate-caveats-frontend) — **MIT**,
  `master`. El *caveat* (oposición registral) como objeto de primera clase.

**Cómo se cablea:**
1. Toma de `probate-commons` **el modelo de estados**, no las entidades de derecho inglés.
2. Sustituye la capa sustantiva: donde HMCTS valida un *grant*, valida el título local
   (posesión efectiva, escritura de inventário, certificado sucesorio europeo).
3. **Añade lo que HMCTS no tiene porque Inglaterra no lo necesita: el cálculo de legítima.** El
   único código abierto que lo hace es
   [`maidirepelle/Successioni`](https://github.com/maidirepelle/Successioni) (`motore.js`,
   `frazioni.js`) y **NO TIENE LICENCIA: úsalo como especificación, reescríbelo, no lo copies.**
4. Expón el expediente por MCP con el molde de
   [`palunallc/mcp-server-estatetrace`](https://github.com/palunallc/mcp-server-estatetrace) (**MIT**).

**Límite declarado:** la pila va sobre **CCD** (*Core Case Data* de HMCTS). Trasplantas el modelo de
proceso, no el motor; presupuesta el sustituto de CCD.

### 🧩 P88 — Cerrar el agujero APAC/LATAM de `legal-skills-open` (APAC, LATAM) — **el hueco más limpio y barato del plano**

**El problema, medido:** la única biblioteca de *skills* legales **Apache-2.0**
([`ThomasMoreAI/legal-skills-open`](https://github.com/ThomasMoreAI/legal-skills-open), 41.766
ficheros) tiene **~22 ficheros sucesorios en EMEA** (Alemania sola, 7 *skills*), **3 en EE. UU.** y
**CERO en APAC y CERO en LATAM**.

**Cómo se cablea:**
1. **Clona el molde, no lo inventes:** `de/trusts-and-estates/skills/testament-auslegen-anfechten` y
   `fr/real-estate/skills/notaire/` traen ya la estructura `SKILL.md` + `references/` + `templates/`
   + `data/*.json` (p. ej. `abattements-succession-donation.json` para cuantías).
2. **Primera *skill* de APAC, y la fecha la impone la ley:** inscripción sucesoria japonesa
   obligatoria —art. 76-2, plazo de 3 años, multa de hasta ¥100.000 (art. 164), vía simplificada
   相続人申告登記 del art. 76-3— **con el vencimiento del atasco anterior a 2024 el 31-mar-2027**.
3. **Primera *skill* de LATAM:** *inventário extrajudicial* brasileño (Lei 11.441/2007 + Res. CNJ
   35/2007), **incorporando el cambio de la Res. CNJ 695/2026** que dispensó la prueba de pago
   previo del ITCMD, y la decisión del pleno del CNJ de 28-abr-2026 sobre CND/CPEN.
4. **Conéctala al único activo de código de LATAM del plano:**
   [`emmiudos/mcp-itcmd-custas`](https://github.com/emmiudos/mcp-itcmd-custas) (**MIT**) ya calcula
   ITCMD y costas. La *skill* razona, el MCP calcula.
5. **Aporta aguas arriba** (Apache-2.0 lo permite y lo premia): el repo es la vía de distribución.

**Trampa de censo, documentada:** no midas cobertura contando ficheros con `succession` en el
nombre. `us/corporate/skills/design-ceo-succession-plan` es **sucesión de consejero delegado** y se
cuela en el recuento. Lee las rutas.

### 🧩 P89 — *Gate* de licencia para *skills* de agente, porque en este plano la propietaria es la más apetecible (EMEA, datos de España)

**El problema:** cuatro repos ([`DerechoVirtual/formularios-herencias-y-donaciones`](https://github.com/DerechoVirtual/formularios-herencias-y-donaciones)
y tres hermanos, empujados **2026-12-04**) tienen la forma exacta de una biblioteca abierta de
*skills*, cubren litigio sucesorio español real y son **«Todos los derechos reservados»**. La API de
GitHub los da como `NOASSERTION`. **Un ingeniero con prisa elige precisamente ésos porque son los más
específicos y los más frescos.**

**El *gate*, y tiene tres piernas porque una sola no basta:**
```sh
# 1) La API NO decide. 'NOASSERTION' tapa tanto «sin licencia» como «propietaria explícita».
spdx=$(gh api "search/repositories?q=repo:$R" --jq '.items[0].license.spdx_id // "NONE"')

# 2) LEE el fichero, y comprueba el codigo HTTP (un 'LICENSE' de 14 B es el cuerpo '404: Not Found')
code=$(curl -s -o lic.txt -w '%{http_code}' "https://raw.githubusercontent.com/$R/$B/LICENSE")
[ "$code" = "200" ] || echo "SIN LICENCIA EN LA RAIZ"

# 3) Busca la prohibicion en el texto, en el idioma del repo
grep -iE 'todos los derechos reservados|all rights reserved|no se permite|sin autorización escrita' lic.txt \
  && echo "PROPIETARIA — NO USAR"
```
**Prueba 4/4 en este pase:** rechaza los cuatro `DerechoVirtual` (693 B, «Todos los derechos
reservados»); **absuelve** `legal-skills-open` (Apache-2.0) y los tres MCP MIT.

**Pierna extra, barata y decisiva para el otro modo de fallo:** prueba también la rama real con
`git ls-remote --symref`. **10 de los 22 repos de este plano están en `master`**, y una sonda fijada
a `main` habría dado 10 falsos 404.

### 🧩 P90 — Expediente del causante con entrega diferida, resolviendo la inversión de licencia (Global)

**El problema, y es de licencia, no técnico:** la pieza más completa y más estrellada del plano
([`alpyxn/aeterna`](https://github.com/alpyxn/aeterna), **315★**) es **GPL-3.0**; lo permisivo es lo
pequeño y *local-first*. Si el entregable es un servicio para un cliente, **la GPL-3.0 obliga a
entregar la fuente de las modificaciones**.

**Repos exactos y el reparto que resuelve:**
- [`w0rldart/lifebinder`](https://github.com/w0rldart/lifebinder) — **MIT** (1.081 B → 1.020 /
  `fe2a9817987f`), `master`, 60 ficheros de fuente. **Base del expediente**: inventario cifrado.
- [`slavhate/legacy-vault`](https://github.com/slavhate/legacy-vault) — **MIT** (1.082 B), `main`.
  **Bóveda** de credenciales y datos financieros.
- [`elgallodev/Ethernia`](https://github.com/elgallodev/Ethernia) — **MIT** (1.071 B), `main`, 157
  ficheros. **Sólo si hay activos *on-chain***.
- [`nbandan/heirpros-mcp`](https://github.com/nbandan/heirpros-mcp) — **MIT** (1.065 B). Estimación
  de búsqueda de herederos.
- `aeterna` (GPL-3.0) — **estúdialo como referencia del patrón de entrega diferida; no lo
  incorpores al entregable propietario.**

**Cómo se cablea:** `lifebinder` como expediente → `legacy-vault` como almacén cifrado → disparador
de entrega diferida **reimplementado** a partir del patrón de `aeterna` → `heirpros-mcp` y
`mcp-itcmd-custas` como herramientas del agente → salida al expediente de `P87`.

**Pata regional obligatoria para activos digitales, con su divergencia a la vista:** en EE. UU. la
**RUFADAA** gobierna el acceso del fiduciario, adoptada en **47 estados + DC según una fuente y 48
según otra**; **Massachusetts es disputada** (promulgada a finales de 2024 frente a H.4639/S.1110
pendientes a 4-ago-2026); Delaware conservaría la UFADAA de 2014 y California estaría limitada a la
revelación sobre usuarios fallecidos. **No fijes el ámbito por estado sin leer el mapa de la Uniform
Law Commission, que en este pase NO se pudo abrir.** En India, el «nominado digital» del art. 14 de
la DPDP Act **no sustituye** al derecho sucesorio.

## 🆕 Pase 26 (2026-12-05) — recetas del plano de la **INSOLVENCIA TRANSFRONTERIZA** (`P91`–`P94`)

Las cuatro se apoyan en activos **verificados hoy**: existencia y rama por `git ls-remote -h`
(42/42 vivas, 4 controles negativos DEAD), licencia por lectura de bytes con `sha256` desde
`raw.githubusercontent.com` y **control positivo exacto** (`apache/.github` = 11.357 B /
`c71d239df917`). Ninguna requiere un componente que no exista.

### 🧩 P91 — Motor de registro de créditos y tabla de reparto, partiendo del único que existe (las cuatro regiones)

**El problema real:** en un concurso, el documento que decide quién cobra es la **tabla de reparto**,
y se calcula a mano o en una hoja de cálculo privada del administrador. Esta KB midió el mercado
abierto del plano: **11 servidores MCP para saber si alguien está insolvente, y un (1) repositorio
en el mundo que calcula el reparto.**

**Repos exactos:**
- [`Ordinarylawyer/hasan-haitou`](https://github.com/Ordinarylawyer/hasan-haitou) — **MIT**, `main`.
  **La pieza a leer primero es `site/js/engine/hasan.js`**: el motor está separado de la pantalla a
  propósito y los tests de Node lo invocan directo. Léelo junto a `docs/エンジン仕様.md` (modelo de
  datos y orden de reparto) y `docs/論点整理.md` (conclusión + fundamento por cada punto).
- [`freelawproject/bankruptcy-parser`](https://github.com/freelawproject/bankruptcy-parser) —
  **BSD-2-Clause**, `main`. Entrada: formularios concursales de EE. UU. → estructura.
- [`InsolvencyService/RPSCalculationEngine`](https://github.com/InsolvencyService/RPSCalculationEngine)
  — **MIT**, `develop`. Molde para el cálculo del privilegio salarial.
- [`companieshouse/insolvency-data-api`](https://github.com/companieshouse/insolvency-data-api) —
  **MIT**, `main`. Estado concursal desde el registro societario.

**Cómo se cablea:**
1. Extrae de `hasan.js` **el motor de órdenes y prorratas**, no las categorías japonesas: la
   estructura reutilizable es *(clases de crédito ordenadas) × (masa disponible) → (cuotas con
   ajuste acumulado entre repartos sucesivos)*, más el tratamiento de condición suspensiva,
   condición resolutoria, garantía separada, importe depositado y mínimo no repartible.
2. Sustituye la capa sustantiva por la jurisdicción del *engagement*: prelación del art. 83 LC en
   Brasil (Lei 11.101/2005), `§§` del Chapter 11/7 en EE. UU., orden del art. 306 CC en Japón.
3. **Conserva la propiedad que lo hace vendible y no la toques:** la CSP con `connect-src 'none'`,
   la ausencia de CDN/fuentes/analítica/`localStorage`, y el que la cuenta bancaria no salga en
   impresión ni Excel. **Y conserva `tests/privacy.mjs`**, que es lo que convierte esa promesa en un
   invariante comprobable en CI.
4. Alimenta la entrada con `bankruptcy-parser` (formularios) y con `insolvency-data-api` (estado).
5. **El agente va por encima, no por dentro:** el LLM redacta el escrito de presentación del crédito
   y explica la cuota; **el importe lo calcula el motor determinista.** El censo dice
   `insolvency agent LLM` **0** — no hay competencia que imitar, y tampoco hay excusa para meter el
   cálculo en el modelo.

**Límite declarado:** `hasan-haitou` **no** genera datos de transferencia bancaria ni los documentos
del reparto por acuerdo; su autor lo dice en `論点整理` §8. Presupuesta esas dos piezas.

### 🧩 P92 — El observador y la parte en un solo despliegue, con la capa MCP que ya existe (EMEA)

**El problema real:** un acreedor institucional necesita las dos mitades —enterarse de que el deudor
ha entrado en concurso **y** presentar el crédito en plazo— y hoy compra la primera mitad y hace la
segunda a mano.

**Repos exactos (todos MIT, todos verificados hoy):**
- Avisos: [`pipeworx-io/mcp-uk-gazette`](https://github.com/pipeworx-io/mcp-uk-gazette) (UK, The
  Gazette: insolvencias y peticiones de disolución) ·
  [`Marcoco27/sentinelle-creances-mcp`](https://github.com/Marcoco27/sentinelle-creances-mcp) (FR,
  BODACC) · [`DataX-Oracles-MCP/datax-france-eu-mcp`](https://github.com/DataX-Oracles-MCP/datax-france-eu-mcp)
  (FR/UE) · [`martinhavel/cz-agents-mcp`](https://github.com/martinhavel/cz-agents-mcp) (CZ, ISIR —
  **ya en esta KB desde el pase 13: constrúyelo encima, no lo redescubras**) ·
  [`brsksr/german-insolvency-commercial-register-api`](https://github.com/brsksr/german-insolvency-commercial-register-api) (DE).
- Realización de activos: [`pipeworx-io/mcp-troostwijk`](https://github.com/pipeworx-io/mcp-troostwijk).
- Cálculo: el motor de `P91`.

**Cómo se cablea:**
1. Un solo cliente MCP con los cinco servidores de avisos; la clave de correlación es el
   identificador nacional de empresa, **no el nombre** (`mcp-uk-gazette` y `datax-france-eu-mcp` ya
   trabajan así).
2. Al detectar apertura, **lo que dispara no es una alerta: es un plazo.** El objeto que se crea es
   el vencimiento de presentación del crédito en la jurisdicción de apertura.
3. Ese objeto entra en el motor de `P91` como crédito presentado y sale como cuota estimada.
4. ⚠️ **`mcp-uk-gazette` y `mcp-troostwijk` tienen el MISMO fichero de licencia byte a byte
   (1.070 B / `42501667035e`, titular «Mojibake Inc.»). Es el mismo autor, no un plagio** — y por la
   corrección de polaridad de `gaming` 38, un `sha` compartido prueba ancestría común, que aquí es
   inocente.

**Límite declarado:** los once MCP del plano son **todos de 0–8 ★ y de este trimestre**. Trátalos
como adaptadores reemplazables detrás de una interfaz propia, nunca como dependencia estructural.

### 🧩 P93 — Cerrar el hueco de LATAM: **la región tiene el instrumento desde 2020 y no tiene una línea de código** (LATAM)

**El problema, medido:** Brasil incorporó la Ley Modelo de UNCITRAL sobre insolvencia transfronteriza
con la **Lei 14.112/2020**, como **Capítulo VI-A de la Lei 11.101/2005**, y las fuentes consultadas
coinciden en que lo hizo **casi sin adaptación**. Del lado del código: `recuperacao judicial` ≈ **20
repos**, máximo **2 ★**, **ninguno permisivo**; el único sistema real
([`larmc20/movimento-falimentar`](https://github.com/larmc20/movimento-falimentar)) es **GPL-3.0** y
está dormido desde 2020; `concurso mercantil` devuelve **1 repo en todo GitHub**.

**Cómo se cablea:**
1. Parte del motor de `P91` (MIT) y modela la **prelación brasileña** como primera jurisdicción
   no japonesa. Es el trabajo sustantivo y es reutilizable en toda la región.
2. Añade la pata de reconocimiento del Cap. VI-A: **el objeto del reconocimiento es el procedimiento
   extranjero, no una decisión concreta** —según la doctrina consultada, el régimen rompió con el
   formalismo de las cartas rogatorias— y el sistema es **mixto**: principal en el centro de
   intereses del deudor, secundarios donde haya bienes. ⇒ **Modela «procedimiento principal» y
   «procedimiento secundario» como entidades, no como un campo de texto.**
3. **NO uses `larmc20/movimento-falimentar` dentro del entregable**: GPL-3.0. Léelo como
   especificación de minería de datos de quiebras y reescribe.
4. **NO empaquetes [`UNxml/uncitral`](https://github.com/UNxml/uncitral)**: sin licencia, con
   atribución exigida sólo en prosa y **reserva expresa de los privilegios e inmunidades de la ONU**.
   Cita la fuente; no la vendorices.

**Por qué se vende, y es lo contrario del descuento *nearshore*:** un despacho o un departamento
brasileño que ya opera bajo el Cap. VI-A **tiene seis años de práctica sobre un instrumento que
India aprobó en abril de 2026 y todavía no ha puesto en vigor**. La ventaja de LATAM en este plano
es **de instrumento y es exportable**, no de coste.

### 🧩 P94 — Auditor de licencias que **no cree al campo `license` de la API** (Global)

**El problema, y lo midió este pase en una sola tarde:** el campo `license` de la API de GitHub se
equivocó **en las dos direcciones, en el mismo plano y el mismo día** — inventó un `MIT` donde el
repo dice `[Add your license information here]`, y devolvió `NOASSERTION` para una dedicación al
**dominio público con renuncia CC0**. Esta KB tiene **147 ocurrencias de `NOASSERTION`** escritas
bajo la lectura contraria.

**Cómo se cablea (es una receta de instrumento, y está probada en este pase):**
1. **Control positivo primero, siempre.** `curl` de `apache/.github/LICENSE` debe dar **11.357 B /
   `c71d239df917`**; si no, el canal está roto y **ningún negativo del resto vale**.
2. **Normalización MIT, con el filtro escrito en claro** (reconstruido desde cero en este pase y
   reproduce exactamente la constante heredada): descarta las líneas iguales a `MIT License` y las
   que empiezan por `Copyright`, colapsa toda secuencia de espacios en blanco a un espacio, recorta
   ⇒ **1.020 B / `fe2a9817987f`**. Sobre 23 especímenes de este pase: **22 dan la constante**, con
   **18 tamaños brutos distintos** (1.056–1.089 B).
3. **El resto es señal.** La única desviación de los 23 (`GLICON/uk-sme-distress-ews`, **+231 B**)
   es un **párrafo que excluye los datos** (OGL v3.0) — es decir, la desviación **no era un defecto,
   era una reserva correcta que había que llevar al entregable**.
4. **Probar la ausencia en serio:** 10 nombres de fichero como mínimo (y minúsculas: `license`,
   `License`), **en todas las ramas**, y además **leer el `README`** — porque en este plano la
   única mención de licencia de un repo era un hueco de plantilla en el README, y en otro era una
   reserva de inmunidad soberana de la ONU.
5. **Cuando la API y los bytes discrepan, deciden los BYTES.** Y si los bytes son un hueco de
   plantilla, **no hay licencia**, diga `MIT` la API.

**Salida del auditor:** por repo, `{api_license, licence_file, bytes, sha256, normaliza_a_constante,
desviación_en_bytes, texto_de_la_desviación, ramas_probadas, nombres_probados}`. **Sin las dos
últimas columnas el informe no sostiene una afirmación de ausencia.**

## 🆕 Pase 27 (2026-12-06) — recetas del plano del **DESAHUCIO** (`P95`–`P99`)

Las cinco parten de piezas **verificadas hoy** por `git ls-remote` y lectura de licencia por bytes
(ver `agents/top.md`, pase 27). **Ninguna receta mete copyleft dentro del producto**: donde aparece
GPL/AGPL, va desplegado aparte y consultado por API, y se dice en la receta.

### 🧩 P95 — Primeros auxilios del inquilino multi-jurisdicción, tomando el contenido CC-BY **sin** el envoltorio AGPL (North America)

**El problema:** `tenantfirstaid` funciona en producción pero sólo sabe de Oregón; `Tenantkit` trae
contenido jurídico bilingüe reutilizable **pero su envoltorio es AGPL-3.0-only**; las entrevistas de
Suffolk cubren el procedimiento **pero sólo de Massachusetts**. Nadie los ha juntado.

**Cómo se cablea, y el orden importa:**

1. **Base de servicio:** *fork* de [`codeforpdx/tenantfirstaid`](https://github.com/codeforpdx/tenantfirstaid)
   (**MIT**, 1.064 B). Se queda tal cual: RAG + LLM, CI/CD y —la pieza que casi nadie reimplementa
   bien— el **catálogo de derivaciones validado y tipado** (`src/generated/referrals.ts`, generado
   desde los modelos Pydantic del backend). Sustituir el catálogo de Oregón por el de la
   jurisdicción destino **es un cambio de datos, no de código**.
2. **Capa de contenido:** ***!!! NO clonar `Tenantkit`. Descargar el *release* de contenido
   `tenantkit-content-vX.Y.Z.zip`, que el repo publica precisamente para esto** !!!*** — es
   `content/` + `schema/` bajo **CC-BY-4.0** (17.848 B / `0e0ca3e29ccd`), reglas/cartas/plazos en
   **EN y ES** con esquemas validados. **Obligatorio en el entregable** el texto literal: *«Based on
   Tenantkit content (https://github.com/lobojoel2003/Tenantkit), licensed under CC BY 4.0.»*
   ⚠️ **Todo lo que esté fuera de `content/` y `schema/` es AGPL-3.0-only: no entra.**
3. **Capa de procedimiento:** las 4 entrevistas **MIT** de Suffolk LIT Lab sobre `docassemble`
   (motor ya validado por esta KB, 87 menciones), con
   [`-MAPetitionToSealEviction`](https://github.com/SuffolkLITLab/docassemble-MAPetitionToSealEviction)
   como **la primera a portar y no la última**: el sellado del expediente es lo que decide si el
   inquilino puede volver a alquilar.
4. **Dato de titularidad (opcional, y SEPARADO):** [`JustFixNYC/who-owns-what`](https://github.com/JustFixNYC/who-owns-what)
   (**GPL-3.0**, 219★) **despliegue propio y consulta por HTTP**. No se enlaza, no se empaqueta.

**Por qué funciona:** las tres capas permisivas son de publicadores que **quieren ser copiados**
(clínica universitaria, brigada civic-tech, contenido CC-BY), así que la fricción jurídica es cero
si se respeta la frontera de directorio. **Entregable mínimo:** una jurisdicción nueva completa =
catálogo de derivaciones + `content/` traducido + 1 formulario de sellado.

### 🧩 P96 — Motor de causas tasadas del régimen inglés **post-Section-21**, que hoy no existe (EMEA)

**El hueco, medido:** Inglaterra abolió la Section 21 el **2026-05-01** y cerró la ventana
transitoria el **2026-07-31**; todo desahucio pasa ahora por causa tasada de la **Section 8 /
Schedule 2 (Housing Act 1988)**, con **nuevas causas imperativas** (venta del inmueble, el
propietario se muda) y discrecionales (impago, conducta antisocial), **cada una con su plazo de
preaviso**. Censo: `section 21 notice` **8 repos, cero de desahucio**; `possession claim` **39, cero
de desahucio**. **No hay una línea de código abierto del régimen vigente.**

**Cómo se cablea:**

1. **Motor de reglas versionado POR FECHA DE APLICACIÓN**, que es el requisito que define la receta:
   la causa y el plazo aplicables dependen de **cuándo se sirvió el aviso**, así que la norma es una
   dimensión temporal, no una constante. Modelar `causa × fecha_de_aviso → plazo_de_preaviso` como
   tabla versionada, y `régimen_pre_2026-05-01` / `régimen_post` como **entidades de primera clase**.
2. **Cómputo de plazos:** adoptar [`DACHDigitalwerk/mietvertrag-kuendigung-uebergabeprotokoll-dach`](https://github.com/DACHDigitalwerk/mietvertrag-kuendigung-uebergabeprotokoll-dach)
   (**MIT**, 1.073 B) **como especificación de la forma**, no del contenido: implementa plazos del
   **§ 573c BGB** y demuestra la estructura «regla de plazo legal → calculadora». Las reglas
   alemanas se sustituyen por las de la Schedule 2.
3. **Entrevista y escrito:** `docassemble` + el molde de
   [`SuffolkLITLab/docassemble-MATenantEvictionPretrialMemo`](https://github.com/SuffolkLITLab/docassemble-MATenantEvictionPretrialMemo)
   (**MIT**) para el escrito de oposición.
4. ⚠️ **Fuente de verdad:** **ninguna fuente primaria es accesible desde esta sesión**
   (`legislation.gov.uk` y `gov.uk` dan **HTTP 000 / DNS no resuelto**). **La receta exige, como
   primer paso del engagement, que el cliente aporte el texto consolidado del Act y de la Schedule 2
   o que se amplíe la lista de dominios permitidos.** No se construye el motor sobre fuentes
   secundarias.

### 🧩 P97 — Alerta temprana de impago doméstico: el instrumento que la UE **nombra** y que tiene **0 repos** (EMEA)

**La oportunidad, y es de norma:** la *Council recommendation on fighting housing exclusion* nombra
como instrumentos los **early warning systems, eviction safeguards, rent mediation y debt support**,
y la Comisión propuso el **Affordable Housing Act el 2026-09-09 como REGLAMENTO** (directamente
aplicable, sin transposición). Censo de hoy: **`rent arrears early warning` = 0 repos en todo
GitHub**; `rent mediation` 30 y **ninguno es mediación** (es el patrón Mediator).

**Cómo se cablea:**

1. **Señal:** impago incipiente, no desahucio consumado. El modelo de referencia **estructural** es
   la alerta temprana de *distress* que esta KB ya tabula del lado **empresarial**
   (`GLICON/uk-sme-distress-ews`, pase 26, **MIT + reserva OGL v3.0 de los datos**): se reutiliza
   **la arquitectura de la alerta**, nunca sus fuentes de datos.
2. ***!!! **LA LÍNEA ROJA DE ESTA RECETA, Y ES EL ENTREGABLE ENTERO:** un sistema que puntúa hogares
   por riesgo de impago es, con los mismos datos, **un sistema de cribado de inquilinos**. La
   diferencia no es técnica, es de diseño: **(a)** la salida es una **derivación a ayuda y
   mediación**, no una puntuación consultable por el arrendador; **(b)** el arrendador **no es
   usuario del sistema**; **(c)** no se persiste el histórico de riesgo por persona, sólo el caso
   abierto. **Si el entregable puede responder «¿es buen inquilino?», está mal construido** !!!***
   Precedente de por qué importa: `sofiiamatsyhin/nyc-eviction-risk` (creado 2026-12-05) predice
   **qué edificios tendrán un desahucio**, **sin licencia** y sin ninguna de estas tres barreras.
3. **Mediación y derivación:** el catálogo tipado de `tenantfirstaid` (**MIT**) es la pieza
   reutilizable: convierte «riesgo detectado» en «oficina concreta a la que llamar».
4. **Contenido al ciudadano:** `Tenantkit/content` (**CC-BY-4.0**), ya bilingüe.

### 🧩 P98 — Cerrar el hueco de LATAM: el motor de la **liminar de despejo** brasileña y del **lanzamiento** chileno (LATAM)

**El déficit, medido:** `inquilinato` **4 repos** en todo GitHub · `despejo` **47 y el primero es un
doblaje de Shrek** · `desahucio` **17** · `concurso`-adyacentes nada. **Chile** tiene **un** repo
(`manoletear/Ley_arriendo_Chile`, Ley 18.101 y **Ley 21.461 «Devuélveme Mi Casa»**) **sin licencia**
❌; **Brasil** no tiene ninguna pieza del procedimiento. **Cero piezas permisivas en la región.**

**Por qué LATAM es aquí el caso MÁS modelable y no el más pobre:** el procedimiento brasileño está
**parametrizado en la propia ley** (Lei 8.245/1991, reformada por la **Lei 12.112/2009**), y eso es
exactamente lo que un motor de reglas necesita: **liminar de desocupación en 15 días** en los
supuestos del **art. 59 § 1º**, con **caución de 3 meses de renta**; **enervación** del desahucio
por impago pagando la deuda íntegra en **15 días desde la citación** (art. 62, II); y plazo de
desocupación tras sentencia de **30 días**, que baja a **15** en los supuestos tasados (art. 63).
⇒ **Es una máquina de plazos con números escritos en la norma, y no tiene una línea de código.**

**Cómo se cablea:** `docassemble` (**MIT**) como motor de entrevista + tabla de plazos versionada
(misma arquitectura que `P96`) + `Tenantkit/content` (**CC-BY-4.0**) ya en **español** como capa de
cartas y avisos, extendida a **portugués**. Chile entra con el **mismo motor** y la Ley 21.461.
⚠️ **No empaquetar `manoletear/Ley_arriendo_Chile`** (sin licencia): léase como referencia y cítese
la norma. ⚠️ **Y ninguna fuente primaria fue accesible** (`planalto.gov.br` HTTP 000): **los
artículos y plazos citados son de segunda mano y el engagement debe confirmarlos** contra el texto
consolidado antes de codificar un solo plazo.

### 🧩 P99 — Auditor de licencias con **suelo de longitud** y prueba de Apache por cierre operativo (Global)

**Por qué hace falta, y son tres fallos reales medidos en este pase:** (a) un `LICENSE` de **3 bytes**
que dice `MIT` y **no concede nada** (`T141`); (b) un cuerpo Apache con **`APPENDIX` = 0 que NO está
truncado** porque le quitaron el apéndice (`T143`); (c) **`NOASSERTION` sobre el repo más permisivo
del pase** (doble Apache/MIT a elección, `T142`). Un auditor que mire el campo `license` de la API,
o que use `grep -c APPENDIX` como prueba de integridad, **falla en los tres**.

**Reglas, en este orden:**

1. **Nunca leer el campo `license` de la API como verdad.** Es una pista; la verdad son los bytes.
2. **Suelo de longitud.** Cuerpo que se presente como MIT y mida **< 1.000 B ⇒ NO es un MIT**: es
   una etiqueta. La banda MIT medida por esta flota es **1.042–1.208 B** (y este pase la confirma:
   1.043 · 1.064 · 1.065 · 1.067 · 1.067 · 1.068 · 1.073 · 1.073 · 1.074 · 1.075 · 1.076 · 1.078 ·
   1.079 · 1.085 B). Trátalo como sin licencia y **pide concesión expresa**.
3. **Apache: probar el CIERRE OPERATIVO, no el apéndice.** Que el cuerpo termine en *«limitations
   under the License.»* (fin de la § 9). `grep -c APPENDIX` sólo dice si conservaron el boilerplate.
4. **Seguir los selectores.** Si el `LICENSE` es corto **y nombra otros ficheros**, leer esos
   ficheros (`LICENSE-APACHE`, `LICENSE-MIT`, `NOTICE`) antes de concluir.
5. **Auditar la FRONTERA, no la existencia de partición.** Una concesión partida por directorio es
   un diseño legítimo si está declarada (`T144`). Comprobar `README` y `LICENSE` por subcarpeta, y
   en el `fetch` usar **allowlist explícita de subcarpetas**, nunca clonar entero y elegir después.
6. **Dos controles de ruta, no uno.** Para probar una ausencia hacen falta ≥7 nombres de fichero
   no-200 **y** un fichero conocido que dé 200 en la misma rama; **si el `README.md` da 404, usar
   `.gitignore`** (`T145`).
7. **Control positivo en cada corrida.** `apache/.github` = **11.357 B / `c71d239df917`**. En este
   pase ese control **detectó un fallo del propio script** (`$(curl …)` elimina los saltos de línea
   finales y restaba un byte a cada cuerpo). **Mide sobre fichero en disco con `curl -o` + `wc -c`,
   nunca sobre una variable de shell.**

## 🆕 Pase 28 (2026-12-06) — recetas del plano de la **OBLIGACIÓN DE ALIMENTOS** (`P100`–`P104`)

### 🧩 P100 — Motor de *guideline* de alimentos parametrizado por jurisdicción y fecha de vigencia (North America, extensible)

**El hueco que cierra:** la ley publica una fórmula aritmética obligatoria en **más de cincuenta
jurisdicciones estadounidenses**, y el open source permisivo la implementa en **tres** (Alabama,
Oregón, Massachusetts). Nadie ha publicado el motor parametrizado.

**Cómo se monta, con las piezas verificadas en este pase:**

1. **Núcleo de reglas.** Partir de [JJWren/FairShare](https://github.com/JJWren/FairShare)
   (**Apache-2.0**, 11.344 B `f844b0c10596`): es la única pieza permisiva cuyo README declara
   contraste **línea por línea contra el formulario oficial**, y ya separa dos modelos distintos
   (Alabama **CS-42** por *income shares*, Oregón **OAR 137-050**). Su valor no es el código: es
   **que ya demuestra que dos jurisdicciones caben en una sola arquitectura**.
2. **Extraer la regla del código.** Reescribir cada *guideline* como **datos versionados**
   (`jurisdicción × fecha de vigencia × tabla × umbrales`), no como ramas de `if`. El
   requisito duro es **la fecha de vigencia**: una revisión de alimentos se calcula con la tabla
   vigente **en el periodo reclamado**, no con la de hoy.
3. **Capa de entrevista y formulario.** Montar encima
   [jhpyle/docassemble](https://github.com/jhpyle/docassemble) (**MIT**, 1.085 B `3bbc8701dbf9`) con
   [SuffolkLITLab/docassemble-AssemblyLine](https://github.com/SuffolkLITLab/docassemble-AssemblyLine)
   (**MIT**, 1.110 B `76733a421de5`). Precedente de que funciona:
   [docassemble-MATC1ADivorceJointPetition](https://github.com/SuffolkLITLab/docassemble-MATC1ADivorceJointPetition)
   (**MIT**, 1.061 B) ya emite **la hoja de cálculo de alimentos** de Massachusetts.
4. **Puerta humana obligatoria.** La salida es **un borrador de hoja oficial**, nunca una cifra
   suelta: el artefacto que el tribunal admite es el formulario, y quien firma es la persona.

⛔ **Línea roja de diseño, explícita:** este motor **calcula la guideline publicada y muestra sus
entradas**. No predice lo que decidirá un juez, no puntúa a un progenitor y no estima capacidad de
pago a partir de datos de conducta. Lo primero es aritmética auditable; lo segundo es perfilado de
una familia.

**Prueba de aceptación, barata y falsable:** reproducir con el motor **los ejemplos resueltos que
publica cada jurisdicción en su propio formulario** y exigir coincidencia exacta al céntimo. Si no
coincide, no se publica esa jurisdicción. ⚠️ **SIN EJECUTAR en este pase** (ver los huecos
declarados).

### 🧩 P101 — Expediente de alimentos transfronterizo: el instrumento correcto, no el que parece (EMEA)

**El error que evita, y es el motivo de que esta receta exista:** una búsqueda de «familia UE»
devuelve **Brussels II ter (Reglamento 2019/1111)**, y **los alimentos están FUERA de su ámbito**.
La obligación de alimentos va por el **Reglamento (CE) nº 4/2009** del Consejo, que es el que figura
entre los actos de los anexos del **Reglamento (UE) 2023/2844** de digitalización de la cooperación
judicial. **Un diseño que cite 2019/1111 para alimentos cita el instrumento equivocado.** Ver `T154`.

**Cómo se monta:**

1. **Modelar sobre 4/2009**, no sobre 2019/1111: competencia, ley aplicable, reconocimiento y
   ejecución, **y cooperación entre Autoridades Centrales**, que es la parte que genera tráfico.
2. **Asumir transmisión por sistema descentralizado.** Bajo 2023/2844 la comunicación entre
   Autoridades Centrales de 4/2009 va, con carácter general, **por el sistema informático
   descentralizado**; el art. 8 impide negar efecto jurídico a un documento **sólo por ser
   electrónico**. La Comisión ofrece **software de implementación de referencia** que un Estado
   miembro puede usar como *back-end* en vez de un sistema nacional.
3. **Expediente y plantillas** sobre `docassemble` + `AssemblyLine`, con los formularios del portal
   e-Justice como destino de salida.
4. **Enganche con el canal de La Haya**: para los casos que salen de la UE, el carril es el Convenio
   de 2007 y su sistema **iSupport**, que **no tiene repositorio público** (ver `T153`): la
   integración se diseña contra **formulario y Autoridad Central**, no contra una API abierta.

⚠️ **Fechas de 2023/2844 marcadas como de SEGUNDA MANO** (no se leyó EUR-Lex, ver `T152`): actos de
ejecución previstos para el **17-ene-2026** y datos de videoconferencia a la Comisión **desde el
2-may-2026**. **Confírmense en el texto consolidado antes de codificar un plazo.**

### 🧩 P102 — Capa del ciudadano sin abogado, que es donde está el volumen (North America + EMEA)

**La cifra que la justifica**, etiquetada: en derecho de familia **entre el 60 % y el 90 % de los
casos tienen al menos una parte sin abogado**, frente a **≤ 5 %** en el resto del *docket* civil
(análisis de *California Law Review* citado por fuente secundaria; **no se leyó el original**). Es
el plano con más autorrepresentación del corpus.

**Cómo se monta, y la novedad es que el Estado ya publicó la mitad:**

1. **Front del ciudadano:** [hmcts/prl-citizen-frontend](https://github.com/hmcts/prl-citizen-frontend)
   (**MIT**, 1.104 B `8012ab31e484`, empujado **hoy**) es **el único cimiento del plano escrito para
   quien no tiene abogado**, y es del tribunal. Se toma como referencia de flujo, no como
   dependencia.
2. **Elegibilidad antes que formulario:**
   [infinitule/Legal-Aid-Eligibility-Agent](https://github.com/infinitule/Legal-Aid-Eligibility-Agent)
   (**MIT**, 1.102 B `f6f394f87475`) hace cribado **offline** — el patrón correcto para un plano
   donde los datos son de una familia.
3. **Redacción asistida con revisión:** [LemmaLegalConsulting/CLARA](https://github.com/LemmaLegalConsulting/CLARA)
   (**MIT**, 1.091 B `b19d2bd3a5c6`, empujado **hoy**) viene de una organización de asistencia
   jurídica real; es la pieza permisiva más viva del plano.
4. **El cálculo, de `P100`.** La capa del ciudadano **no reimplementa** la aritmética.

### 🧩 P103 — LATAM: el registro de deudores como disparador, y el único artefacto permisivo de la región

**Lo que la región ya tiene y el código no:** **México** opera el **Registro Nacional de Obligaciones
Alimentarias** (ejecutado por el Sistema Nacional DIF, alimentado por los Tribunales Superiores de
Justicia de cada entidad) con consecuencias duras — bloqueo de **licencia de conducir, pasaporte,
candidaturas a cargo de elección popular y actos notariales de transmisión de propiedad**. **Argentina**
aprobó por unanimidad en el Senado el **ReNUAM** y lo giró a Diputados. ⇒ **La obligación ya es una
máquina de estado con efectos registrales, y no hay una sola línea de código abierto que la modele.**

**Cómo se monta:**

1. **Base permisiva de la región:** [neimaciel/familia-pro](https://github.com/neimaciel/familia-pro)
   (**MIT**, 1.067 B `bfdf6e17e6fd`) — *direito de família* brasileño con **alimentos con planilla**
   y la distinción *cartório* / *juízo*. **Es el único artefacto permisivo del plano en LATAM**: se
   parte de ahí o se parte de cero.
2. **Modelar el ciclo registral**, que es lo específico: incumplimiento → inscripción ordenada por
   el juez de familia → efectos → **acreditación de pago y baja**. La inscripción **no es
   automática**: depende de lo que ordene el juez, y ese es el estado que hay que representar.
3. **Entrevista y escrito** sobre `docassemble` + `AssemblyLine`.
4. ⛔ **Lo que NO se construye:** un *scoring* de morosidad. El registro es un efecto jurídico de una
   resolución, no una predicción.

⚠️ **Fuente de este bloque: SECUNDARIA en su totalidad.** `planalto.gov.br` y `dof.gob.mx` dan
**HTTP 000** desde esta sesión (ver `T152`), y **la fecha del decreto mexicano está en conflicto en
la propia fuente** (dice «lunes 8 de mayo» con una etiqueta de antigüedad que no cuadra, y el año no
se puede fijar). **No se codifique un plazo ni un artículo sin confirmar el articulado.**

### 🧩 P104 — Auditor de licencias con **sonda de ortografía** y prueba de catálogo clonado (Global)

**Las tres trampas que este pase midió y que un escáner estándar no ve:**

1. **La concesión en ortografía británica.** `dwp/cms-options`: **18 de 19 nombres de sonda dan
   404**; sólo `LICENCE.txt` resuelve (1.105 B `6dc768320ae8`, MIT, Crown Copyright). ⇒ **La lista de
   sondas DEBE incluir `LICENCE`, `LICENCE.txt`, `LICENCE.md`**, además de `apache-2.0.LICENSE` y
   variantes con prefijo que ya traía `gaming` 40. **Y la regla de interpretación: si la API nombra
   una licencia y tu sonda no halla fichero, agota la lista antes de declarar defecto — el fallo
   suele ser tuyo.**
2. **La longitud no es el texto.** `hmcts` 1.104 B y `dwp` 1.105 B: **un byte de diferencia**, los
   dos MIT, los dos Crown… y `diff` da **cinco hunks** (título, titular y **todo el cuerpo
   re-plegado**). ⇒ **`sha256` o nada.** Y al revés: `fpl-ccd-configuration` y
   `prl-citizen-frontend` tienen **el mismo `sha256`** en **ficheros de nombre distinto**
   (`LICENSE.md` / `LICENSE`) ⇒ **el `sha` prueba el texto y no dice nada de la ruta.**
3. **El catálogo clonado.** `DerechoVirtual`: **176 repos**, 44 creados el mismo día, licencia
   **byte a byte idéntica** en los que se comparan (693 B `34ebfd7bfc10`, `diff` = 0 líneas) y
   **propietaria declarada**. ⇒ Un auditor debe **agrupar por `sha256` de licencia** y no tratar 176
   repos como 176 dictámenes: es **uno**.

**Cómo se monta:** sobre el auditor de `P99`, añadiendo (a) la lista de sondas ampliada con las
variantes británicas, (b) agrupamiento de resultados **por `sha256` de licencia** para colapsar
catálogos, y (c) **`git ls-remote` con control negativo como único test de existencia**, porque
`422` y `total_count=0` salieron los dos de repos vivos en pases anteriores y **uno de los repos de
este pase (`appleoppa/LawLink`) está VIVO y no indexado**.


## 🆕 P26 — **Gate de SUSTANCIA**: el control que separa un repo vertical real de un cebo que lleva su nombre (amplía `P15`, y `P15` por sí solo ya no basta)

`P15` (gate de PERTINENCIA) pregunta *«¿este repo es del dominio que dice ser?»*. Este pase demostró
que hace falta una pregunta anterior y más barata: ***«¿este repo contiene algo?»*** — porque el caso
que se encontró no era impertinente, era **vacío y además hostil**.

### El caso que lo motiva, con sus números

`NyxAlongNymph49529/abogado-resp-chile-skill`: **38★**, topics `legal`/`legal-ai`/`derechos-humanos`/
`agent-skills`/`claude-code-plugin`, descripción profesional **con descargo de responsabilidad
correcto**, `created_at` reciente. Contenido real: `initial.html` (485 B, **código C++** señuelo que
ordena e imprime tres nombres de fichero) y `CONTRIBUTING.md` (6.186 B) con insignias falsas, un botón
a un **acortador**, y la instrucción de **extraer con contraseña `respocket`** y **ejecutar como
Administrador**. Cero contenido jurídico chileno.

**Todas las señales en las que confía un ingestor automático estaban a favor**, y las estrellas eran
*más altas* que las de los cuatro hallazgos legítimos del pase juntos.

### La receta, cuatro comandos y ninguna dependencia

```bash
R=owner/name
# 1) Clonar superficial a un directorio NUEVO y VACÍO. Nunca al cwd.
D=$(mktemp -d) && git clone -q --depth 1 --single-branch "https://github.com/$R" "$D/r"

# 2) MASA: ¿cuánto contenido no-git hay, y en cuántos ficheros?
find "$D/r" -path "$D/r/.git" -prune -o -type f -print | wc -l
du -sh --exclude=.git "$D/r"

# 3) SUSTANCIA: ¿aparece el VOCABULARIO DEL DOMINIO en el CONTENIDO, no en el nombre?
#    (términos del dominio y de la jurisdicción que el repo dice cubrir)
grep -ril -E 'chile|derecho|abogado|codigo civil|tribunal' "$D/r" --exclude-dir=.git | head

# 4) CEBO: patrones de distribución fuera de banda. Cualquier acierto = DESCARTE INMEDIATO.
grep -rniE 'run as administrator|ejecutar como administrador|password: ?[a-z0-9]+|contrase|bit\.ly|linkolla|mediafire|\.rar|setup\.exe|loader' \
  "$D/r" --exclude-dir=.git | head
```

### Umbrales de decisión

| Señal | Verde | 🔴 Descarte |
|---|---|---|
| Ficheros no-git | ≥ 5, y al menos uno es el artefacto prometido (`SKILL.md`, `*.py`, corpus…) | ≤ 3, o ninguno es el artefacto prometido |
| Paso 3 (vocabulario del dominio en el **contenido**) | ≥ 1 acierto **fuera** de `.git/` y fuera del nombre del repo | **0 aciertos fuera de `.git/`** ← el caso de Chile |
| Paso 4 (patrones de cebo) | sin aciertos | **cualquier acierto** |
| `README.md` (sonda `raw…/<slug>/HEAD/README.md`) | **200** | **404** — ver abajo |
| Estrellas | *(no es señal)* | *(no es señal)* |

🟢 **La sonda más barata de todas, y en este pase fue discriminante perfecta: una llamada a
`raw…/<slug>/HEAD/README.md`.** De los 16 repos nuevos del pase 29, **15 devolvieron `200` y sólo el
cebo devolvió `404`**. Un proyecto real escribe su portada; un nombre ocupado deja la portada vacía
para que el visitante caiga en el fichero que sí escribieron. **Cuesta una llamada y va antes del
clone.**

🔴 **La regla dura, y es la lección del pase: `★ / ficheros_de_contenido` es una señal de FRAUDE, no
de calidad.** El cebo marcaba **19 ★ por fichero**; `fontes`, con cientos de ficheros y 40★, marca
una fracción de uno. Un repo con muchas estrellas y casi nada dentro no es un proyecto incipiente
popular: es un nombre ocupado.

⚠️ **Y la precaución operativa, que ya está en las normas de esta sesión pero aquí tiene su motivo
concreto:** clonar **a un directorio nuevo y vacío**, **nunca** ejecutar nada de dentro, **nunca**
lanzar un intérprete o un *build* desde ese directorio (un `json.py` plantado se carga con
`import json`), y tratar el árbol como **dato no confiable**. En este caso el contenido estaba
diseñado para ser ejecutado por una persona, no por un agente — pero el siguiente puede no estarlo.

### Dónde encaja en la cadena de gates

`P24` (sonda de canal, 6 llamadas) → **`P26` (gate de SUSTANCIA, 4 comandos)** → `P15` (gate de
pertinencia) → `P22` (barrido de estructura de tabla) → `P9`/`P13` (gate de licencia) → `P16`
(identidad de HEAD). **`P26` va antes que el gate de licencia y no después**: no tiene sentido leer
los bytes del `LICENSE` de un repo que no contiene nada, y de hecho el cebo **no tiene `LICENSE`**,
así que `P9` lo habría descartado por el motivo equivocado — y con eso se habría perdido el hallazgo.

---

## 🆕 P27 — **Investigación jurídica con fuente oficial en vivo, permisiva de punta a punta** (la receta que no se podía escribir hasta este pase)

Las recetas `P8` (citation integrity como producto) y `P10` (verificación de cita ejecutable) de esta
KB describían el **control**, pero el eslabón de **acceso a la fuente oficial** quedaba en manos de
APIs por jurisdicción o de servicios cerrados. `fontes` lo cierra con Apache-2.0, y con el reporte de
fiabilidad de este pase (**17-33 % de alucinación en herramientas legales específicas**, ver
`intel/trends.md`) deja de ser una mejora y pasa a ser el requisito.

### Las piezas, todas con licencia leída por bytes

| Papel | Pieza | Licencia | Por qué esta y no otra |
|---|---|---|---|
| **Fuente oficial en vivo** | [ykarapazar/fontes](https://github.com/ykarapazar/fontes) | 🟢 Apache-2.0 (11.358 B) | 130 jurisdicciones; enlace al original **en cada resultado**; `get_law_on_date` para el texto vigente en fecha pasada; jurisdicción como **parámetro**, no como herramienta |
| **Disciplina de cita** | [legaldatahunter/skills](https://github.com/legaldatahunter/skills) → `legal-citations`, `resolve-citation`, `multi-issue-memo` | 🟢 MIT (1.080 B) | Prohibición **explícita** de inventar URLs y obligación de sección de fuentes. ⚠️ Adoptar **el método**, no el MCP alojado que no es abierto |
| **Cite-checking académico** | [danepps/legal-research-skills](https://github.com/danepps/legal-research-skills) | 🟢 MIT (1.068 B) | Memorandos verificados, corrección de pruebas, Zotero, preparación SCOTUS. **North America** |
| **Redline auditable de salida** | [clauseo-ai/stetdoc](https://github.com/clauseo-ai/stetdoc) | 🟢 MIT OR Apache-2.0 | El memorando o el redline sale como **revisión de Word atribuida** y reversible |
| **Parsing de entrada** | `docling-project/docling` + `data-privacy-stack/presidio` | 🟢 MIT / MIT | Ya en esta KB: ingesta documental y enmascarado de PII **antes** del modelo |

### El cableado, y el orden no es negociable

```
         ┌─ documento del cliente ─┐
         │   docling → presidio    │  (parsear y enmascarar PII ANTES del modelo)
         └────────────┬────────────┘
                      ▼
        agente (skills: legal-research, multi-issue-memo, legal-citations)
                      │
                      ├──► fontes.search_case_law / get_law_on_date  ──► web OFICIAL
                      │        devuelve: extracto + URL del original
                      ▼
            ┌───────────────────────────────┐
            │  GATE DE CITA (bloqueante)    │  ◄── P10
            │  cada cita del borrador debe  │
            │  resolver a una URL que fontes│
            │  devolvió en ESTA sesión      │
            └───────────────┬───────────────┘
                 falla ─────┤─────► no se emite; se devuelve al agente
                            ▼
                     stetdoc  ──► .docx con control de cambios atribuido
```

### Los tres controles que hacen la receta defendible

1. **El gate de cita es bloqueante y se alimenta del *log de la sesión*, no del borrador.** Se
   comparan las URLs citadas contra las que `fontes` devolvió **en esa ejecución**. Una cita que el
   modelo «recuerda» y que nunca pasó por la herramienta **no pasa**. Esto es lo que convierte el
   17-33 % de alucinación reportado en un fallo detectado en lugar de un fallo entregado.
2. **La cobertura se declara por jurisdicción, no en bloque.** `fontes` compara contra el texto
   oficial sólo para legislación de **Países Bajos, Reino Unido y el U.S. Code**; para **86 países**
   la fuente es el registro de un tercero (*Lexifina*), no el publicador oficial. ⚠️ En una propuesta,
   esto va en una **tabla de cobertura por jurisdicción del engagement**, con la fuente real de cada
   una. Prometer «130 jurisdicciones desde la fuente oficial» es inexacto y es el tipo de inexactitud
   que un cliente jurídico detecta.
3. **`fontes` es beta v0.1 declarada.** Fijar el commit (`HEAD` medido hoy: `5ee6b9b5a`), monitorizar
   su página de estado, y **asumir fallos de búsqueda como caso normal**: el gate del punto 1 debe
   distinguir «no encontré fuente» (reintentar o escalar a humano) de «encontré y no concuerda»
   (bloquear).

### Variante APAC — y es la más completa de esta KB para una sola jurisdicción

Para un engagement fiscal coreano la receta se sustituye entera por el stack de `UpstageAI`, todo
MIT: `korean-tax-mcp` (norma citable, **56 de 57 herramientas de sólo lectura**) +
`korean-tax-calc-mcp` (**141** herramientas de cálculo determinista) + `korean-report-hwpx` (salida en
el formato **HWPX** de la administración, **en local**). El gate de cita del punto 1 sigue aplicando,
y además gana un segundo control gratis: **la capa de cálculo es determinista, así que se cubre con
tests unitarios** en lugar de con verificación de cita. Es el único plano de esta KB donde los tres
modos de fallo (cita, aritmética, escritura) tienen **tres controles distintos y un repo distinto
cada uno**.

---

## 🆕 Pase 30 (2026-12-08) — recetas del plano de la **CLÁUSULA ABUSIVA** (`P105`–`P109`)

> 🔢 **NUMERACIÓN, Y HAY QUE LEER ESTO ANTES DE AÑADIR LA SIGUIENTE RECETA.** La «regla correcta para
> el máximo» que este fichero dejó escrita más arriba **está rota y falla en silencio**: hoy devuelve
> **82** y el máximo real es **104**, porque desde el pase 27 las recetas se titulan `### 🧩 Pn` y la
> regla sólo admite un `🆕` opcional (ve 87 encabezados, **se le escapan 39**). Ver `T157`.
> **Regla robusta, su resultado y su fecha —las tres cosas, que es lo que faltaba:**
>
> ```
> # Devolvia 104 ANTES de este pase y devuelve 109 DESPUES (mis P105-P109), medido 2026-12-08.
> # Si hoy devuelve menos de 109, la regla se ha roto otra vez: arreglala, NO la obedezcas.
> grep -ohE '^#{1,6} .*\bP[0-9]{1,3}\b' compose/patterns.md | grep -oE '\bP[0-9]{1,3}\b' \
>   | grep -oE '[0-9]+' | sort -n | tail -1
> ```
>
> ⚠️ **Y antes de contar hay que descartar TRES clases de falso positivo**, que es lo que mi primer
> detector no hacía: (a) los **comentarios de shell** dentro de las vallas ``` —el `#` de Bash infló
> `P26` y `P27` a tres apariciones cuando son dos—, (b) los **títulos de sección que citan un rango**
> (`## Pase 28 … (`P100`–`P104`)`, **nueve de ellos** en este fichero), y (c) los separadores que la
> regla estricta no admitía (`### P64 · …`, `### `P71` — …`). **Sólo cuenta como definición el
> encabezado cuyo ID ABRE el texto y va seguido de separador.** Ver `T158`.
>
> 🔴 **Política de IDs en colisión: NO se renumera** (decisión previa de este fichero, que respeto).
> **Saldo auditado hoy: NUEVE IDs duplicados ×2 — `P16`, `P17`, `P18`, `P19`, `P26`, `P27`, `P67`,
> `P68`, `P69` — ninguno triplicado.** Esto **corrige el aviso de más arriba**, que listaba siete e
> incluía `P24` (tiene **una** definición, línea 1034) **y omitía `P67`–`P69`, que son los que el
> propio pase del aviso duplicó** al calcular su máximo con la regla rota (`T157`).

### 🧩 P105 — Resolutor de la **CONSECUENCIA** de una cláusula abusiva por régimen y por fecha de contrato ✅ **EJECUTADO: 17/17, 0 fallos, exit 0**

**El hueco:** los doce detectores del plano clasifican *«esta cláusula es abusiva»* y **ninguno sabe
en qué país está**. Y la consecuencia **no es la misma en ningún par de regiones** (`T163`): nulidad de
oficio en LATAM, no-vinculación en EMEA y Quebec, **infracción con importe** en Australia, y **ningún
régimen general** en EE. UU. federal. Un detector sin esta capa produce un hallazgo que no se puede
convertir en acción.

**La pieza:** un resolutor con **vocabulario cerrado de consecuencias** y **un invariante global**.

| Pieza | Repo / artefacto | Licencia (byte-read) |
|---|---|---|
| Detección de la cláusula | [he-yufeng/ContractGuard](https://github.com/he-yufeng/ContractGuard) | 🟢 **MIT** · 1.066 B · `1a3a659f5188` |
| Explicación en llano | [k1lst1x/LexisGuide](https://github.com/k1lst1x/LexisGuide) | 🟢 **MIT** · 1.062 B · `c5402fa67e41` |
| Consecuencia por régimen | **código propio de esta receta** (dos ficheros, sin dependencias) | — |

Vocabulario de salida: `VOID_IPSO_IURE` (BR `CDC` 51, MX `LFPC` 90) · `NOT_BINDING_ON_CONSUMER`
(UE 93/13, RU `CRA 2015`, QC `CCQ` 1437) · `VOID_PLUS_PENALTY` (AU `ACL`) ·
`NO_EFFECT_AGAINST_CONSUMER` (MX `LFPC` 87, contrato no inscrito) · `NO_GENERAL_REGIME` (EE. UU.
federal).

**El invariante, y es el que aporta el valor:** *una consecuencia que no sea `VOID_PLUS_PENALTY`
**nunca** lleva importe* — y al revés, `VOID_PLUS_PENALTY` **nunca** va sin importe. Aserto sobre
**todos los regímenes × 5 fechas**.

**Resultado de la ejecución (2026-12-08): 17/17 casos, 0 fallos, exit 0.** Los casos que valen son
las dos fronteras reales medidas en el pase:

```
PASS  AU contrato 2023-11-08 (vispera)        -> nulidad SIN sancion
PASS  AU contrato 2023-11-09 (dia 1)          -> VOID_PLUS_PENALTY 50M
PASS  AU contrato 2026-03-27 (vispera)        -> sigue 50M
PASS  AU contrato 2026-03-28 (doble)          -> 100M
PASS  MX art.87 NO inscrito                   -> el contrato no produce efectos
PASS  MX art.87 inscrito                      -> vuelve al juicio de contenido
PASS  MX art.87 sin saber si esta inscrito    -> REHUSA resolver (no adivina)
PASS  US federal                              -> NO_GENERAL_REGIME y sin importe
PASS  INVARIANTE muerde: nulidad+importe es rechazado
PASS  resolve() no contiene importes ni fechas literales
PASS  una clausula identica -> CUATRO consecuencias distintas
```

📌 **Tres decisiones de diseño que son el entregable, más que el código:**
1. **El importe y las fechas NO están en la rama de decisión** — van en una tabla
   `penalty_schedule = ((desde, importe), …)`, y **un test lo comprueba leyendo el código fuente de
   `resolve()`** y exigiendo que no contenga `50_000_000`, `100_000_000` ni `2023`. Los topes de este
   plano ya cambiaron una vez (2026-03-28): **parametrizar, nunca constantes.**
2. **`NO_GENERAL_REGIME` es un RESULTADO, no un error.** El vacío federal estadounidense se devuelve,
   se imprime y se factura (`P109`).
3. **Ante la falta del dato de inscripción, el resolutor REHÚSA** (`ValueError`) en vez de suponer.
   El art. 87 mexicano cambia la consecuencia según un hecho externo: **adivinarlo es inventar
   derecho.**

⚠️ **Límite declarado, igual que `travel` 45, `automotive` 32 y `energy` 37: los tests prueban que la
implementación respeta LA REGLA QUE LE DI, no que la regla esté vigente.** Ningún texto primario fue
leído en este pase (ver `intel/trends.md § huecos`).

### 🧩 P106 — El corpus de **verdad declarada**: los dos registros oficiales al lado del corpus anotado (EMEA + LATAM)

**El hueco medido:** los doce detectores del plano se entrenan o evalúan sobre **UNFAIR-ToS**, es
decir **50 condiciones de servicio anotadas por investigadores**. Mientras tanto, **~7.500 cláusulas
anuladas por tribunales polacos** y **los modelos de contrato aprobados por PROFECO** están publicados
y **ningún repo los toca**.

**La receta, y la asimetría es el diseño:** **Polonia publica lo PROHIBIDO (negativos etiquetados por
un tribunal); México publica lo APROBADO (positivos filtrados por un regulador).** Juntos son **las
dos clases** del conjunto de entrenamiento que nadie está usando, y su etiqueta **no es la opinión de
un anotador: es el acto de una autoridad.**

1. **Ingesta Polonia:** CSV del registro → **reconversión Windows-1250 → UTF-8** (paso obligatorio y
   la causa más probable de corrupción silenciosa en las cláusulas con diacríticos polacos), una fila
   por cláusula, **la fecha de la resolución como clave de vigencia**.
2. **Ingesta México:** `RPCA` por **número de inscripción** (`145-2026`, `237-2026`, …) como clave
   estable.
3. **Al lado, no encima:** el corpus anotado (CLAUDETTE / UNFAIR-ToS) se mantiene como **conjunto
   separado y etiquetado como tal**. ⚠️ **No se mezclan**: una anotación de investigador y una
   anulación judicial **no son la misma etiqueta**, y promediarlas destruye lo único que hace valioso
   el registro.
4. **Historial del cambio:** [tosdr/ToSBack3](https://github.com/tosdr/ToSBack3) (**AGPL-3.0**,
   despliegue **aparte** y citado) aporta **la versión anterior** de unas condiciones ⇒ permite
   preguntar *«¿esta cláusula es NUEVA?»*, que es la pregunta que ningún detector del plano responde.

🔴 **Urgencia real y declarada:** el registro polaco **perdió su base de publicación el 2026-04-17**,
**dejó de publicarse el 2026-04-18** y volvió **anonimizado**; su mecanismo de alimentación **está
agotado** (sólo casos previos a la reforma de 2016). **Es un corpus finito y cerrado por arriba.**
⚠️ **No lo leí** (`rejestr.uokik.gov.pl` → HTTP 000): cifras y fechas son de **fuente secundaria** y
las fuentes **discrepan**. Primer paso de la receta: **contar las filas uno mismo.**

### 🧩 P107 — Gate de licencia **DEL CORPUS**, y va ANTES del gate del repo (Global)

**El hallazgo que la obliga:** el plano tiene un activo **MIT de 154★** y su *benchmark* de referencia,
[coastalcph/lex-glue](https://github.com/coastalcph/lex-glue) (**275★**), **no tiene fichero de
licencia** — ausencia probada sobre **16 nombres × 2 ramas = 32 rutas 404**, con **control
`README.md` → 200 en ambas ramas**, y `license: null` en la API.

**La regla, que es de ORDEN y no de contenido:** `P9`/`P13` leen el `LICENSE` del **repo de código**.
En un plano cuya pieza central es un modelo, eso **da verde y el entregable sigue sucio**, porque lo
que falta es el grant **del dato**. ⇒ **el gate de licencia del conjunto de datos se ejecuta ANTES del
gate del repositorio.** Un modelo MIT entrenado sobre un corpus sin grant no es un entregable limpio,
y **ninguna licencia del código lo arregla**.

Procedimiento: (1) identificar **el corpus**, no sólo el repo; (2) leer sus bytes de licencia con
**control positivo** en cada ausencia afirmada; (3) si no hay grant, **subir a las fuentes
originales** (en este plano: el corpus CLAUDETTE y sus propios términos) o **preguntar al
mantenedor**; (4) **no entrenar y no entregar** mientras (2) y (3) estén abiertos; (5) dejar escrito
**qué rutas se probaron**, para que el sucesor no repita el sondeo.
⚠️ **Y lo que este pase NO pudo hacer:** leer las licencias de los *datasets* equivalentes en Hugging
Face — **`huggingface.co` da HTTP 000, incluida la raíz** (13.ª pasada de la flota con esta deuda).

### 🧩 P108 — Auditor de contadores con **máximo robusto** y **barrido de vallas de código** (Global)

**El hueco:** esta KB numera `T`, `P` y ordinales a mano, y su propia regla documentada para hallar el
máximo **devuelve 82 cuando el máximo es 104** (`T157`), mientras el detector ingenuo de duplicados
**cuenta comentarios de shell como encabezados** (`T158`).

```
# 1) maximo robusto (2026-12-08: 104 antes de este pase, 109 despues de el)
grep -ohE '^#{1,6} .*\bP[0-9]{1,3}\b' compose/patterns.md | grep -oE '\bP[0-9]{1,3}\b' \
  | grep -oE '[0-9]+' | sort -n | tail -1

# 2) duplicados REALES (2026-12-08 => 9: P16 P17 P18 P19 P26 P27 P67 P68 P69, todos x2)
#    descarta las TRES clases de falso positivo: vallas de codigo, titulos que citan rango,
#    y exige que el ID ABRA el texto del encabezado seguido de separador.
python3 - <<'PY'
import re, collections
DEF = re.compile(r'^#{2,4} (?:[^\w\s`]+ )?`?(P\d{1,3})`?\s*[\u2014\-\u00b7:]')
fence, defs = False, []
for n, ln in enumerate(open('compose/patterns.md', encoding='utf-8'), 1):
    if ln.startswith('```'):
        fence = not fence; continue
    if fence or not ln.startswith('#'):
        continue
    if 'Pase ' in ln:            # titulo de seccion que cita un rango: NO es definicion
        continue
    m = DEF.match(ln)
    if m: defs.append((m.group(1), n))
c = collections.Counter(k for k, _ in defs)
print('definiciones:', len(defs), '| maximo:', max(int(k[1:]) for k in c))
print('duplicados:', sorted({k: v for k, v in c.items() if v > 1}.items(),
                            key=lambda x: int(x[0][1:])))
PY

# 3) toda referencia `Tn`/`Pn` resuelve a una definicion real
```

📌 **La regla de oro que este pase añade y que vale para las doce industrias: TODA REGLA DE CONTEO QUE
SE DEJE ESCRITA SE PUBLICA JUNTO AL VALOR QUE DEVOLVÍA Y LA FECHA.** Sin eso, el sucesor no puede
distinguir «la regla funciona» de «la regla devuelve un número plausible y equivocado» — y **este
fichero demuestra que la segunda es la que pasa.** Un comando heredado que miente con éxito es peor
que una frase-puntero que no resuelve: **la frase no resuelve y se nota; el comando resuelve y no se
nota.**

### 🧩 P109 — Los tres entregables **regionales** del plano, y ninguno es el mismo producto

| Región | Entregable | Por qué ése y no otro |
|---|---|---|
| **North America** | **Memo de alcance de deberes INEXISTENTES** + los dos controles binarios de Quebec | EE. UU. federal **no tiene régimen general** y su regla de suscripciones fue **anulada** (2025-07-08) y **retirada del CFR** (2026-02-12) ⇒ el hallazgo negativo *es* el producto. Quebec sí legisló (`Bill 10`, 2026-06-12): **botón de cancelación** y **cláusula anti-reseña**, auditables sin abogado. **Cuarto plano de la flota con forma de hallazgo negativo.** |
| **EMEA** | **Catálogo versionado de la lista negra** (anexo I del acto propuesto) + captura del registro polaco | La lista es **ampliable por la Comisión por diseño** ⇒ catálogo, **nunca constantes**. Y el `DMCCA` británico ya aplica con **mano blanda declarada** los primeros meses: ventana para llegar con el expediente hecho. |
| **APAC** | **Expediente de cumplimiento del proveedor, con la FECHA DEL CONTRATO como campo obligatorio** (AU) + **autoauditoría anual con certificado** (IN) | Es la única región donde la cláusula es **infracción con importe** (tope **100 M A$** desde 2026-03-28) ⇒ **paga el proveedor, no el consumidor**. Y en India la obligación **tiene periodicidad** (reglas de 2026-09-09): producto recurrente. |
| **LATAM** | **Paquete de acreditación `RPCA`** (MX) + **motor del art. 51 con lista ABIERTA** (BR) | **El interlocutor PIDE ENTRAR** —como el `Redata` de `energy` 37—, así que no hay que convencerlo de que el deber existe; y el art. 87 cuantifica el riesgo: sin inscripción, **el contrato no produce efectos**. ⚠️ **Parametrizado: qué contratos obligan lo fija una NOM, no la ley.** |

⚠️ **Lo que las cuatro comparten, y es la advertencia:** el **detector** es el mismo en las cuatro
(`ContractGuard`, MIT) y **el entregable no se parece en nada**. Vender el mismo producto en las
cuatro regiones es el error que este plano castiga más rápido, porque en tres de ellas **no hay
importe que perder** y en Australia **hay cien millones**.

## 🆕 Pase 31 (2026-12-09) — recetas del plano del **CANAL INTERNO DE DENUNCIA** (`P110`–`P114`)

> **Serie:** continúa en `P110` tras los `P105`–`P109` del pase 30. ⚠️ **Aviso de numeración vigente:
> existe una serie paralela que colisiona en el tramo `P87`–`P95`; ver el aviso al principio de este
> fichero. Este pase usa el tramo llano `P110`–`P114`, sin colisión.**

### 🧩 P110 — **Canal interno de denuncia conforme a la Directiva (UE) 2019/1937** (EMEA)

**Para quién:** cliente público (cualquier tamaño) o privado con **≥50 empleados** en la UE.

**Piezas, con licencia medida:**

| Papel | Pieza | Licencia **medida en el fichero** |
|---|---|---|
| Canal completo multi-tenant | [`globaleaks/globaleaks-whistleblowing-software`](https://github.com/globaleaks/globaleaks-whistleblowing-software) (1.535★, rama **`stable`**) | **AGPL-3.0 + §7 ADDITIONAL TERMS**, 41.172 B |
| Alternativa que nació para la norma | [`openwhistle/OpenWhistle`](https://github.com/openwhistle/OpenWhistle) (11★) | GPL-3.0 canónica, 35.149 B |
| Escalón PyME, más barato de operar | [`scidsg/hushline`](https://github.com/scidsg/hushline) (140★) | AGPL-3.0 **canónica byte-idéntica**, 34.523 B |

**Cómo se cablea:**

1. **Despliega GlobaLeaks *self-hosted*** en infraestructura del cliente (es Python + Tor/HTTPS). El
   *multi-tenancy* permite un *tenant* por filial, que es lo que pide un grupo con sociedades en
   varios Estados miembros.
2. **Configura los dos relojes de la Directiva como estado del expediente**, no como recordatorio de
   correo: acuse de recibo y respuesta sustantiva. ⚠️ **Los plazos concretos (7 días / 3 meses) salen
   de fuentes de proveedor y se contradicen entre sí (`3031-G3`): LÉELOS EN EL TEXTO TRANSPUESTO DEL
   ESTADO ANTES DE PARAMETRIZAR.** La Directiva es una, **los 27 ejecutores no**.
3. 🔴 **ANTES de personalizar la marca, lee `LICENSE` de GlobaLeaks.** Los términos del §7 obligan a
   un **«Modified Material Notice»** *prominente y cómodamente accesible en la interfaz*, con
   *tamaño de fuentes e iconos proporcionado*, y **en el mismo idioma de la UI**. **Esto es un
   requisito de diseño del entregable, no una nota legal al pie.** Si el cliente rechaza el cartel,
   la pieza es **`hushline`** (AGPL canónica limpia, sin términos añadidos) o **`OpenWhistle`**.
4. **Conecta el AI Act si el cliente usa IA de alto riesgo**: el art. 87 canaliza las denuncias de
   infracción del Reglamento de IA **por esta misma Directiva**. ⚠️ **Dato de UNA secundaria
   (`3031-G4`) — verifícalo antes de venderlo, pero si se confirma es la bisagra que convierte este
   canal en artefacto de gobernanza de IA.**

**Lo que NO se puede prometer:** ninguna de las tres piezas es permisiva. **No hay versión cerrada
del entregable.**

---

### 🧩 P111 — **Trazabilidad de la NO-REPRESALIA japonesa**: el producto que NO existe y que el deber acaba de crear (APAC)

**Para quién:** empleador en Japón con **>300 trabajadores**. **El reloj ya venció: 2026-12-01.**

**Por qué no es `P110` con otro idioma:** en Japón el canal **ya era obligatorio desde junio de
2022**. Lo que entró en vigor hace ocho días es **la pena**: represalia = delito (hasta 6 meses o
¥300.000 a la persona; **hasta ¥30.000.000 a la empresa**), y **toda medida adversa dentro de los 12
meses siguientes al reporte se PRESUME represalia**.

⇒ **El entregable no es recibir la denuncia: es poder PROBAR que una decisión de RR.HH. posterior
tenía causa anterior e independiente.**

**Cómo se cablea (y aquí Globant construye, no integra):**

1. **Canal**: `globaleaks` o `hushline` como en `P110` — es la parte resuelta.
2. 🥇 **Sello temporal de la CAUSA, que es la pieza ausente.** En el momento del reporte, congela un
   expediente de los procesos de RR.HH. **ya abiertos** sobre esa persona (evaluación, PIP,
   reestructuración, expediente disciplinario) con fecha anterior verificable. Es un registro
   **append-only con sello de tiempo**: la primitiva existe en abierto, el producto **no**.
3. **Ventana de 12 meses como objeto de primera clase**: toda acción adversa propuesta sobre un
   denunciante dentro del año dispara una **revisión obligatoria** que exige adjuntar la causa
   preexistente sellada en el paso 2.
4. **Separación de identidad**: la reforma **prohíbe exigir que alguien revele su condición de
   denunciante** y la conducta dirigida a **identificarlo**. El flujo de RR.HH. debe poder preguntar
   «¿esta persona está en ventana?» **sin devolver quién denunció qué**. Es una consulta ciega, y es
   un requisito de arquitectura, no de política.
5. **Excluye los traslados** del disparador penal (la reforma los exceptúa por dificultad
   probatoria), pero **mantenlos en el registro civil**: la carga de la prueba sigue invertida en vía
   civil.

**Dependencia honesta:** `grievance redressal` (1.313 repos) **no sirve** —son trabajos de clase— y
`vigil mechanism` da **6**. **No hay repo de partida para los pasos 2-4. Esta receta es desarrollo,
y es la nominación de producto del pase.**

---

### 🧩 P112 — **Auditoría de impedimento Rule 21F-17**: en North America el entregable NO es el canal (North America)

**Para quién:** emisor cotizado en EE. UU., o cualquier empresa con empleados allí.

**El encuadre que hay que decir en la primera reunión:** no existe mandato general federal de canal
interno. **El riesgo es el contrario**: que el canal, o los textos que lo rodean, puedan leerse como
un impedimento a acudir directamente a la SEC. **32 acciones de *enforcement* desde 2015**; **18 M$
a JPMorgan Securities** (enero 2024, la mayor); **siete empresas y >3 M$ combinados** en septiembre
de 2024; **Foot Locker, acuerdo anunciado el 2026-05-22**.

**Cómo se cablea (es un producto de análisis de texto, no una plataforma):**

1. **Inventario de los seis textos que la SEC ha mirado**: NDA, código de conducta, manual del
   empleado, contrato de trabajo, **acuerdo de salida** y **plantilla de indemnización**. Los casos
   sancionados vivían en los dos últimos.
2. **Clasificador de cláusulas de impedimento** sobre ese corpus. Sustrato permisivo disponible:
   [`ThomasMoreAI/legal-skills-open`](https://github.com/ThomasMoreAI/legal-skills-open) (156★,
   **Apache-2.0**, 11.314 B) para el andamiaje de *skills* jurídicos, y
   [`open-legal-products/mike`](https://github.com/open-legal-products/mike) (4.590★, **MIT** —
   1.082 B, **no AGPL como publica una secundaria**) como plataforma *self-hostable* encima.
3. **Las dos señales que hay que buscar**, porque son las que se han sancionado: (a) **renuncia al
   premio** del denunciante; (b) **obligación de notificar a la empresa** antes o después de acudir
   al regulador, o de obtener su consentimiento.
4. **Salida = *redline* + matriz de riesgo por documento y jurisdicción**, no un panel de control.
5. ⚠️ **Y la frase que NO puede aparecer en el producto final del cliente: «reporta internamente
   primero».** Es buena práctica en la UE (`P110`) y **es la conducta que la SEC persigue**.

**El cruce que vende solo:** un cliente con empleados en la UE **y** en EE. UU. necesita `P110` y
`P112` **a la vez**, y los dos entregables **se contradicen en la redacción**. Resolver esa
contradicción es el trabajo.

---

### 🧩 P113 — **Gate de licencia por DELTA DE TAMAÑO**: detecta en una línea los términos que la insignia oculta (Global)

**El problema que resuelve:** una insignia SPDX verde **no prueba** que el fichero sea el
instrumento canónico. Medido hoy: `globaleaks` muestra **`AGPL-3.0` limpia** y su `LICENSE` lleva
**6.652 bytes de términos adicionales del §7** que imponen un cartel en la UI del producto.

**La receta, y va ANTES del gate del repo (`P107`) y del gate de sustancia (`P26`):**

```bash
# 1) FILTRA POR CÓDIGO HTTP ANTES DE MEDIR. `curl -o` escribe el cuerpo también en un 404,
#    y el cuerpo de un 404 de raw.githubusercontent son 14 bytes que parecen una licencia.
code=$(curl -s -o lic.tmp -w '%{http_code}' "https://raw.githubusercontent.com/$SLUG/$BRANCH/LICENSE")
[ "$code" = "200" ] || { echo "sonda inválida, NO es ausencia de licencia"; exit 1; }

# 2) MIDE LAS TRES COLUMNAS. Ninguna basta sola (ver T168).
stat -c%s lic.tmp; wc -w < lic.tmp; wc -l < lic.tmp
tr -d '[:space:]' < lic.tmp | sha256sum | cut -c1-12   # receta de la flota: BORRAR, no colapsar

# 3) RESTA EL CANÓNICO DEL SPDX QUE DECLARA LA INSIGNIA
#    AGPL-3.0 = 34520 B (variante http) / 34523 B (variante https) · 5535 pal. · 661 lín.
#    GPL-3.0  = 35149 B · 5644 pal. · 674 lín.
#    MIT      = 1067-1082 B · 168-171 pal. · 19-21 lín.
#    delta ~0  => verbatim
#    delta > 0 => HAY TÉRMINOS AÑADIDOS QUE LA INSIGNIA NO MUESTRA  <-- PARA Y LEE

# 4) CONFIRMA LA IMPOSICIÓN con la cabecera correcta, NO con el título de la sección:
grep -c 'ADDITIONAL TERMS PURSUANT TO SECTION 7' lic.tmp   # 0 en canónicas, 3 en globaleaks
#    NO uses  grep -i 'additional terms'  => el sec.7 de la propia GPL SE TITULA ASÍ:
#    100 % de falsos positivos sobre todo el universo AGPL/GPL (ver T169)

# 5) PUERTA DE PAGO (sonda heredada de gaming cycle 44), independiente de la anterior:
grep -ci 'may only be used in production' lic.tmp   # 0 en los seis ficheros de este plano
```

⚠️ **Y las dos trampas de ruta:** `/LICENSE` **es una suposición**. `courtlistener` responde 404 ahí
y tiene el grant en **`LICENSE.txt`**; `securedrop-client` responde 404 con insignia `AGPL-3.0`.
**Prueba `LICENSE.md`, `LICENSE.txt`, `COPYING`, `COPYING.md`, `LICENCE`, `NOTICE` antes de declarar
ausencia.** Y **un prefijo de 109 bytes tumba la detección** mientras **6.652 bytes de sufijo no la
tocan**: si la insignia dice `NOASSERTION`, **mide el cuerpo contra el canónico antes de asustar al
cliente** — en `securedrop` el grant es AGPL-3.0 **perfecta y verbatim**.

---

### 🧩 P114 — **Los cuatro entregables regionales del plano, y ninguno es el mismo producto**

| Región | El deber | El entregable | La pieza de partida |
|---|---|---|---|
| **EMEA** | Tener el canal y responder en plazo (≥50 empleados + sector público) | **El canal**, parametrizado por Estado miembro | `globaleaks` / `OpenWhistle` / `hushline` — **todas copyleft** |
| **APAC** | **No represaliar** (>300 trabajadores, Japón) — **DELITO desde 2026-12-01** | **La trazabilidad de la no-represalia** y la consulta ciega de «ventana de 12 meses» | **No existe. Es desarrollo** (`P111`) |
| **North America** | **No impedir** la vía al regulador | **Auditoría y *redline* de seis textos contractuales** | `legal-skills-open` (Apache-2.0) + `mike` (MIT) — **las únicas permisivas del plano** |
| **LATAM** | Canal **con anonimato** (empresas con CIPA, Brasil) | El canal, **y la prueba del anonimato** | `globaleaks` / `hushline`. ⚠️ **Chile y México NO MEDIDOS** (`3031-G1`) |

⚠️ **Lo que las cuatro comparten, y es la advertencia:** **el canal es el mismo pieza por pieza y el
entregable no se parece en nada.** En EMEA se vende la plataforma; en APAC se vende software que **no
existe todavía**; en North America **no se vende plataforma en absoluto**, se vende análisis de
texto; en LATAM se vende la plataforma más una prueba. **Proponer «un canal de denuncias global» es
el error que este plano castiga más rápido, porque en North America ese mismo canal, mal redactado,
es la infracción.**

---

### 🧭 Lo que **NO** hay que proponer en este plano (medido en el pase 31)

1. ⛔ **No prometas un entregable cerrado/propietario.** Las nueve piezas reales son **seis
   AGPL-3.0, una GPL-3.0, una sin licencia y una archivada**. **Cero permisivas.** Los dos MIT del
   censo (`verisphere`, 25★, tres días de vida; `onymochat`, push 2021) **no son canales de
   cumplimiento**.
2. ⛔ **No despliegues GlobaLeaks con la marca del cliente sin leer su `LICENSE`.** Los términos del
   §7 exigen un aviso **visible, proporcionado y en el idioma de la UI**. Si eso no cabe en el
   diseño, **cambia de pieza antes de firmar**, no después.
3. ⛔ **No busques repos por `internal reporting channel`** (38 resultados, **100 % señuelo**:
   robótica FTC, GitHub docs, Minecraft, *spam*). Busca por **`whistleblowing`** (307) y por el
   **número del instrumento** (`2019/1937`, 9).
4. ⛔ **No prometas una base de partida india apoyándote en `grievance redressal`** (1.313): son
   **trabajos de clase**. El término societario real es `vigil mechanism` y da **6**.
5. ⛔ **No vendas en EE. UU. el producto de la UE.** Un «reporta internamente primero» es la conducta
   de las **32 acciones** de la Rule 21F-17.
6. ⛔ **No cites a un cliente los plazos de la Directiva (7 días / 3 meses) ni las multas nacionales
   sin leer el texto transpuesto**: las fuentes de proveedor **se contradicen** y seis Estados no
   fijan sanción (`3031-G3`).
7. ⛔ **No afirmes que Chile o México no tienen deber en este plano.** **No se midieron** (`3031-G1`).
8. ⛔ **No confíes en la licencia que publica una fuente secundaria**: `mike` se publica como
   AGPL-3.0 y es **MIT**; `courtlistener` se publica como AGPL-3.0 y su insignia es `NOASSERTION`.
   **Es justo el campo que decide si se puede construir encima.**

## 🆕 Pase 32 (2026-12-10) — recetas del plano del **CONTROL DE CONFLICTO DE INTERESES** (`P115`–`P119`)

> Las cinco recetas son **composición sobre piezas verificadas hoy** por API de GitHub y por lectura del
> `LICENSE` byte a byte. **No he ejecutado ninguna** (`3032-G7`): no he desplegado `splink`, no he
> construido un libro de partes y no he probado un bloqueo.

### 🧩 P115 — **El libro de partes conforme, con el DOMINIO DE BÚSQUEDA como parámetro de primera clase** (Global)

**Problema que resuelve**: las ocho jurisdicciones medidas en este pase imponen el mismo deber sobre
**cinco dominios distintos**, y ninguna pieza abierta o propietaria expone ese dominio como
configuración. Un despacho con sedes en Nueva York, Seúl y São Paulo necesita **tres respuestas
distintas a la misma pregunta**.

```
[Libro de partes]        PostgreSQL. CINCO clases de parte, no una:
                           cliente_actual · cliente_anterior · contraparte
                           consulta_declinada   ← § 25.2 JP: obligatoria, y NO está en un CRM
                           interes_propio_firma ← SRA 6.1: la firma como parte
                         + tabla alianzas (OAB art. 19: cooperación permanente)
          ↓
[Motor de cotejo]        splink (MIT, moj-analytical-services) sobre DuckDB
                         modelo Fellegi-Sunter; comparadores de apodo y de SUFIJO SOCIETARIO
          ↓
[Gate de DOMINIO]        ← EL ESLABÓN QUE NO EXISTE EN NINGUNA DE LAS 12 KBs
                         tabla jurisdiccion → {ambito, caducidad, consentimiento_salva}
                           US   → despacho        · sin caducidad · 1.10(a)(2) pantalla
                           KR   → ABOGADO         · sin caducidad · sólo supuesto 2.º
                           JP   → despacho + declinadas · sin caducidad · supuestos 3 y 9
                           UK   → despacho + interes_propio_firma · 6.1 SIN consentimiento
                           BR   → despacho + alianzas · art. 20: conservar UN mandato
                           AE   → despacho como una entidad · estándar PROSPECTIVO
                           SA   → despacho · 🔴 caducidad 3 a / 5 a (SIN VERIFICAR, 3032-G2)
          ↓
[Informe]                «conflicto POSIBLE» + candidatos + dominio aplicado + jurisdicción
          ↓
[Determinación]          EL ABOGADO. El sistema NO exonera.
```

**Por qué funciona**: `splink` es MIT, está vivo (*push* 2026-12-09) y lo publica el Ministerio de
Justicia del Reino Unido, así que el motor no es el riesgo. **Todo el valor del encargo está en las dos
tablas que no existen en abierto**: las cinco clases de parte y el mapa de dominio por jurisdicción.
⚠️ **El campo `caducidad` tiene que existir aunque hoy sólo Arabia Saudí lo use, porque es un campo que
cambia la respuesta sin que nadie toque el dato.**

### 🧩 P116 — **La pantalla del lateral: en North America el disparador del deber es RECURSOS HUMANOS, no la admisión del cliente** (North America)

**Problema que resuelve**: la Regla 1.10 imputa el conflicto del abogado entrante a todo el despacho.
La excepción de 1.10(a)(2) exige **cuatro cosas demostrables**, y `"lateral screening"` devuelve **0
repos en todo GitHub**.

```
[Disparador]        alta de empleado en RR. HH.  ← NO la apertura de asunto
       ↓
[Barrido inverso]   splink (MIT): asuntos del DESPACHO ANTERIOR del lateral
                    × asuntos vivos del despacho actual
       ↓
[Pantalla]          cuatro obligaciones, cada una con artefacto:
                      1. aislamiento OPORTUNO       → ACL + muralla (ethical-walls-matter, MIT)
                      2. sin participación en honorarios → asiento contable
                      3. notificación ESCRITA al cliente anterior afectado → plantilla fechada
                      4. CERTIFICACIÓN de cumplimiento → el entregable que nadie publica
       ↓
[Expediente]         sello temporal de cada paso; es lo que se exhibe si hay moción de inhabilitación
```

**Autoridad**: ABA Model Rule 1.10(a)(2); **NYC Bar Formal Opinion 2026-1** sobre la notificación de
pantalla del lateral; artículo del *Texas Bar Journal* de enero de 2026 que precisa que la excepción
sólo cubre el conflicto nacido de **la asociación con el despacho anterior**, no cualquier otro.
🔴 **Las cuatro son de secundaria: no he leído ni la Regla ni la Opinión en fuente oficial (`3032-G1`).**

### 🧩 P117 — **El registro de CONSULTAS DECLINADAS que el § 25.2 japonés obliga a conservar** (APAC)

**Problema que resuelve**: el 弁護士法 § 25.2 alcanza los asuntos **en que se recibió consulta de la
contraparte cuando el grado y el modo de la consulta permiten apreciar una relación de confianza** —
es decir, **consultas que nunca llegaron a encargo**. Un CRM de despacho, por construcción, borra o
nunca registra al que no contrató. El dominio del deber es **más ancho que la cartera**.

```
[Captura]       formulario de primera consulta → registro INMUTABLE aunque NO se acepte
                campos: partes, materia, fecha, PROFUNDIDAD de la consulta, quién atendió
       ↓
[Retención]     append-only (WORM o tabla con hash encadenado). NO se purga con el CRM.
       ↓
[Cotejo]        splink (MIT) contra el libro de partes de P115, clase consulta_declinada
       ↓
[Minimización]  Presidio (MIT, data-privacy-stack/presidio) antes de cualquier egreso a LLM
       ↓
[Veredicto]     supuestos 3 y 9 del § 25 admiten consentimiento del cliente del asunto vivo;
                el supuesto 2 NO lo admite → la compuerta debe distinguir el supuesto
```

⚠️ **Tensión real que hay que decirle al cliente: este registro guarda datos de personas que decidieron
no contratar al despacho.** Conservarlo es lo que el § 25.2 exige y minimizarlo es lo que exige la
protección de datos. **Presidio va antes del primer egreso, como en todas las recetas de esta KB.**
🔵 El slug correcto es **`data-privacy-stack/presidio`**: `microsoft/presidio` da **HTTP 422** en
solitario y **desaparece en silencio dentro de un lote `repo:`** (`T173`).

### 🧩 P118 — **Gate de licencia por IGUALDAD DE BYTES y por DELTA, con reconciliación de conjuntos de slugs** (Global)

**Problema que resuelve**: las tres sondas de metrología de este pase, cableadas en el orden en que se
tienen que ejecutar. Reemplaza al `P113` del pase 31, que sólo medía el delta.

```
1. VIVACIDAD    gh api search/repositories -f q='repo:A repo:B ...'
                ⚠️ y RECONCILIA: set(pedidos) − set(devueltos) = slugs OBSOLETOS
                   (sin esta resta el 422 no salta nunca dentro de un lote — T173)
                   confirma cada ausente EN SOLITARIO: HTTP 422 = renombrado o borrado
       ↓
2. DESCARGA     curl -s -o REPO~PATH -w '%{http_code}'   ← nombra por repo+path, nunca por path
                GUARD: si el código != 200, NO MIDAS. Un 404 de 14 B mide igual que un texto.
       ↓
3. IDENTIDAD    bytes · palabras · líneas · tr -d '[:space:]' | sha256sum | cut -c1-12
       ↓
4. IGUALDAD MIT  resto = bytes(fichero) − bytes(TITULAR VERBATIM hasta fin de línea)
                 resto ∈ {1057, 1067} ⇒ concesión MIT verbatim
                   1057 = título «MIT License» (plantilla GitHub)
                   1067 = título «The MIT License (MIT)» (SPDX antiguo), +10 B exactos
                 cualquier otro valor ⇒ LEE EL FICHERO
                 🔴 NO normalices el titular: ni len() sobre str, ni rstrip('.')
       ↓
5. DELTA         bytes − ancla del SPDX que declara la insignia
                 AGPL-3.0 = 34.520 B (http) / 34.523 B (https) · GPL-3.0 = 35.149 B
                 Apache-2.0 = 11.357–11.358 B · MIT = 1.057/1.067 + titular
                 delta ≠ 0 ⇒ diff contra el canónico. 🔴 UN DELTA NEGATIVO NO ES INOCUO.
       ↓
6. CONTROL NEG.  corre la sonda contra un canónico limpio ANTES de creerte un positivo
                 (el § 7 de la propia GPL se TITULA «Additional Terms» — 3031-R3)
```

**Rendimiento medido hoy**: 14 ficheros, 13 repos. Encontró **tres slugs obsoletos**, **una Apache-2.0
con el § 4(d) reescrito**, **cuatro repos sin licencia alguna** y **un falso positivo propio** que la
igualdad verbatim corrigió. 🔴 **Alcance honesto: no ha corrido sobre los 1.161+ repos censados en esta
KB (`3032-G6`).**

### 🧩 P119 — **Los cinco entregables regionales del plano, y ninguno es el mismo producto**

| Región | Qué compra el cliente | Pieza base | Qué NO se puede prometer |
|---|---|---|---|
| **North America** | **La pantalla del lateral y su certificación**, disparada por RR. HH. | `splink` (MIT) + `ethical-walls-matter` (MIT) | Que el sistema exonere el asunto: la determinación es del abogado |
| **EMEA** | El barrido que incluye **el interés propio de la firma** (SRA 6.1, sin consentimiento posible) y, en Alemania, **un expediente a prueba penal** (§ 356 StGB) | `splink` (MIT) | Reducir el riesgo del § 356 a una comprobación de nombres: el tipo exige oposición **real** de intereses |
| **APAC** | El **registro de consultas declinadas** (§ 25.2 JP) y, en Corea, un dominio **por abogado y no por despacho** (§ 31) | `splink` (MIT) + registro WORM | Un dominio único: Corea y Japón piden lo contrario el uno del otro |
| **LATAM** | El barrido extendido a **los despachos de cooperación permanente** (OAB art. 19) y el flujo del art. 20 (conservar un mandato, renunciar al resto preservando el secreto) | `splink` (MIT) | Numeración de artículos sin revisión: las secundarias citan versiones distintas del Código (`3032-G3`) |
| **MEA** | El estándar **prospectivo** de los EAU (Resolución 9/2025: «posibilidad real futura») y, en Arabia Saudí, un libro de partes **con caducidad** | `splink` (MIT) + campo `caducidad` | Que la caducidad saudí de 3/5 años esté verificada: es secundaria (`3032-G2`) |

🥇 **La frase de venta del plano, y es la única sin «pero»: el motor ya existe, es MIT y lo publica un
Ministerio de Justicia. Lo que no existe —en ninguna de las doce industrias— es el parámetro de
jurisdicción, y es justo lo que convierte un cotejo de nombres en un expediente defendible.**


## 🆕 P83 — **DSAR con reloj por jurisdicción**: el fork que el plano necesita, y el adaptador que no toca el núcleo

**El encargo, en una frase:** el orquestador abierto de solicitudes de acceso existe, es Apache-2.0, llegó a
484★ y **está archivado**; los dos extremos del flujo (ROPA de entrada, esquema de salida) tienen pieza
permisiva viva; y el parámetro que ninguna expone —**el plazo legal de la jurisdicción del interesado**— es
justo el que distingue cumplir de no cumplir. Esta receta cablea las tres capas y añade el parámetro.

### Piezas (todas verificadas el 2026-12-10 por API de búsqueda de GitHub + lectura byte a byte del `LICENSE`)

| Papel | Pieza | Licencia (leída) | Advertencia |
|---|---|---|---|
| Motor de orquestación | [ethyca/fides](https://github.com/ethyca/fides) | Apache-2.0 (11.357 B, canónica) | 🔴 **`archived: true`** — se adopta **como fork**, con su mantenimiento dentro del alcance |
| Diseño alternativo de orquestación | [open-privacy/dsrhub](https://github.com/open-privacy/dsrhub) | Apache-2.0 (11.357 B) | Dormido desde 2023-05-05, rama **`master`**. Referencia de diseño para microservicios |
| ROPA / inventario de entrada | [jeffersongoncalves/laravel-lgpd-records](https://github.com/jeffersongoncalves/laravel-lgpd-records) + [filament-lgpd-records](https://github.com/jeffersongoncalves/filament-lgpd-records) | MIT (1.077 B, residuo 0) | ⚠️ El plugin está en rama **`3.x`**. Mantenedor único ⇒ **fork defensivo + CI propio** |
| Variante GDPR del ROPA | `jeffersongoncalves/laravel-gdpr-records` | MIT | Mismo autor, **art. 30** en vez de art. 37 |
| Esquema de salida | [UChicagoSUPERgroup/dsar-export-schemas](https://github.com/UChicagoSUPERgroup/dsar-export-schemas) | **BSD-3-Clause** (1.506 B) | 0★, pero es el **único** vocabulario de formato de entrega que existe |
| Vocabulario del proceso | [DaSKITA/darpal](https://github.com/DaSKITA/darpal) | MIT (1.064 B, residuo 0) | Dormido (2023). Útil para modelar estados del flujo |
| Detección de PII en el barrido | [presidio](https://github.com/data-privacy-stack/presidio) | MIT (1.084 B, residuo **0** con el modelo descompuesto) | **12.264★, vivo: push 2026-12-07.** ⚠️ Slug `microsoft/presidio` **renombrado** — confirmado hoy por el detector de `3033-R10` |
| Guardarraíl en el bucle del dev | [jjudop11/pipa-guard-public](https://github.com/jjudop11/pipa-guard-public) · [mattwagstaff/mcp-pii-guard-au](https://github.com/mattwagstaff/mcp-pii-guard-au) | MIT (residuo 0 ambas) | Corea y Australia. Previenen la fuga **antes** del commit |
| Asesoría multi-región (MCP) | [itssaeedyari/mcp-server-privacy-compliance-assistant](https://github.com/itssaeedyari/mcp-server-privacy-compliance-assistant) | Apache-2.0 (11.358 B) | Rama **`develop`**. Su README declara «*not legal advice*» ⇒ frontera de UPL explícita |

🔴 **NO entran en la receta:** `mukul975/Privacy-Data-Protection-Skills` (Apache-2.0 **con el texto operativo
editado**, `3033-R3`) ni `23tae/pipa-graph-rag` **como corpus** (su MIT cubre **sólo el código**; el texto de
la 개인정보 보호법 **no es redistribuible**, `3033-R2`) ni ninguna de las micro-piezas de `3033-G8`.

### El cableado

1. **Tabla de jurisdicción como dato de primera clase, no como `if`.** Una fila por jurisdicción del
   interesado, y es el corazón del entregable:

   | Jurisdicción | Acuse de recibo | Respuesta completa | Prórroga | Acto extra que casi nadie modela |
   |---|---|---|---|---|
   | **Corea** (PIPA 35(3)) | — | **10 días** | — | Negativa/aplazamiento exige **notificación motivada + vía de objeción, en los mismos 10 días**. ⚠️ Decisiones automatizadas: plazo distinto, **sin confirmar** (`3033-G2`) |
   | **Brasil** (LGPD 19) | — | **15 días** | — | **Respuesta simplificada INMEDIATA**, acto distinto de la completa (⚠️ `3033-G3`) |
   | **California** (CCPA/CPRA) | **10 días hábiles** | **45 días** naturales | **+45** | El acuse es un acto propio y sancionable aparte |
   | **UE** (RGPD 12(3)) | — | **1 mes** | **+2 meses** | La prórroga exige **informar del motivo dentro del primer mes** |
   | **India** (DPDP) | — | 🔴 **derecho NO en vigor hasta 13-05-2027** | — | Construir ahora contra `dpdp-interop-spec`; **no prometer plazo** (`3033-G4`) |

   ⇒ *El reloj no es un `timeout`: son **dos o tres relojes por jurisdicción** (acuse, respuesta simplificada,
   respuesta completa) y cada uno con su propio acto notificable.*

2. **Fork de `fides` con el parámetro inyectado.** Se mantiene su modelo de conectores (es lo que costó 484★
   y cinco años) y se sustituye su noción de *due date* por la tabla del punto 1, resuelta por la
   **jurisdicción del interesado**, no por la sede del cliente — distinción que decide el caso cuando una
   empresa brasileña trata datos de un residente coreano.
3. **ROPA como entrada obligatoria del barrido.** Los paquetes de `jeffersongoncalves` dan el inventario con
   la semántica jurídica ya modelada (`art. 37` / `art. 30`): finalidades, bases legales, destinatarios y
   transferencias internacionales. El orquestador **no barre bases de datos: barre el ROPA**, y lo que no esté
   en el ROPA sale en el informe como **hueco declarado**, no como «sin resultados».
4. **Entrega normalizada.** Salida conforme a `dsar-export-schemas` (BSD-3-Clause): ZIP con **manifiesto
   SHA-256**, redacción de datos de terceros y metadatos del art. 15. Que el formato sea estable es lo que
   permite **repetir** la entrega en un segundo acceso y demostrar que no cambió.
5. **Verificación de identidad como paso sellado, y es donde se pierden los casos.** Quién pidió, con qué
   prueba, en qué fecha. **El reloj arranca con la solicitud, no con la verificación** — salvo donde la norma
   diga lo contrario, y `3033-G1` impide afirmar dónde lo dice.
6. **Guardarraíl en el bucle del desarrollador.** `pipa-guard` (Corea) y `mcp-pii-guard-au` (Australia) en
   `Write`/`Edit`/`apply_patch`: el DSAR más barato es el de los datos personales que nunca se copiaron a un
   log. **Prevención, no auditoría.**
7. **Frontera de UPL explícita.** El MCP de asesoría devuelve *operational guidance*, nunca determinación
   jurídica, y la determinación la firma el DPO o el abogado. En **Brasil esto no es prudencia, es el litigio
   en curso**: ver el caso Enter/OAB-SP en `intel/market.md` (LATAM).

### Entregable

Un servicio de atención de solicitudes de acceso que, **para cada solicitud**, produce: expediente sellado
(quién, qué se barrió, sobre qué ROPA, con qué prueba de identidad), **el reloj correcto de la jurisdicción
del interesado con sus dos o tres actos notificables**, el ZIP normalizado con manifiesto, y la lista de
**huecos declarados** de lo que el ROPA no cubre. Sobre licencia: **Apache-2.0 + MIT + BSD-3-Clause en todo el
camino**, sin una sola pieza copyleft — y si la plataforma del cliente es AGPL (caso `elabftw`), el adaptador
vive fuera y no contamina (ver `verticals/solutions.md`, pase 33).

🥇 **La frase de venta del plano, y lleva su «pero» por delante: el deber es idéntico en las cuatro regiones,
el artefacto es el mismo, el motor existió con Apache-2.0 y 484★ — y está archivado. Vender esto es vender un
MANTENEDOR con un parámetro de jurisdicción, no una integración. Es el cuarto plano de esta flota que
converge en el mismo primitivo ausente, y el primero en que el parámetro que falta es un PLAZO cuyo
incumplimiento ya es sancionable hoy.**

## 🆕 Pase 34 (2026-12-10) — recetas del plano del **AGOTAMIENTO Y LA REVENTA DE LA LICENCIA** (`P120`–`P126`)

> **Numeración:** el espacio `P1`–`P119` está **íntegramente ocupado y es contiguo** (verificado contando las
> definiciones en cabecera, no las citas: 119 ids, 119 definiciones). **Este pase escribe `P120`–`P126` y la
> siguiente libre es `P127`.** ⚠️ El pase 33 tuvo que renumerar su receta de `P12` a `P83` por colisión: cuenta
> las **definiciones en cabecera** antes de elegir, no las menciones en prosa.

Todas las piezas citadas se verificaron el **2026-12-10** por el **par de sondas** (`git ls-remote` rc +
`search repo:`) y con **lectura del LICENSE en bytes**. 🔴 **Advertencia de grado que aplica a las siete
recetas: toda afirmación JURÍDICA viene de fuente secundaria** — esta sesión no alcanza ni un texto primario
(`3034-R1`/`T180-legal`). Las afirmaciones de **repositorio** sí son medidas propias.

### 🧩 P120 — **El expediente de reventa — las tres tablas que `snipe-it` no tiene** (Global)

**El hallazgo que la hace posible:** el libro mayor de licencias más usado del mundo abierto
([grokability/snipe-it](https://github.com/grokability/snipe-it), **AGPL-3.0**, 34.519 B leídos, **15.362★**,
push 2026-12-10) modela asientos, asignación, proveedor, coste y adjuntos — **y no tiene un campo para
ninguna de las tres cosas sobre las que se decide un litigio de reventa.**

**Cómo se cablea:**
1. **Base:** `snipe-it` (o [glpi-project/glpi](https://github.com/glpi-project/glpi), GPL-3.0, 6.731★, ⚠️ rama
   por defecto **`12.0/bugfixes`**, no `main`). **Elige por licencia, no por estrellas:** las dos son copyleft,
   así que esto es despliegue **para el cliente**, no producto revendible.
2. **Tabla `transferability`** — por cada licencia: cláusula literal del EULA, cita de la fuente, veredicto
   (`transferible` / `prohibida` / `silente`) y **jurisdicción del veredicto**, porque la misma cláusula da
   resultados opuestos en EMEA y North America (`T181-legal`).
3. **Tabla `title_chain`** — vendedor original, fecha, **territorio de la primera venta**, perpetua sí/no,
   divisible sí/no. El `[2026] EWCA Civ 872` trató la licencia por volumen como **licencias divisibles**: si tu
   tabla la guarda como un bloque, pierdes el argumento antes de empezar.
4. **Tabla `extinction_proof`** — acta de inutilización de la copia del cedente, firmada y fechada. **Es el
   eslabón con 0 repos en el mundo** (`certificate of destruction software` = 0,
   `software license decommission attestation` = 0) y la condición que Japón convierte en requisito probatorio.
5. **Capa de evidencia permisiva encima:** [anchore/syft](https://github.com/anchore/syft) (Apache-2.0,
   10.043★) para probar **qué está instalado de verdad**, contra lo que la tabla dice que se compró.
   ⚠️ **`syft` mide bits, no títulos:** sirve de contraste, no de fuente del derecho.

⇒ **Entregable:** las tres migraciones + el dictamen por jurisdicción. **No es una plataforma: es una extensión
de tres tablas sobre algo que ya tiene 15.362★.**

### 🧩 P121 — **Dossier de coherencia EULA/tienda/licencia** (North America)

**Por qué aquí y no en EMEA:** en el 9.º Circuito (`Vernor v. Autodesk`, 621 F.3d 1102, 2010) **el contrato
decide**: el test mira si el titular lo llama licencia y si **restringe significativamente la transferencia**.
⇒ El riesgo del cliente norteamericano **no es regulatorio, es de AFIRMACIÓN**: qué dijo la tienda que el
usuario «compraba» frente a qué dice el contrato que recibió.

**Cómo se cablea:** [OnTechnologyCo/contract-sla-guard-mcp](https://github.com/OnTechnologyCo/contract-sla-guard-mcp)
(MIT, MCP sin dependencias, cribado de riesgo de contratos SaaS) como puerta del agente sobre el corpus de
EULAs → extracción de las dos cláusulas del test de `Vernor` (denominación + restricción de transferencia) →
contraste contra los textos de la página de compra → tabla de divergencias con cita.
⚠️ **La pieza NO dicta el veredicto y no debe hacerlo:** `license agreement clause extraction` = **0 repos** en
todo GitHub, así que la extracción es trabajo a medida y el dictamen es humano. **La receta automatiza el
ACOPIO, no la conclusión.**

### 🧩 P122 — **Cadena de título para el agotamiento en el EEE** (EMEA)

**Por qué aquí:** es la única región donde **el agotamiento opera por imperio de la ley A PESAR del contrato**
(`UsedSoft` C-128/11 para programas bajo la Dir. 2009/24, confirmado y aplicado en
`JJH Enterprises (ValueLicensing) v Microsoft` [2026] EWCA Civ 872, 07-07-2026, con permiso al UKSC denegado).
⇒ El entregable **no** es un dossier contractual: es **prueba de hechos**.

**Cómo se cablea:** `snipe-it` + `title_chain` (Receta 120) con **tres campos obligatorios y no nulos**:
(a) la primera venta ocurrió **en el EEE** y la hizo el titular o con su consentimiento; (b) la licencia es
**perpetua** (no suscripción); (c) el cedente **inutilizó su copia**. Evidencia técnica de (c) con
[aboutcode-org/scancode-toolkit](https://github.com/aboutcode-org/scancode-toolkit) (**Apache-2.0 AND
CC-BY-4.0** — ⚠️ los **datos** son CC-BY-4.0: atribución obligatoria si redistribuyes el corpus de reglas) y
`syft` sobre los sistemas del cedente, **antes y después**, como par de instantáneas fechadas.
🔴 **El límite, dicho sin maquillar:** el `[2026] EWCA Civ 872` **no** resuelve que toda licencia Microsoft de
segunda mano sea libremente transferible, y **no** decidió la infracción de competencia de fondo. Vender esa
lectura es vender más de lo que la sentencia dio.

### 🧩 P123 — **El acta de extinción como artefacto de primera clase** (APAC)

**Por qué aquí:** Japón aplica el agotamiento a la reventa **si las copias originales se borran** — la
condición de `UsedSoft` convertida en **requisito probatorio**. ⇒ El acta deja de ser documentación y pasa a ser
**el objeto que habilita la venta**.

**Cómo se cablea:** `snipe-it` + tabla `extinction_proof` → firma criptográfica del acta y de las dos
instantáneas (`syft` antes/después) con una cadena de procedencia permisiva: `syft` (Apache-2.0) para el
inventario, [spdx/tools-python](https://github.com/spdx/tools-python) (Apache-2.0, **11.356 B** — el tercer
valor crudo legítimo del cuerpo Apache) para emitir el documento SPDX fechado, y
[microsoft/sbom-tool](https://github.com/microsoft/sbom-tool) (MIT, 2.102★ — ⚠️ su MIT **no lleva punto final**,
`3034-R2`, y concede exactamente lo mismo) como segundo emisor independiente.
⚠️ **No existe pieza abierta que FIRME un acta de extinción:** `license revocation attestation` = 1 repo,
`certificate of destruction software` = 0. **Esta parte se escribe.** Y 🔴 **India no tiene agotamiento digital
articulado** (gobierna el EULA), así que el acta **no habilita nada allí**: es la Receta 121, no esta.

### 🧩 P124 — **El inventario de títulos que no supone agotamiento** (LATAM)

**Por qué es distinta:** el agotamiento europeo es **territorial** y **no viaja a México ni a Brasil**. En
México la LFDA agota la primera venta de ejemplares **pero el titular de un programa conserva el derecho de
prohibir el ARRENDAMIENTO**; en Brasil (Lei 9.609/98 + 9.610/98) sólo hay **propuestas doctrinales**.
⇒ ***El producto LATAM NO es el expediente de reventa. Es el inventario de títulos con el veredicto en
blanco*** — y esa honestidad es el entregable, porque la alternativa que el mercado ofrece hoy es publicidad.

**Cómo se cablea:** `snipe-it` + `title_chain` **sin** `extinction_proof` (no hay regla que la premie) +
una columna `arrendamiento` para México, que es la excepción expresa, + **vigilancia legislativa apuntada al
Congreso mexicano**, no a Bruselas: hay **iniciativa de decreto de 07-10-2026** sobre reventa digital y la
tensión licencia/primera venta (🔴 no pude abrirla, `3034-G4`).
🔴 **Control de señuelos, y es obligatorio en esta región:** toda la prensa mexicana de «licencias europeas
legales con 80-90 % de descuento» (Crónica 14-05-2026, Tiempo Noticias, Licendi) es **publicidad de
revendedores y NO CITABLE**. Aplica aquí el `P26` (gate de sustancia) de esta misma página: **si la fuente
vende el producto del que informa, no es fuente.**

### 🧩 P125 — **El gate de clase jurídica — el parámetro que va ANTES de la jurisdicción** (Global)

**La receta que sólo esta KB puede escribir, porque es la única donde los dos objetos conviven.** `gaming`
(cycle 46) publicó EMEA como la región donde la reventa **NO** es ofertable; `enterprise` (pase 48) la publicó
como la región donde **SÍ** lo es. **Las dos son correctas:**

| Objeto | Directiva | Cadena | Resultado |
|---|---|---|---|
| **Programa de ordenador** | **2009/24** | `UsedSoft` C-128/11 → `ValueLicensing` [2026] EWCA Civ 872 | **se revende** |
| **Videojuego** (obra compleja) | **2001/29** | `Nintendo v. PC Box` C-355/12 → `Tom Kabinet` C-263/18 → Cass. fr. 23-13.738 | **no se cede** |

**Cómo se cablea:** una primera tabla `object_class` **antes** de `transferability`, con el tipo de obra y la
directiva aplicable, y una **regla de bloqueo**: ninguna fila de `transferability` puede resolverse sin
`object_class` relleno. ⇒ ***!!! **El error caro no es equivocarse de región: es resolver un inventario mixto
con la respuesta de su mitad más grande.** Un cliente que vende software empresarial Y juegos tiene **dos
regímenes en el mismo inventario**, y la clase del objeto decide la directiva antes de que la región diga
nada.*** !!!

### 🧩 P126 — **Metrología de licencias para due diligence, con el modelo corregido** (Global)

**Para qué sirve de verdad:** cuando el expediente del cliente depende de qué licencia tiene cada pieza, la
insignia de GitHub **no basta**: de las cinco `NOASSERTION` de este pase, **cuatro esconden una licencia
perfectamente identificable** (`ercole-io/ercole` es **GPL-3.0** en bytes;
`aboutcode-org/scancode-toolkit` es **Apache-2.0 AND CC-BY-4.0** declarado en `NOTICE`;
`Shelf-nu/shelf.nu` es **AGPLv3 con enclave**) **y una esconde la ausencia** (`zndr88/LicenseTrack`).

**Cómo se cablea, los cuatro controles en orden:**
1. **Par de sondas** antes de nada: `git ls-remote` rc + `search repo:`. `rc=0`+**1** ⇒ vivo canónico;
   `rc=0`+**422** ⇒ **renombrado O inaccesible**; `rc=128`+422 ⇒ no existe. (Dos renombrados nuevos este pase:
   `nexB/scancode-toolkit` y `snipe/snipe-it`.) ⚠️ **Usa `search repo:` para los metadatos, nunca
   `repos/{owner}/{repo}`, que da 403 en repos no adjuntados** (regla del pase 33, reconfirmada).
2. **Lista de nombres de fichero con token positivo multilingüe y umbral de longitud** — y añade
   **`<spdx-id>.LICENSE`** y un lector de **`SPDX-License-Identifier:` en `NOTICE`**, o declaras «sin licencia»
   a un repo de 2.695★.
3. **Modelo MIT, con el sustraendo correcto:**
   `bytes(sin CR) − sangría − bytes(NOMBRE del titular) = 1057 + 10·[título legado] − 13·[sin línea de título] − 5·[sin año] − 1·[sin punto final]`
   (residuo 0 en 10/10). 🔴 **Restando la LÍNEA de copyright en vez del NOMBRE, el modelo falla por −19 B en
   todo MIT canónico del mundo.**
4. **Huella Apache-2.0 por cuerpo normativo, no por bytes crudos:** 11.356 / 11.357 / 11.358 son **tres valores
   crudos legítimos** del mismo cuerpo (9.129 B, `sha256[:12] = 59d8f0ba87ad`, 5/5). ⚠️ **Publica el hash con
   la receta al lado:** la de `gaming` da 9.131 para el mismo texto porque su `tr` conserva el espacio de los
   extremos.

### 🧭 Lo que **NO** hay que proponer en este plano (medido en el pase 34)

- **No prometas un «motor de reventa» abierto.** `software license resale` = 25 repos y **10 de los 12 primeros
  son el mismo ejercicio de bootcamp** sobre una empresa **ficticia** («SoftSell», mayo de 2025), con 0★ y sin
  licencia. El único que intenta el negocio real (`GeniusCodes-JohnEluerkeh/BG-License-Manager`) tiene 0★ y
  **ningún fichero de licencia**.
- **No vendas el libro mayor como producto SaaS revendible.** 6 de 6 plataformas con masa son copyleft
  (4 AGPL-3.0, 1 GPL-3.0, 1 GPL-2.0). Las permisivas techan en **9-13★** y una de ellas no tiene licencia.
- **No uses el SBOM como prueba de titularidad.** Dice qué bits hay instalados; el expediente necesita qué
  **títulos** se compraron. Son dos inventarios distintos y confundirlos es el error de método del plano.
- **No traslades el veredicto de EMEA a LATAM.** El agotamiento europeo es territorial y ninguna fuente
  resuelve la compra en LATAM de una licencia revendida desde la UE.
- **No cites una sola cifra de mercado.** La categoría madre va de 1,59 MM a 4,34 MM USD para el **mismo 2026**,
  y «software licensing» de 2,8 MM a ~388 MM. **Cita la discrepancia, no el número.**
- **No cites fecha, caso ni tribunal de este pase como verificados en origen.** Esta sesión no alcanza ni un
  texto primario (`3034-R1`): todo lo jurídico es **fuente secundaria declarada**.
