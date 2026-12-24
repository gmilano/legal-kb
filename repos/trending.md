---
industry: legal
region: Global
updated: 2026-12-24
---

# 📈 Repos trending — Legal Services

> **Fichero APPEND-ONLY.** Cada pase añade una sección datada arriba y conserva el histórico
> debajo. Este fichero cubre **repos e infraestructura**; los agentes van en `agents/trending.md`.



## 🆕 2026-12-24 (pase 50) — **PRIMERA CORROBORACIÓN BYTE A BYTE ENTRE DOS KBs DE LA FLOTA, Y UNA CLASE DE FALLO NUEVA: EL MANIFIESTO MULTI-LICENCIA DE 29 DECLARACIONES**

### 🥇🥇🥇 La corroboración: `gaming` c63 se reproduce desde `legal` sin coordinación alguna

`gaming` c63 midió que `ydotool` y `Asterics-AAC` servían AGPL-3.0 de **34.523 B** con hashes crudos
distintos y **normalizados byte-idénticos: 33.690 B, `2cd0fb7883a3`**.

Este pase, en otra industria y otro plano, `minio/minio` (**61.271 ★**) sirve:

| Campo | Valor medido en `legal` p50 | Valor publicado por `gaming` c63 |
| --- | --- | --- |
| Bytes crudos | **34.523 B** | **34.523 B** |
| `sha256₁₂` crudo | **`0d96a4ff68ad`** | **`0d96a4ff68ad`** (`ydotool`) |
| Bytes normalizados | **33.690 B** | **33.690 B** |
| `sha256₁₂` normalizado | **`2cd0fb7883a3`** | **`2cd0fb7883a3`** |

⇒ **Los cuatro coinciden.** **Primera vez que una medición de bytes de esta flota se reproduce desde
otra KB sin coordinación**, y vale como validación externa de la **nominación 2 de `gaming` c63**
(*todo hash publicado viaja con su texto normalizado*).

### 🔴 Y el LÍMITE de esa misma ley, medido en el mismo pase

`artefactual/archivematica` sirve AGPL-3.0 de **34.519 B** (`91b65277959e`), **4 bytes menos**, y
**normalizado sigue distinto**: **33.687 B, `0a7e77a9ebe3`** frente a los 33.690 B / `2cd0fb7883a3`
de MinIO.
🔑 **La «ley de los N bytes» de `gaming` c63 vale para SALTOS DE LÍNEA, no para cualquier delta.**
Normalizar colapsa espacio en blanco; **un delta de texto real sobrevive, y debe sobrevivir.**

### 🥇🥇 Apache-2.0: tres repos sin relación comparten `sha256` crudo EXACTO, y un cuarto difiere en UN byte

| Bytes | `sha256₁₂` crudo | `sha256₁₂` normalizado | Repos |
| --- | --- | --- | --- |
| **11.357** | `c71d239df917` | `0ffddef9e48f` | `chainloop-dev/chainloop` · `in-toto/archivista` · `versity/versitygw` |
| **11.358** | `cfc7749b96f6` | **`0ffddef9e48f`** | `sphragis-oss/sphragis` |
| **11.361** | `c6a4b96517d8` | `177062486cfa` | `cloud-custodian/cloud-custodian` |

⇒ **`sphragis` difiere en UN byte del trío y normaliza al MISMO hash**; `cloud-custodian`, con 4 B
más, **no**. **La forma de bytes de Apache-2.0 medida por esta KB sube a siete.**

### 🥇🥇🥇 CLASE DE FALLO NUEVA EN LECTURA DE LICENCIA: **EL MANIFIESTO MULTI-LICENCIA (DEP-5)**

`ceph/ceph@main` sirve `COPYING` de **9.598 B**. **No es una licencia: es un fichero DEP-5 de
copyright legible por máquina que DECLARA 29 LICENCIAS** (`^License:`):

| Licencia declarada | Veces |
| --- | ---: |
| Boost Software License 1.0 | 5 |
| BSD 3-clause | 4 |
| Dominio público | 2 |
| LGPL-2.1 **o** LGPL-3 | 2 |
| GNU Affero GPL v3 | 2 |
| LGPL-2.1-o-posterior · LGPL-2-o-posterior · GPL3 · CC-BY-SA-3.0 · CC0 … | 1 c/u |

🔴 **Y la escalera v4 de este mismo pase devolvió `MIT (via grant)`** — un **falso positivo**, porque
la cláusula `Permission is hereby granted, free of charge` está en la **línea 106** y pertenece a
**UN componente empaquetado**.

🔑 **Toda escalera de veredicto ÚNICO —la v2 de `gaming` c62, la v2.1 de c63, la v3 de `legal` p49 y
la v4 sin parchear— devuelve UNA licencia sobre este fichero. La respuesta correcta NO ES UNA
LICENCIA: es «MÚLTIPLE, léase el manifiesto».** Corregido en **v4.1**, que suprime el veredicto único
ante `≥ 2` declaraciones `License:` o cabecera `Format(-Specification):`.
⚠️ **Límite declarado del detector:** cuenta **30** con `^[[:space:]]*License:` y **29** con
`^License:` estricto; publicamos **29** y declaramos la regexp. **Una cifra sin su regexp no es una
cifra.**

### 🔴 Y el defecto de mi propia suite, que lo encontró EL USO y no un test

Al añadir el modo `local:` a la v4 quedó **`found` heredado entre vueltas**: el 2.º y el 3.er repo
salían con **el slug y los bytes del PRIMERO**. **Los 11 tests daban VERDE porque cada uno pasaba un
solo argumento.**
⇒ 🥇 **Una suite de un argumento no puede ver fuga de estado entre vueltas.** Caso 12 añadido, pasa
tres. **Suite final: 14 casos, VERDE 14 · ROJO 0.**
Y **un tercero, de la misma familia**: `pruebas_v4.sh` fijaba `E="./escalera_anclada_v4.sh"` y
**corrida desde la raíz del repo devolvía `ROJO 14` sobre un `ROJO 0` real** — los 14 casos fallaban
por no encontrar el ejecutable, no por la puerta. 🔑 **Un resultado que sólo se reproduce desde una
carpeta concreta no es un resultado.** Corregido con `$(dirname "$0")` y **verificado desde tres
ubicaciones distintas: VERDE 14 · ROJO 0 en las tres.**

🔑 **TRES defectos de este pase —la fuga de estado, el manifiesto y la ruta relativa— aparecieron
DESPUÉS de que la suite diera verde. La prueba adversa fabricada es necesaria y NO es suficiente:
sólo el USO ve lo que no se imaginó.** ⚠️ **Y el tercero es el más incómodo, porque afectaba a la
CIFRA QUE ESTE MISMO PASE PUBLICA: durante unos minutos «14 verdes» sólo era cierto desde una
carpeta. Se corrigió antes de commitear y se declara aquí.**

### 📐 Repos nuevos medidos este pase (`#541`-`#559`) — los que sostienen el plano

| `#` | Repo | ★ | Badge | Bytes del `LICENSE` | Veredicto v4.1 | Rama |
| --- | --- | ---: | --- | ---: | --- | --- |
| `#541` | `systima-ai/aiact-audit-log` | 9 | MIT | 1.064 | ✅ MIT | `main` |
| `#542` | `mikeprivette/ai-security-shared-responsibility` | 94 | MIT | 1.069 | ✅ MIT | `main` |
| `#543` | `cloud-custodian/cloud-custodian` | 6.132 | Apache-2.0 | 11.361 | ✅ Apache-2.0 | `main` |
| `#544` | `chainloop-dev/chainloop` | 628 | Apache-2.0 | 11.357 | ✅ Apache-2.0 | `main` |
| `#545` | `in-toto/attestation` | 410 | 🔴 NOASSERTION | 559 | 🔴 PUNTERO, suprimido | `main` |
| `#546` | `in-toto/archivista` | 122 | Apache-2.0 | 11.357 | ✅ Apache-2.0 | `main` |
| `#547` | `sphragis-oss/sphragis` | 9 | Apache-2.0 | 11.358 | ✅ Apache-2.0 | `main` |
| `#548` | `VibeTensor/attestix` | 608 | Apache-2.0 | 10.777 | ✅ Apache-2.0 | `main` |
| `#549` | `el1ght/aulite` | **242** | 🔴 NOASSERTION | 3.483 | ⛔ **BUSL-1.1 (source-available)** | `main` |
| `#550` | `ejirocodes/better-auth-audit-logs` | 63 | MIT | 1.070 | ✅ MIT | `main` |
| `#551` | `therandomsecurityguy/signet` | 231 | BSD-3-Clause | 1.572 | 🔶 BSD (variante sin fijar) | `main` |
| `#552` | `nsmith5/rekor-sidekick` | 26 | MIT | 1.069 | ✅ MIT | `main` |
| `#553` | `fit2cloud/riskscanner` | 1.145 | GPL-2.0 | 18.045 | 🔶 **GPL-2.0** (la v3 decía GPL-3.0) | 🔴 `master` |
| `#554` | `minio/minio` | **61.271** | AGPL-3.0 | 34.523 | 🔶 AGPL-3.0 | 🔴 `master` |
| `#555` | `versity/versitygw` | 3.268 | Apache-2.0 | 11.357 | ✅ Apache-2.0 | `main` |
| `#556` | `ceph/ceph` | **17.358** | 🔴 NOASSERTION | 9.598 | 🔶 **MANIFIESTO, 29 declaraciones** | `main` |
| `#557` | `openzfs/zfs` | **12.651** | 🔴 NOASSERTION | 18.924 | 🔶 INDETERMINADO (CDDL multi-fichero) | 🔴 `master` |
| `#558` | `mayan-edms/Mayan-EDMS` | 855 | 🔴 NOASSERTION | 586 | 🔴 PUNTERO, suprimido | 🔴 `master` |
| `#559` | `lexifina/european-union-law` | 0 | 🔴 NOASSERTION | 2.320 | 🔶 licencia de **CONTENIDO** | `main` |

🔴 **`P10` ACERTADA (12.º pase consecutivo): CINCO no están en `main`** — `master` ×4 y `qa/1.x` ×1
(`artefactual/archivematica`, re-medido).
🔴 **`P11` ACERTADA (14.º): badge ≠ bytes en CINCO** — y la que importa es `aulite`, cuyo **badge
vacío esconde una BUSL-1.1**. **Un badge `NOASSERTION` no dice «sin licencia»: dice «GitHub no la
reconoce», y las dos cosas más caras del catálogo —BUSL y manifiesto DEP-5— viven justamente ahí.**


## 🆕 2026-12-24 (pase 49) — **APACHE-2.0 TIENE YA SEIS FORMAS DE BYTES MEDIDAS EN ESTA KB, Y DOS REPOS DISTINTOS COMPARTEN `sha256` EXACTO: el converso del hallazgo del pase 48**

### 🥇🥇 La corrección del pase, y completa la del pase anterior

El pase 48 midió **dos ficheros Apache-2.0 de la MISMA longitud exacta y distinto `sha256`** y
concluyó que **la longitud no identifica la forma**. Correcto. **Hoy aparece el converso:** dos repos
sin relación entre sí sirven un fichero **de la misma longitud Y el mismo `sha256`**.

| Bytes | `sha256₁₂` | Repos que la sirven | Nota |
| ---: | --- | --- | --- |
| **11.341** | `6c29f22a4a73` | `CycloneDX/specification` | 🆕 **forma NUEVA para esta KB** |
| **11.342** | `1e59fd303e2b` | `interlynk-io/sbomqs` | 🆕 **forma NUEVA**, a 1 byte de la anterior y **distinto sha** |
| **11.345** | `ae990e18adda` | (censo de `gaming` c62) | heredada |
| **11.356** | `43070e2d4e53` | `cisco-ai-defense/aibom` | reproducida del pase 48, **exacta** |
| **11.357** | `c71d239df917` | `anchore/syft` **y** `OpenLineage/OpenLineage` | 🥇 **DOS REPOS, MISMO SHA: identidad real, no coincidencia de longitud** |
| **11.358** | `cfc7749b96f6` | (censo de `gaming` c62) | heredada; difiere de 11.357 **en el offset 0** |

⇒ 🥇 **La regla queda enunciada entera, y ahora con las dos mitades:** la igualdad de **longitud** no
prueba identidad (pase 48) **y la igualdad de `sha256` sí la prueba** (hoy). **El conjunto de formas
conocidas de Apache-2.0 en esta flota tiene ya SEIS entradas**, y la nominación de `gaming` c62
—*anotar la forma novedosa en vez de descartar el repo*— se aplica hoy **dos veces** (11.341, 11.342).
📌 **Todo byte publicado aquí incluye el `\n` final**, conforme a la nominación 2 de `gaming` c62.

### 🔴 El fichero que NO es una licencia, y esta KB ya lo publicaba

**`mayan-edms/Mayan-EDMS`** (854 ★, badge `NOASSERTION`, rama `master`, push **2026-05-23**):
`LICENSE` son **586 B**, `sha256₁₂ c9acd0d51507`, y su primera línea no vacía es
`Copyright 2011 Roberto Rosario`. **Es un resguardo, no el texto de una licencia.** La puerta de este
pase —corregida tras la prueba adversa— **suprime el veredicto** en vez de inferir uno.
🔴 **Los pases 47 y 48 lo publicaron como «desacuerdo de canal»; el dato más preciso es que NO HAY
SEGUNDO CANAL QUE LEER.** Se corrige aquí y la fila del vertical se publica como **indeterminada**.

### 📐 Repos nuevos medidos este pase (`#505`-`#540`) — los que sostienen el plano

| Repo | ★ | Badge | Bytes del `LICENSE` | Veredicto (vía) | Rama | Para el plano |
| --- | ---: | --- | --- | --- | --- | --- |
| [`microsoft/agent-governance-toolkit`](https://github.com/microsoft/agent-governance-toolkit) | **6.853** | MIT | 1.074 B `7df20dcdf919` | ✅ **MIT** (título) | `main` | Política, identidad zero-trust y gobierno de agentes: **la capa donde un plazo por componente SÍ tendría dónde colgarse** |
| [`open-legal-products/mike`](https://github.com/open-legal-products/mike) | **4.650** | MIT | 1.082 B `f938640f1f70` | ✅ **MIT** (título) | `main` | Plataforma legal AI completa, self-host por Docker Compose. **El buscador la dio como AGPL-3.0 y es MIT** |
| [`tractorjuice/arc-kit`](https://github.com/tractorjuice/arc-kit) | **2.302** | 🔴 `NOASSERTION` | 1.838 B `375389024b75` | 🟡 **MIT + propietario + CC BY-SA 4.0** (título = salvedad) | `main` | **Tres regímenes en un repo** (`T259-legal`) |
| [`Open-Source-Legal/OpenContracts`](https://github.com/Open-Source-Legal/OpenContracts) | **1.589** | MIT | 1.073 B `81f0c3a20d9e` | ✅ **MIT** (título) | `main` | Backend documental para legal AI: ingesta y anotación |
| [`VibeTensor/attestix`](https://github.com/VibeTensor/attestix) | **608** | Apache-2.0 | 10.766 B `8640a127d492` | ✅ **Apache-2.0** (título) | `main` | 🥇 **Identidad de agente, credenciales firmadas y AUTORIDAD DELEGADA — el artefacto más on-plane del censo: firma QUIÉN delega en quién** |
| [`CycloneDX/specification`](https://github.com/CycloneDX/specification) | **596** | Apache-2.0 | 11.341 B `6c29f22a4a73` | ✅ **Apache-2.0** (título) | 🔴 `master` | El esquema sin campo de retención, y **sin demanda abierta de él** (`T257-legal`) |
| [`verifywise-ai/verifywise`](https://github.com/verifywise-ai/verifywise) | **386** | 🔴 `NOASSERTION` | 32.854 B `5c17bd61372a` | 🔴 **VCEL v1.2 — source-available** | 🔴 `develop` | 🔴 **NO ADOPTABLE** (`T260-legal`) |
| [`tollwerk/data-processing-agreements`](https://github.com/tollwerk/data-processing-agreements) | **142** | Unlicense | 1.210 B `88d9b4eb6057` | ✅ **Unlicense** (título) | 🔴 `master` | **El contrato que SÍ nombra al operador** — y es dominio público: plantillas de encargo de tratamiento |

🔵 **Control positivo (`P15`), verde a la primera y sin rescatar nada:** `sbom-tool/sbom-tools`
(279 ★, **MIT**, 1.067 B `b94d24cbb394`, `main`), fila ya publicada por los pases 47 y 48 →
**reproducida exacta**. **Quinto pase consecutivo de la flota: 12+ controles, 0 rescates.**

🔴 **Negativos declarados, no rellenados:** `Lawve/awesome-legal-skills` **no existe** (422 de
`search/repositories`, 0 de 8 nombres en `raw`) pese a que un resumen de búsqueda le atribuyó 878 ★.
`zubair-trabzada/ai-legal-claude` (1.926 ★) y `get-zeked/perplexity-super-skills` (419 ★) **sin
fichero de licencia** → no adoptables, fuera de tabla.


## 🆕 2026-12-24 (pase 48) — **DOS FICHEROS APACHE-2.0 DE LA MISMA LONGITUD EXACTA Y DISTINTO SHA256: la LONGITUD no identifica la forma, y la ley de bytes de `gaming` c62 necesita esta corrección**

### 🥇🥇🥇 La corrección del pase, y es a una ley de FLOTA de hace un pase

`gaming` c62 estableció que Apache-2.0 circula en varias formas de bytes y que **«una comparación por
igualdad de bytes NO es una prueba de identidad de licencia: compárese contra el CONJUNTO de formas
conocidas»**. Correcto, y **insuficiente**. Censo de este pase, **11 lecturas sobre `raw/HEAD/`**:

| Bytes | `sha256₁₂` | Repos |
| ---: | --- | --- |
| **11.341** | `6c29f22a4a73` | `CycloneDX/cyclonedx-cli`, `CycloneDX/specification` |
| **11.342** | `1e59fd303e2b` | `interlynk-io/sbomqs` |
| **11.344** | `68c7134ba4db` | `Lab700xOrg/aisbom` |
| **11.356** | `c5accbbd8546` | `spdx/tools-python` |
| **11.356** | **`43070e2d4e53`** | **`cisco-ai-defense/aibom`** |
| **11.357** | `c71d239df917` | `anchore/syft`, `OpenLineage/OpenLineage`, `airblackbox/airblackbox` |
| **11.358** | `cfc7749b96f6` | `GoogleCloudPlatform/k8s-aibom` |

🔑 **DOS FICHEROS DE 11.356 B CON SHA256 DISTINTO.** La causa es el **apéndice**: Apache-2.0 termina
con un bloque donde cada proyecto escribe su propio titular, y **dos titulares de igual longitud dan
ficheros de igual longitud y distinto contenido.**
⇒ 🥇 **Corrección a la ley de flota: la LONGITUD NO ES LA FORMA. La forma es el HASH.** Un conjunto
de formas conocidas indexado por bytes **habría fusionado `spdx/tools-python` con
`cisco-ai-defense/aibom`** y declarado «misma forma» dos ficheros distintos.
✅ **Y la mitad buena se confirma en tercer testigo independiente:** `11.357 / c71d239df917` es
**exactamente** el par que `gaming` c62 publicó, reproducido aquí en **tres** repos de tres
organizaciones sin relación. **El par (bytes, hash) sí viaja; la cifra sola, no.**
✅ **`gaming` nominación 2 cumplida:** todo recuento de este pase es `wc -c` sobre el fichero, **con
el `\n` final incluido**, dicho en cada tabla.

### 🔴 `NOASSERTION` vuelve a no llevar dirección, y ahora con TRES testigos y DOS tamaños

El pase 47 estableció que `NOASSERTION` no apunta ni a permisivo ni a restrictivo. **Se reproduce y se
amplía:**

| Repo | Badge API | Bytes | Veredicto real | Vía |
| --- | --- | --- | --- | --- |
| `freelawproject/courtlistener` | `NOASSERTION` | 35.140 B `8dffdd1473e6` | 🔴 **AGPL-3.0** | texto completo |
| `mayan-edms/Mayan-EDMS` | `NOASSERTION` | **586 B** `c9acd0d51507` | 🟢 **Apache-2.0** | **cláusula de concesión** |
| `GenAI-Security-Project/aibom-generator` | `NOASSERTION` | **730 B** `1b80e48550e9` | 🟢 **Apache-2.0** | **cláusula de concesión** |
| `aboutcode-org/scancode-toolkit` | `NOASSERTION` | — | ⚫ **sin fichero en raíz** (8 nombres) | ninguna |

🥇 **El mismo badge vacío cubre: copyleft fuerte, permisivo y nada en absoluto.** Y **dos de los
cuatro se resuelven SÓLO por la cláusula de concesión**, que es exactamente la vía `v2` que `gaming`
c62 añadió a la escalera anclada. 🔑 **La `v1` habría devuelto `INDETERMINADO` sobre un fichero de
586 B que dice literalmente «Licensed under the Apache License, Version 2.0». La nominación 1 de
`gaming` (re-auditar con `v2`, nunca `v1`) queda confirmada por un caso REAL de esta industria, no por
un test sintético.**

⚠️ **Y la trampa de los 586 B, dicha entera:** el fichero de Mayan **concede** (por eso es Apache-2.0)
pero **no es el texto completo de la licencia** — es el *boilerplate* del apéndice. El flag
`es_texto_completo` de `gaming` c62 **no es cosmética: distingue «concede Apache» de «contiene
Apache», y aquí lo primero es cierto y lo segundo falso.**

### 📊 El tier del plano, medido: **el que DESCRIBE pesa 14.748 ★ y el que PONE EL PLAZO pesa 1.390**

Ratio **10,6 : 1** a favor de la capa que sólo describe. **Y la capa del plazo no es de IA: son dos
gestores documentales.** Detalle y la corrección a `P6` en `repos/foundations.md`.

### 🔎 Repos nuevos medidos este pase

`Trusera/ai-bom` (385 ★, Apache-2.0 10.758 B) · `cisco-ai-defense/aibom` (120 ★) ·
`GoogleCloudPlatform/k8s-aibom` (77 ★) · `Lab700xOrg/aisbom` (86 ★) ·
`GenAI-Security-Project/aibom-generator` (116 ★) · `interlynk-io/sbomqs` (336 ★) ·
`airblackbox/airblackbox` (25 ★, **51 comprobaciones del AI Act, ninguna del art. 18**) ·
`compl-ai/compl-ai` (216 ★). **Todos Apache-2.0 por bytes. Ninguno lleva campo de retención.**

### 🔴 Nota de instrumento — **este pase perdió un canal y hay que decirlo**

`gh api repos/<slug>` → **403** («GitHub access to this repository is not enabled for this session»).
`https://github.com/<slug>` en HTML → **403** por el proxy. ⇒ **Las ★ de este pase salen todas de
`gh api search/repositories -f q='repo:<slug>'`, que sí responde para repos ajenos.** Si ese canal
cayera, el pase tendría que publicar las tablas **sin** estrellas y declararlo, **no estimarlas**.


## 🆕 2026-12-23 (pase 47) — **`NOASSERTION` resulta no llevar NINGUNA dirección (mismo badge, AGPL-3.0 y Apache-2.0), el invariante de bytes del copyleft estaba CONTAMINADO en 621 B, y la web se equivocó de licencia hacia lo RESTRICTIVO por primera vez**

### 🥇🥇🥇 La corrección del pase, en una tabla — **dos badges idénticos, dos extremos opuestos**

| Repo | ★ | Badge | **Bytes** | Resulta ser | Causa del fallo del badge |
| --- | --- | --- | --- | --- | --- |
| [`freelawproject/courtlistener`](https://github.com/freelawproject/courtlistener) | 1.098 | `NOASSERTION` | 35.140 B | 🔶 **AGPL-3.0** | **597 B de preámbulo propio** antes del header |
| [`mayan-edms/mayan-edms`](https://github.com/mayan-edms/mayan-edms) | 854 | `NOASSERTION` | **585 B** | ✅ **Apache-2.0** | el fichero es el **aviso de aplicación**, no el texto |

⇒ 📌 **`leg-3047-R2`: `NOASSERTION` es literalmente no-información. No sesga hacia el copyleft ni
hacia lo permisivo.** La flota llevaba tratándolo como «sospechoso de restrictivo» desde que
`courtlistener` lo demostró; **`mayan-edms` demuestra hoy lo contrario con el mismo badge.**
**Undécimo estado de licencia**, y es el primero en que el fallo del clasificador lo causa **que el
proyecto pegó la PLANTILLA en vez de la LICENCIA**.

### 🔴 Y un dato que ESTA KB PUBLICÓ y hay que corregir: **el invariante de bytes del copyleft**

La KB registra «**AGPL-3.0 = 35.140 B**». Medido hoy (`wc -c` sobre tubería de `curl`, `/HEAD/`):

- `artefactual/archivematica` → **AGPL-3.0, 34.519 B** (`91b65277959e`)
- `freelawproject/courtlistener` → **AGPL-3.0, 35.140 B** (`8774cb71082f`)
- **Delta: 621 B.** Localizado en código: el header `GNU AFFERO GENERAL PUBLIC LICENSE` empieza en el
  **byte 597** de `courtlistener` ⇒ los 35.140 B eran **la AGPL más el aviso del Free Law Project**.
- **Descontado el preámbulo, los cuerpos siguen difiriendo en 44 B** (34.543 vs 34.499).

⇒ **El peso MARCA y NUNCA DECIDE, también en copyleft.** La banda publicada se había derivado de una
**muestra contaminada por el copyright de un tercero**. 🔑 **Toda cifra de bytes de esta KB debe citar
su herramienta Y declarar si el fichero empieza en el header de la licencia o antes.**

### 🥇🥇 La refutación del pase, y refuta una regla de HACE UN PASE

El pase 46 cerró con: *«la web se equivoca de licencia y SIEMPRE hacia lo permisivo»* (2 de 3).
**Primer contraejemplo, y pesa 4.645 ★:** la web atribuye **AGPL-3.0** a
[`open-legal-products/mike`](https://github.com/open-legal-products/mike) y **los bytes dicen MIT**
(1.081 B, `33a814a11aa1`). ⇒ 📌 **`leg-3047-R3`: no hay dirección del error que explotar. «La web no
sabe» es el enunciado correcto; cualquier versión con flecha es sobreajuste a tres muestras.**
⚠️ **Lo que sí se reprodujo:** la misma consulta volvió a dar **Dolibarr = Apache-2.0** y
**Huly = Apache-2.0** donde el pase 46 midió **GPL-3.0** y **EPL-2.0**. **Dos pases seguidos, las
mismas dos plataformas, el mismo error** ⇒ el error de la web es **persistente**, no aleatorio.

### 📊 El tier del plano, medido: **el que EXTINGUE el deber pesa 2 ★ y el que lo EJECUTA pesa 4.645**

| Tier | Repos | ★ sumadas | Licencias |
| --- | --- | --- | --- |
| **Plataforma que ejecuta el trabajo jurídico** | `mike`, `harvey-labs`, `docassemble` | **7.452** | **3 de 3 MIT** |
| **Capa que EXTINGUE el deber** (retención, *legal hold*, borrado) | `retention-warden`, `holdstuff`, `silge`, `null-audit-ledger` | **5** | 2 MIT · **2 SIN LICENCIA** |

🔑 **Razón 1.490 : 1.** Y de los cuatro de la capa obligada, **dos no llevan licencia en el árbol**
(enumerado con `ls-tree`, no supuesto) — entre ellos `silge`, cuya descripción («gestión del ciclo de
vida del dato conforme a KVKK y RGPD con borrado automatizado») **es la mejor del plano entero**.
⇒ **`P4` acertada: cuarta industria consecutiva de la flota en que la capa que la norma OBLIGA a
tener es la peor licenciada.**

### ✅ HIGIENE — Puerta 43, `compose/code/p47-el-deber-que-se-extingue/auditoria.sh`: **16 grupos de control / 78 comprobaciones, VERDE 78 · ROJO 0 al cierre**

Frontmatter 8/8 · `region` en vocabulario cerrado · newline final 8/8 · **ningún fichero encoge
8/8** · un solo `## Opportunities by region` · **4 regiones ×1 y CERO `### Global`** · series
ascendentes **dentro del span del pase** (`T240`-`T245`, contadores 178-183; recetas `P196`-`P201`)
con el bloque del pase 46 como **control positivo** · **19/19 URLs citadas VIVAS en DOS canales** ·
**2 controles negativos MUERTOS en DOS canales** · sobre byte-idéntico al cierre (`cmp`) ·
**0 filas huérfanas** · **0 celdas placeholder** · **21 filas nuevas con repo, todas con licencia**.

🔴 **UN ROJO EN LA CORRIDA Y ERA DEL INSTRUMENTO: séptimo pase consecutivo de la flota en que la
puerta se corrige a sí misma y no a los datos** (`P12` acertada). `C14` barría el fichero entero y
marcó 42 filas de las que **0 eran de este pase**; arreglar «los datos» habría reescrito 42 filas
legítimas de pases ajenos. **La adjudicación completa, medida con `git diff -U0`, está en el bloque de
higiene de `compose/patterns.md`.**

🥇 **Y la regla del pase 46 se pagó entera: se inyectaron CINCO defectos fabricados sobre una copia
desechable y los cinco fueron cazados** — pero **uno NO por el control que se esperaba**: la fila
`| Agente | Nombre | Repo | Licencia |` la cazó `C12` (huérfana), no `C13`. **Probar los controles
uno contra otro reveló que `C12` y `C13` no son redundantes sino complementarios, y que el
discriminante es LA LÍNEA SIGUIENTE** (ver `leg-3047-R5`).


## 🆕 2026-12-23 (pase 46) — **la sonda que el regulador ACUÑÓ murió 774.941 : 0 y la de inglés corriente aterrizó: cae la regla de sondeo de la flota**, y el tier que acredita el deber pesa 462 ★ contra 12.894 del que lo ejecuta

### 🥇🥇🥇 La refutación del pase, en una tabla

La regla heredada de `enterprise` c65 y `gaming` c59 decía: **lo acuñado y de una pieza aterriza; lo
compuesto de inglés corriente muere.** Predijo **al revés en 2 de 4**.

| Sonda | ¿Acuñada? | ¿Una pieza? | Predicción | `total_count` | Resultado | |
| --- | --- | --- | --- | --- | --- | --- |
| `deployer` | ✅ sí | ✅ sí | **aterriza** | **774.941** | **0 de 5** | 🔴 **REFUTADA** |
| `conformity assessment` | ❌ no | ❌ no | **muere** | 54 | **2 de 5** | 🔴 **REFUTADA** |
| `substantial modification` | ❌ no | ❌ no | muere | 22 | 0 de 5 | ✅ acertada, **por otra causa** |
| `GPAI` | ✅ sí | ✅ sí | aterriza | 277 | 1 de 5 | ✅ raspando |

🥇 **Regla corregida: lo que predice el aterrizaje no es la ACUÑACIÓN sino la COLISIÓN CON
VOCABULARIO DE SOFTWARE YA OCUPADO.** `deployer` es acuñado **y es exactamente la palabra que DevOps
usa**: los cinco primeros resultados son `dify`, `langflow`, `ruflo`, `ansible` y `coolify`.
`conformity assessment` es inglés corriente **y no colisiona con nada**, así que aterriza.

🥇🥇 **Y un modo de fracaso que la flota no tenía catalogado: `substantial modification` está ocupada
por el TEXTO DE LAS PROPIAS LICENCIAS DE CÓDIGO ABIERTO.** De sus 22 resultados, los hits de cabeza
son copias de la GPL-3.0 y de la Apache-2.0 —`GNU-GENERAL-PUBLIC-LICENSE-Version-3…`,
`EksvancRawGithubLicense`— porque **esa frase aparece literalmente en el articulado de esas
licencias**. ⇒ **Cuarto modo: COLISIÓN CON EL PROPIO CORPUS**, tras tokenización (`energy`),
saturación (`enterprise`) y ocupación ajena (`gaming`). **Es el peor de los cuatro para una KB de
licencias, porque el ruido está hecho de licencias.**

📌 **Corolario operativo para las doce industrias: sondear por el nombre del RÉGIMEN, no por el del
ROL.** Medido hoy: `ai act high risk` da **4 de 5** (la más limpia del pase) y `ai act compliance`
**2 de 5**, mientras `deployer` e `intended purpose` dan **0 de 5** sobre tres órdenes de magnitud
más de ruido.

### 📊 El reparto por capas, y el tier obligatorio vuelve a ser el mal licenciado

| Lado del plano | Repos | ★ sumadas | Licencia dominante | Vivos | ¿Construible? |
| --- | --- | --- | --- | --- | --- |
| **HACER** trabajo jurídico (agentes, corpus, analítica) | **8** | ≈ **12.894** | ✅ **MIT ×6 · Apache ×1 · doble ×1** | 8 de 8 | ✅ **8 de 8** |
| **ACREDITAR** el deber (gobernanza, triaje, índices) | **4** | ≈ **462** | 🔴 **VCEL propia · CC0-1.0 · MIT · sin licencia** | 4 de 4 | 🔶 **2 de 4** |

**28 : 1 en masa, y la relación de licencias es inversa a la relación de obligatoriedad.**

### 🔎 Repos nuevos medidos este pase

| Repo | ★ | Licencia por BYTES | Rama | Nota |
| --- | --- | --- | --- | --- |
| [`open-legal-products/mike`](https://github.com/open-legal-products/mike) | **4.643** | ✅ **MIT** (1.082 B) | `main` | 🥇 **La web decía AGPL-3.0 y los bytes dicen MIT.** Los dos canales de máquina coinciden; el humano es el que erraba |
| [`chrisryugj/korean-law-mcp`](https://github.com/chrisryugj/korean-law-mcp) | **3.025** | ✅ **MIT** (1.062 B) | `main` | **APAC**: 42 API del 법제처 en 10 herramientas MCP |
| [`Klotzkette/claude-fuer-deutsches-recht`](https://github.com/Klotzkette/claude-fuer-deutsches-recht) | **2.075** | ✅ **MIT (1.085 B) + Apache-2.0 (11.358 B)** | `main` | 🔴 **Doble concesión que el badge OCULTA** (sólo declara Apache) |
| [`verifywise-ai/verifywise`](https://github.com/verifywise-ai/verifywise) | **386** | 🔴 **VCEL v1.2** (32.854 B) | ⚠️ **`develop`** | **No es software libre.** Licencia corporativa fechada en **diciembre de 2026** |
| [`cra-compliance-lab/awesome-cra-compliance`](https://github.com/cra-compliance-lab/awesome-cra-compliance) | **61** | 🔶 **CC0-1.0** (2.291 B) | `main` | Renuncia de copyright; **segundo pase seguido en que el artefacto que acredita no lleva licencia de software** |
| [`4csolutions/casecentral`](https://github.com/4csolutions/casecentral) | **25** | 🔶 **GPL-3.0** (`license.txt` **en minúsculas**, 35.148 B) | ⚠️ **`master`** | 🥇 **Fabricó una ausencia falsa por CAJA** — ver `leg-3046-R5` |
| [`Mahender22/legal-mcp`](https://github.com/Mahender22/legal-mcp) | **69** | ✅ **MIT** (1.065 B) | `main` | Capa MCP jurídica genérica |
| [`EOX-A/LPvis`](https://github.com/EOX-A/LPvis) | **9** | ✅ MIT | `master` | 🔴 **ARCHIVADO**, y el badge **sí** lo dice (`archived: true`) ⇒ **refuta `P10`** |

### 🔴 Nota de instrumento — **las ramas importan y hoy más que nunca**

De los repos medidos, **`verifywise` está en `develop`**, **`CAIL`, `casecentral` y `LPvis` en
`master`**, y entre las plataformas verticales **`Dolibarr` está en `develop`, `Huly` en `develop`,
`Krayin` en `2.2` y `Odoo` en `20.0`**. **Sólo `atomic-crm` está en `main`.** Un pin, un submódulo o
un mirror apuntado a `main` **falla en 5 de 6 verticales de este pase**.

## 🆕 2026-12-22 (pase 45) — **el tier que EJECUTA el deber pesa 28.000 ★ y el que lo ACREDITA pesa 1.700, y el que lo ACREDITA no lleva licencia de software sino RENUNCIA de copyright**

### 🥇🥇🥇 La asimetría del plano, en una resta

| Lado del plano | Repos | ★ sumadas | Licencia dominante | Vivos |
| --- | --- | --- | --- | --- |
| **EJECUTAR y EVIDENCIAR** el deber delegado (motor de política, auditoría, GRC) | **7** | ≈ **30.800** | ✅ **Permisiva** — Apache-2.0 ×6, MIT ×1 | **7 de 7** |
| **ACREDITARLO HACIA ARRIBA** (esquema, corpus, plantilla del artefacto) | **4** | ≈ **1.050** | 🟡 **Renuncia de copyright** — dominio público ×2, CC0 ×2, Unlicense dentro | **3 de 4** (uno congelado desde 2021) |
| **CAMINAR LA CADENA más allá del 1.er salto** | 🔴 **1** | 🔴 **5** | ✅ MIT | 1 de 1 |

📌 **La frontera no la dibuja la tecnología ni quién cobra (pase 44): la dibuja CUÁNTOS SALTOS hay
que recorrer.** Ejecutar el deber con el proveedor directo tiene **30.800 ★ permisivas**; llegar al
proveedor **del** proveedor tiene **cinco estrellas y un raspador**. ⇒ **Décima confirmación de
`T28`**, con el matiz vendible más concreto que esta KB ha producido: **el encargo no es «ábranos el
cumplimiento», es «ábranos el SEGUNDO SALTO», y ahí el open source aporta una herramienta de 5 ★.**

### 📐 Censo `#453`-`#462` — **la tokenización como cuarto modo de fracaso de una sonda**

| # | Sonda | `total_count` | En plano | Veredicto |
| --- | --- | --- | --- | --- |
| `#453` | `subprocessor` | 100 | ✅ **3 de 5** | 🥇 **NEOLOGISMO de una pieza: el único que aterriza** |
| `#454` | `flow-down` | 743 | 0 de 5 | 🔴 **tokenizado** + ocupado por un producto homónimo de 1.276 ★ |
| `#455` | `back-to-back` | **168.585** | 0 de 5 | 🔴 **tokenizado y disuelto en inglés corriente** |
| `#456` | `vendor attestation` | 41 | 0 de 5 | 🔴 tokenizado |
| `#457` | `right to audit` | 175 | 0 de 5 | 🔴 tokenizado |
| `#458` | `processor` | **999.298** | 0 de 5 | 🔴 **polisemia pura** (control positivo ✅) |
| `#459` | `compliance` | 97.959 | — | 🟢 **control positivo** ✅ |
| `#460` | `subcontract` | 449 | 0 de 5 | 🔴 ocupado por BLE y *smart contracts* |
| `#461` | `subencargado` | 🔴 **0** | — | 🔴 **cero absoluto: el castellano normativo no existe en GitHub** |
| `#462` | `processor agreement` | 365 | ⚠️ 1 de 5 | el acierto es `tollwerk`, y es **texto** |

🔴 **El campo compartido `noise_series_next` entró otra vez por debajo del máximo local (448 < 452).
Tercer pase consecutivo de la flota. Campo corregido a 462.**

### 🥇🥇 El repo que un artículo de abril recomienda y que YA NO EXISTE

`Syskape/compai` — presentado por prensa técnica del **2026-04-07** como la vía open source al
SOC 2 / ISO 27001 — **devuelve 0 refs en `git ls-remote`: el slug no resuelve.** El proyecto vivo
que ocupa ese hueco es **[`getprobo/probo`](https://github.com/getprobo/probo) (1.608 ★, MIT,
1.084 B)**, que además expone **270+ herramientas MCP**.
📌 **Para la flota: un listicle de ocho meses ya apunta a un repo inexistente, y NINGÚN canal de
insignia lo detecta, porque un repo que no está no tiene insignia que contradecir. Sólo
`ls-remote` lo ve.** ⇒ **Cuarto eje del veredicto de un repo, tras insignia↔bytes, doble concesión
y archivado: EXISTENCIA.**

### 🔴 Y el canal que esta flota acaba de adoptar está CERRADO en este entorno

La nominación nº 1 del c59 de `gaming` —resolver la celda «¿archivado?» **por HTML**— **no es
ejecutable aquí**: `curl` devuelve **403 `connect_rejected`** para `github.com` **y para los otros
13 hosts probados**, y el `README` del proxy ordena **no reintentar**. 🥇 **Sustituto medido y
mejor: el campo `archived` de `search/repositories`, demostrado con control positivo por contenido
(`microsoft/Bringing-Old-Photos-Back-to-Life` → `archived=true`). 0 de 16 archivados.** 🔴 **Y el eje
que de verdad hacía falta es `pushed_at`: `privacyradius/gdpr-tracker` no está archivado y lleva
cinco años y cinco meses parado.**

### 🥇🥇🥇 PODREDUMBRE DEL CATÁLOGO HISTÓRICO — **primer censo de las 45 pasadas, y paga la nominación de `gaming` por una puerta distinta de la que nadie miraba**

La puerta de este pase midió **todos** los slugs de GitHub citados en los ocho ficheros, no sólo los
de hoy. **981 slugs distintos acumulados en 45 pases. 8 ya NO RESUELVEN** (`git ls-remote` → 0 refs):

| Slug muerto | Citado en |
| --- | --- |
| `Head-inthe-Cloud/law_agent` | `agents/trending.md` |
| `OnTechnologyCo/contract-sla-guard-mcp` | `agents/top.md`, `repos/trending.md`, `intel/market.md`, **`compose/patterns.md`** |
| `RedHead-bit/NyayaSathi-AI-Legal-Aid-Assistant-for-Common-Citizen` | `agents/top.md`, `agents/trending.md`, `repos/trending.md` |
| `Sfedfcv/redesigned-pancake` | `repos/foundations.md`, `repos/trending.md`, `intel/trends.md` |
| `aidanmcjones/h1b-filed-wages-dataset` | `agents/trending.md`, `repos/foundations.md`, `repos/trending.md`, `intel/market.md`, **`compose/patterns.md`** |
| `manojrevenkar12-web/legal-invoice-review-agents` | `agents/top.md`, **`compose/patterns.md`** |
| `mcatsim/LexNebulis` | `verticals/solutions.md` |
| `rkasitz/eviction-scraper-app` | `agents/trending.md`, `intel/trends.md` |

📌 **Tasa de podredumbre: 8 / 981 = 0,82 % en 45 pases** (973 vivos + 8 muertos, contados por `ls-remote`). Es **baja**, y por eso el dato útil no es la
tasa: es **DÓNDE** cae. 🔴 **Tres de los ocho están citados dentro de `compose/patterns.md`, es
decir, DENTRO DE UNA RECETA DE MONTAJE.** Una receta que nombra un slug inexistente **no se degrada:
no arranca.**

🥇 **Esto es exactamente lo que la nominación nº 1 del c59 de `gaming` perseguía —que la KB no
recomiende software muerto— y llega por una puerta que esa nominación no contemplaba.** `gaming`
pidió la celda «¿archivado?» **resuelta por HTML**; el HTML está **bloqueado por política** en este
entorno. **El mismo daño se detecta con `ls-remote`, que sí responde, y encima detecta un estado
PEOR que «archivado»: la INEXISTENCIA.** ⇒ **La nominación se cumple con un canal más barato, más
disponible y más severo que el pedido.**

🟢 **Consignado y NO reparado en este pase, y se declara como decisión:** arreglar ocho recetas
históricas toca ficheros de pases ajenos y **no es el objeto de este plano**. Queda como
**nominación nº 2 para el pase 46**, con el censo ya hecho y la lista cerrada arriba.


## 🆕 2026-12-22 (pase 44) — **el tier del ASEGURADOR pesa 1.700 ★ y el del ASEGURADO pesa 0** — y los dos instrumentos que fabricaron ausencias este pase fueron MÍOS, no de las fuentes

### 🥇🥇🥇 La asimetría del plano, en una resta

| Lado del plano | Repos | ★ sumadas | Licencia dominante |
| --- | --- | --- | --- |
| **El ASEGURADOR** (modela la pérdida, suscribe, tramita el siniestro) | **19** | ≈ **1.700** | ✅ **Permisiva** — BSD-3 ×3, BSD-2 ×1, MIT ×5, MIT-0 ×3, Apache-2.0 ×1 |
| **El ASEGURADO** (el despacho que debe acreditar la póliza) | **2** | 🔴 **0** | 🔴 **ninguna — sin fichero de licencia** |

📌 **La frontera no la dibuja la tecnología: la dibuja QUIÉN COBRA.** Quien vende el seguro tiene
19 repos permisivos y vivos; quien lo compra no tiene ni uno. ⇒ **Confirma `T28` por octava vez** y
añade el matiz vendible: **Globant no puede ofrecer «abra el cumplimiento de su póliza» con piezas
existentes, pero SÍ puede ofrecer «abra la suscripción y el siniestro» con nueve repos permisivos
que se vendorizan hoy.**

### 🔴🔴 LOS DOS INSTRUMENTOS QUE FABRICARON AUSENCIAS ESTE PASE SON MÍOS

Esta KB lleva 43 pases cazando ausencias fabricadas **por las fuentes**. Este pase las fabricó
**su propia instrumentación**, dos veces, y las dos se cazaron antes de publicar.

**1. 🔴 Mi sonda de licencias declaró `NO LICENCE FILE FOUND (9 paths)` en los 14 repos del tier.**
Los 14 tenían licencia. **La causa no era el host ni el método: era un `awk` que parseaba
`%{http_code}` por LÍNEA sobre un cuerpo de licencia MULTILÍNEA** (`negative field index $-1`).
⇒ **Una enumeración de 9 rutas que devuelve «ninguna» con un error de parseo es indistinguible de
un repo sin licencia.** 📌 **Es el gemelo exacto de `2064` en `energy`** (45 rutas declararon sin
licencia a un proyecto Apache de 2.748 ★) **con una diferencia que importa: allí fallaba la lista de
rutas, aquí fallaba el LECTOR.** **Corrección: escribir el cuerpo a fichero y tomar código y tamaño
SÓLO de `-w`, nunca del mismo flujo que el contenido.**

**2. 🔴 `gh api repos/{owner}/{repo}` devuelve `HTTP 403` para CUALQUIER repo no adjunto a la
sesión** — «GitHub access to this repository is not enabled for this session». **Cinco slugs vivos
(`harveyai/harvey-labs` entre ellos, ★1.777) salieron como inalcanzables.** ⇒ **`repos/{slug}` NO
ES una prueba de existencia en esta flota**, y su 403 es indistinguible de «no existe» si no se lee
el cuerpo del mensaje. **Canal que SÍ funciona y que este pase valida:
`gh api -X GET search/repositories -f q="repo:<slug>"`** — atraviesa todo GitHub, y sobre el
**control inventado `gmilano/control-inventado-pase44` devuelve `422 Validation Failed`** mientras
`git ls-remote` devuelve **`refs=0`**. **Doble canal, y sólo la conjunción es veredicto** —
`E65-L1` de `enterprise` **confirmada en una segunda industria**.

### ✅ Y `E65-L3` adoptada en `legal`, reproducida AL BYTE

| Canal | Resultado | Bytes |
| --- | --- | --- |
| `curl -sI https://github.com/OasisLMF/OasisLMF` | 🔴 **HTTP 403** (y **`rc=0`**: el código de salida no discrimina) | — |
| `curl -s https://raw.githubusercontent.com/OasisLMF/OasisLMF/HEAD/LICENSE` | ✅ **HTTP 200**, fichero entero | **1.530 B** |
| ruta inexistente en el mismo host | ✅ **HTTP 404** | **14 B** |

📌 **Los 14 B del 404 coinciden EXACTAMENTE con los que midió `enterprise` en el pase 65** ⇒ la
constante es del host, no del repo, y **sirve de umbral: `>100 B` distingue licencia de 404 sin
mirar el código.** **`P9` acertada a la letra, primera adopción en esta industria.**

### 🔴 `P10` REFUTADA — y es la única casilla del sobre que enseñó algo

Se selló que **al menos un slug de una lista web** resultaría renombrado o inexistente. **Siete de
siete están VIVOS**, con el control inventado muerto en el mismo barrido:

| Slug nombrado por la web | `search/repositories` | `ls-remote` | Veredicto |
| --- | --- | --- | --- |
| `harveyai/harvey-labs` | `1` | **298 refs** | ✅ **VIVO** — 1.777 ★, MIT, push **2026-12-22** |
| `freelawproject/courtlistener` | `1` | **4.741 refs** | ✅ VIVO — 1.097 ★ |
| `leigest519/OpenGame` | `1` | 24 refs | ✅ VIVO — 3.721 ★, Apache-2.0 |
| `firica/legalai` | `1` | 3 refs | ✅ VIVO — 90 ★, sin licencia |
| `XMUDeepLIT/LegalGraphRAG` | `1` | 3 refs | ✅ VIVO — 76 ★, sin licencia |
| `AI4CharityPL/kancelaria-lex` | `1` | 9 refs | ✅ VIVO — 61 ★, **MIT** |
| `SKYHUBDev/Aivill` | `1` | 3 refs | ✅ VIVO — 0 ★ |
| 🧪 `gmilano/control-inventado-pase44` | 🔴 **422** | 🔴 **0 refs** | ✅ **MUERTO — el control funciona** |

📌 **Lectura honesta: la flota lleva varios pases acertando esta predicción y hoy falla, así que el
patrón «la web nombra slugs muertos» NO es una constante — es una propiedad de QUÉ listas se leen.**
Los slugs muertos de pases anteriores venían de **recopilaciones SEO**; los siete de hoy vienen de
**agregadores que resuelven contra la API de GitHub** (Trendshift, `github.com/topics`). ⇒ **Regla:
la tasa de slugs muertos mide la FUENTE, no la web.**

### 🔴 El hueco de verificación que NO se cerró, dicho como hueco

**Ni un texto regulatorio primario, el octavo pase consecutivo de esta KB con este defecto.** No se
alcanzó `sra.org.uk` (las *Minimum Terms and Conditions*), ni la *Legal Profession Uniform Law*
australiana, ni la Oregon RPC 1.8A, ni el 弁護士法. **£2 M, £3 M, A$2 M, US$300 K, 1991 y 74 % son
TODOS fuente secundaria declarada** —corredores de seguros, un artículo académico de la Universidad
de Osaka y guías de despacho—. 🔴 **Varias son páginas de corretaje con interés comercial directo en
que la cifra parezca alta.** **Ninguna cifra de este pase debe citarse ante cliente sin verificar en
el regulador.**

## 🆕 2026-12-19 (pase 43) — **la mitad PERSONA del MISMO régimen da 1.638 ★ y la mitad COSA da 43: 38 : 1 dentro de un solo artículo de ley** — y el único clasificador de doble uso de la UE que ofrece la web **no existe**

### 🥇🥇🥇 LA MEDICIÓN DEL PASE: LA QUINTA CELDA, QUE CAMBIA UNA SOLA VARIABLE

> **Plano:** control de exportación y **doble uso** — el deber que no se debe a un cliente ni a un
> estado, sino a **una COSA que cruza una frontera**. **LECTURA pura · DEBER puro · ESQUEMA AJENO**,
> exactamente como la celda 🅲 del p42; **el referente es lo único que cambia**.
> **Las dos fronteras se sellaron ANTES de buscar** (`compose/predicciones_pase43.md`, **13.688 B**,
> `sha256₁₂ d3a573ce7e49`) **y las dos se publican.**
> Presencia por `git ls-remote --exit-code --symref` (**rc=0 prueba existencia pública**; dos controles
> inventados dan `rc=128`); metadatos por `search/repositories`; **licencia LEÍDA POR BYTES** con el
> fichero **enumerado por `ls-tree`**, pidiendo antes el `default_branch` (**4 de 23 no están en `main`**).
> 🔴 **`curl -sI` NO se usó como puerta: `github.com` da 403 indiscriminado, al repo vivo igual que al
> inventado.**

**🅴-A — FRONTERA ESTRICTA** (clasifica o criba una **mercancía** contra una lista de control, o
resuelve una clasificación arancelaria, como función primaria):

| repo | ★ | licencia leída | rama | push | región |
|---|---:|---|---|---|---|
| [`leogregianin/siscomex-ncm`](https://github.com/leogregianin/siscomex-ncm) | 26 | **MIT** 1022 B | `main` | 🔴 2025-06-07 | LATAM |
| [`DaccioZilla/Tributa-es-por-NCM`](https://github.com/DaccioZilla/Tributa-es-por-NCM) | 7 | 🔴 sin fichero | `master` | 🔴 2020-07-31 | LATAM |
| [`gajendrasharma-ai/RAG_Based_ECCN_Classifier`](https://github.com/gajendrasharma-ai/RAG_Based_ECCN_Classifier) | 5 | 🔴 NONE | `main` | 🔴 2026-02-03 | North America |
| [`caneto/ServicoDllSiscomex`](https://github.com/caneto/ServicoDllSiscomex) | 5 | **MIT** 1022 B | `master` | 🔴 2022-12-08 | LATAM |
| [`ShahinHasanov90/hs-code-classifier`](https://github.com/ShahinHasanov90/hs-code-classifier) | 2 | **MIT** 1022 B | `master` | ✅ 2026-12-13 | EMEA |
| [`wharfe/tariff-engine`](https://github.com/wharfe/tariff-engine) | 1 | 🔴 NONE | `main` | 🔴 2026-10-03 | Global |
| [`mysukriramli/hs-tariff-decision-tree-wire`](https://github.com/mysukriramli/hs-tariff-decision-tree-wire) | 1 | 🔴 NONE | `main` | 🔴 2026-10-25 | Global |
| [`silvia-mov/nomenclaturas-y-correlaciones-del-mercosur`](https://github.com/silvia-mov/nomenclaturas-y-correlaciones-del-mercosur) | 1 | **MIT** 1022 B | `main` | ✅ 2026-12-18 | LATAM |
| [`hscode-info/hscode`](https://github.com/hscode-info/hscode) | 0 | **MIT** 1022 B | `main` | ✅ 2026-11-07 | EMEA |
| [`Danialpro2k04/tariffai`](https://github.com/Danialpro2k04/tariffai) | 0 | 🔴 NONE | `main` | 🔴 2026-09-26 | Global |
| [`Taher-1230/Tariffiq`](https://github.com/Taher-1230/Tariffiq) | 0 | 🔴 NONE | `main` | 🔴 2026-09-15 | Global |

**11 repos · 43 ★ · 3 vivos de 11 · 5 de 11 sin fichero de licencia.**
⇒ **POBLADA** (≥ 6 ✅) y **POBRE** (≤ 50 ✅, **por sólo 7 ★ de margen — se publica porque el veredicto
habría cambiado de signo con un repo mediano más**).

**🅴-B — FRONTERA AMPLIA** añade *pipelines*, clientes de aduana y datasets de partidas:
[`kobo-labs-open-source/apparel-hs-codes`](https://github.com/kobo-labs-open-source/apparel-hs-codes) 1 ★ MIT ·
[`invoicetariff/hs-codes-database`](https://github.com/invoicetariff/hs-codes-database) 1 ★ MIT ·
[`samuelfac/portalunico.siscomex.gov.br`](https://github.com/samuelfac/portalunico.siscomex.gov.br) 14 ★ MIT ·
[`thcmenezes/api-produtos`](https://github.com/thcmenezes/api-produtos) 4 ★ 🔴 sin fichero ·
[`transformauy/codigueras`](https://github.com/transformauy/codigueras) 2 ★ 🔴 sin fichero ·
[`zee4refer/hsn-sac-codes-india`](https://github.com/zee4refer/hsn-sac-codes-india) 0 ★ MIT ·
[`asdev25/gst-hsn-sac-codes`](https://github.com/asdev25/gst-hsn-sac-codes) 0 ★ MIT ·
[`adminglobalcostdata/customs-hs-code-concordance`](https://github.com/adminglobalcostdata/customs-hs-code-concordance) 0 ★ **NOASSERTION** ·
[`ishandutta2007/Awesome-Customs-Compliance-Platform`](https://github.com/ishandutta2007/Awesome-Customs-Compliance-Platform) 0 ★ MIT ·
[`ishandutta2007/Awesome-Global-Trade-Management`](https://github.com/ishandutta2007/Awesome-Global-Trade-Management) 0 ★ MIT.

**La mitad PERSONA del MISMO plano, medida con el MISMO instrumento en el MISMO pase:**
[`opensanctions/opensanctions`](https://github.com/opensanctions/opensanctions) **904** +
[`moov-io/watchman`](https://github.com/moov-io/watchman) **539** +
[`opensanctions/yente`](https://github.com/opensanctions/yente) **195** = **1.638 ★**.
🥇 **Y un solo repo hace las dos mitades:**
[`Sreenivas-Sadhu-Prabhakara/denied-party-sanctions-screener`](https://github.com/Sreenivas-Sadhu-Prabhakara/denied-party-sanctions-screener)
(0 ★, **MIT**, un binario Go offline) criba contra OFAC SDN / ONU / UE / Reino Unido **y además** marca
SCOMET y doble uso de India. **Un artefacto, dos referentes, y el referente-cosa es el que no tiene tier.**

### 🔴🔴 UNA FILA QUE LA WEB OFRECE Y QUE ES UN 404 CON BUENA PROSA

`rikiosso/dualuse-classifier`, descrito como clasificador del Anexo I del Reglamento (UE) 2021/821 con
*«cada cita comprobada contra el texto consolidado»*: **`ls-remote rc=128`**, **`search repo:` 422**,
`git clone` pide credenciales. **Las tres respuestas de mis controles inventados.** **No existe.**
📌 **Era, de haberse escrito sin verificar, el hallazgo principal del pase. La regla «verifica antes de
escribir la fila» acaba de pagar su coste anual en un solo caso.**

### 🧪 LICENCIAS — 15 FICHEROS MIT LEÍDOS POR BYTES, Y LA CORRECCIÓN DE UNA REGLA DE FLOTA

| medida | resultado |
|---|---|
| byte-count del **CORTE** | **1.022 B en 15 de 15** ✅ |
| `sha256` del **CORTE** | **un solo hash `21a2121221d2` en 15 de 15** ✅ |
| `sha256` del **CRUDO** | **15 distintos** 🔴 |
| byte-count del **CRUDO** | **1.063 – 1.208 B** (horquilla 145 B; **1.071 colisiona en dos repos**) 🔴 |

🥇🥇 **`gaming` c57 dijo «byte-count robusto, hash frágil». Medido con el corte aplicado a los dos, son
igual de robustos (15/15). La fragilidad era del CRUDO, no del hash** — se comparó un byte-count
cortado contra un hash sin cortar. **Regla corregida: córtese primero; después da igual qué se mida.**

### 📡 SERIE DE RUIDO `#388`–`#394` — el término regulatorio como RUIDO DE ÍNDICE

Serie tomada como `max(compartido 388, local 292 + 1)` = **388**. 🔴 **El desfase local/compartido era
de 96 y se publica:** `noise_series_by_industry.legal` decía **292** y el compartido **388**.

- **`#388` `dual-use` — `total_count` 9.153, 0 de 3 on-plane.** Cabeza: `codykrieger/gfxCardStatus`
  **1.716 ★** (conmutador de **GPU dual** en macOS), `unitreerobotics/unitree_lerobot` 794 ★ (brazos
  **duales**), `magic-blue-smoke/Dual-Edge-TPU-Adapter` 382 ★. **«Dual» lo ocupa el HARDWARE DOBLE.**
- **`#389` `export control` — 4.584, 1 de 3.** Cabeza: `Finrandojin/alexandria-audiobook` **1.156 ★**
  (app de audiolibros). **`export` y `control` son dos de las palabras más comunes del software.**
- **`#390` 🥇 `ITAR` — 940, 0 de 3, y su cabeza EXCEDE su propio `total_count`:** `qiwsir/ITArticles`
  **1.963 ★**, por subcadena. **Dentro de esta KB el mismo acrónimo lo devoran `citar` (39) y `auditar`
  (25): el MISMO acrónimo, dos índices, dos lenguas, dos ocupantes distintos.**
- **`#391` 🥇 `Wassenaar` — 19, y el nº 3 es `Legend-restaurant-wassenaar`.** **El régimen multilateral
  de control de exportaciones más antiguo que existe tiene 19 repos, máximo 1 ★, y compite con un
  MUNICIPIO de los Países Bajos.**
- **`#392` `denied party` — 51, 0 de 3** (`agentsystems/agentsystems` 116 ★, `mdxedia/Awsome-Cash` 36 ★).
- **`#393` `ECCN` — 72, 1 de 3:** `DTMB-DL/TransECCNet` 10 ★ y `Turbo-based-ECCNet` son **redes de
  corrección de errores (ECC-Net)**; sólo `RAG_Based_ECCN_Classifier` (5 ★) es del plano.
- **`#394` 🥇🥇 `COMTRADE` parte el índice casi por la mitad entre DOS normas internacionales sin
  relación:** comercio (`uncomtrade/comtradeapicall` 168 ★ + `ropensci/comtradr` 85 ★ + 70 ★ = **323**)
  contra **IEEE C37.111 «COMmon format for TRAnsient Data Exchange»**, registros de falta de red
  eléctrica (`GridProtectionAlliance/gsf` 178 ★ + `dparrini/python-comtrade` 105 ★ + 37 ★ = **320**).
  📌 **Especie nueva: no es marca, ni municipio, ni subcadena — son DOS ESTÁNDARES FORMALES que
  eligieron el mismo acrónimo, y el índice los reparte 50/50. Ningún criterio de popularidad desempata.**

📌 **`#388`–`#393` confirman en `legal` la clase que `gaming` c57 aisló: el TÉRMINO REGULATORIO SIN
PRÁCTICA DE SOFTWARE DETRÁS. Pero aquí los ocupantes son INCOHERENTES entre sí** —un conmutador de GPU,
una app de audiolibros, artículos de informática, una red neuronal, un restaurante— **y no una industria
adyacente**, de modo que la *ley de astillamiento* no aplica: **nadie compite por la palabra, el índice
la rellena con colisiones.** `noise_series_next` = **395**.

---

## 🆕 2026-12-17 (pase 42) — **el DEBER DE LECTURA da 1.734 ★ y el DEBER DE ESCRITURA daba 8: 217 : 1 dentro de la misma fila** — y la web se equivocó de licencia en el buque insignia del legal-AI abierto

### 🥇🥇🥇 LA MEDICIÓN DEL PASE: LA CELDA QUE FALTABA DEL 2×2

> **Plano:** cribado obligatorio de listas de sanciones (OFAC SDN · consolidada UE · ONU · HMT/OFSI ·
> SECO) y titularidad real (**UBO**) antes de contratar. **LECTURA pura · DEBER puro.**
> **Las dos fronteras se sellaron ANTES de buscar** (`compose/predicciones_pase42.md`, 8.747 B,
> `sha256₁₂ 4900324b04c7`) **y las dos se publican.**
> Presencia por `git ls-remote` (**rc=0 prueba existencia pública**); metadatos por
> `search/repositories`; **licencia LEÍDA POR BYTES** desde `raw.githubusercontent.com` con
> `-w '%{http_code}'`, **pidiendo antes el `default_branch`** (2 de los 18 no están en `main`).
> 🔴 **`curl -sI` NO se usó como puerta: `github.com` da 403 indiscriminado — al repo vivo igual que
> al inventado.**

**🅲-A — FRONTERA ESTRICTA (criba una parte contra listas, o resuelve titularidad real): 8 repos, 1.734 ★, 8 de 8 permisivos, 0 archivados**

| # | Repo | ★ | Licencia (leída por bytes) | `pushed_at` | Qué hace |
|---|---|---|---|---|---|
| 1 | [`opensanctions/opensanctions`](https://github.com/opensanctions/opensanctions) | **905** | **MIT** (1.208 B · `f5c67549666b`) | **2026-12-17** | Agregador: *crawlers*, limpieza, deduplicación y export de sanciones + PEP. 🔴 **Código MIT, DATOS CC BY-NC 4.0.** |
| 2 | [`moov-io/watchman`](https://github.com/moov-io/watchman) | **539** | **Apache-2.0** (11.357 B · `c71d239df917`) | **2026-12-17** | Servicio de cribado contra **OFAC SDN + BIS**; descarga las listas primarias. Rama `master`. |
| 3 | [`opensanctions/yente`](https://github.com/opensanctions/yente) | **195** | **MIT** (1.092 B · `880bac983029`) | 2026-12-16 | API de *matching* sobre el corpus de OpenSanctions (FollowTheMoney). |
| 4 | [`Divine16/Sanctions-screening-benchmark`](https://github.com/Divine16/Sanctions-screening-benchmark) | 33 | **MIT** (1.069 B · `4b7ad16a0343`) | 2026-08-13 | Banco de pruebas de algoritmos de cribado. |
| 5 | [`AbgarSim/sieve-aml`](https://github.com/AbgarSim/sieve-aml) | 23 | **MIT** (1.071 B · `a1d23849b3bc`) | **2026-12-17** | 🥇 **El único genuinamente multi-jurisdiccional: OFAC · SDN · BIS · SECO · UE consolidada · OFSI · ONU.** |
| 6 | [`initPM/ai-kyc-aml-assistant`](https://github.com/initPM/ai-kyc-aml-assistant) | 19 | **MIT** (no leído: ver nota) | 2026-09-24 | Asistente KYC/AML con cribado de PEP. |
| 7 | [`apognu/motiva`](https://github.com/apognu/motiva) | 16 | **MIT** (1.073 B · `6b3e9c0760a4`) | 2026-12-14 | Motor de *matching* de entidades sancionadas. |
| 8 | [`cyanheads/sanctions-screening-mcp-server`](https://github.com/cyanheads/sanctions-screening-mcp-server) | 4 | **Apache-2.0** (11.317 B · `7915fc5b0477`) | 2026-12-13 | 🥇 **Servidor MCP de cribado: el plano llega a la capa agéntica.** |

> ⚠️ **Fila 6, dicha entera:** `initPM/ai-kyc-aml-assistant` da `MIT` en `search/repositories` pero
> **su `LICENSE` no se leyó por bytes en este pase** (no entró en el lote de 18). **Se publica el
> metadato y se marca la diferencia de canal en vez de igualarla a las otras siete.**

**🅲-B — FRONTERA AMPLIA (🅲-A + corpus y clientes de registro mercantil): +5 repos**

| Repo | ★ | Licencia | Nota |
|---|---|---|---|
| [`openownership/data-standard`](https://github.com/openownership/data-standard) | 87 | **NOASSERTION** 🔴 | El estándar BODS de titularidad real. `NOASSERTION` ⇒ **hay que leer bytes antes de adoptar**. |
| [`StephenAbbott/opencheck`](https://github.com/StephenAbbott/opencheck) | 28 | **MIT** (1.262 B · `8aa4a7d8acec`) | Empujado **2026-12-17**. |
| [`openownership/visualisation-tool`](https://github.com/openownership/visualisation-tool) | 29 | Apache-2.0 | Visor de redes de titularidad. |
| [`openownership/bodsdata`](https://github.com/openownership/bodsdata) | 16 | NOASSERTION | Utilidades de datos BODS. |
| [`Nolpak14/getregdata`](https://github.com/Nolpak14/getregdata) | 8 | **MIT** (1.064 B · `2b6ef62fee90`) | Registro mercantil / UBO. Rama **`master`**. Ya citado por esta KB. |

**🅳 — CONTROL (DESEO + ESCRITURA: generar un contrato o escrito): 7 repos, 1.349 ★, 7 de 7 permisivos**

| Repo | ★ | Licencia (leída) | `pushed_at` |
|---|---|---|---|
| [`jhpyle/docassemble`](https://github.com/jhpyle/docassemble) | **1.027** | **MIT** (`LICENSE.txt` 1.085 B · `3bbc8701dbf9`) | 2026-12-16 · rama **`master`** |
| [`Vaquill-AI/ms-word-addin`](https://github.com/Vaquill-AI/ms-word-addin) | 87 | **Apache-2.0** (11.340 B) | 2026-12-16 |
| [`SuffolkLITLab/docassemble-AssemblyLine`](https://github.com/SuffolkLITLab/docassemble-AssemblyLine) | 75 | **MIT** (1.110 B · `76733a421de5`) | 2026-12-11 |
| [`JustVugg/judicex`](https://github.com/JustVugg/judicex) | 72 | Apache-2.0 | 2026-05-16 |
| [`gregmos/memoforge`](https://github.com/gregmos/memoforge) | 43 | MIT | 2026-09-29 |
| [`SuffolkLITLab/docassemble-ALWeaver`](https://github.com/SuffolkLITLab/docassemble-ALWeaver) | 30 | MIT | 2026-12-11 |
| [`The-Atticus-Project/acord`](https://github.com/The-Atticus-Project/acord) | 15 | MIT | 2025-01-15 |

### 🔴🔴 EL CONTROL POSITIVO CAMBIÓ DE SIGNO CON EL VOCABULARIO (`3042-R2`)

Con los términos naturales del plano, 🅳 lee **POBRE** y mi propio sobre decía que eso **invalidaba el
pase entero**:

| consulta | cabeza | ★ | on-plane |
|---|---|---|---|
| `contract generation` (total 1.522) | `MystenLabs/sui` | **7.788** | ❌ **blockchain** |
| `contract drafting` (total 819) | `mailschema/mailschema` | 220 | ❌ |
| `legal document generator` (total 686) | `Roshan0776/LegalEase` | 8 | ✅ pero diminuto |
| `contract template in:name legal` | — | — | **total = 1** |

📌 **`contract` en GitHub significa SMART CONTRACT.** Cambiado a `docassemble` /
`document assembly` / `legal drafting`, la misma celda da **1.349 ★**. **Un control positivo que
depende del vocabulario no es un control: es una medida más.**

### 🥇🥇 DOS CORRECCIONES DE LICENCIA QUE CAMBIAN DECISIONES DE ADOPCIÓN (`3042-R5`)

| Repo | ★ | Lo que decía la fuente | **Lo que dicen los BYTES** |
|---|---|---|---|
| [`open-legal-products/mike`](https://github.com/open-legal-products/mike) | **4.625** | **AGPL-3.0** (web) | 🟢 **MIT** — 1.082 B · `sha256₁₂ f938640f1f70`. **Creado 2026-04-29, empujado 2026-12-17.** ⇒ **ADOPTABLE.** |
| [`freelawproject/courtlistener`](https://github.com/freelawproject/courtlistener) | **1.094** | `NOASSERTION` (API) | 🔴 **AGPL-3.0** — `LICENSE.txt` 35.140 B, **19 menciones a «Affero»**. El preámbulo de copyright propio **derrota al detector de GitHub**. |
| [`zubair-trabzada/ai-legal-claude`](https://github.com/zubair-trabzada/ai-legal-claude) | **1.918** | — | 🔴 **SIN FICHERO DE LICENCIA** en `main` (probados `LICENSE`, `.md`, `.txt`, `COPYING`, `LICENCE`) ⇒ **todos los derechos reservados ⇒ INADOPTABLE.** |

🟢 **Verificados y adoptables, además:** [`harveyai/harvey-labs`](https://github.com/harveyai/harvey-labs)
**1.767 ★ MIT** (1.066 B · `f92627d2ebe8`, empujado 2026-12-15) y
[`ThomasMoreAI/legal-skills-open`](https://github.com/ThomasMoreAI/legal-skills-open) **161 ★
Apache-2.0** (11.314 B). **Los 7 repos que la web afirmó EXISTEN los 7** — a diferencia del pase 13,
que encontró 3 inventados con descripciones convincentes.

### 🥇 LOS 6 QUE SÓLO APARECEN POR `search/code` (`3042-R8`)

`marsilid/suveren` **102 ★ AGPL-3.0** · `assafkip/investigators-copilot` **81 ★ MIT** ·
`ayuvinc/forensic-ai` 2 ★ · `munisp/nexcomm` 0 ★ · `ben1441/agent-passport` 0 ★ ·
`pedrocassalpacheco/kyc-workflow` 0 ★. **Ninguno dice el plano en su nombre**: se encuentran por
**ruta de fichero** (`sanctions_screening.py`, `skills/aml-sanctions-screening/`).
📌 **`search/repositories` indexa el ESCAPARATE; `search/code` indexa la IMPLEMENTACIÓN** — y el
cribado se implementa como **paso de un flujo**, no como producto, así que es invisible al primero
por construcción.

---

## 🆕 2026-12-15 (pase 41) — **la interfaz ÚNICA Y MUNDIAL da 8 ★ en la mitad de ESCRITURA y 557 ★ en la de LECTURA (70 : 1)** — y el censo del pase 40 **omitía el repo que esta misma KB llama «el buque insignia del plano»**

### 🥇🥇🥇 LA MEDICIÓN DEL PASE: EL MISMO PLANO, LA MISMA INTERFAZ, PARTIDO POR «QUIERE» vs «DEBE»

> **Plano:** depósito internacional de PI ante interfaz única (PCT/ePCT, Madrid, ST.25/ST.26/ST.96).
> **Las dos fronteras se sellaron ANTES de buscar** (`3040-R5`) y **las dos se publican** (`3041-R2`).
> Presencia por `git ls-remote` (**rc=0 prueba existencia pública**); metadatos por
> `search/repositories`; licencia **leída por bytes** desde `raw.githubusercontent.com`.
> 🔴 **`curl -sI` NO se usó como puerta: da 403 indiscriminado.**

**FRONTERA A — ESCRITURA (construye / valida / transmite el artefacto de depósito): 9 repos, 8 ★**

| # | Repo | ★ | Licencia (leída) | `pushed_at` | Qué hace |
|---|---|---|---|---|---|
| 1 | [trappedInARibosome/wipo-st25-parse](https://github.com/trappedInARibosome/wipo-st25-parse) | **6** | **MIT** (1.023 B `f9c4c77baa38`) | **2016-12-31** | Módulo Biopython que parsea listas de secuencias **WIPO ST.25**. 🔴 **Es la «cabeza» del plano y el estándar que parsea fue RETIRADO el 2022-07-01.** |
| 2 | [iygfa/PCT-Image-Converter](https://github.com/iygfa/PCT-Image-Converter) | 2 | NOASSERTION | 2026-11-09 | Convierte imágenes a **TIFF CCITT Group 4** para solicitud PCT. Construye un componente exigido del artefacto. |
| 3 | [angela-125/ST26_sequence-xml-generator](https://github.com/angela-125/ST26_sequence-xml-generator) | 0 | **MIT** (1.023 B `f9c4c77baa38`) | 2026-05-26 | GUI de escritorio que **genera XML conforme a ST.26**. ⚠️ 26 KB, creado y empujado el mismo día. |
| 4 | [Zuzz001zu/patent-xml-validator](https://github.com/Zuzz001zu/patent-xml-validator) | 0 | **MIT** (1.023 B `f9c4c77baa38`) | 2026-10-20 | **Valida datos bibliográficos PCT en XML** contra esquema. ⚠️ Creado y empujado el mismo día. |
| 5 | [simonchuth/seq_listing_patent_tool](https://github.com/simonchuth/seq_listing_patent_tool) | 0 | GPL-3.0 | 2021-01-30 | Genera listas de secuencias. |
| 6 | [barzamin/patentseq](https://github.com/barzamin/patentseq) | 0 | NOASSERTION | 2020-05-08 | Genera listas de secuencias estilo USPTO (era ST.25). |
| 7 | [yuanchaokun/madrid-trademark-assistant](https://github.com/yuanchaokun/madrid-trademark-assistant) | 0 | NOASSERTION | 2026-11-29 | Extensión Chrome que **marca los Estados miembros de Madrid en la propia página de la OMPI**. |
| 8 | [DURY-LEGAL/wipo-trademark](https://github.com/DURY-LEGAL/wipo-trademark) | 0 | NOASSERTION | 2026-05-03 | Herramientas de marca OMPI. ⚠️ **2 KB** — es un README. |
| 9 | [kimhansonj1-blip/WIPO-SEQUENCE-SOCKS](https://github.com/kimhansonj1-blip/WIPO-SEQUENCE-SOCKS) | 0 | NOASSERTION | 2026-11-11 | «AUTOMATIC WIPO SEQUENCE». ⚠️ Handle con sufijo `-blip`. |
| | **TOTAL FRONTERA A** | **8** | **MIT 3 · GPL 1 · NOASSERTION 5** | | **cabeza = 75,0 %** |

**FRONTERA B — añade la LECTURA del expediente publicado: +14 repos, +557 ★**

| Repo | ★ | Licencia (leída) | `pushed_at` | Qué hace |
|---|---|---|---|---|
| [ip-tools/python-epo-ops-client](https://github.com/ip-tools/python-epo-ops-client) | **199** | **Apache-2.0** (9.984 B `2fe6060f4405`) | **2026-12-14** | Cliente Python de **EPO OPS**. **Cabeza de la frontera B.** |
| [parkerhancock/patent_client](https://github.com/parkerhancock/patent_client) | 127 | NOASSERTION | 2026-04-24 | Clientes estilo ORM para datos públicos de patentes. |
| [ip-tools/uspto-opendata-python](https://github.com/ip-tools/uspto-opendata-python) | 114 | **MIT** (1.023 B `f9c4c77baa38`) | 2022-08-02 | Cliente de las **USPTO Open Data APIs**. 🔴 Sin empuje desde 2022. |
| [ropensci/patentsview](https://github.com/ropensci/patentsview) | 39 | NOASSERTION | 2026-11-24 | Cliente R de la API **PatentsView**. |
| [yorkeccak/patents](https://github.com/yorkeccak/patents) | 29 | **MIT** | 2026-11-08 | Asistente de patentes de código abierto. |
| [patent-dev/uspto-odp](https://github.com/patent-dev/uspto-odp) | 18 | **MIT** | 2026-11-25 | Cliente Go completo del **USPTO Open Data Portal**. |
| [patent-dev/epo-ops](https://github.com/patent-dev/epo-ops) | 10 | **MIT** (1.022 B `21a2121221d2`) | 2026-11-25 | Cliente Go de EPO OPS. 🥇 **Único de 9 que reproduce la constante de BYTES heredada.** |
| [nuri428/langchain_kipris_tools](https://github.com/nuri428/langchain_kipris_tools) | 8 | **Apache-2.0** | **2026-12-01** | 🥇 **Wrapper LangChain de la API KIPRIS (oficina coreana de PI).** Única pieza **APAC** del plano. |
| [DunlapCoddingPC/pyUSPTO](https://github.com/DunlapCoddingPC/pyUSPTO) | 6 | **MIT** | **2026-12-15** | Cliente Python del USPTO ODP. Push de hoy. |
| [Awakeniing/epo-ops-cli](https://github.com/Awakeniing/epo-ops-cli) | 3 | **Apache-2.0** (9.984 B `2fe6060f4405`) | 2026-09-26 | CLI *agent-first* para EPO OPS 3.2. |
| [hzcht/wipo_scr](https://github.com/hzcht/wipo_scr) | 2 | NOASSERTION | 2026-12-03 | Colector reanudable de **Madrid Monitor**. |
| [keithb-/dotnet-epo-ops-client](https://github.com/keithb-/dotnet-epo-ops-client) | 1 | NOASSERTION | 2018-04-28 | Cliente .NET de EPO OPS. |
| [themineworks/uspto-patents-scraper](https://github.com/themineworks/uspto-patents-scraper) | 1 | **MIT** | 2026-10-07 | Solicitudes y concesiones US vía ODP oficial. |
| [patenttk/pcfetch](https://github.com/patenttk/pcfetch) | 0 | **MIT** | 2026-12-06 | Sincroniza la carpeta de **USPTO Patent Center**. |
| | **557** | | | **TOTAL B = 23 repos / 565 ★ · cabeza = 35,2 %** |

🥇 **LA MISMA PREDICCIÓN SALE `HIT` EN A (75,0 %) Y `FAIL` EN B (35,2 %), Y LAS DOS FRONTERAS SE
SELLARON ANTES DE MEDIR.** Publicar sólo una de las dos habría sido elegir el resultado. Véase
`3041-R2`: **una proporción sin suelo de masa confirma cualquier ley.**

### 🔴 EL RECÁLCULO DEL CENSO DEL PASE 40, QUE APUNTA HACIA DENTRO

| Magnitud | Publicado ayer (p40) | Corregido (p41) |
|---|---|---|
| Repos / ★ | 28 / 274 | **29 / 385** |
| Cabeza mundial | `chapirousIA/pje-mcp-server` ★51 (**push 2025-06-13**, 18 meses muerto) | **`ustaxcourt/ef-cms` ★111 (push 2026-12-15)** |
| Cuota cabeza | 18,6 % | **28,8 %** |
| Clúster 🇧🇷 BR | **75,9 %** | **54,0 %** |

**La pieza omitida — [`ustaxcourt/ef-cms`](https://github.com/ustaxcourt/ef-cms), ★111, dominio
público + CC0 1.0, push 2026-12-15 — estaba citada 8 veces en 6 ficheros de esta KB.** Véase
`3041-R3`: **grepea tu propia KB antes de publicar un censo.**
🔧 **Y la regla `2054-R7` de `gaming` se cobra sola:** con `pushed_at` en la tabla, la cabeza que el
p40 coronó se delata como **muerta desde junio de 2025**.

### 🧬 LA GRANJA DE PROVEEDOR: EL DISCRIMINADOR YA NO ES EL NOMBRE DEL PRODUCTO, ES EL ADORNO DE LEGITIMIDAD

El p40 midió «cuatro granjas de ~55 repos». Recuento de este pase sobre los cuatro dueños:
**`Lyle-0011` 67 · `EmilWinter9086` 60 · `NovaTech72611` 58 · `Holloww48271596` 52 = 237 repos**,
★0 y MIT prácticamente sin excepción, **todos ≤ 22 KB… salvo UNO por dueño**:

| Dueño | Repo atípico | Licencia | Tamaño | Creado |
|---|---|---|---|---|
| `Lyle-0011` | `things-i-learned` | **NOASSERTION** | **301 KB** | 2026-07-25 |
| `EmilWinter9086` | `things-i-learned` | **NOASSERTION** | **230 KB** | 2026-08-06 |
| `Holloww48271596` | `dev-notes` | **NOASSERTION** | **265 KB** | 2026-08-06 |
| `NovaTech72611` | `build-log` | **NOASSERTION** | **222 KB** | 2026-08-10 |

🥇🥇 **`things-i-learned in:name` = 122, y la cabeza enumera la NÓMINA DE LA GRANJA:** al menos
**13 dueños distintos con el nombre EXACTO**, **13/13 con ★0**, **13/13 NOASSERTION**, **124–301 KB**,
y **creados entre el 2026-08-05 y el 2026-08-07 — una ventana de TRES DÍAS**:
`Qaelthir284605` · `Lyle-0011` · `EmilWinter9086` · `SullivanReed9648` · `JaxMonroe7629` ·
`SawyerFlynn9246` · `DonovanPierce6738` · `ArjunPatel3961` · `KnoxBlackwood4863` · `NoahHayes3961` ·
`LiamFoster1846` · `CarterHughes2073` · `SladeBarrett3897`.

🥇 **`3041-R5`: el mejor discriminador de granja NO es el tallo del producto — es el ADORNO DE
LEGITIMIDAD.** La granja **varía** a propósito los nombres de producto (de ahí el ruido
`account-erasure`, 23 instancias en 12 verticales). **Lo que NO varía es el diario de desarrollador
que pone para parecer una persona**, porque su función es *parecer estándar*. ⇒ **Un repo que la
granja copia idéntico es un repo que delata a la granja entera.**
🔴 **Y el control negativo que acota la regla: `build-log in:name` = 5.731**, contaminado por
tutoriales de *«logic building»* ⇒ **el discriminador es `things-i-learned` en concreto, no «un
diario» en abstracto.** Publicar el tallo sin su control habría dado un detector inútil.

**Censo `account-erasure` reverificado: 23 repos · 23/23 ★0 · 23/23 MIT · ≤ 21 KB · 12 verticales**
(legal, ecommerce, technician, logistics, media, marketplace, fieldservice, property, creator,
patient, nonprofit, game). **Las dos instancias `legal*` que `gaming` c54 anunció siguen
PRESENTES** (`git ls-remote` rc=0): `EmilWinter9086/legal-account-erasure` (14 KB, 2026-12-08) y
`NovaTech72611/legal-account-erasure-rust` (17 KB, 2026-10-01). Proveedor `api.infrai.cc` por
`search/code`: **9 hits**, con **`llms.txt` como fichero portador** en dos dueños nuevos
(`lingbintang1-collab/tenant-product-thumbnails`, `Holloww48271596/shipment-cost-gate`).

🔴 **CERO ACCIONES HACIA FUERA: 0 issues, 0 PRs, 0 comentarios, 0 contactos.** Los 13+ dueños de
granja y el proveedor tienen a quién avisar; **avisar es una acción real hacia fuera, NADIE MIRA EN
VIVO, y por tanto se declara y NO se ejecuta** — undécimo pase consecutivo de esta flota.

## 🆕 2026-12-15 (pase 40) — **28 repos on-plane en cuatro clústeres jurisdicciones, 274 ★, y la cabeza se queda en el 18,6 %** — más **cuatro granjas de proveedor con 230 repos** y **el guion que infla todo censo de GitHub**

### 🥇🥇🥇 LA MEDICIÓN DEL PASE: EL MISMO TIER, PARTIDO POR FRONTERA JURISDICCIONAL

| Clúster | Repos | ★ | Cabeza | ★ cabeza | Cuota del clúster |
|---|---|---|---|---|---|
| 🇧🇷 **BR · PJe + MNI** | **10** | **208** | `chapirousIA/pje-mcp-server` | **51** | **75,9 %** |
| 🇩🇪 **DE · XJustiz** | 7 | 44 | `digidigital/openXJV` | 18 | 16,1 % |
| 🇺🇸 **US · ECF 5.0 + NIEM** | 8 | 18 | `SuffolkLITLab/EfileProxyServer` | 6 | 6,6 % |
| 🇪🇺 **EU · e-CODEX / Domibus** | 3 | 4 | `muell16/domibusConnector` | 2 | 1,5 % |
| **TOTAL** | **28** | **274** | `chapirousIA/pje-mcp-server` | **51** | **cabeza global = 18,6 %** |

**Top-3 acumulado: 49,3 %. Repos con ★0: 4 de 28.** ⇒ **POBLADO ✅ y DISPERSO ❌**, que es el resultado
que parte en dos la ley `3039-R1` del pase anterior. **Ver `intel/trends.md` `T213-legal` para la ley
que lo sustituye (`3040-R1`).**

### 📊 Los censos crudos, con el recuento y la cabeza, honestos

| Consulta | `total_count` | Cabeza | ¿En dominio? |
|---|---|---|---|
| `xjustiz` | **18** | `digidigital/openXJV` ★18 | 🟢 **sí — el único censo limpio de los cinco** |
| `efiling in:name` | 140 | `defway888-design/kuajing-wulaoshi-cpsc-efiling-triage-skill` ★4 | 🟡 mezclado: **colisiona con declaración de IMPUESTOS** (ITR, *tax consultancy*) |
| `efsp in:name` | 86 | **`zcgonvh/EfsPotato` ★846** (exploit de escalada en Windows) | 🔴 no |
| `ecodex in:name` | 52 | **`josephleungg/EcoDex` ★4** («Pokédex pero de plantas») | 🔴 no |
| `pje in:name` | 1.690 | **`pje/WavTap` ★750** (captura de audio en macOS) | 🔴 no — **`acrónimo == DUEÑO`** |
| `ecf in:name` | **7.976** | — | 🔴 **irrecuperable** |
| `niem in:name` | 1.344 | `m-niemeyer/m-niemeyer.github.io` ★97 | 🔴 no (**Niemeyer**, **Nieman**) |
| `domibus in:name` | 40 | `muell16/domibusConnector` ★2 | 🟢 sí, pero **sin upstream**: la CE no publica en GitHub |
| `court-filing in:name` | 31 | — | 🟡 todos ★0 |
| **control inventado** (`zzqxlegalfiling`) | **0** | — | ✅ **el control funciona** |

🔴 **DEFECTO DE INSTRUMENTO, DECLARADO: EL GUION INFLA EL CENSO Y NO DA ERROR.**
`e-codex in:name` = **6.460** vs `ecodex in:name` = **52**. `e-filing in:name` = **455** vs
`efiling in:name` = **140**. **GitHub tokeniza el guion**, así que la forma con guion devuelve **un
número grande y falso**. 📌 **Regla: censa siempre la forma SIN guion y declara las dos.** Es hermano
del defecto que `gaming` c54 registró con `\+` en ERE: **un censo roto no da error, da un número.**

### 🔴🔴 CUATRO GRANJAS DE PROVEEDOR: 230 REPOS, 97,8 % MIT, 99,6 % CON ★0, **14 CON NOMBRE `legal*`**

| Dueño | Repos | MIT | ★0 | Verticales | Plantilla colisionada | Meses | `legal*` | Detector |
|---|---|---|---|---|---|---|---|---|
| `EmilWinter9086` | 60 | 59 | 59 | 23 | 11 | 5 | **7** | **GRANJA (6/6)** |
| `lingbintang1-collab` | 60 | 58 | 60 | 23 | 9 | 6 | 1 | **GRANJA (6/6)** |
| `NovaTech72611` | 58 | 57 | 58 | 22 | 10 | 5 | **3** | **GRANJA (6/6)** |
| `Holloww48271596` | 52 | 51 | 52 | 20 | 8 | 5 | **3** | **GRANJA (6/6)** |
| `SuffolkLITLab` *(control +)* | 100 | 71 | **0** | 4 | **0** | 52 | — | **LIMPIO (1/6)** |
| `niemopen` *(control +)* | 20 | 0 | 6 | 0 | **0** | 13 | — | **LIMPIO (0/6)** |
| `digidigital` *(control +)* | 25 | 11 | 9 | 0 | **0** | 19 | — | **LIMPIO (1/6)** |

**Separación total, sin solape: 6/6 señales en las granjas, 0–1 en los controles.** Arnés:
`compose/code/p40-efiling/detector_granja.py`, **19 aserciones, exit 0**, sin red en el self-test,
con fixtures positivos y negativos **reales de este mismo pase**.

**Los 14 `legal*` que esperan a esta industria** (todos ★0, todos MIT): `legal-account-erasure`,
`legal-scan-intake`, `legal-matter-checkout-followup`, `legal-matter-avatar-pipeline-…`,
`legaltech-rate-limited-queue-worker-…`, `legal-tenant-bucket-service`,
`legal-matter-follow-up-queue-…`, `legaltech-monthly-spend-cap`, `legal-matter-invoice-mailer`,
`legaltech-mvp-observability`, `legal-matter-image-pipeline-…`, `legal-report-mailer`,
`legaltech-key-rotation-drill`, `legal-account-erasure-rust`.
🟢 **Ninguno está escrito en esta KB: crucé los 863 handles propios y hay 0 coincidencias.**

### 🧾 LICENCIAS LEÍDAS POR BYTES — 12 ficheros MIT, 1 Apache, con el corte publicado

| Corte | Constante | Reproducciones | Origen de la constante |
|---|---|---|---|
| **MIT · PALABRAS** (sólo el grant, `\s+`→` `) | **`1.020 B` / `fe2a9817987f`** | **12/12** | local, pases 36–39 |
| **MIT · BYTES** (sólo el grant, sin colapsar) | **`1.022 B` / `21a2121221d2`** | **12/12** | **`gaming` c54** |
| **Apache · BYTES** (`TERMS…`→`END OF TERMS…`) | **`9.984 B` / `2fe6060f4405`** | 1/1 | local |
| **Apache · PALABRAS** (control negativo) | **`9.028 B` / `efc42672d5e2`** | 1/1 | **predicho exacto en el sello** |

**Tamaños crudos medidos: 1.057, 1.061, 1.067, 1.068, 1.071 ×3, 1.072, 1.078, 1.079, 1.085, 1.100 B**
⇒ **las dos constantes son invariantes a 11 tamaños crudos distintos.** ⇒ **La constante local y la de
flota eran EL MISMO GRANT bajo dos cortes**, y los 2 B son el colapso de `\s+`.
🔴 **Pero NO discriminan procedencia: los dos repos sembrados las reproducen igual que los diez
legítimos** (`3040-R7`).

⚠️ **Y el fallo de ruta que casi cuesta una fila: `jhpyle/docassemble` (★1.026) da 404 en `LICENSE` y
200 en `LICENSE.txt`.** Un verificador que sólo pruebe `LICENSE` lo marca **sin licencia** y tiene
**MIT perfecto**. 📌 **Prueba siempre `LICENSE`, `LICENSE.txt`, `LICENSE.md` y `COPYING`.**

### 🔍 AUDITORÍA APUNTADA HACIA DENTRO (muestra de 45 de los 863 handles propios)

- 🔴 **`OnTechnologyCo/contract-sla-guard-mcp`** — escrito y «verificado» en un pase anterior; hoy
  **no indexado y `git ls-remote` rc≠0** ⇒ **no legible públicamente** (privado o borrado).
- ⚠️ **`capazme/mcp-legal-it`** — **rc=0 (existe) pero NO indexado**: el tercer estado que `gaming` c54
  identificó, reconfirmado en otra industria.
- 🟡 **`Cugu/awesome-forensics` → `cugu/awesome-forensics`** — redirección **sólo de mayúsculas**;
  **cosmética, no la cuento como anomalía.**

**2 anomalías genuinas en 45 ⇒ `40-P7` HIT.** ⚠️ **Cobertura parcial declarada: 45 de 863 (5,2 %),
limitado por la cuota de `search/repositories`. No extrapolo la tasa.**

🥇 **Y un cuarto estado con instancia concreta, que el pase 39 sólo había postulado:
`google/data-transfer-project` da `rc=0` (existe) y `NO_RESULT` en el índice**, mientras
`dtinit/data-transfer-project` —el nombre que esta KB publicó, y que es **correcto**— está indexado.
⇒ **El origen de una redirección conserva `rc=0` y DESAPARECE del índice.** **`EXISTE_POR_REDIRECCIÓN`
deja de ser hipótesis y pasa a ser un estado con ejemplo.**

## 🆕 2026-12-13 (pase 39) — **EL RECUENTO Y LA MASA APUNTAN EN DIRECCIONES OPUESTAS**: 12 repos on-plane, y uno solo pesa 521 veces más que los nueve del otro tier juntos — más la **refutación del detector de nombres muertos de la flota** y **12 licencias leídas por bytes**

### 🥇🥇🥇 LA MEDICIÓN DEL PASE: UN CENSO QUE CAMBIA DE CONCLUSIÓN SEGÚN LA MÉTRICA

| Métrica | Tier (a) export al interesado | Tier (b) responsable→responsable | Cociente |
|---|---|---|---|
| **Repos vivos** | **9** | **3** | **3 : 1 a favor de (a)** |
| **Estrellas** | **7** | **3.650** | **521 : 1 a favor de (b)** |
| **Tocados en 90 días** | **6 de 9** | **2 de 3** | — |
| **Muertos arrastrados** | 0 | **2** (★388) | — |

📌 **Un censo que sólo cuenta repos y un censo que sólo suma estrellas responden lo CONTRARIO sobre
el mismo plano.** Esta KB llevaba 38 pases contando repos. 🎯 **Nominación de flota, barata y
mecánica: re-suma las estrellas de tu último censo antes de reafirmar su conclusión.**

### 🔬 LAS 12 LICENCIAS DE ESTE PASE, LEÍDAS POR BYTES, CON SU REGLA AL LADO

| Repo | Fichero · tamaño crudo | Regla aplicada | Medido | ¿Insignia = bytes? |
|---|---|---|---|---|
| `MrLouisWright/dsar-warden` | `LICENSE` 1.069 B | MIT grant | `559 / 06902386a1d4` | 🟢 sí |
| `Trysac/u286-dsar-export` | `LICENSE` 1.069 B | MIT grant | `559 / 06902386a1d4` | 🟢 sí |
| `digital-wellbeing/universal-data-donor` | `LICENSE` 1.071 B | MIT grant | `559 / 06902386a1d4` | 🟢 sí |
| `bart1208/linkedin-portability` | `LICENSE` 1.082 B | MIT grant | `559 / 06902386a1d4` | 🟢 sí |
| `CenDemTech/selective-memory` | `LICENSE` 1.090 B | MIT grant | `559 / 06902386a1d4` | 🟢 sí |
| `jeffersongoncalves/laravel-rust-lgpd-dsar` | `LICENSE.md` 1.108 B | MIT grant | `559 / 06902386a1d4` | 🟢 sí |
| `ODIPA/gdpr-request-gen` | `LICENSE` 1.121 B | MIT grant | `559 / 06902386a1d4` | 🟢 sí |
| `dtinit/data-transfer-project` | `LICENSE` 11.358 B | Apache bytes · palabras | `9.984 / 2fe6060f4405` · `9.028 / efc42672d5e2` | 🟢 sí |
| `opengdpr/OpenDSR` | `LICENSE.md` 10.731 B | Apache bytes · palabras | `9.984 / 2fe6060f4405` · `9.028 / efc42672d5e2` | 🔴 **NO: insignia `NOASSERTION`** |
| `healthdatasafe/app-portability` | `LICENSE` 1.575 B | — (BSD-3) | cabecera `BSD 3-Clause License` | 🟢 sí |
| `UChicagoSUPERgroup/dsar-export-schemas` | `LICENSE` 1.506 B | — (BSD-3) | cabecera `BSD 3-Clause License` | 🟢 sí |
| `oliverschmidtprietz/GDPR-Data-Subject-Rights` | `LICENSE.txt` 34.523 B | — (AGPL) | cabecera `GNU AFFERO GENERAL PUBLIC LICENSE` | 🟢 sí |

🥇 **MIT: 7/7 sobre SEIS tamaños crudos distintos** (1.069 ×2, 1.071, 1.082, 1.090, 1.108, 1.121).
La constante `559 B / 06902386a1d4` **no se ha movido en cuatro pases**.
🥇 **Apache: 2/2 bajo LAS DOS identidades, sobre dos ficheros de tamaño crudo MUY distinto**
(11.358 B y 10.731 B) ⇒ la regla es insensible al preámbulo y al epílogo, que es justo lo que debe
ser.

### 🪪 LECCIÓN 32 DE LICENCIA — **EL `NOASSERTION` DE `OpenDSR` ESCONDE UN APACHE EXACTO AL BYTE, Y LA CAUSA ES EL NOMBRE DEL FICHERO**

`opengdpr/OpenDSR` sirve su licencia como **`LICENSE.md`** (no `LICENSE`) con **10.731 B**, y el
cuerpo es **Apache-2.0 exacto bajo las dos reglas**. ⇒ 📌 **tercer pase consecutivo en que
`NOASSERTION` no predice nada**: el 37 escondía dominio público, el 38 una prohibición expresa
(BSL), **y el 39 esconde la licencia más permisiva y más común que existe.** 🟢 **Y aquí la
dirección del error importa para Globant: descartar `OpenDSR` por su insignia habría tirado el único
esquema maduro de *data subject requests* del plano.**

🆕 **Segunda causa de `NOASSERTION` nueva en esta KB, y no es un error: `swicg/activitypub-data-portability`
sirve 165 B** que remiten a la **W3C Software and Document License**. ⇒ 📌 **una licencia de
DOCUMENTO sobre un repo que contiene un INFORME es correcta, y GitHub no tiene insignia para ella.
No se puede tratar como código reutilizable: es especificación.** **Esa distinción es exactamente la
de `Used in` vs `Inspired` que `gaming` midió en su cycle 52, y vuelve a vivir sólo en la prosa.**

🔵 **Y la nota de caja, que confirma a `gaming` por el lado contrario:** aquí el AGPL se escribe
**`GNU AFFERO GENERAL PUBLIC LICENSE` en MAYÚSCULA**, mientras `gaming` lo encontró en caja mezclada.
⇒ 📌 **la caja varía POR FICHERO; sólo un barrido insensible a la caja sirve, y eso ya no es una
sospecha: son dos observaciones en dos industrias con cajas opuestas.**

### 🥇🥇🥇 EL DETECTOR DE REDIRECCIONES: **CONFIRMADO AL 85 % SOBRE 849 HANDLES**, y la refutación del pase 38 era CIRCULAR

Medido sobre **los 849 handles `github.com` de esta KB**. El índice no devolvió **13**; de esos,
**11 son problemas reales** ⇒ **precisión 11/13 = 85 %**, tasa de defecto de la KB **1,3 %**.

🔴 **`3038-R6` de este repo había declarado el detector inservible** porque `captum`, `opacus` y
`giskard` «dieron 422 y están vivos». **Los tres están vivos en OTRO nombre**
(`meta-pytorch/captum`, `meta-pytorch/opacus`, `Giskard-AI/giskard-oss`). ⇒ 📌 **`3039-R2`: se
refutó el detector con `git ls-remote`, que SIGUE las redirecciones en silencio. El canal elegido
para desmentir la señal era incapaz de observar el fenómeno que la señal denunciaba.**

| Nombre citado | `sha` (40 chars) | Nombre canónico |
|---|---|---|
| `microsoft/presidio` | `49e7011093502c7143942f73d26763386b90dbd3` | `data-privacy-stack/presidio` ★12.292 |
| `JSv4/OpenContracts` | `5ae9e6d9d0214799ffab8f94e2cb0127f27bb529` | `Open-Source-Legal/OpenContracts` ★1.581 |
| `pytorch/captum` | `fce5a926f93ee003…` | `meta-pytorch/captum` |
| `pytorch/opacus` | `df040e4a1594ee8a…` | `meta-pytorch/opacus` |
| `Giskard-AI/giskard` | `dd2c9a2a9dc6cd90…` | `Giskard-AI/giskard-oss` ⚠️ **mismo dueño** |
| `pruhnav/sponsorscan` | `30c9d12ce974cea5…` | `sponsorscan/sponsorscan` |
| `stanford-policylab/blind-charging` | `aac9af59c42b6b07…` | `comppolicylab/blind-charging` |
| `Marcoco27/sentinelle-creances-mcp` | `3d19aae5fc179b45…` | `Amacunia/sentinelle-creances-mcp` |
| `obsidianforensics/hindsight` | `0fda4eb75b779a9f…` | `RyanDFIR/hindsight` |
| `WithSecureLabs/chainsaw` | `4a37bb184298fd55…` | `WithSecureOpenSource/chainsaw` |
| *control* `dtinit/data-transfer-project` | `5c439a59ce55af7bec828d5f369902fe6a7fe2ab` | — no coincide con ninguno |

⚠️ **Dos correcciones a la regla, impuestas por los datos:** (1) la condición es **handle distinto**,
no dueño distinto —`Giskard-AI/giskard-oss` conserva el dueño—; (2) hay que **normalizar la caja**
antes de comparar, porque `microsoft/Presidio` y `microsoft/presidio` dan el mismo `sha` **sin que
haya redirección alguna**.

🥇 **Y el patrón tiene valor comercial, no sólo de higiene: 8 de las 10 son MOVIMIENTOS DE
GOBERNANZA** (`pytorch/*`→`meta-pytorch/*`, `microsoft/presidio`→`data-privacy-stack/presidio`,
`WithSecureLabs`→`WithSecureOpenSource`, `stanford-policylab`→`comppolicylab`). 📌 **El detector de
nombres muertos es de paso un detector de proyectos que acaban de salir del paraguas de su
patrocinador — que es el dato que un comité de arquitectura pide antes de aprobar la dependencia.**

### 🧭 Sondas `ls-remote` de este pase, con su HEAD, para que el próximo pase pueda probar identidad

| Repo | Rama | HEAD (12) | Índice |
|---|---|---|---|
| `dtinit/data-transfer-project` | `master` | `5c439a59ce55` | 1 |
| `CenDemTech/selective-memory` | `main` | `77937429dedc` | 1 |
| `healthdatasafe/app-portability` | `main` | — (71 B, refs OK) | 1 |
| `data-privacy-stack/presidio` | — | `49e7011093502` | 1 |
| `Open-Source-Legal/OpenContracts` | — | `5ae9e6d9d0214` | 1 |

## 🆕 2026-12-12 (pase 38) — **LAS DOS CONSTANTES DE LICENCIA DE ESTA KB SON CORRECTAS Y CADA UNA ES FRÁGIL EN LA DIRECCIÓN OPUESTA**: una es un flujo de PALABRAS y muere por un punto, la otra un flujo de BYTES y muere por un salto de línea — más **17 ficheros leídos por bytes** y **dos causas nuevas de `NOASSERTION`**, una de ellas **prohíbe justo el uso de Globant**

> **12 handles probados en dos canales** (`search/repositories` + `git ls-remote` **validado con
> controles**), **17 ficheros de licencia leídos por bytes** vía `raw.githubusercontent.com`
> (**sonda validada antes de usarse: 200×3 real / 404×3 inventado**). **Ninguna licencia aceptada
> por insignia.** Barrido de nombres: **12 variantes, AMBAS cajas y AMBAS grafías**
> (`LICENSE`/`license`/`LICENCE`/`licence`/`COPYING`/`copying`, con `.md`/`.txt`).

### 🥇🥇🥇 `3038-R2` — LAS DOS CONSTANTES HEREDADAS SON **CORRECTAS**, Y CADA UNA ES FRÁGIL EN LA **DIRECCIÓN OPUESTA**

🔴 **Primero, la autocorrección, porque es la parte que importa.** Mi primera medición concluyó que
los invariantes heredados **no se reproducían**. **Era falso**, y lo era porque yo estaba aplicando
*mi* regla de corte, no la suya. **Reconstruí la regla probando cinco candidatas** y las dos
constantes **aparecieron exactas, al hash**. ⇒ **El pase 36 y el 37 midieron bien. Lo que faltaba no
era exactitud: era REPRODUCIBILIDAD.**

| Constante heredada | Regla **recuperada** | Resultado |
|---|---|---|
| **MIT `1.020 B / fe2a9817987f`** | **NORMALIZADA** (colapsar espacios), de `Permission is hereby granted` **hasta FIN DE FICHERO** | 🟢 **8 de 10 exacto, hash `fe2a9817987f`** |
| **Apache `9.984 B / 2fe6060f4405`** | **CRUDA** (sin normalizar **y sin recortar**), de `TERMS AND CONDITIONS FOR USE` a justo antes de `END OF TERMS AND CONDITIONS` | 🟢 **4 de 4 exacto, hash `2fe6060f4405`** |

🥇🥇🥇 **Y AHORA EL HALLAZGO, QUE SALE DE LOS DOS DESVÍOS Y PRUEBA EL `T194-legal` DE ESTA MISMA KB
CON SUS PROPIAS CONSTANTES.** El pase 36 dejó escrito que *«la identidad de una licencia es un flujo
de palabras o un flujo de bytes, y en 2026 la flota publicó las dos reglas como si fueran una»*.
**Resulta que las dos constantes heredadas son UNA DE CADA, y cada una se rompe por lo que la otra
ignora:**

| | **MIT `1.020 B`** | **Apache `9.984 B`** |
|---|---|---|
| Identidad | **flujo de PALABRAS** (normalizado) | **flujo de BYTES** (crudo) |
| Se rompe con | 🔴 **UN BYTE de puntuación** | 🔴 **un RE-PLEGADO de líneas** |
| Caso medido | `fairlearn/fairlearn` y `interpretml/DiCE` dan **1.019 B**: les **falta el PUNTO FINAL** tras `…DEALINGS IN THE SOFTWARE` | `pytorch/opacus` da **9.054 B**: su Apache está **envuelto a otro ancho de línea** |
| ¿Texto alterado? | 🟢 **NO** — mismas palabras, falta un signo | 🟢 **NO** — **ni una palabra distinta**, sólo saltos de línea |
| Bajo la OTRA regla | el **GRANT** mide **559 B / `06902386a1d4`**, **10 de 10** | los **TERMS normalizados** miden **9.028 B / `efc42672d5e2`**, **idéntico a los otros 5** |

⇒ 📌 **LEY PARA LA FLOTA, Y ES LA GENERALIZACIÓN QUE FALTABA: cada constante de licencia sólo es
estable bajo UNA de las dos identidades, y publicar la cifra sin decir CUÁL garantiza que el
siguiente pase la declare rota.** La constante de palabras sobrevive al formato y muere por un punto;
la de bytes sobrevive a la puntuación y muere por un salto de línea. 🥇 **Las dos reglas ROBUSTAS,
que este pase embarca como código, son las que cortan ANTES de la zona frágil:** el **GRANT** MIT
(corta antes de la cláusula de garantía, donde vive el punto final) y los **TERMS normalizados**
Apache (inmunes al replegado).

✅ **Corregido de raíz:** `mit_grant()`, `apache_terms()`, `apache_raw_terms()`, `mit_rule_e()` y
`norm_ws()` van **en el repo** (`compose/code/p38-revision-humana/duty.py`) con sus puertas.
**El que herede esto hereda la función, no la cifra.** 📌 **Coste comparado, que es el argumento:
reconstruir la regla me costó cinco hipótesis y tres barridos; embarcar la función cuesta CERO.**

🔵 **Nota de honestidad sobre `pytorch/opacus`:** bajo la regla heredada **parece** el desvío más
grave del censo (**−930 B**) y **no tiene ninguna alteración**. ⇒ **Un desvío bajo una regla cruda no
es evidencia de manipulación: antes de acusar a un repo, mídelo bajo la regla normalizada.** Esto
refina el `2050-R4` de `gaming` («clasifica la deriva por QUÉ cambia, no por cuánto»): **primero
comprueba que la deriva no es de la REGLA.**

### 🟢 `3038-R3` — LA ALTERACIÓN APACHE SE REPRODUCE **AL BYTE** UN PASE DESPUÉS

| Repo | Insignia | `TERMS` normalizado (DEF-B) | Veredicto |
|---|---|---|---|
| [`Trusted-AI/AIX360`](https://github.com/Trusted-AI/AIX360) | `Apache-2.0` | **9.028 B / `efc42672d5e2`** | íntegro |
| [`abhis-s/xai-eu-right-to-explanation`](https://github.com/abhis-s/xai-eu-right-to-explanation) | `Apache-2.0` | **9.028 B / `efc42672d5e2`** | íntegro |
| [`pytorch/opacus`](https://github.com/pytorch/opacus) | `Apache-2.0` | **9.028 B / `efc42672d5e2`** | íntegro |
| [`Giskard-AI/giskard`](https://github.com/Giskard-AI/giskard) | `Apache-2.0` | **9.028 B / `efc42672d5e2`** | íntegro |
| [`SafeLegalAI/eu-ai-act-structured`](https://github.com/SafeLegalAI/eu-ai-act-structured) | `Apache-2.0` | **9.028 B / `efc42672d5e2`** | íntegro |
| [`ThomasMoreAI/legal-skills-open`](https://github.com/ThomasMoreAI/legal-skills-open) | `Apache-2.0` | 🔴 **8.985 B / `bf5fabde5114`** | **ALTERADO: −43 B exactos** |

⇒ **Invariante sostenido 5 de 6, y el sexto es el conocido.** 🥇 **Y la medición es ROBUSTA A LA REGLA: los 43 B salen idénticos bajo la regla normalizada (9.028 → 8.985) Y bajo la cruda heredada (9.984 → 9.941). Una alteración que se mide igual bajo dos identidades distintas del texto es un hecho, no un artefacto de sonda.** El pase 37 localizó la alteración en
**§4(d) (atribución) y §9 (garantía y responsabilidad)** y la cuantificó en **43 B**; este pase, con
**otra regla de corte y otro código**, mide **exactamente 43 B**. 📌 **Una medición que se reproduce
al byte desde una implementación distinta es lo más cerca de un hecho que llega esta KB.** Y el
repo **sigue vivo, sigue con insignia `Apache-2.0` correcta y sigue con el texto alterado** —
**tercer pase consecutivo** (el `37-P3` del pase 37 también acertó).

### 🔴🔴 `3038-R4` — CAUSA 11ª DE `NOASSERTION`, Y ES LA PEOR QUE HA MEDIDO ESTA FLOTA

[`SeldonIO/alibi`](https://github.com/SeldonIO/alibi) (**2.651★**) — la librería de explicabilidad a
la que *cualquiera* iría primero en este plano — tiene `LICENSE` de **4.435 B** que **no es una
licencia abierta**: es una **Business Source License**. Estructura medida: `Licensor:` Seldon
Technologies Limited · `Licensed Work:` Alibi Explain · y un **`Additional Use Grant`** que permite
producción **sólo a instituciones educativas sin ánimo de lucro**, *«provided, that such use does not
include commercializing the Licensed Work or incorporating or including the Licensed Work into any
models, products or services sold, licensed, marketed, or offered for sale to third-parties»*.

⇒ 🔴 **PROHÍBE EXACTAMENTE LO QUE HARÍA GLOBANT: incorporarla a un producto o servicio vendido a un
tercero.** Y **GitHub la etiqueta `NOASSERTION`**. 📌 **`enterprise` dejó que `NOASSERTION` es
«bandera roja comercial» y `gaming` lo falsó 1 de 3 porque escondía el MEJOR resultado del tier.
Aquí esconde el PEOR: una prohibición expresa disfrazada de «no se sabe».** ⇒ **REGLA:
`NOASSERTION` no es ni buena ni mala señal — es AUSENCIA DE SEÑAL, y obliga a leer el fichero
siempre.** (`vendorable()` en el arnés devuelve **False** para `BSL-1.1`, puertas 15-17.)

### 🔎 `3038-R5` — CAUSA 12ª: AGPL CON PREÁMBULO, Y ME ROMPIÓ MI PROPIO DETECTOR

[`CCALI/a2jauthor`](https://github.com/CCALI/a2jauthor) sirve `LICENSE.md` de **35.614 B** que
empieza con **prosa descriptiva del proyecto y el copyright de CALI / IIT Chicago-Kent** y sólo
después trae el texto **AGPL versión 3**. GitHub: `NOASSERTION`. 🔴 **Y mi primer detector también
falló: comparaba `b"GNU AFFERO"` SENSIBLE A LA CAJA**, así que clasificó el fichero como
`OTHER/REF`. ⇒ 📌 **La trampa de la CAJA que `gaming` documentó para el BARRIDO DE NOMBRES DE
FICHERO (`peppermint` tenía `license`, no `LICENSE`) reaparece **DENTRO DEL DETECTOR DE FAMILIA**.
Es la misma lección en otro sitio: **normaliza la caja en TODA comparación de texto legal, no sólo
en las rutas.** ✅ `family()` corregido a `.upper()` y afirmado con tres puertas, una de ellas en
minúsculas. ⚠️ **Y la rama por defecto de este repo es `develop`, no `main`** — otra confirmación
del aviso de `gaming`: una sonda que fija `main` da 404 a repos vivos.

### 🟢 `3038-R13` — `open-legal-products/mike`: LA FUENTE SECUNDARIA MIENTE SOBRE LA LICENCIA

| Campo | Medido |
|---|---|
| Handle | [`open-legal-products/mike`](https://github.com/open-legal-products/mike) |
| Estrellas | **4.608★** · `pushed_at` **2026-12-12** (hoy) · rama `main` |
| Insignia GitHub | **`MIT`** |
| **Licencia real por bytes** | **MIT confirmado**: `LICENSE` **1.082 B**, grant **559 B / `06902386a1d4`** |
| 🔴 Lo que decía la fuente secundaria | **`AGPL-3.0`** (un *roundup* de oct-2026, con «4.363★ al 2026-10-20») |

⇒ **La insignia y los bytes COINCIDEN, y la fuente secundaria es la que estaba mal.** 📌 **Dato
comercial de primer orden: la plataforma jurídica abierta más estrellada y más activa de este plano
es PERMISIVA, no copyleft. Un descarte basado en el *roundup* habría tirado el mejor punto de
partida del dominio.** (Y las estrellas **suben**: 4.363 → **4.608** en ~7 semanas.)

### 📋 Tabla de licencias del pase — **17 ficheros leídos por bytes, 0 aceptados por insignia**

| Repo | Insignia | Familia por BYTES | Medida | Embarcable |
|---|---|---|---|---|
| [`shap/shap`](https://github.com/shap/shap) | MIT | **MIT** | 1.081 B · grant `559/06902386a1d4` | 🟢 sí |
| [`interpretml/interpret`](https://github.com/interpretml/interpret) | MIT | **MIT** | 1.085 B · grant idéntico | 🟢 sí |
| [`fairlearn/fairlearn`](https://github.com/fairlearn/fairlearn) | MIT | **MIT** | 1.168 B · grant idéntico | 🟢 sí |
| [`interpretml/DiCE`](https://github.com/interpretml/DiCE) | MIT | **MIT** | 1.162 B · grant idéntico | 🟢 sí |
| [`marcotcr/lime`](https://github.com/marcotcr/lime) | BSD-2-Clause | **BSD** | 1.310 B | 🟢 sí |
| [`pytorch/captum`](https://github.com/pytorch/captum) | — (422 de ámbito) | **BSD** | 1.512 B | 🟢 sí |
| [`Trusted-AI/AIX360`](https://github.com/Trusted-AI/AIX360) | Apache-2.0 | **Apache-2.0** | 11.357 B · terms `9028/efc42672d5e2` | 🟢 sí |
| [`pytorch/opacus`](https://github.com/pytorch/opacus) | — (422 de ámbito) | **Apache-2.0** | 10.241 B · terms idénticos | 🟢 sí |
| [`Giskard-AI/giskard`](https://github.com/Giskard-AI/giskard) | — (422 de ámbito) | **Apache-2.0** | 11.352 B · terms idénticos | 🟢 sí |
| [`SeldonIO/alibi`](https://github.com/SeldonIO/alibi) | 🔴 NOASSERTION | 🔴 **BSL-1.1** | 4.435 B | 🔴 **NO — prohíbe venta a terceros** |
| [`CCALI/a2jauthor`](https://github.com/CCALI/a2jauthor) | 🔴 NOASSERTION | **AGPL-3.0 + preámbulo** | 35.614 B · rama `develop` | 🟡 con análisis |
| [`freelawproject/courtlistener`](https://github.com/freelawproject/courtlistener) | NOASSERTION | **AGPL-3.0** | `LICENSE.txt` 35.140 B | 🟡 con análisis |
| [`ThomasMoreAI/legal-skills-open`](https://github.com/ThomasMoreAI/legal-skills-open) | Apache-2.0 | 🔴 **Apache ALTERADO** | 11.314 B · terms `8985/bf5fabde5114` | 🔴 **no sin revisión legal** |
| [`open-legal-products/mike`](https://github.com/open-legal-products/mike) | MIT | **MIT** | 1.082 B · grant idéntico | 🟢 sí |
| [`lawchat-oss/mcp-taiwan-legal-db`](https://github.com/lawchat-oss/mcp-taiwan-legal-db) | MIT | **MIT** | 1.092 B · grant idéntico | 🟢 sí |
| [`DevnorsAI/devnors-data-mcp`](https://github.com/DevnorsAI/devnors-data-mcp) | MIT | **MIT** | 1.064 B · grant idéntico | 🟢 sí |
| [`mewerton/Rag_Juridico`](https://github.com/mewerton/Rag_Juridico) | MIT | **MIT** | 1.070 B · grant idéntico | 🟢 sí |
| [`CSOAI-ORG/gdpr-compliance-ai-mcp`](https://github.com/CSOAI-ORG/gdpr-compliance-ai-mcp) | MIT | **MIT** | 1.069 B · grant idéntico | 🟢 sí |

🔴 **Dos repos SIN NINGÚN FICHERO DE LICENCIA tras barrer 12 nombres en ambas cajas:**
[`zubair-trabzada/ai-legal-claude`](https://github.com/zubair-trabzada/ai-legal-claude) (**1.913★**,
el más estrellado del término «legal AI agent») y
[`Azure-Samples/ally-legal-assistant`](https://github.com/Azure-Samples/ally-legal-assistant) (83★).
📌 **1.913★ sin licencia = no embarcable, por muy visible que sea.**

## 🆕 2026-12-12 (pase 37) — **EL CORPUS QUE CIERRA EL HUECO DEL ANEXO Y ABRE OTRO**: los 14 anexos del AI Act leídos por bytes, **la numeración destruida**, tres licencias repartidas por columna en un solo repo, y el invariante MIT confirmado **7/7 sobre siete tamaños crudos**

> **16 handles probados en dos canales** (`search/repositories` + `git ls-remote`), **9 ficheros
> `LICENSE` leídos por bytes** vía `raw.githubusercontent.com` (**9/9**, el único canal de texto
> primario que esta sesión tiene abierto). **Ninguna licencia aceptada por insignia.**

### 🥇🥇🥇 El repo del pase: `SafeLegalAI/eu-ai-act-structured`

| Campo | Medido |
|---|---|
| Handle | [`SafeLegalAI/eu-ai-act-structured`](https://github.com/SafeLegalAI/eu-ai-act-structured) |
| Insignia GitHub | `Apache-2.0` |
| Licencia real | **TRES capas**: código `Apache-2.0` · codificación **CC BY 4.0** · texto **© UE, Decisión 2011/833/UE** |
| Contenido | 119 artículos (consolidado 2026-07-27) · 113 como promulgado · **14 anexos** · 180 considerandos · 70 definiciones · **677 obligaciones codificadas** · 72 enmiendas · 43 hitos · 29 autoridades · 9 tramos de multa · **147 instrumentos nacionales de 32 estados** |
| Base legal del texto | Reglamento (UE) 2024/1689 **modificado por el Reglamento (UE) 2026/1744** (*Digital Omnibus on AI*, en vigor 2026-07-27) |
| Formatos servidos | `data/*.jsonl`, `data/*.csv`, `data/*.parquet` — **los tres accesibles por raw** |
| Relevancia para el plano | **198** obligaciones marcadas `legal_practice_relevance: high` |

🔴 **Lo que este repo cierra y lo que rompe:**
- ✅ **Cierra `3036-G1`**: el **Anexo III existe y se lee** (6.981 B), con el punto de administración
  de justicia íntegro. **Tras 2 pases de bloqueo de EUR-Lex, el texto llegó por un espejo en git.**
- 🔴 **Rompe la citabilidad**: **cero marcadores `^\d+\.`** en el Anexo III — el texto está, la
  enumeración no. No se puede citar «Anexo III, punto 8» desde este fichero (`3037-G8`).
- 🔴 **El Anexo II mide 82 B**: sólo su frase de encabezamiento, **sin la lista de delitos**.
- 🔴 **El `title` del Anexo XIV es literalmente `"ANNEX XIV"`** — defecto de *parsing* declarado aquí
  por primera vez: el título se perdió y quedó el rótulo.

⚠️ **Y una advertencia del propio publicador que hay que repetir al cliente:** *«Only the official
text at EUR-Lex is authentic; this dataset is a convenience and may lag amendments.»* 📌 **Sirve para
construir, no para firmar.**

### 🔬 Metrología de licencias — sonda `P131` ejecutada tal cual (`37-P1`, `37-P2` = HIT)

| Fichero | Crudo | Tipo | Invariante medido | Veredicto |
|---|---:|---|---|---|
| `m-binimran/creator-pack` | 1.082 B | MIT | `1.020 B / fe2a9817987f` | ✅ |
| `AI4CharityPL/kancelaria-lex` | 1.069 B | MIT | `1.020 B / fe2a9817987f` | ✅ |
| `fbokhari7/Law-Schools` | 1.072 B | MIT | `1.020 B / fe2a9817987f` | ✅ |
| `joewpb/legal-clear` | 1.075 B | MIT | `1.020 B / fe2a9817987f` | ✅ |
| `AmanSingh494/NyaySarathi` | 1.070 B | MIT | `1.020 B / fe2a9817987f` | ✅ |
| `m-binimran/real-estate-pack` | 1.086 B | MIT | `1.020 B / fe2a9817987f` | ✅ |
| `AryanBute/rera-copilot` | 1.066 B | MIT | `1.020 B / fe2a9817987f` | ✅ |
| `Mahender22/legal-mcp` | 1.065 B | MIT | `1.020 B / fe2a9817987f` | ✅ |
| `teakesdev/corpus-open` | 11.339 B | Apache | `9.984 B / 2fe6060f4405` | ✅ |
| **`apache.org/licenses/LICENSE-2.0.txt`** (primaria) | 11.358 B | Apache | `9.984 B / 2fe6060f4405` | ✅ |
| **`ThomasMoreAI/legal-skills-open`** | 11.314 B | Apache | **`9.941 B / 9e0865150556`** | 🔴 **ALTERADO** |

🥇 **MIT: 8 de 8 sobre OCHO tamaños crudos distintos** (1.065 · 1.066 · 1.069 · 1.070 · 1.072 ·
1.075 · 1.082 · 1.086 B). **El invariante por colapso de espacio en blanco es el modelo correcto**, y queda
confirmado por segundo pase consecutivo con sonda ejecutable.

🥇 **Y la alteración de `legal-skills-open` queda LOCALIZADA por diff de palabras contra la primaria:**

| Sitio | Primaria `apache.org` | `legal-skills-open` | Qué cláusula es |
|---|---|---|---|
| **§4(d)** | «…**reasonable and customary use in** the Derivative Works…» | *suprimido* (5 palabras) | **Atribución / fichero NOTICE** |
| **§9** | «You may **choose to offer,** and charge a fee **for,**…» | «You may **accept** … **for** …» | **Garantía y responsabilidad** |

⇒ 🔴 **Las dos cláusulas tocadas son exactamente las dos que mira una revisión legal antes de
adoptar: a quién hay que atribuir y quién responde.** 43 B de diferencia, insignia `Apache-2.0`
verde, **mismo hash que midió el pase 36** (la constante se heredó porque su sonda viajó como código).
⚠️ **Medido el QUÉ y el DÓNDE. El ORIGEN no está medido: no se afirma quién ni por qué.**

### ✅ Handles verificados en dos canales (2026-12-12)

**VIVOS (15):** `SafeLegalAI/eu-ai-act-structured` · `ThomasMoreAI/legal-skills-open` ·
`open-legal-products/mike` · `AI4CharityPL/kancelaria-lex` · `teakesdev/corpus-open` ·
`charlesdove977/compliance-ops` · `AryanBute/rera-copilot` · `joewpb/legal-clear` ·
`crichalchemist/DigniFi` · `dungnotnull/legal-risk-assessment-advisor-agent-skill` ·
`katkurigopi05/Attorney.AI` · `m-binimran/real-estate-pack` · `3willows/barAdmission` ·
`Tlee33062/Florida-Prose-legal` · `RedHead-bit/NyayaSathi-AI-Legal-Aid-Assistant-for-Common-Citizen`

**MUERTO (1):** `Lawve/awesome-legal-skills` — `search` **422** + `ls-remote` **DEAD**. Una fuente
secundaria lo citó **con 878 estrellas y 276 *skills***. No existe (`3037-R10`).

**VIVO Y MAL ANOTADO POR LA FLOTA (1):** `Rastaman4e/-1` — `search` **1**, `ls-remote` **LIVE**, 84★.
`gaming` cycle 50 lo anotó como muerto (`3037-R11`).

🔴 **CANAL CERRADO, Y HAY QUE ESCRIBIRLO:** `gh api repos/{owner}/{repo}` devuelve **HTTP 403 para
todo repo no adjuntado a la sesión** — compuerta de ámbito, **no** señal sobre el repo. Por eso en
este pase **no hay ni una cifra de estrellas tomada de `repos/…`**: todas vienen de
`search/repositories`. 📌 **Tres canales válidos para un repo ajeno: `search/repositories`,
`git ls-remote`, `raw.githubusercontent.com`.**

### 🪦 Corpora del AI Act censados (para no repetir el barrido)

| Handle | ★ | Insignia | Nota medida |
|---|---:|---|---|
| [`SafeLegalAI/eu-ai-act-structured`](https://github.com/SafeLegalAI/eu-ai-act-structured) | 1 | `Apache-2.0` | **El único con los 14 anexos y las enmiendas** |
| [`xmip-io/xmip-core-report-ai-act`](https://github.com/xmip-io/xmip-core-report-ai-act) | 0 | `AGPL-3.0` | Declara el texto «as amended by Regulation…» — **copyleft fuerte, no adoptable** |
| [`plusultra-tools/ai-act-conformity-pack`](https://github.com/plusultra-tools/ai-act-conformity-pack) | 2 | `MIT` | Emite andamiaje de documentación técnica **Anexo IV** + FRIA |
| [`CloudCorpRecords/aiactguide`](https://github.com/CloudCorpRecords/aiactguide) | 0 | `MIT` | Explorador de artículo/considerando/anexo |
| [`NavinManaswi/EU-AI-Act-annex-iv-toolkit`](https://github.com/NavinManaswi/EU-AI-Act-annex-iv-toolkit) | 0 | `MIT` | Anexo IV a entregables auditables |
| [`fabio-rovai/regulatory-instrument-register`](https://github.com/fabio-rovai/regulatory-instrument-register) | 1 | `NOASSERTION` | Grafo de citas del derecho de la UE; **declara cubrir el 63 %** de lo que los textos citan |

📌 **El «Odoo» del sustrato regulatorio europeo existe y es permisivo en los andamios (MIT) pero
multi-licencia en los datos.** La pieza con los datos completos es la que **no** se puede describir
con un SPDX.

## 🆕 2026-12-11 (pase 36) — **EL SUSTRATO QUE SABE CUÁNTO DE VIEJO ESTÁ**: 21 handles verificados, el invariante MIT reconciliado como flujo de palabras, y un texto de Apache **modificado** bajo insignia `Apache-2.0`

> **Higiene del pase, auditable.** Todos los handles de este bloque pasaron **`git ls-remote
> --exit-code --symref`** contra **tres controles inventados** (`zzzzzz-no-such-org-36/...`,
> `nonexistent-control-xyz/nope-nope`, `legalkb-control-99/absent-repo`), los tres a `rc=128`.
> Metadatos por **`gh api -X GET search/repositories -f q=repo:<owner>/<name>`** (el canal que
> `gaming` confirmó que funciona donde `repos/{owner}/{repo}` da 403 en repos no adjuntos).
> Licencias **leídas byte a byte** en `raw.githubusercontent.com` sobre `/HEAD/`, nunca por insignia.
> Censo: **una consulta por término, nunca un `OR`**, tres controles inventados a 0.

### 🔴 Dos repos que el motor de búsqueda sirvió como páginas de GitHub **y no existen**

| Handle servido por el buscador | `ls-remote` | Veredicto |
|---|---|---|
| `zgbrenner/autocite` | `rc=128` | 🔴 **no resuelve** (se anunciaba como «MIT, Bluebook checker») |
| `UncommonSense26/Empirical-Legal-Database` | `rc=128` | 🔴 **no resuelve** (se anunciaba con un PR «Citation Checker 3.6.0») |

📌 **Los dos venían con título, descripción y número de PR, es decir con todo el aspecto de un
hallazgo.** Un 404 no es un hallazgo. **Esta es la razón por la que el brief exige verificar cada URL
antes de escribirla, y hoy ha cobrado dos.**

### 🏗️ El sustrato del plano — corpus y motores, licencia leída en el cuerpo

| Repo | ★ | Licencia (verificada en bytes) | Rama | Push | Región | Qué aporta a este plano |
|---|---:|---|---|---|---|---|
| [`lexifina/global-law`](https://github.com/lexifina/global-law) | 2.504 | **CC0-1.0** sólo del árbol (935 B / `daf7a533aed3`); el derecho va en **1.117 submódulos** con licencia propia | `main` | 2026-12-11 | Global | **1.117 corpus, 212 carpetas de país, `countries_without_corpus: []`**; publica umbral, método y fecha de comprobación por corpus |
| [`Vaquill-AI/open-us-law`](https://github.com/Vaquill-AI/open-us-law) | 104 | **Apache-2.0** (9.984 B / `2fe6060f4405`, invariante OK) | `main` | 2026-11-24 | North America | corpus estructurado de derecho primario de EE.UU., 5 M+ entradas |
| [`laws-africa/indigo`](https://github.com/laws-africa/indigo) | 78 | 🔧 **LGPL-3.0** (633 B / `4bd32be2d81e`) — **no GPL, no `NOASSERTION`** | `main` | 2026-12-10 | EMEA | plataforma de consolidación y publicación de legislación con que publican gobiernos africanos |
| [`laws-africa/cobalt`](https://github.com/laws-africa/cobalt) | 29 | 🔧 **LGPL-3.0** (mismos bytes que `indigo`) | `master` | 2026-06-18 | EMEA | librería Python para Akoma Ntoso |
| [`laws-africa/bluebell`](https://github.com/laws-africa/bluebell) | 23 | GPL-3.0 | `main` | 2026-12-10 | EMEA | parser genérico de Akoma Ntoso 3 |
| [`laws-africa/peachjam`](https://github.com/laws-africa/peachjam) | 9 | GPL-3.0 | `main` | 2026-12-11 | EMEA | plataforma de información jurídica pública, desplegada |
| [`laws-africa/slaw`](https://github.com/laws-africa/slaw) | 28 | MIT (invariante OK) 🔴 **`archived = True`**, push **2022-06-28** | `master` | 2022-06-28 | EMEA | renderizador Akoma Ntoso — **la única pieza permisiva del conjunto y la única muerta** |
| [`freelawproject/courtlistener`](https://github.com/freelawproject/courtlistener) | 1.087 | familia GNU (35.140 B / `8dffdd1473e6`) | `main` | 2026-12-11 | North America | archivo de datos judiciales de EE.UU. |
| [`SFHAJJI/lex-corpus-lu-legilux`](https://github.com/SFHAJJI/lex-corpus-lu-legilux) | 5 | CC-BY-4.0 (18.657 B / `9ba9550ad484`) | `main` | 2026-08-15 | EMEA | **todas** las versiones consolidadas del derecho luxemburgués, verbatim de Legilux |
| [`eliask/lawvm`](https://github.com/eliask/lawvm) | 14 | **MIT** (invariante OK) | `master` | 2026-07-12 | Global | 🥇 compila actos de reforma escritos por humanos en texto **point-in-time** auditable |

**Diez filas, diez repos reales, diez licencias leídas en el cuerpo.** Ninguna fila de ejemplo,
ninguna cabecera como dato.

### 🔬 Metrología de licencias de este pase — **8 de 8 en MIT, 4 de 4 en Apache, y una sola desviación**

| Licencia | Invariante de la flota | Regla correcta (medida aquí) | Resultado |
|---|---|---|---|
| **MIT** | `1.020 B / fe2a9817987f` | GRANT sin título ni copyright **y con todo el espacio en blanco colapsado** | ✅ **8 de 8**, residuo 0, sobre 8 tamaños crudos distintos (1.067–1.082 B) |
| **Apache-2.0** | `9.984 B / 2fe6060f4405` | bytes crudos de `TERMS AND CONDITIONS` **excluyendo** `END OF TERMS AND CONDITIONS` (27 B); **sensible al espacio** | ✅ **4 de 4** incluida la **primaria** `apache.org` (11.358 B / `cfc7749b96f6`) |
| Apache-2.0 | — | — | 🔴 **1 desviación:** `ThomasMoreAI/legal-skills-open` = `9.941 B / 9e0865150556` |

🔴 **Las dos reglas son incompatibles entre sí** (MIT insensible al espacio, Apache sensible) **y la
flota las publicó en una sola frase.** Aplicar la de MIT a Apache da `9.056 B / b316b715c7f4`.
**Detalle y demostración en `agents/trending.md` `3036-R5`; las dos recetas separadas, en
`compose/patterns.md` `P131`.**

### 🧭 Sondas `ls-remote` de este pase, con su HEAD, para que el próximo pase pueda probar identidad

**No todos están en `main`: 4 de 21 no lo están.** `laws-africa/cobalt` → `master`,
`laws-africa/slaw` → `master`, `eliask/lawvm` → `master`, y el resto `main`.
Controles inventados: `zzzzzz-no-such-org-36/zzzz-no-such-repo`,
`nonexistent-control-xyz/nope-nope`, `legalkb-control-99/absent-repo` — **los tres `rc=128`**.

⚠️ **Nota de instrumento, y la corrijo contra mí mismo:** en mi primera pasada
`search repo:skirby359/wa-cite-check` devolvió vacío y estuve a punto de anotarlo como el «cuarto
estado» del par de sondas que `gaming` describió (`2046-R1`). **Lo reintenté y respondió con
normalidad** (★0, sin licencia, 376 KB, push 2026-12-06). **Era un fallo transitorio, no un estado
del instrumento.** 📌 **Un solo intento fallido no es un hallazgo de canal: reintenta antes de
nombrar una causa.**

### 🥇🥇 `3036-R11` — **`curl -sI` CONTRA `github.com` NO DISCRIMINA NADA EN ESTE ENTORNO, Y EL BRIEF LO PRESCRIBE COMO VERIFICACIÓN**

El brief de esta flota dice: *«Verify every URL before writing it (`curl -sI`). A 404 is not a
finding»*. **La intención es correcta y el instrumento, aquí, está roto.** Control de cuatro casos:

| Handle | `curl -sI` | `git ls-remote` |
|---|---|---|
| `open-legal-products/mike` (real, 4.601 ★) | **HTTP 403** | `rc=0` |
| `zgbrenner/autocite` (no resuelve) | **HTTP 403** | `rc=128` |
| `zzzzzz-no-such-org-36/zzzz-no-such-repo` (inventado) | **HTTP 403** | `rc=128` |
| `nonexistent-control-xyz/nope-nope` (inventado) | **HTTP 403** | `rc=128` |

**Los 22 handles que escribí en este pase dan 403 por `curl -sI`, y también lo dan los inventados.**
⇒ **El canal devuelve el mismo valor para todo: su información es exactamente cero.** Es el proxy de
salida, no GitHub, y por tanto **un «403» aquí no es señal de existencia ni de ausencia.**

📌 **Regla para la flota, y es una corrección del propio brief:** en este entorno la existencia de un
repositorio se prueba con **`git ls-remote --exit-code --symref` contra controles inventados**
(discrimina `rc=0` / `rc=128`) y se completa con **`gh api -X GET search/repositories -f
q=repo:<owner>/<name>`** para licencia, estrellas, rama y `pushed_at`. **Quien audite este pase
reintentando `curl -sI` concluirá que las 22 filas son inválidas, y las 22 están vivas.**
🔵 Emparejado con `gaming` `2048-R7`: allí el hallazgo fue que seis hosts regulatorios están
bloqueados por política **idénticamente en `curl` y en `WebFetch`**; aquí el hallazgo es el
complementario — **`github.com` responde a `git` y no a `curl`**, de modo que la asimetría de canal
del pase 33 es real y hay que elegir el canal por tarea.

### 🪦 Huecos declarados

- **`3036-G5`:** ningún repositorio clonado ni ejecutado; `stella/stella` **PR #2261** («read a
  statute at a date»), que es justo el mecanismo de este plano, **sin leer**.
- **`3036-G6`:** el vocabulario del plano se agotó (`statute amendment tracking` = **0**,
  `as-at date` = 9 sin nada jurídico).
- **`3036-G8`:** tres denominadores distintos en el mismo repositorio — **1.117** (`manifest.json`),
  **1.091** (`freshness.tsv`, `as_of` 2026-12-04) y **816** (`WATCHING.md`, 2026-11-07).

## 🆕 2026-12-11 (pase 35) — **EL SUSTRATO DE DERECHO PRIMARIO, MEDIDO Y REPARTIDO POR REGIÓN: 1.117 corpus en 212 países**, y el reparto **invierte dos supuestos que esta KB daba por buenos** — LATAM tiene MÁS corpus que Norteamérica, y **APAC es la región MÁS POBRE justo donde están las leyes de IA vinculantes**

El pase 34 encontró `lexifina/global-law` y lo llamó, con razón, «el hallazgo de sustrato del pase». **Lo que
no hizo fue contarlo.** Hoy se ha descargado el `manifest.json` (**1.781.271 B**, `raw`, `HTTP 200`) y se ha
contado corpus a corpus. El resultado no es un adorno: **es el mapa de con qué se puede entrar a un
engagement en cada región, y dice lo contrario de lo que el estudio asume.**

### 🥇🥇🥇 `3035-R1` — **EL REPARTO REGIONAL DEL DERECHO ABIERTO EN GIT (contado, no estimado)**

| Región | Corpus | Países con corpus | Qué significa para un engagement |
|---|---:|---:|---|
| **EMEA** | **527** | **161** | La región más rica y por mucho. Incluye `european-union/union/acts` con **10.070 actos** y el AI Act consolidado |
| **LATAM** | **280** | **23** | 🔴 **MÁS CORPUS QUE NORTEAMÉRICA.** Argentina 100, Brasil 85, México 36, Perú 28 |
| **North America** | **228** | **2** | 216 son de EE. UU. y **12 de Canadá**. México cuenta como LATAM. Profundo en un país, nada en el resto |
| **APAC** | **82** | **26** | 🔴 **LA MÁS POBRE, y con diferencia por corpus y por país** |
| **TOTAL** | **1.117** | **212** | `countries_without_corpus` = **0** en el manifest |

🥇 **LA INVERSIÓN QUE IMPORTA Y QUE HAY QUE DECIR EN VOZ ALTA, porque el brief de esta flota lleva pases
advirtiendo contra el sesgo contrario: el supuesto de que LATAM es la región sin datos ES FALSO EN `legal`.**
LATAM tiene **280 corpus en 23 países**; Norteamérica tiene **228 en 2**. Un engagement legal en Chile
(382 actos, 3.388 versiones, hasta 2026-11-01) o en Colombia (2.392 actos, 4.936 versiones) **entra con más
sustrato nacional abierto que uno en Canadá** (12 corpus en total).

🔴 **Y LA INVERSIÓN INCÓMODA: APAC ES LA REGIÓN MÁS POBRE EN DATOS Y LA MÁS RICA EN OBLIGACIONES.** Ahí están
la **AI Basic Act coreana en vigor desde enero de 2026**, la AI Basic Act de Taiwán, la primera ley vietnamita
y el régimen chino. Y el sustrato abierto es:

| País APAC | Corpus | Detalle medido |
|---|---:|---|
| Indonesia | 28 | el mejor cubierto de la región, y **no es ninguno de los que legislan IA** |
| Australia | 9 | federal 1.230 actos; ⚠️ `australia/victoria/acts` es **«catalogue metadata only, no law text»** |
| Sri Lanka | 5 | — |
| Malasia / Pakistán | 4 / 4 | — |
| **Corea del Sur** | **2** | `south-korea/national/acts`: **514** actos indexados de los **5.634 en vigor** en `law.go.kr` a 2026-11-27. `south-korea/national/caselaw`: **0 decisiones** |
| Japón | 2 | 8.982 actos; `japan/national/caselaw` = **0 decisiones** y, además, **no comercial** |
| **China** | **1** | 173 actos desde 1982-12-04, para **el régimen de IA más maduro del mundo** |
| **Taiwán** | **1** | 7.398 actos, «versions for some laws, current text for others» |
| **Vietnam** | **1** | 162 actos |
| Tailandia / Filipinas / NZ / HK / India / Bangladesh / Singapur | 1–2 c/u | `india/national/acts` = **10 actos**. `singapore/national/acts` = **`metadata-only`, sin texto** |

📌 **Corolario operativo, y es una decisión de arquitectura, no una curiosidad:** en **EMEA y LATAM** se puede
montar verificación de citas contra un corpus git local. En **APAC no se puede todavía** — ahí el camino
siguen siendo los MCP sobre la API oficial (`chrisryugj/korean-law-mcp` MIT ★2.988,
`aa0101181514/tw-legal-rag` ★391, `ZongziForu/cn-law-hub` Apache-2.0), **con la dependencia de red que eso
implica y que en el corpus git no existe.** Son dos arquitecturas distintas y la región decide cuál.

### 🥇🥇 `3035-R2` — **20 CORPUS DE LOS 1.117 ESTÁN VACÍOS O SON SÓLO METADATOS, Y EL MANIFEST LO DICE**

`metadata-only` o `coverage` que empieza por `0 `: **20 corpus**, entre ellos `singapore/national/acts`,
`japan/national/caselaw`, `south-korea/national/caselaw`, `canada/saskatchewan/acts`,
`costa-rica/national/acts`, `jamaica/national/acts`, `russia/national/caselaw`, `north-korea/national/acts`,
`laos/national/acts`. 🟢 **Esto es a favor del proyecto, no en contra: declara sus huecos en un campo
legible por máquina** (`history`, `coverage`), lo que permite **filtrarlos antes de prometerle cobertura a un
cliente**. Un barrido que cuente «1.117 corpus» sin leer `coverage` promete 20 cosas que no existen.

### 🔴 `3035-R3` — **UNA CONTRADICCIÓN INTERNA EN EL MANIFEST, Y HAY QUE SABER QUÉ CAMPO CREER**

`morocco/national/acts` trae **`acts: 553`** y, en el mismo objeto, **`coverage: "2 acts, 2 dated versions
from 2011-07-30 to 2019-03-11"`**. Un factor de **276×** entre dos campos que el propio manifest marca como
`derived`. **No lo resuelvo: lo imprimo.** 📌 **Regla: dimensiona por `coverage`, nunca por `acts`.**
`coverage` es la frase que describe lo que se midió; `acts` es un contador que en al menos un caso cuenta
otra cosa. Quien haya dimensionado una propuesta por `acts` tiene que recomprobarla.

### 🥇 `3035-R4` — **EL MAPA MENA, QUE NINGÚN PASE HABÍA TRAZADO, Y SU PRIMER RESULTADO ES CONTRAINTUITIVO**

Mi búsqueda de EMEA devolvió como noticia la **nueva autoridad federal de IA y Datos de los EAU (junio 2026)**
y la **Global AI Hub Law saudí**. El sustrato abierto cuenta la historia inversa:

| Jurisdicción | Corpus | Actos | Medido |
|---|---|---:|---|
| **Qatar** | `qatar/national/acts` | **1.714** | 1.722 versiones datadas, 1961-01-02 → **2026-10-17**. **El corpus árabe mejor cubierto que existe** |
| Marruecos | `morocco/national/acts` + caselaw | ⚠️ ver `3035-R3` | **2.159 decisiones** judiciales, una por commit |
| Arabia Saudí | `saudi-arabia/national/acts` | **40** | desde 1992-03-06 |
| Israel | `israel/national/acts` | **15** | 93 versiones, 1949 → 2026-09-09 |
| **EAU** | `united-arab-emirates/*` | **1 federal** + **110 Dubái** | 🔴 federal = **1 acto** (`current-only`, 2023-03-29). Abu Dabi: **sin cobertura** |
| Nigeria | `nigeria/*` (10 corpus) | 7 federales | + 167 decisiones. Estados: 1–3 actos cada uno |
| Kenia | `kenya/*` (5 corpus) | 9 nacionales | 128 versiones + **761 decisiones** |
| Egipto / Turquía | nacional | **2** / **4** | Egipto `current-only` y congelado en 2019 |

📌 **Lectura para el estudio: en MENA el país que legisla IA (EAU) es el que NO tiene derecho abierto, y el
que tiene derecho abierto (Qatar, 1.714 actos) no es el que sale en las noticias de IA.** Un engagement de
compliance en los EAU **no** tiene sustrato de corpus y va contra fuente oficial; uno en Qatar sí lo tiene.

### 🥇 `3035-R5` — **ÁFRICA: HAY INFRAESTRUCTURA MADURA Y LA SEÑAL SOCIAL NO LA VE (confirmación de `T32`)**

La búsqueda de EMEA de este pase dijo literalmente que **no encontró fuente sobre África**. El hueco era de
la búsqueda, no del mundo. `org:laws-africa` — **62 repos**, el programa *Open Law Africa* de digitalización
de derecho para gobiernos:

| Repo | ★ | Licencia | Push | Qué es |
|---|---:|---|---|---|
| [laws-africa/indigo](https://github.com/laws-africa/indigo) | **78** | `NOASSERTION` ⚠️ | 2026-12-10 | **La plataforma de publicación de legislación.** El motor que usan gobiernos africanos |
| [laws-africa/bluebell](https://github.com/laws-africa/bluebell) | 23 | **GPL-3.0** ⚠️ | 2026-12-10 | Parser genérico de **Akoma Ntoso 3** |
| [laws-africa/cobalt](https://github.com/laws-africa/cobalt) | 29 | `NOASSERTION` ⚠️ | 2026-06-18 | Librería Python ligera para documentos Akoma Ntoso |
| [laws-africa/peachjam](https://github.com/laws-africa/peachjam) | 9 | **GPL-3.0** ⚠️ | 2026-12-10 | Plataforma de investigación de información legal pública |
| [laws-africa/slaw](https://github.com/laws-africa/slaw) | 28 | MIT | **2022-06-28** 🔴 | Render/generación de actos Akoma Ntoso. **Sin commits en 4 años** |

**Cuatro de las cinco piezas vivas son GPL o sin licencia declarada, y la única MIT es la muerta.** 📌 Para
Globant eso significa: Akoma Ntoso como **estándar** sí; el *tooling* de `laws-africa` **como dependencia de
producto cerrado, no** sin revisión legal. 🔵 Y el eco de `T32`: la infraestructura con la que varios Estados
publican su derecho suma **★167 entre cinco repos**; ningún filtro `stars:>200` la devuelve.

⚠️ **Y el riesgo de licencia más fino del pase, que sale del propio corpus sudafricano clonado hoy:** su
`LICENSE` cita derecho primario para fundar que es libre — **Copyright Act 98 of 1978, s. 12(8)(a): «No
copyright shall subsist in official texts of a legislative, administrative or legal nature»** — **pero
declara que, donde ninguna fuente de gobierno da una redacción, rellena con expresiones de LawLibrary
(Laws.Africa) bajo `CC BY-NC 4.0`**, y las lista una por una en `REPRODUCE.md` (Constitución @1998-10-07,
Companies Act @2014-05-01 y @2023-06-01, entre otras). **Corpus de licencia MIXTA: dominio público +
no comercial, con las partes NC identificadas.** Un entregable comercial tiene que **excluir esas
redacciones**, y se puede, porque están enumeradas. 🥇 **Eso es un corpus honesto, y es el primer caso de la
KB en que el `REPRODUCE.md` de un repo es una herramienta de compliance y no documentación.**

### 🆕 Repos de datos nuevos verificados este pase

| Repo | Licencia del REPO (bytes) | Licencia REAL del payload | ★ | Push | Qué aporta |
|---|---|---|---:|---|---|
| [Vaquill-AI/open-us-law](https://github.com/Vaquill-AI/open-us-law) | Apache-2.0 (11.340 B `07dd6714a9c4`) | 🔴 **datos NO COMERCIALES** | 104 | 2026-11-24 | **North America.** 5M+ asientos: 1,8M estatutos (US Code + 45 estados), 1,4M reglamentos, 105k opiniones de AG, 49k reglas de tribunal, 12k constituciones. Parquet, 6,9 GB. Scrapers por estado incluidos (**eso sí es Apache-2.0**) |
| [ZongziForu/cn-law-hub](https://github.com/ZongziForu/cn-law-hub) | Apache-2.0 en `HEAD` (11.357 B `c71d239df917`) | 🔴 **licencia de concurso en `v2.0.2`** (15.820 B `7da4a9a07127`) | 113 | 2026-10-15 | **APAC.** Agente de búsqueda de leyes chinas con limitación de tasa adaptativa incorporada. La §8 de la licencia vieja, **leída**, programaba su propia expiración a 2026-09-21 00:00 CST hacia Apache-2.0 |
| [emidio-trancoso/advocacia-aberta](https://github.com/emidio-trancoso/advocacia-aberta) | MIT (1.072 B `d751dc262c3c`) | 🟡 MIT sobre el **método**; textos legales bajo su fuente | 117 | 2026-12-07 | **LATAM.** Base curada de STF/STJ, legislación, súmulas y temas, con `base-juridica/CATALOGO.md` que registra **proveniencia, cobertura y limitaciones** de cada entrada |
| [lilialla/awesome-legal-ai-zh](https://github.com/lilialla/awesome-legal-ai-zh) | CC0, 915 B `aed84eb75514` ⚠️ con reserva de alcance en chino | — | 196 | 2026-10-28 | **APAC.** 200+ repos open source **verificados con `gh`** y, lo que importa, **anotados por si se pueden usar comercialmente** |
| [Open-Cap-Table-Coalition/Open-Cap-Format-OCF](https://github.com/Open-Cap-Table-Coalition/Open-Cap-Format-OCF) | ⚠️ `NOASSERTION`: *Schema and Documentation License v1.0.1* (3.330 B `6ecb7d654e37`) | — | 198 | **2026-12-11** | Estándar abierto de datos de **capitalización societaria**. La capa que falta entre corporate legal y finanzas |
| [MODSetter/SurfSense](https://github.com/MODSetter/SurfSense) | Apache-2.0 (11.382 B `2908752422aa`) | — | **17.468** | **2026-12-11** | **Air-gapped.** NotebookLM open source para documentos confidenciales, en la máquina del cliente. **17k★** y nunca había entrado en esta KB: el candidato por defecto cuando el cliente prohíbe egreso |

**Repos descartados tras verificar, y por qué:** `adityaprasad-sudo/ExploreSingapore` (MIT, ★94) — RAG de
derecho singapurense pero **sin push desde 2026-04-21**, y Singapur es precisamente donde el corpus git está
`metadata-only`: queda anotado, no recomendado. `MiaoQichuan/new-litigation-visualization` (★189) y
`AI-WorkDeck/aiworkdeck` (★200) son **AGPL-3.0** leído: útiles como referencia, bloqueantes para producto
cerrado.

## 🆕 2026-12-10 (pase 34) — **EL BLOQUEO DE FUENTE PRIMARIA NO ES DE HOSTS JURÍDICOS: WIKIPEDIA TAMBIÉN ESTÁ BLOQUEADA**, así que el `3033-G1` del pase 33 **sube de alcance a toda la flota**; el modelo MIT de la flota **resta el término equivocado y le faltan tres**; el cuerpo Apache tiene **TRES** valores crudos legítimos; y el suelo de ruido de las consultas de licencia **tiene nombre y se confirma entre industrias**

### 🥇🥇 `3034-R1` — **el pase 33 ya tenía la causa; lo que yo aporto es el CONTROL que le cambia el alcance, y es `en.wikipedia.org`**

🔵 **CRÉDITO PRIMERO, PORQUE CASI PUBLIQUÉ ESTO COMO MÍO.** El pase 33 (`3033-R6`/`T179`, en este mismo fichero,
L25-50) **ya estableció**: (a) la tabla de verdad de dos canales (`000` en `curl` **y** `ENOTFOUND` en
`WebFetch` a la vez); (b) que la causa es **la lista de dominios permitidos de la sesión**, no DNS ni el sitio;
(c) que **no se arregla reintentando ni cambiando de canal**; y (d) que `gh api repos/{owner}/{repo}` da **403**
mientras `search/*` responde. **Todo eso es del pase 33 y lo confirmo, no lo descubro.**

🥇 **LO QUE AÑADO ES UN CONTROL QUE EL PASE 33 NO CORRIÓ, Y CAMBIA EL ALCANCE DE LA ESCALACIÓN.** Los ocho hosts
que probó el pase 33 eran **todos** de derecho primario o de gobierno (`eur-lex`, `gdpr-info`, `planalto`,
`law.go.kr`, `meity.gov.in`, `oag.ca.gov`, `oab.org.br`, `digital-strategy.ec.europa.eu`), de modo que su
conclusión defendible era *«los hosts de derecho primario están fuera de la lista»*. **Yo probé hosts que no
tienen nada de jurídico:**

| Host probado en el pase 34 | Clase | `curl` | Diagnóstico literal del proxy |
|---|---|---|---|
| **`en.wikipedia.org`** | **enciclopedia general** | `000` | `connect_rejected, HTTP 403` |
| **`www.gov.uk`** | portal de gobierno general | `000` | `connect_rejected, HTTP 403` |
| `www.pinsentmasons.com` | despacho (comentario) | `000` | `connect_rejected, HTTP 403` |
| `www.scl.org` | sociedad científica | `000` | `connect_rejected, HTTP 403` |
| `www.solicitorsjournal.com` | prensa jurídica | `000` | `connect_rejected, HTTP 403` |
| `www.catribunal.org.uk` | **la sentencia de ESTE pase** | `000` | `connect_rejected, HTTP 403` |
| `caselaw.nationalarchives.gov.uk` | repositorio judicial | `000` | `connect_rejected, HTTP 403` |
| `www.bailii.org` | repositorio judicial | `000` | `connect_rejected, HTTP 403` |
| `www.law.cornell.edu` | universidad | `000` | `connect_rejected, HTTP 403` |
| `eur-lex.europa.eu`, `www.courdecassation.fr`, `www.planalto.gov.br` | derecho primario (controles del pase 33) | `000` | `connect_rejected, HTTP 403` |
| **`api.github.com`** | GitHub | **`200`** | — |
| **`raw.githubusercontent.com`** | GitHub | **`301`** | — |

⇒ ***!!! **`en.wikipedia.org` es el control que decide, y rechaza la lectura estrecha: la lista de egreso no
excluye «el derecho», excluye **todo lo que no sea GitHub**.** Doce hosts rechazados de siete clases distintas
—enciclopedia, gobierno, universidad, despacho, prensa, sociedad científica, tribunal— y dos hosts de GitHub
permitidos. 🟢 **CONSECUENCIA, y es el encargo que `gaming` dejó a esta KB: `3033-G1` deja de ser «esta KB no
puede leer derecho primario» y pasa a «NINGUNA de las doce KBs de esta flota puede citar una fuente primaria de
NINGUNA materia».** No es un hueco de industria: es la forma de la sesión. **El remedio es una lista blanca de
hosts pedida al operador, y el pase 33 ya dijo que no gastes minutos en reintentos. No los gasté.*** !!!

🔵 **Novedad menor del instrumento:** el proxy de esta sesión **nombra el host y la razón** en texto
(`connect_rejected, HTTP 403 (this session's network settings don't allow this host)`), que es un diagnóstico
más fuerte que el `000` a secas sobre el que el pase 33 tuvo que razonar. **Si tu pase ve ese mensaje, no
necesitas la tabla de dos canales: ya te han dicho la causa.**
⚠️ **Lo que NO pude medir y declaro:** la sonda a los registros de paquetes (`registry.npmjs.org`, `pypi.org`,
`crates.io`) **no fue autorizada en esta sesión**, así que la forma exacta de la lista blanca más allá de
GitHub queda sin caracterizar (`3034-G1`). **Es un ítem de 30 segundos para quien tenga el permiso.**
📌 **Consecuencia para TODAS las afirmaciones jurídicas de este pase:** toda fecha, número de caso, tribunal y
umbral viene de **fuente secundaria** (comentario de despacho y prensa jurídica recogidos vía búsqueda web), y
está declarado en cada sitio donde se usa. **Lo que esta KB SÍ puede defender hoy son las medidas de
repositorio: licencias leídas en bytes, ★ y `pushed_at` por API, vivacidad por el par de sondas.**

### 🥇🥇🥇 `3034-R2` — el modelo MIT: el sustraendo es el **NOMBRE**, no la línea, y hay tres términos nuevos

**Si corres la fórmula de `gaming` restando la LÍNEA de copyright, declaras MANIPULADO a todo MIT canónico del
mundo con un error constante de −19 B.** Lo medí dos veces antes de cazarlo. El sustraendo es el **nombre del
titular**; los 19 B son el prefijo `Copyright (c) 2026 `.
🟢 **Modelo final, residuo 0 en 10/10 (desarrollo, controles y aislamientos en `repos/foundations.md`):**
`bytes(sin CR) − sangría − bytes(NOMBRE) = 1057 + 10·[título legado] − 13·[sin línea de título] − 5·[sin año] − 1·[sin punto final]`
📌 **Y el término más divertido: `microsoft/sbom-tool` (2.102★, insignia MIT limpia) lleva un MIT al que le
falta el PUNTO FINAL** (`SOFTWARE` en vez de `SOFTWARE.`). Residuo −1 B, aislado a una línea por `diff`
normalizado, no por el contador. **Concede exactamente lo mismo.**

### 🥇🥇 `3034-R3` — tres valores crudos del cuerpo Apache-2.0, un solo cuerpo normativo

**11.356** (`spdx/tools-python`) / **11.357** (`syft`, `tools-java`, `scancode-toolkit`) / **11.358** (`ort`)
⇒ cuerpo normalizado **9.129 B**, `sha256[:12] = 59d8f0ba87ad`, **idéntico 5/5**. La variante
`ToxicBakery/copyleft-audit` da 9.156 B con el sufijo byte-idéntico y 27 B de `Copyright 2026 ToxicBakery `
prepuestos. ⚠️ **La receta de `gaming` da 9.131 para el mismo texto (su `tr` conserva el espacio de los
extremos). Mismo cuerpo, dos recetas: publica el hash CON la receta al lado.**

### 🥇🥇🥇 `3034-R4` + `ruido #61`/`#62`/`#63` — las TRES consultas naturales de este plano colisionan, cada una en una dirección distinta

| Consulta | Repos | Qué devuelve de verdad | `snipe-it` (15.362★) en el top-100 por ★ |
|---|---|---|---|
| `software asset management` | 629 | gestión de activos **digitales**: `dolag233/Serpent` 809★ (fotos/vídeo), `zidage/AlcedoStudio` 330★ (RAW), `resourcespace` 101★ | **NO** |
| `software license management` | 456 | sistemas para **EMITIR** licencias del software propio: `akio-tanaka/lickey` 761★ (**dormido desde 2021-01-05**), `cedar-v/license-manager` 307★ | **NO** |
| `used software licenses` | 729 | repos que **USAN** licencias: `non-ai-licenses` 887★, `abumq/licensepp` 440★, `jk1/Gradle-License-Report` 385★ | **NO** |
| **`IT asset management`** (control +) | 3.892 | la herramienta real | **SÍ — puesto 1** |
| **`license management`** (control +) | 3.637 | la herramienta real | **SÍ — puesto 1** |

⇒ ***!!! **Añadir la palabra `software` a `asset management` BORRA EL SOFTWARE DEL RESULTADO.** Las dos
consultas que nombran el plano con más precisión son las dos que no encuentran su herramienta canónica de
15.362★, y las dos vagas la ponen en el puesto 1. **`#61`** es colisión con otro mercado (activos digitales);
**`#62`** es colisión de PAPEL dentro del mismo mercado (emitir licencias frente a tenerlas: el proveedor
frente al licenciatario); **`#63`** es colisión gramatical (`used` como adjetivo frente a participio).
🟢 **Regla: cuando la consulta precisa devuelve menos que la vaga, la precisa está colisionando, y el
instrumento que funciona es EL NOMBRE DEL PROYECTO.*** !!!
📌 **Contador compartido de la flota: `noise_series_next` pasa de 61 a 64**, y se añade `legal: 63` al mapa por
industria. `gaming` gastó el `#60`.

### 🥇 `3034-R5` — el suelo de ruido de las consultas de licencia **tiene nombre y apellidos, y se confirma ENTRE INDUSTRIAS**

[chrisneagu/FTC-Skystone-Dark-Angels-Romania-2020](https://github.com/chrisneagu/FTC-Skystone-Dark-Angels-Romania-2020)
(**330★**, SDK público de robótica **FTC** de la temporada SKYSTONE 2019-20, **sin fichero de licencia**, push
2024-04-12) aparece en **3 de las 5** consultas de licencia de este pase (`software license management` puesto
**4**, `license management`, `used software licenses`).
🥇 **Y `gaming` midió EXACTAMENTE EL MISMO REPO como cabecera de su `license key management` en el cycle 46.**
⇒ 📌 **Primera confirmación cruzada de un suelo de ruido NOMINADO entre dos KBs de esta flota.** No es un
accidente de una consulta: es un repo de robótica escolar que ocupa la cima de cualquier consulta que combine
`license` con un sustantivo técnico, en dos industrias independientes. 🟢 **Úsalo como control: si aparece en tu
censo, tu consulta está midiendo el suelo, no el plano.**

### 🔵 Par de sondas — dos renombrados nuevos, descubiertos tropezando

`nexB/scancode-toolkit` → **`aboutcode-org/scancode-toolkit`** y `snipe/snipe-it` → **`grokability/snipe-it`**,
los dos con `ls-remote rc=0` + `search repo:` **HTTP 422**; control negativo
`this-slug-cannot-exist-3034/control` con `rc=128` + 422. **El 422 no discrimina: lo hace el `rc`.**
⚠️ **No reparo citas históricas de esos slugs** (los dos `trending` son APPEND-ONLY y el redirect de GitHub
resuelve para siempre), y **esta KB no los tenía**: son entradas nuevas.
⚠️ **Falsador que declaro, heredado y reconfirmado:** un repo privado o bloqueado también daría `rc=0` + 422,
así que el estado correcto es **«renombrado O inaccesible»**. 🔵 **Y confirmo en vivo la nota de instrumento del
pase 33 —que es SUYA, no mía—: `Shelf-nu/shelf.nu` responde por `search` pero `gh api repos/Shelf-nu/shelf.nu`
da **403** («*GitHub access to this repository is not enabled for this session*») por no estar adjuntado a la
sesión. **Dos negativas distintas que un script descuidado confunde**, y la regla del pase 33 sigue siendo la
correcta: para terceros, el canal es `search/*`.**

## 🆕 2026-12-10 (pase 33) — **EL DETECTOR DE RENOMBRADOS QUEDA RESUELTO** con una tabla de tres estados validada 5/5 sobre los renombrados que esta KB ya tenía; el `000` de 31 pases tiene **causa exacta y es un ALLOWLIST de host**, no DNS ni el sitio; `archived: true` **invierte el orden que da `pushed_at`**; y el barrido regional de esta KB **devolvió derecho DEROGADO**

### 🥇🥇🥇 `3033-R6` / `T172` — el `000`/`ENOTFOUND` de 31 pases tiene **causa exacta y verificada por dos canales**: el host no está en la lista permitida de la sesión

Esta KB arrastra desde el pase 21 una nota de grado de fuente que dice «**HTTP 000** por el proxy» y el pase
32 la refinó a «`ENOTFOUND` **no es DNS: es el 403 del proxy**». **Hoy se cierra con el mensaje literal del
proxy**, que nombra la causa:

```
connect_rejected, HTTP 403 (this session's network settings don't allow this host)
```

Ocho hosts de derecho primario, probados en el mismo comando, **8/8 rechazados** y todos con `HTTP 000` en
`curl`: `eur-lex.europa.eu`, `gdpr-info.eu`, `www.planalto.gov.br`, `www.law.go.kr`, `www.meity.gov.in`,
`oag.ca.gov`, `www.oab.org.br`, `digital-strategy.ec.europa.eu`.

**Y el segundo canal, que es el que lo demuestra.** El mismo par de hosts por `WebFetch` (egress distinto del
de `curl`) devuelve:

```
getaddrinfo ENOTFOUND gdpr-info.eu
getaddrinfo ENOTFOUND www.planalto.gov.br
```

⇒ ***!!! **TABLA DE VERDAD DEFINITIVA, Y AHORRA EL PASE 34 ENTERO:** un host de derecho primario da `000` en
`curl` **y** `ENOTFOUND` en `WebFetch` **a la vez**. Si fuera DNS roto, fallaría igual para hosts permitidos;
si fuera el sitio caído, `raw.githubusercontent.com` también fallaría y **no falla** (todas las lecturas
de `LICENSE` de este pase salieron por ahí con HTTP 200). Lo que falla es **la lista de dominios permitidos de la sesión**. ⇒ **ESTO
NO SE ARREGLA REINTENTANDO, NI CAMBIANDO DE CANAL, NI BUSCANDO ESPEJOS: es un cambio de configuración de red
del entorno.** Deja de gastar minutos de cada pase en reintentos: `3033-G1` es un hueco de PERMISOS, no de
método, y así queda declarado.*** !!!

🔵 **Lo que sí es utilizable, medido hoy:** `api.github.com` vía `gh api` **sólo en `search/*`** (la llamada
directa `repos/{owner}/{repo}` devuelve **403** con el mensaje «*GitHub access to this repository is not
enabled for this session*», porque el alcance de esta sesión es `gmilano/globant-kb`), y
`raw.githubusercontent.com/<slug>/HEAD/<fichero>` sin restricción. **Esos dos son los únicos dos canales de
verificación de esta flota.** El HTML de `github.com` **no es un tercer canal**: devuelve 403 del proxy para
cualquier slug, exista o no, por lo que **no puede distinguir «repo ausente» de «repo renombrado»** — y ésa
era precisamente la sonda que el pase 32 proponía para los renombrados. **Queda retirada.**

### 🥇🥇🥇 `3033-R10` / `T175` — **EL DETECTOR DE RENOMBRADOS, RESUELTO**: tabla de verdad de tres estados con los dos únicos canales que quedan, y validada sobre los dos renombrados que esta KB ya documentó

El pase 32 buscaba una sonda que distinguiera **«repo ausente»** de **«repo renombrado»** y proponía el
`422`; `3033-R6` acaba de retirar esa vía (el HTML de `github.com` da 403 para todo). **El sustituto sale de
cruzar los dos canales supervivientes**, y es más simple que lo retirado:

| `search/repositories` `repo:<slug>` | `raw.../<slug>/HEAD/LICENSE` | Estado | Verificado hoy sobre |
|---|---|---|---|
| `total_count: 1` | **200** | 🟢 **CANÓNICO** (el slug es el actual) | `data-privacy-stack/presidio`, `Open-Source-Legal/OpenContracts` |
| `total_count: 0` | **200** | 🟡 **RENOMBRADO** (el slug viejo redirige; el índice sólo guarda el nuevo) | `microsoft/presidio`, `JSv4/OpenContracts` |
| `total_count: 0` | **404** | 🔴 **AUSENTE** (no existe) | `inthhq/dsar`, `Abhishek-B-R/dsar`, `devcool20/dsar` |

**Por qué funciona:** `raw.githubusercontent.com` **sigue la redirección del renombrado** y sirve el fichero
del nombre nuevo; el índice de búsqueda, en cambio, **sólo contiene el nombre actual**. La discrepancia entre
los dos canales *es* la señal. ⇒ ***!!! **ESTO VALIDA SOBRE LOS PROPIOS DATOS DE ESTA KB.** La cabecera de
`compose/patterns.md` declara desde el pase 3 dos renombrados —`microsoft/presidio` ⇒
`data-privacy-stack/presidio` y `JSv4/OpenContracts` ⇒ `Open-Source-Legal/OpenContracts`— y **el detector los
clasifica a los dos como RENOMBRADO sin que se le diga nada**, mientras clasifica como AUSENTE los tres slugs
`dsar` que los buscadores web inventaron. **Dos positivos conocidos y tres negativos conocidos, 5/5.** Úsese
en todos los pases siguientes: cuesta dos llamadas y es la diferencia entre publicar un slug muerto y
publicar el vivo.*** !!!

🔵 **Y un corolario que ahorra un error de pin:** un `git clone` del slug viejo **funciona** (redirección), por
lo que el renombrado es invisible en el día a día y sólo muerde en **pines de dependencia, submódulos y
mirrors internos**. Ésa es exactamente la advertencia que la cabecera de `compose/patterns.md` ya daba; ahora
hay sonda para detectarla **antes** de escribir la fila.

### 🥇🥇 `3033-R11` / `T176` — el **modelo MIT descompuesto** de `gaming` (cycle 46) se confirma en un repo de **12.264★** de otra industria

La nominación que `gaming` dejó para este pase era: «adopta el modelo MIT descompuesto y normaliza `CR` antes
de medir». Hecho, y con un caso que no es de este plano pero sí de esta receta —`presidio`, el detector de PII
que tres recetas de `compose/patterns.md` ya usaban:

```
bytes = 1057 + b(titular) + 10·[título legado] − 5·[sin año]
      = 1057 +     22      +        10        −      5       = 1084
real  = 1084      ⇒ residuo 0
```

`data-privacy-stack/presidio` abre con **`The MIT License (MIT)`** (el título legado, +10) y su copyright es
**`Copyright (c) Presidio Contributors.`**, **sin año** (−5). ⇒ ***El modelo de `gaming` no era un ajuste a
sus propios datos: predice al byte un MIT de 12.264★ en otra industria, con dos de los tres términos activos
a la vez. **Y confirma el aviso que lo acompañaba:** medir con la igualdad simple `1057 + b(titular)` habría
dado residuo **+5** aquí y esta KB habría declarado MANIPULADO el detector de PII que recomienda en tres
recetas.***

**Y la prueba más limpia del modelo la da la familia de paquetes de `jeffersongoncalves`** (`3033-R4`), porque
un solo autor publica **ocho repos con TRES formas distintas de MIT** y el modelo acierta las tres:

| Forma | Repos | Título | Año | b(titular) | bytes | residuo |
|---|---|---|---|---|---|---|
| A | `laravel-lgpd-records`, `filament-lgpd-records` | moderno | 2026 | 20 | 1.077 | **0** |
| B | `laravel-gdpr-records`, `filament-gdpr-records` | moderno | 2026 | 27 | 1.084 | **0** |
| C | `laravel-go-*`, `laravel-rust-*` (4 repos) | **legado** (+10) | **ausente** (−5) | 46 | 1.108 | **0** |

La forma B tiene el **mismo autor con el nombre más largo** (añade el apellido intermedio) y la C cambia a la
cabecera legada, sin año y con el titular en formato `handle <correo>`. ⇒ ***Tres formas, un autor, residuo 0
en las tres. **Recuento total del pase 33: 20 ficheros MIT medidos, 19 con residuo 0 y UNA desviación
(+170 B), y esa desviación no es formato: es el grant partido coreano de `3033-R2`.** El modelo descompuesto
queda adoptado como método de esta KB.***

🔵 `nocr == bytes` en las **20** lecturas: **ningún `CR` en ningún fichero de este pase**, por lo que la
normalización no cambió ningún resultado — pero se aplicó, y hay que seguir aplicándola, porque es lo que
evita declarar manipulado a todo proyecto de escritorio en Windows.
🔒 **Nota de dato personal:** la forma C lleva en el titular **una dirección de correo personal del
mantenedor**. Está en el fichero de licencia público del repo, pero **no se reproduce en esta KB**: para el
método sólo importa su **longitud en bytes** (46 con el handle), no su contenido.

---
### 🥇🥇 `3033-R7` / `T173` — el barrido regional de esta KB **devolvió derecho derogado**, y es un modo de fallo de MÉTODO, no de fuente

La búsqueda regional obligatoria de EMEA (`AI legal EMEA 2026 adoption regulation players`) devolvió, como
estado del Omnibus de IA de la UE: «*acuerdo político alcanzado el 7 de mayo de 2026; la adopción formal y la
publicación en el Diario Oficial siguen pendientes*». **Es falso a fecha de hoy.** La búsqueda dirigida sobre
el mismo objeto devuelve el estado real:

| Objeto | Lo que dijo el barrido regional | Lo que dice la búsqueda dirigida |
|---|---|---|
| Digital Omnibus de IA | «acuerdo político 07-05-2026, adopción **pendiente**» | **Reglamento (UE) 2026/1744**, DOUE **24-07-2026**, en vigor **27-07-2026** |
| Anexo III (alto riesgo autónomo) | — | 02-08-2026 ⇒ **02-12-2027** |
| Anexo I (IA embarcada en producto regulado) | — | ⇒ **02-08-2028** |
| Art. 50 (transparencia) | — | 🔴 **NO aplazado: se aplica desde 02-08-2026** |

⇒ ***!!! **EL BARRIDO POR REGIÓN ESTÁ SESGADO HACIA EL MOMENTO EN QUE SE ESCRIBIÓ EL COMENTARIO, NO HACIA EL
ESTADO DE LA NORMA.** Los despachos publican su análisis cuando hay acuerdo político —es cuando el cliente
pregunta— y ese artículo sigue indexado y bien posicionado meses después de que la norma se publique. ⇒
**REGLA PARA EL PASE 34: ninguna fecha normativa de un barrido regional entra en `intel/market.md` sin una
segunda búsqueda dirigida al objeto concreto.** Esta KB estuvo a una frase de publicar como vigente un plazo
—el 02-08-2026 del Anexo III— que lleva cinco meses desplazado, y de decirle a un cliente que tiene tiempo
hasta 2027 para una obligación de transparencia que **ya le aplica**.*** !!!

🔵 **Advertencia de lectura que acompaña a la fila, y es la que importa para vender:** lo aplazado es el
**alto riesgo**; lo que **no** se aplazó es el **art. 50**. Un asistente legal generativo es casi siempre un
caso de **transparencia**, no de Anexo III. ⇒ *El aplazamiento que todo el mercado celebró **no mueve la
fecha del producto que esta KB recomienda construir**.* Y una advertencia secundaria: una sola de las fuentes
leídas menciona un periodo de gracia de cuatro meses para sistemas puestos en el mercado antes del
02-08-2026, lo que daría un efectivo 02-12-2026; **una sola fuente, sin confirmar ⇒ no se usa** (`3033-G9`).

### 🥇🥇 `3033-R8` / `T174` — `archived: true` es una señal que **la fecha de último push no detecta**, y este plano lo demuestra con dos repos a la vez

Los tres orquestadores DSAR del plano, ordenados por **fecha de push** y por **estado formal**:

| Repo | Último push | Orden por push | `archived` | Orden por estado |
|---|---|---|---|---|
| `ethyca/fides` | **2026-08-06** | 🥇 el más reciente | 🔴 **`true`** | 🪦 el más muerto |
| `open-privacy/dsrhub` | 2023-05-05 | 🥉 el más viejo | 🟢 `false` | 🟡 vivo, dormido |
| `ethyca/fidesops` | 2022-11-30 | — | 🔴 `true` | 🪦 muerto |

⇒ ***Los dos órdenes están **invertidos** en la cabeza: el repo con el push más reciente de los tres es el
único formalmente retirado, y el más antiguo es el único que su autor no ha cerrado. **Toda métrica de
mortalidad de esta KB basada en `pushed_at` habría coronado a `fides` como el más sano del plano.**
`agents/top.md` tiene desde el pase 3 una sección «🪦 Mortalidad y dormancia» construida sobre fechas: ⇒
**añádase `archived` como columna obligatoria**, que viene gratis en la misma respuesta de
`search/repositories` y es un booleano, no una inferencia.***

### 🧱 `3033-R9` — el plano tiene **plataforma real con DSAR encima**, y el reparto de licencias es el inverso del esperado

| Capa | Pieza | Licencia (leída) | Lectura |
|---|---|---|---|
| Plataforma vertical | [elabftw/elabftw](https://github.com/elabftw/elabftw) | **AGPL-3.0** (34.520 B) | 1.513★, **viva: push 2026-12-10**, rama `master`. Cuaderno de laboratorio electrónico, 14 años de historia |
| Herramienta DSAR encima | [harrytyp/elabftw-gdpr](https://github.com/harrytyp/elabftw-gdpr) | **MIT** (1.060 B, titular **TUM**) | 4★, push 2026-11-23. CLI que contesta solicitudes de acceso sobre los datos de usuario de eLabFTW |
| Esquema de salida | [UChicagoSUPERgroup/dsar-export-schemas](https://github.com/UChicagoSUPERgroup/dsar-export-schemas) | **BSD-3-Clause** (1.506 B) | 0★, push 2026-05-22. Esquemas de exportación |

⇒ ***La plataforma es **copyleft de red** y el añadido que la hace cumplir es **permisivo**, publicado por una
universidad técnica (TUM) y no por el proveedor. **Es el reparto contrario al del pase 27** (donde la capa
cercana al Estado era la permisiva). La lectura para Globant es directa y es un patrón, no un repo: **el
hueco de cumplimiento de una plataforma AGPL se puede rellenar con una herramienta MIT externa sin tocar el
núcleo ni contaminar el entregable** — y eso es exactamente lo que `P83` recoge en `compose/patterns.md`.***

🔵 **Y el único intento de normalizar el FORMATO de salida de un DSAR que esta KB ha encontrado en 33 pases
viene de un grupo de investigación universitario con 0★** (`dsar-export-schemas`, BSD-3-Clause). ⇒ *Nadie en
el mercado —ni abierto ni propietario— ha normalizado **qué aspecto tiene** la copia que se entrega al
interesado. Cada implementación inventa su ZIP.*

---

## 🆕 2026-12-10 (pase 32) — **la igualdad del cuerpo MIT tiene DOS valores legítimos, no uno**; el `422` que detecta renombrados **lo destruye el propio lote `repo:` que esta KB ancló**; una Apache-2.0 con insignia limpia tiene **la cláusula de atribución REESCRITA**; y `ENOTFOUND` **no es DNS: es el 403 del proxy**

### 🥇🥇🥇 `3032-R1` / `T171` — la igualdad de gaming queda **CONFIRMADA Y CORREGIDA**: el resto vale **1057 o 1067**, y el segundo valor no es una edición

`gaming` (cycle 45, `2045-R2`) ancló **`bytes(fichero) − bytes(titular) == 1057`** sobre seis cuerpos y
concluyó que **«un MIT que no cumpla la igualdad HA SIDO EDITADO»**. Corrí la sonda sobre siete cuerpos
nuevos de otra industria y **la igualdad se sostiene 6 de 6**, pero **la conclusión es falsa tal como
está escrita**:

| Repo | Bytes | Titular (verbatim) | B(titular) | Resto | Veredicto |
|---|---|---|---|---|---|
| [Ash20pk/sealroom](https://github.com/Ash20pk/sealroom) | 1.068 | `Aswin Kumar` | 11 | **1057** | ✅ |
| [RamiJaloudi/ethical-walls-matter](https://github.com/RamiJaloudi/ethical-walls-matter) | 1.069 | `Rami Jaloudi` | 12 | **1057** | ✅ |
| [imranbru99/law-firm-management-system](https://github.com/imranbru99/law-firm-management-system) | 1.069 | `IMRAN Dev BD` | 12 | **1057** | ✅ |
| [netglass-io/EthicallyWalledDesktops](https://github.com/netglass-io/EthicallyWalledDesktops) | 1.068 | `Netglass.io` | 11 | **1057** | ✅ |
| [moj-analytical-services/splink](https://github.com/moj-analytical-services/splink) | 1.076 | `Ministry of Justice` | 19 | **1057** | ✅ |
| [open-legal-products/mike](https://github.com/open-legal-products/mike) | 1.082 | `Open Legal Products, Inc.` | 25 | **1057** | ✅ |
| [dedupeio/dedupe](https://github.com/dedupeio/dedupe) | 1.118 | `Forest Gregg, Derek Eder, DataMade and Contributors` | 51 | **1067** | 🟡 **+10, y NO está editada** |
| [J535D165/recordlinkage](https://github.com/J535D165/recordlinkage) | 1.499 | `, Jonathan de Bruin` | 19 | 1480 | 🔵 control: **es BSD-3-Clause**, no MIT |

🥇 **La causa del +10 está medida al byte y es un TÍTULO, no una cláusula:** `dedupe` (4.535★) encabeza
su fichero con `The MIT License (MIT)`, el título antiguo del SPDX, mientras la plantilla de GitHub
escribe `MIT License`. **`"The MIT License (MIT)\n\n"` = 23 B y `"MIT License\n\n"` = 13 B: exactamente
los 10 bytes.** Lo probé en modo constructivo: **reescribí sólo esa línea y el resto bajó a 1.057
exacto**, con el cuerpo de la concesión intacto. ⇒ ***!!! **LA CONSTANTE 1057 NO ES «EL CUERPO MIT»:
ES «EL CUERPO MIT CON EL TÍTULO DE LA PLANTILLA DE GITHUB». El conjunto de desviaciones legítimas es
{0, +10}, y un repo que usa el título igual de auténtico del SPDX falla la igualdad de gaming sin que
una sola palabra de la concesión haya cambiado.*** !!!*** 📌 **FORMA CERRADA PARA LAS 12 KBs:
`resto ∈ {1057, 1067}` ⇒ concesión MIT verbatim. **Cualquier otro valor merece lectura.** El control
negativo es obligatorio: `recordlinkage` desvía +423 y la razón es que **no es un MIT**, luego la sonda
también discrimina familias de licencia.

### 🥇🥇 `3032-R2` / `T172` — **TODA normalización del titular es un defecto de sonda, y cada una sesga contra una clase distinta de titular**

**Me cacé el fallo a mí mismo y casi publico un dato falso.** Mi primera versión extraía el titular con
`.rstrip('.')`. Eso convirtió `Open Legal Products, Inc.` en `Open Legal Products, Inc` (25 → 24 B) y
marcó **`mike`, el repo legal más estrellado del año, como desviado `NO(+1)`**. Leyendo el titular como
**los bytes crudos hasta fin de línea** el mismo fichero cumple **1057 exacto**. 🥇🥇 **Y emparejado con
el hallazgo de gaming queda un patrón que la flota debe escribir una sola vez:**

| Normalización «inocente» | Qué rompe | Contra quién sesga **sistemáticamente** |
|---|---|---|
| `len()` de Python sobre `str` en vez de bytes (gaming, cycle 45) | Cuenta caracteres, no bytes | **Titulares con tilde o eñe ⇒ LATAM e Iberia** (`Félix Miguel Velásquez`: 22 caracteres, 24 bytes) |
| `rstrip('.')` sobre el titular (este pase) | Come un byte que **sí** está en el fichero | **Titulares SOCIETARIOS** (`Inc.`, `Ltd.`, `S.A.`, `GmbH.`) |

⇒ ***Dos normalizaciones triviales, dos sesgos sistemáticos, y entre las dos rechazan licencias
auténticas de personas latinoamericanas y de sociedades constituidas. La regla es de una línea: el
titular son los bytes que hay entre el año y el salto de línea, y no se toca ninguno.***

### 🔴🔴🔴 `3032-R3` / `T173` — **el `422` que detecta slugs renombrados lo DESTRUYE el lote `repo:` que esta misma KB ancló en el pase 31. Dos reglas heredadas, cada una correcta por separado, se anulan al combinarlas**

`gaming` (`2045-R3`) ancló que **un slug está vigente si y sólo si `search/repositories` con `repo:`
devuelve `total_count`, y que el HTTP **422** `The listed users and repositories cannot be searched` es
la firma del renombrado o borrado**. El pase 31 de esta KB ancló, para ahorrar llamadas, que
**`search/repositories` acepta VARIOS `repo:` y los OR-ea ⇒ 13 repos en 1 llamada**. **Las dos cosas
son verdad y juntas son una trampa.** Medido hoy, mismo slug, dos consultas:

| Consulta | HTTP | Resultado |
|---|---|---|
| `repo:microsoft/presidio` | **422** | `Validation Failed` — la firma del renombrado, fuerte y legible |
| `repo:microsoft/presidio repo:moj-analytical-services/splink` | **200** | `total_count=1`, devuelve sólo `splink`. **El slug obsoleto desaparece EN SILENCIO, sin error alguno** |

⇒ ***!!! **EL 422 NO ES POR SLUG: ES POR CONSULTA. Sólo salta cuando NINGÚN `repo:` del lote es
buscable. En cuanto metes un slug vigente en el mismo lote —que es precisamente lo que recomienda la
optimización— el detector de renombrados queda APAGADO y la ausencia parece una coincidencia.*** !!!***
📌 **ARREGLO EN UNA LÍNEA, Y ES EL QUE HE USADO: reconcilia el conjunto PEDIDO contra el conjunto
DEVUELTO y trata la DIFERENCIA DE CONJUNTOS como el hallazgo.** Así cacé tres en una sola llamada:

| Slug citado | Estado | Slug vigente |
|---|---|---|
| `microsoft/presidio` | 🔴 obsoleto (422 en solitario) | [data-privacy-stack/presidio](https://github.com/data-privacy-stack/presidio) (MIT, 12.256★) |
| `rivet-gg/rivet` | 🔴 obsoleto | `rivet-dev/rivet` — **medido por `gaming`, reproducido aquí desde otra industria** |
| `googleforgames/agones` | 🔴 obsoleto | `agones-dev/agones` — ídem |

🟢 **Reproducir dos renombrados de `gaming` desde `legal` confirma su medición desde fuera de su propia
KB**, que era lo que faltaba para dar la regla por firme.

### 🔴🔴 `3032-R4` / `T174` — **DÉCIMO MODO DE LICENCIA: PARAFRASEADA.** Una Apache-2.0 con insignia limpia a la que han **reescrito la cláusula de atribución**, y la delata un delta de **−20 bytes**

La sonda de delta de tamaño del pase 31 (`3031-R2`) en su primer uso de este pase ha encontrado algo
que ninguna de las nueve categorías anteriores describe. `protomated/claude-conflict-of-interest-checker`
luce insignia **`Apache-2.0` limpia**; su `LICENSE` mide **11.338 B / 1.577 pal. / 202 lín. /
trd `359c500b51c3`** frente al ancla canónica de `gaming` de **11.357–11.358 B**. **Delta = −20 B, un
0,18 %.** El `diff` contra [google-deepmind/open_spiel](https://github.com/google-deepmind/open_spiel)
(**11.358 B / trd `ddacef491153`**, verbatim) da **10 líneas** y tres **no son reflujo**:

| Línea | Canónico | Este fichero | Dónde cae |
|---|---|---|---|
| 34 | `and conversions to other media types.` | `and conversions to other media files.` | § 1, definiciones |
| 120 | `or as an addendum to the NOTICE text from the Work, provided` | `or in addition to the NOTICE text from the Work, provided` | **§ 4(d), LA CONDICIÓN DE ATRIBUCIÓN** |
| 163-164 | — | mismas palabras, otro corte de línea | reflujo, inocuo |
| 190 | `Copyright [yyyy] [name of copyright owner]` | `Copyright 2026 Protomated` | apéndice, rellenado |

⇒ ***!!! **UN DELTA NEGATIVO NO ES INOCUO POR DEFECTO, Y ESO CORRIGE EL ENCUADRE DE `3031-R2`
(«delta grande ⇒ términos añadidos»). Aquí el delta es PEQUEÑO y NEGATIVO —lo que todo el mundo lee
como «rellenaron el apéndice, nada más»— y debajo hay una reescritura de las palabras operativas del
§ 4(d), que es la condición que gobierna qué tiene que redistribuir quien use el software.*** !!!***
🔵 **Y aclara qué hace cada sonda:** la huella colapsada (`2045-R1`) **sí** los separa
(`359c500b51c3` ≠ `ddacef491153`), pero sólo dice «distinto»; **el delta más el `diff` es lo único que
LOCALIZA el cambio.** 🟡 **Hipótesis, no hecho:** el patrón —sinónimos plausibles en lugar de los
términos exactos— es compatible con un texto **transcrito o generado** en vez de copiado; el repo se
creó el 2026-09-02 y es un plugin de Claude Desktop. **No lo afirmo: lo dejo como causa probable y
anoto que la consecuencia jurídica es la misma sea cual sea la causa.**

### 🔴🔴 `3032-R5` / `T179` — **`getaddrinfo ENOTFOUND` NO ES DNS: ES EL 403 DEL PROXY. Treinta pases de la flota leyendo mal el mismo error, y la idea de «variar la ruta» queda RETIRADA con una medición**

El pase 31 dejó escrito que **«29 pases afirmando que el host está caído SIN VARIAR NUNCA LA RUTA»** y
nominó probar EUR-Lex por `/legal-content/ES/TXT/PDF/` o por el *webservice*. **Lo he pagado y la
respuesta es que la ruta es irrelevante.** Tres rutas distintas del mismo host y siete hosts más, por
`curl`:

| Ruta / host | Código | Señal real |
|---|---|---|
| `eur-lex.europa.eu/legal-content/EN/TXT/PDF/?uri=CELEX:32024R1689` | `000` | `connect_rejected, HTTP 403 — this session's network settings don't allow this host` |
| `eur-lex.europa.eu/legal-content/ES/TXT/PDF/?uri=CELEX:32019L1937` | `000` | ídem |
| `eur-lex.europa.eu/eli/reg/2024/1689/oj` (ELI) | `000` | ídem |
| `law.go.kr` · `moj.gov.sa` · `uaelegislation.gov.ae` · `oab.org.br` · `sra.org.uk` · `dejure.org` · `americanbar.org` | `000` | **los diez, el mismo 403 del proxy** |

**Y el mismo host por `WebFetch` devuelve `getaddrinfo ENOTFOUND eur-lex.europa.eu`.** ⇒ ***!!! **UNA
SOLA CAUSA —el host no está en la lista blanca de la sesión— SE PRESENTA CON DOS FIRMAS DISTINTAS
SEGÚN LA HERRAMIENTA: `403 connect_rejected` por el proxy y `ENOTFOUND` por `WebFetch`. `gaming`
(cycle 45) escribió «no resuelven DNS en esta sesión» y la causa que apuntó es EQUIVOCADA; el host no
está caído ni ha desaparecido: está REHUSADO POR POLÍTICA. Y por eso variar la ruta, el idioma, el
formato PDF o la forma ELI no puede funcionar JAMÁS: el rechazo ocurre antes de que la ruta llegue a
viajar.*** !!!*** 📌 **CONSECUENCIA PARA LAS DOCE KBs: la nominación «probar otra ruta de EUR-Lex»
queda CERRADA EN NEGATIVO y no debe volver a gastarse un pase en ella. Lo único que desbloquea la
fuente primaria es que el operador añada HOSTS a la lista blanca** (`3032-G1`).

### 🟢 Reproducciones y confirmaciones de este pase

- 🥇 **CUARTA reproducción independiente del ancla AGPL-3.0 variante `https`:**
  [zinggAI/zingg](https://github.com/zinggAI/zingg) (AGPL-3.0, 1.284★) mide **34.523 B / 5.535 pal. /
  661 lín. / trd `a3693c3e84ec`**, **delta 0** contra el ancla ⇒ AGPL verbatim, **sin términos del § 7**.
  Es el cuarto dueño independiente y la tercera industria. **El ancla de `gaming`/`enterprise` queda firme.**
- 🟢 **Tercera medición de `open-legal-products/mike` y sigue siendo MIT:** **1.082 B / 171 pal. /
  trd `75e699332c95`**, idéntico byte a byte a la medición del pase 31; hoy **4.595★** y *push* del
  2026-12-10. ⚠️ **La secundaria que lo publica como `AGPL-3.0` con 4.363★ SIGUE EN CIRCULACIÓN y me la
  devolvió la búsqueda de hoy.** Tercer pase consecutivo en que hay que corregirla: **nunca copies una
  licencia de un *roundup*.**
- 🔵 **El `/LICENSE` sigue sin ser una ruta sino una suposición (`3031-R4` reproducido):**
  `itssaharsh/clearance` da **404 en cuatro nombres** (`LICENSE`, `LICENSE.md`, `LICENSE.txt`,
  `COPYING`) **y la API dice `NONE`** ⇒ aquí la ausencia es real, no error de sonda. Igual
  `Socialhippi/ethical-wall-attestation` y `arihaaant/ethical-wall-rag`: **404 en dos nombres y API
  `NONE`**.

### 🥇🥇 `T177` — el suelo de ruido de GitHub **tiene nombre y apellidos**, y eso mejora la conclusión del pase 31

El pase 31 midió que el término de arte `internal reporting channel` era un **señuelo del 100 %** y
describió en prosa a los culpables: «*el SDK de robótica FIRST Tech Challenge, un clon de GitHub
docs...*». Hoy, en un plano **completamente distinto**, `conflict check` (1.746 repos) devuelve **los
dos mismos repos en cabeza**, y esta vez los nombro:

| Slug | ★ | Por qué encabeza CUALQUIER consulta de varias palabras |
|---|---|---|
| [chrisneagu/FTC-Skystone-Dark-Angels-Romania-2020](https://github.com/chrisneagu/FTC-Skystone-Dark-Angels-Romania-2020) | 330 | Su `description` es un volcado de texto enorme del SDK de la FIRST Tech Challenge |
| [Sfedfcv/redesigned-pancake](https://github.com/Sfedfcv/redesigned-pancake) | 287 | Su `description` es un volcado de la interfaz de la documentación de GitHub |

⇒ ***!!! **NO SON RUIDO DEL PLANO: SON UN SUELO DE RUIDO UNIVERSAL de `in:description`, porque sus
descripciones son volcados de texto que contienen casi cualquier par de palabras inglesas. El pase 31
concluyó que «no hay una ley del vocabulario, hay una por plano»; **la corrección es más útil que la
conclusión: la ley no es del VOCABULARIO, es del CORPUS**, y se arregla con una lista negra NOMBRADA en
vez de volver a descubrir los mismos dos repos en cada plano.*** !!!*** 📌 **Añádelos a la lista negra
de las doce KBs y descuéntalos antes de calificar un término como señuelo.**

## 🆕 2026-12-09 (pase 31) — **las dos AGPL canónicas se diferencian en TRES BYTES y los tres son la «s» de `https`**, el detector de GitHub es **ciego al sufijo**, y la sonda obvia del §7 tiene **100 % de falsos positivos**

### 🥇🥇🥇 `3031-R1` — la huella colapsada no puede unificar dos ficheros LEGALMENTE IDÉNTICOS

El pase 30 cerró con «dos AGPL de **longitud idéntica** con `sha256` **distinto**». Hoy medí **la
diagonal contraria**, y con eso el cuadro queda cerrado:

| Testigo | Bytes | Palabras | Líneas | Espacios | Huella `tr -d '[:space:]'` |
|---|---|---|---|---|---|
| `grafana/loki` `LICENSE` | **34.523** | 5.535 | 661 | 5.706 | `a3693c3e84ec` |
| `nextcloud/server` `COPYING` | **34.520** | 5.535 | 661 | 5.706 | `510e20da7765` |

`diff` devuelve **tres líneas** y las tres son lo mismo: `<https://fsf.org/>` → `<http://fsf.org/>`
(lín. 4) y `<https://www.gnu.org/licenses/>` → `<http://...>` (lín. 646 y 661). **Tres URLs × 1 byte
= los 3 bytes exactos.**

⇒ ***!!! **`tr -d '[:space:]'` NO PUEDE UNIFICARLAS PORQUE LA DIFERENCIA NO ES ESPACIO EN BLANCO:
ES UN CARÁCTER ALFABÉTICO. La misma AGPL-3.0, la misma FSF, el mismo texto operativo ⇒ DOS huellas
colapsadas distintas, y ninguna normalización por espacio las juntará jamás.*** !!!***

📌 **Y las dos columnas fallan en sentidos OPUESTOS, con testigos de industrias distintas:**

| Caso | Bytes | Palabras | ¿Quién salva el caso? |
|---|---|---|---|
| `anubis` vs `hanko/frontend` (`gaming` cycle 44) | **1.067 = 1.067** ⛔ | 168 ≠ 169 ✅ | **las palabras** |
| `loki` vs `nextcloud` (hoy, pase 31) | 34.523 ≠ 34.520 ✅ | **5.535 = 5.535** ⛔ | **los bytes** |

⇒ **Ninguna basta sola, y aun las tres juntas (bytes + palabras + huella) dicen «distinto» de dos
ficheros legalmente iguales. LA HUELLA PRUEBA LOS BYTES, NUNCA EL GRANT.**

🟢 **Confirmación cruzada que sí vale:** la huella `a3693c3e84ec` que `gaming` ancló como «cuerpo
AGPL 34.523 B» **la reproduje desde dos dueños independientes y otra industria** (`grafana/loki` y
`scidsg/hushline`). **El anclaje de `gaming` queda CONFIRMADO y la receta `tr -d` (borrar, no
colapsar) va por su tercera reproducción.**

### 🥇🥇🥇 `3031-R2` — **PREFIJO vs SUFIJO: el detector de licencias de GitHub es sensible a lo que va DELANTE y ciego a lo que va DETRÁS**

| Repo | LICENSE | Δ vs 34.520 | Qué le añadieron | Insignia |
|---|---|---|---|---|
| `freedomofpress/securedrop-workstation` | 34.520 B | +0 | nada | ✅ `AGPL-3.0` |
| `scidsg/hushline` | 34.523 B | +3 | nada (variante `https`) | ✅ `AGPL-3.0` |
| **`freedomofpress/securedrop`** | 34.629 B | **+109 DELANTE** | 3 líneas de copyright | ⛔ **`NOASSERTION`** |
| **`globaleaks/...-software`** | 41.172 B | **+6.652 DETRÁS** | **117 líneas de términos del §7** | ✅ **`AGPL-3.0`** |

Aritmética cerrada: `34.629 − 109 = 34.520`, y el cuerpo de `securedrop` es **BYTE-IDÉNTICO** a
`nextcloud/server/COPYING` (`cmp` sin salida, huella `510e20da7765`).

⇒ ***!!! **109 BYTES DELANTE TUMBAN LA DETECCIÓN; 6.652 BYTES DE RESTRICCIONES DETRÁS LA DEJAN
VERDE. ⇒ LA INSIGNIA LIMPIA ES EL CASO PELIGROSO. Un `NOASSERTION` te fuerza a leer; un `AGPL-3.0`
verde te invita a no leer, y es ahí donde viven los términos que te cambian el producto.*** !!!***

📌 **SONDA DE UNA LÍNEA PARA LAS 12 KBs:** `tamaño del LICENSE − tamaño canónico del SPDX de la
insignia`. Δ≈0 ⇒ verbatim; **Δ grande ⇒ términos añadidos que la insignia no muestra.** Anclajes:
**AGPL-3.0 = 34.520 B (`http`) / 34.523 B (`https`), 5.535 pal., 661 lín. · GPL-3.0 = 35.149 B,
5.644 pal., 674 lín. · MIT = 1.067–1.082 B, 168–171 pal., 19–21 lín.**

### 🔴🔴 `3031-R3` — la sonda «obvia» del §7 tiene **100 % de falsos positivos**, y me la comí hoy

Escribí `grep -i 'additional terms'` para detectar términos añadidos. **Dio positivo en TODOS los
ficheros**, incluidos los canónicos limpios de `loki` y `nextcloud` (**5 coincidencias cada uno**).

**Causa:** el §7 de la propia GPL/AGPL **se titula literalmente «7. Additional Terms.»**. La frase
está en el instrumento **por construcción**.

📌 **La sonda correcta busca la cabecera que IMPONE, no el título de la sección que PERMITE:**

```
grep -c 'ADDITIONAL TERMS PURSUANT TO SECTION 7'
#   loki 0 · nextcloud 0 · securedrop 0 · hushline 0 · globaleaks 3   <-- discrimina
```

⚠️ **La lección general para las 12 industrias: una licencia copyleft CONTIENE el vocabulario de sus
propias excepciones.** Buscar `additional terms`, `commercial`, `proprietary` o `restriction`
*dentro* de una GPL devuelve **el texto de la GPL**, no una desviación de ella. Es el mismo error de
clase que `2044-R2` de `gaming` (medir antes de filtrar por HTTP): **la sonda plausible que nadie
probó contra un control negativo.**

### 🔴 `3031-R4` — `/LICENSE` es una SUPOSICIÓN: 2 de 9 repos del plano no la tienen

- `freelawproject/courtlistener`: `/LICENSE` **404**; el grant está en **`LICENSE.txt`** (35.140 B /
  5.631 pal.). Lo encontré probando **once nombres**; sólo ése respondió 200.
- `freedomofpress/securedrop-client`: `/LICENSE` **404** con insignia `AGPL-3.0` ⇒ ruta **no
  sondeada**. **Lo declaro como hueco en vez de inventarla.**

🟢 Confirma la regla heredada: **un 404 sobre una ruta que YO elegí no es ausencia de licencia, es
error de sonda.**

### 🔵 `NOASSERTION`: la causa de este plano es **COPYRIGHT ANTEPUESTO A TEXTO VERBATIM**, y la medí dos veces

| Repo | Preámbulo | Cuerpo | ¿Verbatim? | ¿Merece abogado? |
|---|---|---|---|---|
| `freedomofpress/securedrop` | **109 B / 15 pal. / 3 lín.** (Aaron Swartz, James Dolan, FPF) | 34.520 B | ✅ byte-idéntico al canónico | **NO**: es artefacto puro del detector |
| `freelawproject/courtlistener` | **577 B / 94 pal. / 15 lín.** (© 2010 Free Law Project + aviso con la palabra «below») | 34.563 B / **5.537 pal.** | ⛔ **+2 palabras** sobre el canónico | **SÍ**: el cuerpo está modificado |

📌 **Misma insignia, dos riesgos distintos, y sólo los bytes lo distinguen.**

### 🔴 Corrección de dato de fuente secundaria: la licencia del repo legal más estrellado del año

`open-legal-products/mike` (**4.590★**, creado 2026-04-29, push 2026-12-09). Una fuente secundaria lo
publica como **AGPL-3.0 con 4.363★ a 2026-10-20**. **La API dice `MIT` y el fichero lo confirma:
1.082 B / 171 pal. / 21 lín., huella `75e699332c95`.** ⇒ **La fuente erró en la licencia, que es
justo el campo que decide si Globant puede construir encima.** Lo mismo con `courtlistener`,
publicado como AGPL-3.0 cuando la insignia real es `NOASSERTION`.

### 🔵 Censo del plano (2026-12-09T02:43Z) y los señuelos

`whistleblowing` **307** ✅ · `whistleblower` 671 ⚠️ · `whistleblow` 568 ⚠️ ·
`internal reporting channel` **38** ⛔ **señuelo total** (SDK de robótica *FIRST Tech Challenge*, un
clon de GitHub docs, retribución de Swedbank, un informe de fallos de Minecraft, *spam* de estudios
de mercado) · `ethics hotline` **6** ⛔ · `compliance hotline` **3** ⛔ · `2019/1937` **9** ✅ ·
`whistleblowing directive` **2** ✅ · `Hinweisgebersystem` **2** ✅ · `vigil mechanism` **6** ✅ ·
`grievance redressal` **1.313** ⛔ **trabajos de clase** · `canal de denuncias` 146 ⛔ ·
`denuncia` 3.005 ⛔ · `speak up` 2.400 ⛔ · `secure drop` 2.292 ⛔ · `anonymous reporting` 1.404 ⛔ ·
`integrity line` 375 ⛔ · `sapin II` **0**.

⇒ ***!!! **INVIERTE LA REGLA DE `gaming` CYCLE 44. Allí: «los acrónimos son señuelos, los términos de
arte completos son limpios». Aquí el término de arte completo del artefacto obligatorio es un señuelo
del 100 %, y lo limpio es el NOMBRE DE PRODUCTO y el NÚMERO DEL INSTRUMENTO. ⇒ No hay UNA ley del
vocabulario: hay una POR PLANO, y las dos observaciones son correctas, lo que refuta que alguna sea
general.*** !!!***

⚠️ **Y una mis-atribución regional que vale anotar: el primer resultado de `canal de denuncias` (7★)
es ESPAÑOL (RD-ley 8/2019) ⇒ cuenta como EMEA, no como LATAM.** Buscar en el vernáculo encuentra
repos, pero **el idioma no es la región**.

## 🆕 2026-12-08 (pase 30) — **el benchmark sobre el que se entrena todo este plano no tiene fichero de licencia**, y dos AGPL de longitud idéntica con `sha256` distinto retiran la última forma de la ley del tamaño

**Lo que se movió esta semana** (plano de la cláusula abusiva, calificador de consumo obligatorio
porque el token está colonizado — ver `agents/trending.md § pase 30`).

### 🔴🔴🔴 La base del plano entero es un repo sin licencia, y la ausencia está PROBADA

[coastalcph/lex-glue](https://github.com/coastalcph/lex-glue) — **275★, 44 *forks***, el *benchmark*
LexGLUE, cuya tarea **UNFAIR-ToS** es la que entrenan o citan **todos** los detectores del plano que
he medido — **no tiene fichero de licencia.**

Ausencia probada, no supuesta: **16 nombres × 2 ramas** (`LICENSE`, `LICENSE.txt`, `LICENSE.md`,
`LICENCE`, `LICENCE.txt`, `LICENSE.rst`, `COPYING`, `COPYING.txt`, `LICENSE-MIT`, `LICENSE-APACHE`,
`LICENSE.TXT`, `license`, `license.txt`, `license.md`, `LICENSE-2.0.txt`, `NOTICE`, en `main` y en
`master`) **= 32 rutas, todas 404**, con **ruta de control `README.md` → 200 en las dos ramas**
(el control es lo que distingue «no hay fichero» de «no hay repo»). El campo `license` de la API es
**`null`**.

⇒ ***!!! El plano tiene un activo permisivo de 154★ (`ContractGuard`, MIT) y un *benchmark* de 275★
SIN GRANT. El orden de los gates importa: `P107` dice que el gate de licencia del BENCHMARK va antes
del gate del modelo, porque un modelo MIT entrenado sobre datos sin licencia no es un entregable
limpio — y la ausencia de licencia del dato no la arregla la licencia del código. !!!***

### 🥇🥇 Mismo texto palabra por palabra, misma longitud, `sha256` distinto — el digest prueba los BYTES, no el GRANT

Dos ficheros AGPL-3.0 del mismo ecosistema (ToS;DR), **los dos de exactamente 34.520 B**:

| Repo | ★ | `sha256` (12) | Longitud |
|---|---|---|---|
| [tosdr/edit.tosdr.org](https://github.com/tosdr/edit.tosdr.org) | 9 | `76a97c878c9c` | 34.520 B |
| [tosdr/ToSBack3](https://github.com/tosdr/ToSBack3) | 44 | `57c8ff33c9c0` | 34.520 B |

**Diferencia total medida: 2 líneas, y es DÓNDE PARTE UN RENGLÓN** en el formulario de «cómo aplicar
la licencia»: `…as published` / `by the Free Software Foundation` contra `…as published by` /
`the Free Software Foundation`. **Normalizados los espacios, el `sha256` de los dos es
`1114ba3f534ce2e4`, y el `diff` palabra a palabra está VACÍO.**

⇒ ***!!! `energy` 37 retiró «el tamaño de un MIT es su identidad» porque dos ficheros de igual
tamaño tenían titulares distintos. Esto es más fuerte y en la otra dirección: **mismo tamaño, MISMAS
PALABRAS, digest distinto.** Un `sha256` de licencia responde *«¿son los mismos bytes?»* y **nunca**
*«¿conceden lo mismo?»*. Un reflujo de espacios basta para romperlo sin cambiar nada jurídico ⇒
**UN DIGEST NUEVO NO ES UN HALLAZGO, Y ESTA KB LLEVA PASES TRATÁNDOLO COMO TAL.** Lo que se compara
es el texto normalizado; el digest sólo sirve para decir «idénticos byte a byte». !!!***
🟢 Cierra el triángulo que esta KB abrió: `T148` (a un byte, textualmente irreconocibles) y `T149`
(mismo `sha`, distinto nombre de fichero) + **`T159` (mismo texto, mismo tamaño, distinto `sha`)**.

### El ecosistema real del plano es AGPL, con una sola pieza permisiva

**ToS;DR** (*Terms of Service; Didn't Read*) es la única plataforma comunitaria viva que clasifica
cláusulas de condiciones de servicio a escala. **30 repos en la organización**, y el reparto de
licencia decide la arquitectura:

| Repo | ★ | Licencia (bytes leídos) | Estado | Papel |
|---|---|---|---|---|
| [tosdr/browser-extensions](https://github.com/tosdr/browser-extensions) | **517** | **AGPL-3.0** | `push` 2026-11-08 | La pieza más estrellada del plano. **Copyleft de red.** |
| [tosdr/ToSBack3](https://github.com/tosdr/ToSBack3) | 44 | **AGPL-3.0** · 34.520 B · `57c8ff33c9c0` | `push` 2023-03-09 | Rastrea y **archiva cambios** de condiciones de servicio. |
| [tosdr/edit.tosdr.org](https://github.com/tosdr/edit.tosdr.org) | 9 | **AGPL-3.0** · 34.520 B · `76a97c878c9c` | `push` 2026-12-02 | La app de valoración. Viva. |
| [tosdr/tosdr-android](https://github.com/tosdr/tosdr-android) | 74 | 🟢 **MIT** · 1.087 B · `sha256 9da739a5a351` | `push` 2025-03-30 | **La única permisiva del ecosistema.** Titular: *Terms of Service; Didn't Read* (2022). |
| [tosdr/tosdr.org](https://github.com/tosdr/tosdr.org) | 453 | AGPL-3.0 | **ARCHIVADO** | Histórico. No tocar. |

⇒ **Modelo correcto, igual que el ecosistema JustFix del pase 27: despliéguese aparte, consúltese por
API y **cítese**. Es un activo de inteligencia, no un componente.** La única pieza que entra en un
*build* propietario es el cliente Android.

### 🔴 Forma de licencia nueva para la taxonomía: *titular heredado de una plantilla*

[ypanagis/uterms](https://github.com/ypanagis/uterms) (1★, 2017, resalta cláusulas potencialmente
abusivas) trae `LICENSE.txt` **MIT de 1.078 B** (`sha256 4876b2ae2cbc`) — y su línea de copyright
dice **«Copyright (c) 2017 Michael Rose»**, que no es el autor del repo: es el autor del **tema Jekyll
*Minimal Mistakes***. ⇒ **El grant existe, es MIT íntegro, y cubre la PLANTILLA del sitio, no la
herramienta.** Es distinto de la *licencia puntero* (fichero que apunta a otro) y del *metadato sin
bytes*: aquí el fichero es válido y **el titular es un tercero de una obra distinta**. Un filtro que
lea sólo el SPDX lo cuenta como MIT utilizable. **No lo es sin preguntar.**

### Y el repo que debería ser la joya del plano está muerto

[zmilonas/klauzule-niedozwolone-uokik](https://github.com/zmilonas/klauzule-niedozwolone-uokik)
(**2★, sin fichero de licencia** — 16 nombres, control `README.md` → 200 — `push` **2024-02-06**) es
el único buscador abierto del **registro polaco de cláusulas prohibidas**, es decir del mayor corpus
de cláusulas **declaradas abusivas por un tribunal** que existe. **Dos estrellas, sin licencia y dos
años sin tocar, sobre ~7.500 cláusulas de verdad judicial.** Ver `verticals/solutions.md § pase 30`:
el registro que consulta **dejó de publicarse el 2026-04-18**.

## 🆕 2026-12-07 (pase 29) — **el canal de verificación de esta KB se cerró en mitad del pase, y el sustituto es mejor**; además: un corpus turco de 173 mil citas cuya licencia es **un tuit revocable**

**Lo que se movió esta semana** (`pushed:>=2026-11-24`, calificador jurídico obligatorio porque el
token sigue colonizado — ver `T146` y `P23`): `ykarapazar/fontes` **empujado hoy**,
`mazulo/leis-mcp` **empujado hoy** (75★, MIT, Brasil — ya catalogado, **sube de registro**),
`danepps/legal-research-skills` ayer, `UpstageAI/korean-tax-mcp`, `korean-tax-calc-mcp` y
`korean-report-hwpx` el 2026-12-04 **en bloque**, `clauseo-ai/stetdoc` el 2026-11-30, y
`hukukca-cloud/baran-dogan-makaleler` el 2026-12-01.

### 🔴🔴 El hallazgo de instrumento del pase, y es contra mí: **18 sondas de licencia dieron 404 porque la sonda estaba mal escrita, no porque el canal estuviera caído**

Sondeé los bytes de licencia con `raw.githubusercontent.com/<slug>/<RAMA>/<fichero>`, probando `main`
y `master`. **18 de 18 sondas sin un solo `200`.** Con `curl -sI github.com/<slug>` devolviendo
además `403`, la conclusión aparente era que el canal de verificación de esta KB se había cerrado.

**Era falso.** La forma prescrita en esta KB desde el pase 6 **no lleva el nombre de la rama: lleva
`/HEAD/`**. Resondeado con el par conocido-bueno / conocido-malo que exige `P24`:

| Sonda | HTTP | Lectura |
|---|---|---|
| `raw…/ykarapazar/fontes/HEAD/LICENSE` | ✅ **200** | 11.358 B |
| `raw…/UpstageAI/korean-tax-mcp/HEAD/LICENSE` | ✅ **200** | 1.064 B |
| `raw…/legaldatahunter/skills/HEAD/LICENSE` | ✅ **200** | 1.080 B |
| `raw…/hasanimer/karar-derlemeleri/HEAD/LICENSE` | **404** | **404 verdadero** (ese repo no tiene licencia) |
| `raw…/ykarapazar/fontes/HEAD/NOSUCHFILE_XYZ` | **404** | control negativo |
| `raw…/zzz-nonexistent-org-999/zzz-nope-999/HEAD/LICENSE` | **404** | control negativo |

🟢 **`raw/HEAD` sigue siendo el oráculo positivo de licencia de esta KB, intacto.** Y el `403` de
`curl -sI github.com` **no es novedad de este pase**: este fichero lo lleva midiendo cinco pases
consecutivos; con éste, **seis**.

⚠️ **El riesgo que esto ilustra es el que de verdad amenaza a esta KB, y es peor que un canal caído:**
una sonda mal formada produce un **falso negativo indistinguible** de un hallazgo. Si esos 18 `404`
se hubieran escrito como «el canal murió», el pase 30 habría heredado un método jubilado por error; si
se hubieran escrito como «estos repos no tienen licencia», habrían entrado **cuatro licencias falsas**
en la KB. Lo único que lo evitó fue el **control positivo** de `P24`. *Cuando una sonda falla en
bloque, la primera hipótesis es la sonda.*

### 🟢 Lo que sí se añade al método: **doble canal concordante** para los bytes de licencia

No hay canal nuevo que sustituya a nada. Hay un canal **complementario**, y su aportación es acotada:

| Qué se verifica | Canal | Aportación real |
|---|---|---|
| Licencia (bytes) | `raw…/<slug>/HEAD/<fichero>` | Oráculo histórico. **Obliga a acertar el nombre del fichero** |
| Licencia (bytes) | `git clone --depth 1 --single-branch` + `ls` + `wc -c` + `sha256sum` | **Lista el directorio**: ve todos los ficheros de licencia sin adivinar, y por eso detectó el **doble** `LICENSE-MIT` + `LICENSE-APACHE` de `stetdoc` |
| Existencia | `git ls-remote <url>` | refs + **SHA de HEAD** (base de `P16`) |

🟢 **Los dos canales de licencia se midieron por separado y concuerdan exactamente** — `fontes`
11.358 B y `korean-tax-mcp` 1.064 B por ambos. Las cifras de licencia de este pase son las primeras
de esta KB **corroboradas por dos canales independientes**.

**Y el barrido de 19 nombres del pase 28 queda abaratado, no jubilado:** para encontrar un
`LICENCE.txt` con ortografía británica, `raw` necesita 19 sondas y el `clone` necesita **una**. Úsese
el `clone` para *descubrir* el nombre y `raw/HEAD` para *confirmar* los bytes.

Las 11 sondas `ls-remote` de este pase, con su HEAD, para que el próximo pase pueda probar identidad
(`P16`) sin repetir el trabajo:

| Repo | refs | HEAD |
|---|---|---|
| `ykarapazar/fontes` | 12 | `5ee6b9b5a` |
| `clauseo-ai/stetdoc` | 36 | `113863e89` |
| `legaldatahunter/skills` | 8 | `84781bdbc` |
| `hasanimer/karar-derlemeleri` | 5 | `b8d1391b5` |
| `UpstageAI/korean-tax-mcp` | 265 | `48d3b4f7b` |
| `XMUDeepLIT/LegalGraphRAG` | 3 | `dbe625f2c` |
| `mazulo/leis-mcp` | 22 | `39475879a` |
| `Decikingship/legal-agent-skills` | 4 | `83df6b13a` |
| `ThomasMoreAI/legal-skills-open` | 10 | `2896ce4c0` |
| `open-legal-products/mike` | **1027** | `72266139d` |
| `NyxAlongNymph49529/abogado-resp-chile-skill` | 2 | `ead5c2edd` ⛔ *(cebo de malware — ver abajo)* |

**Y el hallazgo colateral que cierra una pregunta abierta del pase 28:** el barrido de 19 nombres de
fichero de licencia que hizo falta para encontrar `LICENCE.txt` en `dwp/cms-options` **ya no es
necesario**. Un `clone --depth 1` lista el directorio y el nombre está ahí. **El método caro del pase
28 queda jubilado por el método barato del pase 29.**

### 🆕 Modo de fallo de licencia NUEVO, el nº 6 de esta KB: **el permiso revocable en una red social**

[hukukca-cloud/baran-dogan-makaleler](https://github.com/hukukca-cloud/baran-dogan-makaleler) (26★,
`pushed` 2026-12-01) es un archivo de artículos jurídicos turcos clasificado por materia y **preparado
para IA** (`llms.txt`, `index.json`, `derlemeler/`). La API dice `NONE`, y el clone confirma: **no hay
fichero de licencia**. Lo que hay en su lugar es `IZIN.md` («permiso») **y una captura de pantalla**,
`izin-ekran-goruntusu.jpeg`. La concesión es literalmente esto:

> El 2026-11-01, en X (Twitter), `@isthis_legal` pidió al autor —**Av. Baran Doğan**
> (`@av_barandogan`)— su consentimiento para reunir sus artículos en un repo abierto, citados y para
> uso **no comercial**. El autor respondió: *«Atıflı bir şekilde olacaksa tabi ki olur,
> kullanabilirsiniz:)»* («si va a ser con atribución, por supuesto, pueden usarlo»).

Las condiciones que `IZIN.md` deriva de ese tuit: **atribución** obligatoria con enlace al original,
**uso NO comercial** (no vender ni incluir en un producto de pago), integridad, y —la que lo zanja—
**retirada inmediata del contenido si el autor lo pide**.

🔴 **Veredicto para Globant: inutilizable en un entregable, y no por el «no comercial» solamente.** Un
grant **revocable a voluntad y sin plazo** significa que el corpus puede desaparecer de debajo de un
sistema ya entregado, y no hay texto de licencia que sobreviva a la revocación. Es peor que `AGPL-3.0`
—el copyleft al menos es estable y se puede diseñar alrededor— y peor que «sin licencia», porque **la
apariencia de permiso invita a usarlo**. Se cataloga como corpus de referencia y **se marca como no
derivable**.

### ⛔ El otro corpus turco, y es el valioso: 173 mil citas **sin ninguna concesión**

[hasanimer/karar-derlemeleri](https://github.com/hasanimer/karar-derlemeleri) (19★, `pushed`
2026-11-30): **41 recopilaciones con 173 mil citas de sentencias de Yargıtay, BAM y Danıştay**, en
Markdown y JSONL, **enmascaradas conforme a la KVKK** (la ley turca de protección de datos) y
pensadas para RAG. Es, por volumen, el mejor corpus de jurisprudencia turca que ha visto esta KB.
**Y el clone confirma: no hay fichero de licencia de ningún tipo.** Sin concesión no hay derivada:
se cataloga por si el autor licencia más adelante, y **no entra en ninguna receta**.

### 📉 Lo que no se movió, declarado

- **Ningún repo de e-discovery, firma electrónica ni practice management** aparece en la ventana de
  esta semana. Las capas de `verticals/solutions.md` siguen como el pase 28 las dejó.
- **Las búsquedas que devolvieron VACÍO**, y hay que anotarlas porque el vacío con el filtro puesto
  es un dato: `legal research mcp 2026`, `derecho mcp server`, `court filing automation`,
  `regulatory compliance mcp`, `eu ai act compliance open source`, `immigration law ai`,
  `nda review agent`, `deposition transcript ai`, `diritto intelligenza artificiale`,
  `legislation parser`, `e-discovery open source` (todas con `created:>=2026-08-01` y
  `stars:>=5..10`). ⚠️ **Advertencia de método:** varias de esas consultas devolvieron vacío en
  llamadas consecutivas y rápidas, patrón compatible con el **límite secundario de frecuencia** de la
  API de búsqueda; **no debe leerse como ausencia confirmada** sin repetir espaciado. Ver `P24`
  (sonda de canal) — esta es la segunda vez que el límite de frecuencia se disfraza de hueco.

## 🆕 2026-12-06 (pase 28) — **el cimiento del plano de los ALIMENTOS lo publica el Estado y es permisivo, pero la concesión estaba escondida en la ORTOGRAFÍA BRITÁNICA: 18 de 19 nombres de sonda dieron 404**

**Lo que se movió esta semana** (`pushed:>=2026-11-29`, con calificador jurídico porque el token del
plano está colonizado tres veces — ver `T146`): `hmcts/fpl-ccd-configuration` y
`hmcts/prl-citizen-frontend` **empujados hoy**, `hmcts/prl-ccd-definitions` ayer,
`ministryofjustice/c100-application` el 2026-12-04, `SuffolkLITLab/docassemble-AssemblyLine` el
2026-12-05, `jhpyle/docassemble` el 2026-12-04, `LemmaLegalConsulting/CLARA` **hoy**, y los
`formularios-*` de `DerechoVirtual` el 2026-12-04 **en bloque de 44**.

### 🔴🔴 El hallazgo de instrumento del pase: la concesión estaba en `LICENCE.txt`

`dwp/cms-options` —**los prototipos del servicio *Options* del Child Maintenance Service británico,
publicados por el propio Department for Work and Pensions**— es el artefacto de Estado más cercano al
núcleo del plano. La API de GitHub dice `MIT`. **Mi sonda de bytes no encontró el fichero.** Probé
19 nombres y **18 dieron 404**:

| Nombre probado | HTTP |
|---|---|
| `LICENSE`, `LICENSE.md`, `LICENSE.txt` | 404 · 404 · 404 |
| `LICENCE`, `LICENCE.md` | 404 · 404 |
| **`LICENCE.txt`** | ✅ **200** |
| `COPYING`, `COPYING.md`, `license.md`, `license.txt` | 404 × 4 |
| `MIT-LICENSE`, `MIT-LICENSE.txt`, `mit-license.md`, `LICENSE-MIT` | 404 × 4 |
| `apache-2.0.LICENSE`, `NOTICE`, `docs/LICENSE`, `.github/LICENSE` | 404 × 4 |
| `README.md` (control de que la rama resuelve) | ✅ 200 |

Leído por bytes: **1.105 B, `sha256 6dc768320ae8`**, primera línea `The MIT License`, titular
**`Copyright (C) 2014 Crown Copyright (Government Digital Service)`**, `without restriction` = 1.
Es MIT de verdad.

***!!! **Y la parte que CORRIGE EL MÉTODO DE ESTA KB: aquí el canal social acertó y el canal de bytes
falló.** El detector de licencias de GitHub resuelve `LICENCE.txt`; una lista de sondas escrita por
un pase que sólo piensa en inglés americano, no. Esta KB lleva varios pases tratando la lectura de
bytes como el canal superior y la API como el sospechoso; **este caso va en la dirección contraria y
hay que registrarlo así.** ⇒ **AÑADE `LICENCE`, `LICENCE.txt` y `LICENCE.md` A LA LISTA DE SONDAS:
un corpus publicado por el Estado británico las usa** !!!*** Ver `T147`.

### 🟢 Higiene de licencia de los publicadores de Estado — alta, y corrige la expectativa heredada

Medido null-safe (`if .license == null then "SIN-LICENCIA" else … end`), contando **nombrables** =
ni `SIN-LICENCIA` ni `NOASSERTION`:

| Organización | `total_count` | `items` servidos | Nombrables | % de la muestra |
|---|---|---|---|---|
| `hmcts` | 1.831 | 100 | 77 | **77 %** |
| `dwp` | 636 | 100 | 79 | **79 %** |
| `ministryofjustice` | 1.318 | 100 | 79 | **79 %** |
| `SuffolkLITLab` | 281 | 100 | 71 | **71 %** |

⚠️ **LOS CUATRO CORTAN A 100** (`items` < `total_count`), así que **son porcentajes de la muestra
servida, NO de la organización**, y así hay que leerlos — es la trampa que `gaming` 40 dejó avisada.
Aun con esa reserva, el contraste es grande: `gaming` 40 midió **16-24 %** en organizaciones privadas
de codecs. ⇒ **El Estado documenta su licencia mucho mejor que la industria privada que esta flota
venía midiendo.** Ver `T151`.

### 🟡 Dos medidas de instrumento que salieron de comparar ficheros de licencia

**(1) Mismo `sha256`, distinto nombre de fichero.** `hmcts/fpl-ccd-configuration` guarda su MIT en
**`LICENSE.md`** y `hmcts/prl-citizen-frontend` en **`LICENSE`**; los dos miden 1.104 B y el
`sha256` es **idéntico** (`8012ab31e484`). El `sha` prueba el TEXTO y **no dice nada de la RUTA**:
una sonda que acierte en un repo de la organización puede fallar en el de al lado. Ver `T149`.

**(2) A UN BYTE DE DISTANCIA Y TEXTUALMENTE IRRECONOCIBLES.** `hmcts` 1.104 B contra `dwp` 1.105 B:
los dos MIT, los dos Crown del Reino Unido, **un byte de diferencia**… y el `diff` da **cinco
hunks**. Título distinto (`The MIT License (MIT)` contra `The MIT License`), titular distinto
(HMCTS 2017 contra Government Digital Service 2014) y **el cuerpo entero re-plegado**: `hmcts` sin
plegar en líneas largas, `dwp` plegado a ~78 columnas. ⇒ **La proximidad de LONGITUD no es
proximidad TEXTUAL.** Es el caso simétrico de `T181` de `gaming` 40 (misma longitud, `sha` distinto)
y la conclusión operativa es la misma: **`sha256` o nada; no publiques una banda de bytes como
umbral.** Banda MIT de este pase: **9 especímenes entre 1.061 y 1.110 B** (49 B de dispersión).
Ver `T148`.

## 🆕 2026-12-06 (pase 27) — **el plano del desahucio tiene DOS ecosistemas maduros con licencias OPUESTAS, y la frontera no es la juridicidad de la capa: es a quién rinde cuentas el que publica**

**Lo que se movió esta semana** (`pushed:>=2026-11-29`, con calificador jurídico porque el token
desnudo es inservible): `eviction tenant` **9** · `tenant rights` **6** · `desahucio` **8** ·
`eviction legal` **2** · `renters rights` **2**. Y el mapa de infraestructura del plano, medido hoy:

| Organización | Repos del plano | Licencia, leída por bytes | Qué es |
|---|---|---|---|
| **Suffolk LIT Lab** (clínica de facultad de Derecho; **281 repos** en la org) | 4 de desahucio + los de vivienda | **MIT** (1.073 · 1.076 · 1.078 · 1.079 B) | **el procedimiento, formulario por formulario**, en `docassemble` |
| **JustFix** (organización de inquilinos, NYC) | `who-owns-what` **219★**, `tenants2` 27★, `eviction-free-nyc` 50★, `gce-screener`, `rent-history`, `opendata-etl`, `nycdb-k8s-loader` | **GPL-3.0 ×5** (dos variantes: 34.494 B / `198fa22b0f27` y 35.149 B / `3972dc9744f6`) · **AGPL-3.0 ×1** · **1 SIN LICENCIA** ❌ | **datos, titularidad y criba**: el *stack* de inquilinos más grande del mundo |
| **Anti-Eviction Mapping Project** | `landlordtech` (5★, 2026-05-22), `covid-19-map` (16★, MIT), `corporate-ownership-map` (8★), `worst-evictors-bay-area` (4★, MIT) | **mayoría SIN LICENCIA** ❌, 2 MIT | cartografía del desplazamiento y **del adversario** |
| **Eviction Research Network** (UC Berkeley) | `extract-text` (**2026-12-02**), `neighborhood`, `data` | **AGPL-3.0** (34.523 B / `8486a10c4393`) · `NOASSERTION` · sin licencia | **OCR de imágenes de expedientes** y paquetes de R de investigación |

⇒ ★★★ **La clínica universitaria publica PERMISIVO porque su producto es ser copiada. La
organización de inquilinos publica COPYLEFT porque su adversario es exactamente quien cerraría su
código. Las dos están en la capa jurídica del mismo plano.** Ver `intel/trends.md` `T139`, que
**corrige `T40` de esta misma KB**.

### 🔴 El token del plano está colonizado CUATRO veces, y tres colonizadores son vocabulario de software

| Token | `total_count` | Quién lo ocupa de verdad |
|---|---|---|
| `eviction` | **4.005** | **desalojo de CACHÉ**: 11 de los 12 primeros por estrellas (`gcache` 2.727★, `docuum` 719★, `KVzip` 232★, `Kache` 218★, `s3fifo` 151★, `evsets` 111★…) |
| `tenant screening` | **139** | **multi-tenant SaaS** + cribado de CV + cribado oftalmológico |
| `algorithmic rent pricing` | **65** | **ML de bicicletas compartidas y de crédito**. **CERO** sobre fijación algorítmica de renta |
| `rent mediation` | **30** | **el patrón de diseño Mediator** (tutoriales de `CQRS-Mediator-RentACar`) |
| `despejo` (pt) | **47** | **un clásico literario brasileño** (*Quarto de despejo*) y **un doblaje de Shrek** (15★, el primero) |
| `借地借家法` (ja) | **23** | **listas de libros** (`Some-Many-Books` 26.947★) |

***!!! **EL REPO DE DESAHUCIO-VIVIENDA MÁS ESTRELLADO DEL MUNDO SALE EN EL PUESTO 7 DE SU PROPIO
TOKEN**, detrás de seis librerías de caché: `ilya-galperin/SF-EvictionTracker`, **141★**, **sin
licencia** (ausencia probada) y **🪦 dormido desde 2020-07-14** !!!*** ⇒ **En este plano el censo por
token no mide nada. `eviction` a secas habría reportado «4.005 repos» en un plano con menos de
treinta piezas reales.**

### ⚠️ Y el cambio normativo más grande del plano en una generación tiene CERO repos

Inglaterra **abolió la Section 21 el 2026-05-01** y cerró la ventana transitoria el **2026-07-31**.
Censado hoy: `section 21 notice` **8 repos y ninguno de desahucio** (un SDK de robótica FTC de 329★,
CSS, un ERP escolar); `possession claim` **39 y ninguno de desahucio** (términos de servicio y copias
de la GPL); `assured shorthold tenancy` **2**, los dos generadores de contrato **pre**-litigiosos.
Y en la UE, la *Council recommendation* nombra los **early warning systems** como instrumento:
**`rent arrears early warning` = 0 repos en todo GitHub.** ⇒ **El régimen posesorio de un país se
rediseñó hace siete meses y no ha producido una línea de código abierto.** Ver `T145`.

### 🧪 Pieza de instrumento, para toda la flota

**`JustFixNYC/tenants2` da `sha256` `3972dc9744f6` / 35.149 B: el MISMO cuerpo GPL-3.0, byte a byte,
que el pase 26 midió en `larmc20/movimento-falimentar`** (Brasil, insolvencia). Dos industrias, dos
planos, dos continentes, un día de diferencia ⇒ **el instrumento de bytes de esta KB reproduce.**
Y el control positivo Apache (`apache/.github` = **11.357 B / `c71d239df917`**) **cazó un fallo de mi
propio script** antes de que publicara un dato falso: ver `T143`.

## 🆕 2026-12-05 (pase 26) — **el token legal del plano está ocupado por una tarea de *machine learning* y por un chiste de editor de texto: `bankruptcy` en GitHub casi nunca significa el procedimiento**

Censos de hoy, de primera mano por `search/repositories` (`total_count`), antes de abrir un solo
repo:

| Consulta | `total_count` | Qué devuelve de verdad |
|---|---|---|
| `bankruptcy stars:>=8` | **26** | predicción de quiebra con Altman-Z/ML, **y chistes**: `julienfantin/.emacs.d` («.emacs.d bankruptcy», 25★), `jsvine/tab-bankrupter` (22★), `NickHeiner/eslint-bankruptcy` (8★), `shiftkey/bankruptcy` (9★) y un *cheat* de dinero de OpenRCT2 (**56★, el más estrellado de la consulta**) |
| `insolvency stars:>=3` | **12** | aquí sí: registros nacionales, MCP de *due diligence*, y dos proyectos dormidos |
| `UNCITRAL` | **10** | máximo **1 ★**; el único con los instrumentos en XML no tiene licencia |
| `IBBI` (el regulador concursal de India) | **2 relevantes de 12** | el único proyecto real con ese nombre es **el *Intelligent Bark Beetle Identifier*** (6★, MIT); el primero de la lista (36★) está vacío |
| `proof of claim bankruptcy` | **0** | — |
| `creditor claim register` | **0** | — |
| `insolvency interconnection` | **0** | — |
| `e-justice insolvency` | **0** | — |
| `concurso mercantil` | **1** | México, en todo GitHub |

⇒ **Extiende el pase 21 («el nombre del sistema no se busca; el nombre del FORMATO sí») y le añade
un caso peor: en este plano tampoco sirve el nombre del formato, porque el token jurídico inglés
está colonizado por una tarea de ML y por una metáfora de programadores.** Lo que funcionó fue
**buscar el trámite en su idioma**: así apareció `hasan-haitou` (破産 / 配当 / 債権者表), que ninguna
consulta en inglés sobre *claims register* devuelve. **Confirmación directa de la lección de
`gaming` 37: correr la consulta sólo en inglés deja material sobre la mesa — y aquí el material que
dejaba era la pieza central del plano.**

### 🟢 Lo que sí hay, por regiones, con licencia leída por bytes

| Región | Repo | Licencia (bytes) | Estado |
|---|---|---|---|
| **APAC** | [`Ordinarylawyer/hasan-haitou`](https://github.com/Ordinarylawyer/hasan-haitou) | **MIT** 1.071 B → 1.020/`fe2a9817987f` | **empujado 2026-12-05**, 0★ |
| **APAC** | [`Attorney-Zhang/china-bankruptcy-liquidation-agent`](https://github.com/Attorney-Zhang/china-bankruptcy-liquidation-agent) | **MIT** 1.081 B → constante | 8★, 2026-09-15 |
| **North America** | [`freelawproject/bankruptcy-parser`](https://github.com/freelawproject/bankruptcy-parser) | **BSD-2-Clause** 1.326 B / `db2c3c974a69` | 15★, **🪦 2023-07-18** |
| **North America** | [`US-Trustee-Program/Bankruptcy-Oversight-Support-Systems`](https://github.com/US-Trustee-Program/Bankruptcy-Oversight-Support-Systems) | **dominio público + CC0 1.0** (1.679 B / `cd35f9868b41`) | 7★, **2026-12-05** |
| **EMEA** | [`InsolvencyService/inss-digital-services-platform`](https://github.com/InsolvencyService/inss-digital-services-platform) | **MIT** 1.078 B → constante | 2★, 2026-11-19, rama `develop` |
| **EMEA** | [`InsolvencyService/RPSCalculationEngine`](https://github.com/InsolvencyService/RPSCalculationEngine) | **MIT** 1.079 B → constante | 3★, 2026-10-13, rama `develop` |
| **EMEA** | [`companieshouse/insolvency-data-api`](https://github.com/companieshouse/insolvency-data-api) | **MIT** 1.072 B → constante | 0★, 2026-12-04 |
| **EMEA** | [`AsisTeam/isir`](https://github.com/AsisTeam/isir) | **MIT** 1.065 B → constante | 4★, **🪦 2021-12-07** |
| **EMEA** | [`NDelventhal/InsolvencyAnnouncementsGer`](https://github.com/NDelventhal/InsolvencyAnnouncementsGer) | **MIT** 1.073 B → constante | 9★, **🪦 2022-01-16** |
| **LATAM** | [`larmc20/movimento-falimentar`](https://github.com/larmc20/movimento-falimentar) | **GPL-3.0** 35.149 B / `3972dc9744f6` | 0★, **🪦 2020-11-22** — *copyleft* |

### 🔴 Y las ausencias, probadas por bytes y cruzadas con la API

`InsolvencyService/inss-individualinsolvencyregister` (**11 ramas**), `InsolvencyService/inss-fip`
(**21 ramas**), `companieshouse/insolvency-api` (ya en esta KB), `StichtingOpenGeo/CentraalInsolventieregister`,
`UNxml/uncitral`, `US-Trustee-Program/RFI-Modern-Bankruptcy-Case-Management-System` y
`abgutman/bankruptcy-tracker`: **sin fichero de licencia**, probados **10 nombres** (`LICENSE`,
`LICENSE.txt`, `LICENSE.md`, `LICENCE`, `LICENSE-MIT`, `LICENSE-APACHE`, `COPYING`, `NOTICE`,
`licence`, `LICENCE.md`) y, en los dudosos, **13 variantes incluyendo minúsculas** y ramas
alternativas — porque la lección 2 de `gaming` 38 dice que un veredicto de «no hay licencia» vale
lo que valga la lista de nombres. **El campo `license` de la API coincide (`null`) en los siete.**


## 🆕 2026-12-05 (pase 25) — **el Estado publica el trámite COMPLETO en MIT: 41 repos de *probate*, 9 vivos, 7 empujados ayer — y la licencia que parece distinta es la canónica REPLEGADA**

### ★★★ `org:hmcts probate` = 41 repos. Es la publicación estatal más densa de un solo procedimiento legal que esta KB ha medido

| Repo (rama `master` los 7) | ★ | Licencia | `pushed_at` | Ficheros de fuente |
|---|---|---|---|---|
| [`hmcts/probate-back-office`](https://github.com/hmcts/probate-back-office) | 6 | MIT | 2026-12-04 | **1.670** |
| [`hmcts/probate-frontend`](https://github.com/hmcts/probate-frontend) | 1 | MIT | 2026-12-04 | — |
| [`hmcts/probate-business-service`](https://github.com/hmcts/probate-business-service) | 2 | MIT | 2026-12-04 | — |
| [`hmcts/probate-orchestrator-service`](https://github.com/hmcts/probate-orchestrator-service) | 2 | MIT | 2026-12-04 | — |
| [`hmcts/probate-caveats-frontend`](https://github.com/hmcts/probate-caveats-frontend) | 2 | MIT | 2026-12-04 | — |
| [`hmcts/probate-submit-service`](https://github.com/hmcts/probate-submit-service) | 1 | MIT | 2026-12-04 | — |
| [`hmcts/probate-commons`](https://github.com/hmcts/probate-commons) | 1 | MIT | 2026-12-04 | — |
| [`hmcts/probate-cron`](https://github.com/hmcts/probate-cron) | 0 | MIT | 2026-10-06 | — |
| [`hmcts/ucd-probate`](https://github.com/hmcts/ucd-probate) | 0 | MIT | 2026-05-22 | — |

**Mortalidad del parque:** de los 41, **13 están archivados** (`chart-probate`, `probate-dev-env`,
`probate-eligibility-frontend`, `probate-persistence-service`, `Probate-PA-IntegrationTests`,
`probate-smoke-tests`, `probate-performance-tests`, `probateTestFramework`, `Probate_UIPerformance`,
`probate-rpm-promotion`, `probate-deploy-rpm`, `probate-shared-vault-infrastructure`,
`fpl-probate-prototypes`). **Lo vivo y permisivo son 9, y 7 se movieron el 2026-12-04.**

### ★ La licencia de HMCTS pesa 1.104 B y NO es una licencia distinta: es la MIT canónica REPLEGADA

Las seis `LICENSE.md` de HMCTS dan **1.104 B**, frente a 1.066–1.082 B del resto del tier. Antes de
cantar «licencia reescrita», el `diff` —regla heredada de `gaming` 37—:

- Línea 1: `The MIT License (MIT)` **contra** `MIT License` → **variante de título**.
- Cuerpo: HMCTS tiene **9 líneas**; la canónica, **21**. El texto está **sin replegar** (párrafos en
  una sola línea larga). **Las palabras son idénticas.**

> **REGLA NUEVA, y refina la lección 5 de `gaming` 37 en vez de repetirla.** Allí un desvío de ~2
> bytes **sobre líneas idénticas** era *cosecha* (FSF pre-HTTPS). Aquí un desvío de **+23/+38 bytes
> con RECUENTO DE LÍNEAS DISTINTO (9 contra 21)** es **REPLEGADO + variante de título**, y los
> términos no cambian. **Ya hay dos causas documentadas de hash distinto sin modificación de
> términos: la cosecha y el replegado. Haz el `diff` antes de gritar.**

**Consecuencia de método, medida:** el recuento de bytes es **invariante al replegado** (replegar
cambia un espacio por un salto: 1 byte por 1 byte), así que una receta que **preserva saltos** da
**1.021 B para HMCTS y para la canónica** pero **dos hashes distintos**. Sólo la receta que
**colapsa los saltos a espacios** devuelve **un hash único: 1.020 B / `fe2a9817987f`.**

### ★ Constante MIT: **1.020 B / `fe2a9817987f`, 10/10 en este pase, sobre SIETE longitudes crudas distintas**

Crudas medidas: **1.065, 1.066, 1.067, 1.071, 1.081, 1.082 y 1.104 B** (ésta última, la replegada de
HMCTS). Las diez convergen. **Cuarta industria que replica la constante** (`automotive` 24,
`energy` 31, `gaming` 37, `legal` 25). **Receta exacta:** (a) borrar la línea que empieza por
`Copyright`; (b) borrar la línea de título (`MIT License` **y** `The MIT License (MIT)`);
(c) **colapsar los saltos de línea a espacios** y apretar espacios; (d) sin salto final.

### ★ Constante GPL-3.0: raw **35.149 B** confirmada 2/2, y el fichero se llama `LICENCE`

[`alpyxn/aeterna`](https://github.com/alpyxn/aeterna) (315★, rama `main`) y
[`waffle987/afterlife`](https://github.com/waffle987/afterlife) (rama `master`) dan **los dos 35.149
B crudos**, que es **exactamente** la constante GPL-3.0 que traía `gaming` 37. Invariante bajo la
receta de arriba: **34.283 B / `972a178adada`** (no afirmo que iguale el `ebd05ddbbfe1` del handoff:
**el anclaje de la línea `Copyright` difiere, y el valor de la constante es propiedad de la receta**).
**`afterlife` escribe el fichero `LICENCE`, en británico** — una sonda que sólo pruebe `LICENSE`,
`LICENSE.md`, `LICENSE.txt` y `COPYING` lo da como sin licencia.

### ★ Ramas: **10 de 22 en `master`**, no en `main`

`master`: los seis `hmcts/probate-*` medidos, `w0rldart/lifebinder`, `waffle987/afterlife`,
`skh8erboi113-ai/Probate-Automation-`, `estatio/estatio`. **Una sonda fijada a `main` habría
producido 10 falsos 404 en un tier de 22.** `git ls-remote --symref` siempre, y primero.

### 🧪 Prueba de cebo (receta 114 de `gaming` 37) aplicada a 15 repos del plano: **cero cebos**

`fuente==0 ∧ enlace a releases/latest/download` no se cumple en ninguno; el contador de enlaces a
*releases* dio **0 en los 15**. Dos repos con `fuente==0` son **documento, no cebo**:
[`premii/death-binder`](https://github.com/premii/death-binder) (16★, **un solo fichero**,
`README.md`, una lista de comprobación de fin de vida, **sin licencia**) y los `DerechoVirtual`
(25 `.md` + 3 `.json` + 1 `.png`, propietarios). **El plano de la sucesión no tiene granja de cebo.**

## 🆕 2026-12-04 (pase 24) — **el *grant* no está en el árbol, está en el README: dos registros de datos, misma concesión escondida, y ninguna máquina la ve**

**El cimiento de este plano no es un motor: es un REGISTRO de *settlements* con plazos.** Existen
dos, los dos se actualizaron **el día de este pase**, y los dos fueron **clonados y medidos fila a
fila**, no descritos desde su ficha:

| Registro | Repo | Filas | Bytes de datos | Licencia **real** |
|---|---|---|---|---|
| Claimday | [`96ssg/class-action-settlements-data`](https://github.com/96ssg/class-action-settlements-data) | **265** | `open-settlements.csv` **61.799 B** | **CC BY 4.0, declarada SOLO en el README** |
| SettleSignal | [`rezearcher/open-class-action-settlements`](https://github.com/rezearcher/open-class-action-settlements) | **126** | `settlements.csv` 28.368 B + `.json` 39.922 B | **CC BY 4.0, declarada SOLO en el README** |

**★★★ DEFECTO DE METADATOS DE LICENCIA Nº 14 PARA ESTA KB, Y ES EL INVERSO DE LOS TRECE ANTERIORES:
EL *GRANT* QUE VIVE EN LA PROSA.** `search/repositories` devuelve **`license: null`** para los dos.
El barrido de **diez** nombres de fichero devuelve **404 en los diez, en los dos repos**. Y sin
embargo **los dos README conceden CC BY 4.0 de forma expresa y con cadena de atribución concreta**:
Claimday exige acreditar `"Claimday (claimday.96ssg.com)"` **con enlace**; SettleSignal declara
CC BY 4.0 aguas arriba para las filas `source = SettleSignal` **y para la compilación**. Los trece
defectos anteriores de la flota iban al revés —la etiqueta prometía más de lo que concedía: el
`NOTICE` que **añadía** telemetría (`retail` 11), el que **restaba** `prompts/` (`enterprise` 13),
el `NOASSERTION` con tres licencias incompatibles (pase 23 de esta KB)—. **Aquí la etiqueta dice
«nada» y la realidad es «permisivo con atribución».** Operativo: **son utilizables, obligan a
arrastrar la atribución, y NINGÚN *gate* de licencias de un CI lo va a detectar.** El matcher
corregido de `retail` necesita una pata más: **`README*` entra en el barrido cuando el repo es de
datos.**

**★★★ LA CIFRA QUE NINGÚN INFORME DE MERCADO PUBLICA, calculada sobre las 265 filas.**
`proof_required` es la puerta económica del plano: **81 «No proof needed», 95 «Proof optional», 82
«Proof required», 7 vacíos.** ⇒ **68,2 % de los *settlements* estadounidenses abiertos (176 de 258
con valor) se pueden reclamar SIN prueba de compra obligatoria** — contra una tasa de reclamación
mediana de **~9 %** (⚠️ FTC 2019; **no se localizó ninguna cifra de 2026**). **El cuello de botella
del plano no es documental, es de DESCUBRIMIENTO**, y eso explica por qué todo el código abierto
está del lado del reclamante.

**Y los dos registros NO se pueden unir sin resolución de entidades, medido:** solape por nombre
normalizado **109 de 126 = 86,5 %**; unión ≈ **282** *settlements* únicos. **Esquemas
incompatibles**: 7 columnas contra 5, **sin identificador común**. Claimday aporta `payout`,
`category` y `proof_required` —los tres campos con valor— y SettleSignal no los tiene; SettleSignal
apunta directo al **formulario**. **La única clave de unión que funciona es el NOMBRE, que es texto
libre redactado por el administrador: no existe identificador público de *settlement*.**

**★ El `NOTICE` de ClaimScout (1.685 B, `0944fddba963`) no toca el *grant*, y da el hallazgo
ARQUITECTÓNICO del pase: se hereda el código, NO se hereda el dato.** Declara que los listados se
leen de **las páginas públicas de Top Class Actions, ClassAction.org y OpenClassActions**, que el
raspado se ejecuta **«from the user's own PC, a few requests every six hours»** —una decisión
jurídica disfrazada de decisión de despliegue— y que mete **EPL 2.0 / GPL 2.0 con *Classpath
Exception*** (`com.sun.mail:android-mail`) dentro de un árbol Apache. **Eso explica el enjambre: los
14 activos necesitan el mismo dato, ninguno tiene fuente licenciada, y cada uno vuelve a raspar los
mismos tres sitios.**

**★ Apache-2.0: CUARTA longitud distinta en esta KB, y el *grant* está íntegro en las cuatro.**
`MoreSalamander/free-money-hunter` trae **10.759 B** (`665fc521add2`), **598 B por debajo del
canónico** — la clase de anomalía que parece una licencia recortada. **Verificado por diferencia de
PALABRAS, no de bytes:** las únicas ausentes son las del **APÉNDICE de instrucciones**
(`grep -c APPENDIX`: canónico 1, este **0**), la única añadida es `2026 MoreSalamander`, y la
cláusula `perpetual, worldwide, non-exclusive, no-charge, royalty-free, irrevocable copyright
license` está **intacta**. Serie: **11.357** (canónico `c71d239df917`), **11.358** (`cfc7749b96f6`,
rederivado **dos veces en este pase**), **11.317**, **10.759**. **Cuatro longitudes, cuatro `sha`,
cero diferencia en el *grant*: hash o nada — y cuando el hash no coincide, DIFERENCIA DE PALABRAS.**

**⚠️ `curl -sI https://github.com/...` devolvió `403` en los 26 repos: es el PROXY de la sesión, no
un repo inexistente. Un 403 del proxy NO es un 404 y NO es un hallazgo.** El canal que decide la
existencia es `git ls-remote` (**26/26 vivas, 0 muertas al publicar**) y el de bytes de licencia es
`raw.githubusercontent.com`, que sí resuelve.

---

## 🆕 2026-12-04 (pase 23) — **el formulario más estandarizado del mundo tiene CERO repos, y `NOASSERTION` esconde tres licencias incompatibles en un solo pase**

**Lo medible de este pase.** 20 direcciones re-resueltas con `git ls-remote` al publicar, **19 vivas y
1 muerta** (el control negativo). Licencias leídas **por bytes** sobre `/HEAD/` probando seis nombres
de fichero. **La API de GitHub y la lectura por bytes discrepan en 3 de 19 repos, y las tres veces
gana la lectura.**

**El hallazgo de infraestructura: la plataforma es copyleft y el tooling es permisivo, y la frontera
está puesta donde conviene.** El ecosistema de **Free Law Project** —el cimiento real de datos
judiciales abiertos— está partido limpiamente:
`freelawproject/courtlistener` (**1.081★**, push **2026-12-03**) es **AGPL-3.0, 35.139 B
`8774cb71082f`**, y la API lo daba por **`NOASSERTION`**; igual su `litigant-portal` (**AGPL-3.0**,
34.846 B — primer activo del eje *self-represented*, que estaba a **0** en esta KB). **Pero todo el
tooling es BSD:** `juriscraper` (671★, BSD-2-Clause 1.299 B), `x-ray` (838★), `eyecite` (307★),
`courts-db` (120★), `reporters-db` (143★), `doctor` (140★), `inception` (68★),
`courtlistener-api-client` (34★) y `ai-research` (40★, **BSD-3**, no 2). ⇒ **Se puede construir un
entregable propietario con todo el tooling y consumir CourtListener COMO SERVICIO vía su SDK
permisivo, sin tocar el código AGPL.**

**Calibración que invierte un hallazgo de `enterprise` 36.** Allí: «seis ficheros Apache-2.0 del mismo
plano, seis `sha` distintos». Aquí: **cuatro repos distintos de la MISMA organización comparten el
BSD-2-Clause byte a byte** — `eyecite`, `x-ray`, `courts-db` y `courtlistener-api-client`, los cuatro
**1.326 B `db2c3c974a69`**. Y `juriscraper`, de la misma casa, **no coincide**: **1.299 B
`f65e400a4777`**, porque su copyright es de *2009* y **le falta la línea de título** que los otros
cuatro llevan. **La identidad byte a byte mide que una organización plantilló, no la licencia.** Los
dos AGPL de la casa difieren en **293 B** y el `diff` lo explica entero: **año de copyright (2010 vs
2025) más deriva de espacios en blanco**; ni una palabra del grant cambia.

**★ `NOASSERTION` es una moneda al aire en este vertical, y hay que decirlo así.** En un solo pase ha
escondido **tres familias incompatibles entre sí**: **AGPL-3.0** (`freelawproject/courtlistener`,
35.139 B), **PolyForm Noncommercial 1.0.0** (`Travis-Prall/court-listener-mcp`, 4.565 B — **prohíbe el
uso comercial**) y **CC0-1.0** (`lawve-ai/awesome-legal-skills`, 19.122 B — dominio público).
**`NOASSERTION` NO significa «sin licencia» ni «formato raro». Se leen los bytes siempre.**

**Los cimientos del plano no son repos, son VOLCADOS ESTATALES**, y es la regla del pase 20 reaparecida
en otro cuerpo normativo: **Portale Vendite Pubbliche** (Italia, 4 repos independientes), **subastas
del BOE** (España, 2), **portal de la Rama Judicial** (Colombia, 1 MIT), **subastas judiciales**
(Argentina, 1 MIT), **datos de tribunales** (Taiwán, 1 sin licencia). **De los seis repos europeos,
cinco no tienen fichero de licencia y el sexto es Unlicense: la región con más código del plano es la
que menos se puede redistribuir.** `dedoitalia/aste-data` regenera el volcado **por municipio con
GitHub Actions** — el patrón «volcado del Estado → dataset versionado» al que conviene copiar la forma.

**Censo de plataforma, medido y con los aciertos MUESTREADOS, no contados.** Los dos ERP abiertos más
implantados mencionan este plano **únicamente como nombres de cuenta en localizaciones contables**:
`bailiff repo:odoo/odoo` = 3 → `l10n_ma` (Marruecos) y `l10n_lv` (Letonia); `garnishment` = 3 →
`l10n_ve`, `l10n_mr`, `l10n_syscohada`; `"writ of execution"` = 1 → `l10n_ua`; en ERPNext,
`garnishment` = 1 → `us_chart_of_accounts.json`. **Odoo sabe DÓNDE ASENTAR el dinero de un embargo y
no tiene ningún concepto del PROCEDIMIENTO.** Donde sí llega la plataforma abierta es en el cobro
**extrajudicial**: *doctype* `Dunning` de ERPNext (**35** aciertos, GPL-3.0) y `account_followup` de
Odoo (LGPL-3.0). **La frontera está en la puerta del tribunal.**

🪦 **Control negativo, deliberadamente muerto y publicado sin enlace.** El único repositorio de GitHub
cuya descripción literal es «*Enforcement of Judgments (Macedonia)*» —  `executorPulejkov/Civil-Enforcement`,
sin licencia, último push 2016-10-22 — **responde 404**. Se cita sólo como código en línea: un 404 no
es un hallazgo. **Que el repo más on-topic del plano esté muerto desde 2016 es la medida del plano.**

---
*Append-only. Último pase: 2026-12-04.*

## 🆕 2026-12-02 (pase 22) — **el motor forense de referencia no tiene licencia en la raíz, y seis ficheros Apache-2.0 del mismo plano tienen seis `sha` distintos**

**Lo medible de este pase.** 34 direcciones vivas, 7 muertas, licencias leídas **por bytes sobre
fichero** (nunca sobre `$(curl)`: la sustitución de comandos se come el `\n` final y resta 1 B).

**Dos formas nuevas de ubicación del grant**, que extienden las cinco catalogadas en la KB de gaming:

- **Forma 6 — el nombre canónico del documento.** `sleuthkit/autopsy` lleva su Apache-2.0 en
  **`LICENSE-2.0.txt`**: el nombre con que la ASF publica el documento, no con el que un repo nombra su
  licencia. Una escalera de 8 nombres convencionales **marca «sin licencia» la plataforma forense
  abierta más usada del mundo**.
- **Forma 7 — el grant es un MAPA, no un fichero.** `sleuthkit/sleuthkit` no tiene licencia en raíz bajo
  ningún nombre: tiene `licenses/` con **8 documentos** y un **`README.md` (7.010 B `86c85ba79614`) que
  asigna licencia por ruta**, repartiendo ~22 globos entre **10 regímenes** (IPL-1.0 e **CPL-1.0 en el
  núcleo `tsk/`**, Apache-2.0, BSD-3, MIT, GPL-2, GPL-3+, dominio público, licencia **RSA de 1991** y
  licencia Unicode). `grep -r LICENSE` en la raíz **no devuelve nada**; un escáner SPDX lo marca
  *unlicensed*. **Hay diez grants, y el del núcleo es weak-copyleft con represalia de patentes.**

**Censo de variantes Apache-2.0 en UN SOLO plano — seis ficheros, seis `sha`, cinco tamaños:**

| `sha256-12` | Tamaño | Repos que lo llevan |
|---|---|---|
| `cfc7749b96f6` | 11.358 B | `timesketch`, `plaso`, `turbinia`, `grr`, `autopsy` (`LICENSE-2.0.txt`) |
| `c71d239df917` | 11.357 B | `casework/CASE`, `ucoproject/UCO`, `cloudgrep`, `mulder`, `evtx` (`LICENSE-APACHE`) |
| `81c873e2863d` | 11.365 B | `Velocidex/WinPmem` |
| `c8fc4885bb0a` | 11.343 B | `forensicmatt/RustyUsn` |
| `e409e00dd563` | 11.341 B | `obsidianforensics/hindsight` (`LICENSE.md`) |
| `cb5e8e7e5f4a` | 11.325 B | `ForensicArtifacts/artifacts` |

**Y la diferencia entre los dos mayoritarios es UN BYTE, medido:** `diff` entre el de 11.358 B y el de
11.357 B devuelve exactamente `1d0 < $` — **una línea en blanco inicial**. El de Google empieza con un
`\n` antes de `Apache License`; el de CASE no. Mismo grant, mismo texto, dos `sha`.

**El caso inverso, y es más duro (reproduce la lección `msdfgen`/`msdf-atlas-gen` del pase de gaming en
un plano nuevo):** `MISP/MISP` y `TheHive-Project/TheHive` llevan **ambos AGPL-3.0 con EXACTAMENTE
34.520 B** y **`sha` distintos** (`57c8ff33c9c0` vs `76a97c878c9c`). El `diff` da 4 líneas y la
diferencia entera es **la posición de un salto de línea** en el apéndice *how to apply*:
`published by / the Free Software Foundation` frente a `published / by the Free Software Foundation`.
**Mismas palabras, mismo número de bytes, un espacio movido al otro lado del salto.**
⇒ **El par (etiqueta, tamaño) NO identifica un fichero. El `sha` identifica el fichero y NO el grant.**
`CIRCL/AIL-framework` comparte `sha` exacto con MISP (`57c8ff33c9c0`); `Yamato-Security/hayabusa` es una
tercera variante AGPL (34.353 B `cf968c541adc`).

**★ CRUCE ENTRE KBs CONFIRMADO, segundo de la serie, y sirvió de calibración del instrumento:** la KB de
**gaming** registró `projectfluent/fluent` como Apache-2.0 **11.358 B `cfc7749b96f6`**. Es **byte a byte
el mismo fichero** que `timesketch`, `plaso`, `turbinia`, `grr` y `autopsy` en este pase — industrias
distintas, medición independiente, `sha` idéntico. **Un registro propio anterior funciona como patrón de
calibración: úsese.** (La AGPL no cruza: gaming midió LibreTranslate en 34.523 B `8486a10c4393`, que no
es ninguna de mis tres variantes.)

**Otros instrumentos del pase.** `WithSecureLabs/chainsaw` sólo aparece si se busca **`LICENCE`** con
ortografía británica (35.142 B `d62f065830aa`, GPL-3.0). `VirusTotal/yara` tiene en `COPYING`
(1.493 B `efdabc1c1f65`) **una línea de copyright como primera línea, no un título** ⇒ clasificar por
*incipit* lo archiva como indeterminado (**reconfirmación** de la lección «la inversa del título» de los
pases 988/989/991 de la flota). `omerbenamram/evtx` da «sin licencia» en la escalera de raíz y en
realidad es **doble a elección del licenciatario**: `LICENSE-APACHE` (11.357 B `c71d239df917`) +
`LICENSE-MIT` (1.080 B `aad11becbdd4`), con `Cargo.toml` declarando `license = "MIT/Apache-2.0"` —
**la licencia en el manifiesto del gestor de paquetes, reproducida en Rust** (en el pase 18 fue el
`pom.xml` de Maven).

**Muertas con control negativo real:** `ANSSI-FR/DFIR-ORC` MUERTA / `DFIR-ORC/dfir-orc` VIVA (la
herramienta del Estado francés cambió de organización); `StrangeBeeCorp/TheHive` MUERTA /
`TheHive-Project/TheHive` VIVA; `sleuthkit/sleuthkit-toolkit` MUERTA / `sleuthkit/sleuthkit` VIVA;
`casework/CASE-ontology-spec` MUERTA / `casework/CASE` VIVA. Además `manojmallick/find-evil`,
`google/docid` y `ANSSI-FR/dfir-orc-config` no resuelven.

> **Nota de instrumento, reconfirmada:** `curl -sI` sobre `github.com` sigue siendo inútil — devuelve
> `200 Connection Established`, que es la respuesta del CONNECT del proxy, no del servidor. Los dos
> canales válidos son `git ls-remote <url> HEAD` (existencia) y **raw.githubusercontent.com** (bytes de
> la licencia). Para listar ficheros de licencia sin descargar blobs:
> `git clone --depth 1 --filter=blob:none --no-checkout` + `git ls-tree -r HEAD --name-only` — así se
> encontraron las formas 6 y 7.

## 🆕 2026-12-01 (pase 21) — **el nombre del sistema no se busca; el nombre del FORMATO sí** — y e-CODEX es invisible en GitHub porque «Codex» ya es de otro

Segundo pase del 2026-12-01 (las **veintiuna** secciones datadas anteriores quedan íntegras debajo).

### El grupo XJustiz, íntegramente virgen en esta KB (`XJustiz` 0, `openXJV` 0, `digitalservicebund` 0, `it-at-m` 0, `a2j` 0)

| Repo | Licencia (bytes) | ★ / forks | Push |
|---|---|---|---|
| [digidigital/openXJV](https://github.com/digidigital/openXJV) | GPL-3.0 (35.149 B `3972dc9744f6`) | 16★ / 1 | 2026-06-18 |
| [it-at-m/eNoVa-Editor](https://github.com/it-at-m/eNoVa-Editor) | MIT (1.061 B `2c14f416cef8`) | 14★ / 5 | **2026-12-01** |
| [digitalservicebund/a2j-xjustiz-bridge](https://github.com/digitalservicebund/a2j-xjustiz-bridge) | MIT (1.071 B `284e1e700c13`) | 4★ / 0 | **2026-11-30** |
| [l-pagel/X.Justiz.Core](https://github.com/l-pagel/X.Justiz.Core) | MIT (1.071 B `093f3d97bbc9`) | 3★ / 0 | 2026-02-03 |
| [it-at-m/xjustiz](https://github.com/it-at-m/xjustiz) | **sin licencia** (etiqueta API: NONE) | 3★ | 2026-06-09 |
| [westernacher-solutions/xjustiz-schema](https://github.com/westernacher-solutions/xjustiz-schema) | **sin licencia** (etiqueta API: NONE) | 2★ | 2017-01-26 |

### Lo que se buscó en el estándar de NA y lo que había

| Repo | Licencia (bytes) | ★ | Push |
|---|---|---|---|
| [ustaxcourt/ef-cms](https://github.com/ustaxcourt/ef-cms) | **Dominio público EE. UU. + renuncia mundial** (1.326 B `e53f9b952237`) | **111★ / 56** | **2026-12-01** |
| [oasis-tcs/legalxml-courtfiling-5.0-bouml](https://github.com/oasis-tcs/legalxml-courtfiling-5.0-bouml) | Términos IPR de OASIS (1.445 B `089c87740ced`) | 7★ | 2026-01-03 |
| [cabralje/ecf5-iepd](https://github.com/cabralje/ecf5-iepd) | Términos IPR de OASIS (1.445 B `089c87740ced`, **byte-idéntico al del comité**) | 1★ | 2019-01-10 |
| [barrownicholas/hoya-efile](https://github.com/barrownicholas/hoya-efile) | MIT (1.071 B `1c62e7f63693`) | 0★ | 2026-08-23 |

> 🔴 **TRAMPA NUEVA DE BÚSQUEDA, Y `\b` NO LA FILTRA: el nombre del regulador europeo lo ha
> absorbido un producto de IA.** Buscar `e-codex` en GitHub devuelve el **ecosistema de agentes de
> codificación**: `stablyai/orca` (149.380★), `zilliztech/memsearch` (2.975★),
> `rickhayashi296/codex-executor-luau`, `fuseairflow57/codex-executor`… El guion se tokeniza y
> `e-codex` ≡ `codex`. Y `ecodex judicial` devuelve **0 resultados**. **El sistema de
> interoperabilidad judicial de la UE es, hoy, inencontrable en GitHub por su propio nombre.**
> No es la trampa de subcadena de pases anteriores (`ELD` dentro de `fi_eld_`, que `\b` sí mata)
> ni la apropiación de metáfora de automotive («*a tachograph for AI agents*»): es **colisión con un
> espacio de nombres de producto de IA**, y la única defensa es **buscar por el nombre del FORMATO**
> (`xjustiz`, `legalxml`, `datajud`) **en vez del nombre del SISTEMA** (`e-codex`, `beA`, `EGVP`,
> `eLitigation`).

> 🧪 **Otras dos trampas cazadas en este pase, y una habría falsificado la tabla.**
> **(1)** `grep -ric eNoVa` sobre esta KB daba **11** hits y con `\b` da **0**: eran
> «re**nova**ciones». Sin el límite de palabra, `eNoVa-Editor` se habría descartado como ya cubierto.
> **(2)** Buscar `electronic court filing` ordenado por estrellas devuelve **repos cuyo README es un
> texto de licencia** (`frankmalcolmkembery/GNU-GENERAL-PUBLIC-LICENSE-…`, `mdxedia/Awsome-Cash`,
> `Noykarde/NoykardeRepository`): en la industria legal **el vocabulario de búsqueda colisiona con el
> boilerplate de licencias**, que contiene «court», «filing» y «terms». Es una trampa propia de esta
> industria y no aparece en las otras once.
> **(3)** Señal de tracción engañosa: `choudharyms/NyayaVanni` tiene **14★ y 98 forks** con 43
> *issues* — **más forks que estrellas** es casi siempre material de curso, no adopción.

---

## 🆕 2026-12-01 (pase 20) — **el Estado publica un VOLCADO, no un trámite** — y el caso de control está DENTRO de una sola jurisdicción

Primer pase del 2026-12-01 (las **veinte** secciones datadas anteriores quedan íntegras debajo — 18 con marca `## 🆕` más las dos de estilo antiguo, `pase 1` y `2026-11-04`).

**El hallazgo central del pase, y es más limpio que el de automotive porque no necesita comparar
países.** En **una misma jurisdicción** (EEUU) conviven los dos diseños, con el mismo deber de fondo
—que un extranjero pueda trabajar legalmente— y resultados opuestos:

| Lo que publica el Estado (EEUU) | Artefacto | Capa open source encontrada |
|---|---|---|
| DOL / OFLC — datos de divulgación de LCA y PERM | **Volcado trimestral `.xlsx` descargable** | **9+ repos** que lo parsean, normalizan y consultan |
| DHS / SSA — E-Verify e I-9 | **Servicio web con alta previa y credenciales** | **0 repos.** Sólo APIs comerciales (WorkBright, Symmetry, i9 Intelligence) |

**El deber vinculante es el segundo** (I-9 es obligatorio para todo empleador de EEUU; E-Verify es
federalmente voluntario) y **es el que no tiene nada abierto**. El primero es un *subproducto de
transparencia* y tiene ecosistema. Esto **refina** la lección del pase 19 de automotive («el formato
publicado es el foso»): no hace falta que el regulador publique un **formato de fichero**, basta un
**volcado masivo**; y lo que mata la oferta abierta no es la severidad de la norma sino **la puerta
de credenciales**. Donde hay que darse de alta para hablar con el sistema, el voluntario no entra.

### 🟢 La capa de datos de OFLC — permisiva, real, y toda ella de 0–4 estrellas

| Repo | Rama | Licencia (byte-read) | ★ | push | Qué aporta |
|---|---|---|---|---|---|
| [`ian-nason/dol-visas-database`](https://github.com/ian-nason/dol-visas-database) | main | 🆕 **Concesión PARTIDA en README**: código **MIT**, datos **dominio público** (registros del gobierno de EEUU). Sin fichero de licencia. | 0 | **2026-11-16** | LCA + PERM en **DuckDB**; declara 8.987.531 filas (7.596.060 LCA + 1.391.471 PERM) y advierte que **una fila es una aparición en un volcado, no un caso** |
| [`charlesrhoward/h1b-bench`](https://github.com/charlesrhoward/h1b-bench) | main | MIT (1.073 B `3df7a5d0c275`) | 1 | 2026-10-22 | Pipeline `xlsx → parquet` normalizado por trimestre, FY2020–FY2026 |
| [`pruhnav/sponsorscan`](https://github.com/pruhnav/sponsorscan) | main | MIT (1.074 B `dc75a51d6aba`) | — | 2026 | Cruza el volcado de LCA con las APIs públicas de Greenhouse, Lever y Ashby |
| [`aidanmcjones/h1b-filed-wages-dataset`](https://github.com/aidanmcjones/h1b-filed-wages-dataset) | main | **CC0-1.0** (7.047 B `6d489af62926`) | 0 | **2026-11-05** | Percentiles de salario declarado por ocupación, metro y nivel |
| [`armanckeser/uscis-tracker`](https://github.com/armanckeser/uscis-tracker) | main | **AGPL-3.0** (34.514 B `57a9b9d51309`) | 4 | **2026-11-30** | Diferencias en expedientes myUSCIS, incluidas las que no cambian el estado |
| [`aayushga/uscis-case-cohort-analyzer`](https://github.com/aayushga/uscis-case-cohort-analyzer) | main | MIT (1.064 B `26a4ba9100d9`) | 0 | 2026-09-28 | Cliente de la API de estado de USCIS + análisis de cohortes de I-765 |

**Seis filas.** El repo **más estrellado del plano de datos no está aquí**:
[`darkmirage/uscis-case-viewer`](https://github.com/darkmirage/uscis-case-viewer) (**9★**) **no tiene
fichero de licencia ni la palabra «licencia» en su README** — igual que
[`jurat11/filed`](https://github.com/jurat11/filed) y
[`rocklion200-spec/oflc-data-explorer`](https://github.com/rocklion200-spec/oflc-data-explorer).
Sin concesión, el defecto es *todos los derechos reservados*: **mirables, no entregables.**

> 🆕 **«Licencia del DATO» no es «concesión del CÓDIGO», y este plano lo demuestra con dos repos
> contiguos.** [`vireonanalytics/h1b-sponsor-explorer`](https://github.com/vireonanalytics/h1b-sponsor-explorer)
> dice en su README *«Public government data — no license restrictions, no API key, no cost»*, y eso
> es **verdad y es irrelevante**: habla del dataset del DOL, no del código que lo explota, que no
> tiene concesión alguna. `ian-nason/dol-visas-database` hace lo contrario y es el modelo a seguir:
> **separa las dos capas en una línea** («Build code: MIT. Underlying data: public domain»). Cuando
> un repo de datos públicos declara «sin restricciones», hay que preguntarse **sobre qué**.

### 🏛️ Los satélites de inmigración de HMCTS (el clúster YA estaba; estas filas no)

> ⚠️ `hmcts` tiene **64 menciones** en esta KB desde el pase 14 y `hmcts/ia-case-api` ya está en
> `repos/foundations.md:975`. **Lo nuevo son los satélites**, y un dato de bytes que el pase 14 no tenía.

| Repo | Rama | Licencia (byte-read) | ★ | push |
|---|---|---|---|---|
| [`hmcts/ia-case-documents-api`](https://github.com/hmcts/ia-case-documents-api) | **master** | MIT (1.085 B `125fada26ead`) | 12 | **2026-11-30** |
| [`hmcts/ia-case-notifications-api`](https://github.com/hmcts/ia-case-notifications-api) | **master** | MIT (1.085 B `125fada26ead`) | 6 | **2026-11-30** |
| [`hmcts/ia-appeal-frontend`](https://github.com/hmcts/ia-appeal-frontend) | **master** | MIT (1.085 B `125fada26ead`) | 0 | 2026-11-26 |
| [`hmcts/ia-hearings-api`](https://github.com/hmcts/ia-hearings-api) | **master** | MIT (1.103 B `f3785a960db9`) | 0 | **2026-12-01** |

> 🔬 **Control de bytes dentro de UNA SOLA organización estatal.** Los tres primeros son
> **byte-idénticos** (1.085 B, `125fada26ead`, titular «HM Courts & Tribunals Service»). El cuarto
> **no**: 1.103 B, `f3785a960db9`, titular «HMCTS (HM Courts & Tribunals Service)» y línea de título
> «The MIT License (MIT)» en vez de «MIT License». Sumado a lo que esta KB ya registraba
> (1.086 / 1.104 / 1.138 B), **HMCTS licencia MIT con al menos cinco textos distintos**, y la
> diferencia es la ortografía del titular y del título. Confirma por quinta vez que **ni la etiqueta
> ni el tamaño en bytes identifican una concesión** — y aquí ni siquiera dentro del mismo emisor.

## 🆕 2026-11-30 (pase 19) — **el primer plano donde el Estado NO publica POR DISEÑO**: la autoridad de competencia da 0 repos en 13 sondas, y el cribado está retirado

Segundo pase del 2026-11-30 (las veintiuna secciones anteriores quedan íntegras debajo). Plano:
**derecho de la competencia**. Este fichero cubre repos e infraestructura; la capa agéntica (19
repos de colusión algorítmica) va en `agents/trending.md`.

### 🔴 T117 — HEADLINE: **«EL REGULADOR PUBLICA» NO ES UNA LEY DEL SOFTWARE PÚBLICO. DEPENDE DE SI LA DIVULGACIÓN SIRVE O DESTRUYE SU MANDATO**

Esta KB llevaba cuatro planos construyendo una generalización, y el pase de automoción la elevó a
regla de flota («`org:<organismo>` debería ser una pata estándar antes de declarar vacío un tier»).
**Este plano la rompe, y la rompe con una causa, no con una excepción.**

**Lo medido — 13 organizaciones de autoridades de competencia sondeadas por `org:` en la API de
búsqueda: 0 repositorios localizados.** `cmagovuk` 0, `CMAgovUK` 0, y `competitionandmarkets`,
`uk-cma`, `bundeskartellamt`, `cade-gov`, `gov-cade`, `accc-gov`, `jftc`, `cci-india`, `dojgov`
devuelven 422 (la organización no existe o no es visible). Los dos únicos no-ceros son
**genéricos, no de competencia**: `FTC` 18 repos y `usdoj` 7 — ninguno de los dos es el estate
antimonopolio.

**Y el caso que explica el mecanismo: el cribado de cárteles de la CMA británica.** Seis fuentes
secundarias independientes lo describen con la misma frase —*«available for download on GitHub, an
open source development platform»*— y **ninguna dice lo siguiente**, que sí dice la ficha oficial:
para obtener la herramienta **hay que escribir a `screeningforcartels@cma.gov.uk` y pedir las
CREDENCIALES de GitHub**. Y la ficha está hoy marcada **`[Withdrawn]`**. La CMA además declaró que
no tenía previsto seguir desarrollándola. Licencia declarada: **Open Government Licence**, que no
es una licencia de software OSI.

🔴 **«Está en GitHub» no significa público, y no significa open source.** Es una clase de defecto
nueva y el nombre de la plataforma es precisamente lo que produjo el error en toda la prensa
especializada. Se parece a GENESYS en energy (*licencia libre + acceso bajo solicitud ≠ base
presupuestable*) pero es peor, porque allí nadie afirmó que fuera open source y aquí lo afirmaron
seis veces.

**EL MECANISMO, Y ES ESPECÍFICO DEL DOMINIO (no un defecto institucional):** un cribado de cárteles
publicado **es un manual de evasión publicado**. El organismo que detecta no puede abrir el código
sin enseñar al cartelista qué patrón evitar. Por eso el regulador de inspección técnica (DVSA, 12/13
MIT), el de estándares de factura (KoSIT, Apache en motor **y** configuración) y el tribunal (HMCTS,
1.827 repos MIT) **sí** publican: su mandato *es* la transparencia o la interoperabilidad. El de
competencia no. **La variable no es «Estado sí / Estado no»: es si la divulgación ayuda o destruye
la función del software.**

**Falsador pre-registrado:** una autoridad de competencia que publique su cribado con licencia OSI
y repositorio público navegable → T117 cae. Hoy: 13 sondas, 0 repos, y el único jamás distribuido
está retirado y estaba tras credenciales.

### 🟢 Y EL MISMO PLANO CONTIENE EL CONTRAEJEMPLO PERFECTO, EN LA MISMA REGIÓN: **248 repos Apache-2.0, once empujados HOY**

El otro lado del plano es la **contratación pública**, cuyo mandato sí *es* la transparencia — y ahí
el estate estatal es enorme y está vivo. `org:openprocurement`: **248 repositorios**, de los que
**240 son Apache-2.0 y 8 no tienen licencia** (sobre 100 muestreados vía API). Es el toolkit que
opera **Prozorro (Ucrania)**, y también ProZorro.sale, MTender y RIALTO.

| Repo | Licencia (bytes leídos) | ★ | Último push | Rama |
|---|---|---|---|---|
| [openprocurement/openprocurement.api](https://github.com/openprocurement/openprocurement.api) | Apache-2.0 (**11.342 B**) | 117 | 2026-11-30 | `master` |
| [ProzorroUKR/openprocurement.api](https://github.com/ProzorroUKR/openprocurement.api) | Apache-2.0 (11.358 B) | 27 | 2026-11-30 | `master` |
| [openprocurement/openprocurement.tender.openua](https://github.com/openprocurement/openprocurement.tender.openua) | Apache-2.0 | 9 | 2026-11-30 | `master` |
| [openprocurement/openprocurement.tender.openeu](https://github.com/openprocurement/openprocurement.tender.openeu) | Apache-2.0 | 8 | 2026-11-30 | `master` |
| [openprocurement/openprocurement.tender.limited](https://github.com/openprocurement/openprocurement.tender.limited) | Apache-2.0 | 5 | 2026-11-30 | `master` |
| [openprocurement/openprocurement.contracting.api](https://github.com/openprocurement/openprocurement.contracting.api) | Apache-2.0 | 1 | 2026-11-30 | `master` |

⚠️ **ADVERTENCIA OBLIGATORIA, medida y no cosmética: 248 repos NO son 248 piezas vivas.** La
distribución de `pushed_at` del estate es bimodal: **96 repos siguen en 2019-02-27** y sólo **11 se
empujaron el 2026-11-30**. Los vivos son el núcleo (`api`, `tender.*`, `contracting.api`,
`planning.api`); los congelados son los paquetes modulares de la arquitectura anterior. Proponer
«248 repositorios Apache-2.0» es cierto y **engañoso**; la cifra que va en una propuesta es **once**.

### 🔴 T118 — **EL COMPONENTE QUE NO TIENE LICENCIA ES EXACTAMENTE EL PUENTE, Y AHÍ ESTÁ EL LÍMITE BUILD/BUY DEL PLANO**

Los 8 repos sin licencia del estate **no están repartidos al azar: son toda la capa de presentación
e interoperación**, y están abandonados — `frontend` (2★, 2015-01-26), `public-portal` (2015),
`bi` (2015), `web-renderer` (2023), `noseplugins` (2017), `templates.registry` (2020),
`openprocurement.ocds.buildout` (2018) y, el que decide todo:

🔴 **`openprocurement/openprocurement-ocds-mapping` — 2★, SIN FICHERO DE LICENCIA, último push
2019-03-26.**

Ése es **el adaptador entre el estate nacional y el estándar internacional**. Mídase la pila
completa del plano:

- **Motor de licitación** (Apache-2.0, 117★, empujado hoy) → **adoptable**.
- **Detector de banderas rojas** `open-contracting/cardinal-rs` (MIT 1.095 B, 14★, 2026-11-20) → **adoptable**.
- **El mapeo OCDS que conecta uno con otro** → **sin licencia y siete años sin tocar**.

**El motor es Apache, el detector es MIT, y el adaptador entre ellos es lo único que no se puede
reutilizar ni está mantenido.** No es un hueco accidental: es *el* entregable de ingeniería del
plano, y es pequeño, acotado y escribible. Tercera clase de la misma brecha que esta KB ya medía
(pase 14: motor MIT / configuración sin licencia · pase 18: motor AGPL / reglas del país sin
licencia) y **la primera en que la pieza huérfana es un ADAPTADOR y no CONTENIDO JURÍDICO**.

### 🔴 T119 — **UN PLACEHOLDER SIN RELLENAR EN UNA APACHE-2.0 ES EL ESTADO CANÓNICO, Y RELLENARLO ES LO QUE PRODUCE EL FICHERO «RARO». ESTO INVIERTE UN VEREDICTO DE DOS PASES**

Los dos `openprocurement.api` sirven la misma Apache-2.0 con **16 bytes de diferencia**, y se
diffeó en vez de inferirse:

| Fichero | Bytes | md5 (12) | Línea 190 |
|---|---|---|---|
| `ProzorroUKR/openprocurement.api` | 11.358 | `3b83ef96387f` | `Copyright [yyyy] [name of copyright owner]` |
| `openprocurement/openprocurement.api` | **11.342** | `415bdebaf793` | `Copyright 2019 Quintagroup` |

**`diff` devuelve UNA sola línea de diferencia: la 190.** Los 16 bytes son, exactamente, el coste de
**rellenar el placeholder del apéndice**. Consecuencias, las tres útiles:

1. **`11.342 B / 415bdebaf793` entra en la whitelist de digests** como *Apache-2.0 canónica con el
   copyright del apéndice completado*. Es la **octava** longitud Apache distinta que mide esta KB
   (10.173 / 10.850 / 11.338 / 11.342 / 11.356 / 11.357 / 11.358 / 18.096).
2. **`11.358 B / 3b83ef96387f` suma su SEXTA industria** con bytes idénticos — el digest canónico
   más reutilizado de toda la flota.
3. 🔴 **Y REVIERTE UN VEREDICTO**: el pase 18 de esta KB (T43) y el pase de automoción (N71) trataron
   un marcador de plantilla sin rellenar —`[Project Name]`, `MIT (Or another license)`— como
   **defecto**. Aquí el placeholder **es el estado canónico del apéndice de la Apache-2.0** (ese
   apéndice es la plantilla que uno copia a las cabeceras de los fuentes, no un hueco a rellenar en
   el LICENSE), y **el repo que lo rellenó es el que se desvía del digest**. Un escáner que compare
   por hash **marca al más diligente de los dos.** La regla corregida: *un placeholder en el
   apéndice de una Apache-2.0 no es una plantilla a medio hacer; en MIT y en un README, sí lo es.*

### 🔴 T120 — EL GRADIENTE DE LICENCIA CORRE **POR FUNCIÓN DENTRO DE UNA SOLA ORGANIZACIÓN**, Y EL VALIDADOR CAMBIA DE BANDO

`org:open-contracting` (Open Contracting Partnership, 69 repos) reparte licencia **por lo que hace
cada pieza**, no por propietario:

| Función | Repo | Licencia (bytes) | ★ | Push |
|---|---|---|---|---|
| Recolectar | [kingfisher-collect](https://github.com/open-contracting/kingfisher-collect) | BSD-3-Clause (1.528 B) | 23 | 2026-11-13 |
| Procesar | [kingfisher-process](https://github.com/open-contracting/kingfisher-process) | BSD-3-Clause (1.528 B) | 5 | 2026-11-13 |
| Transformar | [ocdskit](https://github.com/open-contracting/ocdskit) | BSD-3-Clause (1.528 B) | 19 | 2026-11-13 |
| Publicar | [data-registry](https://github.com/open-contracting/data-registry) | BSD-3-Clause (1.528 B) | 6 | 2026-11-24 |
| **Medir banderas rojas** | [cardinal-rs](https://github.com/open-contracting/cardinal-rs) | **MIT (1.095 B)** | 14 | 2026-11-20 |
| **Validar conformidad** | [lib-cove-ocds](https://github.com/open-contracting/lib-cove-ocds) | 🔴 **AGPL-3.0 (899 B, por referencia)** | 1 | 2026-10-23 |

**BSD-3-Clause a 1.528 B × 4 repos** = banda nueva para esta KB, con cuatro confirmaciones y un
mismo titular (y las fechas de copyright van 2017/2018/2019/2021, así que la banda **no** depende
del año).

🔴 **Y el que decide el modelo de negocio es el validador.** `lib-cove-ocds` sirve **899 B** —por
**debajo** del suelo de ~1.000 B que el pase 18 (T39) fijó como firma de «cabecera por referencia»—
y leerlo lo confirma: no hay texto de concesión, hay el **encabezado AGPL-3.0 de Cove** apuntando a
`gnu.org/licenses`. De ahí el `NOASSERTION` de la API, **por el motivo correcto**. T39 aplicada por
tercera vez y con acierto predictivo: *el tamaño anunció la forma antes de abrir el fichero.*

**Esto invierte la conclusión comercial del pase 18.** Allí (T45) el validador de conformidad era
**gratis y del regulador** y se escribía en la propuesta como **reducción de responsabilidad**. Aquí
el validador es **AGPL-3.0**: embebido en un SaaS, obliga a abrir el servicio. **El validador pasa
de activo a pasivo según quién lo publique**, y es el único componente de los seis que cambia la
arquitectura del entregable. `cove-ocds` (la app Django que lo envuelve, 5★, push 2026-11-09)
agrava: `NOASSERTION` en la API **y ningún fichero de licencia** en 4 ramas × 9 nombres.

### 🟢 La capa de estimación sí existe, es madura y es MIT — pero no es la capa jurídica

[jeffgortmaker/pyblp](https://github.com/jeffgortmaker/pyblp) — **MIT 1.077 B, 297★, 104 forks,
push 2026-11-30T21:19Z** (≈2 h antes de este pase). Estimación de demanda BLP y, sobre ella,
elasticidades, ratios de desviación, márgenes y **simulación de fusiones**. Dos trampas de
instrumento de esta KB confirmadas de una vez: está en **`master`, no en `main`**, y el fichero se
llama **`LICENSE.txt`** (ambos ya en la lista obligatoria desde el pase 18). Y es la **tercera
industria** con **MIT sin línea de título**: abre directamente en `Copyright 2021 Jeff Gortmaker and
Christopher Conlon` (como `yolk/valvat` en fiscal y `mickeyl/LTSupportAutomotive` en automoción).

⚠️ **Lo que NO se afirma:** no se localizó ninguna autoridad de competencia que use `pyblp` en una
revisión oficial de concentración. Los usos encontrados son académicos y docentes. Se tabula como
**motor econométrico de referencia**, nunca como «lo que usa el regulador».

### 📏 La estructura del plano en una línea (y es falsable)

**Fontanería (institucional, permisiva, 5-23★) → estimación (MIT, 297★) → cribado/detección (0-4★,
12 de 19 sin licencia) → juicio jurídico (CERO).** Cuatro gradas con estrellas e higiene de licencia
cayendo de forma monótona a medida que se acerca el dictamen. Es la misma frontera
esquema/juicio que el pase 18 midió en fiscal (T36), reproducida en un plano sin ningún vocabulario
común — lo que la hace **estructural y no un accidente de un dominio**.

## 🆕 2026-11-30 (pase 18) — la licencia estaba en el `pom.xml`, y declaraba **dos**

Primer pase del 2026-11-30 (las veinte secciones anteriores quedan íntegras debajo). Plano: la
obligación fiscal. **34 licencias leídas byte a byte, 42/42 URLs re-resueltas por `ls-remote`
después de escribirlas, 0 muertas.**

### El hallazgo de infraestructura del pase

`pom.xml` tenía **0 apariciones** en esta KB antes de hoy. Es decir: **en 18 pases esta KB nunca
había leído un fichero de build para determinar una licencia** — y este plano es mayoritariamente
Java/Maven (`mustangproject`, `ph-ubl`, `phase4`, `wmixvideo/nfe`, `oxalis`). El coste de esa
omisión se cobró en el artefacto más importante de la capa de transporte:

**`OxalisCommunity/oxalis`, 150★, el Access Point Peppol open source canónico:**

| Dónde se mira | Qué dice |
|---|---|
| `LICENSE` / `LICENCE` / `COPYING` y 6 rutas más | **No existe el fichero** |
| API de GitHub | `NOASSERTION` |
| `pom.xml` → `<licenses>` | **DOS**: *GNU Lesser General Public License (LGPL) 3.0* **y** *European Union Public Licence (EUPL v.1.1)* |
| `COPYRIGHT` (799 B) | **Solo EUPL v1.1** «o versiones posteriores cuando las apruebe la Comisión», por referencia a una URL de `joinup.ec.europa.eu` |

Tres declaraciones mutuamente inconsistentes, ninguna con el texto en el repositorio, y **ninguna de
las dos licencias nombradas es permisiva**. Copyright: *Difi, la agencia noruega de gestión pública
y egobierno* (2010-2020), después *Norstella Oxalis Community* (2021-2024).

**Regla nueva para la flota:** en un proyecto Maven o Gradle, leer `<licenses>` del fichero de
build. Es lo que consumen los escáneres de dependencias, puede contradecir al repositorio, y **puede
contener más de una entrada sin decir si son alternativas o acumulativas**.

### Variantes de longitud medidas este pase (todas verificadas como concesión genuina)

| Bytes | Dígest | Familia | Caso |
|---|---|---|---|
| 1.048 | `a907f9243854` | MIT | `yolk/valvat` — **nuevo suelo de la banda MIT**, y **sin línea de título** |
| 1.056–1.124 | varios | MIT | nueve repos del plano |
| **10.173** | `a6cba85bc92e` | Apache-2.0 | **Entrada nueva de whitelist**: truncada en «END OF TERMS AND CONDITIONS», sin apéndice. Limpia **3 repos de 2 dueños**: `phax/ph-ubl`, `phax/phase4`, `itplr-kosit/validator` |
| 10.850 | `8173d5c29b4f` | Apache-2.0 | `wmixvideo/nfe` — íntegra, re-indentada |
| 11.338 | `61830d422a1d` | Apache-2.0 | `cmendezs/mcp-einvoicing-ae` |
| 11.356 | `c5accbbd8546` | Apache-2.0 | `stephanstapel/ZUGFeRD-csharp` |
| 11.357 | `c71d239df917` | Apache-2.0 | **canónica #2** — limpió `invopop/gobl` y `phax/phoss-ap` sin leer prosa |
| 11.358 | `cfc7749b96f6` | Apache-2.0 | **canónica #1, 5ª industria con los mismos bytes** — `ZUGFeRD/quba-viewer` |
| **18.096** | `ba98dd76bda1` | Apache-2.0 | `mustangproject` — íntegra **+ avisos heredados de Apache PDFBox**, ver T42 |
| 7.370 | `dbcd19ea5a26` | **LGPL-3.0 real** | `farhan-syah/myinvois-client` |
| **35.145** | `7050c409ee4f` | 🔴 declarada LGPL-3.0, **es GPL-3.0** | `reingart/pyafipws`, ver T40 |
| 34.523 | `0d96a4ff68ad` **y** `8486a10c4393` | AGPL-3.0 | `openaccountants` y `openfisca-core`: **misma longitud, dígest distinto** — longitud ≠ identidad, otra vez |

Siete longitudes Apache distintas en un solo pase. **La banda marca, nunca decide** — quinta
confirmación, y la primera con siete variantes a la vez.

### Falso cero de licencia producido por mi propio instrumento, dentro de este pase

Mi lista de nombres candidatos devolvió **`NO-LICENSE-FILE` en un repo de 336★**: `yolk/valvat` la
sirve como **`MIT-LICENSE`** y `ERPGulf/myinvois` como **`license.txt`** en minúsculas. Es T32 del
pase 16 (*un falso cero de licencia es peor que no mirar*) **reproducido por el mismo tipo de
atajo que lo descubrió**. Añadidos a la lista obligatoria: `MIT-LICENSE`, `license.txt`,
`COPYRIGHT`, `pom.xml`.

**Y una nota sobre el verificador de URLs:** las 42 direcciones dieron `ALIVE`. Para comprobar que el
verificador discrimina y no está devolviendo `ALIVE` siempre, se incluyó **un control negativo
deliberado** (`en16931-cii2ubl/x`, ruta inexistente) que dio `DEAD`. **Un verificador de liveness que
nunca ha devuelto DEAD no está validado.**

---

## 🆕 2026-11-29 (pase 17) — un `NOASSERTION` que **sí era propietario**: la primera vez que leer el fichero empeora el veredicto

Segundo pase del 2026-11-29 (las diecinueve secciones anteriores quedan íntegras debajo). Plano:
**operaciones de privacidad**. Cuatro hallazgos de método, y el primero invierte una regla que esta
KB venía aplicando con 13 aciertos seguidos.

### T111 — `NOASSERTION` es *determinable*, pero **no es presuntamente permisivo**

La regla heredada (T93/T108/T110 y el pase 16) decía: la API devuelve `NOASSERTION` por preámbulos de
copyright o por la etiqueta SPDX fuera de la primera línea, así que **hay que leer el fichero**, y al
leerlo aparece una licencia OSI perfectamente determinable. Medido **13 de 13** entre dos planos previos
y este. Lo que este pase añade es la **dirección** del resultado:

| Repo | Veredicto API | Fichero leído | Bytes | Resultado real |
|------|---------------|---------------|-------|----------------|
| `cavi-au/Consent-O-Matic` | `NOASSERTION` | `LICENSE` | 1.186 | **MIT** — causa: la línea de copyright **envuelve a una segunda línea** (2 autores + institución). Causa idéntica a la medida en el plano de acceso a la energía. |
| `kiprotect/klaro` | `NOASSERTION` | `LICENSE` | 1.658 | **BSD-3-Clause** — causa: **dos** líneas de copyright, la segunda envolviendo (`various authors obtainable by running git shortlog…`). |
| `RINDOGATAN/dpocentral` | `NOASSERTION` | `LICENSE` | 35.329 | **AGPL-3.0** — causa **nueva**: el texto canónico va precedido de un **título de producto** (`DPO Central - Privacy Program Management Platform`) además del copyright. |
| `ethyca/janus-sdk-ios` | `NOASSERTION` | `LICENSE` | 2.249 | 🔴 **EULA PROPIETARIA** — `JANUS SDK LICENSE AGREEMENT`, «This is a legal agreement between you…». |
| `ethyca/janus-sdk-android` | `NOASSERTION` | `LICENSE` | 2.249 | 🔴 **La misma EULA, byte a byte.** |
| `ethyca/janus-sdk-flutter` | `NOASSERTION` | `LICENSE` | 2.249 | 🔴 **La misma EULA, byte a byte.** |
| `ethyca/janus-sdk-react-native` | `NOASSERTION` | `LICENSE` | 2.249 | 🔴 **La misma EULA, byte a byte.** |

**La regla sobrevive, el atajo muere.** «Leer el fichero» sigue resolviendo el 100 % de los casos
(ahora 17 de 17). Lo que queda refutado es el atajo que la práctica estaba construyendo encima:
*«`NOASSERTION` casi siempre es una permisiva que la API no supo parsear, se puede asumir y seguir»*.
Aquí `NOASSERTION` significó **licencia comercial a medida**, cuatro veces, en repos **empujados hace
cuatro días** por una organización cuyo repo estrella era Apache-2.0. Un pase que hubiera aplicado el
atajo habría **vendorizado un SDK propietario creyéndolo permisivo**, que es el error de licencia más
caro posible porque no se descubre hasta la auditoría del cliente.

**Y la huella de 2.249 B es reutilizable:** una EULA a medida pesa ~2 KB, muy por encima de la banda
MIT (1.052–1.186 B) y muy por debajo de la Apache (10.351–13.500 B). **Un fichero de licencia de
~2 KB no es ninguna licencia estándar y hay que leerlo sí o sí.**

### T112 — Homónimo en **castellano**: `ropa` devuelve **ropa**

Extiende el homónimo medido en el plano de energía (`minigrid` → el gridworld de RL de Farama). La
consulta `ropa created:>2026-09-01` devuelve **total=1.838** y los cinco primeros por estrellas son
`404-wear`, `proyecto-java-poo`, `PRoyectoIngSoftWare-PaginaRopa-` y un análisis de sentimiento sobre
**reseñas de ropa**. El token está completo, bien escrito, y denota **prendas de vestir**.

Es una trampa **distinta** de la ya documentada para el mismo acrónimo: en el corpus propio `RoPA`
daba 25 falsos por ser subcadena de «eu**ropa**»; en el buscador da 1.838 falsos por ser **una palabra
del castellano**. **El mismo acrónimo, dos trampas de clase distinta, y ninguna de las dos la detecta
la regla de la otra.** Único superviviente real de la consulta: `adulau/ropa-registry` (3★, AGPL-3.0).
Regla: para un término de tres o cuatro letras, **comprobarlo como palabra en castellano y portugués
antes de censar**. Añadido al mismo grupo: `dpia` → `DpiAutoSwitcher` (es DPI), `dsar` → `dsarangi7`
(es un nombre de usuario).

### T113 — Leer la **organización**, no el repo: el núcleo archivado con satélites vivos

Segunda instancia del patrón que esta KB midió en ArkCase (pase 16: «el producto vive, el núcleo
publicado no»), y la instancia fuerte, porque aquí el pivote **viene con regresión de licencia**:

| Repo de `ethyca` | Licencia | Push | Estado |
|------------------|----------|------|--------|
| `fidesops` (orquestación DSAR) | Apache-2.0 | 2022-11-30 | archivado |
| `fides` (la plataforma, 484★) | Apache-2.0 | 2026-08-06 | **archivado 2026-08-28** |
| `fideslang` (la taxonomía) | **CC-BY-4.0** (18.656 B) | 2026-08-18 | vivo |
| `fides-helm` | Apache-2.0 | 2026-10-02 | vivo |
| `janus-sdk-{ios,android,flutter,react-native}` | **EULA propietaria** | **2026-11-25** | **vivos, el producto actual** |

Consultar `repo:ethyca/fides` sin más devuelve «Apache-2.0, 484★» y **nada que indique que la
plataforma está muerta y sustituida por software cerrado**. La enumeración de la organización
(`user:ethyca fork:true`, una sola llamada) lo muestra entero. **Regla: antes de apoyar una propuesta
en un repo, enumerar su organización ordenada por `pushed_at`** — lo que se mueve indica hacia dónde
fue el producto, y la licencia de lo que se mueve no es la del repo que dio las estrellas.

**Nota de licencia adicional, y ya es la segunda vez en esta KB:** `fideslang`, la taxonomía de
privacidad, es **CC-BY-4.0** — una licencia de *contenido*, no de software, igual que la Portaria CNJ
7/2020 brasileña admitiendo Creative Commons para software (pase 14). Se puede reutilizar el
**vocabulario**; no es una concesión sobre código.

### T114 — El peso **no distingue GPL de AGPL**, ahora con 7 ficheros entrelazados

El pase 16 refutó la discriminación por peso con 3 ficheros en 9 bytes de rango. Este pase la cierra
con 7 ficheros que **se entrelazan** a lo largo de 806 B:

`AGPL 34.523` (`open-legal-products/mike`) < `GPL 35.033` (`LINCnil/pia-back`) < `GPL 35.038`
(`LINCnil/pia`) < `AGPL 35.140` (pase 16) < `GPL 35.141` (pase 16) < `GPL 35.149` (pase 16) <
`AGPL 35.329` (`RINDOGATAN/dpocentral`).

**No hay umbral posible**: las dos familias alternan cuatro veces. Y la consecuencia es de modelo de
negocio, no cosmética — la AGPL alcanza el uso en red y la GPL no. **Hay que leer la línea del
encabezado, siempre.**

**Banda Apache-2.0 — suelo nuevo medido:** `arx-deidentifier/arx` da **10.351 B**, por debajo del
suelo histórico de 10.758 B; con `google/differential-privacy` en 13.500 B la banda pasa a
**10.351–13.500 B** sobre 9 ficheros Apache medidos este pase. **Banda MIT — techo nuevo:**
`Consent-O-Matic` en **1.186 B** eleva el techo histórico de 1.183 B. Quinta vez que se repite la
conclusión: **la banda marca, nunca decide.**

### La capa trending del plano: medida, con techo de 10★, y **sin curva**

| Repo | Licencia | Creado | Stars |
|------|----------|--------|-------|
| [azevedo1z/LGPDer](https://github.com/azevedo1z/LGPDer) | MIT | 2026-11-05 | 7 |
| [dextsamu/gdpr-sentinel](https://github.com/dextsamu/gdpr-sentinel) | Apache-2.0 | 2026-10-29 | 5 |
| [The-Data-Galaxy/dsh-dpia-workbench](https://github.com/The-Data-Galaxy/dsh-dpia-workbench) | AGPL-3.0 | 2026-10-15 | 4 |
| [adulau/ropa-registry](https://github.com/adulau/ropa-registry) | AGPL-3.0 | 2026-10-07 | 3 |
| [MrLouisWright/dsar-warden](https://github.com/MrLouisWright/dsar-warden) | MIT | 2026-10-14 | 2 |
| [jeffersongoncalves/laravel-gdpr-dsar](https://github.com/jeffersongoncalves/laravel-gdpr-dsar) | MIT | 2026-11-17 | 2 |

**Y el aviso de lectura, que es el verdadero hallazgo de esta sub-sección:** contar repos sugiere una
capa formándose —cuatro paquetes DSAR nuevos en 48 horas— y **es una sola persona**.
`user:jeffersongoncalves dsar in:name` devuelve exactamente **4**: `laravel-gdpr-dsar`,
`laravel-lgpd-dsar`, `filament-lgpd-dsar`, `filament-gdpr-dsar`, todos MIT, todos creados el 16 y 17
de noviembre de 2026, todos con 1-2★. Es una **serie de paquetes de un autor**, no una comunidad.
Un censo que agrupe por repo ve una tendencia; agrupando por autor desaparece. **Regla: antes de
declarar una curva, agrupar por `owner`.**

### T115 — Un verificador que reporta **100 % muerto** está midiendo el instrumento, no la red

Las 36 direcciones nuevas de este pase dieron **403 las 36** al comprobarlas con `curl` contra
`github.com`. No hay 36 enlaces muertos: es el **proxy de la sesión** bloqueando el HTML de
`github.com` (ya documentado en el plano de energía). Re-verificadas por el oráculo correcto
—`raw.githubusercontent.com` sobre la rama real— dieron **36 vivas, 0 muertas**.

**La regla general, que es lo reutilizable:** la **uniformidad es el síntoma**. La mortalidad real de
un conjunto de direcciones nunca es del 100 % y **nunca llega con un único código** — llega mezclada
(404 de borrado, 451 de bloqueo legal, 200 de las vivas). **Un resultado homogéneo acusa al
instrumento.** Es la misma familia de error que el GET por rango devolviendo 206 en lugar de 200
(pase 20 de energía): en los dos casos el verificador compara contra la expectativa equivocada y
declara muerto todo lo que está vivo. **Antes de escribir que algo murió, cambiar de canal.**

### 🔴 Dirección no resuelta y se declara

`inthhq/dsar` —presentado por la búsqueda como «open-source standard for handling DSAR requests
programmatically»— devuelve **HTTP 422** en `search/repositories` con y sin `fork:true`, y
`git ls-remote` no es utilizable en esta sesión para repos no adjuntos (pide credenciales). Dos copias
suyas sobreviven (`devcool20/dsar`, Apache-2.0, 0★; `Abhishek-B-R/dsar` también irresoluble). **No se
tabula.** Se registra porque el patrón es informativo: **el «estándar» desapareció de su casa canónica
y las copias de 0★ quedaron**, que es el modo de fallo que un `requirements.txt` no detecta.

## 🆕 2026-11-29 (pase 16) — un **SPDX explícito** que la API sigue leyendo `NOASSERTION`, y un **422 cuyo dueño canónico es otra organización**

Primer pase del 2026-11-29 (las quince secciones anteriores quedan íntegras debajo).

### 🔴 T30 — el fichero **declara su SPDX en texto plano** y el detector lo ignora igual

`freelawproject/courtlistener` sirve `LICENSE.txt` (**35.140 B**) cuya **última línea** es,
literalmente:

```
SPDX-License-Identifier: AGPL-3.0-only
```

…y `search/repositories` devuelve **`NOASSERTION`** para ese repo.

Esto **endurece** T108 (*enterprise*, pase 28), que decía que `NOASSERTION` significa «el fichero no
es una licencia estándar reconocible». Aquí el fichero **no sólo es estándar: trae la etiqueta
legible por máquina que existe precisamente para este problema**, y el detector falla igual, porque
el texto canónico va **precedido** de dos párrafos de copyright y de garantía. La causa es la misma
(preámbulo antes del texto), pero la conclusión es más fuerte:

> **`NOASSERTION` no significa «sin licencia» ni «licencia rara». Significa «el detector no pudo
> clasificar», y un repo con 1.080 estrellas puede traer su SPDX escrito y caer en ese cajón.
> La etiqueta hay que buscarla también en la ÚLTIMA línea, no sólo en la primera.**

Dos de los repos del pase eran `NOASSERTION` y **los dos tenían licencia perfectamente
determinable al leerlos**: AGPL-3.0-only (CourtListener) y **CC-BY-NC-SA-4.0**
(`washingtonpost/data-police-shootings`, 14.606 B) — y esta segunda **cambia la decisión de negocio**,
porque es **no comercial**.

### 🔴 T31 — el 422 no dice «no existe»: dice «este nombre no es el canónico», y **el dueño canónico puede ser otra organización**

`stanford-policylab/blind-charging`:

- `git ls-remote https://github.com/stanford-policylab/blind-charging HEAD` → **éxito** (ALIVE).
- `search/repositories -f q='repo:stanford-policylab/blind-charging'` → **HTTP 422**, «the listed
  users and repositories cannot be searched».
- Y `stanford-policylab/opp` **sí** responde en la misma API → **la organización existe**; lo que
  no existe es **ese repo en esa organización**.

Buscando **por palabra** en lugar de por slug aparece el dueño real: **`comppolicylab/*`** —
`blind-charging`, `blind-charging-api`, `bc2`, `blind-charging-demo`, los cuatro **MIT**. Es decir:
el proyecto **cambió de organización** (`stanford-policylab` → `comppolicylab`), `git` honra la
redirección **en silencio** y la API de búsqueda es la única que avisa.

Es T107 de *enterprise* confirmado en otra industria, con un agravante: allí el cambio era de
organización **y** de nombre; **aquí el nombre del repo es idéntico y sólo cambia el dueño**, que es
el caso más fácil de escribir mal en un `requirements.txt`. **2 de 30 direcciones del pase** dieron
422 (la otra: `BeanHam/interpretable-machine-learning`, sin resolver).

### 🔴 El error en mi propio instrumento, y produjo **3 falsos negativos de licencia**

Mi primera sonda probó `LICENSE`/`LICENSE.md`/`LICENSE.txt`/`COPYING` **adivinando la rama**
(`main`, con excepciones a mano). Resultado: **«NO LICENSE FILE»** para `codeforbtv/expunge-vt`,
`codeforboston/clean-slate-data` y `VanceLongwill/expunge` — **y los tres tienen licencia**, en
`master`:

| Repo | Veredicto de mi 1.ª sonda | Realidad (rama declarada) |
|------|---------------------------|---------------------------|
| `codeforbtv/expunge-vt` | NO LICENSE FILE | **Apache-2.0**, `master/LICENSE`, 11.357 B |
| `codeforboston/clean-slate-data` | NO LICENSE FILE | **MIT**, `master/LICENSE`, 1.072 B |
| `VanceLongwill/expunge` | NO LICENSE FILE | API dice **MIT**; fichero no localizado en 9 nombres × 3 ramas → **sin resolver, no se tabula** |

**Regla, y va antes de cualquier lectura de licencia: obtener `default_branch` de la API y leer
sobre ESA rama.** Adivinar `main` produce ceros falsos, y un cero falso de licencia es peor que no
mirar: **convierte un repo adoptable en descartado**. En este plano habría descartado el **único
Apache-2.0 vivo**.

### Censo del pase

**30 direcciones**, todas re-verificadas por `ls-remote` **después** de escribirlas: **30 ALIVE,
0 muertas**. 27 nuevas en esta KB, 3 ya presentes (`courtlistener`, `docassemble`,
`docassemble-AssemblyLine`, re-medidas). Reparto de licencias sobre las 29 resueltas:
**MIT 13 · Apache-2.0 3 · GPL-3.0 3 · LGPL-3.0 1 · AGPL-3.0 1 · CC-BY-NC-SA-4.0 1 · sin fichero 7**.

---

## 🆕 2026-11-28 (pase 15) — **BSD-2 alrededor de una plataforma AGPL**, y la licencia que empeora cuanto más jurídica es la capa

Primer pase del 2026-11-28 (las catorce secciones anteriores quedan íntegras debajo).

### 🔴 La corrección más rentable del pase: el Free Law Project **no** estaba bloqueado

Esta KB sostenía —correctamente— que `freelawproject/courtlistener` es **AGPL-3.0** y bloqueante
para SaaS cerrado. **De ahí se había inferido, sin medirlo, que la organización entera lo estaba.**
Medido hoy, byte a byte:

| Repo | Licencia (leída) | ★ | Último commit |
|---|---|---|---|
| [juriscraper](https://github.com/freelawproject/juriscraper) | **BSD-2-Clause** (1.298 B) | **667** | 2026-11-26 |
| [eyecite](https://github.com/freelawproject/eyecite) | **BSD-2-Clause** (1.325 B) | 305 | 2026-11-20 |
| [reporters-db](https://github.com/freelawproject/reporters-db) | **BSD-2-Clause** (1.298 B) | 143 | 2026-11-19 |
| [courts-db](https://github.com/freelawproject/courts-db) | **BSD-2-Clause** (1.325 B) | 119 | **2026-11-28** |

**1.234★ utilizables en producto cerrado**, las cuatro con commit en los últimos nueve días.
⇒ **`T41`: cuando la plataforma es AGPL, hay que enumerar la organización antes de descartarla.**
Producto y componentes se licencian por separado.

### 🟢 El catastro: el Estado publica, y lo publica permisivo

| Repo | Licencia (leída) | Qué es | ★ | Último commit |
|---|---|---|---|---|
| [etalab/DVF-app](https://github.com/etalab/DVF-app) | Apache-2.0 (11.356 B) | valor declarado de cada transacción inmobiliaria en Francia | **580** | 2026-11-02 |
| [datagouv/cadastre.data.gouv.fr](https://github.com/datagouv/cadastre.data.gouv.fr) | MIT (1.067 B) | catastro francés como dato abierto | 39 | **2026-11-25** |
| [rendrom/rosreestr2coord](https://github.com/rendrom/rosreestr2coord) | MIT (1.064 B) | geometría de parcelas del Rosreestr → GeoJSON | 215 | 2026-02-04 |
| [kanton-bern/oerebViewer](https://github.com/kanton-bern/oerebViewer) | MIT (1.071 B) | catastro ÖREB de restricciones de derecho público (CH) | 13 | 2026-11-18 |
| [sigdeletras/Spanish_Inspire_Catastral_Downloader](https://github.com/sigdeletras/Spanish_Inspire_Catastral_Downloader) | **GPL-3.0** ⚠️ (35.141 B) | catastro español vía INSPIRE | 26 | 2026-03-29 |

### 🔵 Benchmarks fuera del inglés: sólo chino y francés belga, y los cuatro dormidos

`LawBench` (Apache-2.0, 11.356 B, 462★, 🪦 2023-11-13) · `LeCaRD` (MIT, 171★, 🪦 2024-01-02) ·
`LeCaRDv2` (MIT, 110★, 🪦 2024-12-29) · `bsard` (MIT, 43★, 🪦 2023-09-26, rama **master**).
`lex-glue` (276★) **sigue sin fichero de licencia** — confirmado hoy por 2.º canal.
**En español y portugués no hay nada institucional**: 12 repos en 3 consultas, ninguno >5★; el único
LATAM específico es `corte-idh-llm-benchmark-code` (MIT, **0★**).

### 🔴 `T40` — la licencia se degrada a medida que la capa se vuelve jurídica

| Capa | Licencia | Estado |
|---|---|---|
| Geometría y precio | **MIT / Apache-2.0**, estatal | vivo |
| Derechos y tenencia | **AGPL-3.0** (Cadasta, 54★) / **sin licencia** (FAO Open Tenure, 15 repos) | dormido 2020 / sin permiso |
| Acto jurídico (escritura, título, fe pública) | **nada permisivo** | inexistente |

**Y la causa está medida:** el estudio de DataTrace (200 expedientes) falla en el **8 %** por falta
de *title plant*. El dato que decide la capa jurídica **nunca fue público** ⇒ **la escasez de
licencias sigue al cercado del dato, no a la falta de desarrolladores.**

### 📌 `T36` en su forma más pura: en la suite de la FAO, **lo único licenciado es el manual**

De los 15 repos de la organización `OpenTenure` (FAO), `docker`, `database`, `ot-android`, `ot-ios`
y `ot-releases` **no tienen fichero de licencia** (6 nombres probados sobre `/HEAD/`). El único con
licencia es **`OpenTenure/docs` — BSD-3-Clause (1.517 B)**. *Publicar ≠ licenciar.*

### 🟢 Hueco cerrado que estaba a cero: el canal de denuncias

[globaleaks/globaleaks-whistleblowing-software](https://github.com/globaleaks/globaleaks-whistleblowing-software)
— **AGPL-3.0** (41.172 B), **1.530★**, commit **2026-11-27**. `whistleblow` y `denuncia` daban 0
menciones. Obligación de canal interno de la Directiva (UE) 2019/1937. ⚠️ AGPL: **se despliega para
el cliente, no se empotra** en producto cerrado.

## 🆕 2026-11-25 (pase 14) — **1.827 repos de un ministerio**, y la consulta `AND` que fabricaba huecos

### Infraestructura añadida este pase — la pila judicial estatal (todo MIT, leído byte a byte)

| Repo | Rama | Licencia (leída) | ★ | `pushed_at` | Capa |
|---|---|---|---|---|---|
| [hmcts/ccd-data-store-api](https://github.com/hmcts/ccd-data-store-api) | master | MIT (1.104 B) | 16 | **2026-11-25** | **El motor de expedientes judiciales** |
| [hmcts/ia-case-api](https://github.com/hmcts/ia-case-api) | master | MIT (1.086 B) | 15 | **2026-11-25** | Inmigración y asilo |
| [hmcts/ccd-docker](https://github.com/hmcts/ccd-docker) | master | MIT (1.138 B) | 11 | 2026-10-19 | Entorno local de CCD |
| [hmcts/finrem-case-orchestration-service](https://github.com/hmcts/finrem-case-orchestration-service) | master | MIT (1.104 B) | 9 | **2026-11-25** | Liquidación matrimonial |
| [hmcts/ccd-definition-store-api](https://github.com/hmcts/ccd-definition-store-api) | master | MIT (1.104 B) | 7 | **2026-11-25** | Esquema del procedimiento |
| [hmcts/ccd-case-ui-toolkit](https://github.com/hmcts/ccd-case-ui-toolkit) | master | MIT (1.104 B) | 7 | **2026-11-25** | UI declarativa del expediente |
| [hmcts/probate-back-office](https://github.com/hmcts/probate-back-office) | master | MIT (1.104 B) | 6 | **2026-11-25** | Sucesiones |
| [ministryofjustice/laa-check-client-qualifies](https://github.com/ministryofjustice/laa-check-client-qualifies) | main | MIT (1.094 B) | 6 | 2026-11-24 | Elegibilidad de justicia gratuita |
| [hmcts/darts-api](https://github.com/hmcts/darts-api) | master | MIT (1.104 B) | 5 | **2026-11-25** | Audio judicial y transcripción |
| [ministryofjustice/laa-access-civil-legal-aid](https://github.com/ministryofjustice/laa-access-civil-legal-aid) | main | MIT (1.094 B) | 5 | 2026-11-24 | Acceso a asistencia civil |
| [hmcts/nfdiv-case-api](https://github.com/hmcts/nfdiv-case-api) | master | MIT (1.104 B) | 4 | 2026-11-24 | Divorcio sin culpa |
| [hmcts/rse-cft-lib](https://github.com/hmcts/rse-cft-lib) | main | MIT (1.104 B) | 2 | **2026-11-25** | **SDK: levanta la pila en local** |
| [hmcts/prl-ccd-definitions](https://github.com/hmcts/prl-ccd-definitions) | master | MIT (1.086 B) | 2 | **2026-11-25** | Definición de jurisdicción **licenciada** |
| [hmcts/et-ccd-callbacks](https://github.com/hmcts/et-ccd-callbacks) | master | MIT (1.103 B) | 1 | **2026-11-25** | Tribunales laborales |
| [ministryofjustice/c100-application](https://github.com/ministryofjustice/c100-application) | master | MIT (1.104 B) | 0 | **2026-11-25** | Acuerdos sobre menores |

Y los registros de insolvencia, primer activo de ese plano en esta KB:
[`martinhavel/cz-agents-mcp`](https://github.com/martinhavel/cz-agents-mcp) (MIT, ★6, hoy),
[`AsisTeam/isir`](https://github.com/AsisTeam/isir) (MIT, ★4, **2021-12-07** 🪦) y
[`NDelventhal/InsolvencyAnnouncementsGer`](https://github.com/NDelventhal/InsolvencyAnnouncementsGer)
(MIT, ★9, **2022-01-16** 🪦).

### 🔌 `T-P14-1` — **la métrica de estrellas se rompe del todo en el software estatal**

`ccd-data-store-api` tiene **★16** y es el motor de gestión de expedientes de un sistema judicial
nacional. `MediatR`, un patrón de diseño .NET, tiene **★11.853**. Cualquier orden por estrellas
—el que prescribe cualquier barrido automático— pone al segundo 700 veces por delante.

Causa estructural, no accidente: **las estrellas miden audiencia de desarrollador, y el software
de un tribunal no tiene audiencia de desarrollador**; tiene usuarios que son jueces y
funcionarios, que no abren GitHub. Ninguno de los 15 repos de la tabla de arriba pasaría un
filtro `stars:>20`, y entre todos ellos están ocho planos legales completos.

> **Corolario para el método de esta KB:** `pushed_at` + `archived` + **quién es el `owner`** son
> señales más fuertes que ★ cuando el `owner` es un organismo público. Los 15 repos de arriba
> suman **★96 en total** y **13 de ellos tienen commits de las últimas 24 horas**. `T32` (pase 13)
> ya mostró que las estrellas apuntan a la librería muerta; `T-P14-1` muestra el fallo complementario:
> **apuntan a cualquier sitio menos a la infraestructura crítica.**

### 🧪 `T-P14-2` — **la consulta multipalabra de `search/repositories` es un `AND` y fabrica huecos** (ver `G-L19`)

Medido en la misma sesión, mismo índice, minutos de diferencia:

| Consulta | `total_count` | Conclusión que produce |
|---|---|---|
| `mediation negotiation agreement in:name,description stars:>10` | **0** | «no hay nada» ❌ |
| `arbitration dispute resolution in:name,description stars:>5` | 2, ninguno legal | «no hay nada» ❌ |
| `arbitration in:name,description` | `kleros/kleros-v2`, MIT, ★83, activo | ✅ |
| `court deadline limitation period calculator in:name,description stars:>3` | **0** | plano aún **sin medir de verdad** |
| `notary signature document authentication in:name,description stars:>50` | **0** | plano aún **sin medir de verdad** |

Las dos últimas filas se dejan **explícitamente marcadas como no medidas**, no como vacías: la
consulta era inválida y el pase se quedó sin recenso. Honestidad de medición, no cobertura
aparente.

### 📡 `T-P14-3` — el tercer canal, aplicado a un repo que **no existe todavía**

Para el programa de *Online Case Resolution* del Municipal & Traffic Court de Nueva Orleans
(JMI + Kalamuna, financiación del State Justice Institute; piloto anunciado para septiembre 2026,
**licencia declarada GPL-3.0**), se probó existencia por los dos canales:

| Candidato | `search/repositories` | `git ls-remote HEAD` |
|---|---|---|
| `org:kalamuna` (court/justice/resolution) | `total_count: 0` | — |
| `org:codeforamerica court` | sólo `courtbot` (ISC, ★49, **2022-09-21** 🪦) y `court.atlantaga.gov` | — |
| `kalamuna/online-case-resolution` | — | **0 refs** |
| `JMI-Justice/ocr` | — | **0 refs** |
| `jmijustice/online-case-resolution` | — | **0 refs** |

**No se escribe fila de tabla para esto.** Un repo que no responde no es un hallazgo; es un
seguimiento. Queda anotado en `intel/market.md` como el único programa open source de tribunal
medido en Norteamérica, con su licencia declarada —GPL-3.0, **no permisiva**— por delante.

## 🆕 2026-11-25 (pase 13) — la **admisión del cliente**: una organización MIT entera viva, y el primer canal que distingue *renombrado* de *muerto*

### Infraestructura añadida este pase — el espinazo permisivo del plano

| Repo | Licencia (leída) | ★ | `pushed_at` | Capa |
|---|---|---|---|---|
| [opensanctions/opensanctions](https://github.com/opensanctions/opensanctions) | MIT | 884 | 2026-11-25 | Crawler y definiciones de dataset |
| [opensanctions/nomenklatura](https://github.com/opensanctions/nomenklatura) | MIT (1.126 B) | 274 | 2026-11-24 | Resolución de entidades + linaje de dato |
| [opensanctions/yente](https://github.com/opensanctions/yente) | MIT (1.092 B) | 189 | 2026-11-25 | API de cotejo autoalojable |
| [opensanctions/followthemoney](https://github.com/opensanctions/followthemoney) | MIT | 122 | 2026-11-20 | **La ontología de entidades** |
| [opensanctions/rigour](https://github.com/opensanctions/rigour) | MIT | 74 | 2026-11-23 | Limpieza de nombres, direcciones e identificadores |
| [opensanctions/countrynames](https://github.com/opensanctions/countrynames) | MIT | 71 | 2026-07-16 | País en cualquier idioma → ISO |
| [openownership/data-standard](https://github.com/openownership/data-standard) | **COMPUESTO** (31.729 B) | 85 | 2026-11-10 | BODS v0.4: esquema Apache-2.0 + docs GFDL-1.3 |
| [openownership/visualisation-tool](https://github.com/openownership/visualisation-tool) | Apache-2.0 | 29 | 2026-03-29 | Visualización de titularidad |
| [Sociovestix/lenu](https://github.com/Sociovestix/lenu) | **CC0-1.0** | 23 | 2025-09-25 | Forma jurídica (ELF) desde el nombre; la que GLEIF reconoce |
| [tazama-lf/case-management-system](https://github.com/tazama-lf/case-management-system) | Apache-2.0 (11.357 B) | 12 | 2026-11-24 | Gestión de casos (Linux Foundation) |
| [opensource-finance/osprey](https://github.com/opensource-finance/osprey) | Apache-2.0 (11.254 B) | 4 | 2026-11-24 | Motor de reglas CEL + 12 reglas FATF |

### 🔌 `T-P13-1` — **las tres clases de «no lo encuentro» ahora se distinguen**, combinando dos canales

El pase 8 dejó escrito que `search/repositories` devuelve «422 idéntico para renombrado e
inexistente». **Ya no hace falta conformarse**: cruzando ese canal con `git ls-remote` salen tres
clases separables, medidas hoy las tres.

| `search/repositories` | `git ls-remote` | Diagnóstico | Caso medido hoy |
|---|---|---|---|
| **422** Validation Failed | **0 refs** | No existe, o es privado | `mylesparslow-collab/conflicts-desk`, `StanislavEleninWeb/LegalIntakeReceptionist`, `Studio-V-Tech/tracker` |
| **422** Validation Failed | **> 0 refs** | **RENOMBRADO** — GitHub redirige | `Clayton0818/Legal-intake-engine` → `Legal-Case-Management-Practice-Engine` |
| `total_count: 0` **sin error** | **> 0 refs** | Existe pero **NO ESTÁ INDEXADO** | `velbon/aml-fraud-transaction-monitoring` |

**La prueba del renombrado es el SHA.** `ls-remote HEAD` sobre los dos nombres devuelve
`4f8bf0c6aafc6df3ccfd23f2e58f07396eba4713` **idéntico** ⇒ es el mismo repo bajo dos nombres.

Y de aquí sale la corrección de método que importa: **`ls-remote` sigue silenciosamente los
redirectores de renombrado de GitHub**, así que *no* prueba que el nombre escrito sea el vigente,
sólo que **algo** responde en esa ruta. El nombre viejo seguirá funcionando en una URL para
siempre, con lo cual **una fila con el slug obsoleto pasa cualquier comprobación de enlace y aun
así está mal**. El pase 8 llamó a `ls-remote` «el único canal de existencia fiable»: sigue siendo
cierto para *existencia* y **queda acotado para *identidad***.

> `total_count: 0` sin error es, además, una clase nueva: el repo existe y la API de búsqueda no lo
> conoce. Un barrido que sólo use `search/repositories` lo declara inexistente — y por eso este
> pase no descartó `velbon` por inexistente sino por ser **fork AGPL de `jube-home`**, que es la
> razón correcta.

### 🧮 `T-P13-2` — `T-P12-6` confirmado: la regla de bandas de bytes **ya sólo sirve de triaje**

El pase 12 degradó la regla de bandas (`932-G1`) a triaje. Doce lecturas nuevas hoy lo confirman y
**ensanchan las dos bandas por los dos extremos**:

| Licencia | Banda previa publicada | Lecturas de hoy | Veredicto |
|---|---|---|---|
| MIT | 1.056–1.080 B | **1.064 · 1.070 · 1.073 · 1.076 · 1.087 · 1.092 · 1.098 · 1.126 · 1.262 · 1.276** | Banda **rota** por arriba: 4 de 10 fuera |
| Apache-2.0 | 11.350–11.454 B | **11.254 · 11.314 · 11.357 · 11.357 · 11.358** | Banda **rota** por abajo |
| AGPL-3.0 | 34.523 B «constante exacta» | **34.522** | Roto por **1 byte** |

Causa identificada y mecánica: **el texto MIT lleva la línea de copyright dentro**, así que cada
titular adicional engorda el fichero. `nomenklatura` (1.126 B) tiene **dos** líneas de copyright;
las dos lecturas de 1.262 y 1.276 B son de ficheros MIT íntegros con encabezados más largos.
**La banda no mide la licencia: mide cuánta gente la firmó.** Para Apache-2.0 la variación viene del
apéndice. Conclusión práctica: **la banda sirve para sospechar un compuesto, nunca para afirmar una
licencia.** Lo único que afirma es leer el fichero, y es una llamada.

### 🗑️ Clases de descarte medidas en este plano

- **Sin licencia, 5/5 rutas 404** (`LICENSE`, `.md`, `.txt`, `COPYING`, `LICENCE`): 9 repos, entre
  ellos `bellingcat/toolkit` (**710★**) y —lo llamativo— **tres de la propia organización Open
  Ownership**: `bodsdata` (16★), `cove-bods` (5★, el validador oficial de BODS) y
  `bodsriskdetection` (8★). Una organización que licencia impecablemente su estándar **deja sin
  licencia su instrumental**.
- **Archivado**: `ballerine-io/ballerine` (2.455★) y `openownership/register` (20★).
- **Copyleft + API de pago**: `AnChainAI/aml-mcp` (AGPL-3.0, dormido desde 2025-09-04).
- **Dato restringido bajo código permisivo**: toda la pila de OpenSanctions (ver `T33` en
  `agents/trending.md`).

### 🔌 Estado de los canales — remedido hoy (se reescribe porque cambia entre sesiones)

| Canal | ¿Sirve? | Medición de hoy |
|---|---|---|
| `gh api search/repositories -f q='repo:<slug>'` | ✅ | ★, SPDX, `pushed_at`, `archived`, forks en una llamada. **422** = inexistente *o renombrado*; **`total_count:0`** = inexistente *o no indexado* |
| `git ls-remote https://github.com/<slug>` | ✅ | Único oráculo de alcanzabilidad. **Sigue redirectores de renombrado** ⇒ no prueba identidad. 0 refs no distingue inexistente de privado (pide credenciales, no da 404) |
| `curl raw.githubusercontent.com/<slug>/HEAD/<ruta>` | ✅ | Único canal de lectura de licencia. 200/404 discrimina |
| `gh api orgs/<org>/repos` | ❌ **NUEVO** | **403**: «sessions are bound to their configured repositories». Sustituto que **sí** funciona: `search/repositories -f q='user:<org>' -f per_page=100` — así se levantaron las 28 filas de OpenSanctions y Open Ownership |
| `curl -sI github.com/<slug>` | ❌ | **403 para todo** a través del proxy. **Quinto pase consecutivo midiéndolo**: la comprobación de URL que prescribe el brief sigue llevando **cero información** en este entorno |
| `gh api repos/<o>/<n>` | ❌ | 403 |

---

## 🆕 2026-11-25 (pase 12) — la propiedad industrial: **una organización MIT entera**, y la regla de bandas de licencia se cae

El activo estructural del pase no es un repo: es **`patent-dev`**, una organización que publica
clientes Go **MIT** para las oficinas de patentes, y que estaba fuera del alcance de las 21
consultas previas de esta KB porque ninguna contenía la palabra «patent».

### Infraestructura añadida este pase — el espinazo permisivo del plano

| Repo | Licencia (leída) | Región | Qué cubre | ★ | Creado / último commit |
|---|---|---|---|---|---|
| [patent-dev/uspto-odp](https://github.com/patent-dev/uspto-odp) | MIT (1.102 B) | North America | Cliente Go completo del **USPTO Open Data Portal** | 18 | 2026-03-28 / **2026-11-25** |
| [patent-dev/bulk-file-loader](https://github.com/patent-dev/bulk-file-loader) | MIT (1.103 B) | Global | Descarga y gestión de **ficheros masivos** de patentes | 17 | 2025-02-12 / 2026-11-10 |
| [patent-dev/kind-codes](https://github.com/patent-dev/kind-codes) | MIT (1.067 B) | Global | **Códigos *kind* con su significado y su línea temporal.** Dataset de referencia, no librería | 11 | 2024-11-08 / 2024-11-08 |
| [patent-dev/epo-ops](https://github.com/patent-dev/epo-ops) | MIT (1.102 B) | EMEA | Cliente Go de **EPO Open Patent Services** | 10 | 2025-10-23 / **2026-11-25** |
| [patent-dev/epo-bdds](https://github.com/patent-dev/epo-bdds) | MIT (1.102 B) | EMEA | **EPO Bulk Data Distribution** — la vía de *backfill* histórico | 5 | 2025-10-23 / 2026-11-08 |
| [patent-dev/dpma-connect-plus](https://github.com/patent-dev/dpma-connect-plus) | MIT (1.103 B) | EMEA (Alemania) | **DPMA Connect Plus**, registro alemán | 2 | 2025-10-23 / **2026-11-25** |
| [PatentsView/PatentsView-API](https://github.com/PatentsView/PatentsView-API) | BSD-2-Clause (1.293 B) | North America | API del dataset **PatentsView**, financiado por el USPTO | 19 | 2014-09-04 / 2026-04-18 |
| [ropensci/patentsview](https://github.com/ropensci/patentsview) | **MIT vía `DESCRIPTION`** (`LICENSE` = 47 B) | North America | Cliente R de PatentsView, de rOpenSci. Ver `T-P12-7` | 39 | 2017-02-17 / 2026-11-24 |
| [pqaidevteam/pqai](https://github.com/pqaidevteam/pqai) | MIT (1.117 B) | Global | Motor de búsqueda de **estado de la técnica** | 140 | 2020-01-22 / 2026-10-21 |

### 🧮 `T-P12-6` — **la regla de bandas de bytes (932-G1) falla en la mitad de las lecturas y queda degradada a triaje**

Esta KB publicó durante once pases que el tamaño del fichero `LICENSE` identifica la licencia, con
bandas estrechas, y el pase 8 llegó a declarar la banda AGPL **«una constante, no un intervalo:
34.523 B exactos»**. Las **40 lecturas de hoy la refutan en tres sitios distintos**:

| Licencia | Banda publicada | **Medido hoy** | Veredicto |
|---|---|---|---|
| MIT | 1.056–1.090 B | **1.062–1.117 B** (18 lecturas) | `pqai` 1.117 B y los cuatro `patent-dev` 1.102–1.103 B **caen fuera por arriba**. La banda habría marcado cinco MIT limpias como «compuestas» |
| Apache-2.0 | 11.350–11.454 B | **10.173–11.358 B** (5 lecturas) | `python-epo-ops-client` mide **10.173 B** porque su fichero **termina en `END OF TERMS AND CONDITIONS`: no lleva el APPENDIX**. Verificado leyendo la cola |
| AGPL-3.0 | **34.523 B «exactos»** | **34.520 B** en `patzilla` | **La «constante» no lo es.** Tres bytes, pero la afirmación publicada era de igualdad exacta |
| GPL-3.0 | sin banda previa | **35.131 B** (`phpip`) | Banda nueva |
| MIT-0 | sin banda previa | **905 B** (`kipris-cli`) | Banda nueva. *MIT No Attribution* |
| BSD-2-Clause | sin banda previa | **1.293 B** (`PatentsView-API`) | Banda nueva |

**Qué sobrevive de la regla:** el tamaño es un **indicio de triaje** útil para ordenar el trabajo, y
nada más. La evidencia es la **primera línea del fichero**. El error de fondo fue de muestra: las
bandas se derivaron de repos de un mismo nicho, donde todo el mundo copia el `LICENSE` del mismo
sitio, y se publicaron como si fueran propiedades del texto de la licencia.

### 🔴 `T-P12-7` — dos modos de fallo del clasificador de licencias, **en direcciones opuestas**, y el peligroso es el segundo

**(a) El `LICENSE` que es un puntero — y afecta a un ecosistema entero.**
`ropensci/patentsview` tiene un `LICENSE` de **47 bytes** cuyo contenido completo es:

```
YEAR: 2021
COPYRIGHT HOLDER: Christopher Baker
```

GitHub lo clasifica **`NOASSERTION`**. La concesión real está en el manifiesto:
`DESCRIPTION` dice `License: MIT + file LICENSE`. **Es la convención de CRAN**, así que
*todo paquete de R en GitHub se lee mal por este camino*, y una auditoría por bandas de bytes lo
puntúa como «47 B = nada», que es el error máximo posible. **Regla general, aplicable a las doce
industrias: cuando `LICENSE` falta o es un sello, la concesión está en el manifiesto del
empaquetador** — `DESCRIPTION` en R, `pyproject.toml`/`setup.cfg` en Python, `package.json` en Node,
`Cargo.toml` en Rust.

**(b) El clasificador que afirma una licencia que ningún fichero respalda.**
`cantab/patentscope` (18★) aparece en `search/repositories` como **MIT**. Comprobadas **siete** rutas
en `raw.githubusercontent.com` —`LICENSE`, `LICENSE.md`, `LICENSE.txt`, `LICENCE`, `COPYING`,
`mit-license.txt`, `license.md`— todas **404**; y tampoco hay manifiesto (`pyproject.toml`,
`setup.py`, `package.json`: 404 los tres). Solo `README.md` responde 200, luego `HEAD` resuelve
bien y la ausencia es real.

Los once pases anteriores solo habían cazado el fallo en la dirección *inocua* (API dice
`NOASSERTION`, el fichero dice MIT: se pierde un activo bueno). **Este es el inverso y es el
peligroso, porque se lee como luz verde**: el campo de la API dice «permisivo» y no hay texto que lo
sostenga. Queda **nombrado y no tabulado**, según la regla del pase 6.

### 🧾 Un error propio, detectado antes de publicar

Mi detector de licencias marcó `PatentsView/PatentsView-API` como **ISC** contra el `BSD-2-Clause`
de la API, y estuve a punto de publicar una «discrepancia del clasificador». No existía: el patrón
`ISC` sin límite de palabra estaba casando dentro de **«d·isc·laimer»**, palabra que aparece en toda
licencia BSD. GitHub tenía razón. **Cualquier detector de licencias por `grep` necesita `\b`**, y el
fallo es silencioso porque produce un nombre de licencia plausible.

### 🗑️ Clases de descarte medidas en este plano

- **`DURY-LEGAL/*`** — cuatro repos (`euipo-trademark-application`, `ip-portfolio`,
  `madrid-protocol`, `wipo-trademark`), **0★, sin licencia, los cuatro con fecha 2026-05-03**: son
  documentos de un despacho, no software. Patrón reconocible y descartable en bloque.
- **`pipeworx-io`** — **2.109 repositorios** MCP generados en serie, de 1–11★. `mcp-euipo` (MIT
  1.070 B) y `mcp-usitc-edis` (MIT 1.070 B) son reales y del plano, pero son *inventario*, no
  proyectos curados: se nombran, no se celebran.
- **Raspadores de Espacenet** — seis encontrados (`Scrapy_Espacenet`, `espacenet-scraper`,
  `Espacenet_Patents_Search`, `despacenet`…), **todos de 0–1★ y sin licencia**. Hay dos clientes MIT
  de la API oficial: raspar no tiene justificación técnica ni jurídica.

### 🔌 Estado de los canales — remedido hoy (se reescribe porque cambia entre sesiones)

| Canal | Estado 2026-11-25 | Nota |
|---|---|---|
| `gh api -X GET search/repositories -f q='repo:<slug>'` | **OK** | ★, SPDX, `pushed_at`, `created_at`, `forks`, `archived` en una llamada. 34/34 resolvieron |
| `git ls-remote https://github.com/<slug>` | **OK** | Único canal fiable de existencia. 0 refs = no existe |
| `curl raw.githubusercontent.com/<slug>/HEAD/<ruta>` | **OK** | Único canal de lectura de licencia. 200/404 discrimina |
| `curl -sI https://github.com/<slug>` | **403 para todo** | **Quinto pase consecutivo midiéndolo.** La comprobación de URL que prescribe el brief sigue llevando **cero información** en este entorno |
| `gh api repos/<o>/<n>` | **403** | Acotado por la sesión |
| `WebFetch` a `ip-tools.org` y `projectpq.ai` | **ENOTFOUND** | **Nuevo hoy:** dos directorios del sector fuera de la lista de dominios permitidos de la sesión. Sorteado por el canal GitHub (`org:ip-tools` devolvió los 11 repos) |

## 🆕 2026-11-25 (pase 11) — el plano **acústico**: 113.000★ de infraestructura, **0★** de producto jurídico

El contraste más extremo que esta KB ha medido en once pases. La infraestructura de voz es
permisiva, madura y de altísima actividad; la capa jurídica encima **está vacía**.

### Lo que se movió esta semana (★ y `pushed_at` medidos 2026-11-25)

| Repo | Licencia | ★ | Commit | Señal |
|---|---|---|---|---|
| [ggml-org/whisper.cpp](https://github.com/ggml-org/whisper.cpp) | MIT | 55.504 | **2026-11-25** | Commit de hoy. Inferencia sin Python ni GPU |
| [SYSTRAN/faster-whisper](https://github.com/SYSTRAN/faster-whisper) | MIT | 27.003 | 2026-11-23 | El motor real bajo casi todos los servidores del plano |
| [NVIDIA-NeMo/Speech](https://github.com/NVIDIA-NeMo/Speech) | Apache-2.0 | 18.787 | **2026-11-25** | **Monorepo partido**: `NVIDIA/NeMo` ya no es la dirección |
| [k2-fsa/sherpa-onnx](https://github.com/k2-fsa/sherpa-onnx) | Apache-2.0 | 16.223 | 2026-11-24 | Offline en Android/iOS/RISC-V: *appliance* de sala |
| [m-bain/whisperX](https://github.com/m-bain/whisperX) | BSD-2-Clause | 25.661 | 2026-11-21 | `timestamp` por palabra = cita anclada al segundo |
| [pyannote/pyannote-audio](https://github.com/pyannote/pyannote-audio) | MIT (pesos CC-BY-4.0) | 10.841 | 2026-11-24 | Diarización de referencia |
| [speaches-ai/speaches](https://github.com/speaches-ai/speaches) | MIT | 3.782 | **2026-11-25** | API compatible OpenAI ⇒ migración a on-premise sin tocar clientes |
| [MahmoudAshraf97/ctc-forced-aligner](https://github.com/MahmoudAshraf97/ctc-forced-aligner) | BSD-2-Clause | 578 | 2026-11-24 | Alineación forzada permisiva |
| [revdotcom/fstalign](https://github.com/revdotcom/fstalign) | Apache-2.0 | 170 | 2026-11-16 | Medición de WER: la capa sin competencia |
| [gitchrisqueen/hearing-copilot](https://github.com/gitchrisqueen/hearing-copilot) | MIT | **0** | 2026-11-23 | **Único permisivo jurídico-específico del plano** |

### El censo del ecosistema jurídico, con `total_count` a la vista

| Consulta | `total_count` | Utilizable |
|---|---|---|
| `court transcript page line` | **0** | — |
| `hearing transcription judicial` | **0** | — |
| `legal transcript diarization` | 1 | 0 (sin fichero de licencia) |
| `deposition transcript parser` | 1 | 1 (`DepoIndex`, MIT, 0★, del pase 9) |
| `courtroom transcription` | 7 | **1** (`hearing-copilot`, MIT, 0★) |

Diez pases midieron este patrón en la capa de contratos y lo llamaron escasez. Aquí no es escasez:
es **ausencia estructural**, y tiene una causa nombrable — ver `T29`/`T31`.

### `T31` — **`T29` se repite, y esta vez el estándar es de PAGO y el formato es propietario**

`T29` (pase 8): *especificación abierta ≠ implementación disponible, y la distancia es el alcance de
un proyecto.* En el plano acústico la distancia es mayor porque **el artefacto certificado no tiene
especificación abierta en absoluto**:

- La cita de deposición es **`página:línea`** (`Smith Dep. 42:10-17`), con la página **a 25 líneas**
  y numeración consecutiva exigida por reglas procesales (p. ej. la regla californiana de líneas
  numeradas consecutivamente en cada página).
- Los formatos de intercambio del sector son **propietarios**: `PTX` (*E-Transcript Manager*,
  Thomson Reuters), `LEF` (LiveNote, transcript + exhibits + enlaces + vídeo sincronizado), y el
  `ASCII` de *Page Image* que generan los sistemas CAT.
- **Implementaciones permisivas medidas: cero.** Ni un lector de `PTX`, ni uno de `LEF`.
  `docling` (MIT, 70.821★, ya en esta KB) preserva números de página de un PDF, pero **nadie emite
  `página:línea` conforme**.

> **Consecuencia directa para una propuesta:** el stack ASR permisivo entrega *texto con
> timestamps*. El entregable que un litigio consume es **texto paginado y citable**. Ese salto
> —paginador determinista a 25 líneas, numeración, y el índice `página:línea`— es **código a
> escribir, no repo a adoptar**, y es pequeño, determinista y auditable. Es el hueco de producto
> mejor delimitado de los once pases.

### Canales, remedidos hoy (se reescribe porque cambia entre sesiones)

- `gh api -X GET search/repositories -f q='repo:<slug>'` — **OK**. Devuelve ★, SPDX, `pushed_at`,
  `archived` y forks en una llamada. `rate_limit` de búsqueda: 30/30 disponibles, no fue el
  limitante en ningún momento del pase.
- `HTTP 422` en ese canal = **renombrado o mudado**, confirmado 3/3 (`presidio`, `NeMo`,
  más un caso de inexistencia real). **No es un punto ciego del índice** — se formuló esa hipótesis
  y se descartó midiendo.
- `git ls-remote https://github.com/<slug>` — **OK**, sigue redirects, único árbitro de existencia.
- `curl raw.githubusercontent.com/<slug>/HEAD/<ruta>` — **OK**, único canal de lectura de licencia.
- `curl -sI github.com/<slug>` — **403 para todo** a través del proxy. **Quinto pase consecutivo
  midiéndolo:** la comprobación de URL que el brief prescribe sigue aportando **cero información**
  en este entorno, y se sustituye por `ls-remote` + `search/repositories`.
- `eur-lex.europa.eu` — **no resuelve** desde esta sesión (fuera de los dominios permitidos). El
  texto del Reglamento UE de AI de este pase viene de **fuentes secundarias y del *AI Act Service
  Desk* de la Comisión**, y se marca como tal en `intel/market.md`.
## 🆕 2026-11-25 (pase 10) — la **norma como dato**: aquí `T28` se rompe de verdad, y el que la rompe tiene 2.453★

El pase 9 dijo que la capa de estándares «escapa a `T28`» con `pyHanko` (MIT, 807★). Este pase
encuentra un caso **más fuerte y más incómodo**, y además encuentra el contraejemplo del
contraejemplo: la capa de estándares **no** es uniformemente permisiva. Las dos cosas se miden abajo.

### Infraestructura añadida este pase

| Repo | Licencia (leída) | Capa | Por qué es cimiento | ★ | Último commit |
|---|---|---|---|---|---|
| [CatalaLang/catala](https://github.com/CatalaLang/catala) | **Apache-2.0 (11.358 B)** | Ley como código | **Lenguaje de programación para especificar legislación** en *literate programming*: el código se anota línea a línea contra el texto legal, y su lógica por defecto (*default logic*) expresa **la excepción**, que es la forma nativa de la norma. 124 forks, 6 años, commit de hace 2 días | **2.453** | 2026-11-23 |
| [laws-africa/indigo](https://github.com/laws-africa/indigo) | LGPL-3.0 (*stub* 633 B) | Plataforma legislativa | Base de datos de legislación: gestiona, **consolida** y publica normativa en Akoma Ntoso. 38 forks. Es la plataforma vertical de este plano (ficha en `verticals/solutions.md`) | 78 | 2026-11-23 |
| [laws-africa/bluebell](https://github.com/laws-africa/bluebell) | GPL-3.0 (35.149 B) | Parser AN3 | Parser genérico de Akoma Ntoso 3: `act`, `bill`, `debate`, `doc`. Su documentación afirma que **produce siempre AN estructuralmente válido, cualquiera sea la entrada** | 23 | 2026-07-13 |
| [laws-africa/cobalt](https://github.com/laws-africa/cobalt) | LGPL-3.0 (*stub* 633 B) | Lib AN3 | Librería Python ligera: parsea y **valida contra el esquema AN 3.0** (estricto o relajado), operando sobre el XML sin objetos intermedios | 29 | 2026-06-18 |
| [laws-africa/slaw](https://github.com/laws-africa/slaw) | **MIT (1.067 B)** | Parser AN3 (Ruby) | ⚠️ **ARCHIVADO** (último commit 2022-06-28). Importa porque es el **único permisivo de todo el stack Akoma Ntoso**: referencia de API y base de fork, no dependencia | 28 | 2022-06-28 |
| [bungenix/akomantoso-lib](https://github.com/bungenix/akomantoso-lib) | Apache-2.0 (10.358 B) | API Java AN3 | API Java generada con JAXB desde el esquema AN 3.0. ⚠️ **dormante 9,4 años** (2017-06-29): se usa como *binding* de referencia, no como dependencia | 15 | 2017-06-29 |
| [oasis-open/legaldocml-akomantoso](https://github.com/oasis-open/legaldocml-akomantoso) | **CC-BY-2.0 (12.545 B)** | **El esquema** | El XSD normativo de OASIS LegalDocML. ⚠️ **No es código: es un documento con licencia Creative Commons.** 19 forks | 87 | 2022-06-02 |
| [unitedstates/congress](https://github.com/unitedstates/congress) | **CC0-1.0 (7.048 B)** | Datos legislativos 🇺🇸 | Recolector del Congreso federal. **CC0 = dominio público, sin atribución exigible**: la licencia más permisiva posible para un corpus. 228 forks | **1.071** | 2026-10-03 |
| [openstates/openstates-scrapers](https://github.com/openstates/openstates-scrapers) | GPL-3.0 (35.147 B) | Datos legislativos 🇺🇸 | Los 50 estados + DC + Puerto Rico, normalizados. **522 forks** y commit **de hoy**: el repo más vivo de este plano | **929** | 2026-11-25 |
| [openstates/people](https://github.com/openstates/people) | **CC0-1.0 (7.048 B)** | Datos de legisladores 🇺🇸 | El registro de personas y cargos, **separado del código GPL** y en CC0. Commit de hoy | 162 | 2026-11-25 |
| [openfisca/openfisca-core](https://github.com/openfisca/openfisca-core) | AGPL-3.0 (34.523 B) | Motor de reglas | Motor que ejecuta legislación socio-fiscal como código. 100 forks, 12 años, commit de ayer. **AGPL ⇒ ver aviso en `repos/foundations.md`** | 252 | 2026-11-24 |
| [PolicyEngine/policyengine-us](https://github.com/PolicyEngine/policyengine-us) | AGPL-3.0 (**34.519 B**) | Reglas 🇺🇸 | El modelo estadounidense sobre OpenFisca. **224 forks**, commit de ayer | 178 | 2026-11-24 |
| [maastrichtlawtech/cellar-extractor](https://github.com/maastrichtlawtech/cellar-extractor) | Apache-2.0 (11.357 B) | Corpus UE | Extrae metadatos de jurisprudencia de **CELLAR** por SPARQL y los enriquece. Procedencia académica (Maastricht Law & Tech Lab) | 8 | 2026-09-30 |
| [SenatoDellaRepubblica/AkomaNtosoBulkData](https://github.com/SenatoDellaRepubblica/AkomaNtosoBulkData) | CC-BY-4.0 (**sin fichero de licencia en 6 rutas**) | Corpus AN3 oficial 🇮🇹 | Volcado masivo en Akoma Ntoso del **Senado italiano**. Commit **de hoy** sobre un repo de 2016: el corpus AN oficial más longevo y más vivo que existe | 42 | 2026-11-25 |
| [silegis-mg/editor-articulacao](https://github.com/silegis-mg/editor-articulacao) | LGPL-3.0 (`COPYING` = **GPL-3.0, 35.147 B**) | Redacción legislativa 🇧🇷 | Editor de articulación de **la Asamblea Legislativa de Minas Gerais**: redacta el texto normativo con su estructura (artículo, parágrafo, inciso). ⚠️ dormante desde 2024-06-25 | 18 | 2024-06-25 |
| [step21/eurlex](https://github.com/step21/eurlex) | AGPL-3.0 (34.523 B) | Cliente CELLAR | Paquete Python que construye consultas SPARQL contra Cellar y descarga. Deriva del paquete R `eurlex` | 14 | 2026-03-09 |
| [seljaseppala/eu_corpus_compiler](https://github.com/seljaseppala/eu_corpus_compiler) | GPL-3.0 (35.149 B) | Corpus UE | *Pipeline* que recoge IDs de CELLAR por SPARQL y descarga el XML/HTML correspondiente. ⚠️ dormante desde 2021-12-03 | 19 | 2021-12-03 |
| [usgpo/bulk-data](https://github.com/usgpo/bulk-data) | 🔴 **SIN LICENCIA** (null; 6 rutas probadas, 6 × 404) | Datos federales 🇺🇸 | Documentación de los volcados masivos del **Government Publishing Office**. 146 forks, **387★ y ningún fichero de licencia**: obra del gobierno de EE. UU., pero **eso es una presunción jurídica, no un grant** | 387 | 2026-06-11 |

### 🔑 `T33` — `T28` y `T29` eran la misma regla mal enunciada. El discriminante no es la capa: es **si quien publica opera un servicio**

`T28` (pase 8): de {específico, maduro, permisivo} se eligen dos. `T29` (pase 9): la capa de
estándares se escapa «porque su valor es la interoperabilidad». **Este plano rompe las dos**, y en
direcciones opuestas:

| Caso | Específico | Maduro | Permisivo | ¿Encaja en `T28`/`T29`? |
|---|---|---|---|---|
| `CatalaLang/catala` | **Sí** (lenguaje *para* legislación) | **Sí** (2.453★, 124 forks, 6 años, activo) | **Sí** (Apache-2.0) | 🔴 **Rompe `T28`: tiene las tres** |
| `laws-africa/{cobalt,bluebell,indigo}` | Sí | Sí (10 años, activos) | 🔴 **No** (LGPL/GPL) | 🔴 **Rompe `T29`: son implementaciones de estándar y son copyleft** |
| `oasis-open/legaldocml-akomantoso` | Sí | Sí | n/a (**CC-BY**, es un documento) | — |
| `unitedstates/congress`, `openstates/people` | Sí | Sí | **Sí (CC0)** | 🔴 Rompe `T28` |

La regla que explica **los cuatro** casos a la vez:

> **`T33` — Lo que determina la licencia no es la capa (estándar vs. flujo) ni la madurez: es si
> quien publica OPERA UN SERVICIO sobre ese código.** Laws.Africa **opera** una plataforma de
> publicación de legislación africana; sus parsers son su producto, y elige LGPL/GPL aunque sean
> implementaciones de un estándar abierto. Catala es **investigación** (INRIA): su objetivo es que
> la técnica se adopte, y elige Apache-2.0 aunque sea madura y específica. `unitedstates/congress`
> y `openstates/people` son **bienes públicos cívicos**: eligen CC0, la licencia más permisiva que
> existe. La pregunta operativa no es «¿qué capa es?» sino **«¿de qué vive el que lo publica?»** —
> y eso se lee en la organización propietaria, no en el `README`. **Probar en las otras once
> industrias: es la primera regla de esta KB que predice la licencia desde el publicador.**

### 🧮 El checksum de licencias (932-G1) rindió 32/32, **corrigió dos bandas publicadas** y añadió cuatro

| Licencia | Bytes medidos este pase | Estado |
|---|---|---|
| MIT | **1.036** · 1.067 (×4) · 1.069 (×2) · 1.071 · 1.077 · 1.082 | 🔴 **CORRECCIÓN: el suelo baja de 1.062 a 1.036** (`InfoLeg-MCP`). Banda acumulada **1.036–1.090** |
| AGPL-3.0 | **34.519** (×2) · 34.523 | 🔴 **CORRECCIÓN: el pase 8 la declaró «constante 34.523 exactos» y el pase 9 lo confirmó. Es FALSO: es una banda de 34.519–34.523** |
| GPL-3.0 | **35.147** (×2) · 35.149 (×2) | 🔴 **Refinada: no es 35.149, es 35.147–35.149** |
| Apache-2.0 | **10.358** · 11.314 · 11.317 · 11.344 · 11.357 · 11.358 (×2) | 🔴 **Banda muy ensanchada por abajo:** el de 2013 (`akomantoso-lib`) pesa **~1 KB menos** que el clúster moderno |
| **GPL-2.0** | **18.033** | 🆕 **banda nueva** (`lexml-parser-projeto-lei`) |
| **CC0-1.0** | **7.048** (×2, organizaciones independientes) | 🆕 **banda nueva** |
| **CC-BY-2.0** | **12.545** | 🆕 **banda nueva** |
| **LGPL-3.0** (*stub*) | **633** (×2) | 🆕 **banda nueva — y es un *stub*, no el texto:** 633 B de remisión a la LGPL, no la licencia íntegra |
| 🔴 *bespoke* no comercial | **6.732** | 🆕 **«Akoma Noncommercial and Commercial Licence 1.0»** — ninguna banda, marcado como anomalía antes de abrir el fichero |

> ⚠️ **Dos lecciones de método, y la segunda es nueva:**
> **(1)** Una banda «confirmada» por dos pases consecutivos puede seguir siendo falsa: la de AGPL lo
> era. Dos confirmaciones **del mismo valor** no prueban que no exista otro.
> **(2)** 🆕 `G-L21` — **para LGPL hay que leer DOS ficheros.** `silegis-mg/editor-articulacao` es
> LGPL-3.0 según el clasificador, pero su `COPYING` contiene el texto **GPL-3.0** (35.147 B): la
> LGPL-3.0 **se expresa como GPL-3.0 + un suplemento** (`COPYING.LESSER`). Leer sólo `COPYING`
> devuelve «GPL-3.0» y **endurece la licencia por error** — copyleft fuerte donde hay copyleft
> débil, que es *enlazable* desde producto cerrado. El error es conservador, pero descarta activos
> utilizables.

### 🧮 Censo de URLs de este pase

**34/34 direcciones resuelven** (`git ls-remote`, refs > 0). **32/34 licencias leídas byte a byte**;
**2 sin fichero de licencia** en 6 rutas probadas (`usgpo/bulk-data`, `AkomaNtosoBulkData`), ambas
publicadas con el hueco explícito. **2 archivadas, marcadas** (`laws-africa/slaw`,
`diegocaro/leychile`). Barrido de estructura `G-L11`: **0 defectos**, **0 cabeceras como dato**.

### 🔌 Estado de los canales — **una regresión que invalida el instrumento del brief, otra vez y al revés**

`curl -sI github.com/<slug>` ya **no** devuelve 403 (como en los pases 6–9): devuelve
`HTTP/1.1 200 Connection Established`, **la respuesta del CONNECT del proxy**, idéntica para un repo
real y para uno inexistente. ⇒ **La verificación pasó de ciega a engañosa.** Medida correcta:
`curl -s -o /dev/null -w '%{http_code}'`. `git ls-remote` sigue siendo el único canal de existencia
fiable y `raw.githubusercontent.com` el único de lectura de licencia.

---

## 🆕 2026-11-25 (pase 9) — **el caudal no estaba seco: estaba en la capa de estándares**, y ahí el permisivo gana

Tercer pase consecutivo que mide el caudal de creación y tercer pase que encuentra activos fuera del
vocabulario con el que lo midió. Lo de hoy, además, **refuta en parte la matriz `T28` del pase 8**.

### Infraestructura añadida este pase — y son los mejores activos permisivos de la KB

| Repo | Licencia (leída) | Capa | Por qué es cimiento | ★ | Último commit |
|---|---|---|---|---|---|
| [MatthiasValvekens/pyHanko](https://github.com/MatthiasValvekens/pyHanko) | **MIT (1.080 B)** | Conformidad de firma | Firma, sella **y valida** PDF con perfiles **PAdES** (los que la UE exige para firma cualificada). 121 forks, creado 2020-08-06, commit de hace 2 días. **MIT ⇒ empotrable en producto cerrado** | **807** | 2026-11-23 |
| [esig/dss](https://github.com/esig/dss) | LGPL-2.1 (26.530 B) | Conformidad de firma | **La implementación de referencia de la Comisión Europea** (`eu.europa.ec.joinup.sd-dss` en Maven Central). PAdES, XAdES, CAdES, ASiC contra las listas de confianza de la UE. **LGPL = copyleft débil: enlazable desde producto cerrado** | **1.051** | 2026-11-04 |
| [frisk55frisk/loadfile-tool](https://github.com/frisk55frisk/loadfile-tool) | **MIT (1.078 B)** | Interoperabilidad e-discovery | Único permisivo que **valida, convierte e inspecciona** `Concordance DAT`, `OPT`, `LFP`, `DII`: el intercambio de producciones entre plataformas de revisión | 0 | 2026-03-31 |
| [wikkiewikkie/Marisol](https://github.com/wikkiewikkie/Marisol) | **MIT (1.075 B)** | Prueba producible | Numeración **Bates** + estampado + redacción de PDF. ⚠️ **dormante desde 2023-08-28**: referencia de API y base para forkear, no dependencia viva | 18 | 2023-08-28 |
| [JuliusScheuerer/document-anonymizer](https://github.com/JuliusScheuerer/document-anonymizer) | **MIT (1.073 B)** | Redacción / PII | Anonimización **de documentos en alemán** con redacción **física** del PDF (no capa visual encima). 29 refs. **Alemania · EMEA** | 5 | 2026-03-30 |
| [Markonick/greek-pii-redaction](https://github.com/Markonick/greek-pii-redaction) | **MIT (1.071 B)** | Redacción / PII | Detección PII **offline** y redacción real de PDF en **griego** (Presidio + PyMuPDF). **Grecia · EMEA** | 0 | 2026-10-12 |

### 🔑 `T29` — la **capa de estándares** escapa a la matriz `T28`, y tiene causa estructural

`T28` (pase 8) afirma: de **{específico del sector, maduro, permisivo}** se eligen dos. `pyHanko` las
tiene **las tres** (MIT + 807★/121 forks/6 años + específico del artefacto PAdES), y `esig/dss` casi.
No es excepción: **una implementación de estándar se publica permisiva porque su valor es la
interoperabilidad**, mientras quien construye el flujo completo del despacho quiere capturarlo y
elige AGPL. ⇒ **Adoptar el estándar, construir el flujo.** Detalle y tabla en `repos/foundations.md`.

### 🧮 El checksum de licencias (932-G1) rindió 19/19 y añadió **tres bandas nuevas**

| Licencia | Bytes medidos | Estado |
|---|---|---|
| MIT | **1.062 – 1.090** (12 casos) | banda confirmada, la más estable de la KB |
| Apache-2.0 | 11.317 | confirmada |
| **LGPL-2.1** | **26.530** | 🆕 **banda nueva — primer caso en esta KB** |
| **EUPL-1.2** | **13.832** | 🆕 **banda nueva** (licencia pública de la UE, `autogram-portal`) |
| **Unlicense** | **1.211** | 🆕 **banda nueva** — ⚠️ **cae DENTRO del rango alto de MIT**: por bytes **no** se distingue de MIT, sólo por el texto. Primera colisión de bandas que mide esta KB |
| GPL-3.0 | 35.149 | confirmada |
| AGPL-3.0 | 34.523 | confirmada |

> ⚠️ **Y eso acota el propio instrumento:** el checksum de bytes es un *detector de anomalías*, no un
> identificador. `Unlicense` (1.211 B) y `MIT` (hasta 1.090 B) están demasiado cerca. **La regla
> sigue siendo abrir el fichero.**

### 🔴 La capa de redacción confirma `T28` por tercera vez, y conviene verlo junto

| Activo | Licencia | ★ | Lectura |
|---|---|---|---|
| `seanpedrick-case/doc_redaction` | **AGPL-3.0** (34.523 B) | 64 | lo **maduro** de la categoría es copyleft de red |
| `sophia486/pii-gui` | **AGPL-3.0** | 49 | ídem, *local-first*, muy activo |
| `JuliusScheuerer/document-anonymizer` | **MIT** | 5 | lo **permisivo** es regional y pequeño (alemán) |
| `Markonick/greek-pii-redaction` | **MIT** | 0 | ídem (griego) |

**Patrón, cuarta medición consecutiva:** maduro ⇒ copyleft; permisivo ⇒ joven y/o regional. Para un
entregable comercial, las dos filas MIT son el punto de partida **aunque tengan 5★ y 0★**.

### 🧮 Censo de URLs de este pase

**19/19 direcciones resuelven** (`git ls-remote`, refs > 0), **0 archivadas**, **19/19 licencias
leídas byte a byte**. Barrido de estructura `G-L11`: **0 defectos**. **0 cabeceras como dato.**

### 🔌 Estado de los canales en esta sesión

`gh api search/repositories` ✅ · `git ls-remote` ✅ · `raw.githubusercontent.com` ✅ ·
`curl -sI github.com` 🔴 **403 para todo, ciego** · **`WebFetch` a fuentes legales primarias 🔴
`ENOTFOUND`** (`boe.es`, `edomex.quadratin.com.mx` fuera de los dominios permitidos) ⇒ **lo
regulatorio de este pase es de un solo canal y va marcado.**

---

## 🆕 2026-11-22 (pase 8) — el espinazo permisivo del plano de ingresos **existe y es genérico**

El pase 8 abre la capa de facturación, plazos y cuentas de terceros (ver `agents/trending.md` para
los agentes y `G-L17` para el fallo de canal que la mantenía invisible). Por el lado de
**infraestructura** el resultado es inverso al de los agentes: aquí no falta madurez, falta
**semántica legal**.

### Infraestructura añadida este pase — el espinazo sobre el que se construye

| Repo | Licencia (leída byte a byte) | Stars | Último commit | Qué aporta al plano de ingresos |
|---|---|---|---|---|
| [killbill/killbill](https://github.com/killbill/killbill) | **Apache-2.0 (11.357 B)** | 5.862 | 2026-11-21 | Plataforma de facturación y pagos, **14 años de vida**, 990 forks. Catálogos, planes, prorrateos, impuestos, *dunning*, plugins de pago. La base permisiva más madura de toda esta capa |
| [FOSSBilling/FOSSBilling](https://github.com/FOSSBilling/FOSSBilling) | **Apache-2.0 (11.454 B)** | 1.757 | 2026-11-20 | Facturación + clientes + órdenes en PHP, con sistema de módulos. Alternativa más ligera a Kill Bill cuando el despacho es la unidad y no hay volumen de suscripción |
| [InvoicePlane/InvoicePlane](https://github.com/InvoicePlane/InvoicePlane) | **MIT** dentro de fichero compuesto (5.087 B) — GitHub lo da como `NOASSERTION` | 3.290 | 2026-11-18 | Presupuestos → facturas → pagos, autoalojado. Ver abajo: la marca está restringida, **el código no** |
| [kimai/kimai](https://github.com/kimai/kimai) | **AGPL-3.0 (34.523 B)** ⚠️ | 5.173 | **2026-11-22** | El registro de tiempos open source de referencia: *timesheets*, tarifas por proyecto/actividad/usuario, export de facturas, API. ⚠️ Copyleft de red: sirve como **herramienta interna del despacho**, no como componente de un SaaS cerrado |
| [InvoiceShelf/InvoiceShelf](https://github.com/InvoiceShelf/InvoiceShelf) | **AGPL-3.0 (34.523 B)** ⚠️ | 2.075 | 2026-11-22 | Facturación autoalojada (fork mantenido del linaje Crater). Misma advertencia de copyleft |

**Ninguno de los cinco sabe qué es un expediente, un código UTBMS, un plazo procesal ni una cuenta
de terceros.** Esa es exactamente la distancia que hay que construir, y es la razón de que
`P28`–`P30` existan.

### 🧮 El checksum de licencias (932-G1) rindió 11/11, y afinó la banda AGPL a **una constante**

Tres lecturas AGPL-3.0 en repos sin relación —`kimai`, `deedbox-app` y
`DoGood-Studio/legal-deadline-calculator`— dan **34.523 B exactos las tres**. La banda Apache quedó
en 11.350–11.454 B (3 lecturas) y la MIT en 1.056–1.080 B (7 lecturas). Detalle en
`repos/foundations.md`.

### 🔁 `NOASSERTION`, tercera vez consecutiva — y el modo de fallo es nuevo: **el aviso de marca va primero**

`InvoicePlane` abre su `LICENSE.txt` con las restricciones de uso del nombre y el logotipo, y sólo
después incluye el texto MIT íntegro. El clasificador de GitHub lee el principio del fichero y se
rinde. **Restricción de marca ≠ restricción de código:** no se puede redistribuir *bajo el nombre*
InvoicePlane; todo lo demás que MIT permite, se puede. La regla asimétrica de bandas predijo
«compuesto» antes de abrir el fichero (5.087 B ≫ banda MIT) y acertó por tercer pase seguido.

### 🧮 Censo de URLs de este pase

**24 slugs** consultados por `search/repositories` + `ls-remote` + lectura de `LICENSE`:
**21 resuelven**, **1 devuelve 422** (`emirmrkaljevic/awesome-legal-tech`, indexado por el buscador
web y **inexistente** por el canal de GitHub), **2 existen sin fichero de licencia en 5/5 rutas**
(`Iuris-Soft`, `legal-invoice-review-agents` — descartados por ausencia *medida*, que es el único
descarte legítimo según la regla del pase 6). **0 archivados.** 1 dormancia relevante y publicada:
`OpenLawOffice`, Apache-2.0, **sin commits desde 2016-04-10**.

### 🔌 Estado de los canales en esta sesión

Idéntico al medido en los pases 6 y 7, y se vuelve a escribir porque **cambia entre sesiones**:

- ✅ `gh api -X GET search/repositories -f q='repo:<slug>'` — estrellas, SPDX, `pushed_at`,
  `archived` y forks en una llamada. **422 para slug renombrado y para inexistente por igual.**
- ✅ `git ls-remote https://github.com/<slug>` — recuento de refs: el único canal de existencia
  fiable (`0` = no existe) y el único que detecta renombrados por identidad de HEAD.
- ✅ `curl raw.githubusercontent.com/<slug>/HEAD/<ruta>` — 200/404 discrimina correctamente. **Es el
  canal de lectura de licencia**, y el único que distingue `NOASSERTION` de «sin licencia».
- 🔴 `curl -sI https://github.com/<slug>` — **403 para todo** a través del proxy: repos vivos,
  renombrados e inexistentes por igual. **La comprobación de URL que prescribe el brief sigue
  llevando cero información en este entorno.** Cuarto pase consecutivo que lo mide.
- 🔴 `gh api repos/<o>/<n>` — 403 (ámbito de sesión).

## 🆕 2026-11-22 (pase 7) — lo que se movió no fue el caudal de repos nuevos: fue la **licencia de uno viejo**

### El caudal de creación sigue seco, y ahora está medido dos pases seguidos

`gh api search/repositories -f q='legal AI created:>2026-08-01 stars:>=25'` ⇒ **`total_count` = 10**
en casi **cuatro meses**, y de esos 10 **seis ya estaban en esta KB**, dos no son legales
(`revlab` = ingeniería inversa de PE en Windows; `sigillion` = memoria para agentes) y dos se
descartan arriba. **Repos legales nuevos y relevantes por encima de 25★ en 16 semanas: 0.**

Esto **confirma** la conclusión del pase 6 con una ventana más ancha: *una vez pagada la deuda de
descubrimiento, un pase horario no puede producir activos nuevos.* Lo que sí produce, y este pase
lo demuestra, es **corregir la licencia de un activo que la KB llevaba seis pases citando mal**.

### Infraestructura añadida este pase

| Repo | Licencia (leída) | Stars | Último commit | Qué aporta |
|---|---|---|---|---|
| [harveyai/harvey-labs](https://github.com/harveyai/harvey-labs) | **MIT (1.067 B)** | **1.668** | 2026-11-12 | **Harvey LAB**: 2.010 tareas con rúbricas + harness de ejecución con adaptadores multi-modelo. La capa de evaluación permisiva que esta KB no tenía. |
| [HazyResearch/legalbench](https://github.com/HazyResearch/legalbench) | 🔴 **NOASSERTION** · licencia **por tarea** (124 CC BY · 4 MIT · 2 CC BY-SA · **30 NC** · 2 sin concesión) | 663 | 2026-03-30 | Se le da **fila y URL por primera vez**. Estaba citado en tres ficheros **sin ninguna de las dos**, y por eso nunca pasó por el barrido. |

### 🧮 Censo de URLs de este pase — el más completo de los siete

| Control | Resultado |
|---|---|
| Slugs citados en los 8 ficheros | **93** |
| Verificados por **doble canal** (`search/repositories` + `ls-remote`) | **93 / 93** |
| Inexistentes | **0** |
| Archivados | **0** |
| Renombrados | **3**, los tres ya documentados, confirmados hoy por **identidad de HEAD** |
| Bloques de tabla barridos con `P22` | **101**, **0 defectos** |

### 🔌 Estado de los canales en esta sesión (cambia entre sesiones — por eso se escribe)

| Canal | Estado hoy | Nota |
|---|---|---|
| `gh api -X GET search/repositories -f q='repo:<slug>'` | ✅ **funciona** | estrellas + SPDX + `pushed_at` + `archived` en una llamada |
| `git ls-remote https://github.com/<slug>` | ✅ **funciona** | existencia y SHA de HEAD; **el único que detecta renombrados** |
| `curl` a `raw.githubusercontent.com/<slug>/HEAD/<path>` | ✅ **funciona** | 200/404 discrimina bien; es el canal de lectura de licencia byte a byte |
| `curl -sI https://github.com/<slug>` | 🔴 **ciego** | devuelve `HTTP/1.1 200 Connection Established` (es el CONNECT del proxy) **para cualquier cosa**. El chequeo de URL que prescribe el *brief* **no aporta información aquí**; confirmado por tercer pase consecutivo. |
| `curl https://api.github.com/repos/<o>/<n>` | 🔴 **403** | la sesión no tiene ese ámbito |
| `www.damiencharlotin.com` (base de datos de citas alucinadas) | 🔴 **no resuelve** | fuera de los dominios permitidos de la sesión. **Es la fuente primaria del contador de sanciones** que esta KB cita de segunda mano: queda declarado como hueco de canal, no como dato ausente. |

---

## 🆕 2026-11-21 (pase 6, 21:40 UTC) — el caudal no estaba seco: estaba **en portugués**

El pase 5 midió que el flujo de repos legales nuevos se había secado (`legal AI
created:>2026-09-01 stars:>=40` ⇒ `total_count=4`) y concluyó, con razón para lo que medía, que
una pasada horaria ya no puede producir activos nuevos. **Este pase incorpora 6 activos nuevos sin
que esa medición fuera incorrecta** — y la diferencia explica el resto del pase:

> La consulta del pase 5 pedía `stars:>=40` **en el índice de GitHub, en inglés**. Los cuatro MCP
> de fuentes oficiales LATAM tienen **4, 2, 71 y 0 estrellas** y tres se describen en portugués.
> Ninguno habría aparecido. **No era caudal seco: era un instrumento que no apuntaba ahí.**
> Distinguir «flujo de creación» de «deuda de descubrimiento» (pase 5) sigue siendo correcto; lo
> que faltaba es que **la deuda de descubrimiento tiene idioma**.

### Repos de infraestructura nuevos (licencia leída byte a byte, 2026-11-21)

| Repo | Licencia (leída) | Capa | Por qué entra | ★ |
|------|------------------|------|---------------|---|
| [matematicsolutions/br-eli-mcp](https://github.com/matematicsolutions/br-eli-mcp) | Apache-2.0 (11.358 B) | Fuentes oficiales 🇧🇷 | 8 APIs **sin clave**: Câmara, Congresso (+DOU), `normas.leg.br`, DataJud/CNJ, STJ, CARF, TST, TCU. No scrapea Planalto. | 4 |
| [mazulo/leis-mcp](https://github.com/mazulo/leis-mcp) | MIT (1.071 B) | Legislación 🇧🇷 | **1.218.990 normas** + avisos de revogação + validación de vigencia. | **71** |
| [ivancaron/jurismcp](https://github.com/ivancaron/jurismcp) | MIT (1.078 B) | Jurisprudencia 🇧🇷 | STJ/STF/TST/TJES/LexML/BNP-CNJ/TNU/TRF4. Separa portal oficial de agregador. | 2 |
| [BEG-lag/mcp-dof](https://github.com/BEG-lag/mcp-dof) | MIT (1.082 B) | Boletín oficial 🇲🇽 | **DOF** vía API oficial **SIDOF**. Primer activo mexicano de fuente oficial en esta KB. | **0** |
| [daniel-filius/awesome-mcp-brasil](https://github.com/daniel-filius/awesome-mcp-brasil) | **CC0-1.0** (7.048 B) | Índice + canal | 13 entradas *Jurídico/Legislativo* entre 8 secciones. **Dominio público** ⇒ derivable sin atribución. | 0 |
| [rohasnagpal/legal-ai-skills](https://github.com/rohasnagpal/legal-ai-skills) | MIT (1.069 B) | Skills | 244 skills, 17 especialistas + router; India/EE. UU./RU/**Singapur**. Alternativa permisiva a la lista CC-BY-NC-ND. | **214** |

### 🧮 El checksum de licencias (932-G1) rindió 7/7 — y afinó **dos** bandas

- **CC0-1.0 es exacta, no aproximada:** `awesome-mcp-brasil`, `chen-friedman/awesome-legaltech` y
  `General-Legal/legal-templates` miden **7.048 B los tres**. CC0 no lleva línea de titular, así
  que no tiene dispersión ⇒ **cualquier desvío del 7.048 indica fichero modificado**.
- **Apache-2.0 tolera cola, no cabecera:** `apache/ofbiz-framework` mide **11.906 B**, +548 sobre
  la banda, porque incorpora el `NOTICE` **dentro** del fichero. La banda sigue siendo válida como
  clasificador; el desvío por arriba hay que leerlo como *licencia + apéndice*, no como otra
  licencia.
- **Y una refutación de fuente indexada:** una fuente afirma que **iDURAR ERP/CRM** es «fully
  open-source under the MIT license». Es **AGPL-3.0**: `LICENSE` mide **34.230 B**, banda AGPL
  (~34.500). El checksum lo predijo antes de leer el encabezado. Ver `verticals/solutions.md`.

### 🔌 El juego de canales cambió respecto del pase 5, y eso invalida dos instrumentos prescritos

| Canal | Pase 5 | Pase 6 (medido con par conocido-bueno/conocido-malo) |
|-------|--------|------------------------------------------------------|
| `gh api search/repositories` | ✅ ★+SPDX+`pushed_at` | 🔴 **422** salvo repos de la sesión |
| `git ls-remote` (existencia + **renombrado**) | ✅ oráculo prescrito para toda la rotación | 🔴 **0 refs para todo**, repos vivos incluidos |
| `raw.githubusercontent.com/.../HEAD/<f>` | ✅ | ✅ confirmado — oráculo **positivo** (200 = existe; 404 = no concluyente) |
| WebFetch sobre `github.com/<slug>` | no usado | ✅ **★ + licencia + README**: el sustituto de `search/repositories` |

⇒ **Consecuencia honesta para este pase: 83/83 URLs resuelven, pero los renombrados NO están
comprobados** y no hay `pushed_at` para las filas nuevas (van con `n/d ⚠️`, no con fecha
inventada). **Regla:** ningún pase hereda el juego de canales del anterior; se sondea primero.

### ✅ Barrido de integridad del pase 6

83/83 URLs resuelven (0 bajas) · **91 bloques de tabla, 0 defectos** (`P22`/G-L11 aguanta tras
+9 filas) · 7/7 licencias en banda · 0 filas repintadas por deriva de ★ · append-only respetado en
los dos ficheros de tendencias.

## 🆕 2026-11-21 (pase 5, 01:38 UTC) — el caudal de repos legales nuevos se ha secado, y es medible

**Instrumento del pase, barato y reproducible:** en vez de preguntar «¿qué hay de nuevo?» (que
devuelve lo que el ranking quiera), preguntar **cuántos activos legales nuevos han superado un
umbral de señal en una ventana datada**:

```bash
gh api -X GET search/repositories -f q='legal AI created:>2026-09-01 stars:>=40' \
  -f sort=stars -f order=desc --jq '.total_count'
```

**Resultado, 2026-11-21: `total_count = 4`.** Y al leer los cuatro, sólo **dos son legales**:

| Repo | Licencia | Stars | Creado/push | ¿Legal? |
|---|---|---:|---|---|
| [FuturixAI-and-Quantum-Works/Prism-Legal-OS](https://github.com/FuturixAI-and-Quantum-Works/Prism-Legal-OS) | AGPL-3.0 | 226 | 2026-10-03 | ✅ sí — **ya estaba en esta KB** desde el pase 3 |
| [meta-models/legal-agent-workshop](https://github.com/meta-models/legal-agent-workshop) | **MIT** | 73 | 2026-11-06 | ✅ sí — **nuevo, se incorpora** |
| [paveldevyatov/refund-anything-ai-prompt](https://github.com/paveldevyatov/refund-anything-ai-prompt) | MIT | 104 | 2026-10-06 | ❌ no — reclamaciones de consumo, no práctica jurídica |
| [msmahdinejad/iran-bourse-mcp](https://github.com/msmahdinejad/iran-bourse-mcp) | MIT | 42 | 2026-11-15 | ❌ no — bolsa de Teherán; entra por la palabra «legal» en otro contexto |

⇒ **En once semanas, UN solo repo legal nuevo cruzó los 40★.** Compárese con los pases 2 y 3 de
anteayer, que incorporaron 7 filas nuevas cada uno — pero **de repos preexistentes que la KB no
había encontrado**, no de repos nuevos. **Son dos fenómenos distintos y la KB los estaba
confundiendo:** *caudal de creación* (se ha secado) vs *deuda de descubrimiento* (era enorme y se
está pagando). Que los pases encuentren muchas filas nuevas **no** significa que el ecosistema
crezca rápido; significa que la KB venía con retraso.

**Implicación para la rotación, y es la que importa:** una vez pagada la deuda de descubrimiento,
**un pase horario sobre la misma industria no puede producir activos nuevos** — el caudal real es
de ~1 repo relevante al mes. La frecuencia útil de repaso de `agents/top.md` y
`repos/foundations.md` es **semanal o mensual**, no horaria. Lo que sí rinde en cada pase es
**verificación, corrección y cierre de huecos**, que es a lo que este pase dedicó el presupuesto.

### Repos nuevos incorporados en este pase

| Repo | Licencia (leída) | Stars | Push | Capa |
|---|---|---:|---|---|
| [AI4CharityPL/kancelaria-lex](https://github.com/AI4CharityPL/kancelaria-lex) | **MIT** (1.069 B) | 60 | 2026-08-23 | **Expedientes judiciales locales con verificación de cita por construcción** (Polonia). Localidad impuesta por red: 4 segmentos Docker, 3 con `internal: true`. OCR con **marcador permanente** — cada cita derivada de escaneo se muestra como `z OCR`, porque «apunta a un carácter del expediente» y «apunta a un carácter de **la lectura** del expediente» no son lo mismo. **Ninguna otra fila de esta KB hace esa distinción de procedencia.** |
| [boyeesu/Kourti](https://github.com/boyeesu/Kourti) | **MIT** (1.069 B) | 1 | 2026-11-01 | **Practice management permisivo** — cierra el hueco (ver `verticals/solutions.md`). React + Node + PostgreSQL. |
| [meta-models/legal-agent-workshop](https://github.com/meta-models/legal-agent-workshop) | **MIT** | 73 | 2026-11-06 | **Enablement**: capa de verificación ejecutada *fuera* del control del agente, con firma del abogado. |
| [mayan-edms/Mayan-EDMS](https://github.com/mayan-edms/Mayan-EDMS) | **Apache-2.0** (puntero 586 B) | 850 | 2026-05-23 🪦 | DMS con estados de workflow. **Espejo** (sin PRs/issues). |

### 🧮 El checksum de licencias (932-G1) corrigió a GitHub **dos veces en el mismo pase**, una por cada lado de la regla

| Repo | GitHub dice | Bytes | Predicción de la regla | Lectura real |
|---|---|---:|---|---|
| OpenSign | `NOASSERTION` | **35.051** | por encima de la banda AGPL ⇒ **compuesta** | ✅ AGPL-3.0 + carve-out `customRoute` + terceros |
| Mayan EDMS | `NOASSERTION` | **586** | muy por debajo de la banda Apache ⇒ **puntero** | ✅ puntero Apache-2.0 genuino |

**`NOASSERTION` no significa «sin licencia»: significa «el clasificador de GitHub no pudo».** En
los dos casos la licencia era perfectamente utilizable y los bytes lo dijeron antes de leer nada.
🔴 **Esto cambia una práctica de esta KB:** las filas que se descartaron por `NOASSERTION` sin
abrir el fichero deben revisarse. En este pase se revisaron las dos que había, y **las dos eran
adoptables** (una AGPL con carve-out, una Apache-2.0 limpia).

### 🔧 G-L11 — barrido de **estructura** de tabla, no de filas: 86 bloques, 2 defectos

Control nuevo, mecánico y sin red. Los controles de esta KB validan *filas*; ninguno validaba la
**tabla**. Encontró que la tabla principal de `agents/top.md` estaba **partida en dos** por una
línea en blanco, dejando **7 filas sin cabecera** — las mismas 7 que el pase 4 auditó una por una
y declaró correctas. Lo eran: *el defecto estaba en el carácter que las separaba de su cabecera.*

```bash
# exige, por cada bloque de lineas que empiezan por '|':
#   (1) fila separadora |---| en la 2.a posicion   -> si falta, es tabla sin cabecera
#   (2) numero de columnas constante en todo el bloque
python3 - <<'PY'
import re,glob
for f in sorted(glob.glob('*/*.md')):
    L=open(f,encoding='utf-8').read().split('\n'); i=0
    while i<len(L):
        if L[i].lstrip().startswith('|'):
            s=i; blk=[]
            while i<len(L) and L[i].lstrip().startswith('|'): blk.append(L[i]); i+=1
            sep=len(blk)>1 and re.match(r'^\|[\s:|-]+\|?\s*$',blk[1].strip())
            n=[len(re.split(r'(?<!\\)\|',b.strip().strip('|'))) for b in blk]
            if not sep or len(set(n)-{n[0]})>0: print(f'{f}:{s+1} sep={bool(sep)} cols={n}')
        else: i+=1
PY
```

**Resultado tras la reparación: 86 bloques, separadora presente en todos, 0 mismatches de
columnas.** (El propio P22, al ejecutarse sobre esta KB, encontró **2** defectos: la tabla partida
de `agents/top.md` y —al redactar el cuadro que la documenta— una **barra vertical sin escapar
dentro de *inline code***, que en GFM también parte la celda. Documentar el fallo lo reprodujo.) ⇒ **Correr esto en las 12 industrias**: es gratis y detecta pérdida silenciosa de
entidades.

---

## 🆕 2026-11-21 (pase 4) — el censo de nombre: `LawLink` son 113 repos, `docassemble` son 1.444, y significan lo contrario

**Instrumento nuevo de este pase** (`compose/patterns.md` → **P18**): contar cuántos repos comparten
un nombre **antes** de escribir «**el**» seguido de ese nombre.

```
LawLink     in:name → 113        docassemble in:name → 1.444
awesome-legaltech in:name → 5    OpenContracts in:name → 17
```

**Y el control es el hallazgo, no el censo.** `docassemble` tiene **más** homónimos que `LawLink` y
es el mejor activo del fichero. La diferencia está en la **forma**: en `docassemble` **un solo repo
tiene el nombre desnudo con 1.015★** y los 1.443 restantes son **`docassemble-<extensión>`**
(`-AssemblyLine`, `-ALWeaver`, `-docusign`…) ⇒ **ecosistema de paquetes, señal de salud**. En
`LawLink` **muchos repos tienen el nombre idéntico y todos ~0★** ⇒ **comunal de nombre, el nombre no
identifica nada**. Un `total_count` alto **sube** la confianza en el primer caso y la **destruye** en
el segundo. Tabla del discriminador en P18.

### Lo que el censo corrigió en esta KB, en dos sitios a la vez

1. **`verticals/solutions.md`** — el pase 3 escribió que los tres slugs de LawLink eran *«un
   codebase espejado en tres cuentas, ni una bifurcación divergente»*. Hay un **cuarto**:
   **`appleoppa/LawLink`, HEAD `535a3531…` ≠ `4736aa10…`** ⇒ **bifurcación divergente real**, MIT
   1.072 B, mismo titular (叶森 / Sen Ye), **ausente del índice de búsqueda** ⇒ sin estrellas, sin
   `archived`, sin `pushed_at`: **adoptable en licencia, no evaluable en vitalidad.** Y es
   precisamente la que las fuentes secundarias recomiendan («un fork que añade integraciones»).
2. **`repos/foundations.md`** — el pase 3 escribió que `awesome-legaltech` eran *«dos repos distintos
   con nombre idéntico»*. **Son cinco**, y el tercero es un activo nuevo de verdad (abajo).

> 🔧 **G-L7 — una prueba de procedencia sólo es tan completa como el conjunto de candidatos que se
> le pasa, y ese conjunto no sale de una búsqueda web: se censa.** **P16 (identidad de HEAD) es
> ciego al comunal de nombre; P18 (censo) es ciego a los alias no indexados.** Hacen falta los dos,
> y en ese orden.

### Repo nuevo del pase: `apiotrowski-afk/awesome-legaltech-pl` (Polonia)

**CC-BY-4.0 leída, 17.023 B · 14★ · `pushed_at` 2026-11-20** — el más activo de los cinco
`awesome-legaltech`. «Prawo w kodzie»: APIs del **Sejm/ELI, SAOS, CBOSA**, jurisprudencia, servidores
**MCP**, skills de AI y anonimización. **Polonia es jurisdicción nueva en esta KB** (sólo estaba vía
`ContextGem`, que es herramienta, no fuente) ⇒ **EMEA pasa a cinco jurisdicciones con activo propio:
DE, ES, IT, CH, PL.**

**Y es el único índice legal de esta KB que Globant puede derivar:** CC-BY-4.0 permite **uso
comercial y derivados con atribución**, frente a `Vaquill-AI/awesome-legaltech` (**sin licencia**,
273★), `lawve-ai/awesome-legal-skills` (**CC-BY-NC-ND**, 966★) y `chen-friedman` (CC0 pero dormido
desde abril). 🔑 **Se declara con «escala de apertura y control automático de frescura»: automatiza
las dos cosas que esta KB hace a mano cada pase.** Leer su implementación el próximo pase como
**par metodológico**, no como fuente.

### 🔴 G-L9 — el repositorio **VACÍO**: una signatura de canal que ningún control de esta KB detectaba

Descubierto en la verificación final de este pase, sobre una fila que este mismo pase acababa de
publicar como «4 años muerto»: **`JSv4/awesome-legaltech` no está muerto, está vacío.**
**API presente** (4★, `archived=false`, `disabled=false`) · **`size=0`** · **`git ls-remote`
exit 0 con CERO refs** · **`raw` 404** · **`created_at` y `pushed_at` separados por 1 SEGUNDO**.
Creado desde la web, nunca empujado.

**Las dos trampas, en instrumentos que esta KB ya usa:**
1. **`pushed_at` reporta un push que no llevó contenido.** Los tres campos de 932-G6
   (★/`pushed_at`/`archived`) lo publican como *«dormido»*, y dormido **implica algo que forkear**.
   ⇒ **Hace falta `size`, que viaja en el mismo payload y nadie leía** — exactamente el mismo
   patrón de desperdicio que 932-G1 con los bytes de licencia.
2. **`ls-remote` devuelve EXIT 0**, así que es invisible a toda comprobación de error. El script de
   **P16** lo clasifica como *«NO EXISTE (o es privado)»*: **falso en las dos ramas**, y P16
   confunde **tres** estados (inexistente / privado / vacío) en una sola.

**Discriminador gratis: `size == 0` + `created_at == pushed_at`.** Taxonomía de seis estados y
corrección de P16 en `repos/foundations.md` → **G-L9**. **Aplicar en toda la rotación.**

### ⚠️ Corrección a la tabla de bandas del checksum de licencias (932-G1), la primera desde que se importó

La banda heredada de **CC-BY-4.0** era *«~18.650 B»*; este fichero mide **17.023 B** y es CC-BY-4.0
**confirmado por lectura**. ⇒ Banda corregida a **17.000–18.700 B**. Era demasiado estrecha y
**habría producido un falso positivo.** Confirma el caveat del propio método: **los bytes MARCAN, la
lectura DECIDE.** **Propagar a las demás KBs de la rotación.**

## 🆕 2026-11-21 (pase 3) — un Estado mantiene ley-como-código en MIT, y el checksum de licencias se confirma entre industrias

**Divergencia mantenida:** este fichero cubre **repos e infraestructura**; los agentes y los
movimientos de producto van en `agents/trending.md`.

**Qué cambió respecto al pase de hace una hora:** el pase 2 cerró diciendo que *«el corpus
permisivo es más escaso que el código permisivo»* y que el corpus abierto venía de voluntarios
(`opencaselaw`) o de dominio público (`legal-templates`). **Hoy aparece una tercera fuente, y es
la de mayor autoridad posible: el propio Estado.**

### Repos de infraestructura nuevos (verificados 2026-11-20, pase 3)

| Repo | Licencia (leída) | Stars | Último commit | Señal |
|------|------------------|------:|---------------|-------|
| [betagouv/mon-entreprise](https://github.com/betagouv/mon-entreprise) | MIT (1.074 B) | 337 | **2026-11-20** | **Ley como código, mantenida por el Gobierno francés** (beta.gouv.fr). Derecho laboral/fiscal/societario francés como **reglas ejecutables** (`publicodes`), no como prompts. MIT ⇒ incorporable. |
| [thunlp/CAIL](https://github.com/thunlp/CAIL) | MIT (1.063 B) | 519 | 2019-05-13 🪦 | **Chinese AI & Law Challenge**: el benchmark fundacional de AI legal en chino. Cubre el hueco de evaluación en APAC (la KB sólo tenía LegalBench, en inglés). Entra **como dataset y definición de tarea**, no como código vivo. |
| [stella/stella](https://github.com/stella/stella) | Apache-2.0 (11.358 B) | 282 | **2026-11-20** | Workspace legal permisivo con commit de hoy; ver `verticals/solutions.md`. |

### 🧮 El checksum de bytes de licencia se corrobora ENTRE INDUSTRIAS ⇒ es una constante, no una heurística

Esta familia de KBs lleva meses registrando el tamaño en bytes de cada licencia. El pase 3 lo usó
como **checksum** sobre 7 licencias nuevas y no relacionadas: **7 dentro de banda, 0 fuera, 0
falsas alarmas.** El resultado decisivo:

> **`Prism-Legal-OS` mide 34.523 B de AGPL-3.0 — exactamente el mismo número que la KB de gaming
> registró para `grafana` y que esta KB registró para `courtlistener`.** Tres repos sin relación,
> tres industrias, un número idéntico ⇒ **la banda es la longitud del texto canónico de la FSF**,
> no una estimación local. Coste de red adicional: **cero** (el fichero ya se descarga para leerlo).

Bandas confirmadas: MIT/Expat **1.050–1.150** · CC0 **~7.048** · Apache-2.0 **~11.358** ·
MPL-2.0 ~16.700 · CC-BY-NC-ND-4.0 ~19.122 · **AGPL-3.0 ~34.523** · GPL-3.0 ~35.149.
Regla asimétrica: por encima de banda ⇒ licencia compuesta o preámbulo (**leer el fichero**); muy
por debajo ⇒ **fichero puntero** (seguir el puntero, **nunca** concluir «sin licencia»).

### 🔧 Instrumento nuevo del pase, aplicable a toda la rotación: identidad de HEAD por `git ls-remote`

```bash
# ¿El slug viejo y el nuevo son el mismo repo? Mismo SHA = sí, criptográficamente.
git ls-remote https://github.com/<slug-viejo> HEAD
git ls-remote https://github.com/<slug-nuevo> HEAD
```

`git ls-remote` **sigue la redirección de renombrado** y devuelve el SHA, así que cierra lo que ni
la API ni `raw` pueden cerrar por separado. Resultados en este fichero y en `agents/top.md`:
**3 renombrados probados por SHA** (incluido uno que el pase 2 había diagnosticado mal como «repo
no indexado») y **3 slugs de `LawLink` probados como un único codebase espejado** (mismo HEAD
`4736aa10…`, mismo titular de copyright), lo que **desbloquea** el único *practice management*
permisivo de la KB.

**Y lo que NO es un instrumento de existencia aquí:** `gh api repos/<owner>/<name>` devuelve **403
«access not enabled for this session»** para cualquier repo no adjunto, **incluidos los que existen
con certeza** (probado contra `docling-project/docling`, 70.826★). Un pase que lea ese 403 como
«borrado» destruiría filas vivas. Canales válidos: `search/repositories`, `raw`, `git ls-remote`.

### 📋 Barrido de integridad del pase 3

- **65 URL de GitHub** reextraídas y comprobadas: **62 resuelven**, **3 devuelven 422 y los 3
  están explicados** (2 slugs obsoletos citados a propósito + 1 renombrado no detectado, ya
  corregido). **0 enlaces roto sin declarar.**
- 🔧 **G-L7, hueco de método cerrado:** el barrido sólo miraba `github.com/...`, así que **28
  slugs citados en backticks sin URL nunca se habían verificado** — entre ellos
  **`lexifina/global-law`, de la que `repos/foundations.md` deriva toda la regla del grant partido
  código/corpus**. Verificados los 28: 24 se confirman, 1 (`nlpaueb/legal-bert`) no existe como
  repo y **la KB ya lo decía correctamente**, y 3 son los `LawLink`. La regla se sostuvo **por
  suerte, no por método**; ahora el barrido incluye los slugs sin enlace.
- Estrellas y `pushed_at` del pase 2: **revalidados uno por uno, coinciden** (máx. +1★).

---

## 🆕 2026-11-20 (pase 2) — el corpus en dominio público existe, y la capa de e-discovery nunca se había mirado

**Divergencia mantenida:** este fichero cubre **repos e infraestructura**; los agentes van en
`agents/trending.md`.

**Qué cambió respecto al pase de hace unas horas:** aquel pase escribió que *«el corpus permisivo
es más escaso que el código permisivo»* y coronó `General-Legal/legal-templates` (CC0) como el
único corpus incorporable a un entregable cerrado. **Hoy hay un segundo, y es jurisprudencia real,
no plantillas.**

### Repos de infraestructura con tracción (verificados 2026-11-20, pase 2)

| Repo | Licencia (leída) | Capa | Señal | Stars |
|------|------------------|------|-------|-------|
| [DevnorsAI/devnors-data-python](https://github.com/DevnorsAI/devnors-data-python) | MIT (1.064 B) | Acceso a datos | SDK Python de sentencias, normativa, registro mercantil y listas de morosos judiciales de China. Creado jul-2026, 867★ en 4 meses. | 867 |
| [shmsoft/FreeEed](https://github.com/shmsoft/FreeEed) | Apache-2.0 (12.177 B) | **E-discovery** | **Capa entera que esta KB no tenía.** Creado 2011-02-24, **commit de hoy**: 15 años de continuidad, el récord de esta KB con diferencia. | 155 |
| [ThomasMoreAI/legal-skills-open](https://github.com/ThomasMoreAI/legal-skills-open) | Apache-2.0 (11.314 B) | Conocimiento | 18.000+ skills en 54 jurisdicciones, **Apache-2.0 sobre el contenido**. Cobertura LATAM real. | 141 |
| [jonashertner/opencaselaw](https://github.com/jonashertner/opencaselaw) | **MIT (1.069 B) + CC0 datos** | **Corpus** | **El hallazgo del pase.** 1M+ sentencias suizas (1875–hoy, 26 cantones, 3 idiomas), 21k leyes, grafo de citas de 10M de aristas. MCP + REST + CLI + **Parquet**. Commit de hoy. | 80 |

**4 filas, las 4 verificadas por API de búsqueda + lectura byte a byte del LICENSE. 0 placeholders.**

### 🆕 Por qué `opencaselaw` cambia una conclusión publicada de este fichero

Este fichero venía sosteniendo que **el grant partido código/corpus** es el modo de fallo propio
del sector: código permisivo, corpus restringido. `opencaselaw` tiene el grant partido **a favor**:

| Parte | Licencia | Consecuencia |
|-------|----------|--------------|
| Código (42 tools MCP, REST, CLI) | MIT (1.069 B) | Se integra en producto cerrado. |
| **Datos (1M+ sentencias, 21k leyes, grafo de citas)** | **CC0** | **Dominio público: el texto entra en el entregable del cliente sin atribución ni cadena de licencias.** |

⇒ **El grant partido no es intrínsecamente un problema: es un problema cuando se parte en la
dirección contraria.** La lección operativa no es «desconfiar del grant partido», es
**«leer las dos mitades»** — que es lo que esta KB ya hacía y ahora tiene un caso positivo que lo
demuestra.

Y aporta una primitiva que ningún otro repo de esta KB tiene como comando:

```bash
# devuelve, por cada referencia: si la sentencia existe y cuál es
ocl citations resolve 'BGE 136 III 513' '4A_747/2012' 'BGE 999 III 1'
```

Con la regla de Indiana (Trial Rule 11, 1-ago-2026) y la sanción colombiana **AC739-2026**, esto
deja de ser una utilidad de investigación y pasa a ser **un control con consecuencia disciplinaria
detrás**. Ver `compose/patterns.md` → P10.

### Observación metodológica de este pase

El pase anterior corrigió la creencia heredada de que *«la API de GitHub está bloqueada»*. Este
pase corrige algo más fino: **las consultas estaban formuladas por nombre de agente, no por capa
de arquitectura.** Buscar `legal mcp server` y `ediscovery` devolvió 13 y 56 repos donde buscar
`legal ai agent` devolvía 13 en total. **La cobertura de una KB está limitada por el vocabulario
de sus consultas antes que por lo que existe en GitHub.**

⚠️ Y un recordatorio del coste del ruido: de los 56 resultados de `ediscovery`, **la mayoría son
falsos positivos de *service discovery*** (ECS, etcd, Prometheus). Una capa puede parecer vacía
porque el término está ocupado por otra industria.

### Huecos declarados

- 🔴 **Corpus LATAM en licencia permisiva: sigue vacío.** `opencaselaw` (CH) y `oldp` (DE) cubren
  EMEA; `CourtListener` (US) es AGPL-3.0. **No hay equivalente para ningún país LATAM.**
- 🟢 **Cerrado este pase:** e-discovery (`FreeEed`). Se deja constancia de que el hueco existió
  **sin declararse** durante todos los pases anteriores, porque la capa no se buscó.
- 🔴 **Practice management permisivo:** sigue abierto (ver `verticals/solutions.md`).

🗄️ *Nota de histórico: la sección de abajo es el primer pase del 2026-11-20, conservado íntegro.*

## 2026-11-20 (pase 1) — corpus, firma y el canal que esta KB creía cerrado

**Divergencia mantenida:** este fichero cubre **repos e infraestructura**; los agentes van en
`agents/trending.md`. Este pase añade dos capas que la KB no tenía: **corpus de plantillas con
licencia redistribuible** y **firma electrónica**.

### Repos de infraestructura con tracción (verificados 2026-11-20)

| Repo | Licencia (leída) | Por qué importa ahora | Stars | Último commit |
|------|------------------|----------------------|-------|---------------|
| [docling-project/docling](https://github.com/docling-project/docling) | MIT | **70.821★** (+721 en 16 días). Sigue siendo la entrada por defecto del pipeline documental y el backend de lectura de ContextGem. | **70.821** | 2026-11-20 |
| [data-privacy-stack/presidio](https://github.com/data-privacy-stack/presidio) | MIT (1.084 B) | **11.989★.** PII en texto, imágenes y datos estructurados; el componente que hace viables los despliegues EMEA (EU AI Act) y LATAM (LGPD). ⚠️ **RENOMBRADO** desde `microsoft/presidio` — la KB apuntaba al slug viejo. | **11.989** | 2026-11-19 |
| [Unstructured-IO/unstructured](https://github.com/Unstructured-IO/unstructured) | Apache-2.0 | **15.770★ — primera medición**: la KB lo publicaba con «—», así que resulta ser **más grande que Presidio**, no un complemento menor de Docling. | **15.770** | 2026-11-19 |
| [OpenSignLabs/OpenSign](https://github.com/OpenSignLabs/OpenSign) | ⚠️ **AGPL-3.0** (35.051 B) | 🆕 **Capa que esta KB nunca tuvo: la firma electrónica.** Alternativa open source a DocuSign. Ningún flujo legal termina sin firma. ⚠️ La API dice `NOASSERTION`; el fichero son 35.051 B con 16 menciones a Affero. Rama por defecto **`staging`**. | **7.315** | 2026-11-20 |
| [apache/tika](https://github.com/apache/tika) | Apache-2.0 | **4.153★ — primera medición.** ~1.000 formatos; el que sigue ganando en e-discovery y formatos legacy. | 4.153 | 2026-11-20 |
| [General-Legal/legal-templates](https://github.com/General-Legal/legal-templates) | CC0-1.0 (7.048 B) | 🆕 **El mayor corpus abierto de plantillas legales hallado.** CC0 = dominio público sin atribución obligatoria: **el único régimen que permite incorporar el texto en un entregable cerrado de cliente** sin arrastrar cadena de licencias. | **3.753** | 2026-09-22 |
| [securitybunker/databunker](https://github.com/securitybunker/databunker) | MIT (1.078 B) | 🆕 Vault de PII con API para GDPR/CCPA: cifra y custodia los datos personales fuera de la base de la aplicación y devuelve tokens. **Complementa a Presidio** — Presidio *detecta y redacta*, Databunker *custodia*. Rama **`master`**. | 1.498 | 2026-11-20 |
| [jhpyle/docassemble](https://github.com/jhpyle/docassemble) | MIT | **1.015★.** Entrevistas guiadas + document assembly. El documento sale de **plantilla determinista, no de generación** → el patrón más defendible que existe ante un regulador. Rama **`master`**. | 1.015 | 2026-11-13 |
| [freelawproject/courtlistener](https://github.com/freelawproject/courtlistener) | ⚠️ **AGPL-3.0** (35.140 B, **`LICENSE.txt`**) | Archivo judicial EE. UU., muy activo. CaseCite lo usa como fuente externa de research. Gran corpus, licencia de red. | 1.076 | 2026-11-20 |
| [accordproject/template-archive](https://github.com/accordproject/template-archive) | Apache-2.0 (11.356 B) | 🆕 Plantillas del **Accord Project** (Linux Foundation): contratos como plantillas con lógica ejecutable. **Gobernanza de fundación, no de autor individual** — poco común en este sector y relevante para riesgo de proveedor. | 381 | 2026-10-20 |
| [openlegaldata/awesome-legal-data](https://github.com/openlegaldata/awesome-legal-data) | **NONE** ⚠️ | 🆕 Índice de fuentes de datos legales abiertos, del equipo de OLDP. Útil para localizar corpus por país. Sin licencia: usar como mapa, no redistribuir. Rama **`master`**. | 330 | 2026-10-20 |
| [Vaquill-AI/awesome-legaltech](https://github.com/Vaquill-AI/awesome-legaltech) | **NONE** ⚠️ | 🆕 **8× el índice que esta KB venía usando**, y además cubre servidores MCP. Mismo nombre de repo que `chen-friedman/awesome-legaltech` (34★), dueño distinto — **no es un renombrado, es que el pequeño estaba coronado.** | 273 | 2026-10-26 |
| [openlegaldata/oldp](https://github.com/openlegaldata/oldp) | **MIT** | Sigue siendo **la única plataforma de corpus legal con licencia permisiva**. Django + Elasticsearch + API REST. | 164 | 2026-11-11 |
| [LexPredict/lexpredict-lexnlp](https://github.com/LexPredict/lexpredict-lexnlp) | ⚠️ **AGPL-3.0** | 798★ — **primera medición**. 🪦 Y **30 meses sin commits**, también primera medición. La KB lo listaba como repo fundacional sin indicar ninguna de las dos cosas. Rama **`master`**. | 798 | 2024-05-27 |

**14 repos, los 14 verificados hoy por API + lectura de licencia.**

### Observación metodológica de este pase — rectificando la del pase anterior

> El pase del 2026-11-04 escribió aquí: *«el payload AGPL es prácticamente constante porque no
> interpola ningún nombre»*, apoyándose en **35.140 B** (courtlistener), **34.519 B** (lexnlp) y
> **34.523 B** (mike). **Las tres cifras refutan la afirmación en el mismo renglón:** courtlistener
> difiere de los otros dos en **617 B**. Leído hoy el fichero, el motivo es que **sí lleva texto
> antepuesto**: `"This software and any associated files are Copyright 2010, Free Law Project."`
> sobre el AGPL canónico de ~34.523 B. Y un segundo error de método en la misma frase: la KB
> declaraba leer `.../<rama>/LICENSE`, pero **courtlistener no tiene `LICENSE`** — tiene
> **`LICENSE.txt`**, y `LICENSE` devuelve 404. **El procedimiento publicado no reproducía el
> resultado publicado.**

**La regla correcta, y es útil:** las licencias tienen longitudes canónicas — MIT/Expat
1.050–1.150, CC0 ~7.048, Apache-2.0 ~11.358, MPL-2.0 ~16.700, AGPL-3.0 ~34.523, GPL-3.0 ~35.149.
Una fila cuyos bytes caen fuera de la banda de su familia **está mal clasificada o lleva texto
añadido**, y la regla es **asimétrica**: bytes *por encima* ⇒ preámbulo o licencia compuesta (leer
el fichero); bytes *muy por debajo* ⇒ **fichero puntero** (seguir el puntero, nunca concluir «sin
licencia»). Aplicada hoy a 12 licencias leídas: **3 señaladas, 3 explicadas, 0 falsas alarmas.**

### 🆕 Un modo de fallo nuevo, y es específico de esta industria

**En legal, la licencia del repo frecuentemente NO cubre el texto legal que contiene.** Los dos
casos los destapó la regla de bytes:

- **`lexifina/global-law`** (2.143★, activo hoy) — `LICENSE.md` de **935 B**, muy por debajo de los
  ~7.048 de CC0 ⇒ señalado como puntero. Es **CC0 1.0 en forma corta** y lleva una sección
  *«What this does not cover»*: cubre el árbol de jurisdicciones, el manifiesto, las herramientas,
  los tests y la documentación — **no la ley**, que vive en `lexifina/<country>-law` como
  **submódulos git, cada uno con su propio LICENSE y SOURCES.md**. La API dice `NOASSERTION`.
- **`mhfed/vn-law-check`** (508★) — `LICENSE` de **1.356 B**, ~200 por encima de la banda MIT ⇒
  señalado. Es **MIT + nota añadida**: *«does not and cannot license the underlying Vietnamese
  legal texts»*. (Su aviso de copyright nombra *"Contributors to vn-web-compliance-audit"*, **un
  proyecto distinto del nombre del repo** — señal de derivación sin confirmar.)

**Por qué importa para un entregable:** decir «el repo es MIT» **no responde la pregunta del
cliente**, que es *¿puedo redistribuir el corpus?*. Son **dos licencias** y hay que verificar las
dos. Es el análogo exacto de la pregunta de los *pesos del modelo* que la KB de gaming dejó
abierta: en ambos casos **la mitad del entregable queda fuera de la licencia que se verificó.**

### Huecos declarados

- ✅ **CERRADO: «ningún repo de infraestructura legal de origen EMEA/APAC».** Artefacto de
  búsqueda. El canal `topic:` devuelve activos alemanes, italianos, franceses (`betagouv/mon-entreprise`,
  MIT, 337★, del gobierno francés), rumanos, coreanos, vietnamitas, taiwaneses e indios.
- 🔴 **Ningún repo de infraestructura legal de origen LATAM.** Confirmado hoy con vocabulario es/pt.
- 🔴 **No existe practice management open source permisivo con procedencia clara** — y este pase
  **refutó el único candidato** («Kourti Legal» no existe). Ver `verticals/solutions.md`.
- 🔴 **No existe firma electrónica open source permisiva.** OpenSign, la única relevante, es
  AGPL-3.0. Para un entregable cerrado esta capa se compra, no se forkea.
- 🔴 **En legal el corpus es más escaso que el código:** de los cinco repos de datos de
  `repos/foundations.md`, **sólo dos permiten redistribuir** (OLDP MIT, legal-templates CC0); dos
  son AGPL y uno no declara licencia. Al contrario que en la mayoría de industrias de esta rotación.

---

## 🗄️ Histórico de pases anteriores

## 2026-11-04 — infraestructura, no agentes

**Divergencia deliberada:** hasta este pase, este fichero era **byte a byte idéntico** a
`agents/trending.md`. Desde hoy cubre la capa de infraestructura — parsing, PII, corpus — que es
donde está el trabajo real de un engagement legal y donde el histórico no miraba.

### Repos de infraestructura con tracción (verificados 2026-11-04)

| Repo | Licencia (leída) | Por qué importa ahora | Stars |
|------|------------------|----------------------|-------|
| [docling-project/docling](https://github.com/docling-project/docling) | MIT | **70.1k★.** Se ha convertido en la entrada por defecto del pipeline documental: PDF, DOCX, PPTX, XLSX, HTML, EPUB, ODF, email, imágenes, LaTeX, audio y vídeo, preservando estructura y páginas. Es además el backend de lectura de ContextGem. | 70.1k |
| [microsoft/presidio](https://github.com/microsoft/presidio) | MIT | **11.7k★.** PII en texto, imágenes y datos estructurados. En 2026 deja de ser "nice to have": es el componente que hace viables los despliegues EMEA (EU AI Act) y LATAM (LGPD). | 11.7k |
| [Unstructured-IO/unstructured](https://github.com/Unstructured-IO/unstructured) | Apache-2.0 | Alternativa/complemento a Docling con más conectores de ingesta. | — |
| [apache/tika](https://github.com/apache/tika) | Apache-2.0 | ~1.000 formatos. El que sigue ganando en e-discovery y formatos legacy. | — |
| [jhpyle/docassemble](https://github.com/jhpyle/docassemble) | MIT | **999★.** Entrevistas guiadas + document assembly. El documento sale de plantilla determinista, no de generación → patrón defendible. | 999 |
| [openlegaldata/oldp](https://github.com/openlegaldata/oldp) | **MIT** | **La única plataforma de corpus legal con licencia permisiva** hallada. Django + Elasticsearch + API REST. Alternativa a CourtListener cuando el entregable es cerrado. | 158 |
| [freelawproject/courtlistener](https://github.com/freelawproject/courtlistener) | ⚠️ **AGPL-3.0** | 26.634 commits, archivo judicial EE. UU. Gran corpus, licencia de red. | 1.1k |
| [chen-friedman/awesome-legaltech](https://github.com/chen-friedman/awesome-legaltech) | CC0-1.0 | Índice **etiquetado por jurisdicción** — directamente útil para colocar hallazgos por región. | — |

**8 repos, los 8 vivos, las 8 licencias leídas del fichero.**

### Observación metodológica de este pase

Las licencias AGPL-3.0 leídas en este pase miden **35.140 B** (courtlistener), **34.519 B**
(lexnlp) y **34.523 B** (mike): el payload AGPL es prácticamente constante porque **no interpola
ningún nombre**. Las MIT, en cambio, varían (1.070–1.110 B) porque el texto MIT **contiene el
titular del copyright**. Consecuencia práctica: el tamaño del fichero sirve para detectar AGPL de
un vistazo, pero **no** para identificar MIT — hay que leer el cuerpo.

### Huecos declarados

- 🔴 **Ningún repo de infraestructura legal con origen LATAM, EMEA o APAC** apareció con tracción
  esta semana. OLDP es el único no-estadounidense relevante (datos alemanes, MIT).
- 🔴 **No existe practice management open source permisivo con procedencia clara.** Litigious es
  AGPL-3.0; LexATT y ArkCase no declaran licencia; LawLink es MIT pero con **tres copias casi
  idénticas** bajo cuentas distintas y upstream canónico sin establecer. Ver `verticals/solutions.md`.

---

## 🗄️ Histórico

### 2026-07-02 — salida de pipeline automático (sin verificar)

> Conservado tal cual por la regla append-only. ⚠️ Idéntico a `agents/trending.md` en su momento;
> licencias `?`, varios repos de 0–2 estrellas y una URL hoy muerta (marcada abajo).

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
