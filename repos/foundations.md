---
industry: legal
region: Global
updated: 2026-12-24
---

# 🏗️ Repos fundacionales — Legal Services

> Bases sobre las cuales construir. Licencia abierta, comunidad activa.
> Última actualización: 2026-11-20
>
> Verificación por doble canal: **API de búsqueda de GitHub** (existencia, SPDX, estrellas,
> `archived`, `pushed_at`, rama) + **lectura byte a byte del LICENSE** en `raw` sobre `/HEAD/`.
> La columna de rama importa: cuatro de estos repos **no están en `main`**.


## 🏗️ Bases añadidas en el pase 50 (2026-12-24) — **el sustrato de QUIÉN SOSTIENE EL LOG**: motor de política → pasarela WORM → almacén de atestaciones → preservación; y **el mecanismo que la norma necesita para no extinguirse tiene TRES repos en el mundo**

Doble canal: `gh api search/repositories` (★, badge SPDX, `default_branch`, `pushed_at`, `archived`)
+ **lectura byte a byte del `LICENSE` sobre `raw`** con la **escalera anclada v4.1**.
**Todo byte incluye el `\n` final.** 🔴 **CINCO de estas bases NO están en `main`.**

| Base | Repo | ★ | Licencia (BYTES) | Badge | Rama | Qué sostiene del plano |
| --- | --- | ---: | --- | --- | --- | --- |
| 🥇🥇 **Cloud Custodian** | [`cloud-custodian/cloud-custodian`](https://github.com/cloud-custodian/cloud-custodian) | **6.132** | ✅ **Apache-2.0** (11.361 B, `c6a4b96517d8`) | Apache-2.0 | `main` | **Motor de reglas DSL sobre recursos de nube.** Es la pieza que puede **imponer y auditar** la retención allí donde el log vive de verdad. 🔑 **Y es quien ocupa la sonda `custodian`: 1.618 repos, y el sentido dominante NO es la custodia jurídica sino la GOBERNANZA DE NUBE** |
| 🥇🥇 **VersityGW** | [`versity/versitygw`](https://github.com/versity/versitygw) | **3.268** | ✅ **Apache-2.0** (11.357 B, `c71d239df917`) | Apache-2.0 | `main` | Pasarela S3 desplegable **on-premise**: permite servir el `Object Lock` que `aiact-audit-log` exige **sin entregar la custodia a un hiperescalar**. **La base más consecuente del plano para Globant** |
| 🥇 **MinIO** | [`minio/minio`](https://github.com/minio/minio) | **61.271** | 🔶 **AGPL-3.0** (34.523 B, `0d96a4ff68ad`) | AGPL-3.0 | 🔴 **`master`** | Almacén de objetos S3-compatible, el sustrato WORM más adoptado. ⚠️ **AGPL-3.0 CASTIGA el empaquetado como servicio**, y `pushed_at` **2026-04-24**. 🥇 **Sus bytes corroboran a `gaming` c63 a nivel de BYTE (ver `repos/trending.md`)** |
| **in-toto / attestation** | [`in-toto/attestation`](https://github.com/in-toto/attestation) | 410 | 🔴 **PUNTERO de 559 B** (`b3a6ac899861`), veredicto **SUPRIMIDO** | 🔴 **NOASSERTION** | `main` | El **marco de atestación** canónico. ⚠️ **El repo del ESTÁNDAR no sirve texto completo de licencia:** `L1 = "Copyright 2021 in-toto Developers"`. La corrección v3 de esta KB lo caza |
| **Archivematica** | [`artefactual/archivematica`](https://github.com/artefactual/archivematica) | 536 | 🔶 **AGPL-3.0** (34.519 B, `91b65277959e`) | AGPL-3.0 | 🔴 **`qa/1.x`** | Preservación digital. **Re-medida este pase** y el slug del pase 49 **era correcto** (ver nota de control abajo) |
| **Mayan EDMS** | [`mayan-edms/Mayan-EDMS`](https://github.com/mayan-edms/Mayan-EDMS) | 855 | 🔴 **PUNTERO de 586 B** (`c9acd0d51507`), veredicto **SUPRIMIDO** | 🔴 **NOASSERTION** | 🔴 **`master`** | ECM con plazos por documento (pase 48). **Ahora medido: el badge vacío se explica porque el fichero es un PUNTERO** (`L1 = "Copyright 2011 Roberto Rosario"`), no porque falte licencia |
| **Ceph** | [`ceph/ceph`](https://github.com/ceph/ceph) | **17.358** | 🔶 **MANIFIESTO MULTI-LICENCIA: 29 declaraciones** (9.598 B, `1021e984d0c5`) | 🔴 **NOASSERTION** | `main` | Almacenamiento distribuido. 🥇 **Es el dato que produjo la clase de fallo nueva de este pase** (abajo) |
| **OpenZFS** | [`openzfs/zfs`](https://github.com/openzfs/zfs) | **12.651** | 🔶 **INDETERMINADO** (18.924 B, `1ffb70c33c4f`) — aviso multi-fichero (CDDL) | 🔴 **NOASSERTION** | 🔴 **`master`** | Sustrato de almacenamiento con *snapshots* inmutables. **Veredicto honesto y declarado incompleto**: no usa `License:` y por eso **no dispara** el detector de manifiesto |
| **espejo de derecho de la UE** | [`lexifina/european-union-law`](https://github.com/lexifina/european-union-law) | 0 | 🔶 **INDETERMINADO** (2.320 B, `fad236940f22`) — **licencia de CONTENIDO, no de software** | 🔴 **NOASSERTION** | `main` | 🥇🥇🥇 **El canal que CERRÓ `2049-G2`.** `L1 = "The legal texts are acts of the European Union as published by the Pub…"`: **3.ª instancia de la flota de licencia de CONTENIDO sobre repo de CÓDIGO** (tras `microsoft/autogen` y el W3C Document License de `gaming` c63) |

### 🥇🥇🥇 LA ASIMETRÍA FUNDACIONAL DEL PLANO, EN UNA RESTA — y es la 6.ª consecutiva de la flota

| Capa | Sonda | Repos | Licencia de la cabeza |
| --- | --- | ---: | --- |
| **Sustrato que SOSTIENE el log** (almacenamiento, atestación, política) | `custodian` · `in-toto attestation` · `sigstore transparency log` | **1.618 · 152 · 31** | ✅ **Apache-2.0 / BSD-3 / MIT, permisivas** |
| **El mecanismo que la NORMA necesita** para que el deber no se extinga | **`s3 object lock compliance mode`** | 🔴 **3** | ⛔ **NINGUNA: 1★, 0★, 0★ y sin fichero de licencia** |
| **El registro que los `arts. 49` y `71` EXIGEN** | `high-risk ai system registry` | 🔴 **0** | ⛔ **no existe** |

⇒ **`P7` ACERTADA (7.ª industria consecutiva de la flota):** el sustrato es permisivo y **la capa que
la norma obliga a tener no existe o no está licenciada.** 🔑 **Y aquí la forma es nueva y peor:** no
es que la capa obligada esté *peor* licenciada, es que **el modo `COMPLIANCE` del Object Lock —el
único mecanismo que impide que el deber se extinga— tiene TRES repos en todo GitHub y ninguno
usable.**

### ✅ Nota de control — una acusación falsa que el control POSITIVO detuvo

Mi propia sonda devolvió **422** sobre `archivematica/archivematica` e iba a publicarse como
corrección al pase 49. **Era mi sonda la equivocada:** el slug real es `artefactual/archivematica`
y **el pase 49 ya lo había escrito correctamente** (`repos/foundations.md:131`), rama `qa/1.x`
incluida. ⇒ **Segunda vez en la flota (tras `gaming` c63) que el control impide una acusación falsa
contra el pase anterior.** 🔑 **Un 422 prueba que el SLUG no existe — nunca que el repo no exista.**


## 🏗️ Bases añadidas en el pase 49 (2026-12-24) — **el sustrato de QUIÉN RESPONDE**: identidad → autoridad delegada → contrato de encargo → corpus → preservación; y **el único artefacto abierto que nombra al encargado del tratamiento es un juego de plantillas de contrato, no un esquema**

Doble canal: `gh api search/repositories -f q='repo:<slug>'` (★, badge SPDX, `default_branch`,
`pushed_at`) + **lectura byte a byte del `LICENSE` sobre `raw`** con sonda de 8 nombres y la
**escalera anclada v2** de `gaming` c62. **Todo byte incluye el `\n` final.**
🔴 **CUATRO de estas bases NO están en `main`.**

| Base | Repo | ★ | Licencia (BYTES) | Badge | Rama | Región | Qué aporta al plano |
| --- | --- | ---: | --- | --- | --- | --- | --- |
| **Attestix** | [`VibeTensor/attestix`](https://github.com/VibeTensor/attestix) | **608** | ✅ **Apache-2.0** (10.766 B `8640a127d492`) | Apache-2.0 | `main` | Global | 🥇 **El sustrato de la DELEGACIÓN: identidad de agente, credenciales firmadas, autoridad delegada portable. Si el plazo se delega, esto es donde se firma la delegación** |
| **Agent Governance Toolkit** | [`microsoft/agent-governance-toolkit`](https://github.com/microsoft/agent-governance-toolkit) | **6.853** | ✅ **MIT** (1.074 B `7df20dcdf919`) | MIT | `main` | North America | Aplicación de política e identidad zero-trust: **el punto donde un plazo por componente sería EXIGIBLE en runtime** |
| **data-processing-agreements** | [`tollwerk/data-processing-agreements`](https://github.com/tollwerk/data-processing-agreements) | **142** | ✅ **Unlicense** (1.210 B `88d9b4eb6057`) | Unlicense | 🔴 `master` | EMEA | 🥇 **El ÚNICO artefacto abierto del censo que nombra al ENCARGADO DEL TRATAMIENTO como figura** — y lo hace en prosa contractual, no en un campo |
| **OpenContracts** | [`Open-Source-Legal/OpenContracts`](https://github.com/Open-Source-Legal/OpenContracts) | **1.589** | ✅ **MIT** (1.073 B `81f0c3a20d9e`) | MIT | `main` | North America | Backend documental: ingesta y anotación del expediente que hay que conservar |
| **CycloneDX specification** | [`CycloneDX/specification`](https://github.com/CycloneDX/specification) | **596** | ✅ **Apache-2.0** (11.341 B `6c29f22a4a73`) | Apache-2.0 | 🔴 `master` | Global | El esquema. **Sin campo de retención y, medido hoy, SIN DEMANDA ABIERTA de él** |
| **CourtListener** | [`freelawproject/courtlistener`](https://github.com/freelawproject/courtlistener) | **1.098** | 🔴 **AGPL-3.0** (35.140 B `8dffdd1473e6`) | 🔴 `NOASSERTION` | `main` | North America | Corpus jurisprudencial. **Reproduce EXACTO el badge vacío con copyleft en los bytes de los pases 47 y 48** |
| **Archivematica** | [`artefactual/archivematica`](https://github.com/artefactual/archivematica) | **536** | 🔴 **AGPL-3.0** (34.519 B `91b65277959e`) | AGPL-3.0 | 🔴 `qa/1.x` | North America | Preservación digital con plazos. **Segunda forma de bytes de AGPL, reproducida exacta del pase 48** |
| **Mayan-EDMS** | [`mayan-edms/Mayan-EDMS`](https://github.com/mayan-edms/Mayan-EDMS) | **854** | 🟡 **INDETERMINADA — `LICENSE` son 586 B y es un RESGUARDO** (`c9acd0d51507`) | 🔴 `NOASSERTION` | 🔴 `master` | Global | ECM con retención **por tipo de documento**. 🔴 **Corrección: los pases 47-48 lo publicaron como «desacuerdo de canal»; no hay segundo canal que leer** |

**9 filas, todas verificadas en dos canales. Ninguna fila de ejemplo ni de relleno.**

### 🔴 Hueco declarado del pase 49 — LAS BASES QUE NO EXISTEN

Lo buscado y **no encontrado**, con la sonda y el recuento, para que el silencio no se lea como
cobertura:
- **Ningún esquema abierto con campo de CUSTODIO ni de SUJETO OBLIGADO.** `ai model registry
  inventory governance` → **0**. Es la nominación 1 del pase 50.
- **Ningún motor de políticas de retención documental de propósito general.** `records retention
  policy engine` → **0** (confirma el ⛔ del pase 48).
- **Ningún artefacto que resuelva el sujeto obligado POR JURISDICCIÓN.** Es exactamente lo que el
  hallazgo de este pase hace falta, y **no existe en abierto**: lo más cercano son las plantillas de
  `tollwerk`, que nombran la figura europea y sólo la europea.


## 🏗️ Bases añadidas en el pase 48 (2026-12-24) — **el sustrato de DÓNDE SE ESCRIBE EL PLAZO**: esquema → generador → validador → plataforma documental; y **el único sitio del planeta donde el plazo es POR COMPONENTE es un ECM, no un esquema de IA**

Doble canal: `gh api search/repositories -f q='repo:<slug>'` (★, badge SPDX, `default_branch`,
`pushed_at`, `archived`) + **lectura byte a byte del `LICENSE` sobre `raw/HEAD/`** con sonda de 8
nombres. **Todo byte incluye el `\n` final.** 🔴 **CINCO de estas bases NO están en `main`.**

| Base | Repo | ★ | Licencia (BYTES) | Badge | Rama | Región | Capa del plano |
| --- | --- | ---: | --- | --- | --- | --- | --- |
| **CycloneDX specification** | [`CycloneDX/specification`](https://github.com/CycloneDX/specification) | **596** | ✅ **Apache-2.0** (11.341 B `6c29f22a4a73`) | Apache-2.0 | 🔴 `master` | Global | **El esquema.** ECMA-424. 1.6 y 1.7 leídos: **`retention` = 0 en ambos** |
| **SPDX 3 model** | [`spdx/spdx-3-model`](https://github.com/spdx/spdx-3-model) | **112** | Community-Spec-1.0 (cabecera del `.md`) | 🔴 **`NOASSERTION`** | 🔴 **`develop`** | Global | **El esquema rival.** `DatasetPackage` 14 props, `AIPackage` 17 props, **cero plazos** |
| **Croissant** | [`mlcommons/croissant`](https://github.com/mlcommons/croissant) | **935** | ✅ **Apache-2.0** (10.174 B `0d542e0c8804`, `LICENSE.md`) | Apache-2.0 | `main` | Global | Metadatos de dataset de MLCommons. **6 menciones de licencia, 0 de retención** |
| **OpenLineage** | [`OpenLineage/OpenLineage`](https://github.com/OpenLineage/OpenLineage) | **2.837** | ✅ **Apache-2.0** (11.357 B `c71d239df917`) | Apache-2.0 | `main` | Global | Linaje por EVENTOS. **El único que toca la extinción —`DROP`/`TRUNCATE`— y la conjuga en pasado** |
| **syft** | [`anchore/syft`](https://github.com/anchore/syft) | **10.117** | ✅ **Apache-2.0** (11.357 B `c71d239df917`) | Apache-2.0 | `main` | North America | **El generador de cabecera del plano.** Emite CycloneDX y SPDX; hereda de ambos la ausencia del campo |
| **spdx tools-python** | [`spdx/tools-python`](https://github.com/spdx/tools-python) | **263** | ✅ **Apache-2.0** (11.356 B `c5accbbd8546`) | Apache-2.0 | `main` | Global | Lectura/escritura SPDX 2.x y 3.0 |
| **Mayan EDMS** | [`mayan-edms/Mayan-EDMS`](https://github.com/mayan-edms/Mayan-EDMS) | **854** | ⚠️ **Apache-2.0 POR CLÁUSULA DE CONCESIÓN** (586 B `c9acd0d51507` — **boilerplate, NO el texto completo**) | 🔴 **`NOASSERTION`** | 🔴 `master` | Global | 🥇 **La ÚNICA pieza del censo con retención POR COMPONENTE: políticas de retención ligadas al TIPO DE DOCUMENTO** |
| **Archivematica** | [`artefactual/archivematica`](https://github.com/artefactual/archivematica) | **536** | 🔴 **AGPL-3.0** (34.519 B `91b65277959e`) | AGPL-3.0 | 🔴 **`qa/1.x`** | North America | Preservación digital con calendarios de disposición. **Copyleft fuerte: Globant no construye encima sin decisión** |
| **CourtListener** | [`freelawproject/courtlistener`](https://github.com/freelawproject/courtlistener) | **1.098** | 🔴 **AGPL-3.0** (35.140 B `8dffdd1473e6`) | 🔴 **`NOASSERTION`** | `main` | North America | Corpus jurisprudencial. **Reproduce el hallazgo del pase 47: mismo badge vacío, copyleft en los bytes** |

### 🥇🥇🥇 LA ASIMETRÍA FUNDACIONAL DEL PLANO, EN UNA RESTA — **y es la 5.ª consecutiva de la flota, con una CORRECCIÓN**

La capa que **describe** el artefacto pesa **14.748 ★** (syft 10.117 + OpenLineage 2.837 + croissant
935 + specification 596 + tools-python 263) y está **permisivamente licenciada: 5 de 5
Apache-2.0**. La capa que **PARTE el artefacto y le pone plazo** pesa **1.390 ★** (Mayan 854 +
Archivematica 536) y es **la peor licenciada: una AGPL-3.0 y una concesión de 586 B con badge
vacío**. **Ratio 10,6 : 1.**

🔴 **PERO HAY QUE DECIRLO ENTERO, Y CORRIGE MI PROPIA PREDICCIÓN `P6`:** no es que la capa obligada
esté *peor licenciada* — es que **la capa obligada NO ES SOFTWARE DE IA EN ABSOLUTO.** Las dos únicas
piezas que saben de plazos son **gestores documentales de los años 2010**, ajenos al plano de la IA.
⇒ **Afirmar «peor licenciada» sobre un tier que está VACÍO sería inventar el dato.** `P6` queda
**PARTIDA**, y la forma correcta del enunciado de flota es: **la capa que la norma obliga a tener no
está mal licenciada; está en otra industria.**

### 🔴 Hueco declarado del pase 48 — LAS BASES QUE NO EXISTEN

**No existe ninguna base abierta que una las dos mitades**: ningún repo toma un SBOM/AI-BOM y le
aplica un calendario de retención por componente. Se sondeó `per-component retention` (**0**),
`retention period schema` (**0**) y `data retention policy as code` (**5**, ninguno del plano).
**Cero no es silencio: es el hueco, y es el que la receta `P202` cose a mano.**

### ⚰️ Y un cadáver con 424 ★, para que nadie lo copie

[`opensbom-generator/spdx-sbom-generator`](https://github.com/opensbom-generator/spdx-sbom-generator):
**424 ★, `archived: true`, licencia `null`, último push 2025-01-13.** Aparece alto en cualquier
búsqueda de «SPDX generator». **No es fila.**


## 🏗️ Bases añadidas en el pase 47 (2026-12-23) — **el sustrato de CUÁNDO DEJA DE SER OBLIGADO**: corpus → preservación → expediente → inventario de retención; y **`NOASSERTION` resulta NO LLEVAR NINGUNA DIRECCIÓN**

**Verificación por doble canal**, como manda este fichero: **badge de `search/repositories`**
(existencia, SPDX, estrellas, `archived`, `pushed_at`, rama) **+ lectura byte a byte del LICENSE**
sobre `/HEAD/`, con la ruta **enumerada por `ls-tree`** antes de pedirla. 🔴 **`gh api repos/{slug}`
sigue muerto para todo repo de terceros (403): el único canal de API es `search/repositories`**
(`P9` acertada, 2.º pase consecutivo).

🥇🥇🥇 **EL HALLAZGO DE LICENCIA DEL PASE, Y CORRIGE CÓMO ESTA FLOTA LEE `NOASSERTION`.** Dos repos
de esta misma tabla llevan **el mismo badge `NOASSERTION`** y sus bytes resuelven **a los dos
extremos opuestos del espectro**:

| Repo | Badge | Bytes | Qué resulta ser | Por qué falla el badge |
| --- | --- | --- | --- | --- |
| `freelawproject/courtlistener` | `NOASSERTION` | 35.140 B | 🔶 **AGPL-3.0** (lo más copyleft) | **597 B de preámbulo propio** antes del texto |
| `mayan-edms/mayan-edms` | `NOASSERTION` | **585 B** | ✅ **Apache-2.0** (lo más permisivo) | el fichero es el **AVISO DE APLICACIÓN** de Apache, no el texto de la licencia |

⇒ 📌 **`leg-3047-R2`: `NOASSERTION` no sesga en ninguna dirección. No es «probablemente restrictivo»
ni «probablemente permisivo»: es LITERALMENTE no-información, y decidir sin leer los bytes es
apostar a cara o cruz sobre el modelo de negocio.** **Undécimo estado de licencia de la flota**, y el
de `mayan` es nuevo: **licencia decidible, permisiva, y aun así invisible al clasificador porque el
proyecto pegó la PLANTILLA DE APLICACIÓN en vez del texto.**

🔴 **Y una CORRECCIÓN A UN DATO QUE ESTA KB PUBLICÓ: el invariante de bytes del copyleft está
CONTAMINADO.** La KB registra «**AGPL-3.0 = 35.140 B**». Medido hoy con `wc -c` sobre tubería de
`curl`: `artefactual/archivematica` es **AGPL-3.0 a 34.519 B** y `courtlistener` **a 35.140 B** —
**621 B de diferencia**, y se localizó la causa en código: el header `GNU AFFERO GENERAL PUBLIC
LICENSE` empieza en el **byte 597** de `courtlistener`, luego los 35.140 B eran **la AGPL más el
aviso de copyright del Free Law Project**. Descontado el preámbulo, los dos cuerpos **siguen
difiriendo en 44 B**. ⇒ **El peso MARCA y NUNCA DECIDE, también en copyleft. Hay que leer la línea.**

| Base | Repo | ★ | Licencia **por BYTES** | Rama | Región | Papel en el plano |
| --- | --- | --- | --- | --- | --- | --- |
| **CourtListener** | [`freelawproject/courtlistener`](https://github.com/freelawproject/courtlistener) | **1.098** | 🔶 **AGPL-3.0** (35.140 B, `8774cb71082f`, `LICENSE.txt`; **597 B de preámbulo propio**) | ✅ `main` | North America | Corpus jurisprudencial vivo (push 2026-12-23). El sustrato sobre el que se mide **cuándo deja de ser verdad** un dictamen |
| **Archivematica** | [`artefactual/archivematica`](https://github.com/artefactual/archivematica) | **536** | 🔶 **AGPL-3.0** (34.519 B, `91b65277959e`) | 🔴 **`qa/1.x`** | Global | 🥇 **La pieza de preservación digital del plano**: ingesta, normalización y **retención con calendario** de expedientes. Copyleft fuerte ⇒ decide el modelo de entrega |
| **Mayan EDMS** | [`mayan-edms/mayan-edms`](https://github.com/mayan-edms/mayan-edms) | **854** | ✅ **Apache-2.0** (585 B, `cc6668f5ea5a`, **aviso de aplicación**) | ⚠️ **`master`** | Global | 🥇 **El mejor hallazgo de licencia del pase**: gestor documental con flujos de retención, y es **PERMISIVO** pese al badge. Base construible por Globant |
| **docassemble** | [`jhpyle/docassemble`](https://github.com/jhpyle/docassemble) | **1.027** | ✅ **MIT** (1.084 B, `04673006bbd2`, `LICENSE.txt`) | ⚠️ **`master`** | Global | Motor de entrevista y generación documental; el punto donde se **declara la caducidad** de lo que se genera |
| **zdr** | [`abubakarsiddik31/zdr`](https://github.com/abubakarsiddik31/zdr) | **36** | ✅ **Apache-2.0** (11.349 B, `7851225431c6`) | ✅ `main` | Global | Inventario de **retención cero por proveedor de LLM**: dice si el reloj de conservación llega siquiera a arrancar en la capa de modelo |
| **sbom-tools** | [`sbom-tool/sbom-tools`](https://github.com/sbom-tool/sbom-tools) | **279** | ✅ **MIT** (1.067 B) | ✅ `main` | Global | Diff y validación semántica de SBOM/AI-BOM. Candidato a soportar el **campo de retención por componente** que el pase 48 va a buscar |

🔴 **La rama por defecto vuelve a ser la norma y no la anécdota: 4 de las 9 piezas verificadas hoy no
están en `main`** (`archivematica` **`qa/1.x`**, `mayan-edms` y `docassemble` **`master`**,
`filament-quebec-incidents` **`3.x`**). **`P7` acertada.** ⇒ **Un censo de licencias de este tramo
hecho sobre `/main/` no devuelve datos malos: NO DEVUELVE NINGUNO.** Por eso aquí se pide `/HEAD/`.


## 🏗️ Bases añadidas en el pase 46 (2026-12-23) — **el sustrato de quién ES el obligado**: triaje de régimen → plataforma de gobernanza → corpus jurisprudencial → gestión de expediente; y la pieza de cabecera del plano NO ES SOFTWARE LIBRE

**Virgen medido ANTES de abrir el plano**, sobre **39.992 líneas** y con lindes de palabra: las 6
sondas del vocabulario dieron **6 vírgenes de 6** — 🔴 **y el censo se equivocó**, porque la
sustancia estaba en 5 de los 8 ficheros y la sonda miraba una **flexión** en vez del lema
(`leg-3046-R1`, detalle en `agents/trending.md`).

**Verificación por doble canal**, como manda este fichero: **badge de `search/repositories`**
(existencia, SPDX, estrellas, `archived`, `pushed_at`, rama) **+ lectura byte a byte del LICENSE**
sobre `/HEAD/`. 🔴 **`gh api repos/{slug}` sigue muerto para todo repo de terceros** («access not
enabled», HTTP 403): el único canal de API disponible es `search/repositories`.

| Base | Repo | ★ | Licencia **por BYTES** | Rama | Región | Papel en el plano |
| --- | --- | --- | --- | --- | --- | --- |
| **CourtListener** | [`freelawproject/courtlistener`](https://github.com/freelawproject/courtlistener) | **1.098** | 🔶 **AGPL-3.0** — leída DENTRO de `LICENSE.txt` (35.140 B, cabecera propia «Copyright 2010, Free Law Project»); **el badge dice `NOASSERTION`** | `main` | **NA** | Corpus y motor jurisprudencial de EE. UU.; el sustrato de hecho para cualquier prueba sobre `Garcia` y la doctrina de pieza componente |
| **OpenContracts** | [`Open-Source-Legal/OpenContracts`](https://github.com/Open-Source-Legal/OpenContracts) | **1.588** | ✅ **MIT** (1.073 B) | `main` | Global | Analítica de contratos: donde vive el reparto del 25(1) si alguna vez se escribe |
| **CAIL** | [`thunlp/CAIL`](https://github.com/thunlp/CAIL) | **518** | ✅ **MIT** (1.065 B) | ⚠️ **`master`** | **APAC** (China) | Benchmark jurídico chino. 🔴 **Último push 2019-05-13: VIVO pero CONGELADO.** No archivado, y por eso ningún canal lo marca |
| **VerifyWise** | [`verifywise-ai/verifywise`](https://github.com/verifywise-ai/verifywise) | **386** | 🔴 **NO ES LIBRE — «VerifyWise Community & Evaluation License (VCEL) v1.2, diciembre de 2026»**, 32.854 B, **sin frase de concesión estándar**; badge `NOASSERTION` (honesto) | ⚠️ **`develop`** | Global | **La plataforma de gobernanza que cubre exactamente el artefacto del art. 25** (Reglamento de IA, ISO 42001, NIST AI RMF, 20+ marcos) — **y no se puede construir sobre ella** |
| **awesome-cra-compliance** | [`cra-compliance-lab/awesome-cra-compliance`](https://github.com/cra-compliance-lab/awesome-cra-compliance) | **61** | 🔶 **CC0-1.0** (2.291 B) — **RENUNCIA de copyright, no licencia de software** | `main` | **EMEA** | Índice de cumplimiento del CRA; el artefacto que ACREDITA, otra vez sin licencia de software |
| **lawful-good** | [`decaid-studio/lawful-good`](https://github.com/decaid-studio/lawful-good) | **8** | ✅ **MIT** (1.074 B) | `main` | **EMEA** | **Triaje legible por máquina del Reglamento de IA** y catálogo de evaluaciones — la pieza que decide *si el art. 25 te alcanza* |
| **eu-ai-act-compliance-toolkit** | [`Ankit-Uniyal/eu-ai-act-compliance-toolkit`](https://github.com/Ankit-Uniyal/eu-ai-act-compliance-toolkit) | **7** | 🔴 **SIN FICHERO DE LICENCIA** (probadas 7 rutas) | `main` | **EMEA** | Kit de cumplimiento; **inutilizable por Globant mientras no haya concesión** |

**7 bases reales, 7 licencias establecidas por bytes, 7 URLs vivas.** Ninguna fila de relleno.

### 🥇🥇🥇 La asimetría del plano, en una resta — **y es el TERCER pase consecutivo de la flota con el mismo gradiente**

| Capa | Repos | ★ sumadas | Licencia dominante | ¿Construible por Globant? |
| --- | --- | --- | --- | --- |
| **Agentes y corpus** del dominio legal | **8** | ≈ **12.894** | ✅ **Permisiva** — MIT ×6, Apache-2.0 ×1, doble ×1 | ✅ **8 de 8** |
| **La capa que el art. 25 OBLIGA a tener** (gobernanza, triaje, acreditación) | **4** | ≈ **462** | 🔴 **VCEL propia · CC0 · MIT · SIN LICENCIA** | 🔶 **2 de 4** |

🥇 **El gradiente de la flota, confirmado por tercera vez y EMPEORANDO:** `enterprise` c65 encontró
la capa de cumplimiento como **documentos CC-BY**; `gaming` c59 la encontró bajo **Elastic License y
Llama Community License**; aquí es una **licencia corporativa inventada ESTE MES** (VCEL v1.2,
diciembre de 2026). **Cuanto más cerca de la obligación regulatoria, peor la licencia — y la
tendencia temporal va de «documentación» a «licencia propia de empresa».**

🔴 **Y el contraste de masa es de 28 : 1.** El tier que *hace trabajo jurídico* suma ≈12.894 ★ y es
permisivo 8 de 8; el tier que *acredita el cumplimiento* suma ≈462 ★ y es permisivo 2 de 4.
**Globant puede construir el producto y no puede construir su prueba de cumplimiento.**

## 🏗️ Bases añadidas en el pase 45 (2026-12-22) — **el sustrato de quién EJECUTA**: esquema del artefacto → motor de política → evidencia → corpus de contratos; y el único esquema abierto de la cadena representa la cadena como un HIPERVÍNCULO

**Virgen medido ANTES de abrir el plano**, sobre **37.921 líneas** y **con lindes de palabra desde
el primer minuto**: las **13 sondas dieron 13 vírgenes**, y todo hit era el texto de la nominación
del pase 44. 🔵 **Por primera vez en cuatro pases el censo de virginidad NO tuvo que corregirse**:
las lindes de palabra se pusieron antes de la primera cuenta, no después, y la inflación ×10 que
`fianza`/`confianza` produjo en el pase 44 **no se repitió**. ⇒ **La lección `2059g-R2` y la del
pase 44 ya están incorporadas al procedimiento, no sólo escritas.**

| Base | Repo | ★ | Licencia (byte-leída) | Rama | Push | Por qué es fundacional aquí |
| --- | --- | --- | --- | --- | --- | --- |
| **OSCAL** | [`usnistgov/OSCAL`](https://github.com/usnistgov/OSCAL) | **995** | 🥇 **DOMINIO PÚBLICO (obra del Gobierno de EE. UU.)** — `LICENSE.md` **5.254 B**, `sha256₁₂ b74172f50bcd` | `main` | **2026-12-22** | 🥇🥇🥇 **El único lenguaje legible por máquina del plano.** Ocho modelos (SSP, *Component Definition*, *Assessment Plan/Results*, POA&M…) en XML/JSON/YAML. 🔴 **Insignia de GitHub: `NOASSERTION`. Bytes: dominio público.** Discrepancia insignia↔bytes **reproducida en `legal`** tras el c59 de `gaming` |
| **OSCAL Content** | [`usnistgov/oscal-content`](https://github.com/usnistgov/oscal-content) | 488 | ✅ **CC0** (`LICENSE.md` **2.105 B**, `sha256₁₂ 67a5a3516e46`) | — | **2026-12-22** | 📌 **El CÓDIGO de OSCAL es dominio público y su CONTENIDO es CC0: el artefacto es un DOCUMENTO incluso cuando el emisor es un instituto de normalización.** Confirma `P5` desde el lado del obligante |
| **compliance-trestle** | [`oscal-compass/compliance-trestle`](https://github.com/oscal-compass/compliance-trestle) | 300 | ✅ **Apache-2.0** (11.357 B, `sha256₁₂ 89c7f0b9295d`) | — | **2026-12-22** | 🥇🥇 La única vía permisiva para **generar y validar OSCAL como código**. Sin ella, OSCAL es un esquema sin herramienta |
| **Open Policy Agent** | [`open-policy-agent/opa`](https://github.com/open-policy-agent/opa) | **12.616** | ✅ **Apache-2.0** (11.356 B, `sha256₁₂ c5accbbd8546`) | — | activo | 🥇 Donde el **art. 28(2)** deja de ser prosa: «no hay subencargado sin autorización previa» es una regla Rego, evaluable en CI |
| **GDPR Tracker / ComplianceRank** | [`privacyradius/gdpr-tracker`](https://github.com/privacyradius/gdpr-tracker) | 181 | ✅ **MIT** (1.070 B, `sha256₁₂ ebe3f0566344`) | `master` | 🔴 **2021-07-16** | 🥇🥇🥇 **EL HALLAZGO DEL PASE, Y ES UNA REFUTACIÓN.** Directorio colaborativo de **las prácticas de los subcontratistas**, **con JSON Schema propio** (`schema.json`, **6.220 B**, `sha256₁₂ 449a837828cb`, **28 propiedades**). **Existe, es permisivo y es legible por máquina** ⇒ **`P10` REFUTADA.** 🔴 **Y aun así no modela la cadena: la propiedad se llama `subprocessorsUrl` y es UNA URL.** Y lleva **5 años y 5 meses sin empuje** |
| **Data Processing Agreements** | [`tollwerk/data-processing-agreements`](https://github.com/tollwerk/data-processing-agreements) | 142 | ✅ **Unlicense — dominio público** (1.209 B, `sha256₁₂ 79d0fc447160`) | `master` | 2024-07-19 | 🥇 **El corpus del artefacto**: lista curada de **DPA reales de encargados reales**, con estado y enlaces oficiales. **Es TEXTO, y su licencia es una renuncia al copyright, no una licencia de software** ⇒ confirma `P5` |
| **awesome-oscal** | [`oscal-club/awesome-oscal`](https://github.com/oscal-club/awesome-oscal) | 235 | ✅ **CC0** (7.047 B, `sha256₁₂ 6d489af62926`) | — | 2026-12-08 | El mapa del ecosistema OSCAL. **Tercera pieza CC0 del plano** ⇒ la capa documental es consistentemente dominio público |
| **Prowler** | [`prowler-cloud/prowler`](https://github.com/prowler-cloud/prowler) | **15.498** | ✅ **Apache-2.0** (11.347 B, `sha256₁₂ fbf585c03fc8`) | — | activo | La fábrica de evidencia técnica que se entrega cuando el cliente ejerce el **derecho de auditoría** |

### 🥇🥇🥇 LA ASIMETRÍA FUNDACIONAL DEL PLANO, EN UNA RESTA

| Capa | Piezas | Licencia dominante | Estado |
| --- | --- | --- | --- |
| **ESQUEMA y CORPUS** (lo que acredita el deber hacia arriba) | 4 | 🟢 **Dominio público ×2 (US-GOV, Unlicense) + CC0 ×2** — es decir, **renuncia de copyright, no licencia de software** | 1 de 4 **congelado 5 años** |
| **MOTOR y EVIDENCIA** (lo que lo ejecuta y lo demuestra) | 4 | ✅ **Apache-2.0 ×4** | 4 de 4 **vivos** |

📌 **Es el complemento EXACTO del pase 44 y del c65 de `enterprise`, y ya son tres pases
consecutivos de la flota con el mismo gradiente: cuanto más cerca está una pieza de la OBLIGACIÓN,
menos es software y más es documento.** Aquí ni siquiera lleva licencia *copyleft*: lleva
**renuncia**. **Lo vendible se invierte limpiamente:** Globant **no** puede ofrecer «le damos el
esquema de su cadena de subencargados» —no existe, y lo que más se le parece es una URL dentro de
un repo congelado— **pero SÍ** puede ofrecer «le ejecutamos y le evidenciamos el *flow-down*» con
**cuatro motores Apache-2.0 vivos y empujados esta semana**.

### 🧾 Recenso de las bases del pase 44 — **22 días no, UN día**

El pase 44 cerró hace **tres horas**. No se re-censan sus filas: **la ventana de recenso que ese
mismo pase midió es de MESES** (0 cambios de estado en 22 días en el plano del deber de lectura), de
modo que volver a medirlas hoy **gastaría llamadas sin poder cambiar un solo valor**.
🟢 **Declarado como decisión, no como olvido.**

## 🏗️ Bases añadidas en el pase 44 (2026-12-22) — **el sustrato de quién PAGA**: modelo de pérdida → motor de reglas → gestión de la póliza → corpus; y la primera doble concesión que no está en ningún fichero

**Virgen medido ANTES de abrir el plano**, sobre **37.182 líneas** y **con lindes de palabra desde
el principio**: `insurtech` **0**, `professional liability` **0**, `malpractice` **0**,
`errors and omissions` **0**, `surety` **0**, `claims handling` **0**, `reinsurance` **0**,
`performance bond` **0**.
🔵 **Lo no virgen se declara, y las tres causas son instructivas:**
- 🔴 **`fianza` daba 30 y son 3: 27 son `confianza`.** El censo por subcadena **infla 10×**. Es la
  misma firma que `emoney` dentro de `opensanctions/followthemoney` en `gaming` c58.
- 🔴 **`insurance` daba 6 y NINGUNA es de este plano:** 4 son `title insurance` (**plano del
  TÍTULO**, ya medido), 1 es una nota de este fichero y **1 es el texto de la nominación misma**.
- 🥇 **`escrow`, `póliza` y `caución` tienen como ÚNICO hit el texto de la nominación del pase 43.**
  ⇒ **El sobre que NOMINA un plano contamina el censo de virginidad de ese plano.** **Lección de
  flota: el censo debe excluir las líneas de nominación, o todo plano nominado nace «no virgen».**

### 🥇🥇 El tier fundacional existe, es PERMISIVO y está vivo — y es de modelado de pérdida

**Diez filas, licencia leída byte a byte por `raw.githubusercontent` sobre `/HEAD/`, ninguna
inferida del badge.**

| Repo | ★ | Licencia por API | Licencia POR BYTES | Fichero · tamaño | Rama | Push |
| --- | --- | --- | --- | --- | --- | --- |
| [`OasisLMF/OasisLMF`](https://github.com/OasisLMF/OasisLMF) | **176** | BSD-3-Clause | ✅ **BSD 3-Clause** | `LICENSE` · 1.530 B · `9ea3d52faa10` | `main` | **2026-12-21** |
| [`OasisLMF/OasisPlatform`](https://github.com/OasisLMF/OasisPlatform) | 47 | BSD-3-Clause | ✅ **BSD 3-Clause** | `LICENSE` · 1.534 B | `main` | 2026-12-14 |
| [`OasisLMF/OasisUI`](https://github.com/OasisLMF/OasisUI) | 18 | BSD-3-Clause | ✅ **BSD 3-Clause** | `LICENSE` · 1.530 B · **mismo hash `9ea3d52faa10`** | `main` | 2026-12-14 |
| [`OasisLMF/ktools`](https://github.com/OasisLMF/ktools) | 29 | BSD-3-Clause | ✅ **BSD-3 por el CUERPO** | `LICENSE` · 1.494 B · 🔧 **sin línea de título** | 🔴 `develop` | 2026-09-28 |
| [`OasisLMF/OasisPiWind`](https://github.com/OasisLMF/OasisPiWind) | 34 | BSD-2-Clause | ✅ **BSD 2-Clause** | `LICENSE` · 1.335 B | `main` | 2026-11-26 |
| [`OasisLMF/ODS_OpenExposureData`](https://github.com/OasisLMF/ODS_OpenExposureData) | 86 | 🔴 **NONE** | 🥇 **DOBLE: CC0-1.0 + BSD-3** | 🔴 **ningún fichero · 9 rutas 404** | `main` | 2026-12-10 |
| [`openl-tablets/openl-tablets`](https://github.com/openl-tablets/openl-tablets) | **214** | LGPL-3.0 | ⚠️ **LGPL-3.0** | `LICENSE.md` · 7.626 B | `main` | **2026-12-22** |
| [`openimis/openimis-be_py`](https://github.com/openimis/openimis-be_py) | 13 | 🔴 `NOASSERTION` | ⚠️ **AGPL v3** | `LICENSE.md` · 1.852 B · `aaff36f690e0` | 🔴 `develop` | 2026-12-18 |
| [`openimis/openimis-fe_js`](https://github.com/openimis/openimis-fe_js) | 7 | 🔴 `NOASSERTION` | ⚠️ **AGPL v3** | `LICENSE.md` · 1.852 B · **mismo hash** | 🔴 `develop` | 2026-12-14 |
| [`freelawproject/courtlistener`](https://github.com/freelawproject/courtlistener) | **1.097** | 🔴 `NOASSERTION` | ⚠️ **AGPL** | `LICENSE.txt` · 35.140 B | `main` | **2026-12-22** |

### 🥇🥇🥇 LA PRIMERA DOBLE CONCESIÓN QUE NO ESTÁ EN NINGÚN FICHERO

`OasisLMF/ODS_OpenExposureData` (**86 ★**) es el estándar abierto de datos de exposición del plano.
**La API dice `NONE`. Las nueve rutas de licencia dan `404` con 14 B.** Y el `README.md`, en su
§*License*, dice literalmente:

> *«The content of ODS including the documentation and the schema within both Open Exposure Data
> (OED) and Open Results Data (ORD) are licensed under the **CC0 1.0 Universal** license. Any code,
> MS SQL scripts or the development of tools are licensed under **BSD 3-clause** license.»*

🥇🥇🥇 **⇒ Dos concesiones, cero ficheros.** La nominación nº 5 del pase 65 de `enterprise` pedía
añadir al censo la celda «¿doble concesión?» pensando en `LICENSE` + `LICENSE-CODE`
(`microsoft/autogen`). **Aquí la doble concesión existe y es INVISIBLE para cualquier sonda de
fichero, porque vive en PROSA.** ⇒ **Tercer valor del eje API↔bytes, y el peor de los tres: no es
«fichero correcto, concesión equivocada» ni «la API sirve el objeto equivocado», es
**«no hay objeto que servir y la concesión existe igual»**. 📌 **Regla de flota: cuando las nueve
rutas den 404, LEER EL README ANTES DE ESCRIBIR «sin licencia» — en este plano habría borrado un
CC0 y un BSD-3 de un repo de 86 ★.**

### 🥇🥇 Y la inversión que rompe ocho pases de supuesto de flota

**`P8` acierta por octava vez consecutiva: 4 infra-reportes, 0 sobre-reportes.** La API dio
`NOASSERTION` y los bytes dieron concesión real en `openimis-be_py`, `openimis-fe_js`,
`courtlistener` y `chatopera/insuranceqa-corpus-zh`.
🔴 **PERO la CONSECUENCIA se invirtió en la cuarta.**
[`chatopera/insuranceqa-corpus-zh`](https://github.com/chatopera/insuranceqa-corpus-zh)
(**1.072 ★**, el corpus de preguntas y respuestas de seguros en chino, **la pieza APAC del plano**)
trae `NOASSERTION`, y al leer sus **624 B** aparece:

> *«Licensed under the **Chunsong Public License, Version 1.0**»* — Beijing Huaxia Chunsong
> Technology Co., Ltd.

**Una licencia propia de empresa. NO es open source.** ⇒ **En los ocho pases anteriores de la flota
leer los bytes RESCATABA un repo** (`NOASSERTION` → MIT/Apache real). **Aquí leer los bytes lo
CONDENA.** 🥇🥇 **La DIRECCIÓN del error es la misma (infra-reporte) y el SIGNO del resultado es el
opuesto** ⇒ **la unidad sellada en `P8` mide la dirección y no puede expresar el signo, exactamente
el defecto que `E65-L2` de `enterprise` detectó en esa misma unidad.** **Segunda industria que
rompe la misma unidad, y por un eje distinto.**

### 🔴 Hueco declarado del pase 44 — LA FILA QUE NO EXISTE

**No hay ni una pieza abierta que gestione la PÓLIZA DEL ABOGADO.** Todo el tier de arriba modela
**la pérdida del asegurador** (Oasis), **las reglas del asegurador** (OpenL) o **el seguro de salud
público** (openIMIS). 📌 **El asegurado —el despacho que debe acreditar £2 M ante la SRA o 300 K
ante el PLF de Oregón— no tiene software abierto de ningún tipo**, y las dos únicas direcciones que
llevan su nombre exacto suman **0 ★ y 0 licencias**. ⇒ **Noveno plano consecutivo en que el hueco
está del lado del OBLIGADO y la oferta del lado del OBLIGANTE.**

## 🏗️ Bases añadidas en el pase 43 (2026-12-19) — **el sustrato del comercio transfronterizo**, y la asimetría de 38 : 1 entre leer una PERSONA y leer una COSA

> **Verificación de este pase:** existencia por `git ls-remote --exit-code --symref` contra **dos
> controles inventados** (los dos `rc=128`); metadatos por `gh api search/repositories`; **licencia
> leída byte a byte** con el fichero **ENUMERADO por `git ls-tree`, no adivinado**, y medida con el
> instrumento que esta KB ya tenía desde el p40 (**heredado por `importlib`, no reescrito**).
> **23 de 23 URLs re-verificadas vivas justo antes del commit.** **Cuatro de los repos de abajo no
> están en `main`.**

### 📚 Los fundacionales del plano — nueve filas verificadas

| Repo | ★ | Licencia (bytes leídos) | Rama | Push | Región | Por qué es base |
|---|---:|---|---|---|---|---|
| [`opensanctions/opensanctions`](https://github.com/opensanctions/opensanctions) | 904 | **MIT** · crudo 1.208 B → `corte 1022 B / 21a2121221d2` | `main` | 2026-12-18 | Global | **La base de la mitad PERSONA del plano.** Base de datos abierta de sanciones internacionales y personas políticamente expuestas. 🔴 **El código es MIT, los DATOS en bloque requieren licencia comercial** — la partición código-permisivo / dato-restringido que el p13 midió, intacta 30 pases después. |
| [`moov-io/watchman`](https://github.com/moov-io/watchman) | 539 | **Apache-2.0** · 11.357 B / `c71d239df917` (clasificada `NO_MIT_SIN_GRANT`, que es **correcto**) | 🔴 `master` | 2026-12-18 | Global | Motor de criba autoalojado: descarga OFAC, UE, Reino Unido y ONU y devuelve un hit con puntuación 0-1. **La pieza que Globant puede desplegar sin pedir permiso a nadie.** |
| [`opensanctions/yente`](https://github.com/opensanctions/yente) | 195 | **MIT** · `corte 1022 B / 21a2121221d2` | `main` | 2026-12-18 | Global | API de búsqueda de entidades y emparejamiento en bloque sobre el corpus anterior. Es la capa de servicio que `opensanctions` no trae. |
| [`fossology/fossology`](https://github.com/fossology/fossology) | 1.068 | **GPL-2.0** 🔴 copyleft | 🔴 `master` | 2026-12-18 | Global | ⚠️ **La única pieza que la web ofrece para «export control» y NO hace lo que su nombre promete:** su agente de control de exportación **busca expresiones en ficheros** (con muchos falsos positivos según su propio wiki), **no clasifica un ECCN**. Útil como inventario de origen, **no** como determinación legal. 🔴 **GPL-2.0 ⇒ fuera del perímetro permisivo de Globant.** |
| [`leogregianin/siscomex-ncm`](https://github.com/leogregianin/siscomex-ncm) | 26 | **MIT** · crudo 1.063 B → `corte 1022 B / 21a2121221d2` | `main` | 🔴 2025-06-07 | **LATAM** | 🥇 **La base más on-plane de la mitad COSA en cualquier región.** Acceso por API a la **NCM** del Mercosur vía Siscomex. 🔴 **Dormante** bajo el umbral del pase. |
| [`samuelfac/portalunico.siscomex.gov.br`](https://github.com/samuelfac/portalunico.siscomex.gov.br) | 14 | **MIT** · `corte 1022 B / 21a2121221d2` | 🔴 `master` | 2026-12-10 | **LATAM** | Clases de la API del **Portal Único de Comercio Exterior** de Brasil. **Vivo**, y la vía real de integración aduanera de la región. |
| [`uncomtrade/comtradeapicall`](https://github.com/uncomtrade/comtradeapicall) | 168 | **MIT** · crudo 1.074 B → `corte 1022 B / 21a2121221d2` | `main` | 2026-11-09 | Global | Librerías oficiales de **UN Comtrade**. Es **estadística de FLUJOS** (qué se movió), no nomenclatura de control — y esa distinción es el hallazgo `3043-R7`. |
| [`ropensci/comtradr`](https://github.com/ropensci/comtradr) | 85 | 🔴 **NONE** en el índice de búsqueda | `main` | 2026-09-19 | Global | Cliente R de UN Comtrade, revisado por rOpenSci. Misma capa de flujos. |
| [`invoicetariff/hs-codes-database`](https://github.com/invoicetariff/hs-codes-database) | 1 | **MIT** · crudo 1.070 B → `corte 1022 B / 21a2121221d2` | `main` | 2026-09-26 | **North America** | **5.689 códigos HTS de EE. UU. a 8 dígitos con los tipos MFN oficiales (USITC)**, en JSON. El único dataset arancelario estadounidense permisivo del censo. |

### 🥇 `3043-R7` — EL MUNDO ABIERTO EMPAQUETA RICAMENTE LOS **FLUJOS** DEL COMERCIO Y A CERO SUS **CLASIFICACIONES**

- **Estadística de flujos** (`comtradeapicall` 168 + `comtradr` 85): **253 ★**.
- **Nomenclaturas y datasets de partidas** (`apparel-hs-codes` 1 + `hs-codes-database` 1 +
  `hsn-sac-codes-india` 0 + `gst-hsn-sac-codes` 0 + `customs-hs-code-concordance` 0): **2 ★**.
- **Ratio 126 : 1** entre *qué se movió* y *qué ES la cosa que se movió*.

📌 **Un flujo es dato YA clasificado: alguien asignó la partida antes de contar la tonelada.** El tier
abierto cubre lo que viene después de la clasificación y deja vacío el acto de clasificar — que es
justo el acto regulado. **Es el mismo cuello que `3043-R2` localiza, visto desde el lado del dato.**

### 🔴 Hueco declarado del pase 43 — LA FILA QUE NO EXISTE

No hay en el mundo abierto **ningún clasificador dedicado del Anexo I del Reglamento (UE) 2021/821**.
El que la web ofrece (`rikiosso/dualuse-classifier`) **no existe**: `rc=128`, `422`, y `git clone` pide
credenciales — idéntico a los controles inventados. Para el régimen EAR de EE. UU. existe exactamente
**uno**, [`gajendrasharma-ai/RAG_Based_ECCN_Classifier`](https://github.com/gajendrasharma-ai/RAG_Based_ECCN_Classifier),
con **5 ★ y sin fichero de licencia**. **Se declara el hueco en vez de rellenarlo con una fila de relleno.**

## 🏗️ Bases añadidas en el pase 36 (2026-12-11) — **el corpus que publica su propia caducidad**, y la corrección de dos licencias que esta KB tenía mal

> **Verificación de este pase:** existencia por `git ls-remote --exit-code --symref` contra **tres
> controles inventados** (los tres `rc=128`); metadatos por `gh api search/repositories`;
> **licencia leída byte a byte en `raw` sobre `/HEAD/`**, con `sha256` y con el invariante de grant
> de la flota aplicado (y corregido: ver `3036-R5`). **Cuatro de los repos de abajo no están en
> `main`.**

### 📚 Los fundacionales del plano — diez filas verificadas

| Repo | ★ | Licencia (bytes leídos) | Rama | Push | Región | Por qué es base |
|---|---:|---|---|---|---|---|
| [`lexifina/global-law`](https://github.com/lexifina/global-law) | 2.504 | **CC0-1.0** del árbol (935 B / `daf7a533aed3`); 🔴 **el derecho va en 1.117 submódulos, cada uno con su LICENSE** | `main` | 2026-12-11 | Global | **1.117 corpus, 212 carpetas de país, `countries_without_corpus: []`.** Único corpus del mundo que publica **umbral, método y fecha** de comprobación por corpus (`data/freshness.tsv`, `data/freshness.json`, esquema `global-law-freshness/1`) |
| [`lexifina/european-union-law`](https://github.com/lexifina/european-union-law) | — | por submódulo | `main` | — | EMEA | El AI Act consolidado (`ai-act/art-001.md`…`art-113.md`, 2 versiones, en vigor 2026-07-27) más 44.631 actos en vigor. 🔴 **Sin anexos ni considerandos, por declaración propia (`3036-R2`)** |
| [`Vaquill-AI/open-us-law`](https://github.com/Vaquill-AI/open-us-law) | 104 | **Apache-2.0** · 9.984 B / `2fe6060f4405` | `main` | 2026-11-24 | North America | Corpus estructurado de derecho primario de EE.UU., 5 M+ entradas. ⚠️ El pase 35 ya avisó: **insignia permisiva con datos no comerciales** |
| [`laws-africa/indigo`](https://github.com/laws-africa/indigo) | 78 | 🔧 **LGPL-3.0** · 633 B / `4bd32be2d81e` | `main` | 2026-12-10 | EMEA | Plataforma de consolidación y publicación con que gobiernos africanos publican su legislación. 🔧 **Corrección: el pase 35 dijo «GPL-3.0 o sin licencia»; es LGPL, y LGPL permite enlazar desde código propietario** |
| [`laws-africa/cobalt`](https://github.com/laws-africa/cobalt) | 29 | 🔧 **LGPL-3.0** · mismos bytes | `master` | 2026-06-18 | EMEA | Librería Python de Akoma Ntoso: la capa de modelo bajo `indigo` |
| [`laws-africa/bluebell`](https://github.com/laws-africa/bluebell) | 23 | GPL-3.0 | `main` | 2026-12-10 | EMEA | Parser genérico de Akoma Ntoso 3 |
| [`laws-africa/peachjam`](https://github.com/laws-africa/peachjam) | 9 | GPL-3.0 | `main` | 2026-12-11 | EMEA | Plataforma de información jurídica pública **ya desplegada**: el candidato de vertical del plano en EMEA |
| [`SFHAJJI/lex-corpus-lu-legilux`](https://github.com/SFHAJJI/lex-corpus-lu-legilux) | 5 | CC-BY-4.0 · 18.657 B / `9ba9550ad484` | `main` | 2026-08-15 | EMEA | **Todas** las versiones consolidadas del derecho luxemburgués, verbatim de Legilux: el ejemplo limpio de corpus `in-force` de un solo Estado |
| [`freelawproject/courtlistener`](https://github.com/freelawproject/courtlistener) | 1.087 | familia GNU · 35.140 B / `8dffdd1473e6` | `main` | 2026-12-11 | North America | Archivo de datos judiciales de EE.UU. Copyleft: base de datos, no de producto cerrado |
| [`emidio-trancoso/advocacia-aberta`](https://github.com/emidio-trancoso/advocacia-aberta) | 119 | **MIT** · invariante OK | `main` | 2026-12-07 | LATAM | Método jurídico abierto y ejecutable por agentes. ⚠️ El pase 35 ya leyó su aviso: **«não relicencia direitos que o projeto não possui»** |

🔴 **`laws-africa/slaw`** (MIT, invariante OK) **queda fuera de la tabla de bases a propósito**: está
**`archived = True`** y su último push es **2022-06-28**. Es la única pieza permisiva del conjunto y
está muerta y además archivada — el pase 35 lo vio, este pase lo endurece con el flag.

### 🥇🥇🥇 `3036-R1` — **lo que convierte a `global-law` en base y no en dataset: publica su propia caducidad**

| Lo que publica por corpus | Valor |
|---|---|
| `last_verified` | día de la última comprobación contra la fuente oficial |
| `method` | **`act-checks`** (acto por acto) · **`source-retrieval`** (fecha de build) · **`stated`** (autodeclarado) |
| `check_due` + umbral | **7 días** nacional · **30** subnacional |
| `status` | `current` · `pending-change` · `stale` · `unverified` · `source-unavailable` |
| `pinned` / `newest` | si el árbol fija el commit más nuevo del corpus |

**Y su servidor MCP ya propaga la caducidad al consumidor**: `read_law` termina con una nota del
tipo *«stale, last checked against its official source on 2026-10-27 (10 days ago); later changes may
be missing»*. ⇒ **El mecanismo de aviso río abajo EXISTE en el sustrato.** Lo que no existe es el
que avisa a un dictamen ya emitido (`3036-G6`).

🔴 **Y el número que hay que llevar a cualquier conversación de arquitectura, calculado con sus
umbrales el 2026-12-11: `0 de 405` corpus de derecho nacional están hoy `current` y en plazo**, y
**281 de los 503 `current` del 2026-12-04 (55,9 %) ya habían caducado.** **Esto no desacredita el
repositorio: es el único sobre el que se puede calcular.**

### 🔬 `3036-R5` — **el invariante de grant, corregido: dos licencias, dos normalizaciones incompatibles**

| | Regla correcta | Constante | Verificación de este pase |
|---|---|---|---|
| **MIT** | GRANT sin título ni copyright **y con el espacio en blanco colapsado** | `1.020 B / fe2a9817987f` | ✅ **8 de 8**, residuo 0, 8 tamaños crudos distintos (1.067–1.082 B) |
| **Apache-2.0** | bytes crudos `TERMS AND CONDITIONS` → **sin** `END OF TERMS AND CONDITIONS` (27 B) | `9.984 B / 2fe6060f4405` | ✅ **4 de 4**, incluida la **primaria de `apache.org`** |

**La prueba de por qué MIT necesita colapsar el espacio está en esta industria:**
`open-legal-products/mike` y `laws-africa/slaw` tienen el mismo grant, **1.023 B los dos**, y hashes
distintos (`f9c4c77baa38` vs `cb5aedb296c5`) porque `slaw` envuelve a 18 líneas y `mike` a 19.
📌 **Al próximo pase y a la flota: no publiquéis la constante sin su receta, y no publiquéis UNA
receta para las DOS licencias.** Las dos, separadas y ejecutables, en `compose/patterns.md` `P131`.

### 🔧 Corrección aplicada a las tablas de este fichero

- **`open-legal-products/mike`:** el hash del `LICENSE` de 1.082 B es **`f938640f1f70`**. El valor
  **`75e699332c95`** que esta página publicaba en L2244 **es erróneo**; lo dejo declarado aquí
  —arriba, donde se lee— en lugar de editarlo abajo, por la regla que el propio pase 35 escribió:
  *«la corrección se escribe donde está el error, no donde se descubrió»*, y **arriba es donde el
  lector entra**.
- **`laws-africa/indigo` y `cobalt`:** **LGPL-3.0**, no GPL-3.0 ni `NOASSERTION`.

### 🪦 Huecos declarados de verdad (buscados y vacíos)

- **`3036-G1`** — el **Anexo III** del AI Act: sé que falta, no tengo canal (`eur-lex` bloqueado por
  política de red; no es defecto de canal).
- **`3036-G5`** — **ningún repo clonado ni ejecutado.** `stella/stella` PR #2261 sin leer.
- **`3036-G6`** — `statute amendment tracking` = **0 repos**; `as-at date` = 9 y ninguno jurídico.
- **`3036-G8`** — **tres denominadores en el mismo repositorio**: 1.117 (`manifest.json`),
  1.091 (`freshness.tsv`, `as_of` 2026-12-04), 816 (`WATCHING.md`, 2026-11-07).

## 🏛️ Pase 35 (2026-12-11) — **LA CAPA FUNDACIONAL QUE A ESTA KB LE FALTABA NO ERA UN FRAMEWORK: ERA EL DERECHO PRIMARIO, Y SE CLONA**

Esta KB tenía ingesta (Docling, Unstructured, Tika), privacidad (Presidio, Databunker) y extracción
(ContextGem). Le faltaba **la capa de la que depende la única promesa que un entregable legal no puede
incumplir: que la cita sea verdad.** Catorce pases la dieron por inalcanzable porque los hosts oficiales
están bloqueados. **Hoy se ha leído, y el transporte es git.**

### 📜 Corpus de derecho primario como repos git — verificado leyendo texto real este pase

| Corpus | Repo | Licencia del REPO (bytes) | ⚠️ Licencia REAL del CORPUS | Cobertura medida | Región |
|---|---|---|---|---|---|
| **Índice mundial** | [lexifina/global-law](https://github.com/lexifina/global-law) | **CC0** (`LICENSE.md` 935 B `daf7a533aed3`) | 🔴 **«each country's repository, under that repository's own terms»** — 1.117 corpus, 1.117 términos | **1.117 corpus en 212 países**; `manifest.json` 1.781.271 B; **20 corpus vacíos o `metadata-only`, declarados** | **Global** |
| **Unión Europea** | [lexifina/european-union-law](https://github.com/lexifina/european-union-law) | (bajo `global-law`) | ver índice | **10.070 actos**, 10.627 versiones. ✅ **AI Act leído hoy**: `ai-act/art-113.md` `HTTP 200`, consolidado **en vigor 2026-07-27** | **EMEA** |
| **Estados Unidos (USC)** | [lexifina/united-states-law](https://github.com/lexifina/united-states-law) | (bajo `global-law`) | ver índice | desde 2018-01-12. ✅ **11 U.S.C. § 1182 leído hoy**, `HTTP 200`, 280 B | **North America** |
| **Estados Unidos (CFR)** | [lexifina/united-states-cfr-law](https://github.com/lexifina/united-states-cfr-law) | (bajo `global-law`) | ver índice | **9.176 actos**, 35.500 versiones datadas 2015-12-18 → 2026-10-26 | **North America** |
| **Perú** | [lexifina/peru-law](https://github.com/lexifina/peru-law) | (bajo `global-law`) | ver índice | 63 actos, 378 versiones. ✅ **Ley 31814 (IA) leída hoy**, clon de 155 MB, `ley-inteligencia-artificial/art-001.md`…`art-005.md` | **LATAM** |
| **Brasil** | [lexifina/brazil-law](https://github.com/lexifina/brazil-law) | (bajo `global-law`) | ver índice | **5.323 actos**, 8.015 versiones, 1851 → 2026-10-16. Y **~2,6 M de decisiones del STJ** repartidas en 10 repos de caselaw | **LATAM** |
| **Sudáfrica** | [lexifina/south-africa-law](https://github.com/lexifina/south-africa-law) | 🔴 **MIXTA, y la declara** | **PD** por *Copyright Act 98 of 1978, s. 12(8)(a)* + **`CC BY-NC 4.0`** donde rellena con LawLibrary/Laws.Africa, **enumeradas en `REPRODUCE.md`** | 195 actos, 233 versiones, 1993-07-02 → 2026-06-26; **70.519 ficheros**, clon de 49 MB | **EMEA (África)** |
| **Corpus de EE. UU. en Parquet** | [Vaquill-AI/open-us-law](https://github.com/Vaquill-AI/open-us-law) | Apache-2.0 (11.340 B `07dd6714a9c4`) | 🔴 **DATOS NO COMERCIALES**: *«Commercial products or services → Email us for a license»*. Apache-2.0 cubre **los scrapers** | **5M+ asientos**: 1,8M estatutos (US Code + 45 estados + DC + PR), 1,4M reglamentos, 886k reglamentos históricos, 764k otros registros federales, 105k opiniones de AG, 54k guías, 49k reglas de tribunal, 12k constituciones. 6,9 GB | **North America** |

> 🔴 **LA REGLA QUE GOBIERNA TODA ESTA TABLA, Y NO ES NEGOCIABLE: el badge SPDX es una afirmación sobre el
> REPOSITORIO y NUNCA sobre el CORPUS que lleva dentro.** 🔵 El principio ya estaba en
> `compose/patterns.md` L325 («*grant partido código/corpus → verifica la mitad que importa: en legal, el
> corpus*») y **se confirma, no se descubre**; lo nuevo son las **seis instancias medidas** y que el badge
> **falla en las dos direcciones** (`open-us-law` sobreestima; `vn-law-check` y `FachuanHybridSystem`
> subestiman: son MIT y el badge dice `NOASSERTION`). Detalle en `agents/trending.md` `3035-P3`.
>
> ⚠️ **Grado de fuente, dicho sin inflarlo:** lo leído es el **espejo git de Lexifina**, no el Diario
> Oficial. El `sha` prueba integridad **desde** el espejo. Lo que cambia respecto de ayer: el grado pasa
> de *«blog de proveedor»* a *«espejo citable con `In-force` por commit y enlace al publicador en cada
> entrada»*. **Dos grados mejor, y sigue sin ser oficial.**
>
> 📌 **Dimensiona por `coverage`, nunca por `acts`.** `morocco/national/acts` trae `acts: 553` y
> `coverage: "2 acts, 2 dated versions"` **en el mismo objeto**: 276× de diferencia entre dos campos que el
> manifest marca como `derived`. No se resuelve, se imprime.

### 🧱 Infraestructura de publicación de legislación (Akoma Ntoso) — nueva en la KB

| Repo | ★ | Licencia | Push | Qué es | ⚠️ Para producto cerrado |
|---|---:|---|---|---|---|
| [laws-africa/indigo](https://github.com/laws-africa/indigo) | 78 | `NOASSERTION` | 2026-12-10 | Plataforma de publicación de legislación usada por gobiernos africanos | 🔴 sin licencia declarada |
| [laws-africa/bluebell](https://github.com/laws-africa/bluebell) | 23 | **GPL-3.0** | 2026-12-10 | Parser genérico de Akoma Ntoso 3 | 🔴 copyleft |
| [laws-africa/cobalt](https://github.com/laws-africa/cobalt) | 29 | `NOASSERTION` | 2026-06-18 | Librería Python para documentos Akoma Ntoso | 🔴 sin licencia declarada |
| [laws-africa/peachjam](https://github.com/laws-africa/peachjam) | 9 | **GPL-3.0** | 2026-12-10 | Plataforma de investigación de información legal pública | 🔴 copyleft |
| [laws-africa/slaw](https://github.com/laws-africa/slaw) | 28 | **MIT** ✅ | **2022-06-28** 🪦 | Render/generación de actos Akoma Ntoso | 🟡 permisiva **pero muerta hace 4 años** |

📌 **Las cuatro piezas vivas son GPL o sin licencia; la única permisiva es la abandonada.** Akoma Ntoso
**como estándar**: sí. El *tooling* de `laws-africa` **como dependencia de producto cerrado**: no sin
revisión legal. 🔵 Y es otro caso de `T32`: la infraestructura con la que varios Estados publican su
derecho suma **★167 entre cinco repos** — ningún filtro `stars:>200` la devuelve.

### 🧩 Otras bases nuevas verificadas este pase

| Repo | Licencia (bytes) | ★ | Push | Por qué es fundacional |
|---|---|---:|---|---|
| [MODSetter/SurfSense](https://github.com/MODSetter/SurfSense) | Apache-2.0 (11.382 B `2908752422aa`) | **17.468** | **2026-12-11** | **NotebookLM open source air-gapped** para documentos confidenciales, en la máquina del cliente. 17k★ y nunca había entrado en esta KB: **es el default cuando el cliente prohíbe egreso**, y en legal eso es la mitad de los engagements |
| [dealfluence/adeu](https://github.com/dealfluence/adeu) | MIT (1.071 B `fd9d2471ced7`) | 175 | 2026-12-07 | **Traductor `.docx` ↔ LLM**: proyecta OOXML a Markdown para que el modelo lo edite y **devuelve los cambios a OOXML como tracked changes**. Es el eslabón que convierte salida de LLM en entregable jurídico |
| [Rizzo-AI-Academy/rizzo-pii](https://github.com/Rizzo-AI-Academy/rizzo-pii) | MIT (1.090 B `3508115b8ed6`) | **1.346** | 2026-11-16 | Alternativa **local-first** a Presidio en el eslabón de de-identificación |
| [Open-Cap-Table-Coalition/Open-Cap-Format-OCF](https://github.com/Open-Cap-Table-Coalition/Open-Cap-Format-OCF) | ⚠️ `NOASSERTION`: *Schema and Documentation License v1.0.1* (3.330 B `6ecb7d654e37`) | 198 | **2026-12-11** | Estándar abierto de datos de **capitalización societaria**: la capa que faltaba entre corporate legal y finanzas. ⚠️ licencia propia, **no OSI — leerla antes de redistribuir el esquema** |
| [lilialla/awesome-legal-ai-zh](https://github.com/lilialla/awesome-legal-ai-zh) | CC0 (915 B `aed84eb75514`) ⚠️ con reserva de alcance | 196 | 2026-10-28 | 200+ repos chinos verificados con `gh` **y anotados por uso comercial sí/no** — el único índice de la KB que ya hace el trabajo de `3035-P3` |

## Ingesta y parsing documental (la capa que todo engagement legal necesita primero)

| Repo | Rama | Licencia (leída) | Descripción | Stars | Último commit |
|------|------|------------------|-------------|-------|---------------|
| [docling-project/docling](https://github.com/docling-project/docling) | main | MIT | "Get your documents ready for gen AI". Parsea PDF, DOCX, PPTX, XLSX, HTML, EPUB, ODT/ODS/ODP, email (EML/MSG), imágenes, LaTeX, audio y vídeo, preservando estructura y números de página. | **70.821** | 2026-11-20 |
| [Unstructured-IO/unstructured](https://github.com/Unstructured-IO/unstructured) | main | Apache-2.0 | Librerías de preprocesado e ingesta de documentos para LLM/RAG. Alternativa/complemento a Docling con más conectores. **Primera medición de estrellas en esta KB** (antes «—»). | **15.770** | 2026-11-19 |
| [apache/tika](https://github.com/apache/tika) | main | Apache-2.0 | Detección de tipo y extracción de contenido/metadatos para ~1.000 formatos. Maduro, JVM, probado en e-discovery. **Primera medición de estrellas** (antes «—»). | **4.153** | 2026-11-20 |

## Privacidad, PII y compliance

| Repo | Rama | Licencia (leída) | Descripción | Stars | Último commit |
|------|------|------------------|-------------|-------|---------------|
| [data-privacy-stack/presidio](https://github.com/data-privacy-stack/presidio) | main | MIT (1.084 B) | Detección, redacción, enmascarado y anonimización de PII en texto, imágenes y datos estructurados. ⚠️ **RENOMBRADO desde `microsoft/presidio`** — ver `agents/top.md`. | **11.989** | 2026-11-19 |
| [securitybunker/databunker](https://github.com/securitybunker/databunker) | **master** | MIT (1.078 B) | Vault de datos personales con API, pensado para GDPR/CCPA: almacena PII cifrada fuera de la base de datos de la aplicación y devuelve tokens. **Nuevo en esta KB.** Complementa a Presidio: Presidio *detecta y redacta*, Databunker *custodia*. | 1.498 | 2026-11-20 |

## Automatización de documentos y acceso a la justicia

| Repo | Rama | Licencia (leída) | Descripción | Stars | Último commit |
|------|------|------------------|-------------|-------|---------------|
| [jhpyle/docassemble](https://github.com/jhpyle/docassemble) | **master** | MIT | Sistema experto libre para entrevistas guiadas y *document assembly*, basado en Python, YAML y Markdown. El estándar de facto en access-to-justice. **El documento sale de plantilla determinista, no de generación → patrón defendible ante un regulador.** | 1.015 | 2026-11-13 |
| [SuffolkLITLab/docassemble-AssemblyLine](https://github.com/SuffolkLITLab/docassemble-AssemblyLine) | main | MIT | "Quickly go from a paper court form to a runnable, guided, step-by-step web application powered by Docassemble". Proyecto insignia: CourtFormsOnline.org. | 75 | 2026-11-20 |

## Datos legales abiertos (corpus para RAG y benchmarking)

| Repo | Rama | Licencia (leída) | Descripción | Stars | Último commit |
|------|------|------------------|-------------|-------|---------------|
| [openlegaldata/oldp](https://github.com/openlegaldata/oldp) | main | MIT | Plataforma de datos legales abiertos (sentencias y leyes) con API REST y búsqueda Elasticsearch. Django, Python 3.12. Datos legales alemanes. **El único corpus-platform permisivo (MIT).** | 164 | 2026-11-11 |
| [General-Legal/legal-templates](https://github.com/General-Legal/legal-templates) | main | CC0-1.0 (7.048 B) | **Nuevo en esta KB y el mayor corpus de plantillas legales abierto que se encontró.** CC0 = dominio público, sin obligación de atribución: el único régimen que permite incorporar el texto en un entregable cerrado de cliente sin cadena de licencias. | **3.753** | 2026-09-22 |
| [accordproject/template-archive](https://github.com/accordproject/template-archive) | main | Apache-2.0 (11.356 B) | Archivo de plantillas del **Accord Project** (Linux Foundation): contratos como plantillas con lógica ejecutable (*smart legal contracts*). **Nuevo en esta KB.** Gobernanza de fundación, no de autor individual — poco común en este sector. | 381 | 2026-10-20 |
| [openlegaldata/awesome-legal-data](https://github.com/openlegaldata/awesome-legal-data) | **master** | **NONE** ⚠️ | Índice de fuentes de datos legales abiertos, del mismo equipo que OLDP. Útil para localizar corpus por país. ⚠️ Sin fichero de licencia: usar como *mapa*, no redistribuir su contenido. | 330 | 2026-10-20 |
| [freelawproject/courtlistener](https://github.com/freelawproject/courtlistener) | main | **AGPL-3.0** ⚠️ (35.140 B en `LICENSE.txt`) | "A fully-searchable and accessible archive of court data": opiniones, audios de alegatos, jueces, declaraciones financieras judiciales y expedientes federales (EE. UU.). Muy activo. | 1.076 | 2026-11-20 |
| [LexPredict/lexpredict-lexnlp](https://github.com/LexPredict/lexpredict-lexnlp) | **master** | **AGPL-3.0** ⚠️ | LexNLP: extracción de hechos legales (fechas, montos, cláusulas, definiciones, jurisdicciones). Base de ContraxSuite. 🪦 **30 meses sin commits** — medido por primera vez aquí. | 798 | 2024-05-27 |
| [jonashertner/opencaselaw](https://github.com/jonashertner/opencaselaw) | main | **MIT código (1.069 B) + CC0 datos** | 🆕 **Resuelve el problema que este fichero lleva declarando desde el primer pase: el corpus permisivo es más escaso que el código permisivo.** Corpus legal suizo: **1M+ sentencias de los 26 cantones (1875–hoy)**, 21k leyes, **grafo de citas de 10M de aristas**, en alemán, francés e italiano. Se consume por **MCP (42 herramientas), REST, CLI o descarga Parquet**. CC0 sobre los datos = dominio público: el texto entra en un entregable cerrado de cliente sin cadena de licencias. Incluye `ocl citations resolve`, que comprueba si una cita existe. | 80 | 2026-11-20 |
| [DevnorsAI/devnors-data-python](https://github.com/DevnorsAI/devnors-data-python) | main | MIT (1.064 B) | 🆕 SDK Python sobre datos legales y corporativos chinos: sentencias (**裁判文书**), leyes y articulado (**法律法规/法条**), registro mercantil, cuentas anuales, datos fiscales y listas de morosos judiciales (**失信核查/被执行人**). Par del servidor MCP del mismo equipo. **El primer acceso programático a fuentes legales chinas en esta KB.** | 867 | 2026-09-15 |

## 🆕 Ley como código, y el benchmark fundacional que faltaba (pase 3)

| Repo | Rama | Licencia (leída) | Descripción | Stars | Último commit |
|------|------|------------------|-------------|-------|---------------|
| [betagouv/mon-entreprise](https://github.com/betagouv/mon-entreprise) | main | MIT (1.074 B) | 🆕 **El activo más inesperado del pase 3 y el único mantenido por un Estado.** «L'assistant officiel des entrepreneurs» de **beta.gouv.fr (Gobierno francés)**: codifica derecho laboral, fiscal y societario francés como **reglas ejecutables** (motor `publicodes`), no como prompts. MIT, con commits de hoy. **Es la prueba de existencia de la tesis que este fichero defiende** — que el documento/cálculo salga de una regla determinista y no de generación — y además con una fuente de autoridad que ningún LLM puede igualar: **el propio Estado la mantiene**. | 337 | **2026-11-20** |
| [thunlp/CAIL](https://github.com/thunlp/CAIL) | main | MIT (1.063 B) | 🆕 **Chinese AI & Law Challenge** (THUNLP) — el benchmark fundacional de AI legal en chino: predicción de sentencia, recuperación de jurisprudencia y QA legal. **Cubre el hueco de evaluación en APAC** que esta KB sólo tenía cubierto para inglés (LegalBench) . 🪦 **Sin commits desde 2019-05-13: 7 años.** Se incorpora **como dataset y como definición de tarea**, que no caducan, explícitamente **no** como código mantenido. | 519 | 2019-05-13 🪦 |

> 📌 **Por qué un repo de 2019 entra en «foundations» mientras un repo dormido de 6 meses se
> marca 🪦 en `agents/top.md`.** Porque **la dormancia significa cosas distintas según el tipo de
> activo**: un *dataset* o una *definición de benchmark* no se degrada con el tiempo — CAIL define
> tareas y reparte etiquetas, y eso sigue siendo válido y citable. Un *agente* dormido sí se
> degrada, porque depende de APIs de modelos, de SDKs y de formatos de skill que cambian cada mes.
> ⇒ **Regla: aplicar el umbral de dormancia al código ejecutable, no al corpus ni al benchmark.**
> Esta KB venía aplicando un único umbral a todo, que es lo que hacía parecer «muertos» activos de
> datos perfectamente utilizables (y lo que, al revés, dejaba pasar agentes dormidos como vivos).

## 🆕 E-discovery — una capa que esta KB no tenía en ningún fichero

| Repo | Rama | Licencia (leída) | Descripción | Stars | Último commit |
|------|------|------------------|-------------|-------|---------------|
| [shmsoft/FreeEed](https://github.com/shmsoft/FreeEed) | main | Apache-2.0 (12.177 B) | **La única plataforma de e-discovery open source con mantenimiento real que se encontró.** Procesamiento de evidencia electrónica: ingesta de contenedores (PST, ZIP, imágenes forenses), deduplicación, extracción de metadatos, cultling y producción. **Creada en 2011 y con commits de hoy mismo (2026-11-20)** — 15 años de continuidad, algo que ningún otro activo de esta KB puede decir. | 155 | 2026-11-20 |

> **Por qué importa el hueco que cierra.** E-discovery es donde el sector legal **ya** gasta en
> volumen de datos, y es el flujo que mejor tolera automatización porque el output es un conjunto
> de documentos responsivos, no un consejo jurídico: **el riesgo de alucinación no se traslada al
> cliente final de la misma forma.** Hasta hoy esta KB no tenía una sola fila en esta capa.
>
> ⚠️ **Descartes medidos en la misma búsqueda** (para que nadie repita el barrido): la consulta
> `ediscovery OR e-discovery` devuelve 56 repos y **casi todos son falsos positivos de
> *service discovery*** (ECS, etcd, Prometheus). De los realmente legales:
> `FreeDiscovery/FreeDiscovery` (79★) está **muerto desde 2022-06** y en `NOASSERTION`.

## 🆕 Bibliotecas de skills legales por jurisdicción

| Repo | Rama | Licencia (leída) | Descripción | Stars | Último commit |
|------|------|------------------|-------------|-------|---------------|
| [ThomasMoreAI/legal-skills-open](https://github.com/ThomasMoreAI/legal-skills-open) | main | Apache-2.0 (11.314 B) | **18.000+ skills `SKILL.md`, 410+ plugins, 54 jurisdicciones, 48 áreas de práctica**, organizados por código de país. Apache-2.0 cubre **el contenido**, no sólo el código — poco común en corpus de conocimiento. Cubre LATAM (`br/` 15, `ar/` 2, `mx/` 2, `co/` 1, `pe/` 1, `do/` 1). Acepta contribuciones por jurisdicción. | 141 | 2026-10-12 |
| [lawve-ai/awesome-legal-skills](https://github.com/lawve-ai/awesome-legal-skills) | main | 🔴 **CC-BY-NC-ND 4.0** (19.122 B) | El índice de skills legales más grande (966★) y **el peor régimen de licencia de esta KB**. NonCommercial bloquea el uso en engagement; NoDerivatives bloquea adaptarlo a la jurisdicción del cliente. 🔴 **Mapa de lectura, nunca insumo.** Ver `agents/top.md` → modos de fallo de licencia. | **966** | 2026-10-19 |

## Índices de investigación

| Repo | Rama | Licencia (leída) | Descripción | Stars | Último commit |
|------|------|------------------|-------------|-------|---------------|
| [maastrichtlawtech/awesome-legal-nlp](https://github.com/maastrichtlawtech/awesome-legal-nlp) | **master** | MIT | Lista curada de recursos de Legal NLP. Académica (Maastricht). | 347 | 2025-10-14 |
| [Vaquill-AI/awesome-legaltech](https://github.com/Vaquill-AI/awesome-legaltech) | main | **NONE** ⚠️ | Lista curada de LegalTech: plataformas open source, modelos AI, **servidores MCP**, empresas, datasets. **8× más grande que el índice que esta KB venía usando** — ver corrección abajo. ⚠️ Sin licencia. | 273 | 2026-10-26 |
| [chen-friedman/awesome-legaltech](https://github.com/chen-friedman/awesome-legaltech) | main | CC0-1.0 | Legal AI/LegalTech curado, **etiquetado por jurisdicción**. Pequeño (34★) pero es el único de los tres índices con licencia limpia. | 34 | 2026-04-06 |
| 🆕 [daniel-filius/awesome-mcp-brasil](https://github.com/daniel-filius/awesome-mcp-brasil) | main | **CC0-1.0** (7.048 B) | 🆕 **El primer índice LATAM de esta KB, y el primero que es también un canal de descubrimiento.** Directorio auto-verificado de servidores MCP y agent skills **brasileños**: *Jurídico/Legislativo* **13 entradas** (DataJud/PJe, Câmara…), Dados públicos 24, Fiscal/Tributário 7, Comércio & SaaS BR 17, Pix 8, Eleições/Governo 7, Skills & prompts BR 5, Guias em português 6. **CC0 = dominio público**, el mismo régimen que `chen-friedman` y `General-Legal/legal-templates` (7.048 B exactos, los tres ⇒ banda CC0 confirmada por triplicado). | 0 | n/d ⚠️ |

**16 repos reales, los 16 verificados hoy, las 16 licencias comprobadas (12 leídas del fichero, 2 `NONE` confirmadas, 2 por SPDX de API coincidente con lectura previa).**

## ⚠️ Corrección: el índice equivocado estaba coronado

Esta KB usaba `chen-friedman/awesome-legaltech` (34★) como índice de referencia. Existe
`Vaquill-AI/awesome-legaltech` (**273★**, activo 2026-10-26), **con el mismo nombre de repo**,
ocho veces más grande y que además cubre servidores MCP — la categoría que más creció este pase.
No es un renombrado: **son dos repos distintos con nombre idéntico**, y el pequeño ganó el puesto
por llegar antes a los resultados de búsqueda.

**Discriminador para no repetirlo:** cuando dos repos comparten nombre, **comparar estrellas y
`pushed_at` antes de citar a uno como «el índice»**. Aquí la decisión no es obvia y se publican
los dos a propósito: Vaquill es más completo pero **no tiene licencia**; chen-friedman es
pequeño pero **CC0**. Para *consultar*, Vaquill. Para *derivar material de cliente*, chen-friedman.

## ⚠️ Nota de licencia AGPL-3.0 — y una corrección al razonamiento publicado

`courtlistener` y `lexnlp` son **AGPL-3.0**, verificado leyendo el fichero. 🔧 **`mike` estaba en esta
lista y NO es AGPL: es MIT** (1.082 B `f938640f1f70`, tres canales, pase 35) — sacado de ella. AGPL es
copyleft **de red**: si el cliente expone el servicio por red, debe ofrecer el código fuente de la
obra derivada. Para un entregable SaaS propietario esto es normalmente un **bloqueante
contractual**, no un detalle. Alternativas permisivas: **OLDP (MIT)** para corpus-platform,
**ContextGem (Apache-2.0)** y **CaseCite (Apache-2.0)** para extracción y research.

> ⚠️ **Corrección de un razonamiento que esta KB publicó durante 16 días.** `repos/trending.md`
> afirmaba que *«el payload AGPL es prácticamente constante porque no interpola ningún nombre»*,
> y lo apoyaba en estas tres cifras: **35.140 B** (courtlistener), **34.519 B** (lexnlp) y
> **34.523 B** (mike). **Las cifras refutan la afirmación en el mismo renglón:** courtlistener
> difiere de los otros dos en **617 B**. Leído hoy, el motivo es que su fichero **sí lleva un
> preámbulo de copyright antepuesto** (`"This software and any associated files are Copyright
> 2010, Free Law Project."`) sobre el texto AGPL canónico de ~34.523 B.
>
> La licencia era correcta; **el razonamiento y el método no**. Y había un segundo error oculto:
> la KB declaraba haber leído cada licencia desde `.../<rama>/LICENSE`, pero **courtlistener no
> tiene `LICENSE`** — tiene **`LICENSE.txt`**, y `LICENSE` devuelve 404. El procedimiento
> publicado no reproducía el resultado publicado.
>
> **Regla que se deriva (aplicable a cualquier KB de esta rotación):** las licencias tienen
> longitudes canónicas — MIT/Expat 1.050–1.150, Apache-2.0 ~11.358, CC0 ~7.048, MPL-2.0 ~16.700,
> AGPL-3.0 ~34.523, GPL-3.0 ~35.149. Una fila cuyos bytes caen fuera de la banda de su familia
> **está mal clasificada o lleva texto añadido**. La regla es **asimétrica**: bytes *por encima*
> ⇒ preámbulo o licencia compuesta (leer el fichero); bytes *muy por debajo* ⇒ **fichero puntero**
> (seguir el puntero, nunca concluir «sin licencia»). Aplicada hoy a 12 licencias leídas:
> **3 señaladas, 3 explicadas, 0 falsas alarmas** — ver la sección siguiente.

## 🆕 Un modo de fallo de licencia propio de la industria legal: el grant partido código/corpus

Este es el hallazgo metodológico más transferible del pase y **no aparece en ninguna otra KB de la
rotación**, porque es específico de los sectores cuyo entregable incluye un *corpus*:

**En legal, la licencia del repo frecuentemente NO cubre el texto legal que contiene.** Dos casos
detectados hoy, los dos por la regla de bytes:

1. **`lexifina/global-law`** (2.143★, activo hoy) — `LICENSE.md` de **935 B**, muy por debajo de
   los ~7.048 B de CC0 ⇒ señalado como posible puntero. Leído: **es CC0 1.0 en forma corta**, y
   lleva una sección explícita *«What this does not cover»*: la dedicación al dominio público
   cubre el árbol de jurisdicciones, el manifiesto, las herramientas, los tests y la documentación
   — **no la ley**. Cada país vive en su propio repo (`lexifina/<country>-law`) enlazado como
   **submódulo git, con su propio LICENSE y su propio SOURCES.md**. La API, por su parte, reporta
   `NOASSERTION`.
2. **`mhfed/vn-law-check`** (508★) — `LICENSE` de **1.356 B**, ~200 B por encima de la banda MIT
   ⇒ señalado. Leído: **MIT + una nota añadida** que dice que la licencia *«does not and cannot
   license the underlying Vietnamese legal texts»*. (Dato de procedencia: su aviso de copyright
   nombra *"Contributors to vn-web-compliance-audit"*, **un proyecto distinto del nombre del
   repo** — señal de derivación o renombrado, sin confirmar.)

**Consecuencia operativa, y es la que importa para un entregable:** en un engagement legal, decir
«el repo es MIT» **no responde la pregunta que hace el cliente**, que es *¿puedo redistribuir el
corpus?*. Son **dos licencias distintas** y hay que verificar las dos. Es el análogo exacto de la
pregunta de los *pesos del modelo* que la KB de gaming dejó abierta: en ambos casos, **la mitad
del entregable queda fuera de la licencia que se verificó**.

## 🆕 PASE 3 — DOS RESULTADOS DE MÉTODO SOBRE ESTE FICHERO

### 1. El checksum de bytes se corrobora **entre industrias**, lo que lo convierte en una constante
Este fichero publicó bandas canónicas de longitud de licencia (MIT 1.050–1.150, Apache-2.0
~11.358, CC0 ~7.048, AGPL-3.0 ~34.523, GPL-3.0 ~35.149). El pase 3 leyó licencias de repos
**nuevos y no relacionados** y cayeron todas dentro de la banda, al byte en varios casos:

| Repo leído en el pase 3 | Familia declarada | Bytes medidos | Banda | ¿Dentro? |
|---|---|---:|---|---|
| `stella/stella` | Apache-2.0 | 11.358 | ~11.358 | ✅ exacto |
| `JustVugg/judicex` | Apache-2.0 | 11.357 | ~11.358 | ✅ (−1 B, salto de línea final) |
| `FuturixAI…/Prism-Legal-OS` | AGPL-3.0 | **34.523** | ~34.523 | ✅ **exacto** |
| `betagouv/mon-entreprise` | MIT | 1.074 | 1.050–1.150 | ✅ |
| `Lethe044/hermes-legal` | MIT | 1.065 | 1.050–1.150 | ✅ |
| `thunlp/CAIL` | MIT | 1.063 | 1.050–1.150 | ✅ |
| `Paparusi/legal-ai-agent` | MIT | 1.083 | 1.050–1.150 | ✅ |

**El dato fuerte: `Prism-Legal-OS` mide 34.523 B de AGPL-3.0, exactamente el mismo número que la
KB de gaming registró para `grafana` y que esta KB registró para `courtlistener`.** Tres repos sin
relación, tres industrias, un número idéntico ⇒ **la banda no es una heurística de esta KB: es la
longitud del texto canónico de la FSF.** Eso la vuelve utilizable como **checksum**, con un coste
de red nulo adicional (el fichero ya se descarga para leerlo). **7 licencias nuevas señaladas: 0
fuera de banda, 0 falsas alarmas.**

### 2. 🔧 G-L7 — UN SLUG CITADO SIN URL NO PASA POR EL BARRIDO DE URLs
El barrido de verificación de esta KB extrae `github.com/<owner>/<repo>` de los ficheros. **Pero
este fichero y otros citan repos en `código entre comillas` sin enlace**, y esos **no los ve el
barrido**. Extraídos aparte en el pase 3: **28 slugs citados sin URL**, varios de ellos
*portadores de conclusiones*. El caso límite: **`lexifina/global-law`, de la que este fichero
deriva toda la regla del «grant partido código/corpus», no estaba en la lista de URLs
verificadas.** Verificada ahora: **existe, ★2.146 (eran 2.143: creció 3), `pushed_at` hoy** — la
regla se sostiene. Pero **se sostuvo por suerte, no por método.**

Verificados los 28 en el pase 3: **24 existen y se confirman**; `nlpaueb/legal-bert` **no existe
como repo** (la KB ya lo declaraba ABSENT correctamente — es un modelo de HuggingFace, acierto del
pase 2); y los tres `LawLink` se resuelven abajo.

⇒ **Regla: el barrido de verificación extrae `github.com/...` Y ADEMÁS los slugs en backticks con
forma `owner/repo`.** Un slug sin enlace es igual de citable y por tanto igual de falsable; que no
sea clicable no lo exime.

## Por qué estos repos

### La capa de parsing es el cuello de botella real, no el modelo
En legal, el 80% del esfuerzo es convertir un PDF escaneado de 200 páginas en algo con estructura.
**Docling** (MIT, 70.821★) es hoy la entrada por defecto y además es el backend de lectura de
**ContextGem**, lo que hace que esos dos encajen sin pegamento.

### El corpus permisivo es más escaso que el código permisivo
De los cinco repos de datos de arriba, **sólo dos tienen licencia que permita redistribuir**
(OLDP MIT, legal-templates CC0). Dos son AGPL y uno no declara licencia. **En legal, la
restricción suele estar en los datos, no en el software** — al contrario que en la mayoría de
industrias de esta rotación.

### Lo que se mantuvo retirado de este fichero y por qué
La versión de julio listaba **mythril**, **heimdall-rs** y **solgraph** como repos fundacionales
de legal: son herramientas de análisis de bytecode **EVM / smart contracts**, entraron por la
coincidencia léxica de "contract" y no tienen relación con servicios legales. Retirada confirmada.

---
*Ver también: `verticals/solutions.md` para plataformas verticales completas. Verificado 2026-11-20
por doble canal. 16 filas reales, 0 placeholders.*


## 🆕 PASE 4 (2026-11-21) — el censo de nombre aplicado a esta misma tabla: eran CINCO, no dos

La corrección de arriba dice: *«No es un renombrado: **son dos repos distintos con nombre
idéntico**»*. Correcto, e **incompleto por el mismo motivo que la procedencia de LawLink**: se
razonó sobre los candidatos que trajo una búsqueda, no sobre un censo. Aplicado el instrumento
nuevo (**P18**):

```
gh api -X GET search/repositories -f q='awesome-legaltech in:name' --jq '.total_count'  →  5
```

| Repo | Licencia | Stars | `pushed_at` | Lectura |
|------|----------|------:|-------------|---------|
| `Vaquill-AI/awesome-legaltech` | **NONE** ⚠️ | 273 | 2026-10-26 | el más grande, no adoptable |
| `chen-friedman/awesome-legaltech` | CC0-1.0 | 34 | 2026-04-06 | limpio, pequeño, **7 meses dormido** |
| 🆕 **`apiotrowski-afk/awesome-legaltech-pl`** | **CC-BY-4.0** (17.023 B) | 14 | **2026-11-20** | **el más activo de los cinco. Ver abajo.** |
| `JSv4/awesome-legaltech` | NONE | 4 | **2022-11-21** 🪦 | 🔴 **VACÍO, no muerto: `size=0`, cero refs en `ls-remote`, `raw` 404.** Creado y nunca empujado (`created_at` y `pushed_at` distan **1 segundo**). **`JSv4` es el owner antiguo de `OpenContracts`.** Ver **G-L9** abajo. |
| `mrtonyirving/awesome-legaltech` | NONE | 0 | 2026-06-29 | ruido |

### 🆕 Activo nuevo: `apiotrowski-afk/awesome-legaltech-pl` — **Polonia**, y es el único índice legal de esta KB que Globant puede derivar

- **Licencia leída: CC-BY-4.0, 17.023 B.** Primera línea: *«Creative Commons Attribution 4.0
  International»*. **Permite uso comercial y obras derivadas con atribución** ⇒ es el **único**
  índice legal de esta KB que se puede *derivar* para material de cliente. Compárese:
  `Vaquill-AI` **sin licencia** (todos los derechos reservados), `lawve-ai/awesome-legal-skills`
  **CC-BY-NC-ND** (ni comercial ni derivados), `chen-friedman` **CC0** (derivable, pero dormido
  desde abril).
- **Contenido — «Prawo w kodzie» (derecho en código):** catálogo de herramientas, datos y modelos
  jurídicos polacos: **APIs del Sejm/ELI, SAOS, CBOSA**, jurisprudencia, **servidores MCP**, skills
  de AI y **anonimización de documentos**. `topics`: `legal-ai`, `legal-tech`, `mcp`, `open-data`,
  `poland`, `polish-law`, `prawo` ⇒ **pasa el gate de pertinencia (P15) por `description` y por
  `topics`.**
- **Jurisdicción nueva en esta KB: Polonia** — hasta hoy la KB sólo tocaba Polonia a través de
  `ContextGem` (que es una herramienta, no una fuente jurídica polaca). Y ahora **EMEA tiene cinco
  jurisdicciones con activo propio**: Alemania, España, Italia, Suiza y **Polonia**.
- 🔑 **Y lo más interesante del repo no es el contenido, es su método:** se declara *«ze skalą
  otwartości i automatyczną kontrolą świeżości»* — **con escala de apertura y control automático de
  frescura**. Es decir: **automatiza exactamente las dos cosas que esta KB hace a mano en cada
  pase** (graduar la licencia y medir si el repo está vivo). ⇒ **Merece una lectura de su
  implementación en el próximo pase**, no como fuente sino como **par metodológico**: si su control
  de frescura funciona, es un patrón adoptable para toda la rotación.

### ⚠️ Corrección a la tabla de bandas del checksum de licencias (932-G1)

La banda heredada para **CC-BY-4.0** es *«~18.650 B»*. Este fichero mide **17.023 B** y es
CC-BY-4.0 **confirmado por lectura de la primera línea**. ⇒ **La banda estaba demasiado estrecha y
habría marcado un falso positivo.** Corregida a **CC-BY-4.0 ≈ 17.000–18.700 B**. Es la primera
corrección a la tabla de bandas desde que se importó, y confirma su propio caveat: **los bytes
MARCAN, la lectura DECIDE.** Propagar la banda corregida a las demás KBs de la rotación.

### 🔴 G-L9 — SIGNATURA DE CANAL NUEVA, DESCUBIERTA EN LA VERIFICACIÓN FINAL DE ESTE PASE: **EL REPOSITORIO VACÍO**

`JSv4/awesome-legaltech` se publicó arriba (antes de la verificación final) como «4 años muerto»,
leyendo su `pushed_at` de 2022. **Es peor que muerto: está vacío, y nunca tuvo contenido.** Medido:

| Canal | `JSv4/awesome-legaltech` | Control (`chen-friedman/awesome-legaltech`) |
|-------|--------------------------|---------------------------------------------|
| API búsqueda | **presente**: 4★, `archived=false`, `disabled=false`, `default_branch=main` | presente |
| **`size`** | **0** | **88** |
| `git ls-remote` (todas las refs) | **exit 0, CERO refs** | exit 0, **33 refs** |
| `raw` cualquier ruta | **404** | 200 |
| `created_at` vs `pushed_at` | **2022-11-21T15:43:19Z vs :20Z — UN SEGUNDO** | separados por meses |

**Es un repo creado desde la web y al que nunca se hizo push.** El `updated_at` de 2026-06-15 es
sólo metadato (alguien le dio una estrella).

> 🔧 **LAS DOS TRAMPAS, Y LAS DOS AFECTAN A INSTRUMENTOS QUE ESTA KB YA USA.**
>
> **1. `pushed_at` miente aquí, y es el campo en el que esta KB más ha confiado.** Reporta un push
> que **no llevó contenido**. Un pase que mida sólo los tres campos de 932-G6
> (★ / `pushed_at` / `archived`) publica *«dormido desde 2022»* — y «dormido» **implica que hay algo
> que revivir o forkear**. No hay nada. ⇒ **Los tres campos no bastan: hace falta `size`**, que
> viene **en el mismo payload** que la KB ya descarga, gratis, y que nadie estaba leyendo. Es el
> mismo error de forma que 932-G1 (los bytes de licencia llevaban meses registrados sin usarse).
>
> **2. `git ls-remote` devuelve EXIT 0.** No es un error: es un éxito con cero refs, así que es
> **invisible a cualquier comprobación de error**. Y el script de **P16** hace
> `if [ -z "$SHA" ]; then ... "NO EXISTE (o es privado)"`, que aquí es **falso en las dos ramas**:
> el repo existe y no es privado. **P16 confunde TRES estados en una rama**: *no existe*, *es
> privado* y *está vacío*. Corregir P16 añadiendo la distinción por conteo de refs + `size`.
>
> **Discriminador, gratis y decisivo: `size == 0` y `created_at == pushed_at` (al segundo).**
> Taxonomía completa de estados que esta KB ya sabe distinguir, ahora con el quinto:
>
> | Estado | API | `size` | refs | `raw` |
> |--------|-----|-------:|-----:|-------|
> | vivo | presente | >0 | >0 | 200 |
> | dormido | presente | >0 | >0 | 200 |
> | **archivado** | presente, `archived=true` | >0 | >0 | 200 |
> | **renombrado** | **422** en el slug viejo | — | >0 (redirección) | **200** |
> | 🆕 **vacío** | **presente**, `archived=false` | **0** | **0** | **404** |
> | borrado | 422 / NOT_FOUND | — | — | 404 |
>
> **Aplicar en todas las industrias de la rotación:** un `size: 0` en una fila publicada es una
> fila que promete un codebase inexistente, y pasa todos los controles actuales menos este.

---

## 🆕 PASE 5 (2026-11-21) — dos activos fundacionales nuevos y una práctica de descarte que hay que revisar

### Activos incorporados

| Repo | Licencia (leída) | Capa | Por qué es fundacional | Stars | Push |
|---|---|---|---|---:|---|
| [AI4CharityPL/kancelaria-lex](https://github.com/AI4CharityPL/kancelaria-lex) | **MIT** (1.069 B) | Expediente local + verificación de cita | **Es la primera implementación de referencia, con licencia permisiva, de las DOS exigencias que esta KB declara no negociables a la vez**: (a) **soberanía del dato impuesta por arquitectura** — 4 segmentos Docker, 3 con `internal: true`, sin ruta a la pasarela, no una promesa de README; y (b) **integridad de cita por construcción** — el código reconstruye el texto desde el documento fuente y compara **carácter a carácter**, de modo que una cita fabricada no sobrevive al verificador. Declara **0 citas inconsistentes con la fuente en todas las corridas** y >80% de precisión, contra el **17–34%** de fabricación medido en herramientas comerciales. | 60 | 2026-08-23 |
| [meta-models/legal-agent-workshop](https://github.com/meta-models/legal-agent-workshop) | **MIT** | Enablement / arquitectura de verificación | **La capa de verificación como código de formación, no como diagrama.** El kit construye el agente y luego **los dos controles que corren FUERA del control del agente** (checklist contra la verdad de base del expediente + reglas del memo), más rechazos, escalado, liberación de evidencia nueva, reanudación y **firma del abogado**. Es el patrón que `compose/patterns.md` describe en P2/P8/P10, en forma ejecutable y con caso de trabajo. | 73 | 2026-11-06 |

### 🧮 Revisión de práctica: `NOASSERTION` **no** es «sin licencia»

Este pase encontró **dos** repos que GitHub clasifica como `NOASSERTION` y que, leídos, son
**perfectamente adoptables**:

| Repo | Bytes de LICENSE | Banda | Lectura real | ¿Adoptable? |
|---|---:|---|---|---|
| [mayan-edms/Mayan-EDMS](https://github.com/mayan-edms/Mayan-EDMS) | **586** | muy por debajo de Apache (11.300–11.400) ⇒ **puntero** | puntero **Apache-2.0** genuino | ✅ sí (⚠️ espejo, 🪦 6 meses sin push) |
| [OpenSignLabs/OpenSign](https://github.com/OpenSignLabs/OpenSign) | **35.051** | por encima de AGPL (~34.500) ⇒ **compuesta** | **AGPL-3.0** + carve-out de `apps/OpenSignServer/cloud/customRoute` + terceros | ⚠️ sí para despliegue interno; no para SaaS cerrado |

⇒ **Regla, y corrige una práctica de esta KB:** `NOASSERTION` significa «el clasificador de GitHub
no pudo», no «no hay licencia». **Nunca se descarta una fila por `NOASSERTION` sin abrir el
fichero**; los bytes dicen de antemano qué se va a encontrar (puntero por debajo de la banda,
compuesta por encima). El descarte legítimo es **la ausencia del fichero**, que es otra medición:
`raw` devuelve 404 en `LICENSE`, `LICENSE.md`, `LICENSE.txt`, `LICENCE` y `COPYING`, en `HEAD`,
`main` y `master`.

---

## 🆕 PASE 6 (2026-11-21) — la capa que faltaba no faltaba: **fuentes legales oficiales de LATAM**

Este fichero declaraba desde el pase 1 que *«el corpus permisivo es más escaso que el código
permisivo»* y que para LATAM no había **nada**. La segunda mitad de esa frase es falsa. Cuatro
servidores MCP, todos permisivos, todos sobre **fuentes oficiales de Estado**, licencia leída byte
a byte:

| Repo | Rama | Licencia (leída) | Descripción | Stars | Último commit |
|------|------|------------------|-------------|-------|---------------|
| 🟢 [matematicsolutions/br-eli-mcp](https://github.com/matematicsolutions/br-eli-mcp) | HEAD | Apache-2.0 (11.358 B) | 🇧🇷 **La base fundacional de la capa.** 8 APIs de datos abiertos **sin clave ni registro**: Câmara (proyectos federales), Congresso (normas promulgadas + **publicación en Diário Oficial** + histórico de enmiendas), `normas.leg.br` (texto a nivel de **artículo**), **DataJud/CNJ** (metadatos procesales, no texto), **STJ** (íntegro + ementas desde may-2022), **CARF** (fiscal federal, sólo por número), **TST** (íntegro, búsqueda libre + número CNJ), **TCU**. Declara citas verificables y **no hace scraping del HTML de Planalto** — es decir, se apoya en API, no en maquetación. | 4 | n/d ⚠️ |
| 🟢 [mazulo/leis-mcp](https://github.com/mazulo/leis-mcp) | HEAD | MIT (1.071 B) | 🇧🇷 **1.218.990 normas** brasileñas (CF, CLT, CDC, Código Civil, LGPD…) citando fuente oficial (`normas.leg.br`, LexML) y emitiendo **avisos de revogação**; valida vigencia contra normas.leg.br y datos abiertos del Senado. ⚠️ Dos límites declarados por el propio README: el texto convertido puede traer errores de conversión/OCR y **no sustituye la publicación en el Diário Oficial**; la búsqueda sin norma concreta sólo cubre lo ya cacheado. Lee de `ctresb/leis`. | **71** | n/d ⚠️ |
| 🟢 [ivancaron/jurismcp](https://github.com/ivancaron/jurismcp) | HEAD | MIT (1.078 B) | 🇧🇷 **La mitad jurisprudencial.** Portales judiciales oficiales: STJ (POST directo), STF y TST (navegador headless), TJES (REST pública), **LexML** (federado, resuelve `urn:lex`), **BNP/CNJ** (`pangeabnp.pdpj.jus.br`, registro de precedentes), TNU y TRF4 (formularios eproc). Marca Jurisprudencias.ai como **agregador de terceros, no portal oficial**, y lo deja opt-in. ⚠️ El headless/scraping es frágil ante rediseños: es la pieza a endurecer. | 2 | n/d ⚠️ |
| 🟢 [BEG-lag/mcp-dof](https://github.com/BEG-lag/mcp-dof) | HEAD | MIT (1.082 B) | 🇲🇽 **El primer activo mexicano de fuentes oficiales de esta KB.** **Diario Oficial de la Federación** sobre la **API oficial SIDOF** (`sidof.segob.gob.mx`): ediciones diarias, texto íntegro de decretos, búsqueda por título, indicadores FIX/UDIS/TIIE. Python 3.12+. ⚠️ **La API oficial no está documentada**: los endpoints (`/notas/{fecha}`, `/notas/nota/{id}`, `/indicadores/...`) se mapearon por sondeo manual ⇒ deuda de mantenimiento real, y a la vez **el patrón reutilizable** para los boletines oficiales de AR/CL/CO/PE. | **0** | n/d ⚠️ |

### Por qué esta capa cambia la propuesta, no sólo la tabla

1. **Pasa de «construir» a «extender».** P12 pedía 4–8 semanas para *el primer* MCP oficial LATAM.
   Ya hay cuatro: el trabajo es endurecer `jurismcp` (headless → API donde exista), ampliar
   cobertura a tribunales estatales y replicar `mcp-dof` en los otros cuatro países.
2. **La pieza de citación defendible ya existe en portugués y castellano.** `leis-mcp` emite
   avisos de revogação y `br-eli-mcp` arrastra la publicación en DOU: es *provenance*, que es
   exactamente lo que la obligación de verificar citas exige en las tres regiones.
3. **El hueco real queda acotado a cuatro países:** **Argentina, Chile, Colombia y Perú**. Es un
   hueco de cuatro jurisdicciones, no de una región — y el de Perú es el más vendible, porque allí
   los *human gates* son **reglamentarios** (Ley 31814 + reglamento vigente 22-ene-2026), no buena
   práctica.

### 🧮 Banda CC0 confirmada por triplicado

`awesome-mcp-brasil` **7.048 B** = `chen-friedman/awesome-legaltech` **7.048 B** =
`General-Legal/legal-templates` **7.048 B**. Tres repos sin relación, idéntico byte a byte ⇒ la
banda CC0-1.0 del checksum 932-G1 es **exacta**, no aproximada. Las bandas MIT (1.062–1.093 B en
7 lecturas) y Apache-2.0 (11.314–11.358 B) tienen dispersión por la línea de copyright; CC0 no la
tiene porque **no lleva titular**. Útil: en CC0, cualquier desvío del 7.048 significa fichero
modificado.


## 🔴 PASE 7 (2026-11-22) — **LA CAPA DE EVALUACIÓN DE ESTA KB ESTABA MAL ATRIBUIDA DESDE EL PRIMER PASE**

Esta KB cita **LegalBench** en tres ficheros (`intel/market.md`, `intel/trends.md`,
`repos/trending.md`) como su base de evaluación en inglés, y los pases 3 y 4 lo registraron en el
histórico de rotación como **«LegalBench (MIT, ~1.8k★, 162 tareas, Stanford)»**.

**No tenía fila. No tenía URL. Y por tanto nunca pasó por el barrido de URLs ni por la lectura de
licencia** — es el modo de fallo `G-L7` que esta misma KB documentó («un slug citado sin URL no
pasa por el barrido»), aplicado al activo del que cuelga todo el argumento de evaluación.

Medido hoy, por los dos canales:

| Afirmación publicada por esta KB | Medición de hoy (2026-11-22) |
|---|---|
| Licencia **MIT** | 🔴 **FALSO.** `LICENSE`, `LICENSE.md`, `LICENSE.txt`, `LICENCE`, `COPYING` → **404 los cinco**. SPDX de la API: **`NOASSERTION`**. |
| `~1.8k★` | 🔴 **663★** medidas |
| `162 tareas` | ✅ **162** — lo único correcto |
| «Stanford» | ⚠️ El repo canónico es **`HazyResearch/legalbench`**; `stanford-crfm/legalbench` da **422** |

### 🧭 G-L15 / CANAL 5 — EN UN REPO DE **DATOS**, LA LICENCIA NO ESTÁ EN EL REPO: ESTÁ **POR ÍTEM**

El `README` de LegalBench no omite la licencia por descuido. **Dice explícitamente dónde está:**

> *«LegalBench is a mix of created and transformed datasets. We ask that you follow the license of
> the dataset creator. Please see the task page for a list of tasks and licenses.»*

Eso **no es una concesión de derechos, es una instrucción de enumerar**. Así que se enumeró: se
leyó la línea `**License**:` de **las 162 tareas**.

| Licencia de la tarea | Tareas | ¿Uso comercial? |
|---|---|---|
| CC BY 4.0 | **124** | ✅ sí, con atribución |
| MIT | 4 | ✅ sí |
| CC BY-SA 4.0 | 2 | ⚠️ sí, pero **share-alike** sobre el derivado |
| CC BY-NC-SA 4.0 | 16 | 🔴 **no** |
| «Creative Commons Attribution-NonCommercial License» | 9 | 🔴 **no** |
| CC BY-NC 4.0 | 4 | 🔴 **no** |
| CC BY-NC 3.0 | 1 | 🔴 **no** |
| Sin línea de licencia | 2 | 🔴 **no** (sin concesión expresa) |

**30 tareas son NonCommercial y 2 no tienen concesión: 32 de 162 (19,8%) no son utilizables en un
entregable comercial.** Las 130 restantes sí.

Las familias NC están **agrupadas por prefijo**, que es lo que hace la exclusión barata y auditable:

```
# Excluir de cualquier corrida que sustente un entregable de cliente (32 tareas):
learned_hands_*            # 16 · CC BY-NC-SA 4.0
opp115_*                   #  9 · CC BY-NC
textualism_tool_*          #  2 · CC BY-NC 4.0
canada_tax_court_outcomes  #  1 · CC BY-NC 4.0
consumer_contracts_qa      #  1 · CC BY-NC 4.0
privacy_policy_entailment  #  1 · CC BY-NC 3.0
abercrombie, rule_qa       #  2 · sin línea de licencia
```

> **Y el propio repo lo anticipó**: incluye `UsingLegalBench.ipynb`, descrito en el README como
> *«an example of how to select tasks based on license information»*. El filtro por licencia **es
> una función del dataset**, no un parche nuestro. Lo que faltaba no era la herramienta: era que
> alguien la usara antes de escribir «MIT» en una KB.

**La regla, para las doce industrias:** cuando la fila es un **dataset o un corpus**, la licencia
tiene una quinta ubicación posible —**dentro del árbol de datos, una por ítem**— y la respuesta a
nivel de repo puede ser legítimamente *«depende de cada ítem»*. Ese `NOASSERTION` **no es un
clasificador que falla**, es la respuesta correcta. Enumerar es obligatorio, y es barato: 162
`curl` a `raw.githubusercontent.com` y un `grep`. Receta ejecutable en `compose/patterns.md`, `P26`.

### ✅ Y la sustitución permisiva existe, la publica el líder comercial, y lleva seis meses fuera

| Repo | Rama | Licencia (leída) | Descripción | Stars | Último commit |
|---|---|---|---|---|---|
| [harveyai/harvey-labs](https://github.com/harveyai/harvey-labs) | `main` | **MIT (1.067 B)** | 🆕 **Harvey LAB — «Legal Agent Benchmark»: el banco de pruebas de agentes legales que publica Harvey, la empresa de 11.000 M USD contra la que esta KB se posiciona, y lo publica en MIT a nivel de repositorio.** No es sólo un dataset: son **2.010 tareas** sobre **24 áreas de práctica + contratación in-house** (instrucciones, documentos y **rúbricas**) **más un harness de ejecución** con adaptadores de modelo (Anthropic, OpenAI, Google, Meta, xAI, Mistral opcional), *sandbox*, *grader* por rúbrica con juez LLM, informes y *sweeps*. Se instala como librería (`lab-core`, wheel por release). | **1.668** | **2026-11-12** |
| [HazyResearch/legalbench](https://github.com/HazyResearch/legalbench) | `main` | 🔴 **NOASSERTION — y es correcto**: sin fichero de licencia (5/5 → 404). Licencia **por tarea**: 124 CC BY 4.0 · 4 MIT · 2 CC BY-SA · **30 NC** · 2 sin concesión | Benchmark de razonamiento jurídico en modelos fundacionales, **162 tareas**. Sigue siendo la referencia académica de la industria y se mantiene en esta KB **como corpus**, pero **sólo utilizable sobre el subconjunto de 130 tareas filtrado por licencia** (ver arriba). **No es MIT y nunca lo fue.** | 663 | 2026-03-30 |

### 🔗 Cierre de dependencias aplicado a `harvey-labs` (regla de la KB de *gaming*, `channel 4`)

Se resolvió cada dependencia que el repo declara, porque un proyecto no es más libre que la menos
libre de las que te manda instalar:

- **`pyproject.toml`** — 12 dependencias declaradas, **todas permisivas**: `pdfplumber`,
  `markitdown`, `openpyxl`, `python-pptx` (MIT), `httpx`, `pandas`, `seaborn` (BSD), `anthropic`,
  `openai`, `google-genai` (MIT/Apache-2.0), `matplotlib` (PSF-like), `mistralai` (opcional).
- **🟡 Y una que no está en `pyproject.toml`**: el README exige la **CLI `pandoc` ≥ 3.5** para
  puntuar salidas `.docx`. **`jgm/pandoc` es GPL-2.0.** Declarada **sólo en prosa y en un
  comentario**, exactamente la signatura que predice la regla.
- **Y aquí la distinción que importa, porque cambia la conclusión:** `lab_core/sandbox/install_pandoc.sh`
  **descarga** el binario de pandoc 3.11 desde el release oficial (con verificación SHA-256) y lo
  instala en `/usr/local/bin` **en tiempo de instalación**. El repositorio **no redistribuye código
  GPL**, así que `harvey-labs` es MIT limpio. ⚠️ **Lo que sí redistribuye GPL-2.0 es la imagen de
  contenedor que Globant construya con pandoc dentro**, y esa imagen arrastra la obligación de
  oferta de fuentes. Mitigación trivial: pandoc sólo hace falta para puntuar `.docx`; una corrida
  que evalúe texto o `.xlsx`/`.pptx` no lo carga.
- ⚖️ **Sesgo declarado, y hay que decirlo al cliente:** `LawNext` (mayo-2026) observó que LAB es
  *«un benchmark construido por un participante del mercado»* — las tareas y las rúbricas definen
  «buen trabajo legal» según el equipo de Harvey. Se usa como **banco común de comparación**, no
  como definición neutral de calidad. Por eso **conviven** en esta KB con `legalbench` (académico,
  filtrado) y `thunlp/CAIL` (chino): tres definiciones de la tarea, no una.

> 📈 **Y la curva de tamaño es medible, lo que la vuelve un indicador y no una anécdota:**
> **>1.200** tareas al lanzamiento (mayo-2026) → **1.749** (leaderboard de Mercor) → **2.010** hoy.
> Un benchmark que crece un 67% en seis meses es un **compromiso sostenido**, no un lanzamiento de
> marketing. Esta KB lo había perdido durante **seis pases**: se publicó en mayo y nadie lo citó.

---

## 🆕 PASE 8 (2026-11-22) — **LA CAPA DE ESTÁNDARES DEL NEGOCIO JURÍDICO**, y una de las tres es MIT

Esta KB tenía la capa de **corpus** (jurisprudencia, legislación, benchmarks) y la capa de
**parsing**. No tenía la capa de **estándares de datos del negocio**: los formatos y taxonomías con
los que un despacho y su cliente intercambian expedientes y facturas. Son tres, y su estado de
apertura es radicalmente distinto:

| Estándar | Qué normaliza | Quién lo mantiene | Estado open source, medido 2026-11-22 |
|---|---|---|---|
| **SALI LMSS** | **Taxonomía de materia**: área de derecho, tipo de asunto, industria, rol, >18.000 etiquetas con IRI única | SALI Alliance™ | ✅ **MIT, en GitHub, 92★** — ver fila abajo |
| **LEDES 1998B** | **Factura legal**: ASCII delimitado por `\|`, 24 campos | LEDES Oversight Committee | ⚠️ Especificación abierta, **implementaciones casi inexistentes**: `total_count=6` para `LEDES legal billing`. Documentación del formato revisada por última vez en 2014 |
| **UTBMS** | **Códigos de tarea y actividad** que lleva cada línea de la factura | UTBMS / ABA‑ACCA | 🔴 **`total_count = 0`**. El codelist que valida toda factura legal **no tiene ninguna implementación open source**. `billing-lint` valida contra él, pero embebe su propia copia |

> 🔑 **La lectura que importa:** los tres son estándares *abiertos* y sólo uno es *software* abierto.
> Esta KB venía midiendo la apertura de **repos**; aquí la unidad que decide si un entregable es
> interoperable es el **estándar**, y un estándar puede estar publicado y aun así no tener con qué
> ejecutarlo. **Especificación abierta ≠ implementación disponible**, y la distancia entre las dos
> es exactamente el trabajo que se factura.

### Activo fundacional nuevo

| Repo | Licencia (leída) | Región | Qué aporta | Stars | Último commit |
|---|---|---|---|---|---|
| [sali-legal/LMSS](https://github.com/sali-legal/LMSS) | **MIT (1.073 B, © 2022 SALI Alliance™)** | Global | **La ontología de materia del sector, en abierto y permisiva.** `LMSS.owl`, XML/OWL, **más de 18.000 etiquetas**, cada una con su IRI. Esos mismos IRI son los identificadores del **SALI API standard** (`sali-legal/api`, `SALI_API.yml`), de modo que es a la vez taxonomía y contrato de interfaz. 31 refs. | 92 | 2026-03-10 |

**Por qué entra en `foundations` y no en `agents`:** no hace nada por sí sola. Es la pieza que hace
que *expediente*, *factura*, *panel de despachos* y *analítica de gasto* hablen del mismo asunto —
el equivalente funcional a lo que un esquema de códigos es en salud o en finanzas. Sin ella, cada
integración de facturación legal reinventa su propia tabla de materias y **ninguna cruza con la del
cliente**. Con ella, el eje por el que se agrega el gasto legal es un identificador estable y
público, y eso es precondición de cualquier analítica vendible.

### 🧮 Confirmaciones del checksum de licencias (932-G1) en este pase — 11 lecturas, 11 aciertos de banda

- **Banda MIT (≈1.056–1.084 B), 7 lecturas:** `sali-legal/LMSS` 1.073 · `billcheck` 1.080 ·
  `aderant-legal-billing` 1.071 · `billing-lint` 1.070 · `claude-court-deadline-reasoning` 1.067 ·
  `mycase-mcp` 1.065 · `lawyered-matter-tracker` 1.056 B.
- **Banda Apache-2.0 (≈11.284–11.454 B), 3 lecturas:** `killbill` 11.357 · `FOSSBilling` 11.454 ·
  `OpenLawOffice` 11.350 B (`LICENSE.txt`, con BOM inicial).
- **Banda AGPL-3.0, 3 lecturas y el dato más limpio del pase:** `kimai`, `deedbox-app` y
  `legal-deadline-calculator` miden **34.523 B exactos, los tres**, en repos sin relación entre sí.
  La banda AGPL no es un intervalo: es **una constante**, porque nadie edita ese texto.

### 🔁 `NOASSERTION` — tercera confirmación consecutiva, y el modo de fallo es nuevo

`InvoicePlane/InvoicePlane` (3.290★): GitHub dice `NOASSERTION`. La regla asimétrica de bandas
predijo **composite** antes de abrir el fichero (5.087 B, muy por encima de la banda MIT). Al
leerlo, la causa es específica y no estaba catalogada: **el fichero abre con un aviso de marca**
—restricciones de uso del nombre y el logotipo «InvoicePlane»— y sólo después, bajo el encabezado
`License for InvoicePlane`, viene el texto **MIT íntegro** (© 2012‑2014 InvoicePlane.com).

> **Modo de fallo: el clasificador lee el principio del fichero.** Un `LICENSE` que antepone marca,
> atribución o aviso de terceros al texto de la licencia se clasifica como `NOASSERTION` **aunque la
> concesión sea impecable**. Las restricciones de marca **no son restricciones de código**: no se
> puede redistribuir *bajo el nombre* InvoicePlane, y se puede hacer todo lo demás que MIT permite.
> Tercer pase consecutivo en que `NOASSERTION` resulta ser una licencia utilizable.

---

## 🆕 PASE 9 (2026-11-25) — **la capa de conformidad de firma**, y es la que tiene los mejores activos permisivos de toda la KB

Esta KB tenía el **producto** de firma electrónica (`OpenSign`, AGPL-3.0 compuesta) y no tenía la
capa de **conformidad**: la que decide si una firma es válida ante un tribunal europeo. Censo previo:
`PAdES` **0 menciones**, `eIDAS` **0 menciones**, `pyHanko` **0 menciones**. Los dos activos que
siguen son, por estrellas, licencia y madurez, **de los más fuertes que esta KB ha incorporado**.

| Repo | Rama | Licencia (leída) | Descripción | Stars | Último commit |
|------|------|------------------|-------------|-------|---------------|
| [MatthiasValvekens/pyHanko](https://github.com/MatthiasValvekens/pyHanko) | HEAD | **MIT (1.080 B)** | **El mejor activo de este pase y uno de los mejores de la KB: firma y sellado de PDF en Python, con los perfiles avanzados (PAdES) que la UE exige para la firma cualificada.** Firma, sella, estampa, **y valida**. 121 forks, creado 2020-08-06, **commit de hace dos días**: seis años de continuidad. MIT íntegro ⇒ Globant puede empotrarlo en un entregable cerrado. **Es el cimiento permisivo de cualquier flujo de firma legal, y la KB no lo tenía.** | **807** | 2026-11-23 |
| [esig/dss](https://github.com/esig/dss) | HEAD | LGPL-2.1 (26.530 B) | **La implementación de referencia de la propia Comisión Europea.** El README lo declara: *«This is the official repository for project DSS»*, alojado en los Digital Building Blocks de la CE y publicado en Maven Central bajo el grupo **`eu.europa.ec.joinup.sd-dss`**. Crea, extiende y **valida** firmas electrónicas avanzadas (PAdES, XAdES, CAdES, ASiC) contra las listas de confianza de la UE. 417 forks, Java. ⚠️ **LGPL-2.1: copyleft DÉBIL** — se puede enlazar como biblioteca desde un producto cerrado; lo que debe permanecer libre son las modificaciones **a DSS mismo**. Para un entregable comercial es la diferencia entre viable e inviable, y es **la única autoridad normativa** de esta capa. | **1.051** | 2026-11-04 |

> 🔑 **Por qué esta capa importa más de lo que parece, y es un argumento de venta en EMEA:** el
> entregable de un flujo legal automatizado casi siempre termina en **un documento firmado**. Si la
> firma no es válida, nada de lo anterior cuenta. Y en la UE la validez no es una opinión: es un
> perfil técnico (PAdES) contra una lista de confianza. **`pyHanko` lo produce y `esig/dss` lo
> valida con la autoridad del regulador** — y las dos licencias permiten construir producto encima.

## 🆕 PASE 9 — soporte de litigio: los artefactos que el plano de e-discovery sí tiene

El pase 2 cerró «e-discovery» con un activo. Estos son los artefactos **dentro** del plano, que
nunca se consultaron (ver `G-L18` en `agents/top.md`):

| Repo | Rama | Licencia (leída) | Descripción | Stars | Último commit |
|------|------|------------------|-------------|-------|---------------|
| [frisk55frisk/loadfile-tool](https://github.com/frisk55frisk/loadfile-tool) | HEAD | **MIT (1.078 B)** | **El único activo permisivo de la categoría de *load file*, y es la pieza de interoperabilidad del e-discovery.** CLI que **valida, convierte e inspecciona** `Concordance DAT`, `OPT`, `LFP` y `DII` — los formatos con los que las plataformas de revisión se intercambian producciones documentales. Sin esto, mover una producción entre proveedores es trabajo manual facturable. ⚠️ **0★, 2 refs, creado 2026-03-31**: la categoría es nueva y el activo es un cimiento, no un producto. **Y 0★ es exactamente por qué ningún filtro por estrellas lo encontraría nunca** (`G-L10`). | 0 | 2026-03-31 |
| [wikkiewikkie/Marisol](https://github.com/wikkiewikkie/Marisol) | HEAD | **MIT (1.075 B)** | Biblioteca Python para **numeración Bates, estampado de texto y redacción** de PDF: las tres operaciones que convierten un documento en **prueba producible**. La numeración Bates es el identificador único por página con el que todo litigio estadounidense cita documentos. ⚠️ **Dormante: sin commits desde 2023-08-28** (16 refs, 4 forks). Se publica **como referencia de API y punto de partida para forkear**, no como dependencia viva — y por la regla `G-L14` de esta KB, dormancia y utilidad son ejes distintos. | 18 | 2023-08-28 |

> ⚠️ **Lectura honesta de esta tabla:** son **dos** filas, no cinco. La capa de artefactos de
> e-discovery **existe** y era invisible para esta KB, pero es **joven y poco poblada en lo
> permisivo**: lo maduro de este plano es copyleft (`raiopdf` GPL-3.0, `legion-pdf` AGPL-3.0,
> `doc_redaction` AGPL-3.0) o propietario (Relativity, Everlaw, Reveal). **Menos filas reales que
> rellenas.**

## 🆕 PASE 9 — **T29: la puerta de salida de la matriz T28, y es la *capa de estándares***

El pase 8 publicó `T28`: de las tres propiedades **{específico del sector, maduro, permisivo}** se
pueden tener **dos**, nunca las tres. Este pase encontró el contraejemplo, y tiene una causa
estructural que lo convierte en regla y no en excepción:

| Activo | Específico | Maduro | Permisivo | ¿Qué es? |
|---|---|---|---|---|
| `pyHanko` | ✅ del **artefacto** (PDF firmado PAdES) | ✅ 6 años, 807★, 121 forks | ✅ MIT | implementación de **estándar** |
| `esig/dss` | ✅ del **artefacto** (firma UE) | ✅ 11 años, 1.051★, 417 forks | 🟡 LGPL débil | implementación de **estándar** |
| `loadfile-tool` | ✅ del **artefacto** (Concordance DAT) | ❌ 8 meses | ✅ MIT | implementación de **estándar** |
| `billcheck` (pase 8) | ✅ del **artefacto** (LEDES 1998B) | ❌ 6 días al hallarse | ✅ MIT | implementación de **estándar** |

> 🔑 **La causa:** una implementación de estándar se publica permisiva **porque su valor es la
> interoperabilidad, no el flujo de trabajo**. Quien implementa PAdES o LEDES quiere que todo el
> mundo lo use; quien construye un despacho entero quiere capturarlo, y elige AGPL. **Por eso el
> plano de estándares escapa a `T28` y el plano de producto no.**
>
> **Regla de arquitectura, y aplica a las doce industrias:** *adoptar la implementación del
> **estándar**, construir el **flujo**.* No forkear el producto copyleft del sector —que es la
> opción que parece ahorrar trabajo y cierra la puerta al entregable comercial— sino montar la
> semántica propia sobre el parser/validador permisivo del formato. Comprobar en las otras once:
> `HL7`/`FHIR` (salud), `ISO 20022` (financiero), `IEC 61850`/`CIM` (energía), `OpenTravel`/`NDC`
> (viajes), `GS1`/`EDIFACT` (retail).

---

## 🆕 PASE 10 (2026-11-25) — **la norma como dato**: Akoma Ntoso, ELI/CELLAR y la ley como código

La capa que esta KB no tenía en ningún fichero: **el texto normativo mismo**, estructurado,
versionado y citable. Censo de entrada: `Akoma Ntoso` 0 · `legislative` 0 · `bill tracking` 0 ·
`parliament` 0 · `regulatory change` 0 · `obligations register` 0 ocurrencias en 7.429 líneas.

### El estándar y su tooling — y aquí **lo permisivo es la excepción**

| Repo | Licencia (leída) | Lenguaje / rol | Descripción | ★ | Último commit |
|---|---|---|---|---|---|
| [oasis-open/legaldocml-akomantoso](https://github.com/oasis-open/legaldocml-akomantoso) | **CC-BY-2.0 (12.545 B)** | XSD normativo | El esquema OASIS LegalDocML. ⚠️ **Documento con licencia Creative Commons, no código**: se implementa, no se enlaza | 87 | 2022-06-02 |
| [laws-africa/bluebell](https://github.com/laws-africa/bluebell) | GPL-3.0 (35.149 B) | Python · parser | Parser AN3 genérico (`act`, `bill`, `debate`, `doc`); garantiza salida **estructuralmente válida** con cualquier entrada | 23 | 2026-07-13 |
| [laws-africa/cobalt](https://github.com/laws-africa/cobalt) | LGPL-3.0 (*stub* 633 B) | Python · lib | Lectura/validación AN 3.0 (esquema estricto o relajado) operando sobre el XML | 29 | 2026-06-18 |
| [laws-africa/slaw](https://github.com/laws-africa/slaw) | **MIT (1.067 B)** | Ruby · parser | ⚠️ **ARCHIVADO** 2022-06-28. **El único permisivo del stack**: referencia de API y base de fork | 28 | 2022-06-28 |
| [bungenix/akomantoso-lib](https://github.com/bungenix/akomantoso-lib) | Apache-2.0 (10.358 B) | Java · JAXB | *Binding* Java generado desde el XSD AN 3.0. ⚠️ **dormante 9,4 años** | 15 | 2017-06-29 |
| [TBI-AI-Incubator/codify](https://github.com/TBI-AI-Incubator/codify) | **Apache-2.0 (11.358 B)** | Python ≥3.12 | PDF/texto/XML → Akoma Ntoso: adquisición, transcripción, **estructuración por anclas**, recuperación y comparación. Commit **de hoy**, creado 2026-09-18 | 15 | 2026-11-25 |

> ⚠️ **`cobalt` e `indigo` traen un `LICENSE` de 633 B que NO es la licencia:** es un *stub* de
> remisión («this program is free software… under the terms of the GNU Lesser General Public…»).
> El texto íntegro de la LGPL no está en esa ruta. `search/repositories` devuelve `NOASSERTION`
> para los dos, **y el clasificador tiene razón**: el fichero no contiene una licencia completa.
> Para un entregable comercial eso no es «sin licencia», es **LGPL declarada sin texto adjunto** —
> hay que resolverlo con el mantenedor antes de enlazar.

### Ley como código — y el mejor activo permisivo específico de toda esta KB

| Repo | Licencia (leída) | Descripción | ★ | Forks | Último commit |
|---|---|---|---|---|---|
| [CatalaLang/catala](https://github.com/CatalaLang/catala) | **Apache-2.0 (11.358 B)** | **Lenguaje para especificar legislación** en *literate programming*: el código se anota contra el texto legal línea a línea, y su *default logic* expresa **la excepción** —la forma nativa de la norma jurídica—. Origen de investigación (INRIA) | **2.453** | 124 | 2026-11-23 |
| [openfisca/openfisca-core](https://github.com/openfisca/openfisca-core) | AGPL-3.0 (34.523 B) | Motor Python que ejecuta legislación socio-fiscal como código. Catalogado en el **EU OSS Catalogue**. 12 años | 252 | 100 | 2026-11-24 |
| [PolicyEngine/policyengine-us](https://github.com/PolicyEngine/policyengine-us) | AGPL-3.0 (**34.519 B**) | Modelo estadounidense sobre OpenFisca | 178 | 224 | 2026-11-24 |
| [BetterRules/openfisca-aotearoa](https://github.com/BetterRules/openfisca-aotearoa) | AGPL-3.0 (**34.519 B**) | **Legislación de Nueva Zelanda como código** — la referencia *rules as code* de APAC. ⚠️ dormante desde 2025-03-13 | 45 | 23 | 2025-03-13 |
| [openfisca/country-template](https://github.com/openfisca/country-template) | AGPL-3.0 (declarada; **sin fichero en 6 rutas**) | La plantilla para **crear el modelo de un país nuevo**. Es el punto de partida del hueco LATAM de abajo | 44 | 20 | 2026-11-23 |

> 🔴 **Aviso AGPL-3.0 — y aquí muerde más que en otras capas.** Las cuatro filas de OpenFisca son
> **copyleft de red**: si el motor de reglas se expone como servicio al cliente, la obligación de
> fuente alcanza al servicio. **Catala (Apache-2.0) es la única base de esta capa empotrable en un
> entregable cerrado**, y además es la más madura. Es una coincidencia afortunada y poco frecuente
> en esta KB: ver `T33` en `repos/trending.md` para la causa.

### Corpus legislativo abierto — por región, y con la licencia del *dato* separada de la del *código*

| Repo | Licencia (leída) | Región | Qué contiene | ★ |
|---|---|---|---|---|
| [unitedstates/congress](https://github.com/unitedstates/congress) | **CC0-1.0 (7.048 B)** | North America | Congreso federal 🇺🇸. **CC0 = dominio público sin atribución exigible** | 1.071 |
| [openstates/people](https://github.com/openstates/people) | **CC0-1.0 (7.048 B)** | North America | Legisladores y cargos de los 50 estados, **en CC0 aunque el código del scraper sea GPL-3.0** | 162 |
| [usgpo/bulk-data](https://github.com/usgpo/bulk-data) | 🔴 **SIN LICENCIA** (6 × 404) | North America | Volcados del **GPO**. 387★ sin fichero de licencia: obra del gobierno de EE. UU. es presunción jurídica, **no un grant escrito** | 387 |
| [SenatoDellaRepubblica/AkomaNtosoBulkData](https://github.com/SenatoDellaRepubblica/AkomaNtosoBulkData) | CC-BY-4.0 (declarada; **sin fichero en 6 rutas**) | EMEA · Italia | **Akoma Ntoso oficial del Senado italiano.** Repo de 2016 con commit **de hoy**: el corpus AN oficial más longevo y más vivo | 42 |
| [maastrichtlawtech/cellar-extractor](https://github.com/maastrichtlawtech/cellar-extractor) | Apache-2.0 (11.357 B) | EMEA · UE | Metadatos de jurisprudencia de **CELLAR** por SPARQL, enriquecidos | 8 |
| [seljaseppala/eu_corpus_compiler](https://github.com/seljaseppala/eu_corpus_compiler) | GPL-3.0 (35.149 B) | EMEA · UE | IDs de CELLAR por SPARQL + descarga XML/HTML. ⚠️ dormante 2021-12-03 | 19 |
| [step21/eurlex](https://github.com/step21/eurlex) | AGPL-3.0 (34.523 B) | EMEA · UE | Cliente Python de Cellar (deriva del paquete R `eurlex`) | 14 |
| [lexml/lexml-parser-projeto-lei](https://github.com/lexml/lexml-parser-projeto-lei) | GPL-2.0 (**18.033 B**) | LATAM · Brasil | **Parser oficial del Senado Federal** de proyectos de ley. Repo de 2013 con commit de hace 8 días | 20 |
| [silegis-mg/editor-articulacao](https://github.com/silegis-mg/editor-articulacao) | LGPL-3.0 (`COPYING` = GPL-3.0) | LATAM · Brasil | Editor de articulación de la **Asamblea Legislativa de Minas Gerais** | 18 |
| [CodeandoGuadalajara/dof-rag](https://github.com/CodeandoGuadalajara/dof-rag) | **MIT (1.077 B)** | LATAM · México | RAG sobre el **Diario Oficial de la Federación** | 25 |
| [cchew/lex-au](https://github.com/cchew/lex-au) | **MIT (1.067 B)** | APAC · Australia | Legislación federal australiana estructurada | 6 |

> 🔑 **El patrón de licencia de esta capa, y es útil:** en **tres** casos independientes
> (`openstates`, `unitedstates`, Senado italiano) **el dato se publica más permisivo que el
> código** — CC0 o CC-BY frente a GPL-3.0. ⇒ **El corpus legislativo abierto es, en general,
> adoptable aunque su tooling no lo sea.** Es la inversión exacta del «grant partido
> código/corpus» que esta KB documentó en el pase 3, donde el código era permisivo y el corpus
> CC-BY-NC-ND. **Las dos mitades hay que leerlas siempre por separado, en los dos sentidos.**

### 🔴 El hueco **real** de esta capa, medido y explicado: no hay un solo modelo *rules as code* de LATAM

| Consulta | `total_count` |
|---|---|
| `openfisca brasil` | **0** |
| `openfisca mexico` | **0** |
| `openfisca colombia` | **0** |
| `openfisca chile` | **0** |
| `legislacion como codigo` | **0** |
| `rules as code latam` | **0** |

Seis consultas, **cero resultados**. Existen modelos de país para Francia, EE. UU., Nueva Zelanda y
Senegal; **ninguno de ningún país de América Latina.** A diferencia del hueco de los pases 6 y 8,
**este no es un artefacto del vocabulario**: se consultó también en español (`legislacion como
codigo`) y con el nombre del motor, y sigue en cero. Y la causa no es técnica —el motor es agnóstico
y `openfisca/country-template` existe precisamente para arrancar un país nuevo— sino de **ausencia
de proyecto**: en Francia es un *commun numérique* mantenido con apoyo estatal, y en LATAM no hay
equivalente institucional que lo sostenga.

⚠️ **Y el aviso que lo acompaña, porque la oportunidad es más estrecha de lo que parece:** el motor
es **AGPL-3.0**, así que un modelo de país construido sobre él hereda copyleft de red. Un `openfisca-mx`
o `openfisca-br` es una **contribución a un bien común y una carta de presentación regional** —no un
activo propietario—. El entregable comercial se construye encima con **Catala (Apache-2.0)** o con
una reimplementación del motor. Receta en `compose/patterns.md` (`P38`).

## 🆕 PASE 11 (2026-11-25) — fundaciones del **plano acústico**: el audio de la audiencia como fuente primaria

> Esta capa no existía en la KB (`whisper` 0, `diariz` 0, `speech` 0, `audiencia` 0 antes de este
> pase). Es la capa **anterior** a todo lo que los pases 9 y 10 construyeron: sin acta no hay
> transcript, y sin transcript no hay `DepoIndex` ni análisis de contradicciones.
>
> Verificación: `search/repositories` (SPDX, ★, `archived`, `pushed_at`, forks) + lectura byte a byte
> del `LICENSE` en `raw` sobre `/HEAD/`. Todo medido el **2026-11-25**.

### Motores ASR — el espinazo permisivo (y aquí la madurez **no** cuesta licencia)

| Repo | Licencia (leída) | Descripción | Stars | Último commit |
|------|------------------|-------------|-------|---------------|
| [openai/whisper](https://github.com/openai/whisper) | MIT | El modelo y el código de referencia del sector, multilingüe. **MIT sin reservas, también en español.** La línea base contra la que se compara todo lo demás | **113.472** | 2026-08-31 |
| [ggml-org/whisper.cpp](https://github.com/ggml-org/whisper.cpp) | MIT | Inferencia en C/C++ sin Python ni GPU: el camino a un **equipo de sala sin red**. 6.352 forks | **55.504** | 2026-11-25 |
| [SYSTRAN/faster-whisper](https://github.com/SYSTRAN/faster-whisper) | MIT | Reimplementación sobre CTranslate2, varias veces más rápida con menos memoria. **El motor que casi todos los servidores de la tabla de agentes usan por debajo** | **27.003** | 2026-11-23 |
| [NVIDIA-NeMo/Speech](https://github.com/NVIDIA-NeMo/Speech) | **Apache-2.0 (11.357 B)** | Suite de voz de NVIDIA: ASR, diarización (incl. *Sortformer* en streaming) y alineación. ⚠️ **RENOMBRADO: `NVIDIA/NeMo` se partió por dominios y la voz vive aquí.** Las URL antiguas siguen sirviendo `git` pero **dan 422 en la API de búsqueda** | **18.787** | 2026-11-25 |
| [k2-fsa/sherpa-onnx](https://github.com/k2-fsa/sherpa-onnx) | **Apache-2.0 (11.358 B)** | ASR/TTS/diarización **sin red, en 10+ lenguajes de programación** y sobre Android, iOS, RISC-V y servidor. El candidato más serio para un *appliance* embarcado en sala | **16.223** | 2026-11-24 |
| [alphacep/vosk-api](https://github.com/alphacep/vosk-api) | Apache-2.0 | Reconocimiento offline con modelos compactos, **español incluido**, y vocabulario reconfigurable en caliente (útil para nombres de partes y peritos). ⚠️ `LICENSE` **no** está en la raíz (`raw` da 404); el SPDX lo da el clasificador | **15.285** | 2026-10-15 |
| [speechbrain/speechbrain](https://github.com/speechbrain/speechbrain) | Apache-2.0 | Toolkit completo de habla en PyTorch: ASR, verificación e **identificación de locutor**, realce de audio | **11.951** | 2026-10-14 |

### Diarización y alineación — *quién habló y en qué segundo*, que en lo jurídico **es el dato**

| Repo | Licencia (leída) | Descripción | Stars | Último commit |
|------|------------------|-------------|-------|---------------|
| [pyannote/pyannote-audio](https://github.com/pyannote/pyannote-audio) | MIT | El estándar de facto en diarización de locutor. ⚠️ **El código es MIT; los pesos `community-1` son CC-BY-4.0** (sólo atribución) — en este plano **la concesión del código y la del modelo son dos lecturas distintas** | **10.841** | 2026-11-24 |
| [m-bain/whisperX](https://github.com/m-bain/whisperX) | **BSD-2-Clause** | Whisper + *timestamps a nivel de palabra* + diarización. El `timestamp` por palabra es lo que permite **anclar una cita al segundo exacto del audio** | **25.661** | 2026-11-21 |
| [MahmoudAshraf97/ctc-forced-aligner](https://github.com/MahmoudAshraf97/ctc-forced-aligner) | BSD-2-Clause | Alineación forzada texto↔audio multilingüe. **Sustituto permisivo de `whisper-timestamped`, que es AGPL-3.0** | 578 | 2026-11-24 |
| [BUTSpeechFIT/DiariZen](https://github.com/BUTSpeechFIT/DiariZen) | MIT | Diarización del grupo de habla de BUT Brno (**EMEA**). Vía alternativa cuando los pesos con registro previo son un problema de aprovisionamiento | 573 | 2026-08-04 |

### 🟢 La capa que nadie usa como producto: **medir la exactitud**

Esta es la pieza que convierte un transcript automático en algo que un tribunal puede aceptar, y es
**la única del plano donde no hay competencia comercial** (ver `T-P11-2` en `agents/trending.md`).

| Repo | Licencia (leída) | Descripción | Stars | Último commit |
|------|------------------|-------------|-------|---------------|
| [revdotcom/fstalign](https://github.com/revdotcom/fstalign) | Apache-2.0 | Alineación por transductores finitos para **WER y diffs palabra a palabra** contra una referencia. De Rev.com, es decir de una empresa de transcripción: el instrumento con el que el sector se mide a sí mismo | 170 | 2026-11-16 |
| [jitsi/jiwer](https://github.com/jitsi/jiwer) | Apache-2.0 | Cálculo de WER/CER/MER con normalización de texto. La dependencia mínima para un gate automático de calidad | 947 | 2026-09-03 |
| [pyannote/pyannote-metrics](https://github.com/pyannote/pyannote-metrics) | MIT | Métricas reproducibles de diarización: **DER**, pureza y cobertura **por locutor** | 260 | 2026-11-14 |
| [nryant/dscore](https://github.com/nryant/dscore) | BSD-2-Clause | Puntuación de diarización usada en los *challenges* DIHARD. Segunda opinión independiente de `pyannote-metrics` | 273 | 2026-04-08 |

### Anonimización del acta (reutiliza lo que la KB ya tenía)

| Repo | Licencia (leída) | Descripción | Stars | Último commit |
|------|------------------|-------------|-------|---------------|
| [data-privacy-stack/presidio](https://github.com/data-privacy-stack/presidio) | MIT (1.084 B) | Detección y redacción de PII. **Remedido hoy: 12.047★** (el pase 9 publicó 11.989). Aplicado al transcript es lo que el Reglamento UE de AI nombra *expresamente* como actividad **no** de alto riesgo (anonimización de documentos judiciales) | **12.047** | 2026-11-24 |

### ⚠️ Descartados, con el motivo medido

| Repo | ★ | Motivo del descarte |
|---|---|---|
| [jianfch/stable-ts](https://github.com/jianfch/stable-ts) | 2.290 | **`archived: true`.** Entraría por estrellas; lo frena el campo. `T74` |
| [linto-ai/whisper-timestamped](https://github.com/linto-ai/whisper-timestamped) | 2.859 | **AGPL-3.0.** Muy citado, no apto para entregable comercial. Sustituto: `ctc-forced-aligner` |
| [moonshine-ai/moonshine](https://github.com/moonshine-ai/moonshine) | 11.598 | **El modelo en español es no-comercial** por encima de USD 1 M de facturación. Ver `agents/top.md` |
| [Stage-Whisper/Stage-Whisper](https://github.com/Stage-Whisper/Stage-Whisper) | 261 | Sin commits desde **2023-04-27**. Base para forkear, no dependencia |
| `alphacep/vosk-models` | — | **No existe.** Conjetura propia que dio 404 por `ls-remote` y por `raw`; el real es `vosk-api` y los modelos se distribuyen fuera de GitHub |

## 🆕 PASE 12 (2026-11-25) — la capa fundacional de la **propiedad industrial**: datos oficiales, no raspado

Esta capa tiene una propiedad que ninguna otra de la KB tenía: **todas las fuentes primarias son
oficinas públicas con API documentada**. No hace falta raspar nada, y los seis raspadores de
Espacenet que encontró el censo (0–1★, sin licencia) son trabajo tirado. Lo fundacional aquí son los
clientes de esas API y los datasets que las oficinas publican.

| Repo | Licencia (leída) | Región | Papel fundacional | ★ |
|---|---|---|---|---|
| [ip-tools/python-epo-ops-client](https://github.com/ip-tools/python-epo-ops-client) | Apache-2.0 (10.173 B) | EMEA | **La referencia del plano.** Cliente Python de EPO OPS, 12 años vivo, 70 forks. Gestiona *throttling* y cuotas de OPS, que es donde se rompen las integraciones propias | 197 |
| [pqaidevteam/pqai](https://github.com/pqaidevteam/pqai) | MIT (1.117 B) | Global | Motor de búsqueda de estado de la técnica por descripción en lenguaje natural. 42 forks. ⚠️ Sus 7 microservicios están dormidos desde 2022–2023: **se forkea el conjunto, no se depende de él** | 140 |
| [patent-dev/uspto-odp](https://github.com/patent-dev/uspto-odp) | MIT (1.102 B) | North America | Cliente Go del USPTO Open Data Portal. La vía permisiva al expediente US vivo | 18 |
| [PatentsView/PatentsView-API](https://github.com/PatentsView/PatentsView-API) | BSD-2-Clause (1.293 B) | North America | API del dataset financiado por el USPTO: inventores, cesionarios, citas, desambiguados | 19 |
| [ropensci/patentsview](https://github.com/ropensci/patentsview) | MIT (declarada en `DESCRIPTION`) | North America | Cliente R de PatentsView, revisado por rOpenSci. Commit de ayer. ⚠️ GitHub lo lee `NOASSERTION`: ver `T-P12-7` | 39 |
| [patent-dev/epo-bdds](https://github.com/patent-dev/epo-bdds) | MIT (1.102 B) | EMEA | **EPO Bulk Data Distribution**: la única vía permisiva de carga histórica masiva. Lo que `patzilla` hace bajo AGPL, esto lo hace bajo MIT | 5 |
| [patent-dev/kind-codes](https://github.com/patent-dev/kind-codes) | MIT (1.067 B) | Global | Los **códigos *kind*** (A1, B2, T3…) con su significado y su posición en el ciclo de vida. Pequeño y aburrido, y sin él **ningún cálculo de plazo es correcto** | 11 |
| [patent-dev/bulk-file-loader](https://github.com/patent-dev/bulk-file-loader) | MIT (1.103 B) | Global | Descarga unificada de los volcados masivos de varias oficinas | 17 |
| [volfpeter/uspto-patent-citation-graph](https://github.com/volfpeter/uspto-patent-citation-graph) | MIT (1.067 B) | North America | Grafo de citas: la estructura sobre la que se mide relevancia de estado de la técnica | 16 |
| [angela-125/ST26_sequence-xml-generator](https://github.com/angela-125/ST26_sequence-xml-generator) | MIT (1.067 B) | Global | Generador de XML **ST.26**. Única implementación permisiva del estándar obligatorio de listados de secuencias | 0 |

### 📐 Por qué `kind-codes` es fundacional y `patzilla` no

Contraintuitivo y conviene dejarlo escrito. `patzilla` (AGPL-3.0, 127★, 529 refs) es incomparablemente
más software que `kind-codes` (MIT, 11★, 2 refs, sin commits desde 2024). Pero:

- `patzilla` es **AGPL**: usarlo como servicio obliga a liberar el servicio. Para un entregable
  comercial de Globant es una plataforma de **referencia y lectura**, no una dependencia.
- `kind-codes` es un **dataset de significados normativos** bajo MIT. Un código *kind* dice si un
  documento es solicitud publicada, concesión o traducción, y de ahí cuelga **qué plazo corre**. Es
  la tabla que convierte un registro de oficina en una obligación con fecha.

La regla que generaliza: **en un plano regulado, el activo fundacional suele ser la tabla de
significados, no el programa.** Mismo papel que `SALI LMSS` (MIT, 92★) en el plano de la factura.

---

## 🆕 PASE 13 (2026-11-25) — el espinazo de la **admisión del cliente**: una organización MIT completa, y el dato comercial está en los DATOS, no en el código

### 1. La pila de cribado de entidades de OpenSanctions — **MIT de arriba a abajo, y toda viva**

| Repo | Licencia (leída) | ★ | `pushed_at` | Qué resuelve |
|---|---|---|---|---|
| [opensanctions/followthemoney](https://github.com/opensanctions/followthemoney) | MIT | 122 | 2026-11-20 | **La ontología.** Modelo de datos tipado de personas, empresas, cargos, participaciones y vínculos. Es el esquema del que dependen todos los demás |
| [opensanctions/nomenklatura](https://github.com/opensanctions/nomenklatura) | MIT (1.126 B) | 274 | 2026-11-24 | **Resolución de entidades**: deduplicación, agrupación por identidad y almacenamiento de *statements* con **linaje de dato completo** (qué fuente afirmó qué, y cuándo) |
| [opensanctions/yente](https://github.com/opensanctions/yente) | MIT (1.092 B) | 189 | 2026-11-25 | **La API de cotejo**, autoalojable. Es el componente que un despacho puede correr dentro de su perímetro |
| [opensanctions/rigour](https://github.com/opensanctions/rigour) | MIT | 74 | 2026-11-23 | Limpieza y validación de nombres de persona y empresa, direcciones, códigos de país e **identificadores fiscales y corporativos**. **Sustituye a `fingerprints`** |
| [opensanctions/countrynames](https://github.com/opensanctions/countrynames) | MIT | 71 | 2026-07-16 | Nombre de país en cualquier idioma → código ISO. Suena trivial; es el fallo de cotejo más común en datos iberoamericanos |
| [opensanctions/yente-client](https://github.com/opensanctions/yente-client) | MIT (1.087 B) | 3 | 2026-11-23 | Librería cliente, SDK y CLI contra `yente` |
| [opensanctions/datapatch](https://github.com/opensanctions/datapatch) | MIT | 18 | 2026-11-06 | Correcciones declarativas sobre datos de origen sucio, versionadas |
| [opensanctions/offshore-graph](https://github.com/opensanctions/offshore-graph) | MIT | 33 | 2024-12-17 | Filtraciones *offshore* del ICIJ convertidas a FollowTheMoney. **Dormido 11 meses** |
| [opensanctions/followthemoney-graph](https://github.com/opensanctions/followthemoney-graph) | MIT | 7 | 2026-06-09 | Analítica de grafo sobre entidades FtM |
| [opensanctions/opensanctions](https://github.com/opensanctions/opensanctions) | MIT | 884 | 2026-11-25 | El *crawler* y las definiciones de dataset. **Es el código, no los datos** — ver el aviso de abajo |

**Nueve MIT vivos y una sola pieza dormida.** Esto es lo contrario de lo que esta KB encuentra en
los planos jurídicos, donde lo permisivo específico vive con 0★ y menos de 12 semanas.

### 🔴 Aviso de licencia que decide la arquitectura del plano: **el código es MIT, los DATOS son CC-BY-NC**

Es el modo de fallo de licencia más caro de los trece pases, porque **la API no lo muestra**: cada
repo de arriba devuelve `MIT` y la frase «OpenSanctions es open source» es cierta y a la vez
inservible para un entregable comercial.

Lo que la propia documentación de OpenSanctions establece:

- Los datos publicados están bajo **CC-BY-NC**; el uso comercial requiere **licencia de datos de
  pago y un token de entrega**.
- Su definición de «comercial» es deliberadamente amplia: **cribar a tus clientes o proveedores
  cuenta como uso comercial y exige licencia de datos aun sin ingresos.**
- Cargar los datos masivos en tu base, índice, motor de cotejo **o en un despliegue de `yente` que
  sirva a tus clientes** requiere licencia aparte.
- **No hay exenciones para usuarios comerciales** y se licencia la colección **completa**, sin
  licencias parciales.
- El precio no está publicado: se negocia con su equipo comercial. (Las tarifas por crédito que
  aparecen en directorios de terceros son de la **API SaaS**, no de la licencia masiva.)

**Consecuencia operativa, y es la salida limpia:** las listas que de verdad obligan a un despacho
—**OFAC SDN, consolidada de la UE, ONU, HMT del Reino Unido**— las publican los gobiernos como dato
público. Un motor construido con la pila MIT de arriba **alimentado desde las listas primarias** es
íntegramente redistribuible. OpenSanctions aporta cobertura de PEP y agregación mucho mejores, y
eso es exactamente lo que se paga. **Es una decisión de compra, no un bloqueo**, siempre que se tome
antes de escribir el pipeline y no después.

### 2. Titularidad real: el estándar BODS y su instrumental

| Repo | Licencia (leída) | ★ | `pushed_at` | Nota |
|---|---|---|---|---|
| [openownership/data-standard](https://github.com/openownership/data-standard) | **COMPUESTO** (31.729 B) | 85 | 2026-11-10 | **BODS v0.4.** Esquema **Apache-2.0**, documentación **GFDL-1.3**. Ver aviso abajo |
| [openownership/visualisation-tool](https://github.com/openownership/visualisation-tool) | Apache-2.0 | 29 | 2026-03-29 | Visualización de estructuras de titularidad |
| [openownership/bodsanalysis](https://github.com/openownership/bodsanalysis) | MIT | 13 | 2026-03-27 | Cuadernos y código de análisis sobre datos BODS |
| [openownership/bods-dev-handbook](https://github.com/openownership/bods-dev-handbook) | Apache-2.0 | 5 | 2026-04-03 | Manual de implementación |
| [openownership/bodsld](https://github.com/openownership/bodsld) | MIT | 4 | 2026-03-06 | BODS como *linked data* |
| [openownership/register-sources-oc](https://github.com/openownership/register-sources-oc) | Apache-2.0 | 3 | 2024-06-28 | Fuente OpenCorporates. **Dormido 17 meses** |
| [openownership/indonesia-bods-mapping](https://github.com/openownership/indonesia-bods-mapping) | MIT (1.098 B) | 3 | 2026-05-03 | Ejemplo de mapeo de la API indonesia de titularidad real a BODS |

> ⚠️ **`indonesia-bods-mapping` lleva MIT con copyright de «Google LLC, 2010-2020»**: el fichero de
> licencia viene heredado de una plantilla, no redactado para el proyecto. La licencia es MIT y es
> válida, pero el titular declarado **no es el autor del código**. Cuarto modo de fallo de licencia
> nuevo de este pase y el más silencioso: un `LICENSE` correcto que atribuye a quien no corresponde.

### 🧩 El compuesto de `data-standard`: **esquema permisivo + documentación copyleft**

`NOASSERTION` en la API. Leído byte a byte, el fichero de 31.729 B separa dos regímenes:

- **Esquema** → *Licensed under the Apache License, Version 2.0*.
- **Documentación** → *GNU Free Documentation License, Version 1.3 or any later version*.

La frase «BODS es Apache-2.0» es cierta **sólo de la parte sobre la que se construye**. Quien
reempaquete la documentación del estándar en un entregable al cliente —y es justo lo que apetece
hacer, porque la documentación de BODS está muy bien escrita— **arrastra GFDL**. Es la cuarta
confirmación consecutiva del patrón `NOASSERTION` en esta KB y la primera con esta forma:
**no es marca contra código (como `InvoicePlane`), es esquema contra prosa.**

### 3. Lo copyleft y lo muerto de este plano, medido

| Repo | Licencia | ★ | Estado medido |
|---|---|---|---|
| [openownership/register](https://github.com/openownership/register) | AGPL-3.0 | 20 | 🪦 **ARCHIVADO** (`archived: true`, último push 2024-10-30). Era el registro insignia |
| [openownership/bodspipelines](https://github.com/openownership/bodspipelines) | AGPL-3.0 | 3 | Dormido desde 2025-03-05 |
| [openownership/bods-uk-psc-pipeline](https://github.com/openownership/bods-uk-psc-pipeline) | AGPL-3.0 | 5 | 2026-04-13 |
| [openownership/bods-gleif-pipeline](https://github.com/openownership/bods-gleif-pipeline) | AGPL-3.0 | 3 | Dormido desde 2025-02-25 |
| [openownership/enricher](https://github.com/openownership/enricher) | AGPL-3.0 | 3 | Dormido desde 2025-04-03 |
| [jube-home/aml-fraud-transaction-monitoring](https://github.com/jube-home/aml-fraud-transaction-monitoring) | AGPL-3.0 | 116 | Vivo (2026-11-18). **Jube**: motor de reglas + gestión de casos |
| [ballerine-io/ballerine](https://github.com/ballerine-io/ballerine) | **COMPUESTO** (5.552 B) | 2.455 | 🪦 **ARCHIVADO** (`archived: true`). Era el orquestador KYC/KYB open source más popular |

**`T28` se confirma por sexta vez y en una industria distinta**: *específico + maduro ⇒ copyleft o
archivado*. Los dos activos con más estrellas de todo el plano de titularidad real y onboarding
—`ballerine` (2.455★) y `register` (20★ pero insignia de su organización)— **están los dos
archivados**, y las cinco tuberías que quedan vivas son AGPL. Lo permisivo y vivo de este plano
está en la capa de **librería** (OpenSanctions, BODS schema), no en la de **producto**.

### 4. Identificador de entidad legal: la pieza que el abogado no sabe que necesita

| Repo | Licencia (leída) | ★ | `pushed_at` | Nota |
|---|---|---|---|---|
| [Sociovestix/lenu](https://github.com/Sociovestix/lenu) | **CC0-1.0** | 23 | 2025-09-25 | Clasificación de **forma jurídica** (ELF) a partir del nombre de la entidad. Es la librería que **GLEIF reconoce como open source** en su propia página. CC0 = dominio público, aún menos restrictivo que MIT. Dormido 14 meses |

El dato de contexto que lo justifica: el **LEI** (ISO 17442, 20 caracteres) es obligatorio en
**200+ regulaciones** —MiFID II, EMIR, Dodd-Frank, DORA— y la API de GLEIF **es gratuita, abierta y
sin autenticación**, con datos bajo **CC0 1.0**. Es la única fuente de identidad corporativa
transfronteriza de este plano **sin ninguna restricción comercial**: a diferencia de
OpenSanctions, aquí no hay nada que negociar.

### 🗑️ Descartes de este plano, con la medición que los descarta

Regla del pase 6 respetada: **sólo se descarta por ausencia de licencia medida en 5 rutas**
(`LICENSE`, `LICENSE.md`, `LICENSE.txt`, `COPYING`, `LICENCE`), todas 404.

| Repo | ★ | Por qué se descarta |
|---|---|---|
| [bellingcat/toolkit](https://github.com/bellingcat/toolkit) | 710 | 5/5 rutas 404. Es un **GitBook de herramientas**, no una librería: se lee como índice, no se forkea |
| [openownership/bodsdata](https://github.com/openownership/bodsdata) | 16 | 5/5 rutas 404 **y el README no menciona licencia**. Sorprende en una organización que licencia bien el resto |
| [openownership/cove-bods](https://github.com/openownership/cove-bods) | 5 | 5/5 rutas 404. Es el validador oficial de BODS 0.1-0.4 y **no se puede usar en un entregable**. Dormido desde 2025-01-08 |
| [Gitoffmylawn-ui/conflicts-check](https://github.com/Gitoffmylawn-ui/conflicts-check) | 0 | 5/5 rutas 404. Prototipo R/Shiny que cruza GLEIF y CourtListener: **se lee como diseño de referencia** (es la idea correcta), no se forkea |
| [APIHub-CdC/pld-morales-client-java](https://github.com/APIHub-CdC/pld-morales-client-java) | 0 | 5/5 rutas 404 **y dormido desde 2022-05-20 (4,5 años)**. Es el **único artefacto PLD de origen mexicano** que apareció: ver `intel/market.md` → LATAM |
| [jmejia31/RIESGO_LAVADO](https://github.com/jmejia31/RIESGO_LAVADO) | 0 | 5/5 rutas 404, pero **`pushed_at` de HOY**. Sistema institucional en español (Angular 22 / ASP.NET Core 10 / Oracle) con listas de cautela, coincidencias, evidencias, auditoría y matrices de riesgo. Su README reserva `main` a autorización expresa del autor ⇒ **referencia de diseño, no base de fork** |
| [FinCrimeRadar/fincrimeradar](https://github.com/FinCrimeRadar/fincrimeradar) | 1 | 5/5 rutas 404. Educativo, y su motor **depende de la API de OpenSanctions** (ver aviso de datos) |
| [eddyflores100-lang/vrfkyc](https://github.com/eddyflores100-lang/vrfkyc) | 0 | 5/5 rutas 404. Su propio README declara que **no ofrece** aclarado automático, puntuación calibrada ni KYC completo |
| [api-evangelist/gleif](https://github.com/api-evangelist/gleif) | 0 | 5/5 rutas 404. Perfil de API de terceros, no implementación |

### 🚫 Tres repos que la búsqueda web describió con detalle y **NO EXISTEN**

Esto es nuevo y conviene que quede por escrito, porque el detalle de la descripción **no es prueba
de existencia**:

| Slug devuelto por la búsqueda | `git ls-remote` | Lo que la búsqueda afirmaba |
|---|---|---|
| `mylesparslow-collab/conflicts-desk` | **0 refs** | Era el repo de conflictos **más completo** de todo el barrido: Regla 1.18 de clientes potenciales, renuncias con consentimiento informado por escrito, enrutado de aprobaciones, registros de auditoría y cribado OFAC con el cargador oficial `sdn.csv` |
| `StanislavEleninWeb/LegalIntakeReceptionist` | **0 refs** | NestJS + FastAPI para llamadas de admisión con marcado de conflictos por nombre |
| `Studio-V-Tech/tracker` | **0 refs** | Buscador local de conflictos de interés, hackathon PaxLegal 2026 |

El primero es el caso grave: **la funcionalidad mejor descrita del plano entero no es verificable**,
y escribirla en la tabla de `agents/top.md` habría metido en la KB una fila con URL muerta y
descripción convincente. `0 refs` no distingue *inexistente* de *privado* (el control contra un
slug inventado tampoco da 404 limpio, sino petición de credenciales) — pero para esta KB da igual:
**lo que no se puede clonar no se puede entregar.**

---

## 🆕 PASE 14 (2026-11-25) — **la pila judicial de un Estado**, y es la base más grande de este fichero

> Todo lo de esta sección se verificó el **2026-11-25** por los dos canales del método: API de
> búsqueda (`total_count`, SPDX, ★, `archived`, `pushed_at`, rama) y **lectura byte a byte del
> LICENSE** en `raw.githubusercontent.com/<slug>/HEAD/<fichero>`, probando `LICENSE`,
> `LICENSE.md`, `LICENSE.txt`, `LICENCE`, `COPYING` y `LICENSE-MIT`.
>
> ⚠️ **La columna de rama es crítica en este bloque: `hmcts` usa `master` en casi todo y
> `ministryofjustice` usa `main`.** Por eso las URL van siempre sobre `/HEAD/`.

### El motor: CCD (*Core Case Data*) — el repo fundacional del plano

CCD separa **motor** de **definición de jurisdicción**. El motor almacena, busca y versiona
expedientes y provee *workbaskets*; cada jurisdicción (sucesiones, asilo, divorcio, laboral) es
**configuración encima**. Es, literalmente, un gestor de expedientes judiciales genérico y
multi-jurisdicción, con licencia MIT.

| Repo | Rama | Licencia (leída) | Descripción | ★ | Último commit |
|------|------|------------------|-------------|-------|---------------|
| [hmcts/ccd-data-store-api](https://github.com/hmcts/ccd-data-store-api) | **master** | MIT (1.104 B) | 🏛️ **El motor.** Almacena/busca expedientes y provee *workbaskets*. Según el informe de marzo-2026 del Administrative Justice Council, CCD **sostiene los sistemas de gestión de casos de los tribunales reformados de HMCTS** y sustituyó al sistema heredado GAPs. | 16 | **2026-11-25** |
| [hmcts/ccd-definition-store-api](https://github.com/hmcts/ccd-definition-store-api) | **master** | MIT (1.104 B) | Donde vive la **definición de jurisdicción**: estados, eventos, roles, campos y transiciones. Es el esquema del procedimiento. | 7 | **2026-11-25** |
| [hmcts/ccd-case-ui-toolkit](https://github.com/hmcts/ccd-case-ui-toolkit) | **master** | MIT (1.104 B) | Componentes de UI generados **desde** la definición: el formulario del expediente no se programa, se declara. | 7 | **2026-11-25** |
| [hmcts/rse-cft-lib](https://github.com/hmcts/rse-cft-lib) | main | MIT (1.104 B) | 🔑 **El repo que decide si esto es usable o sólo mirable.** SDK de componentes comunes que permite **levantar la pila del tribunal en local**. Sin él, CCD es un conjunto de servicios sin orquestación reproducible. | 2 | **2026-11-25** |
| [hmcts/ccd-docker](https://github.com/hmcts/ccd-docker) | **master** | MIT (1.138 B) | Entorno Docker de CCD: la vía corta para arrancar motor + *definition store* + importador. | 11 | 2026-10-19 |

### Las jurisdicciones: ocho planos que esta KB tenía a cero, en producción y con licencia MIT

| Repo | Rama | Licencia (leída) | Plano que cubre | ★ | Último commit |
|------|------|------------------|-----------------|-------|---------------|
| [hmcts/ia-case-api](https://github.com/hmcts/ia-case-api) | **master** | MIT (1.086 B) | **Inmigración y asilo** (`asylum` estaba a 0). El más estrellado de las jurisdicciones. | **15** | **2026-11-25** |
| [hmcts/probate-back-office](https://github.com/hmcts/probate-back-office) | **master** | MIT (1.104 B) | **Sucesiones / probate** (estaba a 0). Con satélites: `probate-orchestrator-service`, `probate-submit-service`, `probate-business-service`, `probate-caveats-frontend`, `probate-frontend`, todos MIT y todos con commits de hoy. | 6 | **2026-11-25** |
| [hmcts/finrem-case-orchestration-service](https://github.com/hmcts/finrem-case-orchestration-service) | **master** | MIT (1.104 B) | **Liquidación económica matrimonial** (*financial remedy*). | 9 | **2026-11-25** |
| [hmcts/nfdiv-case-api](https://github.com/hmcts/nfdiv-case-api) | **master** | MIT (1.104 B) | **Divorcio sin culpa** (`divorce` estaba a 0). | 4 | 2026-11-24 |
| [hmcts/et-ccd-callbacks](https://github.com/hmcts/et-ccd-callbacks) | **master** | MIT (1.103 B) | **Tribunales laborales** (*Employment Tribunals*). | 1 | **2026-11-25** |
| [hmcts/darts-api](https://github.com/hmcts/darts-api) | **master** | MIT (1.104 B) | 🎙️ **Audio judicial: grabación, transcripción y custodia** (DARTS). Es el lado *tribunal* del plano acústico que el pase 11 cubrió por el lado del despacho. Con `darts-portal` y `darts-gateway`, ambos MIT. | 5 | **2026-11-25** |
| [hmcts/prl-ccd-definitions](https://github.com/hmcts/prl-ccd-definitions) | **master** | MIT (1.086 B) | **La única definición de jurisdicción con licencia** de las cuatro medidas (derecho privado/menores). Ver el aviso de abajo. | 2 | **2026-11-25** |
| [ministryofjustice/laa-check-client-qualifies](https://github.com/ministryofjustice/laa-check-client-qualifies) | main | MIT (1.094 B) | ⚖️ **Elegibilidad para justicia gratuita** como servicio ejecutable (`legal aid` estaba a 0). *Rules as code* del acceso a la justicia, mantenido por la Legal Aid Agency. | 6 | 2026-11-24 |
| [ministryofjustice/laa-access-civil-legal-aid](https://github.com/ministryofjustice/laa-access-civil-legal-aid) | main | MIT (1.094 B) | Servicio público de acceso a asistencia jurídica civil. | 5 | 2026-11-24 |
| [ministryofjustice/c100-application](https://github.com/ministryofjustice/c100-application) | **master** | MIT (1.104 B) | **Acuerdos sobre menores** ante el tribunal (formulario C100). `family law` estaba a 0. | 0 | **2026-11-25** |

### ⚠️ Lo que NO se puede reutilizar de esta pila, y es la parte que más valdría

Las **definiciones de jurisdicción** son las que codifican el procedimiento. De los **20** repos
`*-ccd-definitions` de la organización, cuatro medidos hoy:

| Repo | Licencia (API) | LICENSE en `raw` (6 nombres probados) | Lectura |
|---|---|---|---|
| `hmcts/prl-ccd-definitions` | MIT | **MIT, 1.086 B** | ✅ Reutilizable |
| `hmcts/ia-ccd-definitions` | `none` | **404 en los 6** | ❌ Sólo lectura |
| `hmcts/finrem-ccd-definitions` | `none` | **404 en los 6** | ❌ Sólo lectura |
| `hmcts/div-ccd-definitions` | `none` | **404 en los 6** | ❌ Sólo lectura |

No es el falso negativo `NOASSERTION` contra el que avisa este fichero: es **ausencia
corroborada por el segundo canal**. Régimen a aplicar: **mapa, no mercancía** — el mismo que esta
KB ya usa con `openlegaldata/awesome-legal-data`. Se leen para *entender cómo tramita un tribunal*
y se reimplementa; no se copian al entregable.

Y dos repos públicos de organismos británicos **sin licencia alguna**, que confirman que la vía
estatal no es homogénea:
[`UKForeignOffice/verify-apostille-service`](https://github.com/UKForeignOffice/verify-apostille-service)
(rama **`develop`**, ★2, 2026-11-24) y
[`companieshouse/insolvency-api`](https://github.com/companieshouse/insolvency-api) (★4, 2026-11-23).

### 🟡 Registros de insolvencia — permisivos, reales y dos de ellos dormidos

| Repo | Rama | Licencia (leída) | Descripción | ★ | Último commit |
|------|------|------------------|-------------|-------|---------------|
| [martinhavel/cz-agents-mcp](https://github.com/martinhavel/cz-agents-mcp) | main | MIT (1.069 B) | MCP de *due diligence* checa y UE: sanciones (UE + OFAC) e **insolvencia**. El único vivo del plano. | 6 | **2026-11-25** |
| [AsisTeam/isir](https://github.com/AsisTeam/isir) | **master** | MIT (1.065 B) | Cliente PHP del **ISIR**, el registro de insolvencias checo (fuente oficial). 🪦 **Sin commits desde 2021-12-07 (~5 años).** Se incorpora por el **contrato del servicio oficial**, que no caduca como caduca el código. | 4 | 2021-12-07 🪦 |
| [NDelventhal/InsolvencyAnnouncementsGer](https://github.com/NDelventhal/InsolvencyAnnouncementsGer) | main | MIT (1.073 B) | Librería Python sobre los **anuncios de insolvencia alemanes** (`insolvenzbekanntmachungen`). 🪦 **Sin commits desde 2022-01-16.** Mismo criterio: vale el conocimiento de la fuente, no el código. | 9 | 2022-01-16 🪦 |

> 📌 Se marcan 🪦 y se publican igual, con la misma distinción que este fichero aplica a
> `thunlp/CAIL`: **un cliente de una fuente oficial envejece distinto que un producto.** Lo que
> aporta `isir` no son sus clases PHP de 2021, es *saber que el ISIR es consultable y cómo*.

## 🆕 PASE 15 (2026-11-28) — **el plano del registro**: el catastro es MIT, los derechos sobre la tierra son AGPL y el acto jurídico no tiene licencia

> **Control de terreno virgen.** `registro de la propiedad` y `catastro` daban **0 menciones en los
> 9 ficheros** antes de este pase (sondeo en el idioma de la KB, no en inglés). `cadastre`,
> `cadastral`, `conveyancing`, `chain of title`, `escritura notarial` y `title insurance` también.
>
> ⚠️ **Y la primera consulta fabricó el hueco al revés.** `land administration cadastre license:mit`
> (4 términos) devolvió **1 repo**. La misma consulta reducida a `cadastre license:mit` devuelve
> **199**. La regla de consulta corta vuelve a pagar: **un cero de cuatro términos no es un hallazgo,
> es una consulta mal hecha.** Todo lo que sigue estaba detrás de esa reducción.

### 🟢 Banda 1 — la **geometría** de la tierra: el Estado publica, y lo publica permisivo

| Repo | Rama | Licencia (leída) | Descripción | ★ | Último commit |
|------|------|------------------|-------------|-------|---------------|
| [etalab/DVF-app](https://github.com/etalab/DVF-app) | **master** | Apache-2.0 (11.356 B) | **El activo más grande del plano.** App de las **DVF** (*Demandes de Valeurs Foncières*): el valor declarado de cada transacción inmobiliaria en Francia, publicado por el Estado. Es el precio real de la cosa, no la geometría. | **580** | 2026-11-02 |
| [datagouv/cadastre.data.gouv.fr](https://github.com/datagouv/cadastre.data.gouv.fr) | **master** | MIT (1.067 B) | Portal y tubería de datos abiertos del **catastro francés**. Vivo: commit de hace tres días. | 39 | **2026-11-25** |
| [rendrom/rosreestr2coord](https://github.com/rendrom/rosreestr2coord) | **master** | MIT (1.064 B) | Extrae la geometría de parcelas del **Rosreestr** (registro ruso) a GeoJSON. El más estrellado del plano después de DVF. | 215 | 2026-02-04 |
| [kanton-bern/oerebViewer](https://github.com/kanton-bern/oerebViewer) | main | MIT (1.071 B) | Visor del **catastro ÖREB** — las *restricciones de derecho público sobre la propiedad del suelo* — del cantón de Berna (CH). Un cantón publicando su propio visor bajo MIT. | 13 | 2026-11-18 |
| [sigdeletras/Spanish_Inspire_Catastral_Downloader](https://github.com/sigdeletras/Spanish_Inspire_Catastral_Downloader) | **master** | **GPL-3.0** ⚠️ (35.141 B) | Descargador del catastro español vía **INSPIRE**. ⚠️ Copyleft fuerte: vale como herramienta interna, **no** se vendoriza en un entregable cerrado. | 26 | 2026-03-29 |

### 🟣 Banda 2 — la capa de **citación y raspado judicial**: BSD-2 **alrededor** de una plataforma AGPL

> 🔴 **CORRECCIÓN DE ALCANCE, Y ES LA MÁS RENTABLE DEL PASE.** Esta KB lleva varios pases con
> `freelawproject/courtlistener` marcado — correctamente — como **AGPL-3.0 bloqueante para SaaS
> cerrado**. De ahí se siguió, **sin medirlo**, que el Free Law Project entero estaba bloqueado.
> **Es falso.** Las cuatro librerías que hacen el trabajo son **BSD-2-Clause**, están vivas (las
> cuatro con commit en los últimos nueve días) y suman **1.234★**.
>
> **Regla nueva y reutilizable por toda la flota: cuando la *plataforma* es AGPL, hay que sondear la
> *organización*.** El producto y sus componentes se licencian por separado, y en este caso los
> componentes son permisivos. Dar por bloqueada una org por la licencia de su producto estrella es
> el mismo error que dar por cubierto un plano por el nombre de la categoría.

| Repo | Rama | Licencia (leída) | Descripción | ★ | Último commit |
|------|------|------------------|-------------|-------|---------------|
| [freelawproject/juriscraper](https://github.com/freelawproject/juriscraper) | main | **BSD-2-Clause** (1.298 B) | Raspadores y *parsers* de los sitios de los tribunales de EE. UU. (opiniones, señalamientos, dockets). Es la pieza que alimenta a CourtListener — **y se puede usar sin heredar su AGPL.** | **667** | **2026-11-26** |
| [freelawproject/eyecite](https://github.com/freelawproject/eyecite) | main | **BSD-2-Clause** (1.325 B) | Extrae y **resuelve citas jurídicas** en texto (reporters, *short cites*, `id.`, `supra`). La pieza exacta que convierte «el modelo citó algo» en «la cita existe y apunta aquí». | 305 | 2026-11-20 |
| [freelawproject/reporters-db](https://github.com/freelawproject/reporters-db) | main | **BSD-2-Clause** (1.298 B) | Base de datos de *reporters*, abreviaturas y ediciones de EE. UU. El diccionario que `eyecite` consulta. | 143 | 2026-11-19 |
| [freelawproject/courts-db](https://github.com/freelawproject/courts-db) | main | **BSD-2-Clause** (1.325 B) | Base de datos de tribunales de EE. UU. con variantes de nombre y fechas de vigencia. Commit **de hoy**. | 119 | **2026-11-28** |

### 🔵 Banda 3 — **benchmarks jurídicos fuera del inglés**: sólo existen en chino y en francés de Bélgica

> Esta KB ya sostiene `LegalBench` y `CUAD` (inglés, derecho de EE. UU.). La pregunta comercial es
> otra: **¿con qué número se acepta un agente en el idioma del foro?** Medido:

| Repo | Rama | Licencia (leída) | Descripción | ★ | Último commit |
|------|------|------------------|-------------|-------|---------------|
| [open-compass/LawBench](https://github.com/open-compass/LawBench) | main | Apache-2.0 (11.356 B) | Benchmark de derecho **chino**: 20 tareas en tres niveles cognitivos (memorizar / entender / aplicar). El único permisivo y grande fuera del inglés. 🪦 **Sin commits desde 2023-11-13.** | **462** | 2023-11-13 🪦 |
| [myx666/LeCaRD](https://github.com/myx666/LeCaRD) | main | MIT (1.062 B) | *Legal Case Retrieval Dataset* chino: consultas sobre casos penales con relevancia anotada. 🪦 2024-01-02. | 171 | 2024-01-02 🪦 |
| [THUIR/LeCaRDv2](https://github.com/THUIR/LeCaRDv2) | main | MIT (1.061 B) | v2 del anterior (THU IR): mayor y reestructurado. 🪦 2024-12-29. | 110 | 2024-12-29 🪦 |
| [maastrichtlawtech/bsard](https://github.com/maastrichtlawtech/bsard) | **master** | MIT (1.096 B) | **BSARD** — *Belgian Statutory Article Retrieval Dataset*, en **francés**. El único benchmark jurídico permisivo de una jurisdicción europea. 🪦 2023-09-26. | 43 | 2023-09-26 🪦 |

> ⚠️ **`coastalcph/lex-glue` (276★) — exclusión CONFIRMADA por segundo canal.** La API decía `NONE`;
> hoy se leyó además **byte a byte probando seis nombres de fichero** (`LICENSE`, `LICENSE.md`,
> `LICENSE.txt`, `LICENCE`, `COPYING`, `LICENSE-MIT`): **no hay fichero de licencia.** Los dos
> canales coinciden, así que la exclusión deja de ser «según la API» y pasa a ser medida. Sigue
> valiendo para **evaluación interna**, nunca para redistribuir ni para un entregable.
>
> 🔴 **HUECO MEDIDO, NO SUPUESTO — no existe benchmark jurídico institucional en español ni en
> portugués.** Tres consultas (`legal benchmark spanish`, `benchmark juridico`,
> `legal benchmark portuguese`) devuelven **12 repos en total**, **ninguno por encima de 5★** y
> ninguno institucional. Los mejores, todos de autor individual:
> [wilfoderek/JurisEC](https://github.com/wilfoderek/JurisEC) (MIT, 0★),
> [luizzzvictor/corte-idh-llm-benchmark-code](https://github.com/luizzzvictor/corte-idh-llm-benchmark-code)
> (MIT, 0★ — **el único benchmark LATAM específico encontrado, y es sobre la Corte IDH**),
> [Willgnner-Santos/JACV](https://github.com/Willgnner-Santos/JACV) (Apache-2.0, 1★) y
> [walternagai/mgs-br-dataset](https://github.com/walternagai/mgs-br-dataset) (MIT, 0★).
> ⇒ En chino y en francés belga **se puede citar un número publicado**; en español y portugués
> **el conjunto de aceptación hay que construirlo, y eso es alcance facturable** (ver `compose/patterns.md`).

### 🧭 La regla que sale de las tres bandas

> **LA LICENCIA SE DEGRADA A MEDIDA QUE LA CAPA SE VUELVE JURÍDICA.** No es una impresión, son tres
> bandas medidas en el mismo plano:
>
> | Capa | Qué es | Licencia encontrada | Estado |
> |---|---|---|---|
> | **Geometría / dato** | dónde está la parcela y por cuánto se vendió | **MIT y Apache-2.0**, publicado por el Estado | **vivo** (2 commits esta semana) |
> | **Derechos / tenencia** | de quién es | **AGPL-3.0** (Cadasta) o **sin licencia** (FAO Open Tenure) | **dormido** (2020) / sin permiso |
> | **Acto jurídico** | escritura, título, cadena de título, fe notarial | **nada permisivo** | inexistente |
>
> La banda 3 no está vacía por falta de interés: **está vacía porque el dato que la determina nunca
> fue público** — ver el 8 % de DataTrace en `intel/market.md` (North America). **La escasez de
> licencias sigue al cercado del dato, no a la falta de desarrolladores.** Es la explicación causal
> que a esta KB le faltaba para el hueco notarial que `agents/top.md` viene marcando desde el pase 9.

---

## 🆕 2026-11-29 (pase 16) — El plano de la libertad: **la base probatoria del campo no tiene licencia**

### 🔴 7 repos, 1.059 estrellas, cero concesiones

La parte del plano que **prueba** que los sistemas penales algorítmicos discriminan es la parte que
**no se puede reutilizar**. Medido fichero a fichero (4 nombres de licencia probados sobre la
**rama por defecto declarada**, más la API):

| Repo | Qué es | Stars | Licencia | Estado |
|------|--------|-------|----------|--------|
| [propublica/compas-analysis](https://github.com/propublica/compas-analysis) | El análisis que abrió el campo: los datos de COMPAS obtenidos por petición de registros públicos en Broward County. **El artefacto más citado de la equidad algorítmica.** | **702** | **NINGUNA** (4 nombres probados, API `NOLIC`) | Sin tocar desde **2017-06-13** |
| [fivethirtyeight/police-settlements](https://github.com/fivethirtyeight/police-settlements) | Acuerdos económicos por mala conducta policial, recopilados ciudad a ciudad. | 152 | **NINGUNA** | 2022-01-19 |
| [stanford-policylab/opp](https://github.com/stanford-policylab/opp) | *Open Policing Project*: el mayor corpus de paradas de tráfico de EE. UU. | 93 | **NINGUNA** | 2023-05-17 |
| [hackforla/expunge-assist](https://github.com/hackforla/expunge-assist) | Asistente de declaración personal para solicitar cancelación de antecedentes. **Vivo en 2026.** | 43 | **NINGUNA** | 2026-01-13 |
| [stanford-policylab/asr-disparities](https://github.com/stanford-policylab/asr-disparities) | Disparidad racial en reconocimiento automático del habla — el sesgo **en la transcripción**, que es la entrada de todo el plano acústico judicial. | 32 | **NINGUNA** | 2022-12-08 |
| [codeforamerica/autoclearance](https://github.com/codeforamerica/autoclearance) | El motor de *Clear My Record*: lee un expediente y aplica la ley de cancelación. **El tatarabuelo del plano.** | 27 | **NINGUNA** | **`archived`** 2020-01-14 |
| [stanford-policylab/recidivism-predictions](https://github.com/stanford-policylab/recidivism-predictions) | Predicciones de reincidencia del laboratorio de Stanford. | 10 | **NINGUNA** | 2020-05-01 |

**Es T36 de esta KB («publicar ≠ licenciar», pase 12) medido en el plano donde más importa: 7 de 29
repos del pase, 1.059 estrellas acumuladas, ninguna concesión.** Y el patrón tiene dueño: de los
**18 repos** de `stanford-policylab`, **15 no tienen licencia**. El laboratorio académico que
produce la evidencia **publica sin conceder**, de forma sistemática y no accidental.

**Consecuencia operativa, y es dura:** Globant **no puede** construir sobre la base probatoria del
campo. Puede *citarla* en un informe (eso no requiere licencia de software) y **no puede** vendorizarla,
derivarla ni meterla en un pipeline de cliente. Para un entregable hay que **regenerar el dato desde
la fuente pública** (que es exactamente lo que ProPublica hizo: una petición de registros públicos).

### Repos fundacionales del plano, con concesión leída (6 filas reales)

| Repo | Rama | Licencia (leída) | Descripción | Stars | Último commit |
|------|------|------------------|-------------|-------|---------------|
| [Recidiviz/pulse-data](https://github.com/Recidiviz/pulse-data) | main | GPL-3.0 (35.149 B) | Capa de datos estándar sobre sistemas correccionales estatales. La pieza más madura y viva del plano. **Copyleft: úsese como sistema, no como librería embebida.** | 48 | 2026-11-28 |
| [lucyparsons/OpenOversight](https://github.com/lucyparsons/OpenOversight) | **`develop`** | GPL-3.0 (35.141 B) | Identificación de agentes y rendición de cuentas policial sobre datos públicos/FOIA. | **260** | 2026-11-15 |
| [freelawproject/courtlistener](https://github.com/freelawproject/courtlistener) | main | **AGPL-3.0-only** (35.140 B) — **la API dice `NOASSERTION`** | +10 M de resoluciones judiciales y el *docket* federal vía RECAP. Ya estaba en esta KB; aquí se **re-mide la licencia**. | **1.080** | 2026-11-28 |
| [codeforbtv/expunge-vt](https://github.com/codeforbtv/expunge-vt) | **master** | Apache-2.0 (11.357 B) | Elegibilidad de cancelación (Vermont). El único Apache vivo. | 15 | 2026-08-28 |
| [codeforpdx/recordexpungPDX](https://github.com/codeforpdx/recordexpungPDX) | **master** | MIT (1.052 B) | Motor de elegibilidad de cancelación (Oregón). | **56** | 2026-11-09 |
| [washingtonpost/data-police-shootings](https://github.com/washingtonpost/data-police-shootings) | **master** | **CC-BY-NC-SA-4.0** (14.606 B) — API `NOASSERTION` | El censo nacional de homicidios policiales de EE. UU. ⚠️ **NO COMERCIAL**: el dato de referencia del plano **no entra en un entregable de pago**. Clase de licencia ya vista en el pase 13 (datos CC-BY-NC), ahora en el plano penal. | **1.147** | 2026-10-14 |

### Bandas de bytes — cuarta confirmación

- **MIT**: 6 ficheros nuevos en **1.052–1.096 B** (1.052 / 1.064 / 1.072 / 1.074 / 1.081 / 1.096).
  Cae dentro de la banda histórica de esta casa (1.052–1.183) y **toca su suelo exacto**.
- **Apache-2.0**: 11.357 B, dentro de 10.758–14.103 → la banda **marca, nunca decide** (4.ª vez).
- **GPL-3.0**: 35.141 y 35.149 B. **AGPL-3.0**: 35.140 B. Tres ficheros copyleft en **9 bytes de
  rango**: el peso **no distingue GPL de AGPL** y confundirlas cambia el modelo de negocio entero.
  **Hay que leer la línea, no pesar el fichero.**

## 🆕 Pase 17 (2026-11-29) — la capa de **operaciones de privacidad**: el motor abierto existe, la **plataforma** se retiró

Plano elegido por grep de control **antes** de buscar: `DSAR` 0, `subject access` 0, `data mapping` 0,
`RoPA` 0 (con límite de palabra), `records of processing` 0, `DPIA` 0, `privacy by design` 0,
`retention schedule` 0, `right to erasure` 0, `consent manager` 0, `differential privacy` 0,
`data broker` 0, `PIPL` 0, `PIPA` 0 sobre 12.991 líneas. En cambio `Presidio` medía **86** y `PII` **42**:
la KB ya tenía el **motor de detección y redacción**, y no tenía la **máquina de tramitar la solicitud
y acreditar la base de licitud**. Este pase cubre lo segundo, no repite lo primero.

**La distinción que ordena la capa:** Presidio *detecta*, Databunker *custodia* (ambos ya en esta KB),
y lo que faltaba es quien *tramita, inventaria y acredita*. Esa tercera pieza es la que no tiene
plataforma abierta viva (ver el bloque del pase 17 en `repos/trending.md`).

### Catálogo e inventario de tratamiento — el sustrato real del RoPA

El registro del art. 30 RGPD es, en ingeniería, un **catálogo de datos con clasificación de PII**.
Esa capa sí está poblada y con licencia permisiva:

| Repo | Rama | Licencia (leída, bytes) | Descripción | Stars | Último commit |
|------|------|------------------------|-------------|-------|---------------|
| [open-metadata/OpenMetadata](https://github.com/open-metadata/OpenMetadata) | main | Apache-2.0 (11.356 B) | Catálogo de metadatos con **auto-clasificación de PII** nativa, etiquetado sensible a nivel de columna, linaje de esquema y tests de calidad; 84+ conectores. Es el candidato más mantenido para levantar un RoPA respaldado por el esquema real y no por una hoja de cálculo. | **15.907** | 2026-11-29 |
| [datahub-project/datahub](https://github.com/datahub-project/datahub) | `master` | Apache-2.0 (11.365 B) | Plataforma de metadatos y linaje. **Advertencia medida:** su auto-clasificación propia está reportada como limitada a Snowflake y marcada como *deprecated*; el patrón habitual es inyectar etiquetas vía API desde un trabajo externo de Presidio. | **13.037** | 2026-11-29 |
| [opendatadiscovery/odd-platform](https://github.com/opendatadiscovery/odd-platform) | main | Apache-2.0 (11.357 B) | Descubrimiento y gobierno de datos: catalogación automatizada, linaje y etiquetado de datos sensibles. Alternativa más liviana a las dos anteriores. | **1.442** | 2026-10-19 |

### Minimización, anonimización y privacidad diferencial

| Repo | Rama | Licencia (leída, bytes) | Descripción | Stars | Último commit |
|------|------|------------------------|-------------|-------|---------------|
| [OpenMined/PySyft](https://github.com/OpenMined/PySyft) | **`dev`** | Apache-2.0 (11.941 B) | Cómputo sobre datos que no se ven: el patrón para que un tercero analice sin recibir el dato personal. **Ojo a la rama:** la rama por defecto es `dev`, no `main` (T32 — adivinar la rama produce falsos «no license file»). | **10.063** | 2026-11-26 |
| [google/differential-privacy](https://github.com/google/differential-privacy) | main | Apache-2.0 (13.500 B) | Biblioteca base de mecanismos DP (Laplace, Gaussiano, Count) en C++, Go y Java. Es el núcleo del que dependen las capas superiores. | **3.380** | 2026-11-25 |
| [GreenmaskIO/greenmask](https://github.com/GreenmaskIO/greenmask) | main | Apache-2.0 (11.357 B) | Volcado lógico, **anonimización** y generación de datos sintéticos de PostgreSQL ≥11 sin tocar el esquema. Resuelve el entorno de no-producción, que es donde la mayoría de las fugas de PII ocurren sin que nadie lo declare. MySQL en beta. | **1.814** | 2026-11-28 |
| [arx-deidentifier/arx](https://github.com/arx-deidentifier/arx) | `master` | Apache-2.0 (**10.351 B**) | Anonimización de datos tabulares con modelos formales (k-anonimato y familia) y métricas de riesgo de reidentificación. **Su fichero de licencia fija un nuevo suelo de la banda Apache** (ver T114 bis en `repos/trending.md`). Quieto desde 2025-10-01: vivo como biblioteca, no como producto. | **740** | 2025-10-01 |
| [opendp/opendp](https://github.com/opendp/opendp) | main | MIT (1.102 B) | Kernel de algoritmos DP verificables, gobernado por comunidad (Harvard). Es el sucesor declarado de SmartNoise-Core, que está **deprecado**. | **450** | 2026-11-29 |
| [opendp/smartnoise-sdk](https://github.com/opendp/smartnoise-sdk) | main | MIT (1.102 B) | SDK DP para datos tabulares y relacionales (consultas SQL con presupuesto de privacidad). Mismo fichero MIT byte a byte que `opendp/opendp`. | **307** | 2026-07-01 |

### 🏛️ El regulador publica la herramienta — y la publica en **copyleft**

Hallazgo que **extiende** la asimetría regional ya establecida en esta KB («en EMEA el Estado publica
código»), y la matiza en lo que más importa a un contrato:

| Repo | Rama | Licencia (leída, bytes) | Descripción | Stars | Último commit |
|------|------|------------------------|-------------|-------|---------------|
| [LINCnil/pia](https://github.com/LINCnil/pia) | `master` | **GPL-3.0** (35.038 B) | **La herramienta oficial de EIPD/DPIA de la CNIL** (autoridad francesa de protección de datos), creada en 2017 y **con commit el 2026-11-26**. Frontend de la evaluación de impacto. | **299** | 2026-11-26 |
| [LINCnil/pia-back](https://github.com/LINCnil/pia-back) | `master` | **GPL-3.0** (35.033 B) | API RESTful (Ruby on Rails) de la aplicación PIA. Commit el 2026-11-27. | **175** | 2026-11-27 |
| [LINCnil/GDPR-Developer-Guide](https://github.com/LINCnil/GDPR-Developer-Guide) | `master` | GPL-3.0 | Guía RGPD para desarrolladores de la CNIL. **Parada desde 2022-12-08**: el repo con más estrellas de la organización es el que ya no se toca. | **360** | 2022-12-08 |

**La corrección de método, y vale la pena escribirla:** la búsqueda web *no pudo* determinar si la
herramienta de la CNIL seguía viva —todas las fuentes eran directorios de 2017-2018 o reseñas de
terceros, y una decía literalmente que haría falta mirar el repositorio—. La medición directa lo
resolvió en una llamada: **push 2026-11-26 y 2026-11-27**. Vale como recordatorio de que para el
estado de un proyecto el oráculo es el repositorio, nunca la reseña.

**Y el matiz contractual:** HMCTS publica el tribunal en **MIT** (pase 14), la CNIL publica la EIPD en
**GPL-3.0**. El Estado europeo publica código, pero **no bajo una política de licencia única**: sobre
la herramienta del regulador, las modificaciones de una consultora son obra derivada con deber de
liberación. Se adopta como *herramienta de referencia y formato de entregable*; derivar un producto
propietario de ella no es una opción, y eso se declara antes de cotizar, no después.

### 🪦 La capa retirada — y hay que inventariarla porque es el hallazgo del plano

| Repo | Licencia (leída) | Estado medido | Nota |
|------|------------------|---------------|------|
| [ethyca/fides](https://github.com/ethyca/fides) | Apache-2.0 (11.357 B) | **ARCHIVADO 2026-08-28**, solo lectura | Era *la* plataforma abierta de operaciones de privacidad (orquestación de DSAR, inventario, consentimiento). 484★. |
| [ethyca/fidesops](https://github.com/ethyca/fidesops) | Apache-2.0 | **ARCHIVADO** (push 2022-11-30) | «Privacy as Code for DSAR Orchestration». Se fusionó en `fides` en 2022; hoy ambos extremos de la cadena están archivados. 49★. |
| [tokern/piicatcher](https://github.com/tokern/piicatcher) | Apache-2.0 | **ARCHIVADO** (push 2024-01-05) | Escaneo de PII en bases y almacenes con etiquetado hacia Amundsen y DataHub. 347★. El escáner que alimentaba los catálogos también está en solo lectura. |

**Tres de las piezas más citadas del plano están archivadas**, y las tres son exactamente las que un
buscador devuelve primero porque acumularon estrellas antes de cerrarse. Es la forma más cara del
desajuste entre popularidad y disponibilidad: aquí **las estrellas apuntan a lo archivado**.

---

## 🆕 Pase 18 (2026-11-30) — fundaciones del plano fiscal: **el gradiente 771★ → 0★ y qué variable lo explica**

Dieciocho repos fundacionales, todos con licencia **leída byte a byte** (rama por defecto consultada
antes de leer el LICENSE, regla T32 del pase 16) y todas las URLs re-resueltas por `ls-remote`
**después** de escribirlas.

### 1. Capa de formato EMEA — un solo estándar para 27 estados, y la oferta más rica del plano

| Repo | Licencia (bytes / dígest) | ★ | Push | Qué es |
|---|---|---|---|---|
| [ZUGFeRD/mustangproject](https://github.com/ZUGFeRD/mustangproject) | Apache-2.0 (**18.096 B** / `ba98dd76bda1`) — ver **T42** | 502 | 2026-11-23 | Librería, **validador** y herramienta Java de factura electrónica: Factur-X/ZUGFeRD, UN/CEFACT CII, XRechnung. La pieza central de la capa. |
| [horstoeko/zugferd](https://github.com/horstoeko/zugferd) | MIT (1.066 B / `abae7cb87036`) | 448 | 2026-11-29 | ZUGFeRD / XRechnung / Factur-X en PHP. |
| [stephanstapel/ZUGFeRD-csharp](https://github.com/stephanstapel/ZUGFeRD-csharp) | Apache-2.0 (11.356 B / `c5accbbd8546`) | 394 | 2026-10-27 | Lectura y creación de ZUGFeRD en C#. |
| [phax/phase4](https://github.com/phax/phase4) | Apache-2.0 (**10.173 B** / `a6cba85bc92e` — nueva entrada de whitelist, **T44**) | 247 | 2026-11-29 | Cliente y servidor **AS4** con soporte específico de Peppol: la capa de *transporte*, no de formato. |
| [ZUGFeRD/quba-viewer](https://github.com/ZUGFeRD/quba-viewer) | Apache-2.0 (11.358 B / `cfc7749b96f6` — **dígest canónico #1, 5ª industria**) | 221 | 2026-11-26 | Visor de facturas electrónicas. La pieza que hace auditable lo que las demás serializan. |
| [itplr-kosit/validator](https://github.com/itplr-kosit/validator) | Apache-2.0 (10.173 B / `a6cba85bc92e`) | 202 | 2026-11-17 | **Publicado por KoSIT, la coordinación alemana de estándares informáticos**: valida XML contra XML Schema y Schematron. El validador oficial — ver **T45**. |
| [itplr-kosit/validator-configuration-xrechnung](https://github.com/itplr-kosit/validator-configuration-xrechnung) | Apache-2.0 | 123 | 2026-11-17 | La **configuración** oficial de XRechnung para ese validador, y **también con licencia** (contraste deliberado con el pase 14). |
| [josemmo/einvoicing](https://github.com/josemmo/einvoicing) | MIT (1.124 B / `0c004cb36bd8`) | 180 | 2026-11-07 | Lectura y creación de facturas conformes a **EN 16931** (el estándar europeo). |
| [num-num/ubl-invoice](https://github.com/num-num/ubl-invoice) | MIT (1.070 B / `767f46d941f9`) | 143 | 2026-11-23 | UBL y Peppol BIS en PHP orientado a objetos. |
| [phax/ph-ubl](https://github.com/phax/ph-ubl) | Apache-2.0 (10.173 B / `a6cba85bc92e`) | 142 | 2026-11-27 | UBL 2.0 → 2.5 en Java. |
| [phax/phoss-ap](https://github.com/phax/phoss-ap) | Apache-2.0 (11.357 B / `c71d239df917` — **dígest canónico #2**) | 61 | 2026-11-29 | **Access Point Peppol permisivo.** La recomendación de este pase en lugar de Oxalis — ver **T38**. |
| [invopop/gobl](https://github.com/invopop/gobl) | Apache-2.0 (11.357 B / `c71d239df917`) | 323 | 2026-11-29 | *Go Business Language*: **esquema abierto de documentos fiscales** con conversores por país (p. ej. `invopop/gobl.it.sdi` a FatturaPA). Un proveedor publicando **la capa de esquema** en Apache-2.0 y vendiendo el servicio de *clearance* encima: forma de núcleo abierto, declarada. |
| [yolk/valvat](https://github.com/yolk/valvat) | MIT (**1.048 B** / `a907f9243854`, servida como `MIT-LICENSE`) — ver **T41c** y **T43** | 336 | 2026-07-01 | Validación de números de IVA europeos contra **VIES**. ⚠️ **Es IDENTIDAD, no determinación**: dice si un número existe, no qué tipo aplica. |

### 2. Capa de formato LATAM — por país, y el rango es de **771★ a 0★**

| Repo | Licencia (bytes / dígest) | ★ | Push | Qué es |
|---|---|---|---|---|
| [wmixvideo/nfe](https://github.com/wmixvideo/nfe) | Apache-2.0 (**10.850 B** / `8173d5c29b4f`, íntegra re-indentada) | **771** | 2026-11-28 | **El repo nacional de factura electrónica más estrellado del mundo medido en este pase.** Nota Fiscal Eletrônica brasileña en Java. |
| [phpcfdi/sat-ws-descarga-masiva](https://github.com/phpcfdi/sat-ws-descarga-masiva) | MIT (1.106 B / `9bc6e4034dc7`) | 200 | 2026-09-20 | Servicio web de **descarga masiva del SAT** mexicano. |
| [SAT-CFDI/python-satcfdi](https://github.com/SAT-CFDI/python-satcfdi) | MIT (1.056 B / `a5e6ddb3af78`, servida como `license`) | 173 | 2026-11-28 | Genera y procesa **CFDI** del SAT en Python. |
| [eclipxe13/CfdiUtils](https://github.com/eclipxe13/CfdiUtils) | MIT (1.111 B / `b98470879ec4`) | 148 | 2026-11-15 | Utilidades PHP para **CFDI 3.2, 3.3 y 4.0**. |
| [phpcfdi/resources-sat-catalogs](https://github.com/phpcfdi/resources-sat-catalogs) | **Unlicense** | 98 | 2026-11-20 | Los **catálogos del SAT** empaquetados. Que exista es la prueba del mecanismo: el SAT los publica. |
| [reingart/pyafipws](https://github.com/reingart/pyafipws) | 🔴 declarada **LGPL-3.0**, `COPYING` = **35.145 B / `7050c409ee4f` cuya primera línea es «GNU GENERAL PUBLIC LICENSE Version 3»** — ver **T40** | 366 | 2025-07-20 | Factura electrónica **AFIP/ARCA** argentina. El único artefacto sustancial de Argentina, y **su licencia real es GPL, no LGPL**. |
| [SebastianMoyano/faro-dte](https://github.com/SebastianMoyano/faro-dte) | MIT (1.067 B / `aedd8d9b8747`) | **4** | 2026-11-06 | DTE (boleta y factura) para el **SII de Chile**. En beta, hecho por un emprendedor. Es **el techo de Chile**. |

### 3. Capa de formato APAC — y el agujero del mandato de mayor población del mundo

| Repo | Licencia (bytes / dígest) | ★ | Push | Qué es |
|---|---|---|---|---|
| [paid-tw/einvoice](https://github.com/paid-tw/einvoice) | MIT (1.066 B / `e6d60d156efd`) | 159 | 2026-11-27 | **SDK unificado de 電子發票 (factura electrónica) de Taiwán**, agnóstico de proveedor: Amego, ECPay, ezPay y la plataforma del Ministerio de Finanzas. El mejor artefacto APAC del plano. |
| [farhan-syah/myinvois-client](https://github.com/farhan-syah/myinvois-client) | **LGPL-3.0 (7.370 B / `dbcd19ea5a26`)** — la banda **real** de la LGPL, contraste con T40 | 51 | 2025-10-28 | Cliente TypeScript de la API **MyInvois** malasia. |
| [ERPGulf/myinvois](https://github.com/ERPGulf/myinvois) | MIT (1.069 B / `002c2696d92b`, servida como `license.txt`) ⚠️ el README dice «License MIT (Or another license)» — **marcador de plantilla sin rellenar**, ver **T43** | 32 | 2026-10-26 | Factura electrónica de Malasia **para ERPNext**. |

### 4. Capa de formato EMEA-Este y Golfo

| Repo | Licencia (bytes / dígest) | ★ | Push | Qué es |
|---|---|---|---|---|
| [stacking-hq/ksef2](https://github.com/stacking-hq/ksef2) | MIT (1.065 B / `49dc9330d409`, servida como `LICENSE.md`) | 85 | 2026-11-26 | SDK Python y herramientas para la **API KSeF 2.0** polaca — el mandato que entra en vigor este año. |
| [phax/phoss-smp](https://github.com/phax/phoss-smp) | ⚠️ `NOASSERTION` en la API | 217 | 2026-11-29 | **SMP** (Service Metadata Publisher) de Peppol / OASIS BDXR, conforme a EC eDelivery. No tabulado como adoptable hasta leer la licencia: **declarado como pendiente, no como permisivo**. |

### 5. La capa que NO existe: determinación y juicio

Medido, no inferido. Cuatro consultas de registro, ordenadas por estrellas:

| Consulta | Resultado superior | Veredicto |
|---|---|---|
| `transfer pricing` | `Sfedfcv/redesigned-pancake` **284★, sin licencia** — y su contenido es **una página de documentación de GitHub pegada**; después `ManojKumarPatnaik/Major-project-list` 265★, varios repos de *transfer **learning***, unos **Términos de Uso de NiceHash a 83★** y un bot de arbitraje de cripto a 74★ | 🔴 **CERO artefactos en el tema.** T33 del pase 16 confirmado: *en un plano vacío el orden por estrellas ordena lo ajeno* |
| `pillar two globe` | `Mohammadamirjd/pillar-two-globe-etr-calculator` **1★**, `justinfeldmanhlb/Pillar-Two-Engine` **0★**, `KevinTorresData/pillar-two-tax-analytics` **0★** — **las tres sin fichero de licencia** | 🔴 **Vacío.** El impuesto mínimo global no tiene implementación abierta usable |
| `sales tax nexus` | `cboxdk/us-tax-dataset` 3★ `NOASSERTION`, `stabrea/tax-compliance-engine` MIT **1★**, `Caderial15/OpenTaxRatesUS` GPL-3.0 **1★** | 🔴 Ver **T35**: la jurisdicción más compleja del mundo, la menor oferta abierta |
| `withholding tax calculator` | Salvo el MCP coreano (102★), todo por debajo de **7★** y mayoritariamente sin licencia | 🔴 Vacío |

**Lectura:** la frontera no está entre regiones ni entre lenguajes: está entre **serializar un
documento** y **decidir una cuantía**. Lo primero tiene 18 fundaciones permisivas mantenidas esta
semana; lo segundo tiene cero. Ver **T36** en `intel/trends.md`.

## 🆕 Pase 19 (2026-11-30) — fundaciones del plano de competencia: **el motor es Apache, el detector es MIT, y el adaptador entre los dos no tiene licencia**

Verificado el 2026-11-30 por doble canal: `git ls-remote` (existencia, con **control negativo
deliberado** — una ruta inexistente devolvió `DEAD`, así que el verificador está validado) +
`gh api search/repositories` con `fork:true` (SPDX, estrellas, `pushed_at`, `default_branch`) +
**lectura byte a byte del LICENSE** en `raw.githubusercontent.com`, sondeando
`default_branch`/`main`/`master`/`develop` × 9 nombres de fichero.

### La pila del plano, por grada — y el hueco está justo en el medio

| Grada | Repo | Licencia (bytes leídos) | ★ | Push | Rama |
|---|---|---|---|---|---|
| **Motor de licitación** | [openprocurement/openprocurement.api](https://github.com/openprocurement/openprocurement.api) | Apache-2.0 (**11.342 B**, `415bdebaf793`) | 117 | 2026-11-30 | `master` |
| Motor (rama Prozorro) | [ProzorroUKR/openprocurement.api](https://github.com/ProzorroUKR/openprocurement.api) | Apache-2.0 (11.358 B, `3b83ef96387f`) | 27 | 2026-11-30 | `master` |
| Recolección | [open-contracting/kingfisher-collect](https://github.com/open-contracting/kingfisher-collect) | BSD-3-Clause (1.528 B) | 23 | 2026-11-13 | `main` |
| Proceso | [open-contracting/kingfisher-process](https://github.com/open-contracting/kingfisher-process) | BSD-3-Clause (1.528 B) | 5 | 2026-11-13 | `main` |
| Transformación | [open-contracting/ocdskit](https://github.com/open-contracting/ocdskit) | BSD-3-Clause (1.528 B) | 19 | 2026-11-13 | `main` |
| Publicación | [open-contracting/data-registry](https://github.com/open-contracting/data-registry) | BSD-3-Clause (1.528 B) | 6 | 2026-11-24 | `main` |
| **Banderas rojas** | [open-contracting/cardinal-rs](https://github.com/open-contracting/cardinal-rs) | **MIT (1.095 B)** | 14 | 2026-11-20 | `main` |
| Validación conformidad | [open-contracting/lib-cove-ocds](https://github.com/open-contracting/lib-cove-ocds) | 🔴 **AGPL-3.0 (899 B, por referencia)** | 1 | 2026-10-23 | `main` |
| **Estimación / simulación de fusiones** | [jeffgortmaker/pyblp](https://github.com/jeffgortmaker/pyblp) | MIT (1.077 B, `LICENSE.txt`) | **297** | 2026-11-30 | `master` |
| 🔴 **ADAPTADOR estate↔estándar** | [openprocurement/openprocurement-ocds-mapping](https://github.com/openprocurement/openprocurement-ocds-mapping) | 🔴 **SIN FICHERO DE LICENCIA** | 2 | **2019-03-26** | `main` |

### 🔴 T118 — el límite build/buy del plano es **un adaptador**, y es la primera vez que la pieza huérfana no es contenido jurídico

El motor nacional de licitación es **Apache-2.0, 117★ y se empujó hoy**. El detector de banderas
rojas es **MIT, institucional y se empujó hace diez días**. **La pieza que los conecta —el mapeo a
OCDS— no tiene licencia y no se toca desde marzo de 2019.** No es un hueco accidental: es *el*
entregable de ingeniería del plano, y es pequeño, acotado y escribible.

Tercera clase de la misma brecha que esta KB ya medía —pase 14 *motor MIT / configuración sin
licencia*; pase 18 *motor AGPL / reglas del país sin licencia*— y la primera en que lo huérfano es
**un ADAPTADOR y no CONTENIDO NORMATIVO**. La regularidad se mantiene y cambia de naturaleza: *lo
que no se concede es siempre lo que no se puede reescribir desde un estándar público* — y aquí, por
una vez, **sí se puede**, porque el estándar (OCDS) está publicado y el motor está licenciado.

### 🔴 T120 — el gradiente de licencia corre **por función dentro de una sola organización**

`org:open-contracting` (69 repos) reparte licencia por **lo que hace cada pieza**: **BSD-3-Clause a
1.528 B en las cuatro piezas de datos** (banda nueva para esta KB, 4 confirmaciones, mismo titular,
con años de copyright 2017/2018/2019/2021 → **la banda no depende del año**), **MIT en la medición**
de banderas rojas, y **AGPL-3.0 en la validación**.

🔴 **Y el validador invierte la conclusión comercial del pase 18.** Allí (T45) el validador de
conformidad era gratis y del regulador, y se escribía en la propuesta como **reducción de
responsabilidad**. Aquí es **AGPL-3.0**: embebido en un SaaS obliga a abrir el servicio. **El
validador pasa de activo a pasivo según quién lo publique.** `lib-cove-ocds` sirve **899 B**, por
debajo del suelo de ~1.000 B que T39 fijó como firma de «cabecera por referencia», y leerlo lo
confirma: no hay texto de concesión, hay el encabezado AGPL-3.0 de Cove apuntando a `gnu.org`. De
ahí su `NOASSERTION`, **por el motivo correcto** — T39 con acierto predictivo: *el tamaño anunció la
forma antes de abrir el fichero*. Agrava `cove-ocds` (la app Django que lo envuelve, 5★, push
2026-11-09): `NOASSERTION` en la API **y ningún fichero** en 4 ramas × 9 nombres.

### 🔴 T119 — **16 bytes, una sola línea de diferencia, y revierte un veredicto de dos pases**

Los dos `openprocurement.api` sirven la misma Apache-2.0 con 16 bytes de diferencia. Se **diffeó**:

```
190c190
<    Copyright 2019 Quintagroup                      (openprocurement, 11.342 B)
---
>    Copyright [yyyy] [name of copyright owner]      (ProzorroUKR,     11.358 B)
```

Una única línea. Los 16 bytes son **exactamente el coste de rellenar el placeholder del apéndice**.

1. **`11.342 B / 415bdebaf793` entra en la whitelist de digests** como *Apache-2.0 canónica con el
   copyright del apéndice completado*. **Octava** longitud Apache medida por esta KB (10.173 /
   10.850 / 11.338 / **11.342** / 11.356 / 11.357 / 11.358 / 18.096).
2. **`11.358 B / 3b83ef96387f` suma su SEXTA industria** con bytes idénticos.
3. 🔴 **Revierte un veredicto:** el pase 18 (T43) y el de automoción (N71) trataron un marcador de
   plantilla sin rellenar como **defecto**. Aquí **el placeholder es el estado canónico del apéndice
   de la Apache-2.0** —ese apéndice es la plantilla que se copia a las cabeceras de los fuentes, no
   un hueco del LICENSE— y **el repo que lo rellenó es el que se desvía del digest**: un escáner por
   hash **marca al más diligente**. Regla corregida: *en el apéndice de una Apache-2.0 el
   placeholder es canónico; en un MIT y en un README, sigue siendo defecto.*

### ⚠️ Dos advertencias obligatorias antes de usar estas filas

1. **248 repos NO son 248 piezas vivas.** `org:openprocurement` tiene **248 repositorios** (240
   Apache-2.0 / 8 sin licencia sobre 100 muestreados) pero su `pushed_at` es **bimodal: 96 siguen en
   2019-02-27 y sólo 11 se empujaron el 2026-11-30**. Los vivos son el núcleo (`api`, `tender.*`,
   `contracting.api`, `planning.api`). **La cifra que va en una propuesta es once, no 248.**
2. **`pyblp` NO está acreditado ante ninguna autoridad.** No se localizó ninguna autoridad de
   competencia que lo use en una revisión oficial de concentración; los usos hallados son académicos
   y docentes. Se tabula como **motor econométrico de referencia**, nunca como «lo que usa el
   regulador». Dos trampas de instrumento confirmadas de una vez: está en **`master`, no `main`**, y
   el fichero se llama **`LICENSE.txt`**. Y es la **tercera industria con MIT sin línea de título**
   (abre en `Copyright 2021 Jeff Gortmaker and Christopher Conlon`), tras `yolk/valvat` (fiscal) y
   `mickeyl/LTSupportAutomotive` (automoción).

---

## 🆕 Pase 20 (2026-12-01) — autorización de trabajo transfronteriza: **la gestión de expedientes existe en tres regiones y la determinación del deber en ninguna**

**27 URLs verificadas con `git ls-remote` (0 muertas). 19 concesiones leídas por bytes con sha256,
8 ausencias probadas sobre 11 nombres × 3 ramas.**

### 🟢 Gestión de expedientes migratorios — permisiva y ubicada por región

| Repo | Rama | Licencia (byte-read) | Región | push | Qué es |
|---|---|---|---|---|---|
| [`alexander-tinoco/tramex-etl`](https://github.com/alexander-tinoco/tramex-etl) | main | MIT (1.072 B `4edcd9d89276`) | LATAM | 2026-11-02 | ETL + FastAPI + Angular + PostgreSQL que **sustituye la hoja de cálculo compartida** de una agencia migratoria, con credenciales cifradas y pista de auditoría. README en castellano (`clientes`, `trámite`); nombra **Canadá** como destino, o sea es herramienta **LATAM de salida** |
| [`LeeKhim28/immigration-flow`](https://github.com/LeeKhim28/immigration-flow) | main | MIT (1.065 B `19a3e9c2e8d6`) | APAC | 2026-09-30 | Gestión de expedientes **anclada a fuente oficial** para **Malasia**. Su propio README advierte que **aún no hay API de negocio de casos** |
| [`amitsaini2025/migrationmanager2`](https://github.com/amitsaini2025/migrationmanager2) | **master** | **MIT por referencia externa** (README → `opensource.org/licenses/MIT`); **sin fichero** | APAC | **2026-12-01** | CRM migratorio PHP/PostgreSQL con gestión de patrocinio por el empleador y **generación del Form 956** → es **Australia** (el 956 es el formulario de designación de agente migratorio registrado) |
| [`hmcts/ia-case-documents-api`](https://github.com/hmcts/ia-case-documents-api) | **master** | MIT (1.085 B `125fada26ead`) | EMEA | **2026-11-30** | Documentos del expediente de inmigración y asilo del tribunal británico |
| [`hmcts/ia-case-notifications-api`](https://github.com/hmcts/ia-case-notifications-api) | **master** | MIT (1.085 B `125fada26ead`) | EMEA | **2026-11-30** | Notificaciones del mismo expediente |
| [`hmcts/ia-hearings-api`](https://github.com/hmcts/ia-hearings-api) | **master** | MIT (1.103 B `f3785a960db9`) | EMEA | **2026-12-01** | Vistas del tribunal de inmigración y asilo |
| [`hmcts/ia-appeal-frontend`](https://github.com/hmcts/ia-appeal-frontend) | **master** | MIT (1.085 B `125fada26ead`) | EMEA | 2026-11-26 | Frontend de apelación del apelante |

**Siete filas.** `hmcts` es **clúster ya conocido** (pase 14); se tabulan aquí sus satélites de
inmigración, que no lo estaban.

### 🟢 La capa de datos de autorización de trabajo (EEUU) — ver `repos/trending.md` para el detalle

| Repo | Rama | Licencia (byte-read) | ★ | Qué aporta |
|---|---|---|---|---|
| [`ian-nason/dol-visas-database`](https://github.com/ian-nason/dol-visas-database) | main | Código **MIT** / datos **dominio público**, declarado en README; sin fichero | 0 | LCA + PERM en DuckDB, ~9 M de filas declaradas |
| [`charlesrhoward/h1b-bench`](https://github.com/charlesrhoward/h1b-bench) | main | MIT (1.073 B `3df7a5d0c275`) | 1 | `xlsx → parquet` FY2020–FY2026 |
| [`pruhnav/sponsorscan`](https://github.com/pruhnav/sponsorscan) | main | MIT (1.074 B `dc75a51d6aba`) | — | LCA × APIs de bolsas de empleo |
| [`aidanmcjones/h1b-filed-wages-dataset`](https://github.com/aidanmcjones/h1b-filed-wages-dataset) | main | **CC0-1.0** (7.047 B `6d489af62926`) | 0 | Percentiles de salario declarado |
| [`armanckeser/uscis-tracker`](https://github.com/armanckeser/uscis-tracker) | main | **AGPL-3.0** (34.514 B `57a9b9d51309`) | 4 | Diferencias en expedientes myUSCIS |
| [`aayushga/uscis-case-cohort-analyzer`](https://github.com/aayushga/uscis-case-cohort-analyzer) | main | MIT (1.064 B `26a4ba9100d9`) | 0 | Cohortes de I-765 |

> 🔬 **AGPL-3.0 a 34.514 B es un TERCER tamaño distinto en esta flota.** automotive registró
> 34.260 B (`traconiq/tachoparser`) y 34.523 B (`OCA/fleet`) con la **misma etiqueta**. Ahora
> 34.514 B. Tres repos, tres tamaños, una sola etiqueta: el control de bytes sigue siendo el único
> test, y el `sort=stars` sigue enterrando lo vivo (`uscis-tracker`, **4★ y pusheado ayer**, queda
> debajo de repos de 2019).

### 🔴 Lo que NO es entregable en este plano (8 ausencias probadas)

| Repo | ★ | Por qué |
|---|---|---|
| [`darkmirage/uscis-case-viewer`](https://github.com/darkmirage/uscis-case-viewer) | **9** | Sin fichero (11 nombres × 3 ramas) y **sin la palabra «licencia» en el README**. Es el 2.º más estrellado del plano |
| [`nikhilsahu07/Immigration-Copilot`](https://github.com/nikhilsahu07/Immigration-Copilot) | **12** | **El más estrellado del plano.** Su README tiene `## License` y debajo, literalmente, `MIT` — **abreviatura sola**: sin titular, sin año, sin texto y sin fichero |
| [`jurat11/filed`](https://github.com/jurat11/filed) | 0 | Sin fichero; README de 10.560 B **sin una sola mención de licencia** |
| [`rocklion200-spec/oflc-data-explorer`](https://github.com/rocklion200-spec/oflc-data-explorer) | 0 | Ídem |
| [`vireonanalytics/h1b-sponsor-explorer`](https://github.com/vireonanalytics/h1b-sponsor-explorer) | 0 | Declara libertad **del dato**, nada **del código** |
| [`dungnotnull/visa-…-agent-skill`](https://github.com/dungnotnull/visa-immigration-application-support-agent-skill) | 6 | **Delegación circular**: «See the repository for details» y no hay fichero |
| [`mirabello-consultancy/mcp-server`](https://github.com/mirabello-consultancy/mcp-server) | 0 | `NOASSERTION` = **propietaria**, *all rights reserved* |
| [`gmdavid91/myspainvisa-mcp`](https://github.com/gmdavid91/myspainvisa-mcp) | 0 | Sin fichero ni concesión |

> 🧮 **Los DOS repos más estrellados del plano no son entregables, y por dos motivos distintos**
> (ausencia total vs. abreviatura sin texto). Es la inversión exacta de automotive, donde el más
> estrellado **sí** era usable porque su README traía la concesión MIT completa. La regla que
> sobrevive a los dos casos: **lo que decide no es la presencia de un fichero ni la de una mención,
> es la presencia de una CONCESIÓN con titular y texto.**

> 🛠️ **DEFECTO DE INSTRUMENTO, Y CONTRADICE LA REGLA DEL PASE 16 DE healthcare.** Esa regla decía
> que `gh api repos/{owner}/{repo}` da 403 para repos no adjuntados mientras `search/repositories`
> **devuelve los mismos campos**. Aquí `search/repositories` con `q=repo:pruhnav/sponsorscan`
> devolvió **`total_count: 0`** — y `git ls-remote` resuelve el repo, y `raw.githubusercontent`
> entrega su LICENSE de 1.074 B. Lo mismo con `lasya3/sponsorscan`. **El índice de búsqueda no es un
> test de existencia** (un repo reciente puede no estar indexado); el único test es `git ls-remote`.
> Las 27 URLs de este pase se verificaron así, no por búsqueda.
> *(Y el par `pruhnav` / `lasya3` es byte-idéntico, 1.074 B `dc75a51d6aba`, **con el mismo titular** —
> `lasya3` es un fork que conservó el copyright original: se tabula sólo el canónico.)*

---

## 🆕 2026-12-01 (pase 21) — los cimientos de la PRESENTACIÓN: **el formato publicado tiene ecosistema; la pasarela acreditada no tiene nada**

10 repos, **10 URLs resueltas con `git ls-remote`** (0 muertas) y **10 estados de licencia
establecidos por lectura de bytes**, no por etiqueta de la API.

| Repo | Licencia (leída por bytes) | Región | ★ / forks | Último push | Por qué es cimiento |
|---|---|---|---|---|---|
| [ustaxcourt/ef-cms](https://github.com/ustaxcourt/ef-cms) | 🟢 **Dominio público de los EE. UU. + renuncia mundial** (1.326 B `e53f9b952237`) | North America | **111★ / 56** | **2026-12-01** | **El buque insignia del plano: un sistema de presentación electrónica y gestión de expedientes EN PRODUCCIÓN en un tribunal federal, desarrollado en abierto.** Es el *US Tax Court*. 319 *issues* abiertas y push de hoy. |
| [oasis-tcs/legalxml-courtfiling-5.0-spec](https://github.com/oasis-tcs/legalxml-courtfiling-5.0-spec) | ⚠️ **Términos IPR de OASIS** (1.288 B `bfcdbf8f8428`) — **NO es licencia OSI** | Global | 5★ / 0 | 2019-05-16 | La especificación ECF 5.0 **con los esquemas y ejemplos**. Los XSD son la representación *normativa* de los mensajes: sin ellos no hay conformidad. |
| [oasis-tcs/legalxml-courtfiling-5.0-bouml](https://github.com/oasis-tcs/legalxml-courtfiling-5.0-bouml) | ⚠️ **Términos IPR de OASIS** (1.445 B `089c87740ced`) — **NO es licencia OSI** | Global | 7★ / 1 | 2026-01-03 | Los modelos UML de ECF 5.0 bajo control de versiones por el propio comité técnico. Es el repo del plano con mantenimiento más reciente del lado del estándar. |
| [digidigital/openXJV](https://github.com/digidigital/openXJV) | **GPL-3.0** (35.149 B `3972dc9744f6`) | EMEA | 16★ / 1 | 2026-06-18 | Visor de ficheros **XJustiz**, el formato con el que tribunales, abogados y fiscalía se intercambian expedientes en Alemania. Copyleft fuerte: **no vendorizar en un entregable propietario.** |
| [l-pagel/X.Justiz.Core](https://github.com/l-pagel/X.Justiz.Core) | **MIT** (1.071 B `093f3d97bbc9`, *Copyright (c) 2025 Lukas M. Pagel*) | EMEA | 3★ / 0 | 2026-02-03 | Esquema ligero de intercambio de datos legales sobre X.Justiz. **La pata permisiva del formato alemán** — la que `openXJV` (GPL) no puede ser. |
| [beaexpert/akteneinsicht-api](https://github.com/beaexpert/akteneinsicht-api) | 🟢 **GPL-2.0-only OR BSD-3-Clause** (331 B `938a1a87f47c`, con línea `SPDX-License-Identifier`) | EMEA | 0★ / 0 | 2026-11-27 | Cliente Python de la API *Akteneinsicht* (vista de autos) de **beA**, el buzón electrónico obligatorio de la abogacía alemana. **Se puede elegir BSD-3**: entregable propietario viable. |
| [openjustice-in/ecourts](https://github.com/openjustice-in/ecourts) | **GPL-3.0** (35.149 B `3972dc9744f6`) | APAC | **73★ / 20** | 2026-11-22 | La librería de referencia para extraer resoluciones de los tribunales indios del sistema **eCourts**. El repo más estrellado del plano en APAC. |
| [legalize-kr/legalize-pipeline](https://github.com/legalize-kr/legalize-pipeline) | 🟢 **MIT OR Apache-2.0** — doble, en `LICENSE-MIT` (1.107 B `c722cda3952f`) y `LICENSE-APACHE` (11.381 B `7377ca5a1bd8`) | APAC | 33★ / 12 | 2026-11-28 | Recolección y gestión de **normas, jurisprudencia, reglas administrativas y normativa autonómica** de Corea. La API de GitHub declara **sólo Apache-2.0 y oculta la opción MIT**. |
| [legalize-kr/precedent-kr](https://github.com/legalize-kr/precedent-kr) | 🟡 **Grant PARTIDO POR CAPA**: texto de las sentencias = **obra pública del Gobierno coreano**; estructura y metadatos = **MIT** (declarado en `README` §라이선스, **sin fichero `LICENSE`**) | APAC | **139★ / 37** | **2026-12-01** | La jurisprudencia coreana **como repositorio Git**: cada sentencia es un Markdown y **la fecha de fallo es la fecha del commit**. Datos del 국가법령정보센터 OpenAPI. Ver la advertencia de *force-push* abajo. |
| [ragrezende/doc-fracionado](https://github.com/ragrezende/doc-fracionado) | **MIT** (1.071 B `306b8646dc75`, *Copyright (c) 2026 Rafael Rezende*) | LATAM | 0★ / 0 | 2026-11-05 | Parte PDFs para el **peticionamento eletrônico** de Projudi, PJe y e-SAJ, en el navegador. Resuelve el límite de tamaño de fichero que impone cada tribunal brasileño — un problema de presentación, no de contenido. |

> 🔴 **`precedent-kr` AVISA DE QUE PUEDE REESCRIBIR SU PROPIA HISTORIA, y eso choca de frente con el
> uso que invita a hacer.** El `README` (línea 7) advierte: si mejora la tubería de recolección,
> **ejecutará `force-push` para reconstruir el histórico completo y TODOS los hashes de commit
> cambiarán**, y pide a quien lo use `git fetch --all && git reset --hard origin/main`. El repo
> propone la fecha de commit como dato con significado jurídico (la fecha de fallo) y a la vez
> **declara que el commit no es estable.** Si un dictamen cita «la sentencia en el commit `abc1234`»,
> esa cita puede dejar de resolver. **Uso recomendado: espejo propio, inmutable y fechado, igual que
> el reconciliador de registro de NA (`P59`).** No es un defecto oculto: está escrito arriba del
> README, y por eso se puede planificar.

> ⚠️ **Los XSD de OASIS no son software libre, y la tabla lo dice en vez de etiquetarlos «Other».**
> Los dos repos de OASIS llevan un fichero de licencia que remite a la política IPR de OASIS
> (`oasis-open.org/policies-guidelines/ipr`), **no** a MIT/Apache/BSD. Implementar el estándar es
> una cosa; **vendorizar los XSD normativos en un entregable es otra** y exige revisión legal previa.
> Dato de control: el repo del comité y un IEPD de un tercero (`cabralje/ecf5-iepd`, 1★) llevan el
> **mismo fichero byte a byte** (1.445 B `089c87740ced`): los términos del organismo de normalización
> **se propagan a los repos de terceros**. Y el mismo texto aparece en **dos serializaciones**
> distintas — HTML (1.445 B) y Markdown (1.288 B `bfcdbf8f8428`) — o sea **una misma concesión con
> dos huellas**: el hash identifica el fichero, nunca la concesión.

> 🧪 **Controles de bytes de este pase, y uno cruza dos industrias.**
> **(1)** El GPL-3.0 de **35.149 B `3972dc9744f6`** aparece aquí en `digidigital/openXJV` (Alemania) y
> en `openjustice-in/ecourts` (India) — y es **el mismo hash que la KB de automotive registró** para
> `mbolaric/esm-parser` (Italia) y `lfeabreu/cronotacografoAPI` (Brasil). **Cuatro repos, dos
> industrias, cuatro países.**
> **(2)** `open-legal-products/mike` (ya en esta KB) lleva AGPL-3.0 de **34.523 B `0d96a4ff68ad`**,
> **byte-idéntico al de `OCA/fleet`** registrado en automotive.
> **(3)** **Cuatro MIT de exactamente 1.071 B con CUATRO hashes distintos** (`a2j-xjustiz-bridge`
> `284e1e700c13`, `X.Justiz.Core` `093f3d97bbc9`, `doc-fracionado` `306b8646dc75`,
> `mcp-juridico-brasil` `60b537c4c47d`): difieren sólo en titular y año.
> **(4)** Apache-2.0 va ya por **cinco formas de bytes** en la flota: 11.358 `cfc7749b96f6`
> (canónico, 5 repos entre automotive y education), 11.357 `c71d239df917` (`DataJUD_API_CALLER`,
> **un byte de diferencia** — casi seguro un salto de línea final), 11.381 `7377ca5a1bd8`, 11.314
> `a0a36f656691` y 10.293 `cb3734cc8c17`. **Ni la etiqueta ni el tamaño identifican una concesión.**

## 🆕 Pase 22 (2026-12-02) — los cimientos de la **PRUEBA**: el motor del forense mundial **no tiene fichero de licencia en la raíz**, tiene un **MAPA**

> Los cimientos de este plano son adoptables casi enteros, pero **ninguna escalera de nombres de
> fichero los clasifica bien**. Las dos formas nuevas de ubicación del grant están abajo.

### Los cimientos, medidos por bytes

| Repo | Licencia **medida sobre fichero** (tamaño + `sha256-12` + primera línea) | Papel en el plano |
|---|---|---|
| [sleuthkit/sleuthkit](https://github.com/sleuthkit/sleuthkit) | **NO HAY FICHERO EN RAÍZ** → directorio `licenses/` con **8 documentos** + `licenses/README.md` 7.010 B `86c85ba79614` que los **mapea por ruta** | El motor. Parseo de sistemas de ficheros y volúmenes: lo que hay debajo de casi todo lo demás |
| [sleuthkit/autopsy](https://github.com/sleuthkit/autopsy) | **Apache-2.0** en `LICENSE-2.0.txt` · 11.358 B `cfc7749b96f6` | La plataforma GUI/informes sobre ese motor; módulo de informe CASE-UCO incluido |
| [log2timeline/plaso](https://github.com/log2timeline/plaso) | **Apache-2.0** · 11.358 B `cfc7749b96f6` | Motor de super-*timeline*: extrae y normaliza marcas de tiempo de cientos de formatos |
| [google/timesketch](https://github.com/google/timesketch) | **Apache-2.0** · 11.358 B `cfc7749b96f6` | Análisis colaborativo de *timelines* (ingiere plaso y Hayabusa) |
| [google/turbinia](https://github.com/google/turbinia) | **Apache-2.0** · 11.358 B `cfc7749b96f6` | Orquestación distribuida de tareas forenses — el *scheduler* de la adquisición |
| [casework/CASE](https://github.com/casework/CASE) | **Apache-2.0** · 11.357 B `c71d239df917` | La **ontología de intercambio**. Nació en 2014 (DC3 + MITRE) como DFAX; desde dic-2021 es proyecto de la **Linux Foundation** (Cyber Domain Ontology) |
| [ucoproject/UCO](https://github.com/ucoproject/UCO) | **Apache-2.0** · 11.357 B `c71d239df917` | Unified Cyber Ontology: el padre de CASE |
| [ForensicArtifacts/artifacts](https://github.com/ForensicArtifacts/artifacts) | **Apache-2.0** · 11.325 B `cb5e8e7e5f4a` | Catálogo declarativo de artefactos forenses — *qué* recoger, como datos, no como código |
| [omerbenamram/evtx](https://github.com/omerbenamram/evtx) | **DOBLE a elección**: `LICENSE-APACHE` 11.357 B `c71d239df917` + `LICENSE-MIT` 1.080 B `aad11becbdd4`; `Cargo.toml` declara `license = "MIT/Apache-2.0"` | Parser de Windows Event Log (v0.15.1) — el formato donde vive la mitad de la prueba corporativa |
| [VirusTotal/yara](https://github.com/VirusTotal/yara) | **BSD-3** en `COPYING` · 1.493 B `efdabc1c1f65`, **primera línea = una línea de copyright**, no un título | Motor de reglas de coincidencia; el *grep* del forense |
| [volatilityfoundation/volatility3](https://github.com/volatilityfoundation/volatility3) | ⚠️ **Volatility Software License 1.0** · 3.910 B `6e905a859f6d` — **NO es GPL** y su copyleft **alcanza al envoltorio** | Análisis de memoria. Ver T111: condiciona al agente que lo ejecuta |
| [Velocidex/velociraptor](https://github.com/Velocidex/velociraptor) | ⚠️ **AGPL-3.0** · 26.863 B `7ac06516da1f` | Recolección de artefactos en flota de endpoints. Copyleft de red: cuidado con el SaaS |
| [Yamato-Security/hayabusa](https://github.com/Yamato-Security/hayabusa) | ⚠️ **AGPL-3.0** · 34.353 B `cf968c541adc` | Timeline y detección sobre Windows Event Log (Sigma) |
| [Velocidex/WinPmem](https://github.com/Velocidex/WinPmem) | **Apache-2.0** · 11.365 B `81c873e2863d` | Adquisición de memoria física en Windows — el primer eslabón de la cadena |
| [obsidianforensics/hindsight](https://github.com/obsidianforensics/hindsight) | **Apache-2.0** en `LICENSE.md` · 11.341 B `e409e00dd563` | Forense de historial de navegadores basados en Chromium |
| [forensicmatt/RustyUsn](https://github.com/forensicmatt/RustyUsn) | **Apache-2.0** · 11.343 B `c8fc4885bb0a` | Parser del USN Journal de NTFS (creación/borrado de ficheros) |
| [cado-security/cloudgrep](https://github.com/cado-security/cloudgrep) | **Apache-2.0** · 11.357 B `c71d239df917` | Búsqueda directa en almacenamiento de objetos de cloud (S3/Azure/GCS) |
| [WithSecureLabs/chainsaw](https://github.com/WithSecureLabs/chainsaw) | ⚠️ **GPL-3.0** en **`LICENCE`** (ortografía británica, **sin `S`**) · 35.142 B `d62f065830aa` | Búsqueda y detección rápida sobre Event Logs |
| [Cugu/awesome-forensics](https://github.com/Cugu/awesome-forensics) | **CC0-1.0** · 6.555 B `36ffd9dc085d` | El censo de la comunidad — útil como índice, es *contenido*, no código |

**19 filas, 19 repos reales verificados con `git ls-remote` en el momento de publicar, 0 muertos,
0 filas de cabecera o de ejemplo.**

### T112 — FORMA DE UBICACIÓN DEL GRANT **nº 6**: el nombre canónico del *documento*, no del fichero

`sleuthkit/autopsy` **sí** tiene Apache-2.0 en la raíz, pero el fichero se llama **`LICENSE-2.0.txt`** —
el nombre con el que la Apache Software Foundation publica el *documento*, no el nombre con el que un
repositorio nombra su licencia. Una escalera de 8 nombres convencionales (`LICENSE`, `LICENSE.txt`,
`LICENSE.md`, `COPYING`, `LICENCE`, `License.txt`, `NOTICE`, `LICENSE-OFL`) **da «sin licencia» sobre la
plataforma forense abierta más usada del mundo**. Está además duplicado en `ImageGallery/LICENSE-2.0.txt`.

### T113 — FORMA nº 7, y es la importante: el grant **no está en un fichero, está en un MAPA**

`sleuthkit/sleuthkit` no tiene licencia en la raíz bajo **ningún** nombre. Tiene un directorio
`licenses/` con **ocho documentos** —`Apache-LICENSE-2.0.txt`, `GNUv2-COPYING`, `GNUv3-COPYING`,
`IBM-LICENSE`, `cpl1.0.txt`, `bsd.txt`, `mit.txt`— y un **`README.md` que asigna licencia por ruta**.
Leído entero, ese README reparte **~22 globos de ruta entre 10 regímenes distintos**:

- **`tsk/` (el núcleo)**: **IBM Public License 1.0** (11.954 B `c44ddab37556`, primera línea
  `IBM PUBLIC LICENSE VERSION 1.0 - CORONER TOOLKIT UTILITIES`) heredada del *Coroner's Toolkit* de
  Wietse Venema (1997-1999), y **Common Public License 1.0** (11.613 B `7b47225a5b77`) desde TASK
  (2002-2003, Brian Carrier / @stake). **IPL y CPL no son permisivas al estilo MIT/Apache**: tienen
  cláusula de **represalia por patentes** y deber de ofrecer fuente, y son **incompatibles con la GPL**.
- **Apache-2.0**: `bindings/java/src/org/sleuthkit/datamodel/*`, **`case-uco/*`** (80 ficheros),
  `rejistry++/*`, `ossfuzz/*.cc`.
- **CPL-1.0**: `bindings/java/jni/*`, `debian/*`, `tests/*`.
- **GPL-2**: `tools/srchtools/srch_strings.c`. **GPL-3-or-later**: `m4/ax_pthread.m4`.
- **BSD-3**: `samples/*`, `tsk/fs/lzvn.c` (Apple). **MIT**: `tsk/auto/guid.cpp`.
- **Dominio público**: `tools/fiwalk/*` (`COPYING` 1.252 B `9bb97c5dbca2`, primera línea
  «*Except as noted below, fiwalk source code is public domain*»), `tsk/base/XGetopt.c`,
  `tsk/base/sha1c.c`, `tsk/auto/sqlite3.c`.
- **Licencias *ad hoc* con deber de NOMBRAR**: `tsk/base/md5c.c` es la licencia **RSA Data Security de
  1991**, que exige identificar el código como «*RSA Data Security, Inc. MD5 Message-Digest Algorithm*»
  en todo material que lo mencione, y en las obras derivadas como «*derived from*». También
  `tsk/base/tsk_unicode.c` (licencia Unicode, Inc.) y `tools/fiwalk/src/base64.cpp` (ISC/IBM).

**Consecuencia operativa, y es la que hay que poner en el SOW:** `grep -r LICENSE` en la raíz del motor
forense de referencia **no devuelve nada**, y un escáner SPDX lo marca como *unlicensed*. No es que no
haya grant: **hay diez**, y el del núcleo (`tsk/`) es weak-copyleft con represalia de patentes. Es el
**falso negativo peligroso**: la ausencia aparente invita a asumir «sin restricciones» cuando la verdad
es «restricciones que dependen del subárbol que vendorices».

### T114 — y aquí el plano se cierra sobre sí mismo: **el fichero que la ley convierte en prueba es el peor licenciado del árbol**

`md5c.c` y `sha1c.c` son **las implementaciones del hash**. Y el hash es exactamente el artefacto que
la **FRE 902(14)** estadounidense, el **§63 de la BSA** india y la doctrina brasileña de cadena de
custodia elevan a instrumento jurídico de autenticidad. Dicho de otro modo: **el único fichero del
stack cuya SALIDA la ley nombra como prueba** lleva una licencia RSA de 1991 con deber de atribución
nominal, y su compañero SHA-1 es una adaptación en dominio público del *Python Cryptography Toolkit*
de 1995. El acto jurídicamente operativo lo produce la parte menos convencionalmente licenciada del árbol.

### La isla permisiva dentro del árbol copyleft (y es la vía de integración)

`case-uco/java/**` son **80 ficheros bajo Apache-2.0 dentro de un árbol cuyo núcleo es IPL/CPL**, y
`autopsy` trae `Core/src/org/sleuthkit/autopsy/report/modules/caseuco/CaseUcoReportModule.java` con
*bundles* de localización (incluidos `_ar` y `_ja`). **La frontera de interoperabilidad —exportar a
CASE/UCO— es la parte permisiva.** Para Globant eso significa: no vendorizar el motor; **hablar CASE-UCO
con él** y quedarse en el lado Apache del muro.

### Huecos declarados de verdad (buscados y vacíos)

- **Ninguna herramienta abierta produce una certificación de la FRE 902(14)** (búsqueda dirigida). Las
  que existen son para el **§63 indio**, y están en `agents/top.md` de este pase.
- `USEPA/COC` —la herramienta de cadena de custodia de la **agencia ambiental federal de EEUU**— está
  **VIVA y SIN FICHERO DE LICENCIA** bajo 8 nombres × 3 ramas. Que una obra del gobierno federal de
  EEUU no sea *copyrightable* en el país (17 U.S.C. §105) **no es un grant**, y no se presenta como tal.
- **Cero repos** que calculen el **deber** (qué régimen de prueba aplica a un expediente según la
  región): los 19 cimientos de arriba **adquieren y analizan**; ninguno **decide**.

---

## 🆕 Pase 23 (2026-12-04) — cimientos del plano de la **EJECUCIÓN**, y el reparto permisivo/copyleft que decide el entregable

> Verificación por **doble canal**, igual que los pases anteriores: `search/repositories` (existencia,
> SPDX declarado, ★, `pushed_at`, rama, `archived`) **+ lectura byte a byte del fichero de licencia
> sobre `/HEAD/`** probando seis nombres (`LICENSE`, `LICENSE.md`, `LICENSE.txt`, `COPYING`,
> `LICENCE`, `UNLICENSE`). **Las dos columnas discrepan en 3 de 19 repos**, y las tres veces gana la
> lectura por bytes.

### ★★★ El reparto que hay que entender antes de cotizar: **la PLATAFORMA es copyleft, el TOOLING es permisivo**

El ecosistema de **Free Law Project** es, con diferencia, el cimiento real de datos judiciales
abiertos del mundo. Y está partido por una frontera de licencia **limpia y deliberada**:

| Repo | Licencia **leída por bytes** | ★ | Último push | Papel |
|---|---|---|---|---|
| [freelawproject/courtlistener](https://github.com/freelawproject/courtlistener) | 🚫 **AGPL-3.0** · 35.139 B `8774cb71082f` en `LICENSE.txt` — la API decía **`NOASSERTION`** | **1.081★** | **2026-12-03** | **La plataforma**: archivo buscable de datos judiciales de EEUU (opiniones, *dockets*, PACER/RECAP). **Copyleft de red ⇒ NO empotrable en entregable propietario.** |
| [freelawproject/litigant-portal](https://github.com/freelawproject/litigant-portal) | 🚫 **AGPL-3.0** · 34.846 B `bc34b7c15d56` — también `NOASSERTION` en la API | 24★ | **2026-12-03** | Portal de **acceso a la justicia** para el litigante. En esta KB `self-represented` estaba a **0**: es el primer activo de ese eje. AGPL. |
| [freelawproject/juriscraper](https://github.com/freelawproject/juriscraper) | ✅ **BSD-2-Clause** · 1.299 B `f65e400a4777` | **671★** | **2026-12-02** | **El scraper** de webs judiciales americanas con metadatos. Permisivo. |
| [freelawproject/eyecite](https://github.com/freelawproject/eyecite) | ✅ **BSD-2-Clause** · 1.326 B `db2c3c974a69` | 307★ | **2026-12-01** | Detecta **citas legales** en cualquier bloque de texto. El `citator` estaba a **0** en esta KB. |
| [freelawproject/x-ray](https://github.com/freelawproject/x-ray) | ✅ **BSD-2-Clause** · 1.326 B (mismo `sha` que `eyecite`) | 838★ | 2026-11-20 | Detecta **tachaduras mal hechas** en un PDF. El repo más estrellado y permisivo del ecosistema. |
| [freelawproject/courts-db](https://github.com/freelawproject/courts-db) | ✅ **BSD-2-Clause** · 1.326 B (idéntico) | 120★ | **2026-12-01** | Base de datos de **tribunales**. Es la tabla que falta en casi todo *engagement* judicial. |
| [freelawproject/reporters-db](https://github.com/freelawproject/reporters-db) | ✅ **BSD-2-Clause** (API; familia idéntica) | 143★ | 2026-11-30 | Base de datos de **repertorios de jurisprudencia**. |
| [freelawproject/doctor](https://github.com/freelawproject/doctor) | ✅ **BSD-2-Clause** (API) | 140★ | 2026-11-26 | Microservicio de **conversión documental a escala**. |
| [freelawproject/courtlistener-api-client](https://github.com/freelawproject/courtlistener-api-client) | ✅ **BSD-2-Clause** · 1.326 B (idéntico) | 34★ | 2026-11-30 | **SDK Python** de la API de CourtListener — la vía permisiva de hablar con la plataforma AGPL. |
| [freelawproject/inception](https://github.com/freelawproject/inception) | ✅ **BSD-2-Clause** (API) | 68★ | 2026-09-04 | Microservicio de **embeddings** sobre bloques de texto. |
| [freelawproject/ai-research](https://github.com/freelawproject/ai-research) | ✅ **BSD-3-Clause** (API) | 40★ | **2026-12-02** | Resultados de sus proyectos de investigación en IA legal. **Nótese: 3-Clause, no 2-Clause.** |
| [freelawproject/recap-chrome](https://github.com/freelawproject/recap-chrome) | ⚠️ **GPL-3.0** (API) | 84★ | 2026-08-04 | Extensiones de navegador de RECAP. Copyleft, y es *cliente*, no librería. |

> **LA LECTURA QUE SE VENDE: se puede construir un entregable propietario con TODO el tooling de Free
> Law Project (BSD-2/BSD-3: scraping, citas, tribunales, repertorios, conversión, embeddings, SDK) y
> consumir CourtListener COMO SERVICIO a través de su API con el SDK permisivo, SIN tocar el código
> AGPL de la plataforma.** La frontera no es un obstáculo: **es el diseño**, y está puesta exactamente
> donde conviene. Lo que **no** se puede hacer es *forkear* CourtListener o el `litigant-portal` dentro
> de un producto cerrado.

> ★ **CALIBRACIÓN, Y ES EL CONTRARIO EXACTO DE UN HALLAZGO DE `enterprise` 36.** Allí se registró que
> «seis ficheros Apache-2.0 del mismo plano tienen seis `sha` distintos». Aquí, **cuatro repos
> distintos de la misma organización comparten el fichero BSD-2-Clause BYTE A BYTE**: `eyecite`,
> `x-ray`, `courts-db` y `courtlistener-api-client`, los cuatro **1.326 B `db2c3c974a69`**. Y
> `juriscraper`, de la misma casa, **NO** coincide: **1.299 B `f65e400a4777`**, porque su copyright es
> *2009* y **le falta la línea de título `BSD 2-Clause License`** que los otros cuatro sí llevan (con
> copyright *2020*). **Conclusión: la identidad byte a byte es señal de UNA ORGANIZACIÓN QUE
> PLANTILLÓ, no de la licencia; y 27 B de diferencia dentro de la misma casa y la misma licencia
> confirman otra vez que el tamaño no discrimina nada. HASH O NADA.**

### Los dos AGPL de la misma casa no son el mismo fichero — y la causa está medida

`courtlistener` (35.139 B) y `litigant-portal` (34.846 B) son **ambos AGPL-3.0 y difieren en 293 B**.
Se hizo `diff`: la diferencia es **el año de copyright** (*2010* vs *2025*, ambos «Free Law Project»)
**más deriva de espacios en blanco** — dobles líneas en blanco, la sangría del aviso de la FSF y
`PURPOSE.  See` con dos espacios frente a `PURPOSE. See` con uno. **Ni una palabra del grant cambia.**
Esto **extiende** la explicación de `enterprise` 36 sobre los gemelos MIT: la variable no es sólo el
nombre del titular; en los copyleft largos es **el año más la deriva tipográfica**. **El tamaño sigue
sin discriminar nada en NINGUNA familia de licencia.**

### Cimientos del plano propiamente dicho — y aquí el cimiento no es un repo, es un VOLCADO

**No existe ni un repositorio fundacional de la ejecución de sentencias.** Lo que hay que registrar,
porque es lo que un *engagement* va a usar, son las **fuentes de datos públicas** sobre las que los
diez repos del `agents/top.md` de este pase están construidos. Esto reproduce la regla del **pase 20**
(«el Estado publica un VOLCADO, no un trámite») en un plano distinto:

| Fuente | Región | Qué publica | Cómo la consume la oferta abierta hoy |
|---|---|---|---|
| **Portale Vendite Pubbliche (PVP)** | EMEA (Italia) | Subastas judiciales de todos los tribunales italianos | 4 repos independientes (`aste-italia`, `aste-data`, `italy-judicial-auctions-scraper`, `AsteGiudiziarie`) — **ninguno con licencia permisiva salvo un Unlicense** |
| **Subastas del BOE** | EMEA (España) | Subastas judiciales en el boletín oficial | 2 repos (`subastas-boe`, `subastas-boe-web`), **los dos sin fichero de licencia** |
| **Portal de la Rama Judicial** | LATAM (Colombia) | Publicaciones y catálogo de juzgados | `lombana-camilo/judicial-auction` (**MIT**) |
| **Portales de subastas judiciales y privadas** | LATAM (Argentina) | Subastas con histórico de precios | `josebarnetche/auction-scraper` (**MIT**) |
| **Datos de subastas de los tribunales** | APAC (Taiwán) | Subastas de inmuebles adjudicados | `kscheng5201/judicial-auction-valuator` (sin licencia) |
| **CourtListener / RECAP** | North America | Opiniones, *dockets* y documentos de PACER | SDK **BSD-2-Clause** sobre plataforma **AGPL-3.0** |

> ⚠️ **HUECOS DECLARADOS, QUE NO ES LO MISMO QUE SILENCIO.** (a) **No se localizó ningún registro
> público, en ninguna región, de *sentencias pendientes de cobro*** — los Estados publican el **activo
> subastado**, nunca el **título impagado**; el acreedor es el único que sabe que se le debe. (b) **No
> se buscaron en profundidad** los registros de insolvencia interconectados de la UE ni Apache OFBiz /
> Dolibarr en el eje de cobro. (c) `Gerichtsvollzieher` devuelve **un (1)** repositorio en todo GitHub
> y es una carta a un particular de 2017, MPL-2.0: **la figura del agente ejecutor alemán no tiene
> ninguna representación en código abierto.**

## 🆕 Pase 24 (2026-12-04) — cimientos del plano de la **ACCIÓN COLECTIVA**: el cimiento es un REGISTRO, y su licencia no está donde la busca ninguna máquina

### ★★★ Lo que sí existe, medido sobre los datos primarios y no sobre el README

El cimiento de este plano no es un motor ni una plataforma: es **el registro de *settlements*
abiertos con sus plazos**. Existen **dos**, los dos se actualizaron **el día de este pase**, y los
dos fueron clonados y medidos fila a fila (no descritos desde su ficha).

| Registro | Repo | Licencia **real** | Filas | Esquema | Actualización |
|---|---|---|---|---|---|
| Claimday | [`96ssg/class-action-settlements-data`](https://github.com/96ssg/class-action-settlements-data) | **CC BY 4.0 — declarada SOLO en el README, sin fichero de licencia** | **265** | 7 columnas: `name,category,payout,proof_required,claim_deadline,official_claim_site,claimday_page` | diaria, por `update.sh` verificado en el árbol |
| SettleSignal / ClaimFinder | [`rezearcher/open-class-action-settlements`](https://github.com/rezearcher/open-class-action-settlements) | **CC BY 4.0 — declarada SOLO en el README, sin fichero de licencia** | **126** | 5 columnas: `name,deadline,official_url,details_url,source` | diaria, trabajo automatizado |

**`open-settlements.csv` son 61.799 B reales y `settlements.csv` 28.368 B (+ `settlements.json`
39.922 B).** No son esqueletos: son datos.

### ★★★ DEFECTO DE METADATOS DE LICENCIA **nº 14** PARA ESTA KB — **EL *GRANT* QUE VIVE EN EL README**

Los trece defectos anteriores de la flota iban en una dirección: **la etiqueta promete más de lo que
concede** (el `NOTICE` que añade telemetría de `retail` 11; el `NOTICE` que resta `prompts/` de
`enterprise` 13; el `NOASSERTION` que esconde tres licencias incompatibles del pase 23 de esta KB).
**Este es el inverso exacto, y se repite en DOS repos independientes del mismo plano:**

- `gh api .../search/repositories` devuelve **`license: null`** para ambos.
- El barrido de **diez** nombres de fichero (`LICENSE`, `LICENSE.md`, `LICENSE.txt`, `LICENCE`,
  `LICENSE-MIT`, `COPYING`, `UNLICENSE`, `NOTICE`, `NOTICE.txt`, `NOTICE.md`) devuelve **404 en los
  diez, en los dos repos**.
- Y sin embargo **ambos README conceden CC BY 4.0 de forma expresa y con cadena de atribución
  concreta**: Claimday pide acreditar `"Claimday (claimday.96ssg.com)"` **con enlace**; SettleSignal
  declara que las filas con `source = SettleSignal` vienen de `settlesignal.com` bajo CC BY 4.0 y
  que **la compilación se ofrece también bajo CC BY 4.0**.

> **REGLA NUEVA Y OPERATIVA: EN LOS REPOS DE *DATOS* LA CONCESIÓN SUELE ESTAR EN LA PROSA, NO EN EL
> ÁRBOL.** Un barrido de licencias que solo mira ficheros —el que prescriben los pases 22 y 23 de
> esta KB, y el que usa GitHub— **declara «sin licencia» material que SÍ se puede usar**, y por el
> camino tira el dato más caro: **la cadena de atribución exacta**. Consecuencia para un entregable:
> estos dos registros **son utilizables**, pero obligan a **arrastrar la atribución**, y **ningún
> *gate* automático de licencias de un pipeline de CI lo va a detectar**. El matcher corregido de
> `retail` necesita una pata más: **`README*` entra en todo barrido de licencias cuando el repo es
> un repo de datos.**

### ★★★ La cifra que ningún informe de mercado publica, calculada sobre las 265 filas

`proof_required` es **la puerta económica del plano**: determina si una persona del grupo puede
cobrar sin documentación. Distribución medida sobre el registro completo:

| `proof_required` | Settlements | % del total con valor |
|---|---|---|
| **No proof needed** | **81** | 31,4 % |
| **Proof optional** | **95** | 36,8 % |
| **Proof required** | **82** | 31,8 % |
| *(vacío)* | 7 | — |

> **68,2 % de los *settlements* estadounidenses abiertos (176 de 258 con valor) se pueden reclamar
> SIN prueba de compra obligatoria** — y la tasa de reclamación mediana es de **~9 %**. Esas dos
> cifras juntas **son el plano entero**: el dinero no está cerrado por un requisito documental, está
> cerrado porque **nadie sabe que existe**. Ningún proveedor publica esta distribución; sale de
> contar un CSV de 61.799 B que cualquiera puede clonar.

### Los dos registros NO se pueden unir sin resolución de entidades — medido

- **Solape por nombre normalizado** (`[^a-z0-9]` eliminado): **109 de las 126 filas de SettleSignal
  están en el registro de Claimday = 86,5 %.** Unión ≈ **282** *settlements* únicos.
- **Y los esquemas son incompatibles:** 7 columnas contra 5, **sin identificador común**. Claimday
  aporta `payout`, `category` y `proof_required` —los tres campos con valor comercial— y SettleSignal
  no los tiene. SettleSignal aporta `official_url` apuntando directamente al **formulario**.
- **La clave de unión que funciona al 86,5 % es el NOMBRE DEL *SETTLEMENT***, que es texto libre
  redactado por el administrador. No hay nada mejor: **no existe identificador público de
  *settlement***. (Receta `P83`.)

### 🔴 El cimiento que NO existe, buscado y vacío

- **No hay registro público oficial.** Ni la judicatura federal estadounidense, ni la Comisión
  Europea, ni el CNJ brasileño publican un registro abierto de procedimientos colectivos con sus
  plazos. **Hueco declarado, no ausencia probada:** se buscó `cadastro nacional processos coletivos`
  del CNJ y **no se localizó** ni la resolución ni la plataforma; hay que mirar en el sitio del CNJ
  antes de afirmar que no existe.
- **Causa, y es la regla del pase 8 otra vez:** los dos registros que existen son **espejos de
  sitios comerciales de *listing*** (Top Class Actions, ClassAction.org, OpenClassActions,
  SettleSignal), no de fuentes oficiales. **No hay dataset público que envolver**, así que la capa
  abierta se construye raspando a terceros. **Quinta industria de la flota con el mismo mecanismo.**
- `settlement administrator claims processing` **0**, `claims administrator deduplication` **0**,
  `escheat unclaimed settlement` **0**, `litigation funding disclosure` **0**.

### ★ El `NOTICE` de ClaimScout: **se puede heredar el código, NO se puede heredar el dato**

El `NOTICE` (1.685 B, `0944fddba963`) de `TheWiderLensInitiative/claimscout` **no suma ni resta
ámbito al *grant* Apache-2.0** —a diferencia de los defectos 11 y 13 de la flota— pero declara algo
que decide la arquitectura de cualquier entregable del plano:

1. **El dato no es suyo.** «Settlement listings are read from the public pages of Top Class Actions
   (topclassactions.com), ClassAction.org and OpenClassActions (openclassactions.com).»
2. **El raspado se ejecuta en el PC del usuario**: «ClaimScout fetches them from the user's own PC,
   a few requests every six hours.» **Es una decisión jurídica disfrazada de decisión de
   despliegue**: traslada el acto de raspado al usuario final.
3. **Mete copyleft dentro de un árbol Apache**: `com.sun.mail:android-mail` es **EPL 2.0 / GPL 2.0
   con *Classpath Exception***, declarado en el `NOTICE` y no en la licencia.
4. Los logos de empresa se sirven desde el dispositivo del usuario y son marcas de sus titulares.

> **El código es Apache-2.0 y es forkeable. Su suministro de datos no está licenciado en absoluto.**
> Y eso explica el enjambre: **los 14 activos del plano necesitan el mismo dato, ninguno tiene una
> fuente licenciada, y por eso cada uno vuelve a raspar los mismos tres sitios.** Los dos registros
> CC BY 4.0 son el intento de arreglarlo — y **su concesión está escondida en el README**, de modo
> que el arreglo tampoco se ve. **`NOTICE` sigue entrando en todo barrido de licencias (regla de
> `retail`), y aquí ha dado el hallazgo arquitectónico, no el de licencia.**

### ★ Apache-2.0: **CUARTA longitud distinta en esta KB, y el *grant* está íntegro en las cuatro**

`MoreSalamander/free-money-hunter` trae un Apache-2.0 de **10.759 B** (`665fc521add2`), **598 B por
DEBAJO del canónico** — la clase de anomalía que parece una licencia recortada. **Verificado por
diferencia de palabras contra el canónico `c71d239df917`, no por tamaño:**

- Las **únicas** palabras ausentes son las del **APÉNDICE de instrucciones** («How to apply the
  Apache License to your work», `[yyyy]`, `[name of copyright owner]`, «boilerplate», «brackets»…).
  `grep -c APPENDIX`: canónico **1**, este **0**.
- Las **únicas** palabras añadidas son **`2026 MoreSalamander`**.
- La cláusula de concesión está **intacta**, comprobada con espacios normalizados:
  `perpetual, worldwide, non-exclusive, no-charge, royalty-free, irrevocable copyright license` → **1**.

Serie completa de Apache-2.0 en esta KB: **11.357 B** (canónico, `c71d239df917`, ya registrado 3
veces aquí y 13 en `enterprise`), **11.358 B** (`cfc7749b96f6`, canónico + línea en blanco inicial
— **rederivado dos veces en este pase**, en `claimscout` y `claimscout-site`), **11.317 B**
(*placeholder* relleno, sin salto final) y ahora **10.759 B** (apéndice eliminado + copyright
relleno). **CUATRO longitudes, CUATRO `sha`, CERO diferencia en el *grant*. El tamaño no discrimina
nada: hash o nada** — y cuando el hash no coincide, **diferencia de palabras, no de bytes**, porque
un déficit de 598 B aquí era reflujo de texto y no un recorte de derechos.

### ★ FALLO DE MI PROPIO INSTRUMENTO, declarado porque cambia el método

Mi detector de **título** de licencia buscaba `MIT License`, `Apache License`,
`GNU GENERAL PUBLIC LICENSE`, `BSD`, `Mozilla Public`, `The Unlicense`, `ISC License`… y devolvió
**`UNKNOWN-TITLE`** para `sno2/claimdb` (1.211 B). **Leyendo el fichero: es The Unlicense**, cuyo
texto **empieza por «This is free and unencumbered software released into the public domain.» y no
contiene en ninguna parte un título con la palabra *License*.**

> **El corolario endurece la regla de `enterprise` 36 (casar contra títulos, no contra subcadenas) y
> la de esta KB en el pase 23 (`dISClaimer` → falso ISC): un detector de licencias por título es
> CIEGO a la licencia MÁS PERMISIVA QUE EXISTE, porque el nombre de The Unlicense está en el NOMBRE
> DEL FICHERO, no en el cuerpo.** Hay que casar **nombre de fichero + primera línea del cuerpo**, no
> solo títulos. Se resolvió **leyendo el fichero**, igual que los dos fallos de instrumento del pase
> 23 y los dos de `enterprise` 36: **cuatro pases consecutivos en que el hallazgo de licencia sale
> de leer bytes y NO del detector.**

### Verificación de publicación

**26 URLs de `github.com` re-resueltas con `git ls-remote` en el momento de publicar: 26 vivas, 0
muertas.** ⚠️ **`curl -sI https://github.com/...` devuelve `403` para TODOS los repos** —es el proxy
de la sesión, no un repo inexistente—. **Un `403` del proxy no es un 404 y no es un hallazgo**; el
canal que decide aquí es `git ls-remote`, y el de bytes de licencia es `raw.githubusercontent.com`,
que **sí** resuelve.

## 🆕 Pase 25 (2026-12-05) — cimientos del plano de la **SUCESIÓN**: el cimiento es un SISTEMA DE PRODUCCIÓN DE UN ESTADO, y pesa 1.670 ficheros de fuente

### ★★★ El cimiento del plano no es una librería: es la pila de *probate* de HMCTS, entera y en MIT

`org:hmcts probate` devuelve **41 repos**. **13 archivados**, y **9 vivos con licencia permisiva**, de
los que **7 se empujaron el 2026-12-04**. Rama **`master` en todos**.

| Repo | Licencia | Rol en la pila | Verificado |
|---|---|---|---|
| [`hmcts/probate-back-office`](https://github.com/hmcts/probate-back-office) | **MIT** | expediente CCD, reglas, generación del *grant* | `master`, 3.156 fich. / **1.670 de fuente** |
| [`hmcts/probate-frontend`](https://github.com/hmcts/probate-frontend) | **MIT** | solicitud del ciudadano | `master` |
| [`hmcts/probate-orchestrator-service`](https://github.com/hmcts/probate-orchestrator-service) | **MIT** | orquestación entre capas | `master` |
| [`hmcts/probate-business-service`](https://github.com/hmcts/probate-business-service) | **MIT** | reglas de negocio / documentos | `master` |
| [`hmcts/probate-submit-service`](https://github.com/hmcts/probate-submit-service) | **MIT** | persistencia de solicitudes | `master` |
| [`hmcts/probate-caveats-frontend`](https://github.com/hmcts/probate-caveats-frontend) | **MIT** | *caveats* (oposición) | `master` |
| [`hmcts/probate-commons`](https://github.com/hmcts/probate-commons) | **MIT** | modelo de dominio compartido | `master` |
| [`hmcts/probate-cron`](https://github.com/hmcts/probate-cron) | **MIT** | tareas programadas | `master`, 2026-10-06 |
| [`hmcts/ucd-probate`](https://github.com/hmcts/ucd-probate) | **MIT** | investigación de diseño centrado en el usuario | `master`, 2026-05-22 |

> **Por qué es un cimiento y no una curiosidad:** es el **único** caso medido en esta KB en que un
> Estado publica, con licencia permisiva y actividad diaria, **el procedimiento completo** —no un
> volcado de datos (pase 20), no un formulario (pase 23)— de un trámite legal que existe en todas
> las jurisdicciones del mundo. El modelo de dominio de `probate-commons` y el flujo de
> `probate-orchestrator-service` son **reutilizables como plantilla de proceso** aunque el derecho
> sustantivo cambie de país.

### ★★ Segundo Estado del plano, y el contraste de licencia es el hallazgo

[`dof-dss/nicts-probate-eligibility-checker`](https://github.com/dof-dss/nicts-probate-eligibility-checker)
— Northern Ireland Courts and Tribunals Service, rama `main`, 106 ficheros / 33 de fuente,
**SIN FICHERO DE LICENCIA**, dormido desde 2022-12-08. **Dos Estados en el mismo plano: uno pone MIT
en nueve repos, el otro no pone licencia en ninguno.** La publicación estatal no implica licencia
estatal.

### ★ Cimientos permisivos del lado del ciudadano

| Repo | ★ | Licencia | Rama | Fuente | Para qué sirve de cimiento |
|---|---|---|---|---|---|
| [`alpyxn/aeterna`](https://github.com/alpyxn/aeterna) | **315** | **GPL-3.0** (35.149 B) | `main` | 138 | entrega diferida tras fallecimiento; el patrón *dead man's switch* auto-hospedado |
| [`w0rldart/lifebinder`](https://github.com/w0rldart/lifebinder) | 45 | **MIT** (1.081 B) | `master` | 60 | inventario cifrado *local-first*; base del expediente del causante |
| [`slavhate/legacy-vault`](https://github.com/slavhate/legacy-vault) | 14 | **MIT** (1.082 B) | `main` | 18 | bóveda cifrada de datos financieros |
| [`elgallodev/Ethernia`](https://github.com/elgallodev/Ethernia) | 2 | **MIT** (1.071 B) | `main` | 157 | sucesión de activos *on-chain* |
| [`ThomasMoreAI/legal-skills-open`](https://github.com/ThomasMoreAI/legal-skills-open) | — | **Apache-2.0** | `main` | 41.766 fich. | corpus de *skills* por jurisdicción; **EMEA densa, APAC y LATAM a cero** |
| [`waffle987/afterlife`](https://github.com/waffle987/afterlife) | 1 | **GPL-3.0** (fichero `LICENCE`) | `master` | **36 `.dart`** | Flutter; *grant of probate* como acceso a la justicia. **Dormido desde 2022-11-12** |

**Seis cimientos permisivos reales, más los nueve de HMCTS: quince. Por encima del mínimo de cinco,
y ninguna fila inventada.**

### ⚠️ FALLO DE MI PROPIO INSTRUMENTO, declarado porque cambia el método

Mi filtro de «ficheros de fuente» **no incluía `.dart`**. Por eso `waffle987/afterlife` salió como
**1 fichero de fuente** cuando en realidad tiene **36 ficheros Dart** (es una app Flutter completa).
Con el filtro corto, un repo real de 56 ficheros se parece a un repo vacío. **Extensiones que el
filtro debe llevar y no llevaba: `.dart`. Revísalo antes de declarar `fuente==0` sobre cualquier
app móvil.** El veredicto de cebo no se vio afectado (el criterio decisivo es
`fuente==0 ∧ enlace a releases`, y el contador de *releases* dio 0), pero el recuento publicado sí.

### 🪦 Descarte documentado: el homónimo que parecía el «Odoo» del plano

[`estatio/estatio`](https://github.com/estatio/estatio) — **Apache-2.0**, rama `master`, aparece
primero en varias consultas de «*estate management*». **No es sucesorio: es gestión de patrimonio
INMOBILIARIO comercial sobre Apache Isis, y está ARCHIVADO.** Es el caso más caro del cuarteto de
homónimos de este plano (ver `intel/trends.md`, `T128`).

### Verificación de publicación

Las 22 existencias y ramas, por `git ls-remote --symref`; las licencias, por
`raw.githubusercontent.com` **comprobando `http_code`** (sin esa comprobación, un `404` de 14 bytes
se publica como licencia: le pasó a `siftikaur12/settle` y está registrado); la realidad del código,
por `git clone --depth 1` y recuento de fuente en 15 de ellos.

## 🆕 Pase 26 (2026-12-05) — cimientos del plano de la **INSOLVENCIA TRANSFRONTERIZA**: cuatro Estados, cuatro cosas distintas publicadas, y ninguno publica el reparto

Este pase **cierra un hueco que esta KB se había declarado a sí misma dos veces** — en
`repos/foundations.md` («*no se buscaron en profundidad los registros de insolvencia interconectados
de la UE*») y en `intel/market.md` («*no se investigaron los registros de insolvencia
interconectados de la UE ni la propuesta de...*»). Queda cerrado así: **la interconexión existe como
norma y no existe como código.**

### 🔴 El cimiento del plano, medido por lo que cada Estado decidió publicar

| Estado / organismo | Qué publica | Repos | Licencia, leída por bytes |
|---|---|---|---|
| **UK — The Insolvency Service** | **la PLATAFORMA** | [`inss-digital-services-platform`](https://github.com/InsolvencyService/inss-digital-services-platform) (2★, 2026-11-19, `develop`), [`inss-digital-services-prototypes`](https://github.com/InsolvencyService/inss-digital-services-prototypes) (1★, 2026-11-30), [`RPSCalculationEngine`](https://github.com/InsolvencyService/RPSCalculationEngine) (3★, 2026-10-13) | **MIT** la plataforma (1.078 B) y **MIT** el motor de cálculo de indemnizaciones por despido (1.079 B). ⚠️ **El de prototipos NO tiene licencia** — ver `T136` |
| **UK — The Insolvency Service** | **el REGISTRO** | [`inss-individualinsolvencyregister`](https://github.com/InsolvencyService/inss-individualinsolvencyregister) (3★, 11 ramas), [`inss-fip`](https://github.com/InsolvencyService/inss-fip) (3★, 21 ramas) | **NINGUNA** ❌ en ambos |
| **UK — Companies House** | **la API de datos** | [`insolvency-data-api`](https://github.com/companieshouse/insolvency-data-api) (2026-12-04) **vs.** [`insolvency-api`](https://github.com/companieshouse/insolvency-api) (2026-11-23) | 🔴 **MIT el primero (1.072 B, «Copyright (c) 2022 Companies House») y NINGUNA el segundo.** Mismo organismo, mismo plano, dos repos, concesiones opuestas |
| **EE. UU. — US Trustee Program** | **la SUPERVISIÓN** | [`Bankruptcy-Oversight-Support-Systems`](https://github.com/US-Trustee-Program/Bankruptcy-Oversight-Support-Systems) (7★, **2026-12-05**) y, de 2022, [`RFI-Modern-Bankruptcy-Case-Management-System`](https://github.com/US-Trustee-Program/RFI-Modern-Bankruptcy-Case-Management-System) (5★) | **dominio público** (obra del gobierno de EE. UU.) **+ renuncia mundial CC0 1.0**, y **las contribuciones también CC0** (1.679 B / `cd35f9868b41`). El RFI: **ninguna** ❌ |
| **Alemania** | **un TABLÓN DE ANUNCIOS, sin código** | 10 raspadores de terceros de `insolvenzbekanntmachungen.de` | **5 MIT / 5 sin licencia** |
| **UE** | **un FORMULARIO y una ESPECIFICACIÓN, sin código** | — | `insolvency interconnection` **0 repos**, `e-justice insolvency` **0 repos** |
| **Brasil** | **nada** | `recuperacao judicial` ≈ **20 repos**, máximo **2★** | el único sistema real, [`larmc20/movimento-falimentar`](https://github.com/larmc20/movimento-falimentar), es **GPL-3.0** |
| **Japón** | **nada — lo publicó un profesional** | [`Ordinarylawyer/hasan-haitou`](https://github.com/Ordinarylawyer/hasan-haitou) | **MIT** |

⇒ **El arco de EE. UU. es legible en dos repositorios de una sola organización: en 2022 publicó la
PETICIÓN de un sistema moderno de gestión de casos (sin licencia), y en 2026 publica el sistema de
supervisión que lo acompaña, empujado hoy, bajo la concesión más permisiva que existe. Cuatro años
visibles en dos URLs.**

### ★★★ Los cimientos adoptables, con su licencia y su límite

1. **[`Ordinarylawyer/hasan-haitou`](https://github.com/Ordinarylawyer/hasan-haitou) — MIT, rama
   `main`.** El motor de reparto (`site/js/engine/hasan.js`) **está separado de la pantalla a
   propósito**: el README dice que la misma pieza se usa desde Node en los tests. ⇒ **Es el único
   cimiento del plano que se puede extraer como librería sin tocar interfaz.** Límite declarado: la
   capa sustantiva es derecho japonés (財団債権/破産債権, órdenes del art. 306 CC japonés, plazos
   fiscales, 3 meses de salario, 退職手当). **Se trasplanta el MOTOR DE ÓRDENES Y PRORRATAS, no las
   categorías.**
2. **[`freelawproject/bankruptcy-parser`](https://github.com/freelawproject/bankruptcy-parser) —
   BSD-2-Clause (1.326 B / `db2c3c974a69`), 15★, 🪦 2023-07-18.** Analizador de formularios legales
   de Free Law Project — **la organización que esta KB ya cita 68 veces (`CourtListener`, 118)**.
   ⇒ **Un repo NUEVO para esta KB de una organización ya conocida y ya validada:** es el puente
   entre los formularios oficiales de EE. UU. y el motor de créditos. **Dormido 2 años: adóptalo
   como especificación de parseo, presupuesta el mantenimiento.**
3. **[`InsolvencyService/RPSCalculationEngine`](https://github.com/InsolvencyService/RPSCalculationEngine)
   — MIT, `develop`.** Microservicio .NET que calcula los pagos por despido que el Estado asume
   cuando la empresa es insolvente. ⇒ **Es la única pieza de esta KB en la que un Estado publica como
   código el cálculo de una prestación propia dentro de un procedimiento concursal.** Molde directo
   para el cálculo de privilegios salariales en cualquier jurisdicción.
4. **[`companieshouse/insolvency-data-api`](https://github.com/companieshouse/insolvency-data-api) —
   MIT.** La pata de ingesta: el registro societario UK como fuente de estado concursal.
5. **[`Attorney-Zhang/china-bankruptcy-liquidation-agent`](https://github.com/Attorney-Zhang/china-bankruptcy-liquidation-agent)
   — MIT, 8★.** Único activo abierto de liquidación concursal china. ⚠️ **Titular: persona física
   (张浩男). Riesgo de continuidad de un solo autor; la concesión es válida y el mantenimiento no
   está garantizado por nadie.**

### 🔴 El cimiento que NO se puede vendorizar, y es el del instrumento internacional

[`UNxml/uncitral`](https://github.com/UNxml/uncitral) publica instrumentos de UNCITRAL en **XML
AKN4UN** y **no tiene fichero de licencia**. Lo que tiene es un párrafo en el `README.md` que
—leído hoy— **exige reconocer a las Naciones Unidas como fuente**, excluye toda garantía, y
**reserva expresamente «los privilegios e inmunidades de las Naciones Unidas»**. ⇒ **El único
soporte legible por máquina de la Ley Modelo adoptada por más de 50 jurisdicciones no es software
abierto: es un aviso de términos con reserva de inmunidad soberana. Úsalo como fuente citada, NO lo
empaquetes en un entregable.** Esto repite, con un sujeto nuevo, el hallazgo del pase 24 («la
concesión no está en el árbol, está en el README») y le añade el agravante: aquí lo que está en el
README no es una concesión, es una reserva.

## 🆕 Pase 27 (2026-12-06) — cimientos del plano del **DESAHUCIO**: dos ecosistemas maduros, licencias opuestas, y la frontera entre ellos es **a quién rinde cuentas el publicador**

Este pase abre un plano **virgen en términos absolutos** para esta KB: censados **28 anclas** sobre
las 21.073 líneas de los 8 ficheros, **26 dieron CERO** (`desahucio`, `eviction`, `unlawful
detainer`, `possession order`, `inquilinato`, `arrendamiento`, `tenancy`, `arrendatario`,
`Section 21`, `Renters' Rights`, `landlord`, `arrendador`, `locação`, `despejo`, `vivienda`,
`housing court`, `right to counsel`, `warrant of possession`, `eviction lab`, `Lei do Inquilinato`…)
y las **2 no-cero fueron atribuidas y descartadas**: `tenant` (3) es la nota de método del homónimo
`tenan`→*multi-tenant*, `alquiler` (1) es plataformas de alquiler de corta duración, y `lanzamiento`
(7) es «lanzamiento de producto». **Plano virgen confirmado antes de buscar nada en la web.**

### 🔴 El cimiento del plano: dos ecosistemas, y hay que elegir con los ojos abiertos

| Ecosistema | Qué es | Repos y bytes | Licencia | Adoptable por Globant |
|---|---|---|---|---|
| **Suffolk LIT Lab** (clínica de la Suffolk University Law School, **281 repos** en la organización) | **el procedimiento, formulario por formulario**, en `docassemble` | `docassemble-MATenantEvictionPretrialMemo` (**2026-12-01**), `docassemble-MotionToStayEviction` (2026-10-23), `docassemble-MAPetitionToSealEviction` (2026-10-23), `docassemble-HousingSearchLog` (2026-11-05) — **1.073 / 1.076 / 1.078 / 1.079 B** | **MIT las cuatro** | ✅ **SÍ, y es el cimiento recomendado** |
| **JustFix** (organización de inquilinos, NYC) | **los datos, la titularidad y la criba**: el *stack* de inquilinos más grande del mundo | `who-owns-what` **219★** (`LICENSE.md` **34.494 B / `198fa22b0f27`**), `tenants2` 27★ y `gce-screener` y `rent-history` (**35.149 B / `3972dc9744f6`** los tres), `eviction-free-nyc` 50★, `opendata-etl` | **GPL-3.0 ×5 · AGPL-3.0 ×1 · `nycdb-k8s-loader` SIN LICENCIA** ❌ | ⚠️ **NO empaquetar**: se lee, se cita y se despliega aparte |

⇒ ★★ **Y un dato de precisión del instrumento: `JustFixNYC/tenants2` da `sha256` `3972dc9744f6` /
35.149 B, que es EXACTAMENTE el mismo cuerpo GPL-3.0 que el pase 26 midió en
`larmc20/movimento-falimentar` (Brasil, insolvencia). Dos industrias, dos planos, dos continentes,
el mismo canónico byte a byte ⇒ el instrumento de bytes de esta KB REPRODUCE a un día.** Y dentro de
JustFix hay **dos variantes** del mismo GPL-3.0 (34.494 B `LICENSE.md` vs. 35.149 B `LICENSE`):
**la misma organización sirve dos renderizados** — no inferir la licencia de una organización a
partir de un solo repo (confirma `T133`, pase 26).

### ★★★ Los cimientos adoptables, con su licencia y su límite

1. **[`codeforpdx/tenantfirstaid`](https://github.com/codeforpdx/tenantfirstaid) — MIT (1.064 B /
   `eb548e556636`), rama `main`, 15★, 21 forks, `pushed_at` 2026-11-21.** **El único agente del
   plano en producción** (`tenantfirstaid.com`, con CI/CD declarado en el `README`). RAG + LLM, con
   **migración de proveedor de modelo ya hecha** (ChatGPT → Gemini) y documentada. Lo reutilizable
   sin tocar derecho sustantivo: **el catálogo de derivaciones validado y tipado**
   (`src/generated/referrals.ts`, generado desde modelos Pydantic del backend). Límite: la capa
   sustantiva es **ORS cap. 90 (Oregón)**.
2. **Las 4 entrevistas `docassemble` de Suffolk LIT Lab — MIT, ramas `main`.** `docassemble` ya está
   en esta KB (87 menciones) y Suffolk también (17), **pero NINGUNA de estas cuatro lo estaba**:
   son repos nuevos para la KB de un publicador ya validado. ⇒ **Son el cimiento del PROCEDIMIENTO,
   que es la pieza que ni JustFix ni `tenantfirstaid` cubren.** El más valioso de los cuatro no es
   el del juicio: es **`docassemble-MAPetitionToSealEviction`** (el **sellado del expediente**),
   porque el antecedente de desahucio es lo que impide volver a alquilar. Límite: derecho procesal
   de Massachusetts; **se trasplanta la máquina de entrevista y la estructura del escrito**.
3. **[`lobojoel2003/Tenantkit`](https://github.com/lobojoel2003/Tenantkit) — `content/` en
   **CC-BY-4.0** (17.848 B / `0e0ca3e29ccd`), código en **AGPL-3.0** (34.523 B / `8486a10c4393`),
   rama `main`, creado 2026-11-04, empujado 2026-12-03.** ***!!! **LEE LA FRONTERA ANTES DE CLONAR:
   la carpeta `content/` (reglas, cartas, plazos, **EN y ES**) y `schema/` son **CC-BY-4.0 y SÍ se
   pueden meter en un producto propietario con atribución**; todo lo demás es **AGPL-3.0-only** y no.
   La partición está declarada con *badges* en el `README` y con el texto de atribución exacto** !!!***
   ⇒ **Es el único cimiento del plano que trae contenido jurídico bilingüe reutilizable.** Límite:
   el contenido está marcado «draft» hasta que lo revise un abogado del estado correspondiente, y lo
   dice el propio repo.
4. **[`borghei/AI-Skills-German-Law`](https://github.com/borghei/AI-Skills-German-Law) —
   **Apache-2.0 O MIT a elección del adoptante**, rama `main`, **70★**, empujado 2026-12-03.** 66
   *skills* de práctica jurídica alemana y *compliance* UE. **La API dice `NOASSERTION` y los bytes
   dicen doble licencia permisiva** (`LICENSE` 446 B es un selector; `LICENSE-APACHE` 10.731 B,
   `LICENSE-MIT` 1.075 B, `NOTICE` 935 B, los tres 200 hoy). ⇒ **El repo más permisivo del pase
   es el que un filtro automático habría descartado** (`T142`). ⚠️ Su `LICENSE-APACHE` tiene
   `APPENDIX`=0 **y NO está truncado**: le quitaron el apéndice (−626 B exactos), ver `T143`.
5. **[`LexaurinTheDog/Komentar-ES-LAU-29-1994`](https://github.com/LexaurinTheDog/Komentar-ES-LAU-29-1994)
   — Apache-2.0 (11.346 B / `78e30c388f94`, `APPENDIX`=1), rama `main`.** Comentario a la **Ley
   29/1994 de Arrendamientos Urbanos** española. ⇒ **El único corpus citable y permisivo de la norma
   arrendaticia de un país de EMEA que devolvió el censo.** Límite: 0★, creado 2026-10-11, **autoría
   no institucional** — se usa como corpus de RAG, **no como fuente de verdad**; la norma primaria
   (`boe.es`) **no es accesible desde esta sesión** (HTTP 000).
6. **[`DACHDigitalwerk/mietvertrag-kuendigung-uebergabeprotokoll-dach`](https://github.com/DACHDigitalwerk/mietvertrag-kuendigung-uebergabeprotokoll-dach)
   — MIT (1.073 B / `19f8419310b1`), rama `main`, 2026-10-23.** Calculadora de **plazos de
   desistimiento del § 573c BGB** + protocolo de entrega, para DE/AT/CH. ⇒ **Es la única pieza del
   plano que implementa una regla de plazo legal de EMEA en código permisivo.** Límite: 0★, creado
   el mismo día que su último *push*.

### ⚠️ Los cimientos que NO lo son, y conviene decirlo antes de que alguien los clone

- **`JustFixNYC/nycdb-k8s-loader` (8★): SIN LICENCIA** ❌ — 7 nombres de fichero no-200,
  `README.md` = 200 como control de ruta. Es el cargador de **NYC-DB**, la base de datos de
  propiedad inmobiliaria de Nueva York: **la pieza de infraestructura más útil del ecosistema JustFix
  y la única sin concesión.**
- **`ilya-galperin/SF-EvictionTracker` (141★, el repo de desahucio-vivienda más estrellado del
  mundo): SIN LICENCIA** ❌ y **🪦 dormido desde 2020-07-14**. Ausencia probada (7 nombres no-200,
  `README.md` = 200).
- **`antievictionmappingproject/landlordtech` (5★): SIN LICENCIA** ❌ (2026-05-22). Cartografía de
  **tecnología de arrendador** — es el mapa del adversario del plano, valioso como inteligencia y
  **no empaquetable**.
- **`RHoK-Bilbao/desahucios` (7★, 🪦 2021): SIN LICENCIA, y la ausencia se probó con DOS controles**
  porque el `README.md` da 404: `.gitignore` da **200** en `master` ⇒ la ruta resuelve (ver `T145`).
- **`thecityny/2022_10_tenant-legal-counsel-analysis` (2★): SIN LICENCIA** ❌. Consultas SQL sobre
  **tasa de representación letrada** en juzgados de vivienda — dato, no componente.
- **`codeforsanjose/renters-rights` (14★, MIT 1.074 B): ARCHIVADO** 🪦 2020-10-17, y
  **`openkentuckiana/renters-rights` (4★, MIT 1.068 B): 🪦 2023-01-07.** Los dos son MIT y los dos
  están muertos: **adóptalos como especificación, no como dependencia.**

## 🆕 Pase 28 (2026-12-06) — cimientos del plano de la **OBLIGACIÓN DE ALIMENTOS**: el sustrato es permisivo y maduro, el **motor de la fórmula cubre tres jurisdicciones**, y la concesión del artefacto de Estado estaba en la **ortografía británica**

> Verificación por doble canal, igual que en los pases anteriores: **API de búsqueda de GitHub**
> (existencia, SPDX, ★, `archived`, `pushed_at`, rama, `size`) + **lectura byte a byte del LICENSE**
> en `raw` sobre `/HEAD/`, con `wc -c` y `sha256sum`. Existencia confirmada además por
> `git ls-remote --exit-code -h` **con control negativo**, porque `422` y `total_count=0` no son
> pruebas de ausencia.

| Repo | Rama | Licencia (bytes + `sha256`) | ★ | `pushed` | Papel en el plano |
|---|---|---|---|---|---|
| [jhpyle/docassemble](https://github.com/jhpyle/docassemble) | **master** | **MIT** (1.085 B / `3bbc8701dbf9`) | 1.022 | 2026-12-04 | El sustrato. Sistema experto de entrevistas guiadas y ensamblado documental. **Es el cimiento real de todo el acceso a la justicia en este plano**, y el repo más estrellado que esta KB ubica en él. |
| [SuffolkLITLab/docassemble-AssemblyLine](https://github.com/SuffolkLITLab/docassemble-AssemblyLine) | **main** | **MIT** (1.110 B / `76733a421de5`) | 75 | **2026-12-05** | La librería de ensamblado sobre `docassemble`: la capa que hace reutilizable una entrevista entre jurisdicciones. **El techo de la banda MIT de este pase.** |
| [SuffolkLITLab/docassemble-MATC1ADivorceJointPetition](https://github.com/SuffolkLITLab/docassemble-MATC1ADivorceJointPetition) | **main** | **MIT** (1.061 B / `8b4247359201`) | 1 | 2026-11-28 | Petición conjunta **1A de Massachusetts**: petición, registro de divorcio, declaración de ruptura irretrievable, y **la hoja de cálculo de alimentos** más la declaración de custodia cuando hay hijos. **El suelo de la banda MIT.** |
| [hmcts/fpl-ccd-configuration](https://github.com/hmcts/fpl-ccd-configuration) | **master** | **MIT** (1.104 B / `8012ab31e484`, en **`LICENSE.md`**) | 14 | **2026-12-06** | Derecho de familia **público** (*family public law*) del tribunal británico. El repo de familia más estrellado de `hmcts`. |
| [hmcts/prl-citizen-frontend](https://github.com/hmcts/prl-citizen-frontend) | **master** | **MIT** (1.104 B / `8012ab31e484`, en **`LICENSE`**) | 5 | **2026-12-06** | **El lado CIUDADANO** del derecho privado de familia: el único cimiento del plano escrito para quien no tiene abogado. Mismo `sha256` que el anterior, **distinto nombre de fichero** (ver `T149`). |
| [dwp/cms-options](https://github.com/dwp/cms-options) | **master** | **MIT** (1.105 B / `6dc768320ae8`, **sólo en `LICENCE.txt`**) | 1 | 2025-07-18 | 🔴 Prototipos del servicio *Options* del **Child Maintenance Service** británico, publicados por el **DWP**. `Crown Copyright (Government Digital Service)`. **18 de 19 nombres de sonda dieron 404**: ver `T147`. |
| [JJWren/FairShare](https://github.com/JJWren/FairShare) | **main** | **Apache-2.0** (11.344 B / `f844b0c10596`, `APPENDIX`=1) | 2 | 2026-11-14 | **El único motor de guideline permisivo con contraste declarado contra el formulario oficial**: Alabama **CS-42 / CS-42-S** y Oregón **OAR 137-050**. .NET 10, Blazor WASM + API desacoplada. |
| [mbeznoshchenko78/Child-support-georgia-2026](https://github.com/mbeznoshchenko78/Child-support-georgia-2026) | **main** | **MIT** (1.073 B / `62709a88ce7d`) | 0 | 2026-11-24 | Estimador de **Georgia 2026**, 1-3 hijos con complementos. ⚠️ **Su propio autor declara que NO es la calculadora oficial de la comisión y que no produce hoja presentable.** Se tabula **con esa reserva escrita**. |

**8 filas, 8 repos reales, 7 permisivos (6 MIT + 1 Apache-2.0), 0 sin licencia, 0 de relleno.**

### 🔴 T147 — FORMA DE UBICACIÓN DEL GRANT **nº 7**: la ortografía del inglés británico

Esta KB lleva seis formas catalogadas de «dónde está la concesión» (la nº 6, `T112`, era *el nombre
canónico del documento y no del fichero*). **La séptima es la más barata de caer y la más fácil de
arreglar:** `dwp/cms-options` guarda su MIT en **`LICENCE.txt`** —`-CE`, no `-SE`— y **ninguno de los
otros 18 nombres que probé resuelve**, incluido `LICENCE` a secas. Control de que la rama resuelve:
`README.md` = 200.

***!!! **Y la cara que corrige el método de esta KB: el canal SOCIAL acertó donde el canal de BYTES
falló.** La API de GitHub dijo `MIT` desde el principio —su detector resuelve la ortografía
británica— y fue mi lista de sondas la que estaba mal. Esta KB viene tratando la lectura de bytes
como el canal fiable y la API como el sospechoso (`T136`, `T142`); **este caso va en dirección
contraria y hay que registrarlo así: la API no es peor canal, es un canal con OTROS fallos.** La
regla que queda: **cuando la API nombra una licencia y tu sonda no encuentra fichero, el fallo es
probablemente de TU LISTA DE NOMBRES, y hay que agotarla antes de declarar defecto** !!!***

### 🟡 El límite *build/buy* del plano, medido

El sustrato (`docassemble` + `AssemblyLine`) es maduro, permisivo y muy vivo: **1.097 ★ sumadas y
empujones de ayer y anteayer**. Los artefactos de tribunal del Estado británico son MIT y se empujan
**hoy**. ⇒ **La capa de ENTREVISTA, ENSAMBLADO y EXPEDIENTE está resuelta y es gratis.**

Lo que no está resuelto es **la aritmética**: tres jurisdicciones con motor permisivo
(Alabama, Oregón, Massachusetts) y una cuarta como estimador no presentable, frente a **más de
cincuenta jurisdicciones estadounidenses que publican una fórmula obligatoria**, más la del CMS
británico, más los porcentajes de los códigos latinoamericanos. **El límite *build/buy* de este plano
no es una plataforma: es un MOTOR DE REGLAS PARAMETRIZADO POR JURISDICCIÓN Y POR FECHA DE VIGENCIA**,
y es exactamente lo que `P100` especifica.


## 🆕 PASE 29 (2026-12-07) — la capa fundacional **de fuente oficial en vivo**, el par normativa/aritmética coreano, y el modo de fallo nº 6

### Activos fundacionales incorporados

Cinco repos nuevos, licencia leída **por doble canal concordante** —`git clone --depth 1` + `wc -c`
**y** `raw.githubusercontent.com/<slug>/HEAD/<fichero>` + `wc -c`, que coinciden byte a byte (ver
`repos/trending.md § PASE 29`)—:

| Repo | Licencia (bytes leídos) | Capa | Región | Por qué es fundacional |
|---|---|---|---|---|
| [ykarapazar/fontes](https://github.com/ykarapazar/fontes) | 🟢 **Apache-2.0** · 11.358 B + `NOTICE` | Acceso a fuente oficial | **EMEA** (Turquía) · cobertura Global | **130 jurisdicciones leídas en vivo de la web oficial del tribunal o del gobierno**, con enlace al original y `get_law_on_date` para el texto vigente en una fecha pasada. Nueve herramientas fijas con la jurisdicción como **parámetro**: añadir países no infla el contexto del agente |
| [UpstageAI/korean-tax-mcp](https://github.com/UpstageAI/korean-tax-mcp) | 🟢 **MIT** · 1.064 B `7f088face15a` | Normativa citable | **APAC** (Corea del Sur) | 57 herramientas, **56 de sólo lectura**; estatuto en vigor en fecha, resoluciones NTS, sentencias, Tribunal Fiscal, 96 convenios de doble imposición |
| [UpstageAI/korean-tax-calc-mcp](https://github.com/UpstageAI/korean-tax-calc-mcp) | 🟢 **MIT** · 1.064 B `7f088face15a` | Cálculo determinista | **APAC** (Corea del Sur) | **141 herramientas** de cálculo fiscal. La mitad testeable del par |
| [UpstageAI/korean-report-hwpx](https://github.com/UpstageAI/korean-report-hwpx) | 🟢 **MIT** · 1.064 B `7f088face15a` | Salida en formato oficial | **APAC** (Corea del Sur) | Genera informes y borradores oficiales en **HWPX** (Hangul), el formato de la administración coreana. **Corre en local, sin llamadas externas** |
| [clauseo-ai/stetdoc](https://github.com/clauseo-ai/stetdoc) | 🟢 **MIT OR Apache-2.0** · 1.064 B + 10.834 B | Escritura auditable en `.docx` | Global | Control de cambios **real** de Word escrito por el agente, con su nombre en cada revisión y todo lo no tocado intacto. Rust. Cierra el eslabón débil de `P14` |

### 🟢 El reparto coreano es un patrón fundacional, no sólo tres repos

`UpstageAI` publicó la misma vertical partida en **tres grants MIT independientes** —y los tres
`LICENSE` tienen el **mismo sha256 (`7f088face15a`), 1.064 B**, lo que confirma plantilla única de
organización y no tres decisiones sueltas. La partición es la lección:

| Capa | Repo | Modo de fallo propio | Cómo se detecta |
|---|---|---|---|
| **Interpreta** | `korean-tax-mcp` (56/57 sólo lectura) | alucinación de cita | **el enlace al documento**: o resuelve, o no |
| **Calcula** | `korean-tax-calc-mcp` (141 tools) | error aritmético | **test unitario**: es determinista |
| **Escribe** | `korean-report-hwpx`, y `build_tax_memo` como **única** herramienta de escritura de las 57 | efecto secundario no deseado | **superficie de escritura de tamaño 1**: hay un solo punto que auditar |

**Por qué entra en `foundations` y no sólo en `agents`:** esta KB lleva 28 pases repitiendo que *la
capa de parsing es el cuello de botella, no el modelo*. Este reparto añade el corolario operativo:
**cada capa tiene un modo de fallo distinto y por tanto un control distinto, y mezclarlas en un solo
servicio hace que ninguno de los tres controles sea aplicable.** Es transferible a cualquier
jurisdicción y a cualquier materia, no sólo a la fiscal coreana.

### 🆕 Modo de fallo de licencia **nº 6** de esta industria: el *permiso revocable en red social*

Los cinco anteriores de esta KB: el grant partido código/corpus; el copyleft que no lo parece
(`CC-BY-NC-ND` sobre contenido); el relicenciamiento con frontera temporal; el embudo de venta; el
repositorio vacío. **El sexto:**

[hukukca-cloud/baran-dogan-makaleler](https://github.com/hukukca-cloud/baran-dogan-makaleler) (26★)
no tiene fichero de licencia. En su lugar lleva `IZIN.md` + `izin-ekran-goruntusu.jpeg`: una **captura
de pantalla de un tuit** del autor (Av. Baran Doğan) autorizando el uso «si va a ser con atribución».
Condiciones derivadas: atribución, **no comercial**, integridad, y **retirada inmediata a petición del
autor**.

🔴 **Lo que lo hace peor que la ausencia de licencia, y es contraintuitivo:** una licencia permisiva o
copyleft es **irrevocable para las copias ya distribuidas** — por eso se puede diseñar alrededor de
ella, incluso de la AGPL. Un permiso personal **revocable y sin plazo** no da esa garantía: el corpus
puede tener que retirarse de un sistema **ya entregado al cliente**, y no hay texto que sobreviva a la
revocación. Y además **invita a usarlo**, porque parece un sí. Regla para los próximos pases: **un
grant sin texto de licencia e irrevocabilidad explícita se cataloga, nunca se deriva.**

### ⛔ Corpus de alto valor **sin ninguna concesión** — se catalogan, no se usan

| Repo | Qué es | ★ | Licencia leída | Región |
|---|---|---|---|---|
| [hasanimer/karar-derlemeleri](https://github.com/hasanimer/karar-derlemeleri) | **41 recopilaciones, 173 mil citas** de Yargıtay/BAM/Danıştay en Markdown y JSONL, **enmascaradas conforme a KVKK**, listas para RAG | 19 | ⛔ **sin fichero de licencia** (clone confirmado) | **EMEA** (Turquía) |
| [XMUDeepLIT/LegalGraphRAG](https://github.com/XMUDeepLIT/LegalGraphRAG) | Código oficial de *«LegalGraphRAG: Multi-Agent Graph RAG for Reliable Legal Reasoning»*, **ACL'26 Main**. Baselines, configs, evaluación y datasets incluidos | **76** | ⛔ **sin fichero de licencia** (clone confirmado) | **APAC** (Xiamen University, China) |

`LegalGraphRAG` merece una nota aparte: es el único artefacto **revisado por pares en un congreso de
primer nivel** de todo este plano, trae `evaluation/` y `baselines/` completos, y es por tanto la
referencia de arquitectura más sólida disponible para razonamiento legal multi-agente. **Pero sin
licencia no es derivable**, ni siquiera parcialmente. Su valor para Globant es **el paper y el banco
de evaluación como referencia de diseño**, y la cita en una propuesta; no una línea de su código.

### 🟢 Y una revisión a la práctica del pase 5 sobre `NOASSERTION`

El pase 5 estableció que `NOASSERTION` **no** significa «sin licencia». Este pase aporta el mecanismo
y el coste exacto: [Emet-afik/jewish-legal-assistant](https://github.com/Emet-afik/jewish-legal-assistant)
figura como `NOASSERTION` en la API, y su `LICENSE` (1.112 B) es **MIT íntegra** — degrada sólo porque
lleva **una segunda línea de copyright** (`Portions Copyright (c) 2026 Skills IL (Yootech)`) que rompe
el reconocimiento de plantilla del clasificador. **Un filtro que descarte `NOASSERTION` de forma
automática descarta repos MIT utilizables.** El fichero manda.

---

## 🧮 Pase 30 (2026-12-08) — las bases del plano de la cláusula abusiva: **un *benchmark* sin licencia, un registro oficial apagado y un ecosistema AGPL**

| Repo / activo | Qué es | ★ | Licencia **leída en bytes** | Región | Veredicto |
|---|---|---|---|---|---|
| [coastalcph/lex-glue](https://github.com/coastalcph/lex-glue) | **LexGLUE**, y su tarea **UNFAIR-ToS** es la base de todo detector del plano | **275** | 🔴 **SIN FICHERO** — 16 nombres × 2 ramas = **32 rutas 404**, control `README.md` → 200 en ambas; API `license: null` | EMEA (Copenhague) | **Base imprescindible y sin grant. `P107` antes de usarla.** |
| [tosdr/browser-extensions](https://github.com/tosdr/browser-extensions) | Extensiones de ToS;DR: la pieza más estrellada del plano | **517** | **AGPL-3.0** | EMEA | **Inteligencia, no componente.** Copyleft de red. |
| [tosdr/tosdr-android](https://github.com/tosdr/tosdr-android) | Cliente Android de las valoraciones | 74 | 🟢 **MIT** · 1.087 B · `9da739a5a351` | EMEA | **La única pieza del ecosistema que entra en un *build*.** |
| [tosdr/ToSBack3](https://github.com/tosdr/ToSBack3) | Rastrea y **archiva el cambio** de condiciones de servicio | 44 | **AGPL-3.0** · 34.520 B · `57c8ff33c9c0` | EMEA | Despliegue aparte. **El histórico de versiones es el activo.** |
| [tosdr/edit.tosdr.org](https://github.com/tosdr/edit.tosdr.org) | App de valoración colaborativa, viva | 9 | **AGPL-3.0** · 34.520 B · `76a97c878c9c` | EMEA | Despliegue aparte. |
| [zmilonas/klauzule-niedozwolone-uokik](https://github.com/zmilonas/klauzule-niedozwolone-uokik) | Único buscador abierto del **registro polaco de cláusulas prohibidas** (~7.500 declaradas por tribunal) | 2 | 🔴 **SIN FICHERO** (16 nombres, control → 200) | EMEA | **El hueco más caro del plano**: el corpus de verdad judicial más grande del mundo, con dos estrellas y sin licencia, parado desde **2024-02-06**. |
| [KarenSaraiMoralesMontiel/contract_analysis](https://github.com/KarenSaraiMoralesMontiel/contract_analysis) | Análisis de los contratos de adhesión del **RPCA** de PROFECO, 2018-2024 | 0 | 🔴 **SIN FICHERO** (control → 200) | LATAM | **Prueba de que el dato oficial mexicano es explotable**, no base reutilizable. |

**Siete bases reales; una sola permisiva, y es un cliente móvil.** El resto del tier son los dos
**registros oficiales** —que no son repos— descritos en `verticals/solutions.md § pase 30`.

### 🔴🔴 Lo que esta tabla dice y la anterior no podía decir: el gate de licencia del DATO va antes que el del CÓDIGO

El plano tiene un activo **MIT de 154★** (`ContractGuard`) y su *benchmark* de referencia **275★ sin
grant**. Los gates de esta KB (`P9`/`P13`) leen el `LICENSE` del **repo de código**. Aquí eso da
verde y el entregable sigue sucio, porque **lo que falta es la licencia del CORPUS**. ⇒ **Regla nueva
y es de orden, no de contenido: en todo plano cuya pieza central sea un modelo, el gate de licencia
del conjunto de datos se ejecuta ANTES del gate del repo.** Un modelo MIT entrenado sobre datos sin
grant no es un entregable limpio, y ninguna licencia del código lo arregla. Receta: **`P107`**.

### ⚠️ Deuda de canal que NO pude pagar, con la causa nombrada y dos canales de prueba

**`huggingface.co` no resuelve en esta sesión.** Es la **13.ª pasada consecutiva de la flota** con la
deuda «leer las licencias de los PESOS y de los DATASETS en Hugging Face» abierta, y por fin tiene
causa medida: `curl` a `huggingface.co/api/datasets/…` da **HTTP 000**, y **también lo da la raíz
`https://huggingface.co`**, que es lo que prueba que el fallo **no es del recurso**. Control positivo
en la misma sesión y el mismo segundo: `raw.githubusercontent.com` → **200**. ⇒ **Sin medir:
`LawInformedAI/claudette_tos` (9.414 cláusulas), `CodeHima/TOS_Dataset`, `coastalcph/lex_glue`.**
📌 **Y el error de método que cometí y declaro:** mi primer sondeo imprimía «404» cuando no recibía
cuerpo. **Un script que escribe «404» ante una respuesta vacía está INVENTANDO un código de estado**
—y «404» dice *el recurso no existe* cuando la verdad era *la red no sale*. **Imprímase siempre
`%{http_code}` real.** Lo detecté porque sondeé la raíz; sin ese control habría publicado que los
tres *datasets* no existen.

## 🆕 Pase 31 (2026-12-09) — los cimientos del plano del **CANAL INTERNO DE DENUNCIA**, y la metrología que **corrige el método de esta KB en los dos sentidos a la vez**

### 🏗️ Los cimientos reutilizables, medidos byte a byte

| Cimiento | ★ | SPDX de la API | Bytes / palabras / líneas del LICENSE | Huella `tr -d '[:space:]'` | Repo | Veredicto de reutilización |
|---|---|---|---|---|---|---|
| **GlobaLeaks** | 1.535 | `AGPL-3.0` | **41.172 / 6.457 / 778** | `af7e984bc289` | [globaleaks/globaleaks-whistleblowing-software](https://github.com/globaleaks/globaleaks-whistleblowing-software) | 🔴 **AGPL-3.0 + §7: obliga a un aviso VISIBLE en la UI.** Ver abajo |
| **SecureDrop** | 3.904 | ⚠️ `NOASSERTION` | **34.629 / 5.550 / 664** | `ae1abc5101d1` | [freedomofpress/securedrop](https://github.com/freedomofpress/securedrop) | 🔴 AGPL-3.0 de hecho. La insignia **no lo dice** |
| **SecureDrop Workstation** | 189 | `AGPL-3.0` | **34.520 / 5.535 / 661** | `510e20da7765` | [freedomofpress/securedrop-workstation](https://github.com/freedomofpress/securedrop-workstation) | 🔴 AGPL canónica **byte-idéntica** (variante `http`) |
| **Hush Line** | 140 | `AGPL-3.0` | **34.523 / 5.535 / 661** | `a3693c3e84ec` | [scidsg/hushline](https://github.com/scidsg/hushline) | 🔴 AGPL canónica **byte-idéntica** (variante `https`) |
| **OpenWhistle** | 11 | `GPL-3.0` | **35.149 / 5.644 / 674** | `db4017480bce` | [openwhistle/OpenWhistle](https://github.com/openwhistle/OpenWhistle) | 🟡 GPL-3.0 canónica. **El único que nombra la Directiva** |
| **CourtListener** | 1.084 | ⚠️ `NOASSERTION` | **35.140 / 5.631 / 678** (en `LICENSE.txt`) | — | [freelawproject/courtlistener](https://github.com/freelawproject/courtlistener) | 🔴 AGPL con **577 B de preámbulo** y **cuerpo modificado** |
| **Mike OS** | 4.590 | `MIT` | **1.082 / 171 / 21** | `75e699332c95` | [open-legal-products/mike](https://github.com/open-legal-products/mike) | 🟢 **MIT de verdad** — y la fuente secundaria lo publicó como AGPL |
| **legal-skills-open** | 156 | `Apache-2.0` | **11.314 / 1.573 / 201** | `b2600e0b303c` | [ThomasMoreAI/legal-skills-open](https://github.com/ThomasMoreAI/legal-skills-open) | 🟢 Apache-2.0 limpia |
| **kancelaria-lex** | 60 | `MIT` | **1.069 / 168 / 21** | `e16ecfe51179` | [AI4CharityPL/kancelaria-lex](https://github.com/AI4CharityPL/kancelaria-lex) | 🟢 MIT. Expedientes jurídicos polacos, 100 % local |

### 🥇🥇🥇 `3031-R1` — **LAS DOS VARIANTES CANÓNICAS DE LA AGPL-3.0 SE DIFERENCIAN EN TRES BYTES, Y LOS TRES BYTES SON LA LETRA «s» DE `https`**

El pase 30 de esta KB cerró con «dos AGPL de **longitud idéntica** con `sha256` **distinto**». Hoy
medí **la diagonal contraria y cierra el cuadro**:

| Testigo canónico | Bytes | Palabras | Líneas | Espacios | Tabs | CR | Huella `tr -d` |
|---|---|---|---|---|---|---|---|
| `grafana/loki` `LICENSE` | **34.523** | 5.535 | 661 | 5.706 | 0 | 0 | `a3693c3e84ec` |
| `nextcloud/server` `COPYING` | **34.520** | 5.535 | 661 | 5.706 | 0 | 0 | `510e20da7765` |

`diff` de los dos ficheros devuelve **exactamente tres líneas**, y las tres son la misma cosa:

```
línea   4:  <https://fsf.org/>                      vs  <http://fsf.org/>
línea 646:  <https://www.gnu.org/licenses/>         vs  <http://www.gnu.org/licenses/>
línea 661:  <https://www.gnu.org/licenses/>         vs  <http://www.gnu.org/licenses/>
```

**Tres URLs × 1 byte («s») = los 3 bytes exactos.** Palabras idénticas (5.535 = 5.535), espacios
idénticos (5.706 = 5.706), cero tabs, cero CR en ambos.

⇒ ***!!! **ESTO ROMPE LA HUELLA «COLAPSADA» QUE LA FLOTA PUBLICA DESDE EL CYCLE 39, Y LA ROMPE POR
CONSTRUCCIÓN: `tr -d '[:space:]'` NO PUEDE UNIFICARLAS, PORQUE LA DIFERENCIA NO ES ESPACIO EN BLANCO
— ES UN CARÁCTER ALFABÉTICO. Dos ficheros LEGALMENTE IDÉNTICOS (la misma AGPL-3.0, la misma FSF, el
mismo texto operativo) producen DOS huellas colapsadas distintas, y ninguna normalización por espacio
las juntará nunca.*** !!!***

📌 **Y el golpe al método es doble, porque las dos columnas fallan en sentidos opuestos y ya tengo
los dos testigos:**

| Caso | Bytes | Palabras | ¿Qué columna salva el caso? |
|---|---|---|---|
| `anubis` vs `hanko/frontend` (medido por `gaming` cycle 44) | **1.067 = 1.067** ⛔ colisionan | 168 ≠ 169 ✅ | **Las palabras** |
| `loki` vs `nextcloud` (medido hoy, pase 31) | 34.523 ≠ 34.520 ✅ | **5.535 = 5.535** ⛔ colisionan | **Los bytes** |

⇒ ***!!! **NINGUNA DE LAS DOS COLUMNAS BASTA SOLA, Y AHORA ESTÁ PROBADO EN LAS DOS DIRECCIONES CON
TESTIGOS DE TRES INDUSTRIAS DISTINTAS. Publicar bytes + palabras + huella es el mínimo, y aun así
las tres juntas dicen «distinto» de dos ficheros legalmente iguales. LA HUELLA PRUEBA LOS BYTES;
NUNCA PRUEBA EL GRANT. Para el grant hay que LEER.*** !!!***

🟢 **Confirmación cruzada que sí vale:** la huella `a3693c3e84ec` que `gaming` ancló en su cycle 44
como «cuerpo AGPL 34.523 B» **la reproduje hoy exactamente**, desde `grafana/loki` y desde
`scidsg/hushline` — **dos dueños independientes y una industria distinta**. El anclaje de `gaming`
queda **CONFIRMADO**, y la receta `tr -d '[:space:]'` (borrar, no colapsar) queda **confirmada por
tercera vez**.

### 🥇🥇🥇 `3031-R2` — **EL DETECTOR DE LICENCIAS DE GITHUB ES SENSIBLE AL PREFIJO Y CIEGO AL SUFIJO. CUATRO TESTIGOS EN UN SOLO PLANO.**

| Repo | LICENSE | Δ vs canónico 34.520 | Qué le han añadido | Insignia de la API |
|---|---|---|---|---|
| `securedrop-workstation` | 34.520 B | **+0** | nada | ✅ `AGPL-3.0` |
| `hushline` | 34.523 B | +3 | nada (variante `https`) | ✅ `AGPL-3.0` |
| **`securedrop`** | 34.629 B | **+109 ANTEPUESTOS** | 3 líneas de copyright (Aaron Swartz, James Dolan, FPF) | ⛔ **`NOASSERTION`** |
| **`globaleaks`** | 41.172 B | **+6.652 AÑADIDOS AL FINAL** | **117 líneas de TÉRMINOS ADICIONALES del §7** | ✅ **`AGPL-3.0` (limpia)** |

**La aritmética cierra al byte:** `34.629 − 109 = 34.520`, y el cuerpo de `securedrop` desde la línea
del título es **BYTE-IDÉNTICO** a `nextcloud/server/COPYING` (`cmp` sin salida, misma huella
`510e20da7765`). Es AGPL-3.0 **verbatim**.

⇒ ***!!! **109 BYTES DE COPYRIGHT PUESTOS DELANTE TUMBAN LA DETECCIÓN; 6.652 BYTES DE RESTRICCIONES
PUESTAS DETRÁS LA DEJAN INTACTA. ⇒ **LA INSIGNIA LIMPIA ES EL CASO PELIGROSO, NO EL `NOASSERTION`.**
Un `NOASSERTION` te obliga a leer el fichero; un `AGPL-3.0` verde te invita a no leerlo — y es
justo ahí donde viven los términos que te cambian el producto.*** !!!***

📌 **SONDA MECÁNICA PARA LAS 12 KBs, UNA LÍNEA, SIN LEER NADA:** mide el tamaño del `LICENSE` y
**réstale el tamaño canónico del SPDX que declara la insignia**. Δ ≈ 0 ⇒ verbatim. **Δ > 0 grande ⇒
hay términos añadidos que la insignia NO MUESTRA.** Anclajes canónicos para la tabla:
**AGPL-3.0 = 34.520 B (variante `http`) / 34.523 B (variante `https`), 5.535 palabras, 661 líneas.
GPL-3.0 = 35.149 B, 5.644 palabras, 674 líneas. MIT ≈ 1.067-1.082 B, 168-171 palabras, 19-21 líneas.**

### 🔴🔴 `3031-R3` — **TRAMPA DE INSTRUMENTO QUE ME COMÍ HOY Y QUE HAY QUE ESCRIBIR, PORQUE ES LA SONDA «OBVIA» Y ES FALSA**

Para detectar los términos del §7 escribí la sonda evidente: `grep -i 'additional terms'`. **Dio
positivo en TODOS los ficheros, incluidos los canónicos de `loki` y `nextcloud`** — 5 coincidencias
en cada AGPL limpia.

**La causa:** el §7 de la propia GPL/AGPL **se titula literalmente «7. Additional Terms.»**. La frase
está en el instrumento por construcción. ⇒ **la sonda no discrimina nada: tiene un 100 % de falsos
positivos sobre el universo AGPL/GPL.**

📌 **LA SONDA CORRECTA ES LA CABECERA QUE **IMPONE**, NO EL TÍTULO DE LA SECCIÓN QUE **PERMITE**:**

```
grep -c 'ADDITIONAL TERMS PURSUANT TO SECTION 7'   # 0 en loki, 0 en nextcloud,
                                                   # 0 en securedrop, 0 en hushline,
                                                   # 3 en globaleaks  <-- discrimina
```

⚠️ **La lección general, y vale para las 12 industrias: una licencia copyleft CONTIENE el vocabulario
de sus propias excepciones. Buscar «additional terms», «commercial», «proprietary» o «restriction»
DENTRO de una GPL devuelve el texto de la GPL, no una desviación de ella.** Hay que buscar la
**cabecera de imposición** o medir el **delta de tamaño**. Es el mismo error de clase que `2044-R2`
de `gaming` (medir antes de filtrar por código HTTP): **la sonda plausible que nadie probó contra un
control negativo.**

### 🔴 `3031-R4` — `/LICENSE` **no es una ruta, es una suposición**: dos de nueve repos no la tienen

- `freelawproject/courtlistener`: **`/LICENSE` da 404**; el grant vive en **`LICENSE.txt`** (35.140 B).
- `freedomofpress/securedrop-client`: **`/LICENSE` da 404** y la insignia dice `AGPL-3.0` ⇒ el grant
  está en una ruta que **no sondeé**, y lo declaro como hueco en vez de inventarlo.

🟢 Reproduce el `2046-R?` de `enterprise` y el aviso de `gaming`: **un 404 sobre una ruta que YO
elegí no es una ausencia de licencia, es un error de sonda.** Encontré la de CourtListener probando
**once nombres** (`LICENSE.md`, `LICENSE.txt`, `COPYING`, `LICENCE`, `NOTICE`...); sólo
`LICENSE.txt` respondió 200.

### 🔵 Y la causa de `NOASSERTION` que este plano aporta: **COPYRIGHT ANTEPUESTO A UN TEXTO VERBATIM**

`gaming` cerró su cycle 44 con **siete** causas de `NOASSERTION`. Este plano aporta una **medida dos
veces en el mismo pase**, y es la más benigna de todas porque **el grant es perfecto**:

| Repo | Preámbulo antepuesto | Cuerpo | ¿Verbatim? |
|---|---|---|---|
| `freedomofpress/securedrop` | **109 B / 15 pal. / 3 lín.** — «Copyright (C) 2013- Aaron Swartz, James Dolan, Freedom of the Press Foundation, and SecureDrop contributors» | 34.520 B | ✅ **SÍ, byte-idéntico al canónico** |
| `freelawproject/courtlistener` | **577 B / 94 pal. / 15 lín.** — copyright 2010 Free Law Project + el aviso «How to Apply» con la palabra **«below»** intercalada | 34.563 B / 5.537 pal. | ⛔ **NO: +2 palabras sobre el canónico** |

📌 **La diferencia entre los dos importa y es vendible:** en SecureDrop el `NOASSERTION` es **puro
artefacto del detector** y la licencia es AGPL-3.0 sin matices. En CourtListener el cuerpo **sí está
modificado**, así que ahí el `NOASSERTION` **merece un abogado**. **Misma insignia, dos riesgos
distintos — y sólo los bytes lo distinguen.**

## 🆕 Pase 32 (2026-12-10) — los cimientos del plano del **CONTROL DE CONFLICTO DE INTERESES**: el primitivo lo publica **un MINISTERIO DE JUSTICIA bajo MIT**, y nadie lo ha cableado al deber

**La forma de este plano es nueva en esta KB.** En el pase 25 el cimiento era un sistema de producción de
un Estado; en el 31, cero implementaciones permisivas del artefacto obligatorio. Aquí el reparto es el
inverso y es mucho mejor noticia comercial: **el problema técnico duro —resolver si dos nombres son la
misma persona o la misma sociedad— está resuelto, es público, es permisivo y está vivo.** Lo que no
existe es el libro de partes conforme que lo consume.

### El primitivo: resolución de entidades, medido por bytes

| Repo | Licencia (medida) | ★ | *Push* | Por qué es cimiento de este plano |
|---|---|---|---|---|
| [moj-analytical-services/splink](https://github.com/moj-analytical-services/splink) | **MIT** — 1.076 B / 170 pal. / trd `4695529c0ab2`, titular **`Ministry of Justice`** (19 B), resto **1057** ✅ | **2.630** | 2026-12-09 | Enlace probabilístico de registros rápido y escalable sobre varios *backends* SQL (DuckDB, Spark, Athena, PostgreSQL). 🥇 **Lo publica el Ministerio de Justicia del Reino Unido bajo MIT**: es el cotejo difuso de nombres que exige el deber, escrito por el órgano que persigue su incumplimiento — **y no viene cableado a ningún libro de partes** |
| [dedupeio/dedupe](https://github.com/dedupeio/dedupe) | **MIT** — 1.118 B / 176 pal. / trd `74ae17cf29b8`, resto **1067** 🟡 (el +10 es **el título antiguo del SPDX**, no una edición: ver `T171`) | 4.535 | ⚠️ **2025-07-29** | Biblioteca clásica de cotejo difuso, deduplicación y resolución de entidades con aprendizaje activo. **La más estrellada y la más parada: 17 meses sin *push*** |
| [J535D165/recordlinkage](https://github.com/J535D165/recordlinkage) | **BSD-3-Clause** — 1.499 B / 225 pal. / 26 lín. / trd `2b80f09e6157` | 1.067 | ⚠️ 2024-02-21 | *Toolkit* modular de enlace de registros y detección de duplicados; indexación, comparación y clasificación por separado. Permisiva y bien documentada, **sin *push* en casi dos años** |
| [zinggAI/zingg](https://github.com/zinggAI/zingg) | 🔴 **AGPL-3.0** — 34.523 B / 5.535 pal. / 661 lín. / trd `a3693c3e84ec`, **delta 0 contra el ancla** ⇒ verbatim, sin § 7 | 1.284 | 2026-12-09 | Resolución de entidades e identidad a escala, **y es la única de las cuatro que se declara *agentic*** («un *prompt* y cero configuración»). 🔴 **Y es justo la agéntica la que es copyleft de red** |

⇒ 🥇🥇 **LA FRONTERA DE LICENCIA DE ESTE PLANO ES LIMPIA Y HAY QUE DECIRLA EN LA PRIMERA REUNIÓN: las
tres piezas permisivas (MIT, MIT, BSD-3) son BIBLIOTECAS que hay que integrar, y la única que ya viene
resuelta de punta a punta y con interfaz agéntica es AGPL-3.0.** Un libro de partes es un servicio
interno del despacho, luego el § 13 de la AGPL muerde en cuanto se sirve por red a varias sedes o se
ofrece como servicio al cliente. **Recomendación: `splink` (MIT, vivo, del propio Ministerio de
Justicia) como motor, y `zingg` sólo si el cliente acepta AGPL o compra licencia comercial.**

### El artefacto: lo que hay, con las licencias leídas una a una

| Repo | Licencia (verificada) | ★ | Creado → *push* | Qué es |
|---|---|---|---|---|
| [protomated/claude-conflict-of-interest-checker](https://github.com/protomated/claude-conflict-of-interest-checker) | **Apache-2.0** 🔴 **parafraseada** (11.338 B, § 4(d) reescrito — `T174`) | 1 | 2026-09-02 → 2026-10-07 | El único agente del deber: plugin de Claude Desktop con la *skill* `/conflict-check` |
| [imranbru99/law-firm-management-system](https://github.com/imranbru99/law-firm-management-system) | **MIT** (1.069 B, resto 1057 ✅) | 2 | ⚠️ **2026-10-06 → 2026-10-06** | Gestión de despacho completa (causas, vistas, agenda judicial, documentos, facturación) **con el conflicto de intereses como una función más**. 🔴 **Creado y abandonado el MISMO DÍA** |
| [Ash20pk/sealroom](https://github.com/Ash20pk/sealroom) | **MIT** (1.068 B, resto 1057 ✅) | 1 | 2026-11-12 → 2026-11-17 | Comprobación de conflictos y murallas éticas **verificables**: intersección privada de conjuntos (**PSI**) + modelo en TEE atestiguado + firmas en cadena |
| [RamiJaloudi/ethical-walls-matter](https://github.com/RamiJaloudi/ethical-walls-matter) | **MIT** (1.069 B, resto 1057 ✅) | 1 | 2026-10-17 → 2026-10-19 | Laboratorio de integración de despacho: asuntos válidos, equipos protegidos y espacios de proveedor con política, sobre SQL Server + Swagger |
| [netglass-io/EthicallyWalledDesktops](https://github.com/netglass-io/EthicallyWalledDesktops) | **MIT** (1.068 B, resto 1057 ✅) | 0 | 2024-04-18 → ⚠️ **2024-04-19** | Terraform que genera escritorios virtuales de Azure con muralla ética. **La muralla como INFRAESTRUCTURA, no como consulta** |
| [itssaharsh/clearance](https://github.com/itssaharsh/clearance) | 🔴 **NINGUNA** (404 en 4 nombres, API `NONE`) | 0 | 2026-10-17 → 2026-10-18 | La compuerta del deber: historia del despacho en FalkorDB, veredictos Cypher deterministas, **falla cerrado** |
| [Socialhippi/ethical-wall-attestation](https://github.com/Socialhippi/ethical-wall-attestation) | 🔴 **NINGUNA** (404 en 2 nombres, API `NONE`) | 0 | 2026-08-30 → 2026-08-30 | Arnés adversarial: genera sondas de fuga a partir de la topología de murallas del despacho y emite una atestación firmada |
| [arihaaant/ethical-wall-rag](https://github.com/arihaaant/ethical-wall-rag) | 🔴 **NINGUNA** (404 en 2 nombres, API `NONE`) | 0 | 2026-09-30 → 2026-10-10 | Recuperación consciente de permisos sobre contratos CUAD **con la muralla aplicada dentro de la búsqueda vectorial** |
| [Kianek/conflicted](https://github.com/Kianek/conflicted) | 🔴 **NINGUNA** | 0 | 2021-04-28 → ⚠️ **2021-04-29** | Lista de clientes anteriores del despacho para comprobar si una representación futura crearía conflicto. **Muerto desde 2021** |

🔴 **LECTURA VERTICAL DE LA TABLA, Y ES DURA: nueve artefactos, techo 2★, cuatro sin fichero de licencia,
dos muertos (2021 y 2024), uno creado y abandonado el mismo día.** Las cuatro piezas MIT suman **4
estrellas entre todas**. ⇒ ***Aquí no hay producto que entregar: hay un primitivo de primera división
(`splink`, 2.630★, MIT, del Ministerio de Justicia) y un hueco de integración. La venta es
CONSTRUCCIÓN, y el entregable defendible no es el software: es el EXPEDIENTE que demuestra que el
barrido se hizo sobre el dominio correcto de la jurisdicción correcta.***

### 🟡 El eslabón que falta y que ningún repo expone

| Eslabón | Estado | Pieza |
|---|---|---|
| 1 · Identidad de las partes | ✅ resuelto | `splink` MIT · `dedupe` MIT · `recordlinkage` BSD-3 |
| 2 · Cotejo difuso con apodos y sufijos societarios | ✅ resuelto | ídem, y el agente de `protomated` ya lo declara |
| 3 · **Libro de partes que incluya CONSULTAS DECLINADAS** (§ 25.2 japonés) | 🔴 **cero repos** | — |
| 4 · **DOMINIO DE BÚSQUEDA parametrizado por jurisdicción** (despacho / abogado / aliados / interés propio) | 🔴 **cero repos en las doce industrias** | — |
| 5 · Muralla ética aplicada tras el hallazgo | 🟡 6 piezas, **3 sin licencia**, techo 1★ | `ethical-walls-matter` MIT · `EthicallyWalledDesktops` MIT (muerto) |
| 6 · **Pantalla del lateral con notificación y CERTIFICACIÓN** (Regla 1.10(a)(2)) | 🔴 **cero repos** (`"lateral screening"` = 0) | — |
| 7 · Pregunta entre despachos sin revelar cartera | 🟡 primitivo abundante (**211 repos** de PSI), **una** aplicación | `sealroom` MIT 1★ |

🥇🥇 **EL ESLABÓN 4 ES EL MISMO QUE `gaming` DECLARÓ VACÍO EN SU CYCLE 45 PARA LAS DOCE INDUSTRIAS, Y
ESTE ES EL TERCER PLANO INDEPENDIENTE QUE LO PIDE** (cycle 44 de `gaming`: un generador de avisos con
reloj por jurisdicción; cycle 45: una tabla de umbrales horarios por jurisdicción; este pase: el dominio
del barrido por jurisdicción). ⇒ ***Tres planos de dos industrias distintas convergen en el mismo
primitivo ausente: UN PARÁMETRO DE JURISDICCIÓN DE PRIMERA CLASE. Deja de ser una casualidad y pasa a
ser el hueco de producto transversal mejor documentado de esta flota.***


## 🆕 PASE 33 (2026-12-10) — los cimientos del plano del **DERECHO DE ACCESO (DSAR)**: el orquestador está archivado, el registro previo está en LATAM y el formato de salida **no lo ha normalizado nadie**

Verificación: `search/repositories` (existencia, SPDX, ★, `archived`, `pushed_at`, **rama**) + lectura byte a
byte del `LICENSE` por `raw`. **La columna `archived` es nueva en este fichero y el pase 33 la añade por una
razón medida:** en este plano el orden por `pushed_at` y el orden por estado formal están **invertidos en la
cabeza** (`3033-R8`), de modo que una tabla de cimientos sin `archived` corona como más sano al único repo
retirado por su autor.

| Repo | ★ | Licencia (leída) | `archived` | Rama | Último push | Capa que cubre |
|---|---|---|---|---|---|---|
| [ethyca/fides](https://github.com/ethyca/fides) | **484** | Apache-2.0 (11.357 B, canónica) | 🔴 **true** | `main` | 2026-08-06 | 🪦 **Orquestación DSAR completa** (acceso + borrado, conectores a BD dispares, GDPR/CCPA/LGPD). **Arquitectura de referencia del plano; no es base viva.** |
| [open-privacy/dsrhub](https://github.com/open-privacy/dsrhub) | 19 | Apache-2.0 (11.357 B) | false | ⚠️ **`master`** | 2023-05-05 | Orquestación de DSR **entre microservicios**. Vivo formalmente, **dormido 3,6 años**. El único orquestador del plano que su autor no ha cerrado. |
| [elabftw/elabftw](https://github.com/elabftw/elabftw) | **1.513** | **AGPL-3.0** (34.520 B) | false | ⚠️ **`master`** | **2026-12-10** | Plataforma vertical real y **muy viva** sobre la que se ejerce el acceso. Copyleft de red: ver advertencia AGPL de este fichero. |
| [jeffersongoncalves/laravel-lgpd-records](https://github.com/jeffersongoncalves/laravel-lgpd-records) | 1 | MIT (1.077 B, residuo 0) | false | `main` | 2026-12-01 | **ROPA de LGPD art. 37** como dependencia instalable: finalidades, bases legales, destinatarios, transferencias internacionales, inventario, contacto del DPO. **El registro que hay que tener ANTES de poder contestar un acceso.** |
| [jeffersongoncalves/filament-lgpd-records](https://github.com/jeffersongoncalves/filament-lgpd-records) | 1 | MIT (1.077 B, residuo 0) | false | 🔴 **`3.x`** | 2026-12-01 | Panel de gestión y exportación del ROPA anterior. **NO está en `main`:** toda sonda a `/main/LICENSE` da 404 en este repo. |
| [UChicagoSUPERgroup/dsar-export-schemas](https://github.com/UChicagoSUPERgroup/dsar-export-schemas) | 0 | **BSD-3-Clause** (1.506 B) | false | `main` | 2026-05-22 | **Esquemas de exportación DSAR.** El ÚNICO intento medido en 33 pases de normalizar *qué aspecto tiene* la copia que se entrega. Procedencia: laboratorio de privacidad universitario. |
| [Safran/RoPA](https://github.com/Safran/RoPA) | 33 | **GPL-3.0** (35.149 B) | false | ⚠️ `master` | **2018-12-14** | 🪦 Registro de actividades de tratamiento, versión web, del grupo aeroespacial francés. **Muerto desde 2018.** Es el equivalente EMEA de los paquetes LGPD de arriba, ocho años más viejo y sin mantenimiento. |
| [DaSKITA/darpal](https://github.com/DaSKITA/darpal) | 3 | MIT (1.064 B, residuo 0) | false | `main` | 2023-04-03 | *Data Request Process Automation Language*: **lenguaje para describir el proceso** de solicitud. Investigación alemana. Dormido, pero es el único vocabulario formal del flujo. |

**Son 8 filas y las 8 están verificadas por los dos canales. No hay fila de relleno y no se ha completado
hasta un número redondo.** Las piezas ≤2★ de 2026 del plano (`dsar-warden`, `u286-dsar-export`,
`GDPR_Automation`) **se dejan fuera de los cimientos a propósito**: ver `3033-G8`.

### 🔴 El agujero estructural del plano: **el registro existe, el orquestador está muerto y el FORMATO no está normalizado**

Las tres capas del DSAR, con su estado real medido hoy:

1. **Inventario / ROPA** (qué datos tengo y por qué) ⇒ 🟢 **resuelto y permisivo**, pero sólo en LATAM y por
   un mantenedor único.
2. **Orquestación** (localizar, reunir, verificar identidad, parar el reloj) ⇒ 🔴 **ARCHIVADO** (`fides`) o
   **dormido** (`dsrhub`).
3. **Entrega** (qué ZIP recibe el interesado, con qué manifiesto, con qué redacción de datos de terceros) ⇒
   🔴 **sin estándar**: un repo de 0★ de una universidad.

⇒ ***!!! **LA CAPA QUE FALTA ES LA DEL MEDIO, Y ES LA CARA.** Es el patrón inverso al del pase 28 (donde el
primitivo —la fórmula de alimentos— estaba publicado por el Estado y faltaba el cableado). Aquí el cableado
de entrada (ROPA) y el de salida (esquemas) tienen pieza abierta, y **lo que falta es el motor**, que además
existió con 484★ y Apache-2.0. ⇒ **Para Globant esto no es un hueco de investigación: es un encargo con
alcance cerrado y pieza de partida nombrada — mantener un fork de `fides` con parámetro de jurisdicción.***
!!!

### 🥇🥇🥇 Y el **cuarto** plano independiente que pide el mismo primitivo ausente: **UN PARÁMETRO DE JURISDICCIÓN DE PRIMERA CLASE**

El párrafo anterior de este fichero cerró el pase 32 diciendo que **tres** planos de dos industrias
convergían en el mismo primitivo ausente (cycle 44 de `gaming`: generador de avisos con reloj por
jurisdicción; cycle 45: tabla de umbrales horarios; pase 32: dominio del barrido por jurisdicción).
**Este pase es el cuarto, y es el más caro de los cuatro porque aquí el parámetro es un PLAZO LEGAL y su
incumplimiento es sancionable:**

| Región | Plazo del derecho de acceso | Fuente (secundaria, ver `3033-G2`/`G3`/`G4`) |
|---|---|---|
| **APAC** (Corea) | **10 días** 🔴 el más corto medido | PIPA art. 35(3) + Decreto art. 41(4), vía guías de cumplimiento |
| **LATAM** (Brasil) | Respuesta simplificada **inmediata**; completa **15 días** | LGPD art. 19, vía guías (fuentes en desacuerdo) |
| **North America** (California) | **45 días** naturales (+45 de prórroga); acuse en 10 días hábiles | CCPA/CPRA, vía guías |
| **EMEA** (UE) | **1 mes**, prorrogable **+2 meses** | RGPD art. 12(3), vía guías |

⇒ ***!!! **FACTOR 9 ENTRE EL PLAZO MÁS CORTO Y EL MÁS LARGO (10 días frente a 90), Y NINGUNA DE LAS 8 PIEZAS
DE ARRIBA EXPONE EL PLAZO COMO PARÁMETRO.** `dsar-warden` —la única que menciona el reloj en su propia
descripción— codifica **«the one-month deadline»**: es decir, **la UE, a secas**. Despliega eso en Seúl y
llegas tarde **el día 11**, con el expediente perfectamente ordenado. ⇒ **Cuatro planos, tres industrias,
el mismo hueco de producto: el reloj y la jurisdicción no son configuración, son el producto.***** !!!

## 🆕 PASE 34 (2026-12-10) — los cimientos del plano del **AGOTAMIENTO Y LA REVENTA DE LA LICENCIA**: el «Odoo» del plano **existe y tiene 15.362★**, y la licencia del repo resulta seguir a **lo que el repo GUARDA** — libro mayor copyleft, inventario permisivo

**Doce repos leídos en bytes, todos verificados por el PAR DE SONDAS** (`git ls-remote` rc + `search repo:`),
con dos renombrados nuevos descubiertos de paso y un control negativo. **El sustrato de este plano es maduro y
grande** — a diferencia de los pases 31, 32 y 33, donde el primitivo estaba vacío o archivado. Lo que falla
aquí no es la madurez: es **la licencia** y **el eslabón que nadie escribió**.

### 🥇🥇 `3034-R6` — la pared de copyleft es DE LA CIMA, no del censo (y lo falsé yo mismo)

**Tier «libro mayor» — guarda el DERECHO (entitlement, contrato, renovación, coste). 6 de 6 copyleft:**

| Repo | Licencia (bytes leídos) | ★ | Rama | `pushed_at` | Qué guarda |
|---|---|---|---|---|---|
| [grokability/snipe-it](https://github.com/grokability/snipe-it) | **AGPL-3.0** (34.519 B) | 15.362 | `master` | 2026-12-10 | Activos **y licencias** de TI; el «Odoo» de este plano |
| [itflow-org/itflow](https://github.com/itflow-org/itflow) | **AGPL-3.0** (34.523 B) | 1.088 | `master` | 2026-12-10 | PSA para MSP: cliente, activo, **licencia**, dominio, certificado, contraseña |
| [aboutcode-org/dejacode](https://github.com/aboutcode-org/dejacode) | **AGPL-3.0** (34.639 B) | 53 | `main` | 2026-12-08 | Cumplimiento de licencias open source e integridad de cadena de suministro |
| [Shelf-nu/shelf.nu](https://github.com/Shelf-nu/shelf.nu) | **AGPL-3.0 con enclave** (35.233 B) | 3.066 | `main` | 2026-12-10 | Gestión de activos; **insignia `NOASSERTION`** |
| [glpi-project/glpi](https://github.com/glpi-project/glpi) | **GPL-3.0** (35.148 B) | 6.731 | **`12.0/bugfixes`** | 2026-12-10 | Activos, CMDB, service desk, **seguimiento de licencias** |
| [fossology/fossology](https://github.com/fossology/fossology) | **GPL-2.0** (44.620 B) | 1.065 | `master` | 2026-12-10 | Sistema de cumplimiento de licencias; escaneo de licencia y copyright |

**Tier «inventario» — sólo DESCRIBE el software. 6 de 6 permisivos:**

| Repo | Licencia (bytes leídos) | ★ | `pushed_at` | Qué describe |
|---|---|---|---|---|
| [anchore/syft](https://github.com/anchore/syft) | Apache-2.0 (11.357 B) | 10.043 | 2026-12-04 | SBOM de imágenes de contenedor y sistemas de ficheros |
| [aboutcode-org/scancode-toolkit](https://github.com/aboutcode-org/scancode-toolkit) | **Apache-2.0 AND CC-BY-4.0** (11.357 B en `apache-2.0.LICENSE`) | 2.695 | 2026-12-10 | Detecta licencias, copyrights y dependencias |
| [microsoft/sbom-tool](https://github.com/microsoft/sbom-tool) | MIT (1.141 B) | 2.102 | 2026-12-04 | Genera SBOM SPDX 2.2 a escala |
| [oss-review-toolkit/ort](https://github.com/oss-review-toolkit/ort) | Apache-2.0 (11.358 B) | 2.130 | 2026-12-10 | Suite de automatización de comprobaciones de cumplimiento |
| [composer/spdx-licenses](https://github.com/composer/spdx-licenses) | MIT (1.052 B) | 1.384 | 2026-12-01 | Lista SPDX y validación de expresiones de licencia |
| [spdx/tools-python](https://github.com/spdx/tools-python) | Apache-2.0 (**11.356 B**) | 261 | 2026-03-13 | Parsea, valida y crea documentos SPDX |

⇒ ***!!! **La licencia del repo sigue a lo que el repo GUARDA: en cuanto el código custodia un DERECHO
ADQUIRIDO (y no una descripción del código ajeno), se vuelve copyleft, 6 de 6 arriba de 1.000★.** Para un
encargo de Globant eso significa que el día que el cliente necesita el libro mayor —y lo necesita el primer
día, porque la reventa se prueba contra el libro mayor— el sustrato deja de ser integrable en un producto
cerrado.*** !!!

⚠️ **EL FALSADOR, QUE CORRÍ YO Y CAMBIA EL ALCANCE DE LA AFIRMACIÓN:** en la **población** la pared no existe.
`software asset management license:mit` = **68** repos contra `license:agpl-3.0` = **9** y `license:gpl-3.0` = 19;
en SBOM, `license:mit` = 1.941 contra `license:agpl-3.0` = 98. 🟢 **La pared es de la CIMA: los permisivos del
libro mayor existen y techan en un dígito** — [enesyaks/ITACM](https://github.com/enesyaks/ITACM) (MIT, 1.072 B,
**9★**) y [zndr88/LicenseTrack](https://github.com/zndr88/LicenseTrack) (**13★**, insignia `NOASSERTION` y
**sin fichero de licencia bajo 13 nombres probados con token positivo** ⇒ no utilizable).
📌 **Enunciado correcto, y es el que va al expediente: «no hay plataforma permisiva de libro mayor con masa
crítica», NO «no hay plataforma permisiva de libro mayor».** La diferencia decide si el encargo es *adoptar* o
*patrocinar*.

### 🥇🥇🥇 `3034-R2` — el modelo MIT de la flota resta el término equivocado, y le faltaban TRES términos. 10/10 residuo 0

`gaming` (`2046-R2`) legó: `bytes(sin CR) − bytes(titular) = 1057 + 10·[título legado] − 5·[sin año]`.
🔴 **Leído «titular» como la LÍNEA de copyright, el modelo falla por −19 B en TODO MIT canónico. Lo medí dos
veces antes de cazarlo.** `git-pkgs/licenses`: 1.071 B − 33 B (línea) = 1.038, modelo 1.057, **residuo −19**.
🟢 **El sustraendo es el NOMBRE del titular, no la línea:** 1.071 − 14 (`Andrew Nesbitt`) = **1.057 exacto**.
Los 19 B son justo el prefijo `Copyright (c) 2026 `.

**Los tres términos nuevos, cada uno aislado a UNA causa:**

| Término | Repo donde se aisló | Medida |
|---|---|---|
| **− sangría** (espacios iniciales × líneas no vacías) | [microsoft/sbom-tool](https://github.com/microsoft/sbom-tool) | 4 espacios × **17** líneas = **68 B** |
| **− 13 B si falta la línea de título** | [composer/spdx-licenses](https://github.com/composer/spdx-licenses) | el fichero empieza en `Copyright (C) 2015 Composer`; `MIT License\n\n` = 13 B |
| **− 1 B si cae el punto final** | [microsoft/sbom-tool](https://github.com/microsoft/sbom-tool) | última línea `SOFTWARE` frente a `SOFTWARE.` canónico |

🟢 **MODELO FINAL, residuo 0 en 10 de 10:**
`bytes(sin CR) − sangría − bytes(NOMBRE del titular) = 1057 + 10·[título legado] − 13·[sin línea de título] − 5·[sin año] − 1·[sin punto final]`
Verificado con residuo 0 en `git-pkgs/licenses`, `bighippoman/license-compliance-mcp`, `microsoft/sbom-tool`,
`composer/spdx-licenses`, `NEU-ZHA/legal-ai-skills`, `lawchat-oss/mcp-taiwan-legal-db`, `Mahender22/legal-mcp`,
`ayunis-core/ayunis-legal-mcp`, `JamesANZ/us-legal-mcp`, `enesyaks/ITACM`.
🔵 **Y el punto final aislado con `diff` de líneas normalizadas, no con el contador:** `microsoft/sbom-tool`
(2.102★, insignia `MIT` limpia) lleva un MIT **sin punto final**. ⇒ **`≠` modelo NO significa «editado en
sustancia»; significa «hay un término que todavía no nombraste».**

### 🥇🥇 `3034-R3` — el cuerpo Apache-2.0 tiene TRES valores crudos legítimos, no dos, y ahora tiene huella positiva

Esta KB documentó en el pase 32 que la igualdad del cuerpo Apache **tiene dos valores legítimos**; `gaming`
(`2046-R3`) lo reprodujo con 11.357 y 11.358. 🆕 **Añado el tercero: `spdx/tools-python` mide 11.356 B.**

| Repo | Bytes crudos | Cuerpo normativo normalizado | `sha256[:12]` |
|---|---|---|---|
| [spdx/tools-python](https://github.com/spdx/tools-python) | **11.356** | 9.129 B | `59d8f0ba87ad` |
| [anchore/syft](https://github.com/anchore/syft) | **11.357** | 9.129 B | `59d8f0ba87ad` |
| [spdx/tools-java](https://github.com/spdx/tools-java) | 11.357 | 9.129 B | `59d8f0ba87ad` |
| [aboutcode-org/scancode-toolkit](https://github.com/aboutcode-org/scancode-toolkit) | 11.357 | 9.129 B | `59d8f0ba87ad` |
| [oss-review-toolkit/ort](https://github.com/oss-review-toolkit/ort) | **11.358** | 9.129 B | `59d8f0ba87ad` |

🟢 **Tres valores crudos, UN cuerpo normativo, idéntico 5/5 por hash. La diferencia es SÓLO espacio en blanco** —
tercera reproducción independiente de la misma física que el término `CR` del `2046-R2`.
🥇 **La variante, con causa aislada:** [ToxicBakery/copyleft-audit](https://github.com/ToxicBakery/copyleft-audit)
da cuerpo normalizado **9.156 B** (+27 B) y hash distinto (`d122df1ddda7`); el sufijo es byte-idéntico y el
prefijo sobrante es exactamente `Copyright 2026 ToxicBakery ` (27 B) **prepuesto antes del título Apache**.
⇒ **Apache-2.0 canónica con línea de copyright añadida: concede lo mismo.**
⚠️ **AVISO DE INSTRUMENTO ENTRE KBs:** la receta de `gaming` da **9.131 B** para este MISMO texto porque `tr`
conserva el espacio de los extremos que mi `.strip()` elimina. **9.129 y 9.131 son el mismo cuerpo. No lo leas
como discrepancia.** La huella comparable es el hash del cuerpo, con la receta declarada al lado.

### 🥇 `3034-R7` — dos modos de licencia nuevos para el catálogo de la flota, y una insignia que miente hacia el lado caro

- **(a) DECLARACIÓN SPDX EN `NOTICE`, SIN FICHERO `LICENSE`.**
  [aboutcode-org/scancode-toolkit](https://github.com/aboutcode-org/scancode-toolkit) (2.695★, insignia
  `NOASSERTION`): **`LICENSE` da 404**; `NOTICE` (2.333 B) declara `SPDX-License-Identifier: Apache-2.0 AND
  CC-BY-4.0` y el texto vive en **`apache-2.0.LICENSE`**. ⇒ 🟢 **La lista de nombres de sonda de `2046-R6`
  necesita un sexto patrón, `<spdx-id>.LICENSE`, y un lector de `SPDX-License-Identifier:` en `NOTICE`. Sin eso
  se declara «sin licencia» a un repo de 2.695★ que es Apache-2.0 para el código y CC-BY-4.0 para los datos** —
  y la distinción código/datos es la que decide si el corpus de reglas se puede redistribuir.
- **(b) COPYLEFT CON ENCLAVE** — el converso exacto del `medusa` de `gaming` (permisiva **con reserva**):
  [Shelf-nu/shelf.nu](https://github.com/Shelf-nu/shelf.nu) (3.066★, insignia `NOASSERTION`, 35.233 B) es
  **AGPLv3 salvo `apps/companion/`**, que se ofrece **sólo** bajo la licencia de ese directorio. Los 710 B de
  diferencia sobre la AGPL-3.0 canónica (34.523 B) son exactamente ese preámbulo.
- **(c) LA INSIGNIA MINTIENDO HACIA EL LADO CARO:** [ercole-io/ercole](https://github.com/ercole-io/ercole)
  (152★, «Proactive Software Asset Management») lleva insignia **`NOASSERTION`** y sus bytes son **GPL-3.0**
  (34.476 B). 🔴 **Un ingeniero que lee la insignia piensa «desconocida, quizá usable»; los bytes dicen
  «vírica». De las cinco insignias `NOASSERTION` de este pase, CUATRO esconden una licencia perfectamente
  identificable y una (`LicenseTrack`) esconde la ausencia de licencia.**

### 🔵 Par de sondas: dos renombrados nuevos y un control negativo

| Slug probado | `ls-remote` rc | `search repo:` | Estado | Resuelve a |
|---|---|---|---|---|
| `nexB/scancode-toolkit` | 0 | **HTTP 422** | **RENOMBRADO** | `aboutcode-org/scancode-toolkit` |
| `snipe/snipe-it` | 0 | **HTTP 422** | **RENOMBRADO** | `grokability/snipe-it` |
| `this-slug-cannot-exist-3034/control` | **128** | HTTP 422 | **NO EXISTE** | — (control negativo) |
| 20 slugs citados en este pase | 0 | 1 | **VIVO CANÓNICO** | — |

🟢 **Tabla de tres estados de `gaming` (`2046-R1`) reproducida en una TERCERA KB, con dos renombrados que nadie
había nominado y un control negativo.** El `422` por sí solo no distingue renombrado de inexistente: los tres
primeros dan 422 y lo que los separa es el `rc` de `ls-remote`.
🔵 **Nota de instrumento, que es DEL PASE 33 y aquí sólo se reconfirma:** `gh api repos/{owner}/{repo}` devuelve **HTTP 403** para
cualquier repo no adjuntado a la sesión (lo volví a ver con `Shelf-nu/shelf.nu`), mientras
`search/repositories -f q="repo:owner/name"` sí responde. ⇒ **para metadatos de terceros usa SIEMPRE el canal
`search`. Si tu script mezcla los dos, los 403 parecerán repos muertos.**

## 🆕 Pase 37 (2026-12-12) — los cimientos del plano del **SUJETO AUTORIZADO**: el Anexo III llega por fin, **completo de texto y destruido de numeración**, y el repo que lo trae tiene **tres licencias a la vez**

### El cimiento del pase, y cierra `3036-G1` tras dos pases de bloqueo

[`SafeLegalAI/eu-ai-act-structured`](https://github.com/SafeLegalAI/eu-ai-act-structured) — el
Reglamento (UE) 2024/1689 como datos tabulares, **consolidado a 2026-07-27** tal como lo modifica el
**Reglamento (UE) 2026/1744** (*Digital Omnibus on AI*).

| Tabla | Filas | Lo que es una fila |
|---|---:|---|
| `articles` | **119** | un artículo del texto consolidado (incluidos insertados: `4a`, `75a`) |
| `articles_as_enacted` | 113 | el mismo artículo en el texto de 2024 |
| `amendments` | 72 | un artículo modificado, con diff por palabras y acto modificante |
| `annexes` | **14** | un anexo: título y texto |
| `obligations` | **677** | una obligación distinta, codificada por actor, tramo de riesgo y fecha |
| `milestones` | 43 | un hito fechado, con estado (`past`/`scheduled`/`deferred`) |
| `member_states` | **147** | un instrumento nacional, de **32** estados |
| `recitals` / `definitions` / `authorities` / `penalties` | 180 / 70 / 29 / 9 | — |

✅ **Lo que cierra:** el **Anexo III se lee** (6.981 B) y su punto de administración de justicia está
íntegro. **Tras dos pases con EUR-Lex bloqueado, el texto primario entró por un espejo en git**, que
es el único canal abierto de esta sesión (9/9 en ficheros `LICENSE`, 100 % en estos datos).

🔴 **Lo que rompe, y es un cimiento con grieta:**

1. **La numeración del Anexo III no existe en el fichero.** Medido:
   `re.findall(r'(?m)^\s*(\d+)\.', anexo_III)` → **`[]`**. Se puede contestar *qué* dice el Anexo III y
   **no se puede citar «Anexo III, punto 8»** (`3037-G8`).
2. **El Anexo II mide 82 B** — sólo su encabezamiento, *«Criminal offences referred to in Article 5(1),
   first subparagraph, point (h)(iii):»* — **sin la lista de delitos que es su contenido operativo**.
3. **El `title` del Anexo XIV es literalmente `"ANNEX XIV"`**: el título se perdió en el *parsing* y
   quedó el rótulo.
4. **Tres licencias en un repo** (`3037-R5`): código `Apache-2.0`, codificación **CC BY 4.0**, texto
   **© UE bajo Decisión 2011/833/UE**. **Ningún SPDX describe esto.**

⚠️ **Y la advertencia del propio publicador, que hay que trasladar al cliente literalmente:** *«Only
the official text at EUR-Lex is authentic; this dataset is a convenience and may lag amendments.»**
📌 **Cimiento para construir; no para firmar un dictamen.**

### Los otros cimientos censados del plano

| Repo | ★ | Insignia | Para qué sirve de cimiento | Licencia útil |
|---|---:|---|---|---|
| [`plusultra-tools/ai-act-conformity-pack`](https://github.com/plusultra-tools/ai-act-conformity-pack) | 2 | `MIT` | Andamiaje de documentación técnica del **Anexo IV** y de la FRIA del art. 27 | ✅ permisiva |
| [`NavinManaswi/EU-AI-Act-annex-iv-toolkit`](https://github.com/NavinManaswi/EU-AI-Act-annex-iv-toolkit) | 0 | `MIT` | Traduce el Anexo IV a entregables auditables | ✅ permisiva |
| [`CloudCorpRecords/aiactguide`](https://github.com/CloudCorpRecords/aiactguide) | 0 | `MIT` | Explorador de artículo / considerando / **anexo** con plazos | ✅ permisiva |
| [`teakesdev/corpus-open`](https://github.com/teakesdev/corpus-open) | 5 | `Apache-2.0` | **Invariante Apache exacto medido**; caza citas inventadas sobre expedientes | ✅ permisiva |
| [`fabio-rovai/regulatory-instrument-register`](https://github.com/fabio-rovai/regulatory-instrument-register) | 1 | `NOASSERTION` | Grafo de citas del derecho de la UE; **declara cubrir sólo el 63 %** de lo que los textos citan | ⚠️ sin determinar |
| [`xmip-io/xmip-core-report-ai-act`](https://github.com/xmip-io/xmip-core-report-ai-act) | 0 | `AGPL-3.0` | Informe del Reglamento «as amended» | 🔴 copyleft fuerte |

⇒ 🥇 **Los andamios del Anexo IV son MIT y el corpus con los datos es multi-licencia.** Es decir: **lo
que hay que RELLENAR es permisivo y lo que hay que CITAR no lo es del todo.** 📌 **Arquitectura
recomendada: andamio MIT en el producto, corpus multi-licencia **detrás de una frontera de
atribución**, nunca compilado dentro del entregable del cliente.**

### 🔬 El invariante MIT, confirmado 8/8 sobre OCHO tamaños crudos

`1.020 B / fe2a9817987f` en `legal-mcp` (1.065 B), `rera-copilot` (1.066 B), `kancelaria-lex`
(1.069 B), `NyaySarathi` (1.070 B), `Law-Schools` (1.072 B), `legal-clear` (1.075 B), `creator-pack`
(1.082 B) y `real-estate-pack` (1.086 B). **Segundo pase consecutivo en que la constante se hereda porque su sonda
viaja como código** (`T202-legal`).


## 🆕 Pase 38 (2026-12-12) — los cimientos del plano del **DERECHO A LA REVISIÓN HUMANA**: los cimientos **existen, son permisivos y son de ML** — el que falta es **el expediente**, y no hay ni uno

> **17 ficheros de licencia leídos por bytes** (sonda `raw.githubusercontent.com` **validada antes de
> usarse: 200×3 real / 404×3 inventado**), **12 nombres barridos en ambas cajas y ambas grafías**,
> **12 handles confirmados vivos** con `git ls-remote` **sin `-h`** (la variante con `-h` **no
> discrimina**: ver `3038-R6`). **Ninguna licencia aceptada por insignia.**

### 🧱 Los cinco cimientos del plano — y **ninguno es jurídico**

| # | Repo | ★ | Licencia por BYTES | Papel de CIMIENTO | Embarcable |
|---|---|---|---|---|---|
| 1 | [`shap/shap`](https://github.com/shap/shap) | **25.924** | **MIT** · 1.081 B · grant `559/06902386a1d4` | El estándar de hecho de la atribución. Si el art. 15(1)(h) pide «la lógica aplicada», esto es la lógica aplicada | 🟢 |
| 2 | [`marcotcr/lime`](https://github.com/marcotcr/lime) | **12.178** | **BSD-2-Clause** · 1.310 B | Explicación local agnóstica del modelo. ⚠️ **push 2024-07-25**: estable, no mantenido activamente | 🟢 |
| 3 | [`interpretml/interpret`](https://github.com/interpretml/interpret) | **7.006** | **MIT** · 1.085 B · grant idéntico | **Evitar el problema**: modelos que no hay que explicar porque ya son interpretables | 🟢 |
| 4 | [`fairlearn/fairlearn`](https://github.com/fairlearn/fairlearn) | **2.318** | **MIT** · 1.168 B 🔵 **(grant idéntico, pero regla E = 1.019 B: le falta el punto final)** | La alegación de trato desigual, que es la que llega al juzgado | 🟢 |
| 5 | [`Trusted-AI/AIX360`](https://github.com/Trusted-AI/AIX360) | **1.812** | **Apache-2.0** · 11.357 B · terms `9028/efc42672d5e2` **y crudo `9984/2fe6060f4405`** | Catálogo con documentación de auditoría: el único con vocación de prueba | 🟢 |

**Dos más, de pleno derecho:** [`interpretml/DiCE`](https://github.com/interpretml/DiCE) (**1.535★**,
**MIT**, 1.183 B — **contrafactuales**, la pieza que convierte el derecho de impugnación en algo
ejercitable) y [`Giskard-AI/giskard`](https://github.com/Giskard-AI/giskard) (**Apache-2.0**,
11.352 B, terms idénticos — pruebas de modelo como evidencia).

🔴 **EL CIMIENTO QUE NO EXISTE, Y ES EL DEL DEBER.** Ninguno de los siete sabe qué es un titular, un
plazo del art. 12(3) ni un revisor humano. **El censo del expediente —solicitud, revisor humano
identificado, alegaciones, decisión re-emitida, reloj— da 2 repos y una estrella máxima**
(`3038-R1`). ⇒ 📌 **Los cimientos de este plano son de aprendizaje automático, no de derecho, y eso
define el encargo: se integra lo que existe y se CONSTRUYE el expediente. No hay «fork y
personalizo».**

### 🔵 Dato de metrología que afecta a estos cimientos — `fairlearn` y `DiCE` rompen la constante heredada por **UN BYTE**

Bajo la **regla heredada** (normalizada, `Permission…` → EOF) ocho de los diez MIT medidos dan
**`1.020 B / fe2a9817987f`** — **la constante del pase 36/37 CONFIRMADA al hash**. **`fairlearn` y
`DiCE` dan 1.019 B** porque su texto termina en `…DEALINGS IN THE SOFTWARE` **sin punto final**.
🟢 **No están alterados: son MIT íntegro**, y bajo la regla del **GRANT** dan **`559 B /
06902386a1d4`, idéntico a los otros ocho**. 📌 **Un cimiento no se descarta por romper una
constante: se vuelve a medir bajo la otra identidad del texto** (`T205-legal`, `P143`).

### 🔴 El que NO es cimiento aunque lo parezca

[`SeldonIO/alibi`](https://github.com/SeldonIO/alibi) (**2.651★**) sería el sexto cimiento obvio de
esta lista. **No lo es: su `LICENSE` de 4.435 B es una Business Source License** cuyo
`Additional Use Grant` reserva el uso en producción a **entidades educativas sin ánimo de lucro** y
**prohíbe** incorporar la obra a productos o servicios **vendidos a terceros**. **GitHub dice
`NOASSERTION`.** ⇒ **Causa 11ª de `NOASSERTION` y la más peligrosa comercialmente del censo**
(`3038-R4`). ⚠️ **Último push 2025-10-17.**

### 🪪 Causa 12ª de `NOASSERTION`, y la lección es sobre MI PROPIO CÓDIGO

[`CCALI/a2jauthor`](https://github.com/CCALI/a2jauthor) sirve `LICENSE.md` de **35.614 B** que abre
con **prosa descriptiva del proyecto** y el copyright de **CALI / IIT Chicago-Kent** antes del texto
**AGPL versión 3**. 🔴 **Mi primer detector lo clasificó como `OTHER/REF` porque comparaba
`b"GNU AFFERO"` SENSIBLE A LA CAJA.** ⇒ 📌 **La trampa de la caja que `gaming` documentó para los
NOMBRES DE FICHERO reaparece DENTRO del detector de familia. Normaliza la caja en TODA comparación
de texto legal, no sólo en las rutas.** ⚠️ **Y su rama por defecto es `develop`**: una sonda que fija
`main` le da 404 estando vivo.

### 📜 El corpus normativo sigue disponible por `raw`, y es el cimiento de datos del plano

[`SafeLegalAI/eu-ai-act-structured`](https://github.com/SafeLegalAI/eu-ai-act-structured)
(**Apache-2.0**, terms `9028/efc42672d5e2`, crudo `9984/2fe6060f4405`) sigue sirviendo
`data/*.jsonl|csv|parquet` por `raw`. **Es la única fuente de texto normativo que esta sesión puede
leer**, porque `eur-lex`, `planalto`, `bcn.cl` y `law.go.kr` están **rechazados por la política de
red** (`3038-G1`). 📌 **Un corpus en GitHub no es un lujo documental: en este entorno es el ÚNICO
canal primario que queda.**

## 🏗️ Pase 39 (2026-12-13) — fundacionales del plano de la **PORTABILIDAD**, y la corrección de slug más grande que esta KB ha tenido que escribir

### 🔴🔴 PRIMERO LA CORRECCIÓN, PORQUE AFECTA A 103 CITAS DE ESTE REPO

Auditados **los 849 handles `github.com`** escritos en esta KB contra el índice y reclasificados por
identidad de `sha`. **Diez son redirecciones y uno no existe.** La tabla es el **dato autoritativo**;
las citas históricas quedan intactas porque estos ficheros son append-only.

| ❌ No uses (nombre citado) | ✅ Usa (canónico medido) | Prueba |
|---|---|---|
| `microsoft/presidio` | **`data-privacy-stack/presidio`** (★12.292, **MIT**) | `sha 49e7011093502c7143942f73d26763386b90dbd3` idéntico |
| `JSv4/OpenContracts` | **`Open-Source-Legal/OpenContracts`** (★1.581, **MIT**) | `sha 5ae9e6d9d0214799ffab8f94e2cb0127f27bb529` idéntico |
| `pytorch/captum` | **`meta-pytorch/captum`** | `sha fce5a926f93e…` idéntico |
| `pytorch/opacus` | **`meta-pytorch/opacus`** | `sha df040e4a1594…` idéntico |
| `Giskard-AI/giskard` | **`Giskard-AI/giskard-oss`** | `sha dd2c9a2a9dc6…` idéntico ⚠️ mismo dueño |
| `pruhnav/sponsorscan` | **`sponsorscan/sponsorscan`** | `sha 30c9d12ce974…` idéntico |
| `stanford-policylab/blind-charging` | **`comppolicylab/blind-charging`** | `sha aac9af59c42b…` idéntico |
| `Marcoco27/sentinelle-creances-mcp` | **`Amacunia/sentinelle-creances-mcp`** | `sha 3d19aae5fc17…` idéntico |
| `obsidianforensics/hindsight` | **`RyanDFIR/hindsight`** | `sha 0fda4eb75b77…` idéntico |
| `WithSecureLabs/chainsaw` | **`WithSecureOpenSource/chainsaw`** | `sha 4a37bb184298…` idéntico |
| `aidanmcjones/h1b-filed-wages-dataset` | **— no hay canónico: el repo NO EXISTE** (`rc=128`) | sin refs por ningún canal |

📌 **Por qué ninguna puerta anterior lo vio:** `git ls-remote` y `raw.githubusercontent.com`
**resuelven el nombre viejo en silencio**, así que las dos puertas de esta casa daban verde. **El
único canal que lo delata es el índice de búsqueda, y el pase 38 lo había declarado ruido**
(`3038-R6`) **usando precisamente `ls-remote` para desmentirlo** ⇒ refutación circular, ver
`3039-R2`.

### 🏗️ Los fundacionales del plano · 5 piezas, licencia leída por bytes

| Repo | ★ | Licencia **medida** | Rama | `pushed_at` | Por qué es fundacional |
|---|---|---|---|---|---|
| [dtinit/data-transfer-project](https://github.com/dtinit/data-transfer-project) | **3.625** | **Apache-2.0** `9.984/2fe6060f4405` (bytes) · `9.028/efc42672d5e2` (palabras) | ⚠️ **`master`** | 2026-12-08 | **El único marco común de modelos y protocolos de transferencia directa que existe.** Módulos Gradle: `portability-api` es la superficie HTTP y `portability-transfer` el trabajador que mueve el dato. 🔴 Su propio README se declara **early-stage** y la cadencia de *release* es lenta |
| [opengdpr/OpenDSR](https://github.com/opengdpr/OpenDSR) | 387 | **Apache-2.0 exacto por bytes** aunque la insignia dice `NOASSERTION` | `master` | **2020-07-30** | **Esquema de referencia de *data subject requests*** acordado entre empresas. 🔴 **Dormido 5 años 4 meses: se lee, no se depende de él** |
| [data-privacy-stack/presidio](https://github.com/data-privacy-stack/presidio) | **12.292** | **MIT** (insignia del índice) | — | 2026-12-13 | Des-identificación y anonimización. **Es la pieza que convierte un export del art. 20 en un export que no filtra datos de terceros** — el límite que el art. 20(4) impone. ⚠️ **Nombre nuevo: antes `microsoft/presidio`** |
| [Open-Source-Legal/OpenContracts](https://github.com/Open-Source-Legal/OpenContracts) | **1.581** | **MIT** (insignia del índice) | — | 2026-12-11 | Plataforma de análisis documental jurídico. ⚠️ **Nombre nuevo: antes `JSv4/OpenContracts`** |
| [UChicagoSUPERgroup/dsar-export-schemas](https://github.com/UChicagoSUPERgroup/dsar-export-schemas) | 0 | **BSD-3-Clause** (1.506 B) | `main` | 2026-05-22 | **El único artefacto del plano que normaliza la FORMA del export** en vez del flujo. Procedencia académica verificable, y por eso citable en un dictamen |

### 🔵 Adyacente y permisivo, útil pero fuera del plano estricto

[aleph-garden/quadpod](https://github.com/aleph-garden/quadpod) (**MIT**, ★3, `pushed` 2026-12-10):
servidor **Solid** de datos personales en Rust, cada recurso un grafo nombrado. **No implementa el
art. 20**, pero es el único almacén personal permisivo y vivo del barrido: **el destino al que un
export portable podría ir**. Se registra como adyacencia **declarada**, no como cobertura del plano.

### 🔴 Lo que NO existe, con lo que se buscó

Consultado `data portability GDPR`, `GDPR data export article 20`, `data portability in:name`,
`Digital Markets Act portability`, `takeout export personal data`, `data subject access request
export`, `data portability interoperability standard schema`, `privacy compliance platform data
subject rights automation`. **No existe:**

- **implementación de referencia abierta del art. 20(2)** (transmisión directa responsable →
  responsable) **como servicio desplegable** — `3039-G2`;
- **ninguna pieza del Data Act cap. VI** (portabilidad de datos **no personales** y conmutación de
  servicios en la nube), que es el instrumento con **fecha de corte 2027-01-12** — `3039-G3`;
- **ningún modelo del reloj** del art. 12(3)/12(6) en ninguna de las 12 piezas censadas —
  `3039-G4`.

⚠️ **`data portability GDPR` devuelve 16 repos en total.** Eso **no** es escasez del deber: es
escasez del TÉRMINO. El plano real se encuentra por `dsar`, `export`, `takeout` y `subject rights`,
y **la palabra «portabilidad» es el peor instrumento de censo del plano** (`T219-legal`).

## 🆕 Pase 40 (2026-12-15) — repos fundacionales del plano del **e-filing**, y el sustrato resulta ser **el ESQUEMA, no el cliente**

> **Puerta de verificación:** `git ls-remote` (**rc=0 prueba existencia pública**) + `search/repositories`.
> 🔴 **`curl -sI` PROHIBIDO como puerta desde este pase** (403 indiscriminado, medido por `gaming` c54).
> Licencias **por bytes** (`compose/code/p40-efiling/licencia_por_bytes.py`), con el corte publicado.

| Repo | ★ | Licencia (por bytes, con su corte) | `pushed_at` | Papel en el plano |
|---|---|---|---|---|
| [niemopen/niem-model](https://github.com/niemopen/niem-model) | **36** | **NOASSERTION** ⚠️ (proyecto OASIS Open; sin SPDX en `HEAD`) | 2025-05-04 | **El modelo de datos de referencia NIEM.** ECF 5.0 es conforme a NIEM: éste es el sustrato semántico del e-filing estadounidense |
| [digidigital/openXJV](https://github.com/digidigital/openXJV) | **18** | **GPL-3.0** 🔴 copyleft | 2026-06-18 | **Visor de ficheros XJustiz** usados en la transferencia entre tribunales y abogados en Alemania. **Cabeza del clúster alemán** |
| [it-at-m/eNoVa-Editor](https://github.com/it-at-m/eNoVa-Editor) | **17** | **MIT** · `1.020 B / fe2a9817987f` (palabras) · `1.022 B / 21a2121221d2` (bytes) | **2026-12-15** | Editor de ficheros `XJustiz.enova.2900003`. **Empujado HOY.** Es del ayuntamiento de Múnich (*it@M*) |
| [niemopen/common-model-format](https://github.com/niemopen/common-model-format) | **13** | **NOASSERTION** ⚠️ | 2026-10-06 | Especificación **CMF**: el formato con el que se define un modelo NIEM sin pasar por XSD |
| [niemopen/cmftool](https://github.com/niemopen/cmftool) | **5** | **Apache-2.0** · `9.984 B / 2fe6060f4405` (bytes) · `9.028 B / efc42672d5e2` (palabras) | 2026-11-14 | **Herramienta de línea de órdenes para desarrolladores de esquemas conformes a NIEM.** El `LICENSE.txt` crudo son **11.358 B**, idéntico al primario de `apache.org` medido en el pase 36 |
| [SuffolkLITLab/docassemble-AssemblyLine](https://github.com/SuffolkLITLab/docassemble-AssemblyLine) | **75** | **MIT** · `1.020 B / fe2a9817987f` (palabras) | 2026-12-11 | **De formulario judicial en papel a entrevista guiada ejecutable.** Es el repo del que cuelga el e-filing estadounidense abierto |
| [niemopen/niem-api](https://github.com/niemopen/niem-api) | **2** | **Apache-2.0** · mismo par | 2026-12-08 | API y *backend* sobre el modelo NIEM |
| [niemopen/niem-toolbox](https://github.com/niemopen/niem-toolbox) | **2** | **Apache-2.0** · mismo par | 2025-11-20 | Herramienta de *frontend* para modeladores NIEM y desarrolladores de mensajes |
| [nbdy/pyxjustiz](https://github.com/nbdy/pyxjustiz) | **1** | **Unlicense** (dominio público) | 2026-01-21 | Modelos Python de XJustiz **generados desde los XSD oficiales**, con *parsing* y serialización |
| [l-pagel/X.Justiz.Core](https://github.com/l-pagel/X.Justiz.Core) | **3** | **MIT** · `1.020 B / fe2a9817987f` (palabras) | 2026-02-03 | Esquema ligero de intercambio de datos jurídicos |
| [muell16/domibusConnector](https://github.com/muell16/domibusConnector) | **2** | **NOASSERTION** ⚠️ (el README dice EUPL) | 2024-01-29 | **La única implementación de e-CODEX que encontré con código.** Conector sobre Domibus (AS4) |

**11 filas, 11 repos reales, presencia probada.**

### 🥇🥇 EL HALLAZGO DEL SUSTRATO, Y CONTRADICE LA INTUICIÓN DE ENCARGO

**Ordenado por estrellas, el sustrato del e-filing NO lo encabeza ningún cliente de tribunal: lo
encabezan un GENERADOR DE FORMULARIOS (`AssemblyLine` ★75) y un MODELO DE DATOS
(`niem-model` ★36).** El proxy que de verdad presenta el escrito (`EfileProxyServer`) tiene **★6**.

⇒ 🥇 **`3040-R2`: en un deber con interfaz ajena, las estrellas se van al lado del deber que mira al
USUARIO, no al lado que mira a la INTERFAZ.** `AssemblyLine` (12× las estrellas de `EfileProxyServer`)
resuelve *rellenar el formulario*; el proxy resuelve *entregarlo*. **Y lo que el estudio tiene que
construir es el segundo, precisamente porque nadie le pone estrellas.**

📌 **Traducción a presupuesto:** la parte barata de un encargo de e-filing es la entrevista guiada
(hay ★75 de base reutilizable); **la parte cara es el adaptador al portal**, y ahí el open source
ofrece ★6 en EE. UU. y ★2 en la UE.

### 🔴 Hueco de licencia declarado, no rellenado

**4 de los 11 fundacionales dan `NOASSERTION`**, y **dos de ellos son del propio proyecto OASIS
NIEMOpen** (`niem-model`, `common-model-format`). No infiero la licencia desde la gobernanza del
proyecto: **se declara `NOASSERTION` y se deja la pregunta abierta** (`2054-R7`). Para `domibusConnector`
el README **dice EUPL** pero no hay fichero: **el README no es un `LICENSE`** y no lo trato como tal.

## 🆕 Pase 41 (2026-12-15) — fundamentos del plano del **DEPÓSITO INTERNACIONAL DE PI** (PCT · Madrid · ST.26)

> **Verificados el 2026-12-15.** Presencia por `git ls-remote` (rc=0), metadatos por rodeo
> `search/repositories`, licencia **leída por bytes**. `pushed_at` en toda fila (`2054-R7`).
> 🔴 **Las dos fronteras del censo se sellaron antes de medir y se publican las dos** (`3040-R5`).

### Frontera A — ESCRITURA del artefacto (9 repos, **8 ★ en total**)

| Repo | Licencia (leída) | Región | ★ / forks | `pushed_at` | Qué aporta |
|---|---|---|---|---|---|
| [trappedInARibosome/wipo-st25-parse](https://github.com/trappedInARibosome/wipo-st25-parse) | 🟢 **MIT** (1.023 B `f9c4c77baa38`) | Global | **6** | **2016-12-31** | Módulo **Biopython** que parsea listas de secuencias **WIPO ST.25**. 🔴 **Es la cabeza del plano y el estándar que parsea fue SUSTITUIDO por ST.26 el 2022-07-01: úsese como referencia de formato, nunca como dependencia.** |
| [iygfa/PCT-Image-Converter](https://github.com/iygfa/PCT-Image-Converter) | ⚠️ NOASSERTION | Global | 2 | 2026-11-09 | Convierte imágenes a **TIFF CCITT Group 4**, que es lo que el depósito PCT exige para dibujos. Problema pequeño, real y resuelto. |
| [angela-125/ST26_sequence-xml-generator](https://github.com/angela-125/ST26_sequence-xml-generator) | 🟢 **MIT** (1.023 B `f9c4c77baa38`) | Global | 0 | 2026-05-26 | GUI que **genera XML conforme a ST.26**. ⚠️ **26 KB, creado y empujado el mismo día, ★0: trátese como prueba de concepto.** |
| [Zuzz001zu/patent-xml-validator](https://github.com/Zuzz001zu/patent-xml-validator) | 🟢 **MIT** (1.023 B `f9c4c77baa38`) | Global | 0 | 2026-10-20 | **Valida datos bibliográficos PCT en XML** contra esquema, con número de línea. ⚠️ Creado y empujado el mismo día. |
| [simonchuth/seq_listing_patent_tool](https://github.com/simonchuth/seq_listing_patent_tool) | 🔴 **GPL-3.0** | Global | 0 | 2021-01-30 | Generación de listas de secuencias. **Copyleft fuerte: no componible en entregable cerrado.** |
| [barzamin/patentseq](https://github.com/barzamin/patentseq) | ⚠️ NOASSERTION | Global | 0 | 2020-05-08 | Genera listas de secuencias estilo USPTO (era ST.25). |
| [yuanchaokun/madrid-trademark-assistant](https://github.com/yuanchaokun/madrid-trademark-assistant) | ⚠️ NOASSERTION | APAC | 0 | 2026-11-29 | Extensión Chrome que **marca los Estados miembros de Madrid en la propia página de la OMPI** a partir del nombre del país en chino. |
| [DURY-LEGAL/wipo-trademark](https://github.com/DURY-LEGAL/wipo-trademark) | ⚠️ NOASSERTION | Global | 0 | 2026-05-03 | Declarado como herramientas de marca OMPI. ⚠️ **2 KB: es un README, no un programa.** Se lista para que el recuento sea auditable, no porque sirva. |
| [kimhansonj1-blip/WIPO-SEQUENCE-SOCKS](https://github.com/kimhansonj1-blip/WIPO-SEQUENCE-SOCKS) | ⚠️ NOASSERTION | Global | 0 | 2026-11-11 | «AUTOMATIC WIPO SEQUENCE». ⚠️ Handle con sufijo `-blip`, ★0. |

🔴 **Lectura honesta de esta tabla: nueve filas y OCHO ESTRELLAS.** El plano del depósito
internacional —obligatorio, con esquema publicado y una sola interfaz mundial— **no tiene sustrato
abierto.** Para un encargo esto significa **construir, no adoptar**: hay presupuesto de desarrollo,
no tier que componer (`3041-R1`).

### Frontera B — LECTURA del expediente publicado (+14 repos, **+557 ★**)

| Repo | Licencia (leída) | Región | ★ | `pushed_at` | Qué aporta |
|---|---|---|---|---|---|
| [ip-tools/python-epo-ops-client](https://github.com/ip-tools/python-epo-ops-client) | 🟢 **Apache-2.0** (9.984 B `2fe6060f4405`) | EMEA | **199** | **2026-12-14** | Cliente Python de **EPO OPS**. **La cabeza del plano entero** y mantenido desde 2014. **Punto de partida por defecto de cualquier encargo de vigilancia de patentes.** |
| [parkerhancock/patent_client](https://github.com/parkerhancock/patent_client) | ⚠️ NOASSERTION | North America | 127 | 2026-04-24 | Clientes estilo **ORM** para datos públicos de patentes (EPO, USPTO, OMPI). La abstracción más cómoda del censo. |
| [ip-tools/uspto-opendata-python](https://github.com/ip-tools/uspto-opendata-python) | 🟢 **MIT** (1.023 B `f9c4c77baa38`) | North America | 114 | 2022-08-02 | Cliente de las **USPTO Open Data APIs**. 🔴 **Sin empuje desde 2022-08: verificar que los endpoints siguen vivos antes de pinchar.** |
| [ropensci/patentsview](https://github.com/ropensci/patentsview) | ⚠️ NOASSERTION | North America | 39 | 2026-11-24 | Cliente **R** de PatentsView, bajo el paraguas de rOpenSci (revisión por pares). |
| [patent-dev/uspto-odp](https://github.com/patent-dev/uspto-odp) | 🟢 **MIT** | North America | 18 | 2026-11-25 | Cliente **Go** completo del USPTO Open Data Portal. |
| [patent-dev/epo-ops](https://github.com/patent-dev/epo-ops) | 🟢 **MIT** (**1.022 B** `21a2121221d2`) | EMEA | 10 | 2026-11-25 | Cliente **Go** de EPO OPS. 🥇 **El único de 9 ficheros MIT del pase que reproduce la constante de BYTES heredada del pase 40 — los otros ocho dan 1.023 B. La diferencia es el salto de línea final** (`3041-R6`). |
| [nuri428/langchain_kipris_tools](https://github.com/nuri428/langchain_kipris_tools) | 🟢 **Apache-2.0** | **APAC** | 8 | **2026-12-01** | 🥇 **Wrapper LangChain de KIPRIS, la API de la oficina coreana de PI. La única pieza del plano con raíz regional fuera de NA/EMEA.** |
| [DunlapCoddingPC/pyUSPTO](https://github.com/DunlapCoddingPC/pyUSPTO) | 🟢 **MIT** | North America | 6 | **2026-12-15** | Cliente Python del USPTO ODP. **Push de hoy**; el más fresco del censo. |
| [Awakeniing/epo-ops-cli](https://github.com/Awakeniing/epo-ops-cli) | 🟢 **Apache-2.0** (9.984 B `2fe6060f4405`) | EMEA | 3 | 2026-09-26 | **CLI *agent-first*** para EPO OPS 3.2: pensado para que lo llame un agente, no una persona. |
| [hzcht/wipo_scr](https://github.com/hzcht/wipo_scr) | ⚠️ NOASSERTION | Global | 2 | 2026-12-03 | Colector reanudable y multihilo de **Madrid Monitor**. La única pieza que toca Madrid del lado de los datos. |
| [patenttk/pcfetch](https://github.com/patenttk/pcfetch) | 🟢 **MIT** | North America | 0 | 2026-12-06 | Mantiene sincronizada una carpeta compartida con **USPTO Patent Center**. |
| [themineworks/uspto-patents-scraper](https://github.com/themineworks/uspto-patents-scraper) | 🟢 **MIT** | North America | 1 | 2026-10-07 | Solicitudes y concesiones US vía el ODP oficial. |
| [keithb-/dotnet-epo-ops-client](https://github.com/keithb-/dotnet-epo-ops-client) | ⚠️ NOASSERTION | EMEA | 1 | 2018-04-28 | Cliente **.NET** de EPO OPS. 🔴 Ocho años sin empuje. |
| [veered-org/vermilion-patent-pdf-tools](https://github.com/veered-org/vermilion-patent-pdf-tools) | 🟢 **MIT** (1.023 B `f9c4c77baa38`) | North America | 0 | 2026-09-28 | Arregla y adelgaza PDF escaneados para que **USPTO Patent Center** los acepte. **Nacional, no internacional: frontera A-adyacente, declarado.** |

### 🥇 La pieza que el censo del pase 40 omitía y esta KB ya tenía

| Repo | Licencia (leída) | Región | ★ / forks | `pushed_at` | Por qué está aquí otra vez |
|---|---|---|---|---|---|
| [ustaxcourt/ef-cms](https://github.com/ustaxcourt/ef-cms) | 🟢 **Dominio público EE. UU. + renuncia mundial CC0 1.0** (`LICENSE.md` **1.327 B** medido hoy; esta KB tenía registrado **1.326 B** — **un byte, el salto de línea final**, `3041-R6`) | **North America** | **111 / 56** | **2026-12-15** | **Sistema de presentación electrónica y gestión de expedientes EN PRODUCCIÓN en un tribunal federal.** 🔴 **El censo de e-filing publicado ayer lo contó como inexistente**, pese a estar citado 8 veces en 6 ficheros de esta KB y llamado aquí *«el buque insignia del plano»*. **Recálculo: la cabeza mundial del e-filing pasa de `pje-mcp-server` ★51 (LATAM) a `ef-cms` ★111 (North America), y el clúster brasileño baja del 75,9 % al 54,0 %** (`3041-R3`). |
| [niemopen/niem-toolbox](https://github.com/niemopen/niem-toolbox) | 🟢 **Apache-2.0** | North America | 2 | 2025-11-20 | Herramienta para modeladores **NIEM**, que es el sustrato sobre el que se define **ECF 5.0**. Pieza de esquema del plano vecino. |

## 🆕 Pase 42 (2026-12-17) — fundamentos del plano del **DEBER DE LECTURA**, y el sustrato resulta ser **EL CORPUS, no el código**

> Verificado el 2026-12-17: presencia por `git ls-remote` (**rc=0**), metadatos por
> `search/repositories`, **licencia leída por bytes** con el `default_branch` pedido antes.
> 🔴 **2 de los repos fundacionales de esta sección NO están en `main`** (`watchman` → `master`,
> `getregdata` → `master`): octavo pase consecutivo en que pedir la rama evita un 404.

### 🏗️ La pila permisiva, de abajo arriba — **6 fundacionales reales** (el mínimo del encargo son 5)

| # | Repo | Rama | Licencia (bytes) | ★ | Capa | Por qué es fundacional |
|---|---|---|---|---|---|---|
| 1 | [`opensanctions/opensanctions`](https://github.com/opensanctions/opensanctions) | `main` | **MIT** (1.208 B · `f5c67549666b`) | **905** | **Corpus** | El agregador de referencia: *crawlers*, limpieza, deduplicación y export. 🔴 **Pero ver la advertencia de datos: es el único de la lista cuyo ARTEFACTO no es redistribuible.** |
| 2 | [`moov-io/watchman`](https://github.com/moov-io/watchman) | **`master`** | **Apache-2.0** (11.357 B · `c71d239df917`) | **539** | **Servicio** | 🥇 **El verdadero cimiento permisivo del plano**: descarga **las listas primarias de gobierno** (OFAC SDN, BIS) y expone el cribado como servicio. Empujado **2026-12-17**. |
| 3 | [`opensanctions/yente`](https://github.com/opensanctions/yente) | `main` | **MIT** (1.092 B · `880bac983029`) | 195 | **Consulta** | API de *matching* sobre el modelo FollowTheMoney. |
| 4 | [`openownership/data-standard`](https://github.com/openownership/data-standard) | `main` | 🔴 **NOASSERTION** | 87 | **Esquema** | **BODS**, el estándar de datos de titularidad real. `NOASSERTION` ⇒ **leer bytes antes de adoptar** (ver `3042-R5`). |
| 5 | [`StephenAbbott/opencheck`](https://github.com/StephenAbbott/opencheck) | `main` | **MIT** (1.262 B · `8aa4a7d8acec`) | 28 | **Cliente** | Comprobación de titularidad real. Empujado **2026-12-17**. |
| 6 | [`Nolpak14/getregdata`](https://github.com/Nolpak14/getregdata) | **`master`** | **MIT** (1.064 B · `2b6ef62fee90`) | 8 | **Registro** | Datos de registro mercantil para KYC/AML/UBO. Ya citado por esta KB; **reverificado hoy**. |

### 🔴🔴🔴 LA ADVERTENCIA QUE DECIDE EL ENTREGABLE: **el código es MIT y el DATO no es comercial** (`3042-R3`)

Leído **hoy, del README del propio repo** (`opensanctions/opensanctions`, `main`):

> *«The code within this repository is licensed under the MIT License. Data files produced by
> OpenSanctions are licensed under CC BY-NC 4.0»*

📌 **Y lo que este pase añade sobre el pase 13 (que lo descubrió como `T33`): no es una anécdota de un
proveedor, es una PROPIEDAD ESTRUCTURAL DE LA CELDA.** El deber de lectura tiene **un segundo tier
debajo — el corpus — que las celdas de DESEO no tienen**, porque **no se puede *leer* una lista que
no se *tiene*.** `jhpyle/docassemble`, cabeza de la celda de deseo+escritura, **no depende de corpus
alguno**: sus plantillas las escribe el usuario.

🟢 **La salida, medida y no teórica:** las listas que obligan —**OFAC SDN · consolidada UE · ONU ·
HMT/OFSI · SECO**— **las publican los gobiernos como dato público**. `moov-io/watchman`
(**Apache-2.0**) y `AbgarSim/sieve-aml` (**MIT**) **las consumen directamente**. ⇒ **Existe una pila
permisiva íntegramente redistribuible.** OpenSanctions se compra **sólo** por su cobertura de PEP, y
esa es una **decisión de compra que se toma ANTES de escribir el pipeline**, no después.

### 🏛️ El sustrato de la celda de control (DESEO + ESCRITURA), para poder comparar

| Repo | Rama | Licencia (bytes) | ★ | Nota |
|---|---|---|---|---|
| [`jhpyle/docassemble`](https://github.com/jhpyle/docassemble) | **`master`** | **MIT** (`LICENSE.txt` 1.085 B · `3bbc8701dbf9`) | **1.027** | 🥇 **La plataforma de ensamblado documental jurídico.** Empujado 2026-12-16. |
| [`SuffolkLITLab/docassemble-AssemblyLine`](https://github.com/SuffolkLITLab/docassemble-AssemblyLine) | `main` | **MIT** (1.110 B · `76733a421de5`) | 75 | Marco de formularios judiciales sobre `docassemble` (Suffolk LIT Lab). |
| [`SuffolkLITLab/docassemble-ALWeaver`](https://github.com/SuffolkLITLab/docassemble-ALWeaver) | `main` | MIT | 30 | Convierte un formulario en entrevista guiada. |

📌 **Estas tres filas son la razón por la que `42-P2` acertó el número y falló el mecanismo:** si
escribir fuera caro, esta columna estaría vacía, y suma **1.349 ★**.

### 🪦 Mortalidad del plano, remedida a 22 días (`3042-R9`)

| Repo | ★ | Estado | Cambio desde el pase 13 |
|---|---|---|---|
| [`ballerine-io/ballerine`](https://github.com/ballerine-io/ballerine) | 2.456 | 🪦 **archivado**, licencia **compuesta** (`NOASSERTION`), rama `dev` | **+1 ★**, estado IDÉNTICO |
| [`openownership/register`](https://github.com/openownership/register) | 21 | 🪦 **archivado** (2024-10-30) | **+1 ★**, `pushed_at` **IDÉNTICO** |

**0 cambios de estado en 22 días.** ⇒ **El plano del deber de lectura tiene ESTADO CONGELADO: la
ventana de recenso es de MESES, no de días.**
