---
industry: legal
region: Global
updated: 2026-12-24
---

# 🏭 Verticales de partida — Legal Services

> Plataformas verticales existentes customizables con AI.
> Modelo: partir de algo funcional, añadir capa agéntica arriba.
> Última actualización: 2026-11-20
>
> **Nota histórica:** la versión de julio de este fichero contenía una única fila de relleno con
> guiones en cada celda y el texto "por completar". Una fila así se compila como entidad real.
> Si en el futuro no hay hallazgos, la tabla va **vacía con una frase explicando qué se buscó** —
> nunca con una fila de relleno.


## 🏭 Verticales del pase 50 (2026-12-24) — **plataformas reales que pueden SOSTENER el log**, y el pase en que la plataforma más estrellada del plano resulta **BUSL-1.1 y por tanto prohibida a Globant** (2.ª vez consecutiva)

La pregunta de este plano no es qué plataforma *escribe* el plazo (pase 48) ni quién lo *firma*
(pase 49), sino **cuál puede TENER los registros de modo que el `art. 26(6)` no se extinga**. Eso
recorta la lista a plataformas con **escritura única / WORM**.

| Plataforma | Repo / sitio | ★ | Licencia (BYTES) | Badge | Rama | Región | Qué aporta al plano |
| --- | --- | ---: | --- | --- | --- | --- | --- |
| 🥇🥇🥇 **VersityGW** | [`versity/versitygw`](https://github.com/versity/versitygw) | **3.268** | ✅ **Apache-2.0** (11.357 B, `c71d239df917`) | Apache-2.0 | `main` | Global | **La recomendable.** Pasarela S3 on-premise: sirve el `Object Lock` que exige `aiact-audit-log` **sin ceder la custodia a un hiperescalar**. Permisiva ⇒ Globant puede empaquetarla |
| 🥇🥇 **MinIO** | [`minio/minio`](https://github.com/minio/minio) | **61.271** | 🔶 **AGPL-3.0** (34.523 B, `0d96a4ff68ad`) | AGPL-3.0 | 🔴 `master` | Global | El almacén WORM más adoptado. ⚠️ **AGPL-3.0 castiga el empaquetado COMO SERVICIO**: sirve para el *cliente*, no para un SaaS de estudio sin liberar. `pushed_at` **2026-04-24** |
| 🥇 **Cloud Custodian** | [`cloud-custodian/cloud-custodian`](https://github.com/cloud-custodian/cloud-custodian) | **6.132** | ✅ **Apache-2.0** (11.361 B, `c6a4b96517d8`) | Apache-2.0 | `main` | Global | Motor de reglas que **comprueba y corrige** el ciclo de vida del bucket: convierte «creemos que el log está» en una política ejecutable |
| **Ceph** | [`ceph/ceph`](https://github.com/ceph/ceph) | **17.358** | 🔶 **MANIFIESTO: 29 licencias** (9.598 B, `1021e984d0c5`) | 🔴 NOASSERTION | `main` | Global | Almacenamiento distribuido con RGW S3 y bloqueo de objetos. ⚠️ **Antes de embarcarlo hay que leer el manifiesto: AGPL-3 y GPL3 están DENTRO** |
| **Archivematica** | [`artefactual/archivematica`](https://github.com/artefactual/archivematica) | 536 | 🔶 **AGPL-3.0** (34.519 B, `91b65277959e`) | AGPL-3.0 | 🔴 **`qa/1.x`** | Global | Preservación digital con paquetes de información conformes a OAIS: el lado *archivo* de la custodia |
| **Mayan EDMS** | [`mayan-edms/Mayan-EDMS`](https://github.com/mayan-edms/Mayan-EDMS) | 855 | 🔴 **PUNTERO 586 B**, suprimido | 🔴 NOASSERTION | 🔴 `master` | Global | ECM con plazos por documento (pase 48). **Espejo sin pull requests**; su badge vacío se explica por el puntero |
| ⛔ **aulite** | [`el1ght/aulite`](https://github.com/el1ght/aulite) | **242** | ⛔ **BUSL-1.1** (3.483 B, `77f3f82ba159`) | 🔴 NOASSERTION | `main` | EMEA | Proxy de cumplimiento del AI Act. **La más estrellada del plano y PROHIBIDA a Globant** |

### 🔴🔴 El contraste del pase, y es el que decide una propuesta

**Dos pases seguidos, dos planos distintos, el mismo resultado:** la pieza **más on-plane y más
estrellada** del censo resulta **no-open-source**. Pase 49: `verifywise`, *source-available*. Pase 50:
`aulite` (242 ★), **Business Source License 1.1**, y con **badge `NOASSERTION` vacío** — no se ve sin
leer los bytes.
⇒ 🥇 **`P13` ACERTADA por 7.ª industria de la flota, y la regla operativa de Globant es una sola
línea: en este mercado, la pieza que más se parece a la solución es sistemáticamente la que no se
puede embarcar. La lectura de licencia NO es higiene: es selección de arquitectura.**

### 🔴 Hueco declarado: **NINGUNA de estas plataformas sabe QUIÉN responde del log que guarda**

Todas saben **guardar**; ninguna tiene campo para el **sujeto obligado** ni para el **custodio**.
`s3 object lock compliance mode` = **3 repos** en todo GitHub (1 ★, 0 ★, 0 ★, **ninguno con fichero de
licencia**) y `high-risk ai system registry` = **0**.
⇒ **El modo `COMPLIANCE` —el único mecanismo que impide que el deber del `art. 26(6)` se extinga— no
tiene implementación abierta reutilizable. Es el hueco de producto más limpio que esta KB ha medido
en el plano del cumplimiento.**


## 🏭 Verticales del pase 49 (2026-12-24) — **plataformas reales sobre las que colgar la FIRMA del plazo**, y el pase en que la plataforma más on-plane del censo resulta **source-available y por tanto prohibida a Globant**

| Plataforma | Repo / sitio | ★ | Licencia (BYTES) | Badge | Rama | Región | Qué aporta al plano |
| --- | --- | ---: | --- | --- | --- | --- | --- |
| **Mike OS** | [`open-legal-products/mike`](https://github.com/open-legal-products/mike) | **4.650** | ✅ **MIT** (1.082 B `f938640f1f70`) | MIT | `main` | Global | 🥇 **Plataforma legal AI completa y self-host (Docker Compose) con licencia PERMISIVA. El punto de partida más fuerte del plano para un engagement** |
| **OpenContracts** | [`Open-Source-Legal/OpenContracts`](https://github.com/Open-Source-Legal/OpenContracts) | **1.589** | ✅ **MIT** (1.073 B `81f0c3a20d9e`) | MIT | `main` | North America | Backend documental: dónde vive el expediente anotado |
| **Mayan-EDMS** | [`mayan-edms/Mayan-EDMS`](https://github.com/mayan-edms/Mayan-EDMS) | **854** | 🟡 **INDETERMINADA (resguardo de 586 B)** | 🔴 `NOASSERTION` | 🔴 `master` | Global | ECM con **retención por tipo de documento** — el único sitio medido donde el plazo ya es por categoría. **Pero la licencia no se puede afirmar y así se publica** |
| **Archivematica** | [`artefactual/archivematica`](https://github.com/artefactual/archivematica) | **536** | 🔴 **AGPL-3.0** (34.519 B `91b65277959e`) | AGPL-3.0 | 🔴 `qa/1.x` | North America | Preservación con políticas de disposición. **Copyleft fuerte: revisar antes de empotrar** |
| **CourtListener** | [`freelawproject/courtlistener`](https://github.com/freelawproject/courtlistener) | **1.098** | 🔴 **AGPL-3.0** (35.140 B `8dffdd1473e6`) | 🔴 `NOASSERTION` | `main` | North America | Corpus jurisprudencial de EE. UU. **Badge vacío sobre copyleft** |
| **VerifyWise** | [`verifywise-ai/verifywise`](https://github.com/verifywise-ai/verifywise) | **386** | 🔴 **VCEL v1.2 — SOURCE-AVAILABLE** (32.854 B `5c17bd61372a`) | 🔴 `NOASSERTION` | 🔴 `develop` | EMEA (UK/CA) | 🔴🔴 **NO ADOPTABLE. Dice soportar el Reglamento de IA; su licencia exige AUTORIZACIÓN ESCRITA para todo uso por una organización, comercial incluido** |

**6 filas reales, con licencia leída en bytes. Ninguna fila de relleno.**

### 🔴🔴 El contraste del pase, y es el que decide una propuesta

🥇 **La plataforma que MEJOR dice servir al plano es la única que Globant no puede usar.**
`verifywise-ai/verifywise` se presenta como *«Complete AI governance and LLM Evals platform with
support for EU AI Act»* — exactamente el encargo— y su `LICENSE.md` reserva todo uso organizativo.
**Su badge dice `NOASSERTION`**, que un lector rápido oye como «libre».
⇒ **Regla para el estudio: en este plano, el badge vacío no es «falta un dato»; es la señal de que
hay que leer 32.854 B antes de prometer nada a un cliente.**
⇒ **Y la alternativa adoptable existe y es mejor en ★:** `open-legal-products/mike`, **MIT**,
**4.650 ★**, self-host — **12× las estrellas de VerifyWise y sin restricción de uso organizativo.**

### 🔴 Hueco declarado: NINGUNA de estas plataformas escribe QUIÉN responde del plazo

Las seis almacenan el expediente; **ninguna tiene un campo para el sujeto obligado ni para el
custodio de los logs.** Mayan es la única que escribe el *plazo* (por tipo de documento) y **no
escribe de quién es el deber.** Es el hueco que la nominación 1 del pase 50 va a medir.


## 🏭 Verticales del pase 48 (2026-12-24) — **plataformas reales donde el plazo SÍ es por componente**, y el pase en que la única pieza del plano con el campo que la norma exige resulta ser un **ECM de 2011 con el badge de licencia vacío**

| Plataforma | Repo / sitio | ★ | Licencia (BYTES) | Badge | Rama | Región | Qué aporta al plano |
| --- | --- | ---: | --- | --- | --- | --- | --- |
| **Mayan EDMS** | [`mayan-edms/Mayan-EDMS`](https://github.com/mayan-edms/Mayan-EDMS) | **854** | ⚠️ **Apache-2.0 por CLÁUSULA DE CONCESIÓN** (586 B `c9acd0d51507`) | 🔴 `NOASSERTION` | 🔴 `master` | Global | 🥇 **La única pieza abierta del censo con RETENCIÓN POR COMPONENTE: políticas ligadas al TIPO DE DOCUMENTO.** Más OCR e indexado. Es *la* candidata a sostener el expediente partido |
| **Archivematica** | [`artefactual/archivematica`](https://github.com/artefactual/archivematica) | **536** | 🔴 **AGPL-3.0** (34.519 B `91b65277959e`) | AGPL-3.0 | 🔴 **`qa/1.x`** | North America | Preservación digital con **calendarios de disposición**. 🔴 **Copyleft fuerte + rama de QA: no es un punto de partida neutro para Globant** |
| **Alfresco Community** | [hub.alfresco.com](https://hub.alfresco.com/) | — | 🟡 **mixta** (Community LGPL; el módulo *Records Management* es **addon**) | — | — | EMEA | *Records Management* con **DoD 5015.2-STD**, calendarios de disposición. ⚠️ **La página propia que lo documenta está marcada como OBSOLETA y Wikipedia lo describe como «principalmente propietario»: verificar con el proveedor antes de prometerlo a un cliente** |
| **CourtListener / RECAP** | [`freelawproject/courtlistener`](https://github.com/freelawproject/courtlistener) | **1.098** | 🔴 **AGPL-3.0** (35.140 B `8dffdd1473e6`) | 🔴 `NOASSERTION` | `main` | North America | Corpus jurisprudencial sobre el que probar el reloj documental |

### 🥇🥇🥇 El hallazgo del fichero: **`P5` acierta, y la forma en que acierta es la noticia**

Sellé que *si* el plazo por componente existía en algún sitio, estaría en **gestión documental** y no
en un esquema de IA/ML. **Acertado — y el margen es total: 1 a 0.** El campo existe en **Mayan EDMS**
(retención por tipo de documento) y en **Archivematica** (calendarios de disposición), **y en
ninguno de los ocho artefactos de esquema medidos**.

🔑 **La lectura que importa para una propuesta de Globant:** el deber del art. 18 + art. 5(1)(e) RGPD
es **una obligación de GESTIÓN DOCUMENTAL disfrazada de obligación de IA**. El tooling de IA
(CycloneDX, SPDX, Croissant, los generadores de AI-BOM) **inventaría** el sistema; **el reloj hay que
ponerlo en la capa documental de debajo, que lleva veinte años resolviéndolo y que nadie en este
plano está mirando.**

### 🔴 El hueco, dicho explícitamente

**No hay ninguna plataforma vertical LEGAL** —ni *practice management*, ni *matter management*, ni
e-discovery abierto— **que implemente el expediente partido del art. 18**. Lo que hay son ECM
genéricos. ⇒ **El hueco vertical del plano no es de funcionalidad: es de DOMINIO. Nadie ha llevado el
calendario de retención del archivero al expediente de conformidad de IA.** Esa es la receta `P202`.

### ⚠️ Y la advertencia de licencia que decide una propuesta

De las cuatro plataformas, **dos son AGPL-3.0** (Archivematica, CourtListener) y **una es de
licencia mixta con el módulo clave como addon** (Alfresco). **La única permisiva es Mayan EDMS, y su
badge dice `NOASSERTION`.** ⇒ **Un lector rápido del badge descartaría la única plataforma
adoptable del plano.** Hay que leer los 586 B.


## 🏭 Verticales del pase 47 (2026-12-23) — **plataformas reales sobre las que colgar el reloj del deber**, y el pase en que la web se equivocó de licencia **EN LA DIRECCIÓN CONTRARIA** a la del pase 46

**Qué se buscó y con qué canal:** sonda web `open source platform legal ERP CRM MIT Apache` (la del
encargo), sondas de GitHub `#479`-`#481` (`records retention` 850, `data retention gdpr` 78,
`ediscovery preservation` 3) y **verificación por bytes de las seis plataformas candidatas** sobre
`/HEAD/`, con la **ruta enumerada** antes de pedirla. **Ninguna fila de relleno:** donde la licencia
no se pudo establecer, **se dice y se dice cómo se comprobó**.

🥇🥇 **EL HALLAZGO DEL FICHERO, Y REFUTA UNA REGLA QUE ESTA KB ACABABA DE ESCRIBIR.** El pase 46
concluyó que «la web se equivoca de licencia **y SIEMPRE hacia lo permisivo**». Este pase mide el
**primer contraejemplo**: la web atribuye **AGPL-3.0** a `open-legal-products/mike` y **los bytes
dicen MIT** (1.081 B, `33a814a11aa1`) — error **hacia lo RESTRICTIVO**, con **4.645 ★** de por medio.
⇒ 📌 **`leg-3047-R3`: la regla correcta no es «la web exagera el copyleft» ni «la web exagera lo
permisivo», es «LA WEB NO SABE». No hay dirección que explotar; hay que leer los bytes siempre.**
⚠️ **Y la parte de la regla vieja que SÍ se reprodujo:** la misma búsqueda volvió a dar **Dolibarr
como Apache-2.0** y **Huly como Apache-2.0** cuando el pase 46 midió **GPL-3.0** y **EPL-2.0**.
**Dos pases seguidos, las mismas dos plataformas, el mismo error.**

| Plataforma | Repo | ★ | Licencia **por BYTES** | Rama | ¿Construible por Globant? | Capa de extinción que cuelga encima |
| --- | --- | --- | --- | --- | --- | --- |
| **Mike OS** | [`open-legal-products/mike`](https://github.com/open-legal-products/mike) | **4.645** | ✅ **MIT** (1.081 B) | ✅ `main` | ✅ **sí** | 🥇 La plataforma de IA jurídica **más estrellada y permisiva** del plano. Encima va el **calendario de retención por expediente** |
| **Mayan EDMS** | [`mayan-edms/mayan-edms`](https://github.com/mayan-edms/mayan-edms) | **854** | ✅ **Apache-2.0** (585 B, aviso de aplicación; **badge `NOASSERTION`**) | ⚠️ **`master`** | ✅ **sí** | Gestión documental con flujos de retención: el sitio natural del **art. 18 (10 años)** y del **art. 16 LGPD (eliminar)** conviviendo |
| **docassemble** | [`jhpyle/docassemble`](https://github.com/jhpyle/docassemble) | **1.027** | ✅ **MIT** (1.084 B, `LICENSE.txt`) | ⚠️ **`master`** | ✅ **sí** | Genera el documento **y declara su caducidad en el mismo acto** |
| **Archivematica** | [`artefactual/archivematica`](https://github.com/artefactual/archivematica) | **536** | 🔶 **AGPL-3.0** (34.519 B) | 🔴 **`qa/1.x`** | 🔶 **sólo con copyleft asumido** | La única con **preservación y calendario de retención de grado archivístico**. Copyleft fuerte: decidir en la PROPUESTA, no en la integración |
| **Krayin CRM** | [`krayin/laravel-crm`](https://github.com/krayin/laravel-crm) | **24.404** | ✅ **MIT** (1.078 B, medido en el pase 46) | ⚠️ **`2.2`** | ✅ **sí** | Expediente de cliente; aquí cuelga el **registro POR DECISIÓN de 3 años** que exige Colorado SB 26-189 |
| **Atomic CRM** | [`marmelab/atomic-crm`](https://github.com/marmelab/atomic-crm) | **1.522** | ✅ **MIT** (1.105 B, `LICENSE.md`, medido en el pase 46) | ✅ `main` | ✅ **sí** | La **única en `main`** de la tabla; base mínima para un piloto de retención |

🔴 **El hueco de este fichero, y es el mismo que el del pase 46 con otro nombre: NO EXISTE una
plataforma vertical JURÍDICA con gestión de retención integrada y licencia permisiva.** Lo que hay se
reparte en dos montones incompatibles: **lo permisivo y genérico** (Mayan, docassemble, los dos CRM) y
**lo específico pero copyleft fuerte** (Archivematica). **La integración es el trabajo, y es
facturable: lo que falta no es un repo, es el PEGAMENTO entre un gestor documental permisivo y un
calendario de retención por jurisdicción.**

⚠️ **Lo que NO se encontró, declarado en vez de rellenado:** ninguna plataforma de *practice
management* publica un **calendario de retención por jurisdicción** como dato configurable; la sonda
`records retention` (**850 repos**) devolvió **0 de 5** on-plane y la sonda `legal hold` (**273**)
**0 de 5**. **Se buscó y no está.**


## 🏭 Verticales del pase 46 (2026-12-23) — **plataformas reales sobre las que colgar la capa de «quién ES el obligado»**, y el pase en que la web se equivocó de licencia en 2 de 3 y SIEMPRE hacia lo permisivo

**Qué se buscó y con qué canal:** sonda `legal practice management` (**276 repos**), sonda
`open source platform legal ERP CRM MIT Apache` por web, y **verificación por bytes de las seis
plataformas candidatas** sobre `/HEAD/`. **Ninguna fila de relleno:** donde la licencia no se pudo
establecer, se dice.

| Plataforma | Repo | ★ | Licencia **por BYTES** | Rama | ¿Construible por Globant? | Capa agéntica que cuelga encima |
| --- | --- | --- | --- | --- | --- | --- |
| **Krayin CRM** | [`krayin/laravel-crm`](https://github.com/krayin/laravel-crm) | **24.404** | ✅ **MIT** (1.078 B) | ⚠️ **`2.2`** | ✅ **sí** | Expediente de cliente + **bitácora de cambio de finalidad** del art. 25(1): quién rebautizó qué y cuándo |
| **Atomic CRM** | [`marmelab/atomic-crm`](https://github.com/marmelab/atomic-crm) | **1.522** | ✅ **MIT** (1.105 B, `LICENSE.md`) | ✅ `main` | ✅ **sí** | La **única** de la tabla en `main`; base mínima para un piloto de triaje |
| **CaseCentral** | [`4csolutions/casecentral`](https://github.com/4csolutions/casecentral) | **25** | 🔶 **GPL-3.0** (`license.txt`, 35.148 B) | ⚠️ **`master`** | 🔶 **sólo con copyleft asumido** | Gestión de expediente jurídico **viva** (push 2026-12-22) |
| **Dolibarr** | [`Dolibarr/dolibarr`](https://github.com/Dolibarr/dolibarr) | **7.999** | 🔴 **GPL-3.0** (`COPYING`, 35.151 B) — **la web decía «Apache 2.0»** | ⚠️ **`develop`** | 🔴 **no, sin asumir copyleft** | ERP/CRM general |
| **Huly Platform** | [`hcengineering/platform`](https://github.com/hcengineering/platform) | **28.374** | 🔴 **EPL-2.0** (14.197 B) — **la web decía «Apache 2.0»** | ⚠️ **`develop`** | 🔶 **copyleft débil de fichero** | Suite de gestión |
| **EspoCRM** | [`espocrm/espocrm`](https://github.com/espocrm/espocrm) | **3.747** | 🔶 **AGPL-3.0** (`LICENSE.txt`, 34.522 B) | ⚠️ **`master`** | 🔴 **no para SaaS** | CRM general |

**6 plataformas reales, 6 licencias leídas en bytes, 6 URLs vivas.**

### 🥇🥇🥇 El hallazgo del fichero: **la fuente humana yerra EN LA DIRECCIÓN QUE HACE DAÑO**

De las tres licencias que la web afirmó y los bytes comprobaron, **dos estaban mal y las dos erraban
hacia «más permisivo de lo que es»**: Dolibarr vendido como Apache cuando es **GPL-3.0**, y Huly
vendido como Apache cuando es **EPL-2.0**. La tercera (`mike`, anunciado como AGPL-3.0 y **MIT** por
bytes) erraba en el sentido conservador. ⇒ **Para una KB cuyo propósito es decir sobre qué puede
construir Globant, el error del canal humano no es simétrico: 2 de 3 veces te invita a construir
sobre copyleft creyendo que es permisivo.** **Por eso este fichero no acepta una licencia sin
bytes.**

### 🔴 El hueco, dicho explícitamente

**No existe en el tier abierto una plataforma de gestión de despacho con triaje del art. 25
incorporado.** Lo que hay se parte en dos mitades que **hay que unir a mano**: la gestión
(`Krayin`, `Atomic CRM`, `CaseCentral`) y el triaje de régimen (`decaid-studio/lawful-good`, MIT,
**8 ★**). **La unión es trabajo de Globant, no producto de nadie** — y es exactamente el contenido de
la receta `P190`.

### ⚠️ Y la trampa de la rama, medida

**Sólo 1 de las 6 plataformas está en `main`.** `Krayin` publica en **`2.2`**, `Dolibarr` y `Huly` en
**`develop`**, `EspoCRM` y `CaseCentral` en **`master`**, y `odoo/odoo` —medido pero no recomendado,
badge `NOASSERTION`— en **`20.0`**. Un `git submodule add` sin `-b` apunta a `HEAD` y acierta; **un
pin escrito a mano a `main` falla en 5 de 6.**

## 🏭 Verticales del pase 45 (2026-12-22) — **plataformas reales sobre las que colgar la capa de «quién ejecuta»**, y por primera vez la plataforma de cabecera es MIT, está viva y es MANEJABLE POR UN AGENTE

**Novena vez que esta página mira «plataforma que se aloja y se personaliza».** Los pases 41-43
cerraron con «lo permisivo es juguete» o «lo maduro es copyleft»; el 44 encontró lo permisivo con
176 ★. **Aquí lo permisivo tiene 1.608 ★, un push de hoy y 270+ herramientas MCP: por primera vez en
nueve pases la plataforma más madura del plano es también la más permisiva Y la más agéntica.**

| Plataforma | Alojable | Licencia (byte-leída) | ★ | Push | Veredicto de integración |
| --- | --- | --- | --- | --- | --- |
| [**Probo**](https://github.com/getprobo/probo) | ✅ Docker | ✅ **MIT** (1.084 B, `sha256₁₂ f823e49e5f2f`) | **1.608** | activo | 🥇🥇🥇 **La zona de aterrizaje del plano.** GRC completo —riesgo, controles, **riesgo de proveedor**, privacidad (DPIA/TIA), revisiones de acceso, programas de auditoría, firma de documentos— con **consola web, CLI `prb`, GraphQL y API MCP de 270+ herramientas**, RBAC por política, **registros de auditoría inmutables** y cadenas de evidencia. **Vendorizable sin condiciones.** 📌 **Es la única plataforma del censo que un agente LLM puede OPERAR, no sólo leer** |
| [**Openlane**](https://github.com/theopenlane/core) | ✅ | ✅ **Apache-2.0** (11.346 B, `sha256₁₂ 2110bdb08b92`) | 363 | **2026-12-22** | 🥇🥇 Sigue **personas, sistemas y proveedores en alcance** con **cuestionarios y evaluaciones de proveedor**. Es la pieza de «pregunte al encargado y conserve la respuesta como evidencia». Complementa a Probo más que competir con ella |
| [**Mike OS**](https://github.com/open-legal-products/mike) | ✅ autoalojable | ✅ **MIT** (1.081 B, `sha256₁₂ 33a814a11aa1`) | **4.643** | **2026-12-22** | 🥇🥇 **La plataforma legal vertical.** Estilo Harvey, con build autoalojado y app alojada. 🔴 **El comentario secundario la da por AGPL-3.0 y es MIT por los dos canales.** Es el *front* del despacho; Probo es su trastienda de cumplimiento |
| [**compliance-trestle**](https://github.com/oscal-compass/compliance-trestle) | ✅ librería/CLI | ✅ **Apache-2.0** (11.357 B, `sha256₁₂ 89c7f0b9295d`) | 300 | **2026-12-22** | 🥇 No es plataforma de usuario: es la **imprenta del artefacto**. Convierte el expediente en **OSCAL** válido, que es el único formato del plano que una máquina de la otra parte puede leer |
| [**CourtListener**](https://github.com/freelawproject/courtlistener) | ✅ | ⚠️ **AGPL-3.0** (35.139 B) | 1.047 | activo | Se mantiene por continuidad. **Copyleft fuerte: queda fuera de cualquier producto cerrado** |
| [**openCompliance**](https://github.com/1lker/openCompliance) | ✅ | ✅ **Apache-2.0** (11.357 B) | 7 | **2026-12-22** | ⚠️ **7 ★.** Permisivo y empujado hoy, pero sin comunidad: **candidato a *fork*, no a dependencia** |

### 🧩 El hueco de plataforma, dicho entero

**Ninguna de estas plataformas modela la CADENA.** Las seis gestionan la relación con **el proveedor
directo**: cuestionario, control, evidencia, firma. **El proveedor del proveedor —que es donde vive
el modelo de IA que el despacho nunca contrató— no tiene representación en ninguna de las seis.**
Lo único que lo recorre es un **CLI de 5 ★ que lo deduce raspando páginas web**
([`nthpartyfinder`](https://github.com/grcengineering/nthpartyfinder)).
⇒ **Quien necesite el mapa de la enésima parte lo construye; lo que el open source le da es el
EXPEDIENTE del primer salto y el RASPADOR para adivinar el resto.**

🔵 **Nota de encaje que sí es nueva:** Probo expone **MCP**. Eso significa que la capa agéntica de
Globant **no tiene que reimplementar el modelo de datos del cumplimiento**: se conecta. Es la
primera vez en nueve pases que esta página puede decir «la capa agéntica se ENCHUFA» en vez de «la
capa agéntica se construye encima».

## 🏭 Verticales del pase 44 (2026-12-22) — **plataformas reales sobre las que colgar la capa de «quién paga»**, y por primera vez en cuatro pases lo permisivo es además lo MÁS VIVO

**Octava vez que esta página mira «plataforma que se aloja y se personaliza».** Los pases 41-43
cerraron con «lo permisivo es juguete» o «lo maduro es copyleft». **Aquí lo permisivo tiene 176 ★ y
un push de ayer, y lo copyleft tiene 214 ★ y un push de hoy: la frontera ya no separa maduro de
juguete, separa QUÉ CAPA.**

| Plataforma | Alojable | Licencia (byte-leída) | ★ | Push | Veredicto de integración |
| --- | --- | --- | --- | --- | --- |
| [OasisLMF/OasisPlatform](https://github.com/OasisLMF/OasisPlatform) | ✅ | ✅ **BSD-3-Clause** (1.534 B) | 47 | 2026-12-14 | 🥇 **Plataforma completa de modelado de pérdida**, con API y despliegue en Kubernetes. **Vendorizable sin condiciones.** Es la zona de aterrizaje del plano |
| [OasisLMF/OasisUI](https://github.com/OasisLMF/OasisUI) | ✅ | ✅ **BSD-3-Clause** (1.530 B) | 18 | 2026-12-14 | 🥇 **El front-end que la acompaña.** Se re-marca y se acopla a la de arriba |
| [openl-tablets/openl-tablets](https://github.com/openl-tablets/openl-tablets) | ✅ | ⚠️ **LGPL-3.0** (7.626 B) | **214** | **2026-12-22** | 🥇 **Motor de reglas de negocio en TABLAS DE DECISIÓN de Excel**, el estándar de facto para tarificación y elegibilidad de seguros. **LGPL: enlazable sin contaminar si NO se modifica.** La pieza que un actuario edita sin programar |
| [openimis/openimis-be_py](https://github.com/openimis/openimis-be_py) | ✅ | 🔴 **AGPL v3** (1.852 B, la API decía `NOASSERTION`) | 13 | 2026-12-18 | ⚠️ **Gestión completa de pólizas, afiliados y siniestros** (seguro de salud, desplegado en varios países). **AGPL alcanza el uso en red: se estudia el MODELO DE DATOS, no se vendoriza** |
| [freelawproject/courtlistener](https://github.com/freelawproject/courtlistener) | ✅ | 🔴 **AGPL** (35.140 B, la API decía `NOASSERTION`) | **1.097** | **2026-12-22** | ⚠️ **La fuente del SINIESTRO jurídico**: resoluciones y expedientes de EE. UU. **Se consume por API, no se embarca** |
| [OasisLMF/ODS_OpenExposureData](https://github.com/OasisLMF/ODS_OpenExposureData) | n/a | 🥇 **CC0-1.0** (esquema) **+ BSD-3** (código) — **declarado sólo en el README** | 86 | 2026-12-10 | 🥇 **El ESQUEMA, y es el activo más reutilizable del plano**: CC0 significa **sin condición alguna**. Es el vocabulario común que el tier del abogado no tiene |

### 🔴 Lo que NO existe en este tier, dicho como hueco y no como silencio

1. **Plataforma de gestión de la póliza del DESPACHO.** Cero. Lo que hay gestiona la póliza **del
   asegurador**, no la del asegurado. **Quien deba acreditar £2 M ante la SRA o US$300 K ante el
   PLF de Oregón lo hace en hoja de cálculo.**
2. **Esquema ACORD abierto.** El estándar de datos del seguro lo publica un **privado** y **no hay
   ni un repo permisivo que lo implemente** — las 2.541 coincidencias de `ACORD` son `acordeón`.
   🔧 **Y eso resuelve la prueba sellada de `3043-R2`** (⬇️ abajo).
3. **Nada en LATAM.** Cuatro sondas en español y portugués, **0 de 5 en plano** en las cuatro.
4. **Nada que cruce el *run-off*.** Los **6 años** de cobertura posterior al cierre que exige la SRA
   no los modela ninguna pieza: es el único plazo del plano que sobrevive al propio obligado.

### 🔧 LA PRUEBA DE `3043-R2`, Y LA LEY SOBREVIVE EN SU FORMA FUERTE

`3043-R2` (pase 43) decía: **el discriminador del tier no es de quién es el esquema, sino si el
obligante publica un SERVICIO o sólo un TEXTO.** Este plano era su prueba natural, porque aquí el
obligante **no publica ninguno de los dos**: el esquema lo pone un privado (ACORD) y el regulador
sólo publica condiciones mínimas en PDF.

**Resultado: el tier del obligado está VACÍO (2 repos, 0 ★, 0 licencias) ⇒ `3043-R2` CONFIRMADA en
su forma fuerte.** 🥇 **Y gana un tercer valor que el pase 43 no podía ver:** cuando el obligante no
publica nada, **el tier no queda vacío del todo — se llena desde el OTRO LADO del contrato.** Los
19 repos permisivos de este plano los publica **el asegurador**, que no es el obligante ni el
obligado, sino **el tercero que cobra por absorber la consecuencia.** ⇒ **El eje `SERVICIO | TEXTO`
necesita una tercera posición: `LO PUBLICA EL CONTRAPARTE`.**

### 🟡 El mercado propietario a desplazar

En gestión de riesgo y póliza: **Verisk**, **Guidewire**, **Duck Creek** y **Sapiens** ocupan el
núcleo asegurador; **ACORD** ocupa el estándar. En el lado del despacho, el seguro se compra a
corredores (**Aon**, **Marsh**, **Lockton**) y se acredita **en papel**. 📌 **La frontera comercial
vuelve a coincidir con la frontera del tier abierto medida en `repos/foundations.md`: donde el
asegurador compite, hay BSD-3 y MIT; donde el despacho acredita, no hay NADA — y por eso el
corredor cobra la acreditación.**

## 🏭 Verticales del pase 43 (2026-12-19) — **plataformas reales sobre las que colgar la capa de clasificación**, y la primera región cuyo ESTADO publica la plataforma

> **Modelo de esta página, sin cambios:** partir de algo que ya funciona y añadir la capa agéntica
> arriba. **Lo nuevo de este pase:** la pieza que hay que añadir no es recuperación de texto ni criba
> de personas —eso ya existe y pesa 1.638 ★—, es **la ASIGNACIÓN de una partida a una mercancía**, que
> es el acto regulado y el que no tiene tier (43 ★).

### 🧱 Plataformas verticales del plano — seis filas, todas desplegables

| Plataforma | ★ | Licencia (leída) | Región | Qué es, y dónde encaja la capa de clasificación |
|---|---:|---|---|---|
| [`moov-io/watchman`](https://github.com/moov-io/watchman) | 539 | **Apache-2.0** · 11.357 B / `c71d239df917` | Global | **La plataforma desplegable del plano.** Descarga OFAC / UE / Reino Unido / ONU y sirve criba con puntuación 0-1. 🔴 En **`master`**. **Capa a añadir: nada en la mitad persona — ya está resuelta. Es la base contra la que medir lo que falta.** |
| [`opensanctions/yente`](https://github.com/opensanctions/yente) | 195 | **MIT** · `corte 1022 B` | Global | API de entidades + emparejamiento en bloque sobre el corpus de OpenSanctions. **Capa a añadir: el puente mercancía↔parte**, que hoy no existe en ninguna de las dos. 🔴 **Dato en bloque bajo licencia comercial.** |
| [`samuelfac/portalunico.siscomex.gov.br`](https://github.com/samuelfac/portalunico.siscomex.gov.br) | 14 | **MIT** · `corte 1022 B` | **LATAM** | 🥇 **La única vertical del plano cuyo esquema lo publica el propio ESTADO como servicio consultable** (Portal Único de Comercio Exterior, Brasil). **Vivo** (2026-12-10), en **`master`**. **Capa a añadir: el clasificador asistido que propone la NCM y deja la decisión firmada por un humano.** |
| [`leogregianin/siscomex-ncm`](https://github.com/leogregianin/siscomex-ncm) | 26 | **MIT** · `corte 1022 B` | **LATAM** | Acceso por API a la **NCM**. 🔴 **Dormante desde 2025-06-07** ⇒ **es la pieza que Globant tendría que adoptar o re-publicar, no sólo consumir.** |
| [`hscode-info/hscode`](https://github.com/hscode-info/hscode) | 0 | **MIT** · `corte 1022 B` | EMEA | SDK + CLI + **servidor MCP** sobre **TARIC**: clasifica en SA/NC/TARIC y devuelve derechos. **Es la única pieza del censo que ya habla el protocolo de los agentes.** 🔴 **Límite: depende de su propia API alojada.** |
| [`fossology/fossology`](https://github.com/fossology/fossology) | 1.068 | 🔴 **GPL-2.0** | Global | ⚠️ **Se incluye para DESACONSEJARLA en este plano.** Su «export control scanner» **busca expresiones en ficheros**, no determina un ECCN, y su propio wiki advierte de falsos positivos. 🔴 **GPL-2.0 ⇒ fuera del perímetro permisivo.** Sirve para inventario de procedencia, no para cumplimiento. |

### 🔴 El hueco vertical de este plano, declarado y no rellenado

**No existe plataforma vertical abierta de *global trade management*.** Lo más cercano son **dos listas
curadas** —[`ishandutta2007/Awesome-Global-Trade-Management`](https://github.com/ishandutta2007/Awesome-Global-Trade-Management)
y [`Awesome-Customs-Compliance-Platform`](https://github.com/ishandutta2007/Awesome-Customs-Compliance-Platform),
ambas **MIT, ambas 0 ★**— que catalogan sobre todo producto **propietario** (Descartes, SAP GTS,
ONESOURCE). 📌 **La vía «Odoo» de esta página NO tiene equivalente aquí: no hay un sistema funcional
que customizar. Se declara el hueco en vez de inventar una fila.**

## 🏭 Verticales del pase 36 (2026-12-11) — **plataformas reales sobre las que colgar la capa de vigencia**, y por primera vez el sustrato trae el reloj puesto

> **Modelo de esta página, sin cambios:** partir de algo que ya funciona y añadir la capa agéntica
> arriba. **Lo nuevo de este pase:** la pieza que hay que añadir no es recuperación de texto —eso ya
> lo hacen—, es **mantenimiento de la vigencia de lo ya entregado**.

### 🧱 Plataformas verticales del plano — seis filas, todas desplegables

| Plataforma | ★ | Licencia (leída) | Región | Qué es, y dónde encaja la capa de vigencia |
|---|---:|---|---|---|
| [`open-legal-products/mike`](https://github.com/open-legal-products/mike) | 4.601 | **MIT** · 1.082 B / `f938640f1f70` | Global | **La plataforma legal AI open source más grande que existe**, autoalojable. MIT = se puede cerrar el fork de cliente. **Es el anfitrión natural del registro de dictámenes y de su fecha de caducidad** |
| [`stella/stella`](https://github.com/stella/stella) | 298 | **Apache-2.0** · invariante OK | Global | *Workspace* jurídico abierto, 692 MB, push de hoy. **PR #2261 añade «leer un estatuto en una fecha»**: el único vertical que ya está construyendo la primitiva del plano |
| [`laws-africa/peachjam`](https://github.com/laws-africa/peachjam) | 9 | GPL-3.0 | EMEA | Plataforma de información jurídica pública **en producción en varios Estados africanos**. ⚠️ Copyleft fuerte: sirve para desplegar y contribuir, **no para un fork propietario de cliente** |
| [`laws-africa/indigo`](https://github.com/laws-africa/indigo) | 78 | 🔧 **LGPL-3.0** | EMEA | Consolidación y publicación de legislación. 🟢 **Y la corrección importa aquí más que en ningún sitio: LGPL permite enlazar desde código propietario**, así que `indigo` SÍ es base de un producto cerrado, al contrario de lo que esta KB publicó ayer |
| [`thomasunise/casecite`](https://github.com/thomasunise/casecite) | 355 | **Apache-2.0** · invariante OK | North America | RAG jurídico autoalojado con *citation check* por tratamiento negativo. **Ya tiene el gancho donde cuelga la vigilancia de precedente** |
| [`freelawproject/courtlistener`](https://github.com/freelawproject/courtlistener) | 1.087 | familia GNU | North America | Archivo de datos judiciales. El surtidor de la señal de *negative treatment* en EE.UU. |

**Seis filas, seis sistemas reales.** El criterio de la columna de licencia es el del negocio:
**MIT/Apache/LGPL = fork de cliente viable; GPL-3.0 = despliegue y contribución, no producto cerrado.**

### 🥇🥇 El vertical que falta, y está medido: **nadie vende el reloj**

Las seis plataformas de arriba **recuperan y analizan**. Ninguna **mantiene**. Y el sustrato ya trae
la señal: `lexifina/global-law` publica por corpus `status`, `last_verified`, `method` y `check_due`,
y su MCP ya devuelve la advertencia de caducidad dentro de `read_law`.

⇒ **El hueco de vertical del pase 36, dicho como producto:** un **registro de entregables con su
fecha de caducidad** —qué dictamen, qué contrato y qué cláusula citan qué norma, de qué corpus, leída
qué día— que se vuelve a consultar cuando el corpus cambia de `current` a `pending-change`.
🔴 **Y el número que lo vende: hoy, con los umbrales del propio publicador, `0 de 405` corpus de
derecho nacional están `current` y en plazo, y `281 de 503` marcados `current` hace siete días ya
habían caducado.** La recetas están en `compose/patterns.md` `P127`–`P133`.

### 🔴 La licencia sigue siendo el precio de entrada, y en este plano hay DOS trampas nuevas

1. **Insignia correcta, texto falso:** `ThomasMoreAI/legal-skills-open` (158 ★, 39 jurisdicciones de
   *skills* jurídicas) lleva insignia `Apache-2.0` sobre un **texto de Apache modificado** en §4(d) y
   §9 (`3036-R6`). **Técnicamente integrable; no se le puede aplicar el razonamiento de cumplimiento
   de Apache.** Si entra en una propuesta, entra con su diferencia escrita.
2. **La pieza más on-plane de North America no tiene licencia:** `skirby359/wa-cite-check` marca
   autoridad derogada o revocada —el modo de fallo que está produciendo sanciones judiciales— y
   **no trae ningún fichero de licencia**. **Precedente de diseño, no dependencia.**

### 🟢 Lo que sí es permisivo y sirve de verdad en esta vertical

`mike` (MIT, 4.601 ★) y `stella` (Apache-2.0, 298 ★) como anfitriones; `indigo` (**LGPL**) como motor
de consolidación enlazable; `casecite` (Apache-2.0) como capa de precedente; y para la capa de
vigencia, `eliask/lawvm` (**MIT**) y `Angelthebestone/Normativa-colombiana-MCP` (**Apache-2.0**).
**Seis piezas, todas con la licencia verificada en el cuerpo, y por primera vez en este plano el tier
permisivo cierra el hueco de punta a punta** — lo que refuta mi predicción sellada `36-P7`.

## 🏭 Pase 35 (2026-12-11) — **dos correcciones a las filas de arriba y una plataforma nueva de 17k★**

### 🔧 Corrección 1 — **`mike` NO es AGPL-3.0: es MIT, y eso cambia qué se puede hacer con él**

La fila de `mike` y el aviso AGPL de más abajo decían **AGPL-3.0**. **Es `MIT`**: 1.082 B `f938640f1f70`,
SPDX de la API = `MIT`, y la sección *License* del README = *«Mike is available under the MIT License»*
(tres canales, 2026-12-11). 🔵 **Un pase anterior ya lo había verificado** — está en la L1166 de este mismo
fichero con el mismo hash. 🔴 **El defecto: la fila de arriba y el aviso AGPL seguían diciendo lo contrario**,
y lo mismo pasaba en otros cinco ficheros. **Corregido en los seis.** **Consecuencia:** la plataforma legal
AI open source más grande que existe (**4.598★**, push **2026-12-10**) **deja de ser sólo benchmark
arquitectónico y pasa a ser base de código viable para producto cerrado.** ⚠️ Los *publishers* de contenido
que integra conservan sus propias licencias y avisos: eso sí hay que respetarlo.

### 🔧 Corrección 2 — **el aviso AGPL afecta a DOS, no a tres**

`OpenSign` (35.051 B) y `CourtListener` siguen siendo AGPL-3.0. `mike` sale de esa lista. **Entran dos
nuevas verificadas hoy, para que la lista siga siendo útil:** `AI-WorkDeck/aiworkdeck` (AGPL-3.0, 200★,
push 2026-12-11 — workspace AI para trabajo legal con **tracked changes nativos de Word**, fuentes enlazadas
e historial git) y `MiaoQichuan/new-litigation-visualization` (AGPL-3.0, 34.523 B `8486a10c4393`, 189★ —
ocho módulos de **visualización procesal**: timeline, grafo de relaciones, cronología, tablero de caso;
*«照录原文、每项可追溯»*, cita literal y trazable, sin red). **Ambas: excelentes de referencia, bloqueantes
para SaaS cerrado.**

### 🆕 Plataforma nueva — y es la más grande que entra en esta KB desde `mike`

| Plataforma | Licencia (leída) | URL | Stack | Caso de uso | Stars |
|------------|------------------|-----|-------|-------------|-------|
| **SurfSense** | Apache-2.0 (11.382 B `2908752422aa`) | [MODSetter/SurfSense](https://github.com/MODSetter/SurfSense) | Self-hosted, **air-gapped** | 🥇 **El default para el engagement en que el cliente prohíbe egreso de documento, y en legal eso es media cartera.** «Air-gapped, private AI for confidential documents»: alternativa open source a NotebookLM que corre **en la máquina del cliente**. **17.468★ y commit de hoy**, y esta KB no lo tenía en 34 pases. No es vertical legal —no sabe de cláusulas ni de citas— y por eso **compone** con `contextgem` y `casecite` en vez de competir | **17.468** |
| **Stella** | Apache-2.0 (11.358 B `cfc7749b96f6`) | [stella/stella](https://github.com/stella/stella) | TypeScript, self-hostable | *«Open-source legal workspace»*: expedientes, gestión documental, redacción asistida y editor DOCX. **297★, push 2026-12-11.** 🔄 **Re-verificada hoy** porque es la permisiva mejor situada frente a `mike`: Apache-2.0 contra MIT, ambas usables, y Stella es *workspace* donde `mike` es *plataforma AI* | 297 |

### ⚖️ Y la advertencia que hay que hacerle a cualquier cliente que quiera «el corpus legal dentro»

Las plataformas de esta página son **código**. El derecho que meten dentro **no se licencia con ellas**, y
las licencias no coinciden:

- **`Vaquill-AI/open-us-law`** — repo `Apache-2.0`, **datos NO COMERCIALES** («*Commercial products or
  services → Email us for a license*»). 🟢 Matiz que sí sirve: **el texto de la ley es dominio público**; lo
  restringido es la **compilación** de Vaquill. Se puede usar la ley; no se puede enviar su parquet en un
  entregable comercial sin licencia.
- **`lexifina/global-law`** — índice `CC0`, **1.117 corpus cada uno con sus propios términos** (el de
  jurisprudencia de Japón, en el propio manifest: *«for free, non-commercial public access»*).
- **`lexifina/south-africa-law`** — **dominio público** por *Copyright Act 98 of 1978, s. 12(8)(a)*,
  **más `CC BY-NC 4.0`** donde rellena huecos con LawLibrary/Laws.Africa. Las partes NC están
  **enumeradas en `REPRODUCE.md`**, así que un entregable comercial puede excluirlas — pero tiene que hacerlo.
- **`ZongziForu/cn-law-hub`** — `Apache-2.0` en `HEAD` y **licencia de concurso en la etiqueta `v2.0.2`**.
  **Verifica en el ref que vas a fijar.**

📌 **Regla para la propuesta: la licencia de la plataforma y la licencia del corpus son dos cláusulas
distintas del contrato, y la segunda es la que se incumple sin darse cuenta.**

## Plataformas recomendadas

| Plataforma | Licencia (leída) | URL | Stack | Caso de uso | Stars |
|------------|------------------|-----|-------|-------------|-------|
| **CaseCite** | Apache-2.0 (11.358 B) | [thomasunise/casecite](https://github.com/thomasunise/casecite) | Self-hosted, BYOK | **Nuevo y la plataforma más completa del pase.** Legal RAG privado: nueve herramientas tras un login sobre el mismo corpus — research con citas verificadas contra el pasaje, deep research con plan editable, revisión de contratos con export de redline, **revisión tabular de cientos de contratos** con cada valor atado a su pasaje, export a Excel/CSV/JSON. Sin telemetría; las claves de modelo son del cliente. Conectores Drive/OneDrive/Box/Dropbox/Filevine/Clio (iManage y NetDocuments experimentales). | 286 |
| **OpenSign** | **AGPL-3.0** ⚠️ (35.051 B) | [OpenSignLabs/OpenSign](https://github.com/OpenSignLabs/OpenSign) | Node + MongoDB (rama **`staging`**) | **Nuevo, y cubre un hueco que esta KB nunca tuvo: la firma electrónica.** Alternativa open source a DocuSign — plantillas, orden de firmantes, pista de auditoría. Ningún flujo legal termina sin firma, y hasta hoy la KB no tenía nada en esa capa. ⚠️ AGPL-3.0: ver aviso. | **7.315** |
| OpenContracts | MIT (1.073 B) | [Open-Source-Legal/OpenContracts](https://github.com/Open-Source-Legal/OpenContracts) | Django + frontend JS | **DMS de contratos + analítica de cláusulas.** El punto de partida cuando el cliente necesita un repositorio contractual con anotación y extracción, no sólo un revisor. ⚠️ **Renombrado** desde `JSv4/OpenContracts`. | 1.550 |
| docassemble | MIT | [jhpyle/docassemble](https://github.com/jhpyle/docassemble) | Python + YAML + Markdown (rama **`master`**) | **Entrevistas guiadas y document assembly.** Intake de cliente, cuestionarios condicionales, generación de documentos desde plantilla determinista. Estándar de facto en access-to-justice. | 1.015 |
| docassemble-AssemblyLine | MIT | [SuffolkLITLab/docassemble-AssemblyLine](https://github.com/SuffolkLITLab/docassemble-AssemblyLine) | Python sobre docassemble | **Formulario judicial en papel → web app guiada paso a paso.** Capa de producción sobre docassemble; proyecto insignia CourtFormsOnline.org. | 75 |
| OLDP (Open Legal Data Platform) | MIT | [openlegaldata/oldp](https://github.com/openlegaldata/oldp) | Django + Elasticsearch, Python 3.12 | **Portal de jurisprudencia y legislación** con API REST y búsqueda. La opción permisiva para montar un corpus nacional consultable. | 164 |
| CourtListener | **AGPL-3.0** ⚠️ | [freelawproject/courtlistener](https://github.com/freelawproject/courtlistener) | Django | **Archivo de datos judiciales buscable** (opiniones, alegatos, jueces, expedientes federales EE. UU.). Excelente backend de investigación; licencia bloqueante para SaaS cerrado. CaseCite lo usa como fuente externa. | 1.076 |
| mike | ✅ **MIT** (1.082 B `f938640f1f70`) 🔧 **corregido pase 35** | [open-legal-products/mike](https://github.com/open-legal-products/mike) | Self-hosted + app alojada | "OSS Legal AI Platform" estilo Harvey. **4.504★ y commit de ayer: es la plataforma legal AI open source más grande que existe.** Referencia arquitectónica y *benchmark competitivo*; AGPL inviable para producto cerrado. | **4.504** |
| LawLink | MIT (1.072 B) | [lawflow-boop/LawLink](https://github.com/lawflow-boop/LawLink) | Node.js 22 + PostgreSQL 16 | **Gestión de casos y despacho** self-hosted para abogados solos y despachos pequeños. ⚠️ **Verificar procedencia antes de adoptar** — ver aviso abajo. | 110 |
| 🆕 **FreeEed** | Apache-2.0 (12.177 B) | [shmsoft/FreeEed](https://github.com/shmsoft/FreeEed) | Java/JVM, procesamiento distribuido | **E-discovery — la capa que esta KB no cubría en ningún fichero.** Ingesta de contenedores de evidencia (PST, ZIP, imágenes forenses), deduplicación, extracción de metadatos, culling y producción. **Activa desde 2011 con commits de hoy**: la única opción open source de la capa con continuidad demostrada. | 155 |
| 🆕 **opencaselaw** | **MIT código + CC0 datos** | [jonashertner/opencaselaw](https://github.com/jonashertner/opencaselaw) | MCP + REST + CLI + Parquet | **Portal de jurisprudencia nacional listo para agentes, y el único con datos en dominio público.** 1M+ sentencias suizas de 26 cantones (1875–hoy), 21k leyes, grafo de citas de 10M de aristas, trilingüe. **Es la plantilla de referencia** si el engagement pide montar el equivalente para otro país. | 80 |
| 🆕 **Vaquill MS Word add-in** | Apache-2.0 (11.340 B) | [Vaquill-AI/ms-word-addin](https://github.com/Vaquill-AI/ms-word-addin) | Office.js task pane | **Revisión de contratos dentro de Word, con licencia permisiva.** Playbooks, redacción e investigación legal en el task pane. Cierra con Apache-2.0 el canal que esta KB declara decisivo para la adopción: el abogado no cambia de herramienta. | 81 |
| 🆕 doc-haus | **GPL-3.0** ⚠️ (35.149 B) | [sure-scale/doc-haus](https://github.com/sure-scale/doc-haus) | Fork de OpenCode (rama **`dochaus`**) | **Redline local con tracked changes reales en Word**, sin que el documento salga del disco. Fork de OpenCode. ⚠️ GPL-3.0: viable para despliegue interno en el cliente, bloqueante para producto cerrado redistribuido. | 83 |
| 🆕 mcp-taiwan-legal-db | MIT (1.092 B) | [lawchat-oss/mcp-taiwan-legal-db](https://github.com/lawchat-oss/mcp-taiwan-legal-db) | Servidor MCP | **Fuentes oficiales de una jurisdicción como backend de agente.** Sentencias del Yuan Judicial + base nacional de normativa de Taiwán. La opción **permisiva** frente a `tw-legal-rag` (ELv2 en v2+) para la misma jurisdicción. | 234 |
| 🆕 **Kourti Legal** | **MIT** (1.069 B) | [boyeesu/Kourti](https://github.com/boyeesu/Kourti) | React + Node + **PostgreSQL**, `docker compose` | 🆕 **La primera base permisiva de *practice management* de esta KB: matters, documentos, clientes y plazos.** Cierra el hueco que el pase 4 declaraba abierto (y que concluyó erróneamente que no existía — ver abajo). CI, `SECURITY.md`, guía de self-hosting con endurecimiento explícito. ⚠️ **1★: proyecto joven, se forkea y se asume mantenimiento.** Sin trust accounting ni control de conflictos. | 1 |
| 🆕 **kancelaria-lex** | **MIT** (1.069 B) | [AI4CharityPL/kancelaria-lex](https://github.com/AI4CharityPL/kancelaria-lex) | Docker (4 segmentos, 3 `internal: true`) + Tesseract | 🆕 **Expedientes judiciales con localidad IMPUESTA POR ARQUITECTURA y verificación de cita por construcción** (comparación carácter a carácter contra el documento fuente; 0 citas inconsistentes en todas las corridas, >80% de precisión). Polonia, pero el patrón es replicable a cualquier jurisdicción. **El mejor candidato de esta KB para un despliegue EMEA soberano.** | 60 |
| 🆕 **Mayan EDMS** | **Apache-2.0** (⚠️ puntero de **586 B**) | [mayan-edms/Mayan-EDMS](https://github.com/mayan-edms/Mayan-EDMS) | Django/Python | 🆕 DMS libre: almacenamiento, metadatos, OCR y **estados de workflow** — capa de gestión documental bajo un flujo legal, no un CLM. 🧮 **GitHub dice `NOASSERTION` y se equivoca:** su LICENSE son 586 B, muy por debajo de la banda Apache (11.300–11.400), porque es un **puntero** («Licensed under the Apache License, Version 2.0»), no el texto completo. La regla 932-G1 lo predijo. ⚠️ Es un **espejo** (sin PRs ni issues) y 🪦 **6 meses sin push** (2026-05-23). | 850 |

**9 plataformas reales, las 9 verificadas hoy, las 9 licencias comprobadas.**

### ⚠️ Aviso AGPL-3.0 — afecta a DOS de las catorce (🔧 eran tres hasta el pase 35)
`OpenSign` y `CourtListener` son AGPL-3.0 (leído del fichero). **`mike` ya no está aquí: es MIT**
(1.082 B `f938640f1f70`, verificado por tres canales el 2026-12-11). Si el cliente **expone el
servicio por red**, debe ofrecer el código fuente del derivado. Para OpenSign esto es
especialmente relevante porque la firma suele integrarse *dentro* del producto del cliente: ahí la
obligación es de red y aplica. **Alternativas:** no se encontró firma electrónica open source con
licencia permisiva (buscado explícitamente, ver hueco abajo). Si el entregable debe ser cerrado,
la firma se resuelve con un proveedor comercial por API, no con OpenSign forkeado.

> 🔍 **Cómo se detectó:** la API de GitHub reporta `NOASSERTION` para OpenSign. Leído el fichero:
> **35.051 B con 16 menciones a "Affero"** ⇒ AGPL-3.0 inequívoco. `NOASSERTION` es un detector de
> licencia compuesta o no reconocida, **no una ausencia de licencia**. Publicar OpenSign como
> «licencia sin determinar» habría escondido un copyleft de red en la capa de firma.

### ✅ Procedencia de LawLink — MEDIDA EN EL PASE 3, Y EL RIESGO ERA MUCHO MENOR DEL PUBLICADO

El pase 2 encontró **tres slugs casi idénticos** (`lawflow-boop/LawLink`, `azaj01/LawLink`,
`xcxzzx-1/LawLink`) y concluyó: *«no está establecido cuál es el upstream canónico; antes de
recomendarlo hay que determinar la autoría real»*. Eso dejó **la única opción permisiva de
practice management de la KB aparcada detrás de una advertencia** — y la advertencia era más
grande que el hecho. Medido:

| Slug | HEAD (`git ls-remote`) | `LICENSE` | Titular del copyright |
|------|------------------------|----------:|-----------------------|
| `lawflow-boop/LawLink` (★110, el único indexado) | `4736aa10…` | 1.072 B MIT | 叶森 (Sen Ye) |
| `azaj01/LawLink` | `4736aa10…` | 1.072 B MIT | 叶森 (Sen Ye) |
| `xcxzzx-1/LawLink` | `4736aa10…` | 1.072 B MIT | 叶森 (Sen Ye) |

**Los tres son el mismo árbol de commits, byte por byte, con el mismo titular declarado.** No son
tres proyectos compitiendo ni una bifurcación divergente: es **un codebase espejado en tres
cuentas**.

⇒ **Lo que esto cambia en la práctica:**
- **No hay riesgo técnico en la elección**: los bits son idénticos, se clone el que se clone.
- **No hay riesgo de atribución**: MIT exige conservar el aviso de copyright, y el aviso **nombra
  al mismo autor en los tres**, así que la obligación es cumplible sin resolver cuál es el espejo.
- **El único riesgo que queda es de cadena de suministro, y es el que importa**: no se sabe qué
  cuenta controla el autor, y por tanto **a quién se le está confiando el siguiente commit**.
  ⇒ Mitigación estándar y suficiente: **fijar un tag/SHA** (no seguir `main`) y mirrorizar.


### 🔴 CORRECCIÓN DEL PASE 4 — SÍ EXISTE UNA BIFURCACIÓN DIVERGENTE, Y EL NOMBRE ES UN COMUNAL DE 113 REPOS

El párrafo de arriba afirma, en palabras del pase 3: *«No son tres proyectos compitiendo **ni una
bifurcación divergente**: es un codebase espejado en tres cuentas.»* **Las dos mitades de esa frase
se han medido hoy por separado y una es falsa.**

**(a) Hay un cuarto slug, y es el único que NO es el mismo repo.**

| Slug | HEAD (`git ls-remote`) | `LICENSE` | Titular | En índice de búsqueda |
|------|------------------------|----------:|---------|-----------------------|
| `lawflow-boop/LawLink` | `4736aa10…` | 1.072 B MIT | 叶森 (Sen Ye) | **sí** — ★110, MIT, `pushed_at` 2026-11-02 |
| `azaj01/LawLink` | `4736aa10…` | 1.072 B MIT | 叶森 (Sen Ye) | no |
| `xcxzzx-1/LawLink` | `4736aa10…` | 1.072 B MIT | 叶森 (Sen Ye) | no |
| 🔴 **`appleoppa/LawLink`** | **`535a3531…`** ⇒ **ÁRBOL DISTINTO** | 1.072 B MIT | 叶森 (Sen Ye) | no |

`appleoppa/LawLink` **no apareció en el pase 3 y es precisamente el caso interesante**: mismo
titular y misma licencia, **pero otro HEAD**, así que es una **bifurcación real con código que
nadie de esta KB ha leído**. Las fuentes secundarias la describen como *«un fork que añade
integraciones opcionales»* — es decir, **el repo del que un lector se sentiría tentado de partir
es justo el que no está medido**: sin índice, no tiene estrellas, ni `archived`, ni `pushed_at`.
⇒ **Adoptable en licencia (MIT 1.072 B legible, titular conservado), no evaluable en vitalidad.**

**(b) Y el hallazgo que cambia el método: `LawLink` no es un nombre, es un comunal.**

```
gh api -X GET search/repositories -f q='LawLink in:name' --jq '.total_count'
→ 113
```

**113 repositorios independientes se llaman LawLink.** De los 20 primeros por relevancia:
`lawflow-boop/LawLink` es **el único con licencia Y estrellas Y actividad**; el resto son 0–1★ sin
fichero de licencia (proyectos de bootcamp y TFG: `Mayank-Arya`, `dvjsharma`, `chitrakshtarun`,
`haxybaxy`, `Smokehim`, `AditiDhoni`, `SoumithReddy7`, `Paras2611`, `salvationchinedu`…). La única
otra con licencia, **`NovaLynk/LawLink` (MIT, 1★)**, está **muerta desde 2023-12-01**.

⇒ **Dos poblaciones distintas, y hacen falta dos instrumentos distintos:**

| Población | Qué comparten | Único instrumento que las encuentra |
|-----------|---------------|-------------------------------------|
| **Comunal de nombre** (113) | el **nombre**, nada más | `q='<nombre> in:name'` + `total_count` |
| **Alias del repo real** (4) | el **HEAD** (o divergen de él) | `git ls-remote` (P16) |

**P16 responde a la segunda y es ciego a la primera.** El pase 3 alimentó P16 con **tres slugs
sacados de una sola búsqueda web** y concluyó «procedencia resuelta». Era una conclusión sobre los
tres slugs que tenía, presentada como una conclusión sobre LawLink. ⇒ Receta nueva:
`compose/patterns.md` → **P18**.

> 🔧 **G-L7 — UNA PRUEBA DE PROCEDENCIA SÓLO ES TAN COMPLETA COMO EL CONJUNTO DE CANDIDATOS QUE SE
> LE PASA, Y EL CONJUNTO NO SE OBTIENE DE UNA BÚSQUEDA WEB: SE CENSA.** Antes de escribir «**el**»
> seguido de un nombre de repo, correr el censo. `total_count = 113` significa que **el nombre
> desnudo no identifica nada** y no debe aparecer nunca sin su owner. Y el corolario asimétrico:
> un `total_count` alto **no** desacredita al candidato — `lawflow-boop/LawLink` sigue siendo un
> activo MIT legítimo —, lo que desacredita es **haber dicho «el» LawLink sin haber contado**.

**Lo que NO cambia:** LawLink sigue siendo la única opción de *practice management* con licencia
permisiva de esta KB, con 110★ y en estado temprano declarado. La mitigación del pase 3 (**fijar
tag/SHA y mirrorizar, no seguir `main`**) era correcta y ahora está **mejor fundada**: con una
bifurcación divergente confirmada en circulación, clonar «el LawLink» sin fijar owner+SHA puede
traer un árbol distinto del que se auditó.

> 📌 **Esto es el modo de fallo inverso al del `contract-review`, y conviene verlos juntos.** Allí
> una advertencia *insuficiente* («activo») dejó pasar un repo dormido con el slug muerto. Aquí una
> advertencia *excesiva* («autoría sin determinar») congeló un activo utilizable. **Una cautela mal
> calibrada cuesta en las dos direcciones**, y las dos se corrigen con el mismo instrumento de
> dos líneas: identidad de HEAD + titular del `LICENSE`.

### 🆕 Plataformas añadidas en el pase 3

| Plataforma | Licencia (leída) | URL | Stack | Caso de uso | Stars |
|------------|------------------|-----|-------|-------------|-------|
| 🆕 **stella** | Apache-2.0 (11.358 B) | [stella/stella](https://github.com/stella/stella) | Workspace legal | **El candidato permisivo más vivo del pase: commit de hoy mismo.** «Open-source legal workspace» bajo cuenta de organización, no de autor individual — en un sector donde casi todo es repo personal, eso es la señal de continuidad más fiable disponible. Entra como **candidato a base de despliegue de cliente**, pendiente de auditoría funcional. | 282 |
| 🆕 **Prism-Legal-OS** | **AGPL-3.0** ⚠️ (34.523 B) | [FuturixAI-and-Quantum-Works/Prism-Legal-OS](https://github.com/FuturixAI-and-Quantum-Works/Prism-Legal-OS) | Plataforma legal integrada (India) | **Análisis de contratos + investigación jurídica + litigio en un solo sistema**, que es justo la forma de producto que el mercado está comprando (ver `intel/trends.md`). ⚠️ AGPL-3.0: **válida para despliegue interno en el cliente, bloqueante para producto cerrado redistribuido.** Referencia de arquitectura para APAC. | 226 |
| 🆕 **mon-entreprise** | MIT (1.074 B) | [betagouv/mon-entreprise](https://github.com/betagouv/mon-entreprise) | `publicodes`, mantenido por el Estado francés | **Ley como código, no ley como prompt.** Derecho laboral/fiscal/societario francés en reglas ejecutables y auditables. **El patrón de referencia para cualquier cálculo normativo que tenga que ser defendible ante un regulador** — y la contraparte europea exacta del argumento «plantilla determinista» de docassemble. | 337 |

## 🟢 HUECO CERRADO EN EL PASE 5 — practice management permisivo, y **corrigiendo la conclusión del pase 4**

> 🔴 **Corrección a lo que este fichero afirmaba hace una hora.** Decía, en negrita:
> *«**«Kourti Legal» no existe.** (…) **No hay tal repo.** Bajo ese nombre: `boyeesu/Kourti` (MIT,
> **1★**) (…) El dato de la fuente **no se sostiene**; no se publica como hallazgo.»*
> **El repo existe, es MIT, y tiene código real.** El pase 4 lo tuvo delante —lo citó por su slug
> exacto y leyó su licencia— y concluyó «no existe» **a partir del contador de estrellas**.

**Lo medido en el pase 5 sobre `boyeesu/Kourti`:**

| Comprobación | Canal | Resultado |
|---|---|---|
| Existencia | `git ls-remote` | **524 refs** (ramas `chore/oss-release-prep`, `agent/codeql-remediation`, `386i4l-codex/update-supabase-query-for-cases-and-contracts`) |
| Licencia | `raw` byte a byte | **MIT, 1.069 B** — dentro de la banda MIT (1.050–1.150) del checksum 932-G1 |
| Alcance | lectura del README | «The open-source workspace for **matters, documents, clients, and deadlines**» |
| Stack | README | React + API Node + **PostgreSQL**, `docker compose up --build`, healthcheck en `/health`, CI en GitHub Actions, `SECURITY.md` |
| Self-hosting | README | documentado, con advertencia de endurecimiento: `AUTH_MODE=custom`, secretos JWT distintos, TLS, CORS restringido, BD y almacenamiento de objetos de producción |
| Aviso profesional | README | «Kourti Legal is software, not legal advice. AI-generated content can be inaccurate and must be reviewed by a qualified professional» |
| Tracción | API de búsqueda | **1★**, `pushed_at` 2026-11-01, **sin `description` ni `topics`** |

**Por qué el pase 4 se equivocó, y es un error de clase, no de dato.** Confundió *«no tiene señal
social»* con *«no existe el artefacto»*. El escepticismo hacia el **agregador** estaba justificado
—presentaba Kourti como producto consolidado, lo cual es falso— pero la afirmación verificable que
ese agregador hacía (**código fuente MIT en GitHub**) era **cierta**, y se descartó junto con el
resto. Ver `agents/top.md` → **G-L10**.

⇒ **El «Odoo de los despachos legales» con licencia permisiva ya tiene un candidato real.** Lo que
hay que decirle a un cliente, sin adornos:

- ✅ **Licencia limpia** (MIT genuino, verificado byte a byte) y **alcance correcto** (matters,
  documentos, clientes, plazos — el vocabulario de practice management, no de DMS genérico).
- ✅ **Arranca**: stack contenedorizado y documentado, sin pasos manuales de reconstrucción.
- ⚠️ **Proyecto joven y sin comunidad**: 1★. No hay ecosistema, ni releases que fijar con
  confianza, ni garantía de continuidad. **Se forkea y se asume mantenimiento** — es una base de
  partida, no un proveedor.
- ⚠️ **Sin auditar**: este pase verificó licencia, existencia y alcance. **No** auditó seguridad,
  calidad del código ni cobertura de tests. Antes de una propuesta, auditar (hay rama
  `agent/codeql-remediation`, señal de que el propio autor pasó CodeQL).

**Lo que sigue abierto, ahora acotado de verdad:** no existe practice management permisivo con
**trust accounting** ni **control de conflictos de interés** — las dos piezas que un colegio de
abogados mira primero. `Kourti` cubre el workspace; esas dos no las declara. El candidato con
trust accounting (**Kosmos**) es **AGPL-3.0**.

**Candidatos revalidados y descartados** (se mantienen, seguían siendo correctos):

- **Litigious** — AGPL-3.0 (según su propio sitio). Sin repo GitHub localizable por búsqueda.
- **J-lawyer** — se describe como open source para despachos, pero **ninguna fuente consultable
  declara su licencia** y no aparece en la búsqueda de GitHub.
- **createrivabu/Iuris-Soft** — existe (26★) pero **sin fichero de licencia** y **sin commits
  desde 2025-12-03**. No es base recomendable.
- **ArkCase / LexATT** — no declaran licencia en fuentes consultables.
- **Genéricos adaptables** (no legales): Apache OFBiz (Apache-2.0, CRM+ERP en Java), Krayin CRM
  (MIT), iDURAR ERP/CRM (MIT), Dolibarr (GPL). Adaptables a flujos de despacho, **pero ninguno
  conoce el dominio legal**: matters, conflictos de interés, trust accounting, plazos procesales.

## 🟢 Hueco cerrado este pase: e-discovery

Los pases anteriores no declararon este hueco porque **no se había mirado la capa**. Queda
cerrado con `FreeEed` (Apache-2.0, activo). Se deja constancia de que el hueco existió sin
declararse: *una capa que nadie buscó se parece mucho a una capa que no hace falta.*

## 🔴 Segundo hueco: firma electrónica permisiva — **CONFIRMADO, y ahora medido en los tres mayores**

El pase 4 lo declaró sobre un solo candidato. El pase 5 lo midió sobre **los tres proyectos de
e-signature open source más grandes que existen**, y el resultado es unánime:

| Plataforma | Repo | Licencia (medida) | Stars | Último push |
|---|---|---|---|---|
| DocuSeal | [docusealco/docuseal](https://github.com/docusealco/docuseal) | **AGPL-3.0** | **19.110** | 2026-11-19 |
| Documenso | [documenso/documenso](https://github.com/documenso/documenso) | **AGPL-3.0** | **15.841** | 2026-11-20 |
| OpenSign | [OpenSignLabs/OpenSign](https://github.com/OpenSignLabs/OpenSign) | **AGPL-3.0 + carve-out** (GitHub: `NOASSERTION`) | 7.316 | 2026-11-20 |
| LibreSign | — | **AGPL-3.0** | — | sólo dentro de Nextcloud |

🧮 **Y OpenSign corrobora la regla asimétrica del checksum 932-G1, por el lado «por arriba».** Su
LICENSE mide **35.051 B**, por encima de la banda AGPL-3.0 (~34.500). La regla dice: *bytes por
encima de la banda ⇒ licencia compuesta, hay que leerla*. Se leyó, y **es compuesta**: el texto
AGPL va precedido de tres cláusulas que excluyen el directorio
`apps/OpenSignServer/cloud/customRoute` (licencia propia) y los componentes de terceros. Por eso
GitHub no puede clasificarla y devuelve `NOASSERTION`. **La regla predijo «compuesta» antes de
abrir el fichero.**

⇒ **Conclusión reforzada, no cambiada: no existe e-signature open source permisiva.** Los tres
líderes son copyleft de red, lo que para un SaaS cerrado es inviable. **Para un entregable cerrado
esta capa se compra; para un despliegue interno del cliente, DocuSeal o Documenso son viables**
(AGPL no contamina si no hay distribución ni servicio a terceros). La decisión es de modelo de
negocio, no técnica.

## Cómo customizar con AI

1. **Fork del repo base** y fijar la versión (no seguir `main`). **Comprobar primero la rama por
   defecto real** — OpenSign está en `staging`, docassemble y databunker en `master`.
2. **Verificar las DOS licencias**: la del software y la del corpus que incorpore. En legal no son
   la misma (ver `repos/foundations.md` → grant partido código/corpus).
3. **Insertar Presidio antes de cualquier egreso** — de-identificar PII antes de llamar a un LLM
   externo. Esto es lo que hace el despliegue defendible bajo GDPR / LGPD / EU AI Act. Si además
   hay que *custodiar* la PII y no sólo redactarla, **Databunker** (MIT) es la pieza complementaria.
4. **Añadir la capa de extracción**: ContextGem (Apache-2.0) con *aspects/concepts* tipados y
   trazabilidad al párrafo de origen — el abogado necesita la cita, no sólo la respuesta.
5. **Verificar la cita contra la fuente oficial**, no sólo contra el documento: es lo que hacen
   korean-law-mcp (법제처) y CaseCite. Con alucinación reportada del 17–33% en research legal,
   esta es la diferencia entre una demo y un entregable.
6. **Envolver los flujos existentes con agentes**, con el patrón de *human gates* de lavern:
   ningún hallazgo crítico se entrega sin aprobación humana explícita.
7. **Partir de `anthropics/claude-for-legal`** (Apache-2.0, 10.054★) cuando el encargo sea
   «flujos legales con agentes» y no «plataforma»: ahorra el andamiaje y ya tiene adaptaciones por
   jurisdicción que sirven de plantilla (Alemania, España).

---
*Verificado 2026-11-20 por doble canal (API de búsqueda + lectura de LICENSE). 9 filas reales,
0 placeholders. 2 huecos declarados con lo que se buscó y qué faltó.*

---

## 🆕 PASE 6 (2026-11-21) — la vía «Odoo»: bases ERP/CRM permisivas para construir el despacho encima

Este fichero ha buscado siempre **plataformas legales** permisivas, y el pase 5 cerró el hueco de
*practice management* con `boyeesu/Kourti` (MIT, 1★, sin contabilidad fiduciaria ni control de
conflictos). Falta la otra vía, la que el resto de la rotación usa de serie: **no buscar la
plataforma vertical, sino una base ERP/CRM horizontal madura y poner el vertical legal encima** —
el patrón Odoo/OpenMRS/Moodle. Medido este pase:

| Plataforma | Licencia (leída) | URL | Stack | Caso de uso legal | Stars |
|------------|------------------|-----|-------|-------------------|-------|
| 🟢 **Apache OFBiz** | Apache-2.0 (**11.906 B**, incluye `NOTICE` en el fichero) | [apache/ofbiz-framework](https://github.com/apache/ofbiz-framework) | Java, entidad-motor + motor de servicios | 🟢 **La base más defendible de las tres, y la menos cómoda.** Framework de automatización empresarial de la **Apache Software Foundation**: gobernanza de fundación, no de autor individual — en este sector eso es la señal de continuidad que casi ningún activo legal tiene. Su modelo de datos genérico (partes, acuerdos, facturación por tiempo) mapea bien a *matter / cliente / contrato / horas*. Coste real: hay que construir el vertical legal entero. | n/d |
| 🟢 **Krayin CRM** | MIT (1.078 B) | [krayin/laravel-crm](https://github.com/krayin/laravel-crm) | Laravel + PHP, MySQL | 🟢 **La vía corta para el lado cliente del despacho**, no para el expediente. MIT limpio (Webkul): leads, contactos, actividades, presupuestos, flujos de trabajo. Sirve como capa de **CRM de despacho e intake** — y el *intake* es precisamente donde Clio mide que **46% de los consumidores consultaría una AI antes de llamar a un abogado**. No tiene ni expediente ni plazos procesales: eso se añade. | n/d |
| 🔴 **iDURAR ERP/CRM** | **AGPL-3.0** ⚠️ (**34.230 B**) | [idurar/idurar-erp-crm](https://github.com/idurar/idurar-erp-crm) | MERN (Node + React + Mongo) | 🔴 **SE REGISTRA COMO CORRECCIÓN, NO COMO RECOMENDACIÓN.** Una fuente indexada lo describe como *«fully open-source under the MIT license»*. **Es AGPL-3.0**, leído byte a byte: 34.230 B, banda AGPL (~34.500), encabezado `GNU AFFERO GENERAL PUBLIC LICENSE Version 3`. El checksum 932-G1 lo predijo **antes** de abrir el encabezado. Copyleft de red ⇒ inviable como base de SaaS cerrado. | n/d |

### Lo que esta vía cambia, y lo que no

- **Sí resuelve** la objeción de madurez: OFBiz y Krayin tienen años de producción y comunidad, al
  contrario que los activos legales verticales permisivos de esta KB, que son casi todos de un solo
  autor y pocas estrellas.
- **No resuelve** lo específicamente legal: ni plazos procesales, ni **contabilidad fiduciaria**
  (*trust accounting*), ni control de conflictos de interés, ni privilegio abogado-cliente en el
  modelo de permisos. Esas cuatro son las que hacen que un ERP genérico no sea un sistema de
  despacho, y las cuatro siguen siendo trabajo de Globant en cualquiera de las dos vías.
- **Recomendación:** para un engagement de despacho, **Krayin (MIT) para intake/CRM + Kourti (MIT)
  para expediente + la capa MCP de fuentes oficiales** del país (ver `repos/foundations.md` → pase
  6) es hoy la combinación permisiva de punta a punta más corta. OFBiz sólo se justifica si el
  cliente ya es Java y quiere un único ERP.

### 🗑️ Descartado en esta capa, con la medición

- `createrivabu/Iuris-Soft` (26★) — sistema de gestión legal con el alcance correcto (contactos,
  societario, litigios, documentos, tareas, facturación, contratos) y **sin licencia**: 404 medido
  en `LICENSE`, `LICENSE.md`, `LICENSE.txt`, `LICENCE`, `COPYING`, `LICENSE-MIT` sobre `HEAD`, y
  sin entrada *License* en la barra lateral. Sin licencia expresa no hay derecho de uso ni
  derivado. **Es el candidato a vigilar**: si publica MIT/Apache, entra directo.
- `j-lawyer` — descrito por una fuente indexada como practice management libre (Alemania, EMEA).
  **Ningún slug verificable:** `j-lawyer-org/j-lawyer` y `j-lawyer-org/j-lawyer-server` dan 404.
  No entra sin slug.


## 🆕 PASE 7 (2026-11-22) — la capa vertical no cambió; lo que cambió es **qué se puede prometer sobre ella**

Este pase no añade plataformas: el barrido de creación (`legal AI created:>2026-08-01 stars:>=25`)
dio **10 repos en cuatro meses** y **ninguno** es una plataforma vertical nueva. Lo que sí se midió
es la **actividad** de todo lo que ya estaba, y eso cambia la conversación con el cliente.

### ✅ Las 14 plataformas de esta capa, verificadas hoy por doble canal

**93 slugs citados en los ocho ficheros de esta KB → 93 resuelven, 0 archivados, 0 inexistentes,
3 renombrados (los tres ya documentados).** Ninguna de las plataformas de esta capa ha muerto,
cambiado de nombre ni sido archivada desde el pase 6.

### 📏 Y la medición que importa para una propuesta: **estrellas y actividad son ejes distintos**

| Plataforma | Licencia | Stars | Último commit | Qué se puede prometer |
|---|---|---|---|---|
| [stella/stella](https://github.com/stella/stella) | Apache-2.0 | 282 | **2026-11-22** | Commit **de hoy**. Base de despliegue de cliente con mantenimiento demostrable. |
| [boyeesu/Kourti](https://github.com/boyeesu/Kourti) | MIT | **1** | 2026-11-01 | *Practice management* permisivo. **1 estrella y 3 semanas desde el último commit**: viable como base a bifurcar, **no** como producto con comunidad detrás. La promesa es «lo mantenemos nosotros», no «lo mantiene el upstream». |
| [jhpyle/docassemble](https://github.com/jhpyle/docassemble) | MIT | 1.016 | 2026-11-13 | El maduro de la capa, y sigue vivo. |
| [SuffolkLITLab/docassemble-AssemblyLine](https://github.com/SuffolkLITLab/docassemble-AssemblyLine) | MIT | 75 | 2026-11-20 | 75★ y commit de hace dos días: **bajo en señal social, alto en actividad.** |
| [mayan-edms/Mayan-EDMS](https://github.com/mayan-edms/Mayan-EDMS) | NOASSERTION → **puntero Apache-2.0** (586 B) | 850 | 2026-05-23 | 🪦 **6 meses sin commits.** Sigue siendo el EDMS de referencia, pero no se ofrece soporte apoyado en el upstream. |
| [OpenSignLabs/OpenSign](https://github.com/OpenSignLabs/OpenSign) | NOASSERTION → **AGPL-3.0 + carve-out** (35.051 B) | **7.320** | 2026-11-20 | Firma electrónica. ⚠️ AGPL: despliegue interno de cliente sí, producto SaaS cerrado no. |
| [docusealco/docuseal](https://github.com/docusealco/docuseal) · [documenso/documenso](https://github.com/documenso/documenso) | **AGPL-3.0** ⚠️ | 19.118 · 15.862 | 2026-11-19 · 2026-11-22 | Las dos mayores de firma electrónica, **las dos AGPL**. |

> 🔴 **El hueco de firma electrónica permisiva sigue CONFIRMADO, y ahora con la cuarta medición
> consecutiva:** DocuSeal **19.118★ AGPL-3.0**, Documenso **15.862★ AGPL-3.0**, OpenSign
> **7.320★ AGPL-3.0 + carve-out**, LibreSign AGPL-3.0. **4 de 4 copyleft de red.** Esto es
> **estructural, no accidental**: en firma electrónica el valor es la confianza y el cumplimiento,
> y la AGPL es exactamente lo que impide que un proveedor SaaS te bifurque el producto. No esperar
> que aparezca una alternativa MIT; **planificar el despliegue interno o la licencia comercial.**

### 🎯 Y la consecuencia comercial del eje de actividad (`G-L14`)

Esta capa tiene plataformas de **7.320★ paradas desde mayo** y plataformas de **1★ tocadas este
mes**. Para una propuesta eso se traduce en **dos frases distintas, y hay que elegir la correcta**:

- **Alta señal + alta actividad** (`stella`, `docassemble`, `documenso`): *«partimos de una base
  con comunidad; el upstream absorbe parte del mantenimiento»*.
- **Baja señal + alta actividad** (`Kourti`, `AssemblyLine`, los MCP de LATAM): *«partimos de una
  base viva pero poco conocida; el mantenimiento lo asumimos nosotros, y a cambio no hay
  competidor que haya partido de aquí»*. **Esta es la posición más defendible comercialmente** —
  ventaja de entrada real, sin esperar a que nadie construya nada.
- **Alta señal + baja actividad** (`Mayan-EDMS`, y en `agents/top.md` `lawyer-llama` con 1.003★ y
  dos años parado): *«lo usamos como patrón o como corpus, no como dependencia mantenida»*.

**La columna que decide qué se promete es `pushed_at`. Las estrellas sólo deciden el orden en que
se lee la lista.**

---

## 🆕 PASE 8 (2026-11-22) — la vertical que faltaba no es jurídica: es **el back office que cobra**

Las 14 plataformas de esta capa cubren el **trabajo** del despacho (expediente, documento, firma,
investigación). Ninguna cubre el **cobro**. Y el cobro es donde esta KB acaba de medir el hueco más
grande de las ocho pasadas: 17 de 19 términos del vocabulario de facturación, plazos, cuentas de
terceros y conflictos daban **cero ocurrencias** en los ocho ficheros (detalle en `agents/top.md`).

### Plataformas de partida para el plano de ingresos — verificadas 2026-11-22

Igual que Odoo es la base ERP sobre la que se construye una vertical, estas son las bases de
**facturación y registro de tiempos** sobre las que se construye el back office del despacho. Son
genéricas **a propósito**: la capa específica del sector no tiene ninguna opción permisiva madura.

| Plataforma | Repo | Licencia (leída) | Madurez | Para qué sirve en legal | Lo que **no** trae |
|---|---|---|---|---|---|
| **Kill Bill** | [killbill/killbill](https://github.com/killbill/killbill) | **Apache-2.0 (11.357 B)** | 5.862★ · 990 forks · 14 años · commit 2026-11-21 | Motor de facturación y pagos con catálogo, impuestos, prorrateo, reintentos y plugins de pago. **La base permisiva más sólida de toda la capa** | Expediente, tarifario por abogado, UTBMS, cuenta de terceros |
| **FOSSBilling** | [FOSSBilling/FOSSBilling](https://github.com/FOSSBilling/FOSSBilling) | **Apache-2.0 (11.454 B)** | 1.757★ · 374 forks · commit 2026-11-20 | Facturación + clientes + órdenes en PHP con módulos. Alternativa ligera para despacho pequeño sin volumen de suscripción | Lo mismo, y menos extensible que Kill Bill |
| **InvoicePlane** | [InvoicePlane/InvoicePlane](https://github.com/InvoicePlane/InvoicePlane) | **MIT** en fichero compuesto (5.087 B; GitHub dice `NOASSERTION`) | 3.290★ · 888 forks · commit 2026-11-18 | Presupuesto → factura → pago, autoalojado, muy simple de desplegar | ⚠️ **La marca sí está restringida**: no se redistribuye bajo el nombre «InvoicePlane» |
| **Kimai** | [kimai/kimai](https://github.com/kimai/kimai) | **AGPL-3.0 (34.523 B)** ⚠️ | 5.173★ · 895 forks · commit **2026-11-22** | Registro de tiempos de referencia: *timesheets*, tarifas por proyecto/actividad/usuario, export, API | ⚠️ Copyleft de red ⇒ **herramienta interna del despacho**, no componente de un SaaS cerrado |
| **InvoiceShelf** | [InvoiceShelf/InvoiceShelf](https://github.com/InvoiceShelf/InvoiceShelf) | **AGPL-3.0 (34.523 B)** ⚠️ | 2.075★ · 428 forks · commit 2026-11-22 | Facturación autoalojada, linaje Crater, mantenida | Misma advertencia de copyleft |

### 🪦 Y por qué no se recomienda la opción que parecería obvia

Existe **un** sistema de gestión de despacho Apache-2.0 —
[NodineLegal/OpenLawOffice](https://github.com/NodineLegal/OpenLawOffice), 38★, 27 forks, «case
management, billing, tasking and more»— y **no tiene un commit desde el 10 de abril de 2016**. Diez
años y medio. Es la respuesta a la pregunta que todo arquitecto hace al ver este hueco («¿seguro que
nadie lo ha hecho ya en permisivo?»): sí, alguien lo hizo, y no se sostuvo.

Y las opciones **vivas** y específicas del sector son todas copyleft:
`deedbox-maintainers/deedbox-app` (AGPL-3.0, 34.523 B), `4csolutions/casecentral` (GPL-3.0, 25★, 29
forks, commit 2026-11-14), `Litigious` (AGPL-3.0), y el módulo Odoo
`MohamedESalem/legal_practice_management` (AGPL-3.0) que extiende la app de Proyectos a expedientes.

> **La decisión de arquitectura, y es la inversa de la que esta KB recomienda para el producto
> jurídico:** en el plano del trabajo legal hay base permisiva madura y se **adopta**. En el plano de
> ingresos no la hay y se **construye**: semántica legal (expediente, tarifario, UTBMS, cuenta de
> terceros, plazo) **encima de un espinazo genérico Apache-2.0**. Forkear el producto legal AGPL es
> la opción que parece ahorrar trabajo y es la que cierra la puerta al entregable comercial.

### Cómo customizar con AI esta capa — y dónde NO poner el modelo

El orden importa y está medido, no supuesto (`billing-lint` lo documenta en su README y esta KB lo
recoge en `agents/trending.md`): **la revisión por LLM en lote es inconsistente** — el mismo defecto
se marca en una línea y pasa callado en otra, y dos ejecuciones se contradicen.

1. **Determinista primero.** Aritmética, formato LEDES 1998B, códigos UTBMS, topes y tarifas: reglas.
   Reproducible al céntimo, ejecutable en CI, sin coste por token. → `billcheck` + `billing-lint`.
2. **NLP clásico para cribar.** Clasificadores calibrados y NER contra el listado de personal del
   despacho reducen a una fracción las líneas que merecen juicio.
3. **El modelo sólo donde cabe un juicio**, y **siempre citando la entrada literal**; un verificador
   descarta toda decisión cuya cita no se compruebe. → receta completa en `P29`.
4. **La persona decide.** *Block billing*, narrativa vaga, trabajo administrativo: propuestas, nunca
   ajustes automáticos. Es el mismo *human gate* que esta KB ya exige en el plano del producto.

---

## 🆕 PASE 9 (2026-11-25) — la vertical de la **prueba**: el escritorio del litigante, y por qué aquí el copyleft gana

El pase 8 añadió la vertical del back office que cobra. Esta es la del **documento que se convierte
en prueba**: numerarlo (Bates), redactarlo, producirlo y certificar su firma. Es una vertical real
—los despachos la compran hoy a Relativity, Everlaw y Reveal— y en abierto está **partida en dos
por la licencia**, de forma más nítida que ninguna otra capa de esta KB.

### Plataformas de partida, verificadas 2026-11-25 (licencia byte a byte + `ls-remote` + API)

| Plataforma | Licencia (leída) | Repo | Stack | Qué resuelve y qué hay que saber | ★ |
|---|---|---|---|---|---|
| 🆕 **Autogram Portal** | **EUPL-1.2** (13.832 B) | [slovensko-digital/autogram-portal](https://github.com/slovensko-digital/autogram-portal) | Java / web | **Portal de firma de documentos con firmas cualificadas eIDAS, en producción en un Estado miembro de la UE** (ecosistema digital eslovaco). 483 refs: software real. ⚠️ **EUPL-1.2** es copyleft con cláusula de compatibilidad: lo publicado se mantiene libre, pero **es la licencia que la propia UE prefiere en contratación pública**, lo que en EMEA es ventaja y no obstáculo | 3 |
| 🆕 **RaioPDF** | **GPL-3.0** (35.149 B) | [Macrify-LLC/raiopdf](https://github.com/Macrify-LLC/raiopdf) | Escritorio, **100% local** | Suite PDF **para despachos**: OCR, organización de páginas, redacción y **estampado Bates**. 468 refs, commit de hace 6 días. **Totalmente local** ⇒ encaja con la tendencia nº1 de esta KB. ⚠️ **GPL-3.0: útil como herramienta interna del despacho, inviable como base de producto cerrado** | 6 |
| 🆕 **doc_redaction** | **AGPL-3.0** (34.523 B) | [seanpedrick-case/doc_redaction](https://github.com/seanpedrick-case/doc_redaction) | Python / GUI | **La redacción más madura en abierto**: PDF, imágenes, Word, CSV/XLSX con interfaz gráfica. 315 refs, muy activo. ⚠️ **AGPL-3.0 (copyleft de red)**: inviable para SaaS cerrado | **64** |
| 🆕 **pii-gui** | **AGPL-3.0** (34.523 B) | [sophia486/pii-gui](https://github.com/sophia486/pii-gui) | Escritorio *local-first* | Detecta y redacta PII en PDF, Markdown y texto **sin que el documento salga de la máquina**. 56 refs, 7 forks, commit de hace 2 días. ⚠️ AGPL-3.0 | 49 |
| 🆕 **legion-pdf** | **AGPL-3.0** (34.524 B) | [CasusBelli1337/legion-pdf](https://github.com/CasusBelli1337/legion-pdf) | Escritorio | Editor PDF **para abogados de litigio**: estampado Bates y formatos exigidos por tribunal. ⚠️ **0★, creado 2026-11-18 (hace 7 días), 5 refs: se registra como señal de categoría, NO como plataforma adoptable todavía** | 0 |

### 🔴 La lectura comercial de esta tabla, y es incómoda pero es la útil

**Las cinco plataformas de esta vertical son copyleft. Las cinco.** No hay una sola base permisiva de
*plataforma* en el plano de la prueba — y eso, lejos de ser un callejón sin salida, **indica dónde
está el trabajo**:

| Capa | Licencia disponible | Qué se puede prometer a un cliente |
|---|---|---|
| **Plataforma** (escritorio/suite completa) | GPL / AGPL / EUPL únicamente | Herramienta **interna** del despacho, o despliegue con el derivado liberado. **No** producto cerrado |
| **Estándar / biblioteca** | **MIT / LGPL** (`pyHanko`, `loadfile-tool`, `Marisol`) | **Producto cerrado, entregable comercial, empotrable** |

> 🔑 **Conclusión de arquitectura para esta vertical (y es `T29` aplicado):** el escritorio del
> litigante **no se forkea**, se **compone** sobre las bibliotecas permisivas. `pyHanko` (MIT) firma y
> valida, `Marisol` (MIT) numera y redacta, `loadfile-tool` (MIT) exporta la producción — y la capa de
> flujo, cliente y semántica la pone Globant. Forkear `doc_redaction` o `raiopdf` parece ahorrar seis
> meses y **convierte el entregable en software libre obligatorio**.

### ⚠️ Y un hueco de esta vertical que se publica ABIERTO

**El *privilege log* no tiene plataforma ni biblioteca abierta localizable** — ni permisiva ni
copyleft. Medido: `privilege log` → 902 resultados, **cero relevantes** (colisión con «escalada de
privilegios» en seguridad); `privileged document review redaction` → **0**. Es, según los pronósticos
de sector de 2026, **uno de los flujos de e-discovery que más se automatiza este año**. Para un
engagement, eso es un hueco de producto; para esta KB, un hueco que **no se cierra con una fila
inventada**.

---

## 🆕 PASE 10 (2026-11-25) — plataformas de **legislación**: la vertical que faltaba, y es «el Odoo» de este plano

Este fichero tenía plataformas de **despacho** (practice management, e-discovery, firma). No tenía
ninguna del lado **del que produce la norma**: parlamento, asamblea, ministerio, regulador. Es el
comprador público, y en LATAM es el comprador más grande que existe.

| Plataforma | Licencia (leída) | Qué es | Customizable con AI en | ★ | Último commit |
|---|---|---|---|---|---|
| [laws-africa/indigo](https://github.com/laws-africa/indigo) | **LGPL-3.0** (*stub* 633 B) | **Plataforma de publicación de legislación**: gestiona, **consolida** (aplica las enmiendas al texto vigente) y publica en Akoma Ntoso. Django + Django REST. 38 forks, 11 años, commit de hace 2 días. Es lo más cercano a un «Odoo de la legislación» que existe | Consolidación asistida (proponer el texto resultante de una enmienda y dejar que un humano lo apruebe), detección de derogaciones, control de vigencia, extracción de referencias cruzadas | 78 | 2026-11-23 |
| [openfisca/openfisca-core](https://github.com/openfisca/openfisca-core) + [country-template](https://github.com/openfisca/country-template) | 🔴 **AGPL-3.0** (34.523 B) | **Motor de reglas socio-fiscales**: ejecuta legislación como código, con *reforms* para simular cambios normativos. En el **EU OSS Catalogue** | Traducir el texto del artículo a la fórmula del motor (con el humano validando), explicar en lenguaje llano por qué un caso da el resultado que da, simulación de impacto de una reforma | 252 | 2026-11-24 |
| [PolicyEngine/policyengine-us](https://github.com/PolicyEngine/policyengine-us) | 🔴 **AGPL-3.0** (34.519 B) | El modelo de EE. UU. sobre OpenFisca, con **224 forks**: la prueba de que el patrón «modelo de país» se adopta | Ídem, con línea base real para medir | 178 | 2026-11-24 |
| [CatalaLang/catala](https://github.com/CatalaLang/catala) | **Apache-2.0 (11.358 B)** | No es plataforma, es **lenguaje** — se incluye aquí porque es la única base **permisiva** de esta vertical y por tanto la única empotrable en producto cerrado. 2.453★, 124 forks | Asistir la *anotación* del texto legal contra el código (que es trabajo humano experto y lento), y generar los casos de prueba que el jurista revisa | **2.453** | 2026-11-23 |

### ⚠️ Lectura de licencia para esta vertical — **y es la inversa de la del despacho**

En `practice management` (pase 5) la conclusión fue: **hay base permisiva madura, el producto se
adopta**. Aquí no:

- **Indigo** es LGPL-3.0 con el texto declarado pero **no adjunto** (*stub* de 633 B). LGPL es
  copyleft **débil** —enlazable desde producto cerrado— pero una plataforma Django no se «enlaza»:
  se despliega modificada, y ahí la frontera es discutible. **Para un cliente público no suele
  importar** (el entregable es del Estado y publicarlo es coherente con su misión); para un
  producto cerrado de Globant, sí importa.
- **OpenFisca y PolicyEngine** son **AGPL-3.0**: copyleft de **red**. Exponer el motor como servicio
  arrastra la obligación de fuente al servicio.
- **Catala** es Apache-2.0 y es lo único de esta tabla que se empotra sin condiciones.

> 🔑 **Regla de encuadre comercial, y es la más clara que ha salido de esta vertical:** en este plano
> **el comprador natural es público**, y para un comprador público el copyleft **no es un defecto,
> es un argumento de venta** (garantiza que el Estado no queda capturado por el proveedor). ⇒
> **Indigo y OpenFisca se proponen tal cual en un engagement de gobierno**, y el margen está en la
> implantación, los datos y la capa agéntica, no en la licencia. El reflejo de «evitar AGPL» viene
> del producto SaaS y **aquí se aplica al revés**.

### 🔴 Lo que NO existe en esta vertical, y se consultó

No hay plataforma de **gestión del cambio normativo para la empresa** (el otro lado: no producir la
norma sino rastrear la que te obliga) con licencia permisiva y madurez. Lo medido:
`portable-genai/obligation-register-kit` (Apache-2.0, **0★**, creado 2026-08-22) descompone una
fuente en obligaciones atómicas y las versiona en registro *append-only* — **es la primitiva
correcta y no es una plataforma**. Por encima de ella, lo maduro es propietario o AGPL. ⇒ Categoría
**abierta**, y es la que conecta este plano con el comprador corporativo del `P29` (pase 8).

## 🆕 PASE 11 (2026-11-25) — la vertical del **acta**: aquí la plataforma a customizar es **pública**, no comercial

Los diez pases anteriores buscaron la vertical como *producto que se licencia* (Odoo para el ERP,
Docassemble para el documento, Kourti para el practice management). En el plano acústico ese encuadre
falla, y el dato es que **las plataformas que ya están en producción las opera una judicatura**:

### Sistemas de transcripción judicial **ya desplegados** (el «Odoo» de este plano es un tribunal)

| Sistema | Jurisdicción | Región | Estado medido | Naturaleza |
|---|---|---|---|---|
| **TERES** | India (Tribunal Supremo) | **APAC** | *Speech-to-text* **en vivo** en Salas Constitucionales; texto buscable casi en tiempo real **desde 2023**; pilotos de sala híbrida en juzgados de distrito para **declaraciones de testigos** | Operado por el tribunal, con verificación humana obligatoria por su propio *white paper* |
| **Adalat AI** | India (Kerala) | **APAC** | Transcripción a escala estatal **con política formal** de uso por el personal | Estatal |
| **iCTS** | Singapur | **APAC** | *Intelligent Court Transcription System* desplegado | Estatal |
| *Smart Courts* | China | **APAC** | OCR + ASR + NLP para transcripción automática, incl. tribunales de internet | Estatal |
| **JUSTA** | Chile (Poder Judicial) | **LATAM** | Prototipo del laboratorio de innovación: **2–3 min por audio**, actas en segundos. ⚠️ **Sobre modelos de OpenAI** ⇒ el audio sale de la institución | Estatal, nube externa |
| **Themis** | Chile (Poder Judicial) | **LATAM** | Transcripción y **análisis** de audio de audiencias | Estatal |
| *(sin nombre público)* | Argentina (Consejo de la Magistratura) | **LATAM** | Transcripción automática de audiencias **desde el 28 de octubre**, en **servidores propios**, declarando que *«ninguna información va a plataformas externas»* | Estatal, **on-premise** |

> 🟢 **El hallazgo comercial de la vertical.** Chile y Argentina resolvieron el mismo problema en la
> misma región con **arquitecturas opuestas sobre el dato más sensible que produce un tribunal**.
> Eso convierte la pregunta de compra en una sola: *¿sale el audio de la institución?* Y es
> precisamente la pregunta que un stack **MIT/Apache autoalojado** contesta sin negociación
> contractual. **No hay que vender AI: hay que vender el lugar donde se ejecuta.**

### Lo comercial del plano, y por qué no es la vertical a customizar

Los sistemas de grabación y transcripción de sala que dominan el mercado —**JAVS**, **For The
Record**, **Verbit**— son **cerrados**: no hay capa que extender ni API abierta que envolver. La
mayoría de las cifras públicas de este plano **provienen de sus blogs**, y se marcan como fuente de
parte en `intel/market.md`.

### El stack permisivo equivalente, ensamblable hoy (todo verificado en `repos/foundations.md`)

| Función de la plataforma cerrada | Sustituto permisivo | Licencia |
|---|---|---|
| Captura y servidor de sala | [hwdsl2/scribecrate](https://github.com/hwdsl2/scribecrate) · [ahmetoner/whisper-asr-webservice](https://github.com/ahmetoner/whisper-asr-webservice) | MIT |
| Transcripción en vivo | [QuentinFuxa/WhisperLiveKit](https://github.com/QuentinFuxa/WhisperLiveKit) · [collabora/WhisperLive](https://github.com/collabora/WhisperLive) | Apache-2.0 · MIT |
| Motor offline embarcado | [k2-fsa/sherpa-onnx](https://github.com/k2-fsa/sherpa-onnx) · [ggml-org/whisper.cpp](https://github.com/ggml-org/whisper.cpp) | Apache-2.0 · MIT |
| Atribución de locutor | [pyannote/pyannote-audio](https://github.com/pyannote/pyannote-audio) · [BUTSpeechFIT/DiariZen](https://github.com/BUTSpeechFIT/DiariZen) | MIT |
| Anclaje al segundo | [m-bain/whisperX](https://github.com/m-bain/whisperX) · [MahmoudAshraf97/ctc-forced-aligner](https://github.com/MahmoudAshraf97/ctc-forced-aligner) | BSD-2-Clause |
| **Informe de exactitud** (nadie lo vende) | [revdotcom/fstalign](https://github.com/revdotcom/fstalign) · [jitsi/jiwer](https://github.com/jitsi/jiwer) · [pyannote/pyannote-metrics](https://github.com/pyannote/pyannote-metrics) | Apache-2.0 · MIT |
| Anonimización del acta | [data-privacy-stack/presidio](https://github.com/data-privacy-stack/presidio) | MIT |
| Migración sin tocar clientes | [speaches-ai/speaches](https://github.com/speaches-ai/speaches) | MIT |

### 🔴 El hueco de la vertical, delimitado

**Lo que ninguna pieza de la tabla hace: emitir el acta certificable.** Falta el paginador
determinista (25 líneas por página, numeración consecutiva, índice `página:línea`), la plantilla
procesal de cada foro y el gate de certificación humana. No hay implementación permisiva de `PTX`
ni de `LEF` (ver `T31` en `repos/trending.md`). **Es código a escribir y es pequeño** — y es lo
único que separa «texto con timestamps» de «documento que un juzgado acepta».

## 🆕 PASE 12 (2026-11-25) — la vertical de la **cartera de PI**: la plataforma existe, es de abogados de patentes, y es GPL

Hueco cerrado a medias, y la mitad que no se cierra es la que importa para un entregable comercial.

### Las plataformas reales de este plano — verificadas 2026-11-25

| Plataforma | Licencia (leída) | Stack | Qué cubre | ★ | Último commit |
|---|---|---|---|---|---|
| [jjdejong/phpip](https://github.com/jjdejong/phpip) | **GPL-3.0 (35.131 B)** | Laravel + MySQL + Apache | **El «Odoo» de la PI.** Gestor de cartera y *docketing* de patentes y marcas, con **renovaciones** e integración **EPO OPS**. Escrito por agentes de la propiedad industrial en ejercicio, liberado porque «no tenemos recursos para vender y mantener nuestro software». 29 forks | 55 | 2026-09-25 |
| [ip-tools/patzilla](https://github.com/ip-tools/patzilla) | **AGPL-3.0 (34.520 B)** | Python | Plataforma modular de **investigación** de información de patentes y espacio de trabajo documental. 529 refs, commit de ayer. La más viva del plano | 127 | 2026-11-24 |
| [ip-tools/minesoft-patbase-client](https://github.com/ip-tools/minesoft-patbase-client) | AGPL-3.0 | Python | Cliente de la API de **Minesoft PatBase** (base comercial). ⚠️ Sin commits desde 2018-06-12 | 6 | 2018-06-12 |

⚠️ **Aviso de licencia, y aquí es el eje de la decisión, no una nota al pie.** Las tres plataformas
verticales de este plano son **copyleft fuerte**, y dos de ellas AGPL. `phpIP` resuelve de fábrica
exactamente lo que el pase midió como vacío —el calendario de renovaciones— y precisamente por eso
es la trampa: adoptarlo como base del producto arrastra GPL-3.0 al entregable. **Se despliega como
sistema de registro del cliente y se lee como especificación; no se forkea para construir producto
encima.**

### 🔑 `T-P12-3` — la matriz `T28` se confirma por **cuarta vez**, en un plano nuevo y sin una sola excepción

La matriz del pase 8 decía: se pueden tener dos de tres propiedades —específico del sector, maduro,
permisivo— nunca las tres. Este plano la reproduce con precisión incómoda:

| Combinación | Qué hay en el plano de PI | Medición |
|---|---|---|
| **específico + maduro** ⇒ **copyleft** | `phpip` GPL-3.0 (55★, 2017), `patzilla` AGPL-3.0 (127★, 2017), `minesoft-patbase-client` AGPL-3.0 | 3 de 3 |
| **permisivo + maduro** ⇒ **genérico** | `python-epo-ops-client` Apache-2.0 (197★, 2014), `PatentsView-API` BSD-2 (19★, 2014), `pqai` MIT (140★, 2020) | Mueven bytes; **ninguno sabe qué es un plazo de renovación** |
| **permisivo + específico** ⇒ **0★ y semanas de vida** | `veered-org/pendant-patent-docketing` (MIT, **0★**, creado 2026-10-15), `Enterprise-DNA-OS/ip-docketing-for-claude-code` (MIT, 0★, 2026-10-18), toda la organización `patent-dev` (2–18★, creada 2025-10/2026-03) | 3 de 3 |

Cuarta industria-plano consecutiva en que se cumple. **Y la consecuencia de arquitectura es la misma
que en el plano de la factura:** la cartera de PI **se construye** poniendo semántica de PI (código
*kind*, familia, plazo, anualidad, clase de Niza) sobre espinazo genérico permisivo; **no** se forkea
la plataforma copyleft que ya la tiene.

### Cómo customizar con AI esta capa — y dónde NO poner el modelo

- **El modelo no calcula plazos.** Una anualidad olvidada abandona la patente de forma irreversible.
  Toda aritmética de fechas es determinista, reproducible y versionada (ver `P45`).
- **El modelo no decide inventoría.** USPTO (guía revisada **2025-11-28**) y las oficinas de LATAM
  exigen **persona natural**; el modelo redacta, la persona firma y consta como inventora.
- **Dónde sí:** redacción de memoria y reivindicaciones (APAC ya lo tiene resuelto bajo MIT),
  clasificación CPC/IPC propuesta, cribado de estado de la técnica, y traducción de la prosa de un
  dictamen de oficina a tareas con fecha.

---

## 🆕 PASE 13 (2026-11-25) — la vertical de **admisión y cumplimiento del despacho**: plataformas reales, y la más popular está archivada

Patrón «Odoo» aplicado a este plano: **sistemas reales y personalizables**, no librerías. Lo que
cambia respecto de los planos jurídicos anteriores es que aquí **sí hay producto permisivo vivo**,
porque viene del mundo del cumplimiento financiero, no del despacho.

| Plataforma | Licencia (leída) | ★ | `pushed_at` | Qué es, y para qué sirve encima |
|---|---|---|---|---|
| [tazama-lf/case-management-system](https://github.com/tazama-lf/case-management-system) | Apache-2.0 (11.357 B) | 12 | 2026-11-24 | **Tazama, proyecto de la Linux Foundation**: sistema de gestión de casos e investigación para monitorización transaccional en tiempo real. Gobernanza de fundación ⇒ la licencia no cambia de dueño. **La base recomendada para la cola de revisión humana** |
| [opensource-finance/osprey](https://github.com/opensource-finance/osprey) | Apache-2.0 (11.254 B) | 4 | 2026-11-24 | Motor de monitorización autoalojado con reglas en **CEL** (Common Expression Language) y **12 reglas de arranque inspiradas en FATF**. CEL es declarativo y auditable: una regla se lee en una línea y se versiona en git |
| [StephenAbbott/opencheck](https://github.com/StephenAbbott/opencheck) | MIT (1.262 B) | 26 | 2026-11-25 | Aplicación completa de debida diligencia (backend con despacho *cache-first* + Docker). **La plataforma de admisión de este plano**, y la única que habla CUIT/RUC/CNPJ/NIT de serie |
| [kamlon10/Sanctions-Screening-Public-Project](https://github.com/kamlon10/Sanctions-Screening-Public-Project) | MIT (1.073 B) | 0 | 2025-08-16 | **Cribado de sanciones 100% local**: descarga y consolida OFAC + ONU + UE + Reino Unido en un SQLite, búsqueda difusa (`TheFuzz`), filtros por fecha de nacimiento, nacionalidad y documento, umbral de sensibilidad ajustable, export CSV. **Interfaz en 7 idiomas, español incluido, con soporte RTL** |
| [itsmrgeoffrey/FMS](https://github.com/itsmrgeoffrey/FMS) | Apache-2.0 (11.358 B) | 3 | 2026-11-01 | Monitorización + puntuación de riesgo AML con gestión de casos y **rastro de auditoría** por estados (abierto, en revisión, confirmado, descartado, escalado) |
| [priyankapriyanka3/aml-transaction-monitoring](https://github.com/priyankapriyanka3/aml-transaction-monitoring) | Apache-2.0 (11.357 B) | 0 | 2026-11-23 | Alertas basadas en riesgo, flujos de decisión del oficial de cumplimiento, reglas configurables y **seguimiento de auditoría inmutable** |
| [jube-home/aml-fraud-transaction-monitoring](https://github.com/jube-home/aml-fraud-transaction-monitoring) | **AGPL-3.0** | 116 | 2026-11-18 | **Jube.** El producto más maduro de la categoría y el más estrellado que sigue vivo. **AGPL-3.0: inservible como entregable comercial cerrado**, excelente como referencia de arquitectura |

### 🪦 La plataforma más popular del plano está **archivada**

| Plataforma | Licencia (leída) | ★ / forks | Estado medido |
|---|---|---|---|
| [ballerine-io/ballerine](https://github.com/ballerine-io/ballerine) | **COMPUESTA** (5.552 B, varias licencias por obra) | 2.455 / 319 | 🪦 `archived: true`, último push 2026-11-19 |

Era el orquestador **KYC/KYB** open source de referencia: panel de gestión de casos, flujos de
aprobación manual y revisiones KYC/KYB. Su propio `LICENSE` abre reconociendo que *«el monorepo usa
múltiples licencias; la licencia de una obra concreta se define con las siguientes reglas
priorizadas»* — es decir, **la licencia depende del subdirectorio**, y encima el repo ya no se
mantiene. Es simultáneamente el activo con más estrellas del plano y el menos utilizable.

**Lo que esto significa para un engagement**: no existe hoy un orquestador de onboarding permisivo,
vivo y mantenido. Hay **librerías excelentes** (la pila MIT de OpenSanctions), **motores de reglas
permisivos y vivos** (Osprey, Tazama) y **una aplicación de debida diligencia permisiva y viva**
(`opencheck`). El orquestador es lo que se construye; el resto se adopta.

### 🚧 El hueco de este plano, medido y nombrado: **no hay muro ético permisivo**

Censo en los ocho ficheros antes de este pase y búsqueda específica después:
`ethics wall` **0** · `information barrier` **0** · `muralla china` **0**.

La **separación de información** entre equipos del mismo despacho que actúan para partes
enfrentadas no es una buena práctica: es el mecanismo que permite aceptar un asunto con conflicto
consentido sin incumplir el deber de confidencialidad. No apareció **ningún** activo open source
—ni permisivo ni copyleft— que implemente barreras de información sobre un repositorio documental.

Y es el hueco más cercano a lo que Globant ya construye: **control de acceso por asunto sobre un
gestor documental** es ingeniería de permisos corriente, no AI. Se registra como hueco explícito y
**como la vía de entrada más barata del plano**, no como una carencia del catálogo.

### 🗑️ Descartado en esta capa, con la medición

- **`AnChainAI/aml-mcp`** (AGPL-3.0, 3★, dormido desde 2025-09-04): copyleft fuerte **y** requiere
  cuenta de API de pago. Dos bloqueos independientes.
- **`velbon/aml-fraud-transaction-monitoring`** (AGPL-3.0, 34.522 B leídos): es un **fork de Jube**.
  Se prefiere el original `jube-home`, que está vivo. Caso de canal interesante: ver
  `repos/trending.md` → estado de canales.
- **`Clayton0818/Legal-intake-engine`**: **renombrado**, no muerto. Ver `repos/trending.md`.

---

## 🆕 PASE 14 (2026-11-25) — la vertical del **tribunal**: CCD es «el Odoo» de la gestión de expedientes

Las 13 pasadas anteriores buscaron la plataforma vertical **del despacho** (practice management,
facturación, e-discovery, legislación). Este pase encuentra la del **otro lado del mostrador**: el
sistema con el que el tribunal tramita. Y existe, es MIT, y está en producción en los tribunales
de Inglaterra y Gales.

### Plataforma de partida, verificada 2026-11-25 (doble canal)

| Plataforma | Repos núcleo | Licencia (leída) | Qué es | Personalizable |
|---|---|---|---|---|
| **CCD — Core Case Data** (HMCTS) | [`ccd-data-store-api`](https://github.com/hmcts/ccd-data-store-api) · [`ccd-definition-store-api`](https://github.com/hmcts/ccd-definition-store-api) · [`ccd-case-ui-toolkit`](https://github.com/hmcts/ccd-case-ui-toolkit) · [`rse-cft-lib`](https://github.com/hmcts/rse-cft-lib) · [`ccd-docker`](https://github.com/hmcts/ccd-docker) | **MIT** (1.104 / 1.104 / 1.104 / 1.104 / 1.138 B) | Gestor de expedientes **genérico y multi-jurisdicción**: estados, eventos, roles, transiciones y UI **declarados como definición**, no programados. 11 jurisdicciones reales encima en la misma organización. | ✅ Alta — la jurisdicción *es* configuración |

**Por qué es «la vía Odoo» y no una referencia más:** igual que Odoo separa núcleo ERP de módulos
verticales, CCD separa **motor** de **definición de jurisdicción**. Un procedimiento nuevo
—extranjería en otro país, un tribunal arbitral, una comisión administrativa— se expresa como
definición, no como desarrollo a medida. La diferencia frente a Odoo es la procedencia: **el que
lo mantiene tramita con él**, con commits de hoy y 1.827 repos en la organización.

### ⚠️ Lectura de licencia de esta vertical — y es la **tercera** clase de hueco que encuentra esta KB

| Clase de hueco | Dónde se encontró | Qué queda bloqueado |
|---|---|---|
| Código MIT / **datos** CC-BY-NC | Pase 13 (OpenSanctions) | El corpus |
| Licencia por **tag**, no por repo | Pase 12 (`G-L14`/`P13`) | La versión que se fija |
| 🆕 **Motor licenciado / configuración NO licenciada** | **Este pase (CCD)** | **El procedimiento** |

`ia-ccd-definitions`, `finrem-ccd-definitions` y `div-ccd-definitions` **no tienen fichero de
licencia** (404 en los seis nombres probados, corroborado por el canal de API). `prl-ccd-definitions`
sí (MIT, 1.086 B). Es decir: **se puede reutilizar el motor y no se puede reutilizar el
procedimiento de las tres jurisdicciones más valiosas.**

### Cómo customizar con AI esta capa — y dónde NO poner el modelo

| Capa | Qué poner | Por qué |
|---|---|---|
| Estado del expediente | **CCD, nunca el LLM** | El estado procesal es el sistema de registro. Un modelo no puede ser la fuente de verdad de en qué fase está un procedimiento judicial. |
| Definición de jurisdicción | Configuración revisada por jurista | Es el procedimiento. Generarla con un LLM sin revisión es generar norma procesal. |
| Admisión / formulario guiado | `docassemble` + `AssemblyLine` (MIT, ya en esta KB) delante de CCD | El documento sale de plantilla determinista: patrón defendible ante regulador (tesis de `repos/foundations.md`). |
| Elegibilidad (justicia gratuita) | [`laa-check-client-qualifies`](https://github.com/ministryofjustice/laa-check-client-qualifies) (MIT) | *Rules as code* ya escrito por quien concede la ayuda. Un LLM aquí sólo añade riesgo. |
| Redacción y resumen | LLM **con cita verificable** (`P10`) | Única capa donde la generación aporta y el error es recuperable. |
| PII | `presidio` (MIT) antes de cualquier salida | Expediente judicial = datos especialmente protegidos. |
| Audio de vista | [`darts-api`](https://github.com/hmcts/darts-api) (MIT) como custodia + STT del pase 11 | La custodia del audio es prueba; la transcripción es derivada. |

### 🔴 Lo que NO existe en esta vertical, y se consultó

- **Ningún equivalente estatal medido en Norteamérica, APAC ni LATAM** (ver `intel/market.md`).
  `org:uscourts` → `total_count: 0`; `org:justice-canada`, `org:ecourts-india` → **422** (no
  existen); `org:GovTechSG` con `legal OR court` → **0 indexados**.
- **ODR / mediación / arbitraje institucional**: sin plataforma open source utilizable. Lo único
  serio es [`kleros/kleros-v2`](https://github.com/kleros/kleros-v2) (MIT, ★83, rama **`dev`**), y
  es arbitraje **descentralizado**, que resuelve un problema distinto al de una cámara arbitral.
- **Notarización / apostilla**: el término colisiona por completo con la notarización de binarios
  macOS (`G-L22`). Lo único institucional,
  [`UKForeignOffice/verify-apostille-service`](https://github.com/UKForeignOffice/verify-apostille-service),
  **no tiene licencia**.

## 🆕 PASE 15 (2026-11-28) — la vertical de la **tenencia de la tierra**: las dos plataformas existen, y **ninguna de las dos es proponible**

Este fichero existe para nombrar «el Odoo» de cada plano. En el plano del registro de la propiedad
hay exactamente **dos** plataformas institucionales, y el resultado honesto es que **las dos están
descartadas, por motivos distintos y los dos medidos**.

| Plataforma | Licencia (leída) | URL | Estado medido | Veredicto |
|------------|------------------|-----|----------------|-----------|
| **Cadasta Platform** | **AGPL-3.0** ⚠️ (34.519 B) | [Cadasta/cadasta-platform](https://github.com/Cadasta/cadasta-platform) | Vivo el repo, **último commit 2020-05-24** (≈6,5 años). 54★. La org tiene 31 repos y **todo el satélite es AGPL/GPL y está igual de dormido** (`django-tutelary` 2022, `django-buckets` 2021, `cadasta-qgis-plugin` 2020). | 🔴 **Descartada dos veces**: copyleft de red **y** abandono. No es «AGPL pero mantenida», que sería una conversación de licencia; es AGPL **y** muerta. |
| **FAO SOLA / Open Tenure** | **SIN FICHERO DE LICENCIA** | [OpenTenure](https://github.com/OpenTenure) (15 repos) | `OpenTenure/docker`, `database`, `ot-android`, `ot-ios`, `ot-releases`: **ningún fichero de licencia** (probados 6 nombres sobre `/HEAD/`). El **único** repo con licencia de la organización es `OpenTenure/docs` — **BSD-3-Clause (1.517 B)**, es decir, **la documentación está licenciada y el código no**. | 🔴 **Descartada por `T36`**: *publicar ≠ licenciar*. Lo publica la **FAO**, lo que lo hace tentador y no lo hace usable. |

> 🔴 **`T36` en su forma más pura de toda esta KB.** El pase 14 encontró el patrón «motor MIT /
> configuración sin licencia» en HMCTS. Aquí es peor y más irónico: **en la suite de la FAO para
> administración de tierras, lo único con licencia es el manual.** Un organismo multilateral publica
> el código de registro de tenencia de 15 repos y no le pone licencia a ninguno. Sin permiso expreso
> no hay base presupuestable: ni *fork*, ni derivado, ni despliegue para un cliente.
>
> 📌 Contexto que refuerza el descarte y **no** sustituye a la medición: una revisión independiente
> encargada por la propia FAO (informe de **diciembre de 2018**) ya reportaba que el desarrollo de
> **SOLA Registry** estaba detenido y que sólo seguía vivo Open Tenure / Community Server. Ocho años
> después, la medición de hoy es consistente con aquello.

### 🟢 Lo que sí entra por este plano, y cierra un hueco que estaba a cero

| Plataforma | Licencia (leída) | URL | Stack | Caso de uso | ★ |
|------------|------------------|-----|-------|-------------|---|
| **GlobaLeaks** | **AGPL-3.0** ⚠️ (41.172 B) | [globaleaks/globaleaks-whistleblowing-software](https://github.com/globaleaks/globaleaks-whistleblowing-software) | Python + Tor/HTTPS, self-hosted | **Canal de denuncias (*whistleblowing*) seguro y anónimo.** Es el estándar de facto del sector y el que usan medios y organismos públicos. Cubre la obligación de **canal interno de denuncia** de la Directiva (UE) 2019/1937. **Vivo: commit 2026-11-27.** | **1.530** |

> `whistleblow` y `denuncia` daban **0 menciones** en los 9 ficheros antes de hoy, y es un hueco que
> importa: el canal de denuncias es una **obligación legal con titular identificable** en la UE, no
> una buena práctica. ⚠️ **AGPL-3.0**: sirve perfectamente **desplegado para el cliente** (que es
> como se usa esta pieza), y **no** se empotra en un producto cerrado. La distinción es la de siempre
> en este fichero: *desplegar* una plataforma AGPL para un cliente es legítimo; *vender* un derivado
> cerrado de ella, no.
>
> ⚠️ **Descarte LATAM con motivo, no por silencio:**
> [`DadosAbertosDeFeira/laia`](https://github.com/DadosAbertosDeFeira/laia) (MIT, 1.079 B, 9★) —
> datos municipales de Feira de Santana (Brasil) — está **archivado** (`archived: true`). Se mide y
> se descarta; un repo archivado no es una plataforma de partida.

---

## 🆕 2026-11-29 (pase 16) — Verticales del plano penal: **la plataforma que gestiona a la persona privada de libertad no existe en abierto**

Lo que se buscó y **no** se encontró, dicho antes de la tabla para que el hueco no se lea como
cobertura: **gestión penitenciaria open source**. La consulta `prison management open source`
devolvió **cero resultados** y `jail management system` devolvió el gestor de contenedores de
FreeBSD (**`BastilleBSD/bastille`, 1.115★** — trampa de homónimo). Los sistemas reales del plano
—**SISDEPEN** y **SISTAC** en Brasil, **CODIS** y **NIBIN** en EE. UU.— son **estatales y cerrados**:
publican manuales de *web service* y paneles, **no código ni API pública localizable**.

**Para un engagement esto define la frontera:** en el plano penal la vertical abierta **no es el
sistema de custodia, es el expediente y el formulario**. Ahí sí hay plataformas maduras.

| Plataforma | Repo | Licencia (leída) | Qué es | Cómo se le pone AI encima | Stars |
|------------|------|------------------|--------|---------------------------|-------|
| **Recidiviz Platform** | [Recidiviz/pulse-data](https://github.com/Recidiviz/pulse-data) | GPL-3.0 (35.149 B) | La única plataforma de datos correccionales abierta y viva: normaliza los sistemas de cada estado en un esquema común. | Capa de métricas y alertas sobre el esquema estándar (elegibilidad a libertad condicional, vencimientos). **Copyleft: se despliega como sistema, no se embebe.** | 48 |
| **docassemble** | [jhpyle/docassemble](https://github.com/jhpyle/docassemble) | MIT | Entrevistas guiadas que generan documentos judiciales. **La plataforma de *access to justice* por defecto en el mundo.** Ya estaba en esta KB; aquí se re-mide. | El LLM **redacta la entrevista**, no la respuesta: el formulario sigue siendo determinista y citable. Es el patrón que evita alucinar en un escrito. | **1.019** |
| **Assembly Line** | [SuffolkLITLab/docassemble-AssemblyLine](https://github.com/SuffolkLITLab/docassemble-AssemblyLine) | MIT | Librería de formularios judiciales lista para producción sobre docassemble (Suffolk LIT Lab). | Catálogo de formularios penales de auto-representación (cancelación, exención de tasas) con validación previa al envío. | 75 |
| **ArkCase CE** | [ArkCase/ArkCase](https://github.com/ArkCase/ArkCase) | **LGPL-3.0** | Gestión de expedientes para gobierno (FOIA, quejas, investigaciones). **FedRAMP autorizado** en su versión comercial. | Triaje y clasificación de expedientes de investigación. ⚠️ **El repo principal no recibe commits desde 2024-07-18** mientras `ark_helm_charts` sí (2026-11-28): **el producto vive, el núcleo publicado está quieto.** ⚠️ LGPL ≠ Apache: enlazar sí, derivar no. | 75 |
| **CourtListener / RECAP** | [freelawproject/courtlistener](https://github.com/freelawproject/courtlistener) | **AGPL-3.0-only** (35.140 B) | +10 M de resoluciones y el *docket* federal de EE. UU. | Búsqueda de caso análogo **con cita verificable** — el antídoto exacto contra la cita inventada que Indiana Trial Rule 11 sanciona desde el 1-ago-2026. ⚠️ **AGPL: si se expone como servicio, el servicio se contagia.** | **1.080** |
| **OpenOversight** | [lucyparsons/OpenOversight](https://github.com/lucyparsons/OpenOversight) | GPL-3.0 (35.141 B) | Registro de agentes de policía sobre datos públicos y FOIA, rama **`develop`**. | Extracción de identidades y actas desde documentos FOIA escaneados. | **260** |

### Lo cerrado, nombrado, porque decide el encuadre comercial

- **COMPAS** (Equivant) — la puntuación de reincidencia más litigada del mundo: **propietaria**.
  Por eso ProPublica tuvo que **reconstruirla desde una petición de registros públicos**.
- **STRmix** — el software de genotipado probabilístico **dominante en los laboratorios forenses de
  EE. UU.**: propietario. Las alternativas abiertas (**Lab Retriever**, **GPMDNA**) son académicas y
  sin repositorio localizable.
- **JusticeText** — análisis de vídeo de cámara corporal para la defensa, ~**65 oficinas de
  defensoría pública** según Thomson Reuters: propietario.
- **Axon Draft One** — redacción de informes policiales desde el audio de la cámara: propietario, y
  con informe crítico de la ACLU (dic-2024) porque **no permite distinguir qué parte del informe la
  escribió la máquina**.

⇒ **El patrón de la capa: lo que decide sobre una persona es cerrado; lo que la defiende o la borra
del registro es abierto y permisivo.** Esa frase es el mapa de oportunidad del plano.

## 🆕 Pase 17 (2026-11-29) — operaciones de privacidad: **la vertical abierta es la EIPD del regulador y el catálogo**, no la plataforma

Novena confirmación del patrón que esta KB viene midiendo plano por plano, ahora en privacidad:
**no existe una plataforma abierta viva de operaciones de privacidad**. La que existía —`ethyca/fides`,
Apache-2.0, 484★, orquestación de DSAR + inventario + consentimiento— **está archivada desde el
2026-08-28**, y la organización que la publicaba sustituyó el producto por SDK móviles con **EULA
propietaria** (detalle y medición en `repos/trending.md`, pase 17). No es que la vertical no se haya
abierto nunca: **se abrió, se usó y se retiró dentro de 2026**.

Lo que queda en pie, y sirve, son dos cosas distintas:

### 1. La herramienta oficial del regulador como formato de entregable

[`LINCnil/pia`](https://github.com/LINCnil/pia) + [`LINCnil/pia-back`](https://github.com/LINCnil/pia-back)
(**GPL-3.0**, 299★ y 175★, commits del 2026-11-26 y 2026-11-27) es la aplicación de evaluación de
impacto de la **CNIL**. Su valor para un encargo no es el código: es que **el entregable tiene la
forma que la autoridad publica**. Una EIPD entregada en la estructura de la herramienta del regulador
es más difícil de rechazar que una plantilla de consultora.

**Restricción que decide el modelo de negocio, y va delante:** es **copyleft**. Se despliega, se
configura y se usa; **no se deriva un producto propietario de ella**. Si el cliente quiere producto
cerrado, la EIPD se construye aparte y la herramienta de la CNIL queda como *referencia de formato*.

### 2. El catálogo de datos como sustrato del registro del art. 30

El RoPA no es un documento, es una consulta sobre un inventario. La vertical abierta que lo soporta
es el catálogo: [`open-metadata/OpenMetadata`](https://github.com/open-metadata/OpenMetadata)
(Apache-2.0, **15.907★**, push 2026-11-29) con auto-clasificación de PII nativa, o
[`datahub-project/datahub`](https://github.com/datahub-project/datahub) (Apache-2.0, 13.037★) con
Presidio inyectando etiquetas por API. **Es el equivalente estructural de Odoo en este plano:**
sistema real, mantenido, permisivo y personalizable, que resuelve el 80 % del inventario y deja el
20 % jurídico (base de licitud, plazo de conservación, destinatarios) como la capa que se construye.

### 3. Consentimiento: la única sub-capa con producto abierto, vivo y con adopción

| Plataforma | Rama | Licencia (leída, bytes) | Descripción | Stars | Último commit |
|-----------|------|------------------------|-------------|-------|---------------|
| [cavi-au/Consent-O-Matic](https://github.com/cavi-au/Consent-O-Matic) | `master` | **MIT (1.186 B)** — leída, la API decía `NOASSERTION` | Extensión que **responde automáticamente** a los diálogos de consentimiento. Universidad de Aarhus (CAVI). Es el lado del *titular*, no del responsable: útil como banco de pruebas adversarial de un banner propio. | **4.347** | 2026-02-07 |
| [c15t/c15t](https://github.com/c15t/c15t) | **`canary`** | Apache-2.0 (11.358 B) | CMP para React, Next.js, Vue y JS con Google Consent Mode v2, IAB TCF 2.4 y GPP. **El más activo de la sub-capa.** Ojo a la rama por defecto: `canary`. | **2.050** | 2026-11-26 |
| [kiprotect/klaro](https://github.com/kiprotect/klaro) | `master` | **BSD-3-Clause (1.658 B)** — leída, la API decía `NOASSERTION` | Gestor de consentimiento clásico y el más citado del ecosistema. **Quieto desde 2025-03-27**: adopción alta, mantenimiento detenido. | **1.526** | 2025-03-27 |
| [conzent-net/oci](https://github.com/conzent-net/oci) | main | Apache-2.0 (11.341 B) | Núcleo abierto de un CMP comercial: banner, escaneo de cookies, registro de consentimiento, TCF v2.4, Consent Mode v2, autoalojable con una orden. Nuevo y sin adopción (9★), pero es el único con arquitectura de servidor. | **9** | 2026-11-26 |

**Advertencia transversal de la sub-capa, y no es menor:** ninguno de estos proyectos trae un **CMP ID
registrado en IAB Europe**. Para operar bajo TCF hay que registrar el CMP propio. El software es
adoptable; **la condición de operador del marco no se hereda del software**, y confundir ambas cosas
es exactamente el tipo de supuesto que revienta en auditoría.

### 4. El registro del art. 30 como producto: medido y esencialmente vacío

| Repo | Licencia (leída) | Stars | Estado |
|------|------------------|-------|--------|
| [Safran/RoPA](https://github.com/Safran/RoPA) | GPL-3.0 | 33 | Registro web construido sobre las preguntas de la CNIL. **Muerto desde 2018-12-14.** |
| [adulau/ropa-registry](https://github.com/adulau/ropa-registry) | AGPL-3.0 | 3 | Creado 2026-10-07. Autor de prestigio en la comunidad de seguridad; aún así, 3★ y copyleft fuerte. |
| [nicfab/ropa30](https://github.com/nicfab/ropa30) | AGPL-3.0 | 1 | PWA local para el registro del art. 30 con módulo ligero de EIPD. |
| [BhavyaYadav1234/ropa-platform](https://github.com/BhavyaYadav1234/ropa-platform) | MIT (1.068 B) | 0 | RoPA + EIPD multi-inquilino orientado a la **DPDP india** e ISO/IEC 27701. Único MIT de la sub-capa. |
| [RINDOGATAN/dpocentral](https://github.com/RINDOGATAN/dpocentral) | **AGPL-3.0 (35.329 B)** — leída, la API decía `NOASSERTION` | 0 | Gestión de programa de privacidad: inventario RoPA, plantillas de EIPD, DSAR y brechas. El alcance funcional más completo del grupo y la licencia más restrictiva. |

**Suma de la sub-capa del art. 30: 37 estrellas**, el único proyecto permisivo tiene 0 y el único con
tracción histórica murió en 2018. **El registro de actividades de tratamiento no tiene producto
abierto adoptable**, y por eso el camino es el catálogo del punto 2 y no un «RoPA open source».

---

## 🆕 Pase 18 (2026-11-30) — verticales fiscales: **el Access Point canónico no es adoptable y el permisivo sí**

### 1. La decisión de Access Point Peppol, y es la más consecuente del plano

| Plataforma | Licencia real (verificada) | ★ | Push | Veredicto |
|---|---|---|---|---|
| [OxalisCommunity/oxalis](https://github.com/OxalisCommunity/oxalis) | 🔴 **Sin fichero LICENSE en ninguna de 9 rutas.** `pom.xml` `<licenses>` declara **DOS** (LGPL-3.0 **y** EUPL v1.1); `COPYRIGHT` (799 B) declara **solo EUPL v1.1 «o posteriores»**, por referencia a una URL. API: `NOASSERTION` | 150 | 2026-04-16 | ⛔ **NO adoptable como permisivo.** Ninguna de las dos licencias declaradas lo es. Ver **T38** |
| [phax/phoss-ap](https://github.com/phax/phoss-ap) | **Apache-2.0** (11.357 B / `c71d239df917`, dígest canónico) | 61 | 2026-11-29 | ✅ **La elección.** Permisiva, autocontenida, con push de ayer |
| [recommand/recommand-peppol](https://github.com/recommand/recommand-peppol) | AGPL-3.0 | 44 | 2026-11-27 | ⚠️ Copyleft de red. API para enviar y recibir con validación |

**Lo que hace esto digno de una decisión de arquitectura y no de una nota al pie:** Oxalis **lo
escribió un Estado** —Difi, la agencia noruega de gestión pública y egobierno, 2010-2020— y hoy lo
mantiene Norstella Oxalis Community. Es el artefacto que cualquier búsqueda de «Peppol access point
open source» devuelve primero, tiene el doble de estrellas que la alternativa permisiva, y **es el
único del plano cuya licencia una máquina no puede determinar**. La alternativa correcta tiene
**61★ y se publicó esta semana**: otra vez *las estrellas coronan lo que no se puede usar*.

### 2. ERP y localización fiscal: la vertical real es el **módulo de país**, no el ERP

No existe —ni tiene sentido que exista— un «ERP fiscal open source» global: la obligación es
nacional. Lo que existe, y es lo adoptable, es la capa de localización sobre un ERP permisivo o
copyleft ya establecido.

| Plataforma / módulo | Licencia | ★ | Push | Jurisdicción y función |
|---|---|---|---|---|
| [ERPGulf/myinvois](https://github.com/ERPGulf/myinvois) | MIT (1.069 B) | 32 | 2026-10-26 | Malasia (MyInvois) **sobre ERPNext** |
| [Solede-SA/italian_invoice](https://github.com/Solede-SA/italian_invoice) | ⚠️ `NOASSERTION` | 8 | 2026-11-29 | Italia (FatturaPA v1.2 / SdI) **sobre ERPNext** |
| [InPoint-Automation/Dolibarr-KSeF-Module](https://github.com/InPoint-Automation/Dolibarr-KSeF-Module) | AGPL-3.0 | 16 | 2026-11-22 | Polonia (KSeF, FA(3)) **sobre Dolibarr** |
| [invopop/gobl.it.sdi](https://github.com/invopop/gobl.it.sdi) | Apache-2.0 | 7 | 2026-11-20 | Italia: conversión GOBL → FatturaPA. La pieza **permisiva** de la capa italiana |
| [invoicerr-app/invoicerr](https://github.com/invoicerr-app/invoicerr) | AGPL-3.0 | 736 | 2026-11-30 | Facturación para autónomos. El más estrellado del vecindario y **copyleft de red** |

**Patrón de la tabla, y es el mismo que el pase 14 encontró en los tribunales:** el ERP tiene
licencia clara y el **módulo de país** es donde aparece el `NOASSERTION` o el AGPL. La localización
fiscal es trabajo de integrador, no producto de catálogo.

### 3. «Legislación como código»: la familia OpenFisca, y el defecto está en el contenido jurídico

| Repo | Licencia | ★ | Push | Qué contiene |
|---|---|---|---|---|
| [openfisca/openfisca-core](https://github.com/openfisca/openfisca-core) | **AGPL-3.0** (34.523 B / `8486a10c4393`) | 252 | 2026-11-28 | El **motor**. Copyleft de red |
| [openfisca/openfisca-france](https://github.com/openfisca/openfisca-france) | 🔴 **SIN FICHERO DE LICENCIA** | **320** | 2026-11-25 | **El sistema fiscal y de prestaciones francés.** El repo más estrellado de la familia es el que **no concede nada** |
| [BetterRules/openfisca-aotearoa](https://github.com/BetterRules/openfisca-aotearoa) | AGPL-3.0 | 45 | 2025-03-13 | Legislación de Nueva Zelanda como código |
| [project-inclusive/OpenFisca-Japan](https://github.com/project-inclusive/OpenFisca-Japan) | AGPL-3.0 | 39 | 2026-11-23 | Prestaciones japonesas |
| [openfisca/openfisca-tunisia](https://github.com/openfisca/openfisca-tunisia) | 🔴 **SIN LICENCIA** | 25 | 2026-11-27 | Sistema fiscal tunecino |

**Ver T46:** motor copyleft, **reglas del país sin licencia**. Es la tercera clase de brecha que esta
KB mide, y las tres ponen el hueco en el **contenido jurídico**, no en el código.

### 4. La vertical que **no existe**, dicho sin rellenar

- **No hay plataforma abierta de determinación de impuestos indirectos** (el tramo de Avalara /
  Vertex / Sovos). Medido en §5 de `repos/foundations.md`: todo por debajo de 3★ y sin licencia.
- **No hay plataforma abierta de precios de transferencia ni de Pillar Two.** Cero.
- **No hay nada abierto para el impuesto sobre ventas de EEUU** más allá de un dataset `NOASSERTION`
  a 3★ y una base GPL a 1★.

Tres ausencias medidas, escritas como ausencias. **La vertical adoptable de este plano es el
validador del regulador (KoSIT) y la librería de formato; la determinación se alquila.**

## 🆕 Pase 19 (2026-11-30) — verticales del plano de competencia: **la plataforma adoptable es el estate de contratación de un Estado en guerra**

La pregunta de este fichero es siempre la misma: *¿hay un sistema real, funcionando y customizable,
sobre el que poner una capa agéntica?* En este plano la respuesta se parte en dos y el corte es
nítido.

### 🟢 SÍ existe, y es grande: **OpenProcurement / Prozorro (Ucrania), Apache-2.0**

| Plataforma | Repo / Org | Licencia | Escala medida | Estado |
|---|---|---|---|---|
| **OpenProcurement** (toolkit) | [github.com/openprocurement](https://github.com/openprocurement) · [openprocurement.api](https://github.com/openprocurement/openprocurement.api) | **Apache-2.0** (11.342 B) | **248 repos** en la org; **240 Apache-2.0 / 8 sin licencia** (100 muestreados) | **117★, push 2026-11-30** |
| **Prozorro** (despliegue nacional UA) | [ProzorroUKR/openprocurement.api](https://github.com/ProzorroUKR/openprocurement.api) | Apache-2.0 (11.358 B) | Sistema de compras públicas de Ucrania | **27★, push 2026-11-30** |
| Módulos de procedimiento | `openprocurement.tender.openua` · `.openeu` · `.limited` · `.openuadefense` · `.competitivedialogue` | Apache-2.0 | 9★ / 8★ / 5★ / 0★ / 0★ | todos con push **2026-11-30** |
| Contratos y planificación | `openprocurement.contracting.api` · `openprocurement.planning.api` | Apache-2.0 | 1★ / 0★ | push 2026-11-30 |

Construido por **Quintagroup**; el mismo toolkit sostiene además **ProZorro.sale, MTender y
RIALTO**, es decir **más de un país sobre la misma base** — que es exactamente la propiedad que hace
proponible una vertical.

⚠️ **La advertencia va DELANTE, no en una nota al pie: 248 repositorios no son 248 piezas vivas.**
La distribución de `pushed_at` es **bimodal — 96 repos siguen en 2019-02-27 y once se empujaron el
2026-11-30**. Lo vivo es el núcleo; lo congelado son los paquetes modulares de la arquitectura
anterior. Decir «248 repos Apache-2.0» es cierto y engañoso; **la cifra de una propuesta es once**.

🔴 **Y el agujero de la vertical está en el sitio que decide el proyecto:** los 8 repos sin licencia
del estate **son toda la capa de presentación e interoperación, y están abandonados** — `frontend`
(2★, 2015), `public-portal` (2015), `bi` (2015), `web-renderer` (2023), `noseplugins` (2017),
`templates.registry` (2020), `openprocurement.ocds.buildout` (2018) y
**`openprocurement-ocds-mapping` (2★, SIN LICENCIA, último push 2019-03-26)**. O sea: **el motor es
adoptable, el portal y el BI no lo son, y el puente al estándar internacional tampoco.** Para un
engagement eso es una buena noticia mal disfrazada: *lo que falta es precisamente la capa que un
estudio cobra por construir*, y el motor por debajo no hay que escribirlo.

### 🔴 NO existe la vertical del otro lado: **la plataforma de la AUTORIDAD de competencia, y esta vez la causa no es el mercado**

Novena confirmación en esta KB de que no hay ERP/CRM vertical abierto donde el comprador es el
Estado — **pero con una causa nueva y específica del dominio, que es el hallazgo del pase**.

**13 organizaciones de autoridades de competencia sondeadas por `org:`: 0 repositorios
localizados.** `cmagovuk` 0, `CMAgovUK` 0; `competitionandmarkets`, `uk-cma`, `bundeskartellamt`,
`cade-gov`, `gov-cade`, `accc-gov`, `jftc`, `cci-india`, `dojgov` → 422 (no existen o no son
visibles). Los únicos no-ceros, `FTC` (18) y `usdoj` (7), son estates **genéricos de agencia**, no
antimonopolio.

**El único cribado de cárteles que un regulador llegó a distribuir está retirado y nunca fue
público.** El *Screening for Cartels* de la CMA británica (con Spend Network, v1 jul-2017, v2
oct-2017) se describe en seis fuentes secundarias con la misma frase —«available for download on
GitHub, an open source development platform»— y **ninguna menciona que hay que escribir a
`screeningforcartels@cma.gov.uk` para pedir las CREDENCIALES de GitHub**. La ficha oficial está hoy
marcada **`[Withdrawn]`**, la CMA declaró que no preveía seguir desarrollándola, y la licencia
declarada es **Open Government Licence**, que no es licencia de software OSI.

🔴 **«Está en GitHub» ≠ público ≠ open source.** Análogo a GENESYS en energy (*licencia libre +
acceso bajo solicitud ≠ base presupuestable*) pero peor: allí nadie afirmó que fuera open source;
aquí se afirmó seis veces, y lo que produjo el error fue **el nombre de la plataforma**.

**LA CAUSA, y por eso no es un defecto institucional:** un cribado de cárteles publicado **es un
manual de evasión publicado**. El organismo que detecta no puede abrir el código sin enseñar al
cartelista qué patrón evitar. De ahí que el regulador de inspección técnica (DVSA, 12/13 MIT), el de
estándares de factura (KoSIT, Apache en motor *y* configuración) y el tribunal (HMCTS, 1.827 repos
MIT) **sí** publiquen —su mandato es transparencia o interoperabilidad— y el de competencia **no**.
Y el mismo plano contiene las dos caras: **la autoridad que debe OCULTAR su cribado da 0 repos; la
autoridad que debe MOSTRAR sus licitaciones da 248 Apache-2.0.** Dos clases de organismo estatal,
un plano, posturas opuestas, y la variable es si la divulgación ayuda o destruye la función.

**Consecuencia comercial directa, y es la forma del encargo:** en el lado de la detección **no hay
nada que adoptar — se construye**, y el comprador es la autoridad o la entidad licitadora; en el
lado de los datos **se adopta todo** (motor Apache + `cardinal-rs` MIT). **La plataforma se adopta,
el cribado se construye** — décima aparición de esta forma en la flota, y la primera en que la razón
de construir es *legal-funcional* y no *ausencia de oferta*.

---

## 🆕 Pase 20 (2026-12-01) — autorización de trabajo: **la vertical que falta no es un producto, es el cálculo del deber**

**Lo que existe y se puede personalizar con IA encima** (y lo que esta KB ya tenía, dicho como tal):

| Plataforma | Licencia | Estado en esta KB | Qué cubre del plano | Qué NO cubre |
|---|---|---|---|---|
| [`jhpyle/docassemble`](https://github.com/jhpyle/docassemble) | MIT | **Ya conocida** (44 menciones) | Entrevista guiada y ensamblado de documentos: el 100 % de la admisión y del rellenado de formularios | No sabe si la persona **puede** trabajar, ni cuándo caduca el permiso |
| [`SuffolkLITLab/docassemble-AssemblyLine`](https://github.com/SuffolkLITLab/docassemble-AssemblyLine) | MIT (1.109 B `6e525ea1d363`) | **Ya conocida** (15 menciones) | De formulario en papel a entrevista guiada ejecutable; **75★, pusheado 2026-11-30** | Está orientada a formularios judiciales de EEUU, no a trámites migratorios de empleador |
| [`hmcts` / CCD](https://github.com/hmcts/ccd-data-store-api) | MIT | **Ya conocida** (pase 14, 64 menciones) | Motor de expedientes estatal, con la jurisdicción de inmigración y asilo ya modelada (`ia-*`) | El pase 14 ya midió que `hmcts/ia-ccd-definitions` **no tiene licencia**: el motor es reutilizable, **la definición de inmigración no** |
| [`alexander-tinoco/tramex-etl`](https://github.com/alexander-tinoco/tramex-etl) | MIT (1.072 B) | 🆕 Pase 20 | La operación de una agencia migratoria con auditoría | Un expediente por cliente; no determina elegibilidad |

> 🔴 **HUECO INFORMADO — no hay ERP/HRIS open source que modele la autorización de trabajo.**
> Se buscó explícitamente: `employee document expiry tracking HR` → **2 resultados**, y el único del
> dominio es [`mrilyaskhan/hr-document-expiry-alert`](https://github.com/mrilyaskhan/hr-document-expiry-alert)
> — módulo de **Odoo 18** que vigila la caducidad de Iqama/residencia/pasaporte (señal de Golfo/EMEA,
> y el **único** activo de ese ángulo en todo el plano) — **y no tiene fichero de licencia**
> (8 nombres × 2 ramas): no es entregable. `org:OCA hr employee document` → **0**. O sea:
> **la vertical de RRHH open source no conoce el permiso de trabajo como objeto con vigencia.**

**Lo que ninguna vertical cubre, y es la mitad facturable** — la misma división que education y
automotive, aquí por tercera vez:

1. **¿Está la persona en ámbito?** Qué régimen aplica (destacado intra-UE vs. contratación local
   vs. transferencia intraempresa) es una determinación jurídica, no un campo de formulario.
2. **¿Sigue siendo válido el título habilitante?** Un permiso es un objeto **con fecha de caducidad y
   con condiciones** (empleador concreto, ocupación concreta, umbral salarial). Ningún HRIS abierto
   lo modela así; lo guardan como un adjunto.
3. **¿El canal de declaración sigue siendo el correcto?** En EMEA el canal vinculante es **nacional**
   (SIPSI en Francia, LIMOSA en Bélgica, A-Meldesystem en Austria) y hay un portal europeo en
   tránsito legislativo: una integración acertada hoy puede dejar de serlo sin que el código cambie.
4. **La aritmética del día.** Schengen 90/180, el piso de 3 meses de cobertura previa del A1 según la
   reforma citada, el límite de 180 días del FRRO indio: son **cálculos de calendario con
   consecuencia jurídica**, y es justo lo que un agente hace bien y un adjunto en un HRIS no hace.

**Mercado propietario a desplazar, nombrado:** WorkBright, Symmetry I-9, i9 Intelligence (I-9/E-Verify
embebido), Docketwise (gestión de casos; ya hay MCP abierto sobre su API), Localyze y Filevine
(perfilados por terceros en GitHub, sin código abierto propio).

---

## 🆕 2026-12-01 (pase 21) — la vertical de la PRESENTACIÓN: **hay un sistema de tribunal en producción, en abierto y en dominio público**

Cuarta vez que esta KB mira plataformas judiciales y **primera para el acto de presentar**. Lo que
cambia respecto a los pases anteriores: en este plano **sí existe la pieza «Odoo»** —un sistema
completo, real, operado por un tribunal— y su licencia es **más permisiva que MIT**.

| Plataforma | Repo | Licencia (leída por bytes) | Región | Qué es, y qué se puede hacer encima |
|---|---|---|---|---|
| **US Tax Court EF-CMS** | [ustaxcourt/ef-cms](https://github.com/ustaxcourt/ef-cms) | 🟢 **Dominio público de los EE. UU. + renuncia mundial de derechos** (1.326 B `e53f9b952237`) | North America | **Presentación electrónica + gestión de expedientes de un tribunal federal, en producción.** 111★, 56 forks, 319 *issues* abiertas, push de hoy. Es el sustrato más permisivo que esta flota ha ubicado en cualquier industria: *«As a work of the United States government, this project is in the public domain within the United States. Additionally, we waive copyright and related rights in the work worldwide»*. **Se puede customizar y entregar sin obligación de atribución ni de apertura.** |
| **openXJV** | [digidigital/openXJV](https://github.com/digidigital/openXJV) | **GPL-3.0** (35.149 B `3972dc9744f6`) | EMEA | Visor del expediente XJustiz. Copyleft fuerte: **integrar como proceso separado, no vendorizar.** |
| **legalize-pipeline** | [legalize-kr/legalize-pipeline](https://github.com/legalize-kr/legalize-pipeline) | 🟢 **MIT OR Apache-2.0** (doble fichero) | APAC | Tubería de ingesta de normas, jurisprudencia y reglamentos coreanos. Se **elige MIT** y queda limpio para un entregable propietario. |
| **docassemble + extensiones de exención de tasas** | [IllinoisLegalAidOnline](https://github.com/IllinoisLegalAidOnline/docassemble-EFilingExemptionSupremeCourt) (Supreme · [Appellate](https://github.com/IllinoisLegalAidOnline/docassemble-EFilingExemptionAppellateCourt) · [Circuit](https://github.com/IllinoisLegalAidOnline/docassemble-EfilingExemptionCircuitCourt)) | 🔴 **`LICENSE` de CERO BYTES en los tres** (0 B `e3b0c44298fc`) — **no hay concesión** | North America | `docassemble` ya está en esta KB (52 refs) como motor de entrevistas; **lo nuevo es la capa de exención de tasas de presentación** para los tres niveles de tribunal de Illinois, mantenida por Illinois Legal Aid Online (push 2026-11-03/17). **Técnicamente lo que falta para litigar sin pagar; legalmente inusable tal cual.** |

> 🔴 **EL MODO DE FALLO NUEVO DE ESTE PASE, Y DERROTA A LOS DOS INSTRUMENTOS A LA VEZ: el fichero de
> licencia de CERO BYTES.** Los tres repos de Illinois Legal Aid Online tienen un fichero `LICENSE`
> en la raíz de `main` que **existe y está vacío**: 0 bytes, sha256 `e3b0c44298fc…` —el hash de la
> cadena vacía— confirmado **dos veces por dos canales** (`git clone` y `raw.githubusercontent` con
> **HTTP 200 y `size_download: 0`**). Y `setup.py` dice `license=''`.
> - **La API de GitHub lo etiqueta `NOASSERTION` / «Other»**, que *sugiere que hay términos*. No los hay.
> - **Un lector de bytes ingenuo lo da por AUSENTE**: la primera pasada de este pase usó
>   `[ -n "$body" ]` y escribió «no license file across 3 branches x 9 names» — **una ausencia falsa**.
>   Los pases anteriores de esta flota apoyaron conclusiones en «ausencia probada sobre 2 ramas × 9
>   nombres»; **ese método puede probar en falso**, y aquí lo hizo.
> - **La verdad es peor que las dos lecturas**: un fichero presente que **no concede nada**, o sea
>   todos los derechos reservados por defecto.
>
> **Regla para la flota: distinguir 404 de 200-con-0-bytes.** El test correcto es el **código HTTP
> más el tamaño**, no la verdad/falsedad de la cadena. Y las **once formas de fallo de licencia** del
> registro acumulado quedan así: ausencia, abreviatura, sólo-metadatos, fuera-de-raíz, tres-en-uno,
> cuerpo-dañado, plantilla-sin-titular, delegación-a-un-404, siete-en-uno-de-155-KB, concesión-en-el-
> README, y ahora **fichero-de-cero-bytes**.
> **Acción concreta y barata:** ILAO es una organización de interés público; **lo que falta es pedirle
> que ponga texto en los tres ficheros.** No es un *fork*, es un correo.

> ⚠️ **Dos formas de nombre de fichero que la API esconde y que hay que probar siempre.**
> `legalize-kr/legalize-pipeline` lleva **`LICENSE-MIT` y `LICENSE-APACHE`** en la raíz (convención del
> ecosistema Rust) y la API **declara sólo Apache-2.0**, ocultando la opción MIT —la mejor para un
> entregable. Una sonda con los 8–9 nombres habituales (`LICENSE`, `LICENSE.md`, `COPYING`…) **falla**
> con esos sufijos. Añadir `LICENSE-*` a la lista de nombres.

**Lo que ninguna de estas plataformas hace, y es la mitad facturable:** gestionan el **documento** y
el **expediente**, y **ninguna decide si la presentación es ADMISIBLE** — si el vehículo del trámite
es el correcto para ese tribunal y esa materia, si el plazo está vivo, si la firma cumple el nivel
exigido, y si la tasa se debe o está exenta. Es la misma división que esta KB ya midió en education y
automotive: **el sustrato gestiona la operación; nadie determina el deber.**

**Mercado propietario a desplazar, nombrado:** Tyler Technologies (Odyssey eFileAndServe, el EFSP
dominante en los tribunales estatales de EE. UU.), e-SAJ/Softplan y Projudi en Brasil, y los
proveedores acreditados de beA en Alemania. **Ninguno tiene contraparte abierta del lado de la
presentación**, y la razón no es técnica: ver el bloque de regulación en `intel/market.md`.

## 🆕 Pase 22 (2026-12-02) — la vertical de la **PRUEBA**: hay gestión de casos adoptable, y la licencia **LGPL** es la que la hace adoptable

La «vía Odoo» de este plano existe: **plataformas reales de gestión de casos e incidentes, en producción,
que se customizan con IA encima**. Lo que cambia respecto a otros planos es que **el eje de decisión no
es la funcionalidad, es la frontera de enlazado**.

| Plataforma | Repo | Licencia **medida** | Qué es y cómo se customiza |
|---|---|---|---|
| **IRIS** | [dfir-iris/iris-web](https://github.com/dfir-iris/iris-web) | **LGPL-3.0** · 7.652 B `e3a994d82e64` | Gestión colaborativa de **casos** de investigación: expedientes, *timelines*, activos, IOCs, pruebas con su hash. **La elección recomendada**: la LGPL permite **enlazar desde módulos propietarios**, y el proyecto publica una interfaz de módulos explícita ([dfir-iris/iris-module-interface](https://github.com/dfir-iris/iris-module-interface), misma licencia, mismo `sha` `e3a994d82e64`) ⇒ **extensión por módulo sin contaminar el módulo** |
| **TheHive** | [TheHive-Project/TheHive](https://github.com/TheHive-Project/TheHive) | ⚠️ **AGPL-3.0** · 34.520 B `76a97c878c9c` | Respuesta a incidentes con casos, tareas y observables. Copyleft **de red**: si el entregable es SaaS para el cliente, el deber de fuente se dispara. ⚠️ `StrangeBeeCorp/TheHive` **no resuelve** |
| **MISP** | [MISP/MISP](https://github.com/MISP/MISP) | ⚠️ **AGPL-3.0** · 34.520 B `57c8ff33c9c0` | Plataforma de intercambio de información y **modelo de objetos/taxonomías** maduro. Útil como **fuente de ontología** aunque no se despliegue |
| **Timesketch** | [google/timesketch](https://github.com/google/timesketch) | **Apache-2.0** · 11.358 B `cfc7749b96f6` | El *frontend* analítico sobre el que montar la capa IA: ingiere plaso y Hayabusa, y ya tiene el concepto de *sketch* compartido |
| **AIL framework** | [CIRCL/AIL-framework](https://github.com/CIRCL/AIL-framework) | ⚠️ **AGPL-3.0** · 34.520 B `57c8ff33c9c0` | Análisis de fugas de información; del CIRCL luxemburgués. Mismo `sha` exacto que MISP |
| **CASE / UCO** | [casework/CASE](https://github.com/casework/CASE) · [ucoproject/UCO](https://github.com/ucoproject/UCO) | **Apache-2.0** · 11.357 B `c71d239df917` | **No es una plataforma: es el idioma.** Ontología de intercambio de investigaciones, de la **Linux Foundation** (Cyber Domain Ontology) desde dic-2021, nacida en 2014 en DC3 + MITRE. `case-mappings` cubre BulkExtractor, Cellebrite, NSRL y Sleuthkit |

**Seis filas, seis plataformas reales.**

### La decisión de arquitectura de esta vertical, en una línea

**Enlazar con IRIS (LGPL) y hablar CASE-UCO (Apache); no vendorizar el motor (IPL/CPL) ni envolver
volatility en privado (VSL).** Las cuatro licencias del plano imponen cuatro fronteras distintas sobre
el mismo pipeline, y sólo dos de ellas se cruzan sin consecuencias.

### La isla permisiva que hace esto viable

`sleuthkit/sleuthkit` trae **`case-uco/java/**` con 80 ficheros bajo Apache-2.0 dentro de un árbol cuyo
núcleo es IPL-1.0/CPL-1.0**, y `autopsy` incluye `CaseUcoReportModule.java` (con *bundles* `_ar` y `_ja`).
Es decir: **la frontera de interoperabilidad del motor forense ya está del lado permisivo**. El patrón
correcto para Globant es **no tocar `tsk/`**: invocar el motor como proceso, recibir CASE-UCO, y construir
todo lo propio sobre el JSON-LD. Así el deber copyleft del núcleo nunca entra en el entregable.

### El hueco de vertical, y no es un producto: es el **cálculo del deber**

Las seis plataformas de arriba **gestionan** el caso y **ninguna** sabe qué régimen de prueba se le
aplica. Ninguna responde: *«este expediente va a un tribunal de São Paulo y a otro de Delhi; ¿qué
documento tengo que emitir, con qué hash, firmado por quién, y en qué plazo?»*. Y el documento exigido
es distinto en cada región (ver `intel/market.md` de este pase): **certificación por experto (EEUU),
integridad del SISTEMA (Canadá), orden transfronteriza (UE), certificado de dos partes (India),
presunción de no alteración (China), cadena con etapas tasadas (Brasil)**. Ese mapeo
**expediente → deber → documento** no existe en abierto, y es exactamente lo que un estudio puede
construir encima de IRIS en semanas, no en trimestres.

> **Advertencia que va en el SOW, no en la demo:** ninguna de las herramientas de certificación abiertas
> que existen (las tres indias del `agents/top.md` de este pase) **ha sido probada en juicio**, y sus
> propios README dicen que la salida requiere revisión y firma de un experto humano. La herramienta
> **prepara**; el experto **certifica**. Vender lo contrario es vender responsabilidad profesional.

---

## 🆕 Pase 23 (2026-12-04) — la capa de plataforma del plano de la **EJECUCIÓN**

### ★★★ Medido: los ERP abiertos conocen el ASIENTO CONTABLE del embargo, no el PROCEDIMIENTO

Se censó directamente el árbol de los dos ERP abiertos más implantados del mundo con
`search/code` y **se MUESTREARON los aciertos en vez de contarlos**, que es la regla que esta KB
viene aprendiendo a golpes. El resultado es nítido y vendible:

| Consulta | Odoo | ERPNext | Qué son los aciertos **al abrirlos** |
|---|---|---|---|
| `zwangsvollstreckung` | **0** | — | — |
| `exequatur` | **0** | — | — |
| `dunning` | **0** | **35** | En ERPNext es un *doctype* **Dunning** real (reclamación de deuda **extrajudicial**). En Odoo el equivalente es el módulo `account_followup` (**2** aciertos). |
| `bailiff` | **3** | **0** | 🚨 Los tres son **ficheros de plan contable de localizaciones de país**: `l10n_ma` (Marruecos, plan de cuentas + informe de impuestos) y `l10n_lv` (Letonia). |
| `garnishment` | **3** | **1** | 🚨 Odoo: `l10n_ve` (Venezuela), `l10n_mr` (Mauritania), `l10n_syscohada` (África occidental). ERPNext: `us_chart_of_accounts.json`. **Todos son nombres de CUENTA.** |
| `"writ of execution"` | **1** | — | 🚨 `l10n_ua` (plan de cuentas ucraniano). |

> **LA FRASE QUE RESUME EL PLANO ENTERO: el ERP abierto más implantado del mundo menciona la
> ejecución judicial ÚNICAMENTE como nombres de cuenta dentro de localizaciones contables de país.
> Sabe DÓNDE ASENTAR el dinero de un embargo; no tiene ningún concepto del PROCEDIMIENTO que lo
> produce.** Y es la **séptima trampa de homónimo del pase**: un `garnishment repo:odoo/odoo` = 3
> leído sin abrir los ficheros se habría publicado como «Odoo soporta embargo de salario».

> **Dónde SÍ llega la plataforma abierta, y hay que decirlo porque es la mitad vendible:** el cobro
> **extrajudicial**. El *doctype* **Dunning** de ERPNext (GPL-3.0) y `account_followup` de Odoo
> (LGPL-3.0) cubren de verdad el ciclo de reclamación previo al juzgado — recordatorios, escalado,
> intereses. **La frontera está exactamente en la puerta del tribunal: antes de ella hay producto
> abierto; después de ella no hay nada.**

### Verticales legales abiertas verificadas en este pase

| Plataforma | Repo | Licencia | ★ | Último push | Qué es y cómo se le pone IA encima |
|---|---|---|---|---|---|
| **Mike** | [open-legal-products/mike](https://github.com/open-legal-products/mike) | ✅ **MIT** (1.082 B `f938640f1f70`, **leído por bytes**) | **4.552★** | **2026-12-03** | Plataforma legal de IA open source, el *Harvey abierto*. **Es el punto de partida permisivo de referencia de todo el vertical.** Una fuente secundaria la daba por AGPL-3.0: **es falso**. |
| **CourtListener** | [freelawproject/courtlistener](https://github.com/freelawproject/courtlistener) | 🚫 **AGPL-3.0** (35.139 B) | 1.081★ | **2026-12-03** | Archivo de datos judiciales de EEUU. **Se consume como SERVICIO vía API con el SDK BSD-2; no se forkea dentro de un producto cerrado.** |
| **signcraft** | [Steviewonders99/signcraft](https://github.com/Steviewonders99/signcraft) | ✅ **MIT** (1.069 B `0fcd5c132490`) | 10★ | 2026-03-24 | Revisión contractual + **firma electrónica** abierta, alternativa declarada a DocuSign/Adobe Sign. Pieza útil para cerrar el ciclo documental. |
| **deedbox-app** | [deedbox-maintainers/deedbox-app](https://github.com/deedbox-maintainers/deedbox-app) | ⚠️ **AGPL-3.0** (API) | 1★ | 2026-09-24 | Gestión de despacho completa (expedientes, asuntos). Inmaduro **y** copyleft de red: se mira, no se empotra. |
| **FastLegal** | [predictivelabsai/FastLegal](https://github.com/predictivelabsai/FastLegal) | ⚠️ **AGPL-3.0** (API) | 2★ | 2026-09-08 | Análisis documental legal con FastHTML + LangChain. |
| **awesome-legaltech** | [Vaquill-AI/awesome-legaltech](https://github.com/Vaquill-AI/awesome-legaltech) | 🚫 **SIN FICHERO DE LICENCIA** | 279★ | 2026-10-26 | Censo de legaltech abierta. Es **contenido** y sin grant: se lee como índice, no se redistribuye. |
| **ERPNext** | [frappe/erpnext](https://github.com/frappe/erpnext) | ⚠️ **GPL-3.0** | — | — | **El único ERP abierto con un artefacto real de reclamación de deuda** (*doctype* `Dunning`). Copyleft fuerte. |
| **Odoo** | [odoo/odoo](https://github.com/odoo/odoo) | ⚠️ **LGPL-3.0** | — | — | `account_followup` para el seguimiento de impagados. **Cero procedimiento judicial, medido arriba.** |

> ⚠️ **Advertencia que va en el SOW, no en la demo.** Ninguna de las plataformas verticales de arriba
> implementa reconocimiento de títulos extranjeros, certificados del art. 53, órdenes de retención de
> cuentas ni mandamientos de ejecución. **Si un entregable promete «gestión de la ejecución», lo que se
> está vendiendo es (a) el cobro extrajudicial, que sí existe en ERPNext/Odoo, y (b) el descubrimiento
> de activos sobre volcados públicos, que hay que construir. El eslabón procesal lo sigue haciendo un
> abogado, y no hay repo abierto que lo cambie.** Prometer lo contrario es vender responsabilidad
> profesional ajena.

> **Hueco declarado de cobertura, no ausencia probada:** no se evaluaron en profundidad **Apache
> OFBiz** ni **Dolibarr** en el eje de cobro y reclamación, ni los módulos de terceros del *marketplace*
> de Odoo (que es donde `retail` 23 encontró que el *rebate* vivía como add-on **de pago**). **A
> diferencia de `enterprise` 36 —donde no había ni add-on de terceros— aquí no se ha medido, y por eso
> se declara en vez de afirmarse.**

## 🆕 Pase 24 (2026-12-04) — la capa de plataforma del plano de la **ACCIÓN COLECTIVA**

### ★★★ Medido dentro del árbol: las plataformas legales abiertas modelan el CLIENTE, no el GRUPO

La pregunta de vertical de este plano es concreta: **¿existe una plataforma abierta de gestión de
casos que sepa qué es una clase?** Es decir, que modele un **grupo** con miembros, **altas y bajas
(*opt-in* / *opt-out*)**, **plazos de reclamación**, **deduplicación de reclamantes** y
**distribución *pro rata*** de un fondo. Respuesta medida con `search/code` **dentro de los repos**,
no por su ficha:

| Plataforma | Repo | Licencia | ★ | Push | `class action` | `collective` | `opt-out` | `settlement` | `claimant` |
|---|---|---|---|---|---|---|---|---|---|
| LawLink | [`lawflow-boop/LawLink`](https://github.com/lawflow-boop/LawLink) | **MIT** | 113 | 2026-11-02 | 1 | 7 | **0** | 22 | 14 |
| LexNebulis | [`mcatsim/LexNebulis`](https://github.com/mcatsim/LexNebulis) | **Apache-2.0** | 3 | 2026-05-19 | 0 | 1 | **0** | 0 | 0 |
| justice-os | [`dougdevitre/justice-os`](https://github.com/dougdevitre/justice-os) | **MIT** | 3 | 2026-03-25 | 0 | 0 | **0** | 0 | 0 |
| legal_practice_management (**módulo Odoo**) | [`MohamedESalem/legal_practice_management`](https://github.com/MohamedESalem/legal_practice_management) | **AGPL-3.0** | 4 | 2026-06-04 | 0 | 0 | **0** | 0 | 0 |

**`opt-out` da CERO en las cuatro.** Y los aciertos de LawLink —la única con tracción real— **son
homónimos, muestreados uno a uno y no contados**:

- `class action` → **`src/lib/action-error.ts`**: una **clase** de TypeScript y un error de
  **acción**. Nada que ver con el plano.
- `settlement` → **`prisma/workflow-finance-proposal.prisma`**,
  **`scripts/trial-workflow-finance-migration.ts`**: es **liquidación CONTABLE / facturación**, el
  módulo financiero (财务) del producto. **Exactamente el homónimo que se predijo antes de mirar.**
- `claimant` → `src/lib/procedures-by-category.ts`, `src/server/matters/schemas.ts`: es el **rol de
  parte** (demandante) en un asunto individual.
- `collective` → aparece en enumeraciones de **categoría de asunto** (`enums.ts`,
  `prisma/schema.prisma`), compatible con *conflicto colectivo laboral*, que es una categoría real
  del derecho chino **y no es una acción de clase**.

> **Conclusión de vertical, y es la decisión de arquitectura del plano: LAS PLATAFORMAS LEGALES
> ABIERTAS TIENEN UN MODELO DE DATOS 1:1 (un asunto, un cliente). LA ACCIÓN COLECTIVA ES 1:N CON N
> DE SEIS O SIETE CIFRAS.** No es un módulo que falte: es el **modelo de datos** que no está. Un
> entregable que prometa «gestión de acciones colectivas» sobre LawLink, LexNebulis o el módulo de
> Odoo **está prometiendo construir el agregado de grupo desde cero**, y el componente caro no es la
> UI: es **la deduplicación de reclamantes y la distribución del fondo**, que es justamente lo que
> `settlement administrator claims processing` → **0** y `claims administrator deduplication` → **0**
> dicen que nadie ha abierto.

### 🟢 Lo que SÍ es adoptable de esta capa, y para qué sirve de verdad

| Plataforma | Licencia | Para qué sirve **en este plano** |
|---|---|---|
| [`lawflow-boop/LawLink`](https://github.com/lawflow-boop/LawLink) | **MIT**, 113★ | **La base permisiva más madura de la capa.** Expediente, aprobaciones, **recepción de documentos del tribunal** (法院来件), finanzas y archivo, autoalojable. Sirve como **anfitrión del asunto representativo** (el pleito), no del grupo. MIT ⇒ empotrable en entregable propietario. |
| [`Mahender22/legal-mcp`](https://github.com/Mahender22/legal-mcp) | **MIT**, 69★ | Servidor **MCP** de derecho estadounidense: jurisprudencia y citas. Es la pata de **investigación** que un agente del plano necesita para situar la sentencia de certificación. |
| [`mcatsim/LexNebulis`](https://github.com/mcatsim/LexNebulis) | **Apache-2.0**, 3★ | Gestión de despacho pequeño autoalojada. Alternativa Apache si el cliente rechaza MIT por política de *patent grant*. |
| [`MohamedESalem/legal_practice_management`](https://github.com/MohamedESalem/legal_practice_management) | ⚠️ **AGPL-3.0**, 4★ | **La pata «Odoo» de este vertical**: módulo de Odoo Community que extiende la app *Project* a la práctica jurídica. **AGPL ⇒ NO empotrable en un entregable propietario alojado**: sirve para un despliegue del cliente, no para un producto de Globant. |
| [`somukumar250507-source/Tarikh`](https://github.com/somukumar250507-source/Tarikh) | **MIT** | Gestión de casos *offline-first*. Relevante donde la conectividad es el límite (LATAM rural, India). |

### 🔴 El hueco de vertical, y esta vez no es un cálculo: es un REGISTRO

En los pases 20, 21 y 22 esta KB concluyó que el hueco de vertical era **el cálculo del deber**.
**Aquí es distinto y más barato de construir:** el hueco es **el registro de *settlements* con sus
plazos y su puerta de prueba**, y **ya existe en abierto a medias** — dos CSV, 282 *settlements*
únicos tras la unión, **CC BY 4.0 declarada solo en el README** (ver `repos/foundations.md`).

> **Lo que no existe en ninguna región: un registro OFICIAL.** Ni la judicatura federal
> estadounidense, ni la Comisión Europea, ni el CNJ brasileño publican procedimientos colectivos
> abiertos con plazo en formato legible por máquina. Los dos registros abiertos que hay son
> **espejos de sitios comerciales de *listing***. **Quinta industria de la flota donde la capa
> abierta se construye raspando a terceros porque no hay dataset público que envolver** (regla del
> pase 8).

> **Hueco declarado de cobertura, no ausencia probada:** **no** se evaluaron en profundidad
> **Apache OFBiz**, **Dolibarr**, **ERPNext** ni los módulos de pago del *marketplace* de Odoo en el
> eje de gestión de grupos y distribución de fondos —que es donde `retail` 23 encontró que la
> funcionalidad vivía como *add-on* **de pago**—. Tampoco se evaluó **CiviCRM**, que es el candidato
> más plausible de toda esta lista para modelar **N miembros de un grupo** y **no se midió en este
> pase**: es la primera cosa que hay que mirar en el pase 25.

## 🆕 Pase 25 (2026-12-05) — la vertical de la **SUCESIÓN**: por primera vez en esta KB, el «Odoo» del plano EXISTE y lo mantiene un ministerio

### ★★★ La plataforma vertical adoptable del plano es la pila de HMCTS, y es MIT

Los pases 5 y 6 establecieron que **no existe un «Odoo de los despachos legales»** con licencia
permisiva, y el hueco sigue abierto para *practice management*. **Este plano es la excepción, y hay
que decirlo con precisión: no es un producto de despacho, es el SISTEMA DEL REGISTRO.**

| | Lo que un vertical adoptable necesita | `hmcts/probate-*` |
|---|---|---|
| Licencia | permisiva | **MIT en los 9 repos vivos** |
| Actividad | *commits* recientes | **7 repos empujados el 2026-12-04** |
| Completitud | el proceso de punta a punta | solicitud (`probate-frontend`) → envío (`probate-submit-service`) → orquestación → expediente (`probate-back-office`, **1.670 ficheros de fuente**) → oposición (`probate-caveats-frontend`) |
| Modelo de dominio reutilizable | sí | [`hmcts/probate-commons`](https://github.com/hmcts/probate-commons) |
| Gobernanza clara | sí | HM Courts & Tribunals Service; `Copyright (c) 2017 HMCTS` |

**Cómo se adopta de verdad, y el límite:** la pila está construida sobre **CCD** (*Core Case Data*,
el motor de expedientes de HMCTS) y sobre el derecho sucesorio de Inglaterra y Gales. **Lo
trasplantable es el MODELO DE PROCESO —estados del expediente, *caveat*, verificación de
elegibilidad, emisión del título— no el derecho sustantivo.** Para una jurisdicción de *civil law*
con legítima forzosa (España, Italia, toda LATAM), el modelo de HMCTS **no trae el cálculo de
cuotas**: eso hay que añadirlo, y el único código abierto que lo hace es
[`maidirepelle/Successioni`](https://github.com/maidirepelle/Successioni) (`motore.js`,
`frazioni.js`) — **7 ficheros y SIN LICENCIA**, así que hay que reescribirlo, no adoptarlo.

### ★★ Las plataformas de cliente del plano, y lo que cada una aporta como base

| Plataforma | Licencia | Auto-hospedable | Hueco que deja |
|---|---|---|---|
| [`alpyxn/aeterna`](https://github.com/alpyxn/aeterna) (315★) | **GPL-3.0** | sí | **copyleft fuerte: si el entregable es SaaS para un cliente, la GPL-3.0 obliga a entregar la fuente de las modificaciones** |
| [`w0rldart/lifebinder`](https://github.com/w0rldart/lifebinder) (45★) | **MIT** | sí (*local-first*) | sin multiusuario ni rol de albacea |
| [`slavhate/legacy-vault`](https://github.com/slavhate/legacy-vault) (14★) | **MIT** | sí | 18 ficheros de fuente: es un cimiento, no una plataforma |

> **La geografía de licencia de este plano está INVERTIDA respecto a lo que un entregable necesita,
> igual que midió `gaming` 37 en su plano de la partida guardada: lo más completo y más estrellado
> es GPL-3.0 (`aeterna`), y lo permisivo es lo pequeño y *local-first*.** Para un *engagement* que
> despliegue servidor, la pieza cómoda es `lifebinder`+`legacy-vault` ampliadas, no `aeterna`
> modificada.

### 🔴 El hueco de vertical de este plano, y no es un cálculo: es el NOTARIADO de *civil law*

En los sistemas de *civil law* el trámite sucesorio no lo lleva un tribunal, **lo lleva un notario**:
*inventário extrajudicial* en Brasil (Lei 11.441/2007), sucesión notarial en México, posesión
efectiva ante el Registro Civil en Chile (Ley 19.903). **Censo: CERO plataformas abiertas de
tramitación notarial sucesoria.** `inventario+extrajudicial` en la API de GitHub devuelve **2
repos**, y los dos son *páginas web de despacho* (uno con `size=0KB`).
`testamento+herencia` devuelve **6**, de los que **4 son los `DerechoVirtual` propietarios** y 2 son
webs de bufete. **El trámite que mueve la mayor parte de los patrimonios del mundo hispanohablante y
lusófono no tiene ni un repo de plataforma.**

### 🪦 Descarte: `estatio`, el homónimo caro

[`estatio/estatio`](https://github.com/estatio/estatio) (**Apache-2.0**) encabeza las consultas de
«*estate management*» y **no sirve**: es gestión de inmuebles comerciales sobre Apache Isis, y está
**archivado**. Igual que `ProbateCase.ai` —que una fuente presenta como «código MIT en GitHub»— no
se pudo localizar como repo verificable, y por tanto **no se publica fila**.

## 🆕 Pase 26 (2026-12-05) — la vertical de la **INSOLVENCIA TRANSFRONTERIZA**: el «Odoo» de este plano **no existe**, y lo que más se le acerca es una aplicación de una sola persona que cabe en un navegador

**Qué se buscó, y qué devolvió** (censos de hoy, `total_count` de primera mano): `insolvency` 373 ·
`insolvency stars:>=5` **6** · `bankruptcy stars:>=5` 39 (casi todo predicción ML) ·
`claims register insolvency` **1** · `proof of claim bankruptcy` **0** · `creditor claim register`
**0** · `liquidator insolvency` **1** · `insolvency resolution professional` **1**.
⇒ **No hay plataforma concursal adoptable del tipo Odoo/OpenMRS/Moodle. Se declara el hueco en vez
de rellenarlo con una fila inventada.**

### 🟢 Lo que SÍ es adoptable hoy, en tres niveles y con su licencia leída por bytes

| Nivel | Pieza | Licencia | Qué cubre | Límite declarado |
|---|---|---|---|---|
| **Motor del procedimiento** | [`Ordinarylawyer/hasan-haitou`](https://github.com/Ordinarylawyer/hasan-haitou) | **MIT** (1.071 B → 1.020/`fe2a9817987f`) | registro de créditos (presentación · reconocimiento · firmeza), tabla de acreedores, **5 tipos de reparto** y prorrata del art. 152 | derecho japonés en la capa sustantiva; **no genera** datos de transferencia bancaria |
| **Plataforma de servicios del organismo** | [`InsolvencyService/inss-digital-services-platform`](https://github.com/InsolvencyService/inss-digital-services-platform) | **MIT** (1.078 B) | *monorepo* de datos y formularios del organismo concursal británico | rama por defecto `develop`; acoplado a la pila del Estado británico |
| **Cálculo de prestaciones en la insolvencia** | [`InsolvencyService/RPSCalculationEngine`](https://github.com/InsolvencyService/RPSCalculationEngine) | **MIT** (1.079 B) | microservicio .NET de indemnizaciones por despido | baremos británicos; se trasplanta la estructura |
| **Supervisión / administración** | [`US-Trustee-Program/Bankruptcy-Oversight-Support-Systems`](https://github.com/US-Trustee-Program/Bankruptcy-Oversight-Support-Systems) | **dominio público + CC0 1.0** | supervisión concursal federal de EE. UU., **activo hoy** | la API lo marca `NOASSERTION`: hay que documentar la lectura de bytes en el entregable |
| **Ingesta de estado concursal** | [`companieshouse/insolvency-data-api`](https://github.com/companieshouse/insolvency-data-api) · [`AsisTeam/isir`](https://github.com/AsisTeam/isir) · [`NDelventhal/InsolvencyAnnouncementsGer`](https://github.com/NDelventhal/InsolvencyAnnouncementsGer) · [`brsksr/german-insolvency-commercial-register-api`](https://github.com/brsksr/german-insolvency-commercial-register-api) | **MIT** las cuatro | UK · Chequia · Alemania ×2 | `isir` 🪦 2021 y `InsolvencyAnnouncementsGer` 🪦 2022 |
| **Parseo de formularios** | [`freelawproject/bankruptcy-parser`](https://github.com/freelawproject/bankruptcy-parser) | **BSD-2-Clause** (1.326 B) | formularios concursales de EE. UU. | 🪦 2023 |

### ⚠️ La vía «Odoo» de este plano, y por qué aquí NO funciona

En los pases 6 y 25 la vía fue: *toma una base ERP/CRM permisiva y monta el vertical encima*. Aquí
**esa vía se rompe, y conviene decir por qué antes de venderla**: el objeto central del plano no es
una ficha de cliente ni un expediente, es **una tabla de reparto con reglas de prelación, prorratas,
condiciones suspensivas y resolutorias, créditos con garantía separada, importes depositados y
ajuste acumulado entre repartos sucesivos**. Ningún ERP trae eso y **modelarlo mal no produce un
informe feo: produce un pago mal hecho**. Por eso la recomendación de esta vertical es la inversa de
la de los pases 6 y 25: **el motor de reparto se adopta (no se reimplementa) y el envoltorio
administrativo se construye**, no al contrario. La receta está en `compose/patterns.md`, `P91`.

### 🔴 Dos avisos de licencia que afectan directamente al entregable

1. **`GLICON/uk-sme-distress-ews` separa CÓDIGO y DATOS en el mismo fichero**, y hay que respetar la
   separación: MIT para el código, **Open Government Licence v3.0** para los datos de Companies
   House y de The Gazette. OGL v3.0 es compatible y sólo exige atribución, **pero la atribución hay
   que ponerla**: si el entregable redistribuye esos datos sin la mención, incumple la OGL aunque
   cumpla la MIT.
2. **`Justinjchen-Cornell/NPA-Investing-Agent` es CC-BY-4.0** (18.657 B / `9ba9550ad484`): una
   biblioteca de *skills* bajo licencia de **contenido**. Se cita y se lee; **no se integra como
   componente de software** porque no concede lo que una licencia de software concede.

## 🆕 Pase 27 (2026-12-06) — la vertical del **DESAHUCIO**: el «Odoo» del plano **no existe**, pero por primera vez en esta KB existe el **tier de contenido jurídico reutilizable**, y está separado por directorio

**Qué se buscó, y qué devolvió** (censos de hoy, `total_count` de primera mano, **con calificador
jurídico porque el token desnudo no sirve**): `eviction` **4.005** —y **11 de los 12 primeros por
estrellas son desalojo de CACHÉ**— · `eviction tenant` **79** · `eviction court` **54** ·
`eviction legal` **47** · `eviction landlord` **43** · `renters rights` **43** · `possession claim`
**39** (cero de desahucio) · `rent arrears early warning` **0** · `eviction diversion` **3** ·
`unlawful detainer` **5** · `inquilinato` **4** · `desahucio` **17** · `despejo` **47** (el primero
es un doblaje de Shrek).
⇒ **No hay plataforma vertical de desahucio del tipo Odoo/OpenMRS/Moodle, y tampoco hay un
*practice management* del plano. Se declara el hueco en vez de rellenarlo con una fila inventada.**

### 🟢 Lo que SÍ es adoptable hoy, en cuatro niveles y con su licencia leída por bytes

| Nivel | Pieza | Licencia | Qué cubre | Límite declarado |
|---|---|---|---|---|
| **Agente en producción** | [`codeforpdx/tenantfirstaid`](https://github.com/codeforpdx/tenantfirstaid) | **MIT** (1.064 B / `eb548e556636`) | RAG + LLM de vivienda y desahucio, **servido en `tenantfirstaid.com`** con CI/CD; catálogo de derivaciones tipado | derecho de **Oregón** (ORS cap. 90) en la capa sustantiva |
| **Procedimiento judicial, formulario a formulario** | [`SuffolkLITLab/docassemble-MATenantEvictionPretrialMemo`](https://github.com/SuffolkLITLab/docassemble-MATenantEvictionPretrialMemo) · [`-MotionToStayEviction`](https://github.com/SuffolkLITLab/docassemble-MotionToStayEviction) · [`-MAPetitionToSealEviction`](https://github.com/SuffolkLITLab/docassemble-MAPetitionToSealEviction) · [`-HousingSearchLog`](https://github.com/SuffolkLITLab/docassemble-HousingSearchLog) | **MIT** las cuatro (1.073 · 1.076 · 1.078 · 1.079 B) | memorándum previo al juicio, suspensión, **sellado del expediente**, registro de búsqueda | derecho procesal de **Massachusetts**; corre sobre `docassemble` |
| ★★★ **Contenido jurídico bilingüe (NUEVO tier en esta KB)** | [`lobojoel2003/Tenantkit`](https://github.com/lobojoel2003/Tenantkit) → **sólo `content/` y `schema/`** | **CC-BY-4.0** (17.848 B / `0e0ca3e29ccd`) — ⚠️ **el resto del repo es AGPL-3.0** (34.523 B) | reglas, cartas y plazos en **inglés y español**, con esquemas validados y *release* propio (`tenantkit-content-vX.Y.Z.zip`) | marcado **«draft»** hasta revisión por abogado del estado; **la frontera es el directorio** |
| ***Skills* de práctica jurídica (EMEA)** | [`borghei/AI-Skills-German-Law`](https://github.com/borghei/AI-Skills-German-Law) | **Apache-2.0 O MIT a elección** (selector 446 B; cuerpos 10.731 B / 1.075 B) | 66 *skills* de derecho alemán y *compliance* UE, **70★** | la API lo marca `NOASSERTION`: **documenta la lectura de bytes en el entregable** |
| **Reglas de plazo y corpus normativo (EMEA)** | [`DACHDigitalwerk/…-dach`](https://github.com/DACHDigitalwerk/mietvertrag-kuendigung-uebergabeprotokoll-dach) · [`LexaurinTheDog/Komentar-ES-LAU-29-1994`](https://github.com/LexaurinTheDog/Komentar-ES-LAU-29-1994) | **MIT** (1.073 B) · **Apache-2.0** (11.346 B) | plazos del **§ 573c BGB** (DE/AT/CH) · comentario a la **LAU 29/1994** (ES) | 0★ ambos; el corpus es de autoría no institucional ⇒ **RAG, no fuente de verdad** |
| **Datos y titularidad** (consulta, no empaquetado) | [`JustFixNYC/who-owns-what`](https://github.com/JustFixNYC/who-owns-what) **219★** · [`evictionresearch/extract-text`](https://github.com/evictionresearch/extract-text) | ⚠️ **GPL-3.0** (34.494 B) · ⚠️ **AGPL-3.0** (34.523 B) | titularidad inmobiliaria de NYC · **OCR de imágenes de expedientes** de desahucio (empujado 2026-12-02) | **copyleft fuerte**: despliegue separado, **nunca dentro del producto** |

### ⚠️ La vía «Odoo» de este plano, y por qué aquí tampoco funciona — pero por un motivo DISTINTO al del pase 26

En el pase 26 la vía ERP se rompía porque el objeto central era **una tabla de reparto** que ningún
ERP modela. Aquí se rompe por la razón opuesta y hay que decirlo bien: **el objeto central de este
plano no es un objeto, es un PLAZO**. Un desahucio es una secuencia de plazos preclusivos —aviso,
contestación, enervación, vista, lanzamiento— en la que **perder una fecha extingue el derecho de
fondo**, y donde la causa tasada aplicable **cambia con la fecha del aviso** (el régimen inglés es
ahora distinto según si el aviso se sirvió antes o después del 2026-05-01). ⇒ **Un CRM con un campo
de fecha no es un motor de plazos: necesita calendario de días hábiles por jurisdicción,
reglas de cómputo, y versionado de la norma por fecha de aplicación.** ⇒ **La recomendación de esta
vertical: ADOPTAR el motor de entrevista (`docassemble`, MIT, ya validado por esta KB) y el
contenido (`Tenantkit/content`, CC-BY), y CONSTRUIR el motor de plazos versionado por norma.** Es
la inversa de la vía del pase 25 y coincide con la del 26: **se adopta la máquina, se construye la
regla.** Recetas exactas en `compose/patterns.md`, **`P95`** y **`P96`**.

### 🔴 Tres avisos de licencia que afectan directamente al entregable

1. ***!!! **`Tenantkit` NO se clona entero.** Su valor —el contenido jurídico bilingüe— es
   **CC-BY-4.0** y vive en `content/` y `schema/`; **el envoltorio es AGPL-3.0-only** y si se sirve
   modificado como web **obliga a publicar la fuente**. El propio repo publica el contenido como
   *release* separado (`tenantkit-content-vX.Y.Z.zip`) **precisamente para que se tome sin el
   envoltorio: úsalo así.** Atribución exigida, literal: *«Based on Tenantkit content
   (https://github.com/lobojoel2003/Tenantkit), licensed under CC BY 4.0.»* !!!***
2. **`tobyf99/docassemble-fairscreening` (4★) NO es MIT utilizable**: su `LICENSE` mide **3 bytes**
   y contiene la palabra `MIT` y nada más — **sin cláusula de permiso, sin renuncia de garantía y
   sin titular**. Es la pieza que corrige el **informe de cribado del inquilino**, que es
   funcionalmente valiosa, así que **merece la pena pedir al autor una concesión expresa** antes de
   tocarla. Ver `T141`.
3. **Todo el ecosistema JustFix es copyleft y es el más grande del plano.** Es un **activo de
   inteligencia** (quién es el propietario, qué desahucia, con qué patrón) y **no un componente**.
   Modelo correcto: desplegarlo aparte, consultarlo por API y **citarlo**.

### 🪦 Y el hueco de plataforma que sí es una oportunidad medida

No existe **ninguna** plataforma del plano para EMEA, APAC ni LATAM: lo único permisivo de EMEA son
dos piezas de 0★ creadas hace semanas (§ 573c y la LAU), **APAC no devolvió ni una pieza de
procedimiento** y **LATAM tampoco** (el único sistema real de Brasil que aparece en el token
adyacente está GPL y dormido; Chile sólo tiene un repo **sin licencia** con el texto de la Ley
18.101 y la Ley 21.461). ⇒ **El «Odoo del desahucio» no existe en ninguna de las cuatro regiones, y
en tres de ellas no existe tampoco el formulario.**

## 🆕 Pase 28 (2026-12-06) — la vertical de la **OBLIGACIÓN DE ALIMENTOS**: el «Odoo» del plano **no existe**, y el candidato que el canal ofreció para el hueco exacto **tampoco existe**

**Censo de la vertical, con el número al lado y la fila abierta después** (porque `total_count` no
mide oferta y `stars:>=10` promociona repos vacíos — la lección de `gaming` 40 sigue vigente):

| Consulta | `total_count` | Qué hay de verdad tras abrir las filas |
|---|---|---|
| `family law case management` | — | **Nada específico de familia.** Sólo *practice management* genérico. |
| `child support guidelines calculator stars:>=1` | **0** | ⚠️ **Cero.** La consulta que debería devolver el núcleo de la vertical devuelve **vacío**. |
| `child maintenance` | **60** | **Colonizado**: mantenimiento de software de objetos y cuentas hijas. Útiles: 2 (`dwp/cms-options`, `bryndukes/ChildMaintenanceCalculator`). |
| `pensión alimenticia` | **16** | Cuatro calculadoras reales, **todas ★0 y todas SIN LICENCIA** (`Rosanagranja/alimentos`, `rizoarias/cpa`, `mdismo/mipapadebepension`, `mitre88/pensiones_alimenticias`). |
| `parental responsibility` | **9** | El término jurídicamente preciso, y el más vacío del censo. |
| `domestic violence protection order` | **1** | Un repo en todo GitHub. |

### 🔴 El veredicto de la vertical, y es el cuarto distinto que esta página registra

Los pases anteriores dejaron tres veredictos para esta página: «**no existe**» (pase 26),
«**existe y lo mantiene un ministerio**» (pase 25) y «**el tier de contenido jurídico reutilizable
existe y está separado por directorio**» (pase 27). **Éste es un cuarto: el «Odoo» del plano no
existe, y el único candidato que el canal de descubrimiento ofreció para el hueco exacto es un repo
MUERTO.**

`CaseForgeHq/family-court-strategist` se anunciaba como «*free open-source legal intelligence toolkit
for parents in family court*» — **plantilla de Obsidian + plugin de Claude + prompts compartibles**,
es decir **exactamente la pieza del lado del progenitor que falta en todo el plano**. Medido por tres
canales: `search/repositories` → **422**; `git ls-remote` → **AUSENTE**; `README.md` en `raw` →
**404**. Control negativo correcto. ⇒ **No se tabula.** Ver `T150`.

### 🟢 Lo que sí existe en el tier de plataforma, con la procedencia dicha

- [lawflow-boop/LawLink](https://github.com/lawflow-boop/LawLink) — **MIT**, ★114, `pushed`
  2026-11-02, `created` **2026-06-06**, 23.947 KB. *Practice management* autoalojado para despachos
  pequeños. ⚠️ **Y confirmo el aviso heredado de esta misma página sobre su procedencia, con una
  medida nueva: hay al menos DOS copias vivas del mismo proyecto** — `lawflow-boop/LawLink` y
  **`appleoppa/LawLink`, que `git ls-remote` da VIVO pero que la API de búsqueda NO INDEXA** (la
  consulta `repo:appleoppa/LawLink` devuelve vacío, no 422). **Procedencia sigue sin establecer: no
  es recomendable como base hasta saber cuál es el original.**
- [createrivabu/Iuris-Soft](https://github.com/createrivabu/Iuris-Soft) — ★27, **SIN LICENCIA**,
  `pushed` 2025-12-03. Sigue **sin licencia y dormido**, igual que lo dejó el pase anterior. Sin
  cambio.
- **Litigious** (AGPL-3.0) y **Open Case Management** (GPL) — copyleft, como ya constaba. **Ninguna
  de las dos tiene módulo de alimentos ni calendario de custodia**, y eso hay que decirlo: el
  *practice management* genérico **no cubre la aritmética del plano**.

### ⛔ El tier que esta vertical NO tiene, y es el caro

Ninguna de las plataformas genéricas —ni las copyleft ni `LawLink`— implementa (a) **el cálculo de
la guideline por jurisdicción**, (b) **el calendario de custodia y su cómputo de noches**, que es el
input del cálculo en la mayoría de los modelos, ni (c) **la revisión por cambio de circunstancias**.
Las tres son trabajo de reglas versionadas por fecha de vigencia. ⇒ **El hueco de esta vertical no
es una plataforma más: es un MOTOR, y encaja arriba de `docassemble`, que ya es MIT y ya está
maduro.** Recetas exactas: `compose/patterns.md`, **`P100`** y **`P102`**.


## 🆕 PASE 29 (2026-12-07) — la capa vertical gana **el escribiente**: Word con control de cambios real, y el formato oficial coreano

La capa de plataformas no cambió este pase. **Lo que cambió es el eslabón de SALIDA**, y era el que
obligaba a prometer menos de lo que se podía entregar.

### El hueco que se cierra: *escribir* en el formato que el cliente firma

Las 14 plataformas de esta capa resuelven el expediente, el documento y el flujo. Ninguna resolvía
**devolver el documento en el formato en que el cliente trabaja, con la autoría del cambio visible**.
Dos piezas nuevas, las dos permisivas, lo cubren para los dos formatos que importan:

| Pieza | Repo | Licencia (bytes leídos) | Formato | Región | Qué desbloquea |
|---|---|---|---|---|---|
| **stetdoc** | [clauseo-ai/stetdoc](https://github.com/clauseo-ai/stetdoc) | 🟢 **MIT OR Apache-2.0** · 1.064 B + 10.834 B (`Cargo.toml:9`) | `.docx` (OOXML) | Global | **Control de cambios real de Word**, con el nombre del agente en cada revisión y lo no tocado intacto byte a byte. CLI + MCP + librería, en Rust |
| **korean-report-hwpx** | [UpstageAI/korean-report-hwpx](https://github.com/UpstageAI/korean-report-hwpx) | 🟢 **MIT** · 1.064 B | **HWPX** (Hangul) | **APAC** (Corea del Sur) | Informes, notas de prensa y borradores en el **formato de la administración coreana**. **Corre en local, sin llamadas externas** |

### Lo que esto cambia en lo que se le puede prometer a un cliente

Hasta este pase, la promesa honesta sobre un flujo de revisión era *«el agente propone y una persona
traslada los cambios al documento»*. Con `stetdoc` la promesa pasa a ser *«el agente deja el redline
dentro del `.docx`, como revisión de Word atribuida y reversible, y el socio lo acepta o lo rechaza
cláusula a cláusula en su propia herramienta»*. **La diferencia no es de comodidad: es de
aceptabilidad profesional.** Un cambio que no aparece como revisión atribuida no es revisable por
quien firma.

⚠️ **Y lo que NO cambia:** `stetdoc` tiene **15★**, un `0.9.1` declarado y 3 forks. Es la pieza
técnica correcta y el grant es inmejorable (doble MIT/Apache-2.0), pero **no es una dependencia de
producción madura**. Para un entregable: fijar el commit, cubrir con tests de fidelidad propios (el
repo trae `FIDELITY.md` y un `corpus/`, úsense) y tener preparado el camino manual.

### 🟢 Y el apunte de soberanía del dato, que amplía `P21`

`korean-report-hwpx` declara **ejecución local sin llamadas externas**. `P21` («soberanía del dato
impuesta por la red, no prometida en el README») exige comprobarlo, no creerlo: la verificación
correcta es ejecutar el servidor con la red cortada y confirmar que el documento sale igual. **Se
deja anotado como pendiente de este pase, no como hecho.**

---

## 🧮 Pase 30 (2026-12-08) — la vertical de este plano **no es una plataforma: son DOS REGISTROS OFICIALES**, y uno se apagó en abril

El patrón de esta KB es «partir de algo funcional y poner la capa agéntica arriba». En el plano de la
cláusula abusiva **no hay un Odoo que customizar**: lo funcional y vivo que existe son **dos registros
estatales de cláusulas y contratos**, y la oportunidad es **ingerirlos**, no sustituirlos.

| Registro | Qué contiene | Estado medido (2026-12-08) | Acceso | Región |
|---|---|---|---|---|
| **Rejestr klauzul niedozwolonych** (UOKiK, Polonia) | **~7.463-8.000 cláusulas declaradas abusivas**, con su texto. El mayor corpus de **verdad judicial** del plano en el mundo. | 🔴 **Dejó de publicarse el 2026-04-18** al expirar su base transitoria (tras el 2026-04-17 no había fundamento para seguir publicándolo en su forma anterior). **Repuesto en versión ANONIMIZADA** (hay export en el archivo con fecha 2026-09-28). | **CSV**, codificado en **Windows-1250** (hay que reconvertir a UTF-8). **Sin API oficial.** | EMEA |
| **Registro Público de Contratos de Adhesión — RPCA** (PROFECO, México) | **Modelos de contrato de adhesión inscritos**, filtrados para que no contengan cláusulas abusivas o inequitativas. | 🟢 **Vivo y con inscripciones de 2026**: núm. **145-2026** (22-ene-2026) y **237-2026** (27-ene-2026). | Buscador web con documento por número de inscripción. **Sin API medida.** | LATAM |

### 🥇🥇 Y la asimetría entre los dos es la oportunidad, porque son registros de cosas OPUESTAS

**Polonia registra lo PROHIBIDO. México registra lo PERMITIDO.** El primero es un corpus de
*negativos* etiquetados por un tribunal; el segundo, un corpus de *positivos* filtrados por un
regulador. ⇒ ***!!! Juntos son el **conjunto de entrenamiento con las dos clases** que ningún
detector del plano está usando: los doce repos censados se entrenan sobre **50 ToS anotados por
investigadores** (corpus CLAUDETTE) y **ninguno** toca ninguno de los dos registros oficiales. Y la
etiqueta de los registros no es la opinión de un anotador: es **el acto de una autoridad**. !!!***
Receta: **`P106`**.

### 🔴 El plazo que convierte esto en urgente, y hay que decirlo con su incertidumbre

El corpus polaco **ya cambió de forma una vez este año** (público → apagado → anonimizado) y el
mecanismo que lo alimentaba **se agotó**: las entradas sólo cubren casos iniciados antes de la reforma
de 2016, y hoy **la vía para declarar abusiva una cláusula es la sentencia judicial**, no la decisión
del Presidente de UOKiK. ⇒ **Es un corpus FINITO y ya cerrado por arriba: lo que no se capture puede
no volver a publicarse en la misma forma.** ⚠️ **Fuentes secundarias y en desacuerdo sobre la fecha
exacta de reposición; `rejestr.uokik.gov.pl` da HTTP 000 en esta sesión, así que NO leí el registro
ni conté sus filas yo mismo.** La cifra de ~7.463-8.000 es **de fuente secundaria: no se venda como
medición propia.**

### ⛔ El tier que esta vertical NO tiene, y es el caro

**Ninguna** de las piezas medidas implementa (a) **el mapeo cláusula → régimen → consecuencia** (que
es lo que `P105` resuelve y **está ejecutado**, 17/17), (b) **el versionado por fecha de vigencia**,
que en este plano decide el resultado y no es un detalle — en Australia el **mismo texto** es nulidad
simple el 2023-11-08 y **infracción con tope de 100 M A$** el 2026-03-28 —, ni (c) **la lista negra
de prácticas** que el acto europeo propuesto trae en su anexo. Las tres son **reglas versionadas por
fecha**, igual que el motor de alimentos del pase 28. ⇒ **El hueco de esta vertical no es otra
plataforma: es un MOTOR DE CONSECUENCIAS con calendario**, y encaja encima de `ContractGuard` (MIT),
que ya detecta y **no sabe en qué país está**.

### 🟢 Lo que sí se puede customizar hoy

**ToS;DR** es la única plataforma comunitaria viva y a escala del plano, pero **es AGPL en todo salvo
el cliente Android** (ver `repos/trending.md § pase 30`): despliéguese aparte, consúltese por API y
cítese. **No se empaqueta dentro de un producto propietario.** Su `ToSBack3` archiva el **cambio** de
las condiciones a lo largo del tiempo, y ése es el activo que ningún detector usa: **la cláusula que
apareció el mes pasado**, no la que lleva años.

## 🆕 Pase 31 (2026-12-09) — la vertical del **CANAL INTERNO DE DENUNCIA**: por segunda vez en esta KB **el «Odoo» del plano EXISTE** — y por primera vez **su licencia te obliga a poner un cartel en el producto del cliente**

> Los pases 26, 27 y 28 cerraron con «el "Odoo" de este plano **no existe**». El pase 25 fue la
> primera excepción (un sistema de un ministerio). **Este es el segundo sí, y es más limpio que el
> primero: es un producto multi-tenant, mantenido, con reguladores entre sus usuarios.** Y trae una
> condición que ningún pase de esta KB había medido.

### 🏭 La plataforma de partida — el «Odoo» de este plano

| Plataforma | Licencia **real medida** | Repo | Pila | Qué cubre del deber | ★ |
|---|---|---|---|---|---|
| **GlobaLeaks** | **AGPL-3.0 + TÉRMINOS ADICIONALES del §7** (41.172 B) | [globaleaks/globaleaks-whistleblowing-software](https://github.com/globaleaks/globaleaks-whistleblowing-software) | Python + Tor/HTTPS, *self-hosted*, multi-tenant | **Canal interno de denuncia completo**: recepción anónima, expediente, acuse de recibo, plazos, roles de receptor. Cubre el art. 9 de la Directiva (UE) 2019/1937 | 1.535 |
| **Hush Line** | AGPL-3.0 **canónica byte-idéntica** (34.523 B) | [scidsg/hushline](https://github.com/scidsg/hushline) | Python, *self-hosted* o alojado | Línea de aviso cifrada E2E **para organizaciones e individuos**. El escalón de PyME: más barato de operar que GlobaLeaks | 140 |
| **SecureDrop** | AGPL-3.0 verbatim (insignia `NOASSERTION`) | [freedomofpress/securedrop](https://github.com/freedomofpress/securedrop) | Python + Tor, hardware dedicado | Buzón de **máximo anonimato**. Diseñado para prensa, no para RR.HH.: exige Tor y estación aparte | 3.904 |
| **OpenWhistle** | GPL-3.0 canónica (35.149 B) | [openwhistle/OpenWhistle](https://github.com/openwhistle/OpenWhistle) | — | 🥇 **El único construido EXPLÍCITAMENTE para la Directiva 2019/1937 y la HinSchG alemana** | 11 |

### 🔴🔴🔴 LO QUE LA INSIGNIA VERDE NO DICE: **GlobaLeaks exige un CARTEL VISIBLE en la interfaz**

La API de GitHub reporta `AGPL-3.0` **limpia**. El fichero mide **41.172 B** frente a los **34.520 /
34.523 B** del canónico: **+6.652 bytes / +117 líneas**, y lo que hay dentro es esto:

```
--------------------------------------------------------------------------------
                ADDITIONAL TERMS PURSUANT TO SECTION 7 OF AGPLv3
--------------------------------------------------------------------------------
```

Los términos los imponen **Hermes Center for Transparency and Digital Human Rights** y
**Whistleblowing Solutions I.S. SRL**, y su efecto operativo —citado del propio fichero— es un
**«Modified Material Notice»** con tres condiciones de **diseño de interfaz**:

1. La interfaz **debe incluir una función prominente y cómodamente accesible** para mostrar el aviso
   de material modificado.
2. El aviso **debe ser claramente visible, con tamaño de fuentes e iconos proporcionado** a la
   interfaz en que se muestre.
3. El aviso **debe estar en el mismo idioma que la interfaz de usuario**.

⇒ ***!!! **ESTO ES UNA CLÁUSULA DE MARCA DISFRAZADA DE LICENCIA, Y CAE EXACTAMENTE SOBRE EL
ENTREGABLE DE UNA CONSULTORA. Si Globant despliega GlobaLeaks personalizado bajo la marca del
cliente, la licencia obliga a que el producto final MUESTRE, de forma prominente, proporcionada y en
el idioma de la UI, que es material modificado de GlobaLeaks. No es una nota en un `NOTICE.txt`
enterrado: la condición es sobre PÍXELES QUE EL EMPLEADO DENUNCIANTE VE.*** !!!***

📌 **Y es el refinamiento del hallazgo de `enterprise` (pase 46), que midió restricciones
«incorporadas por referencia» invisibles a la sonda de bytes. Aquí es lo contrario y es mejor
noticia para el método: la restricción SÍ está en los bytes —son 6.652— pero la INSIGNIA la oculta
por completo.** La sonda es el delta de tamaño, y es gratis.

🟢 **Lo que esto NO es:** no es una puerta de pago. No aparece la frase `may only be used in
production` (sonda de `gaming` cycle 44: **0 coincidencias** en los seis ficheros del plano). **No
hay precio; hay atribución forzada en la UI.** Son dos riesgos distintos y conviene no confundirlos
ante un cliente.

### 🧭 El árbol de decisión de la vertical, que es lo que se le entrega a un cliente

| Si el cliente... | Entonces la pieza es... | Y el problema que hay que decirle en la primera reunión |
|---|---|---|
| Es público o privado ≥50 empleados **en la UE** | **GlobaLeaks** (completo) o **OpenWhistle** (nació para la Directiva) | AGPL-3.0 en los dos. En GlobaLeaks, **además el cartel en la UI** |
| Es una **PyME** o quiere coste de operación bajo | **Hush Line** | AGPL-3.0 canónica limpia. **Sin** términos añadidos |
| Es **prensa / ONG** y necesita anonimato máximo | **SecureDrop** + **Workstation** + **Client** | Exige Tor y hardware dedicado. **No** es una herramienta de RR.HH. |
| Es japonés con **>300 trabajadores** | Cualquiera de los anteriores, **pero el entregable NO es el canal** | El canal ya era obligatorio desde jun-2022. **Lo nuevo desde el 2026-12-01 es el DELITO de represalia**: lo que se construye es la **trazabilidad de la no-represalia** |
| Cotiza o opera en **EE. UU.** | **Ninguna de las anteriores por sí sola** | El riesgo no es no tener canal: es que el canal, los NDA o los acuerdos de salida **estorben la vía a la SEC** (Rule 21F-17) |
| Es brasileño **con CIPA** | **GlobaLeaks** o **Hush Line** | Lei 14.457/2022 exige **anonimato**; el canal propio basta, **no obliga a contratar plataforma externa** |

### ⚠️ Y el cero de la vertical, que es el mismo que el de la capa de agentes

**No hay una sola plataforma permisiva (MIT / Apache-2.0 / BSD) de canal de denuncia.** Las cuatro
piezas reales de esta tabla son **AGPL-3.0 (×3) y GPL-3.0 (×1)**. El vocabulario del comprador
—`ethics hotline` (6 repos), `compliance hotline` (3 repos)— **está vacío y sin licencias**.

⇒ **La vertical de este plano NO se vende como licencia de producto. Se vende como DESPLIEGUE +
INTEGRACIÓN + EXPEDIENTE DE CUMPLIMIENTO, y el copyleft es un hecho del plano, no un obstáculo
que se pueda negociar.**

## 🆕 Pase 32 (2026-12-10) — la vertical del **CONTROL DE CONFLICTO DE INTERESES**: el «Odoo» del plano **no existe en abierto**, y la plataforma que más se le acerca la publica **un ministerio** — pero es un MOTOR, no una plataforma

**Tercera vez en esta KB que hay que decir que la plataforma del plano no existe** (pases 26, 27, 28), y
la primera en que el sustituto es tan bueno que cambia la conversación. El deber se cumple con tres
capas: un libro de partes, un motor de cotejo y una compuerta. **La capa del medio está resuelta a nivel
de producción y es MIT; las otras dos no existen en abierto.**

### El tier de motor — el único que existe de verdad

| Plataforma | Licencia | Repo | Despliegue | Por qué es la vertical de este plano |
|---|---|---|---|---|
| **Splink** | **MIT** (1.076 B, titular `Ministry of Justice`) | [moj-analytical-services/splink](https://github.com/moj-analytical-services/splink) | Biblioteca Python sobre DuckDB (local), Spark, Athena o PostgreSQL | 2.630★ y *push* del 2026-12-09. **Enlace probabilístico de registros a escala de Estado, publicado por el Ministerio de Justicia del Reino Unido.** Es el «Odoo» de la capa de cotejo: estándar de facto, permisivo, mantenido, y escala del portátil al clúster sin cambiar el modelo |
| **Zingg** | 🔴 **AGPL-3.0** (34.523 B, verbatim) | [zinggAI/zingg](https://github.com/zinggAI/zingg) | Spark / Snowflake / Databricks | 1.284★. La única con interfaz **agéntica** («un *prompt* y cero configuración»). 🔴 **Copyleft de red: un libro de partes servido a varias sedes activa el § 13** |
| **Dedupe** | **MIT** (1.118 B) | [dedupeio/dedupe](https://github.com/dedupeio/dedupe) | Biblioteca Python | 4.535★, aprendizaje activo con etiquetado humano — **que es exactamente el flujo del deber**, porque el abogado tiene que decidir. ⚠️ **Sin *push* desde 2025-07-29** |

### Los dos tiers que NO existen en abierto, y lo que hay en su lugar

| Tier | Lo que el deber exige | Lo que hay en abierto | Lo que hay en propietario |
|---|---|---|---|
| **Libro de partes** (clientes, ex clientes, contrapartes, **consultas declinadas**, intereses propios de la firma, aliados) | Un registro con historia, auditable y con el dominio marcado por jurisdicción | 🔴 **Nada.** [itssaharsh/clearance](https://github.com/itssaharsh/clearance) modela la historia del despacho en FalkorDB pero **no tiene licencia**; [Kianek/conflicted](https://github.com/Kianek/conflicted) es exactamente esto y murió en 2021 | **Intapp Conflicts + Intapp Intake** (asistencia de conflictos con IA, pensado para despachos *mid-size* a Am Law); **Clio Manage** (conflictos ligados a la admisión, contactos y asuntos, desde 49 USD/usuario/mes) |
| **Compuerta y muralla** | Bloquear el acceso una vez hallado el conflicto, y poder demostrarlo | 🟡 Seis piezas, techo 1★, **tres sin licencia**: [RamiJaloudi/ethical-walls-matter](https://github.com/RamiJaloudi/ethical-walls-matter) (MIT), [netglass-io/EthicallyWalledDesktops](https://github.com/netglass-io/EthicallyWalledDesktops) (MIT, muerto en 2024), [arihaaant/ethical-wall-rag](https://github.com/arihaaant/ethical-wall-rag) (sin licencia, **muralla dentro de la búsqueda vectorial**) | Los módulos de muralla de los gestores documentales (iManage, NetDocuments) |

🥇 **Y la pieza propietaria que define el *benchmark* a batir es Intapp**, que empareja conflictos con
admisión para que el barrido ocurra **antes** de abrir el asunto. 🔵 **Dato de mercado para calibrar la
venta:** Clio pone la capa de conflictos dentro de una suite de **49 USD/usuario/mes**, es decir que
**el precio de referencia del tier bajo es muy bajo** y la oportunidad no está en vender la compuerta,
sino en el expediente de conformidad multijurisdiccional que ninguna de las dos resuelve.

### 🔴 El hueco de plataforma, dicho con precisión comercial

Ninguna de las plataformas medidas —abiertas o propietarias— **expone el dominio del barrido como
parámetro**. Todas asumen el modelo estadounidense: imputación a todo el despacho. ⇒ ***Desplegar
cualquiera de ellas tal cual en Corea sobre-bloquea (allí la restricción se pega al abogado, no al
despacho), en Japón sub-detecta (falta el registro de consultas rechazadas del § 25.2) y en Brasil
sub-detecta (faltan los despachos de cooperación permanente del art. 19 de la OAB). La personalización
no es cosmética: es la diferencia entre cumplir y no cumplir.***


## 🆕 PASE 33 (2026-12-10) — la vertical del **DERECHO DE ACCESO**: aquí la plataforma a customizar **no es jurídica**, es el sistema que GUARDA los datos — y el reparto de licencias es el inverso del esperado

**El giro de este plano respecto de los 32 anteriores.** En todos ellos la vertical era un sistema del oficio
jurídico (gestión de despacho, expediente, legislación, acta, cartera de PI) o del Estado. En el DSAR **no
hay plataforma jurídica que customizar**: el acceso se ejerce contra **el sistema que contiene los datos
personales**, que casi nunca es legal — es el LIMS del laboratorio, el ERP, el CRM, el historial. ⇒ *La
vertical de este plano es **cualquier plataforma con datos de personas**, y el entregable es el adaptador.*

### 🟢 El caso medido, y es el que hay que enseñar: plataforma **AGPL** + cumplimiento **MIT** por un tercero

| Capa | Pieza | Licencia (leída) | ★ | Estado |
|---|---|---|---|---|
| Plataforma vertical | [elabftw/elabftw](https://github.com/elabftw/elabftw) | **AGPL-3.0** (34.520 B) | **1.513** | 🟢 Muy viva: push **2026-12-10**, 14 años de historia, rama `master` |
| Adaptador DSAR | [harrytyp/elabftw-gdpr](https://github.com/harrytyp/elabftw-gdpr) | **MIT** (1.060 B, titular **TUM**) | 4 | 🟢 push 2026-11-23 |

eLabFTW es el cuaderno de laboratorio electrónico open source más usado en investigación. Contiene datos
personales de investigadores y sujetos. **Y la herramienta que contesta las solicitudes de acceso sobre esos
datos no la publica el proyecto: la publica la Technische Universität München, aparte, y en MIT.**

⇒ ***!!! **ÉSTE ES EL PATRÓN DE VERTICAL MÁS REUTILIZABLE QUE ESTA KB HA MEDIDO, Y NO POR EL REPO SINO POR LA
FORMA:** el hueco de cumplimiento de una plataforma **copyleft de red** se rellena con una herramienta
**permisiva externa** que la consulta por su API/CLI, **sin tocar el núcleo y sin contaminar el entregable**.
Es el reparto contrario al del pase 27 (allí la capa cercana al Estado era la permisiva y la comercial la
copyleft). Para Globant la consecuencia es de propuesta comercial: **se puede ofrecer cumplimiento DSAR sobre
una plataforma AGPL del cliente y entregar el adaptador bajo licencia propia** — lo que NO se puede es
modificar el núcleo AGPL y quedárselo.*** !!!

### 🧱 Las bases «tipo Odoo» de este plano, y cuál NO sirve

| Plataforma | Licencia | Sirve como base de un DSAR | Por qué |
|---|---|---|---|
| [elabftw/elabftw](https://github.com/elabftw/elabftw) | AGPL-3.0 | 🟢 **Sí, con adaptador externo** | Caso ya demostrado por `elabftw-gdpr`. Viva, mantenida, con datos personales reales |
| [ethyca/fides](https://github.com/ethyca/fides) | Apache-2.0 | 🟡 **Sólo como fork** | 🔴 `archived: true`. Es *la* plataforma del plano y está retirada: adoptarla es adoptar su mantenimiento |
| [open-privacy/dsrhub](https://github.com/open-privacy/dsrhub) | Apache-2.0 | 🟡 Referencia de diseño | Orquestación entre microservicios, pero sin commits desde 2023-05-05. Rama `master` |
| [Safran/RoPA](https://github.com/Safran/RoPA) | **GPL-3.0** | 🔴 **No** | Muerto desde 2018-12-14. Además GPL: para una app web entregada al cliente obliga a liberar el derivado |
| Laravel + [laravel-lgpd-records](https://github.com/jeffersongoncalves/laravel-lgpd-records) | MIT | 🟢 **Sí, y es la vía más limpia** | **La «vía Odoo» real de este plano:** framework mainstream + paquete MIT con la semántica jurídica (`art. 37`) ya modelada. Riesgo: mantenedor único |

🔵 **La fila que un lector apresurado elegiría mal es la segunda.** `fides` tiene 484★, Apache-2.0 canónica
verificada byte a byte y el push más reciente de los tres orquestadores (2026-08-06). **Todo eso es cierto y
es irrelevante: está archivado.** Ver `3033-R1` y `3033-R8`.

### 🔴 Hueco de vertical declarado: **no existe plataforma abierta de DSAR con el plazo por jurisdicción**

Ninguna de las plataformas de arriba —ni las dos archivadas— modela el **plazo** como propiedad de la
jurisdicción del interesado. El reloj de Corea (10 días), Brasil (15), California (45+45) y la UE (1 mes +2)
difieren en **factor 9**, y la única pieza del plano que menciona el plazo en su descripción
(`MrLouisWright/dsar-warden`, MIT, 2★) **codifica el mes europeo**. ⇒ ***Desplegar cualquiera de estas
plataformas tal cual en Seúl incumple el día 11 con el expediente impecable; en São Paulo ignora que la LGPD
exige además una **respuesta simplificada inmediata** que ninguna modela; y en California no emite el **acuse
de recibo de 10 días hábiles**, que es un acto distinto de la respuesta. La personalización no es cosmética:
es la diferencia entre cumplir y no cumplir.***

## 🆕 PASE 34 (2026-12-10) — la vertical del **AGOTAMIENTO Y LA REVENTA DE LA LICENCIA**: tercera vez en 34 pases que el «Odoo» del plano **EXISTE**, primera vez que existe con **15.362★** — y el **QUINTO veredicto** de esta página es que la plataforma está completa salvo en los tres campos que la ley exige

**Las dos veces anteriores que el «Odoo» de un plano existió en esta página** —la que mantiene un ministerio
(L1260) y la del pase 31, cuya licencia obliga a poner un cartel en el producto del cliente (L1567)— **el
problema era la licencia o el mantenedor. Aquí no.** La plataforma existe, es grande,
está viva, y el hueco es **un campo de datos que ninguna de las seis candidatas tiene**.

### El tier de plataformas: seis candidatas reales, todas copyleft

| Plataforma | Repo | Licencia (bytes leídos) | ★ | `pushed_at` | Lo que ya hace del plano | Lo que le falta |
|---|---|---|---|---|---|---|
| **Snipe-IT** | [grokability/snipe-it](https://github.com/grokability/snipe-it) | **AGPL-3.0** (34.519 B) | **15.362** | 2026-12-10 | Activos y **licencias**: asientos, asignación a usuario/activo, fecha de compra, proveedor, coste, adjuntos | **sin campo de transferibilidad, sin prueba de baja de la copia, sin cadena de título** |
| **GLPI** | [glpi-project/glpi](https://github.com/glpi-project/glpi) | **GPL-3.0** (35.148 B) | 6.731 | 2026-12-10 (rama **`12.0/bugfixes`**) | CMDB + seguimiento de licencias + service desk + ITIL | igual; además la rama por defecto **no es `main`** |
| **shelf.nu** | [Shelf-nu/shelf.nu](https://github.com/Shelf-nu/shelf.nu) | **AGPL-3.0 con enclave** `apps/companion/` (35.233 B) | 3.066 | 2026-12-10 | Gestión de activos moderna, QR, custodia | no modela licencia como derecho, sólo como activo |
| **ITFlow** | [itflow-org/itflow](https://github.com/itflow-org/itflow) | **AGPL-3.0** (34.523 B) | 1.088 | 2026-12-10 | PSA para MSP: cliente, contacto, proveedor, activo, **licencia**, dominio, certificado | el MSP revende servicio, no licencias; sin cadena de título |
| **FOSSology** | [fossology/fossology](https://github.com/fossology/fossology) | **GPL-2.0** (44.620 B) | 1.065 | 2026-12-10 | Cumplimiento de licencias **del código propio** | el objeto equivocado: mira tu código, no tu contrato |
| **DejaCode** | [aboutcode-org/dejacode](https://github.com/aboutcode-org/dejacode) | **AGPL-3.0** (34.639 B) | 53 | 2026-12-08 | Cumplimiento de licencias e integridad de cadena de suministro | igual que FOSSology, y con 53★ |

### 🥇🥇🥇 EL QUINTO VEREDICTO DE ESTA PÁGINA (el cuarto lo registró el pase 28 en la L1437)

⇒ ***!!! **La plataforma a customizar de este plano existe, tiene 15.362 estrellas, se actualizó hoy, y modela
todo el ciclo de vida de una licencia salvo exactamente los tres campos sobre los que se decide un litigio de
reventa:** (1) **¿es transferible?** —la cláusula del EULA, que en North America DECIDE el caso
(`Vernor v. Autodesk`, 621 F.3d 1102, 9.º Cir. 2010)—; (2) **¿dónde se vendió por primera vez y a quién?** —la
cadena de título, que en EMEA es lo que agota el derecho (`UsedSoft` C-128/11; `ValueLicensing`
[2026] EWCA Civ 872)—; y (3) **¿se inutilizó la copia del cedente?** —la condición de `UsedSoft`, que Japón
convierte en requisito probatorio («el agotamiento se aplica si las copias originales se borran»).
**El libro mayor de licencias más usado del mundo abierto no tiene un campo para ninguna de las tres.*** !!!

🟢 **Y eso convierte el encargo en algo concreto y pequeño:** no hay que escribir una plataforma. Hay que
escribir **una extensión de tres tablas** sobre Snipe-IT o GLPI — `transferability` (cláusula + cita + veredicto
por jurisdicción), `title_chain` (vendedor, fecha, territorio de primera venta, perpetua sí/no, divisible
sí/no) y `extinction_proof` (acta de inutilización, firmada y fechada). **El plano no necesita un «Odoo»:
necesita tres tablas y un dictamen.**

### 🔴 La licencia es el precio de entrada, y aquí no hay escapatoria permisiva con masa

**6 de 6 candidatas son copyleft** (4 AGPL-3.0, 1 GPL-3.0, 1 GPL-2.0). Las permisivas del mismo tier existen y
techan en un dígito: [enesyaks/ITACM](https://github.com/enesyaks/ITACM) (**MIT**, 1.072 B, **9★**, push
2026-11-23, con recibos de entrega imprimibles) y [zndr88/LicenseTrack](https://github.com/zndr88/LicenseTrack)
(**13★**, insignia `NOASSERTION` y **sin fichero de licencia bajo 13 nombres** ⇒ 🔴 **no utilizable**).
📌 **Consecuencia para el encargo, dicha sin rodeos: con AGPL-3.0 el libro mayor de licencias del cliente,
desplegado como servicio, arrastra la obligación de ofrecer el fuente a sus usuarios.** Para un despacho o un
departamento legal interno eso suele ser aceptable (los usuarios son la propia organización); para un producto
SaaS que Globant quiera revender, **no lo es**, y la alternativa real no es «buscar otra plataforma» sino
**patrocinar `ITACM` hasta que sea viable o construir las tres tablas sobre un núcleo propio**.

### 🟢 Lo que sí es permisivo y sirve de verdad en esta vertical

El tier que **describe** software es permisivo entero y se compone encima sin contaminar:
[anchore/syft](https://github.com/anchore/syft) (Apache-2.0, 10.043★),
[aboutcode-org/scancode-toolkit](https://github.com/aboutcode-org/scancode-toolkit) (**Apache-2.0 AND
CC-BY-4.0**, 2.695★ — ⚠️ los **datos** son CC-BY-4.0, atribución obligatoria si redistribuyes el corpus de
reglas), [microsoft/sbom-tool](https://github.com/microsoft/sbom-tool) (MIT, 2.102★),
[oss-review-toolkit/ort](https://github.com/oss-review-toolkit/ort) (Apache-2.0, 2.130★) y
[spdx/tools-python](https://github.com/spdx/tools-python) (Apache-2.0, 261★).
⚠️ **Pero mide el objeto equivocado para este plano:** te dice qué software TIENES INSTALADO, no qué DERECHOS
COMPRASTE. **El SBOM es un inventario de bits; el expediente de reventa es un inventario de títulos.** Esta es
la frase que separa las dos mitades de la vertical, y es la razón de que el tier permisivo no cierre el hueco.

## 🆕 Pase 37 (2026-12-12) — la vertical del **SUJETO AUTORIZADO**: el «Odoo» de este plano **existe, lo publica un TRIBUNAL, y está en DOMINIO PÚBLICO** — pero GitHub dice que su licencia está «sin determinar»

### 🥇🥇🥇 La plataforma del plano: `ustaxcourt/ef-cms`

| Campo | Medido el 2026-12-12 |
|---|---|
| Handle | [`ustaxcourt/ef-cms`](https://github.com/ustaxcourt/ef-cms) |
| ★ | **111** (el más estrellado de los sistemas de gestión de casos censados) |
| Qué es | *An Electronic Filing / Case Management System* — **el sistema real de presentación electrónica y gestión de casos del Tribunal Fiscal de los Estados Unidos** |
| Insignia GitHub | **`NOASSERTION`** |
| Licencia **leída por bytes** | `LICENSE.md`, **1.327 B**, rama `master`: **obra del gobierno de EE. UU. → DOMINIO PÚBLICO** en EE. UU., **más renuncia mundial por CC0 1.0 Universal** |

🔴 **DÉCIMA causa distinta de `NOASSERTION` en esta KB, y es la más extrema de las diez:** no es una
licencia ambigua, es **la ausencia deliberada de derechos** — dominio público por ser obra del
gobierno federal **y** dedicación CC0 para el resto del mundo, es decir **doble base jurídica para lo
mismo**. ⇒ **Lo más reutilizable que puede existir, clasificado como «no se sabe».**

🥇 **Y por qué este hallazgo es el del plano y no una curiosidad de licencias:** el Anexo III del
Reglamento (UE) 2024/1689 fija el alto riesgo por el **sujeto** — la IA usada **«por una autoridad
judicial o en su nombre»**. ⇒ **Aquí está, en abierto y sin restricción alguna, el software de una
autoridad judicial real.** 📌 **Es el sustrato exacto sobre el que un despliegue cae en el régimen de
alto riesgo europeo, disponible sin pedir permiso a nadie.**

### 🧩 El reparto de la vertical, medido

| Plataforma | ★ | Licencia | Personalizable con IA encima | Veredicto |
|---|---:|---|---|---|
| [`ustaxcourt/ef-cms`](https://github.com/ustaxcourt/ef-cms) | 111 | **Dominio público + CC0 1.0** (leído por bytes) | ✅ sin restricción | **La plataforma del plano** |
| [`Mahender22/legal-mcp`](https://github.com/Mahender22/legal-mcp) | 69 | **MIT** · `1.020 B/fe2a9817987f` (crudo **1.065 B**) | ✅ | Servidor **MCP** jurídico de EE. UU.: jurisprudencia, citas y gestión de despacho **ya expuestas como herramientas de agente** |
| [`open-legal-products/mike`](https://github.com/open-legal-products/mike) | ~4.363 | `AGPL-3.0` | ⚠️ copyleft de red | La plataforma más grande del sector, **inadoptable sin liberar el producto del cliente** |
| [`4csolutions/casecentral`](https://github.com/4csolutions/casecentral) | 25 | `GPL-3.0` (insignia; **sin fichero legible en 3 ramas × 4 nombres**) | 🔴 | *Legal Practice Management*; **licencia no verificable por bytes** |
| [`GeoBrodas/adalat-court-management`](https://github.com/GeoBrodas/adalat-court-management) | 8 | `MIT` (insignia) | ✅ | Gestión de causas (alta, registro, retirada) — **APAC** |
| [`YASAM1/open-case-manager`](https://github.com/YASAM1/open-case-manager) | 0 | `MIT` (insignia) | ✅ | CRM+CMS para despacho pequeño; **el autor lo declara proyecto de aprendizaje** |

### ⚖️ **SEXTO veredicto** de esta página

**La plataforma a customizar de este plano NO es un producto jurídico privado: es el sistema de un
TRIBUNAL, y está en dominio público.** Los cinco veredictos anteriores de esta página midieron si el
«Odoo» del plano existía; este mide algo distinto y más incómodo: **existe, es gratis, es
irrestricto — y precisamente por eso coloca a quien lo despliegue en la casilla de alto riesgo del
Anexo III europeo.**

⇒ 🔴 **El riesgo de esta vertical se ha dado la vuelta.** En los planos anteriores el obstáculo era la
LICENCIA (AGPL, copyleft, `NOASSERTION`). **Aquí no hay obstáculo de licencia ninguno y el obstáculo
es REGULATORIO**: el art. 25 convierte en **proveedor** a quien cambie la finalidad prevista, de modo
que **adaptar `ef-cms` para que asista a un juez europeo convierte al integrador o al cliente en
fabricante de un sistema de alto riesgo**.

📌 **Cómo se vende, en una frase:** *«el código del tribunal es gratis; lo que cuesta es el expediente
de conformidad que su uso dispara»*. **Y es defendible, porque las dos mitades están medidas:
1.327 B de dominio público por un lado, 95 obligaciones con fecha 2027-12-02 por el otro.**

### 🪦 Lo que esta vertical NO tiene

- **Ningún registro abierto de credencial letrada** en ninguna de las cuatro regiones: el padrón
  colegial no es software libre en ningún sitio medido. **El `gate` de «¿es abogado?» hay que
  construirlo contra una fuente cerrada.**
- **Ninguna plataforma con el deber del sujeto incorporado**: ni `ef-cms` ni `legal-mcp` ni `mike`
  tienen un campo para «quién supervisó esta salida», que es el dato que la OAB, la SRA y el art. 14
  acabarán pidiendo. ⇒ **Es el hueco de producto de esta vertical, y es el mismo en las cuatro
  regiones.**
- `casecentral` **no pudo verificarse por bytes** (3 ramas × 4 nombres de fichero, todos 404). Se
  anota por insignia **y se marca**.


## 🆕 Pase 38 (2026-12-12) — la vertical del **DERECHO A LA REVISIÓN HUMANA**: por primera vez en 38 pases **la plataforma a customizar no es un producto, es una COLA DE TRABAJO HUMANO** — y el «Odoo» de este plano **no puede existir**

### 🔴 El veredicto de la vertical, y es distinto de los 37 anteriores

En los planos anteriores esta página buscaba **un sistema real, permisivo y customizable** sobre el
que poner IA encima (Odoo para ERP, OpenMRS para salud, Moodle para educación). **En este plano la
búsqueda no falla por escasez: falla por CATEGORÍA.** El deber del art. 22 no se satisface con un
sistema que **decide**; se satisface con un sistema que **registra que decidió una persona**. ⇒
📌 **Lo que hay que customizar aquí es un GESTOR DE CASOS / COLA DE TRABAJO con expediente
auditable, y eso sí existe en abierto y permisivo — sólo que nadie lo vende como «cumplimiento del
art. 22».**

### 🟢 Las plataformas que SÍ sirven de base — y ninguna es jurídica

| Plataforma | Qué es | Licencia | Por qué sirve para este deber | Riesgo |
|---|---|---|---|---|
| **A2J Author** ([`CCALI/a2jauthor`](https://github.com/CCALI/a2jauthor)) | Autoría y ejecución de entrevistas guiadas y ensamblado documental, publicado por **CALI / IIT Chicago-Kent** | **AGPL-3.0 con preámbulo** (35.614 B) ⚠️ rama `develop` | Es lo más cercano a un **flujo con expediente** en el dominio jurídico abierto: entrevista → documento → traza | 🟡 **AGPL**: exige análisis antes de embarcar en SaaS de cliente |
| **CourtListener** ([`freelawproject/courtlistener`](https://github.com/freelawproject/courtlistener)) | Plataforma de datos judiciales del Free Law Project | **AGPL-3.0** (`LICENSE.txt` 35.140 B) | La capa de **fuente citable** del expediente: una decisión re-emitida que cita mal es peor que no citar | 🟡 **AGPL** |
| **Mike OS** ([`open-legal-products/mike`](https://github.com/open-legal-products/mike)) | Plataforma jurídica autoalojable estilo Harvey, **4.608★**, push **hoy** | 🟢 **MIT** (1.082 B, verificado por bytes) | **La única plataforma jurídica abierta, grande, activa Y PERMISIVA del dominio.** Base realista para montar el expediente encima | 🟢 bajo |
| **Giskard** ([`Giskard-AI/giskard`](https://github.com/Giskard-AI/giskard)) | Pruebas y evaluación de modelos | **Apache-2.0** (11.352 B) | Produce la **evidencia** que el expediente debe adjuntar | 🟢 bajo |

🥇🥇 **EL HALLAZGO DE LA VERTICAL: `open-legal-products/mike` es MIT y la fuente secundaria lo daba
por AGPL-3.0.** Un descarte por licencia basado en el *roundup* de oct-2026 **habría tirado la mejor
base del dominio** — y además **las estrellas subieron de 4.363 (2026-10-20) a 4.608**, con push
**del propio 2026-12-12**. ⇒ 📌 **En esta vertical, verificar la licencia por bytes no es higiene:
es la diferencia entre tener plataforma y no tenerla.**

### 🔴 Lo que esta vertical NO tiene, dicho sin rodeos

**Ninguna** de las cuatro plataformas de arriba tiene:
1. un campo para **el revisor humano identificado** (requisito de Chile y Corea; **no** de Brasil);
2. un **reloj del art. 12(3)** con naturaleza `deadline` distinguible de un `window`;
3. un estado **«decisión re-emitida»** (el verbo coreano del art. 37-2) frente a «confirmada»;
4. la marca de que la revisión **no fue un re-cómputo** — el requisito que la doctrina chilena
   exige expresamente y que **ninguna herramienta del mundo registra hoy**.

⇒ 🥇 **Esos cuatro campos SON el producto de esta vertical.** Son cuatro columnas y una máquina de
estados (`P144`), no una plataforma nueva. 📌 **Y es el mismo hueco en las cuatro regiones, con
distinto nivel de obligatoriedad — razón de más para construirlo UNA vez y conmutarlo por país
(`P141`).**

### ⚠️ Nota de descarte, con su causa

🔴 **`SeldonIO/alibi` queda EXCLUIDO de esta vertical** aunque sea la librería de explicabilidad más
conocida del plano: **Business Source License**, que prohíbe incorporarla a productos o servicios
vendidos a terceros. **GitHub la etiqueta `NOASSERTION`.** ⇒ **Un `NOASSERTION` en esta página se
abre y se lee SIEMPRE: en el pase 37 escondía dominio público (lo más permisivo que existe) y en el
38 esconde una prohibición expresa. La insignia no predice en ninguna dirección** (`3038-R4`).

## 🏭 Pase 39 (2026-12-13) — verticales del plano de la **PORTABILIDAD**: el instrumento más fuerte del mundo **no es un derecho de datos personales**, y la plataforma que lo cumple **no existe**

### 🥇🥇 EL HALLAZGO DE VERTICAL DEL PASE: **COREA CONSTRUYÓ LA INFRAESTRUCTURA, NO SÓLO LA NORMA**

Ninguna otra jurisdicción medida en 39 pases ha hecho esto: **Corea creó una CATEGORÍA LEGAL DE
INTERMEDIARIO** —las *«data management agencies»*— y una **plataforma pública de soporte,
`OnMyData`**, cuya **segunda fase de construcción se completó en enero de 2026**. **El art. 35-2 de
la PIPA no se cumple con un botón de descarga: se cumple enchufándose a un intermediario
autorizado.**

| Sector | Estado medido | Fecha |
|---|---|---|
| **Sanidad** | **387 instituciones** (50 iniciales **+ 337 hospitales generales**) | mar-2026 |
| **Energía** | incorporado: consumo de **electricidad y gas** | 2026-06-01 |
| **Educación y empleo** | borrador de ampliación; consulta pública 2026-06-30 → 2026-08-10; **proyecto demostrador de intermediario MyData con KISA** | 2026-07-14 |
| **Todos los sectores privados** | ⚠️ **DISCREPANCIA DE FECHA SIN RESOLVER** | decreto promulgado **2026-02-19**, efectos «en principio» **2026-08-20** (Bae Kim & Lee) **frente a** expansión a todos los sectores **2027-02-20** (prensa coreana, dic-2026) |

🔴 **Se imprime la discrepancia, no se resuelve** (`3039-G5`): las dos fuentes son secundarias y
pueden referirse a fases distintas del mismo decreto. **Ninguna fecha de este cuadro debe ir a una
propuesta sin verificarla contra el decreto.**

🥇 **Y el detalle de diseño que vale más que el calendario:** bajo la reforma, **el obligado no puede
rechazar sin causa justificada una solicitud hecha por medio de un agente**, y **el agente debe
entregar el dato al titular sin ALMACENARLO**. ⇒ 📌 **Eso es una restricción de arquitectura, no de
cumplimiento: prohíbe el patrón «intermediario que cachea» que cualquier equipo construiría por
defecto.** Es la misma familia de hallazgo que el verbo coreano del pase 38 (`T209-legal`): **Corea
es, otra vez, la única jurisdicción que especifica el ESTADO FINAL del dato.**

### 🥇 EL OTRO INSTRUMENTO QUE NADIE TRATA COMO PORTABILIDAD: **EL DATA ACT, Y NO ES DE DATOS PERSONALES**

**Reglamento (UE) 2023/2854, aplicable desde 2025-09-12.** Es el único instrumento del plano que
porta **datos NO personales**, y el único con **obligaciones contractuales exigibles a un proveedor
de software**:

- **Conmutación (cap. VI):** hay que **retirar los obstáculos contractuales y técnicos** al cambio
  de proveedor, con **terminación con un preaviso máximo de dos meses**, y **alcanza a contratos
  firmados ANTES de septiembre de 2025**, cualquiera que fuese el plazo mínimo pactado.
- **Cargos:** limitados a los **costes directos** del proveedor **hasta 2027-01-12** y, a partir de
  ahí, **prohibidos** en general. Las penalizaciones por terminación anticipada **siguen siendo
  posibles** bajo condiciones.
- 🥇 **La obligación que es directamente un entregable:** el contrato debe contener una **lista
  EXHAUSTIVA de todas las categorías de datos y activos digitales que pueden portarse**.
- **Ámbito:** **SaaS, IaaS, PaaS y servicios *edge***, y también **servicios hechos a medida** que no
  se ofrecen a escala comercial amplia.

⇒ 🔴 **Y el hueco de vertical: CERO piezas abiertas del Data Act en el barrido** (`3039-G3`). **El
instrumento con la fecha más cercana del plano —13 meses— no tiene una sola implementación abierta.**

### 🏭 Plataformas reales sobre las que apoyarse, con lo que cada una NO cubre

| Plataforma | Licencia | Qué aporta al plano | 🔴 Qué NO cubre |
|---|---|---|---|
| **Drupal** · módulo [`gdpr_export`](https://www.drupal.org/project/gdpr_export) | GPL (política de Drupal) | **La pieza vertical más madura del plano**: deja al usuario exportar sus propios datos para los **arts. 15 y 20** | Su propia documentación advierte que **los campos y entidades de módulos de terceros exigen código adicional** ⇒ el export es completo sólo en el núcleo |
| [data-privacy-stack/presidio](https://github.com/data-privacy-stack/presidio) | **MIT** | Des-identifica el export para no filtrar **datos de terceros**, que es el límite del art. 20(4) | No es portabilidad: es el filtro que la hace lícita |
| [dtinit/data-transfer-project](https://github.com/dtinit/data-transfer-project) | **Apache-2.0** | Modelos y protocolos de transferencia **entre proveedores** | **early-stage** por su propio README; no es producto desplegable |
| [opengdpr/OpenDSR](https://github.com/opengdpr/OpenDSR) | **Apache-2.0 por bytes** | Esquema inter-empresa de solicitudes | **Dormido desde 2020-07-30** |
| [aleph-garden/quadpod](https://github.com/aleph-garden/quadpod) | **MIT** | Almacén personal **Solid** vivo: el destino del export | No implementa el art. 20 |

### 🔴 EL HUECO DE VERTICAL, DECLARADO CON SU NOMBRE

**No existe un «Odoo de la portabilidad»**: ninguna plataforma vertical, con licencia permisiva y
gobernanza clara, que resuelva **las tres piezas juntas** —el export por sujeto, el reloj del
art. 12(3)/12(6) y la transmisión del art. 20(2)—. Lo que hay es un **módulo de CMS** (Drupal,
GPL), un **marco early-stage** (`dtinit`, Apache-2.0) y **nueve artefactos de un solo autor**.
📌 **Y es coherente con `3039-R1`: un deber que se descarga con un fichero no necesita plataforma,
necesita una *feature*; por eso el mercado de plataforma no se ha formado y probablemente no se
forme.** 🎯 **Lo vendible no es la plataforma ausente: es el ARNÉS que certifica el export que el
cliente ya tiene a medias** (`P148`).

## 🆕 Pase 40 (2026-12-15) — plataformas reales del plano del **e-filing**: lo que un estudio puede personalizar con IA encima

> **Criterio de esta sección (constante desde el pase 1): una plataforma entra si es un SISTEMA REAL
> que se despliega y se personaliza, no una librería.** Odoo para ERP, OpenMRS para salud, Moodle
> para educación — y aquí, lo equivalente en justicia.

| Plataforma | Repo / fuente | Licencia | `pushed_at` | Qué es y dónde encaja la IA encima |
|---|---|---|---|---|
| **docassemble** | [jhpyle/docassemble](https://github.com/jhpyle/docassemble) | **MIT** · `1.020 B / fe2a9817987f` (palabras) · `1.022 B / 21a2121221d2` (bytes) ⚠️ el fichero está en `LICENSE.txt`, **no** en `LICENSE` (que da 404) | ★**1.026** · 2026-12-13 | **El Odoo de la justicia asistida.** Plataforma de entrevistas guiadas que produce documentos judiciales. Es el sistema sobre el que se despliega TODO el e-filing abierto estadounidense. **IA encima:** redacción asistida del escrito antes de que el proxy lo presente |
| **Assembly Line (Suffolk LIT Lab)** | [SuffolkLITLab/docassemble-AssemblyLine](https://github.com/SuffolkLITLab/docassemble-AssemblyLine) | **MIT** · `1.020 B / fe2a9817987f` | 2026-12-11 | ★75. **Distribución curada de docassemble para formularios de tribunal**, con tema, componentes y pruebas (`ALKiln` ★18). **IA encima:** `SuffolkLITLab/prompts` (★27, MIT) ya es exactamente eso |
| **EfileProxyServer** | [SuffolkLITLab/EfileProxyServer](https://github.com/SuffolkLITLab/EfileProxyServer) | **MIT** · mismo par | 2026-12-11 | ★6. **El EFSP abierto**: habla ECF v4 con el tribunal por un lado y con la entrevista guiada por el otro. **Es la pieza que un estudio despliega y adapta por jurisdicción** |
| **Domibus (eDelivery / AS4)** | [muell16/domibusConnector](https://github.com/muell16/domibusConnector) · mirrors `betagouv/domibus`, `ryanbnl/domibus` | **NOASSERTION** / EUPL-1.2 en forks | 2024-01-29 … 2026-12-05 | **El punto de acceso AS4 de la Comisión Europea**, sustrato de **e-CODEX**. ⚠️ **El upstream NO vive en GitHub** (está en los repos de la CE); lo que hay aquí son espejos y conectores |
| **PJe (Processo Judicial Eletrônico)** | ecosistema: [chapirousIA/pje-mcp-server](https://github.com/chapirousIA/pje-mcp-server), [marcosmarf27/pje-cli](https://github.com/marcosmarf27/pje-cli), [MrSchrodingers/pje_headless](https://github.com/MrSchrodingers/pje_headless) | MIT · AGPL-3.0 · NOASSERTION | 2026-11-29 … 2026-06-19 | **El sistema judicial electrónico obligatorio de Brasil.** ⚠️ **El PJe en sí es del CNJ y no se distribuye como repo público de GitHub**; lo abierto es la **capa cliente**, y es la más rica de las cuatro regiones |
| **XJustiz (ERV alemán)** | [digidigital/openXJV](https://github.com/digidigital/openXJV) · [digitalservicebund/a2j-xjustiz-bridge](https://github.com/digitalservicebund/a2j-xjustiz-bridge) | GPL-3.0 · MIT | 2026-06-18 · 2026-12-10 | **El estándar XML obligatorio del tráfico jurídico electrónico alemán** (§130a ZPO). Lo abierto son visores, validadores y puentes |

**6 filas, 6 plataformas reales.**

### 🔴🔴 EL HALLAZGO DE ESTA SECCIÓN, Y ES UNA ASIMETRÍA DE PROPIEDAD, NO DE MADUREZ

**En las cuatro jurisdicciones medidas, la PLATAFORMA es del Estado y lo abierto es el CLIENTE.**
PJe es del CNJ, XJustiz es del *Bund-Länder*, ECF es de OASIS, Domibus es de la Comisión. **Ninguna
de las cuatro es un repo que un estudio pueda forkear.**

⇒ 🥇 **`3040-R4`: en el deber con interfaz ajena, el open source NO ocupa la plataforma: ocupa el
BORDE.** Es exactamente lo contrario de ERP (Odoo ES la plataforma) y de salud (OpenMRS ES la
plataforma). 📌 **Consecuencia directa de encargo: aquí no se vende "implantación de la plataforma",
se vende INTEGRACIÓN, y la unidad de trabajo es la JURISDICCIÓN, no el cliente.**

## 🆕 Pase 41 (2026-12-15) — plataformas verticales de **PROPIEDAD INDUSTRIAL** (el «Odoo» del expediente de PI)

> **Verificadas el 2026-12-15**: presencia por `git ls-remote` (rc=0), metadatos por rodeo
> `search/repositories`, licencia **leída por bytes** cuando `raw.githubusercontent.com` la sirve.
> **`pushed_at` en toda fila** (`2054-R7`).

| Plataforma | Repo | Licencia (leída) | Región | ★ / `pushed_at` | Qué se puede customizar encima |
|---|---|---|---|---|---|
| 🥇 **phpIP** | [jjdejong/phpip](https://github.com/jjdejong/phpip) | 🔴 **GPL-3.0** *(por metadato; `LICENSE` no servido por raw)* | EMEA | **58** / **2026-09-25** | **Gestor de cartera y *docketing* de patentes, marcas y diseños — el único sistema de expediente de PI maduro y abierto del censo.** Laravel/PHP, nueve años de historia. Es a la PI lo que Odoo al ERP: **el sustrato donde enchufar IA de clasificación, vigilancia de plazos y extracción de resoluciones de oficina.** 🔴 **GPL-3.0: el derivado se entrega abierto. Decide la arquitectura ANTES de prometer entregable cerrado — IA por servicio externo, no enlazada.** |
| **US Tax Court EF-CMS** | [ustaxcourt/ef-cms](https://github.com/ustaxcourt/ef-cms) | 🟢 **Dominio público EE. UU. + CC0 1.0** (`LICENSE.md` 1.327 B medido hoy) | North America | **111** / **2026-12-15** | **Presentación electrónica + gestión de expedientes de un tribunal federal, en producción.** El sustrato **más permisivo que esta flota ha ubicado en cualquier industria**: se customiza y se entrega **sin atribución ni apertura obligatorias**. *(Ya catalogado en pases previos; se re-lista porque el censo del p40 lo omitió y porque hoy tiene push.)* |
| **Mike OS** | [open-legal-products/mike](https://github.com/open-legal-products/mike) | 🟢 **MIT** (1.023 B `f9c4c77baa38`) | North America | **4.612** / **2026-12-15** | Plataforma de IA legal autoalojable (Docker Compose). 🔴 **Corrección de licencia respecto de la reseña más citada, que la da como AGPL-3.0: el `LICENSE` leído por bytes es MIT.** ⚠️ La propia cobertura advierte de **no subir documentos de cliente a la demo alojada**: para materia confidencial, **sólo autoalojada**. |
| **NIEM toolbox** | [niemopen/niem-toolbox](https://github.com/niemopen/niem-toolbox) | 🟢 **Apache-2.0** | North America | 2 / 2025-11-20 | Modelado y validación de mensajes **NIEM**, sustrato de **ECF 5.0**. No es plataforma de usuario: es la pieza que hace que un escrito electrónico valide. |

### 🔴 El hueco de plataforma de este plano, declarado en vez de rellenado

**No existe plataforma abierta de PRESENTACIÓN internacional.** Hay gestor de cartera (`phpip`), hay
clientes de lectura (14 repos, 557 ★) y hay sistema de tribunal nacional (`ef-cms`), pero **entre el
expediente del despacho y el ePCT/Madrid e-Filing de la OMPI no hay nada abierto**: ni generador de
la solicitud, ni validador del juego de documentos, ni transporte. **Nueve repos y ocho estrellas en
toda la mitad de escritura** (`3041-R1`).
🎯 **Es la nominación de producto de este pase, y es la más limpia que esta KB ha podido formular:
el conector entre `phpip` (cartera) y el artefacto de depósito OMPI.** El esquema es público, el
deber es universal y obligatorio, el tier abierto está vacío, y **la pieza no requiere acceso
privilegiado a ninguna oficina: requiere leer un esquema y construir un XML.**
⚠️ **Con la limitación honesta por delante: el texto normativo del Estándar ST.26 y las
Instrucciones Administrativas del PCT NO son accesibles desde esta sesión** — `www.wipo.int` da
**HTTP 403 `connect_rejected` por política de red en 3 de 3 rutas** (`41-P11`). **Quien construya
esto necesita el esquema oficial, y esta KB no ha podido leerlo: se declara como dependencia
externa, no como detalle.**

## 🆕 Pase 42 (2026-12-17) — plataformas reales del **DEBER DE LECTURA**: lo que se despliega y se personaliza con IA encima

> **El «Odoo» de este plano no es un ERP: es un SERVICIO DE CRIBADO que se autoaloja.** Verificado el
> 2026-12-17 con el `default_branch` pedido antes y la licencia leída por bytes.

### 🏭 Las cinco plataformas que un estudio puede desplegar hoy

| # | Plataforma | Repo | Rama | Licencia (bytes) | ★ | Qué se despliega | Qué se le cuelga encima |
|---|---|---|---|---|---|---|---|
| 1 | **Watchman** | [`moov-io/watchman`](https://github.com/moov-io/watchman) | **`master`** | **Apache-2.0** (11.357 B) | **539** | Servicio HTTP de cribado que **descarga y refresca** OFAC SDN + BIS | Umbral de similitud propio, cola de adjudicación de falsos positivos, explicación del *match* con LLM |
| 2 | **yente** | [`opensanctions/yente`](https://github.com/opensanctions/yente) | `main` | **MIT** (1.092 B) | 195 | API de *matching* sobre FollowTheMoney | Resolución de entidad y desambiguación asistida 🔴 **requiere corpus: ver advertencia** |
| 3 | **docassemble** | [`jhpyle/docassemble`](https://github.com/jhpyle/docassemble) | **`master`** | **MIT** (1.085 B) | **1.027** | Plataforma de **entrevistas guiadas y ensamblado documental** jurídico | Redacción del escrito con LLM, extracción de datos del cliente, traducción |
| 4 | **Mike** | [`open-legal-products/mike`](https://github.com/open-legal-products/mike) | `main` | 🟢 **MIT** (1.082 B · `f938640f1f70`) | **4.625** | Plataforma tipo Harvey **autoalojable** (build propio + app alojada) | 🥇 **El que la web daba por AGPL y es MIT: la base permisiva más grande del legal-AI abierto de 2026** |
| 5 | **CourtListener** | [`freelawproject/courtlistener`](https://github.com/freelawproject/courtlistener) | `main` | 🔴 **AGPL-3.0** (35.140 B leídos) | 1.094 | Plataforma de investigación jurisprudencial | **Copyleft fuerte** ⇒ sirve como fuente y como referencia, **no como base de un entregable cerrado** |

### 🔴 LA ADVERTENCIA QUE HAY QUE LEER ANTES DE ELEGIR ENTRE LA FILA 1 Y LA FILA 2

- **Fila 1 (`watchman`)**: consume **listas primarias de gobierno** ⇒ **artefacto íntegramente
  redistribuible**. Cobertura: sobre todo **OFAC/BIS** (medido en su README: OFAC ×23, SDN ×5,
  BIS ×4, UE ×1, ONU ×1).
- **Fila 2 (`yente`)**: consume el **corpus de OpenSanctions**, cuyos **datos son CC BY-NC 4.0**
  aunque el código sea MIT. **Su definición de «comercial» incluye cribar a tus propios clientes.**
  Cobertura: mucho mayor, **PEP incluido**.

📌 **La decisión no es técnica, es de compra, y se toma ANTES de escribir el pipeline:** amplitud de
cobertura (fila 2, de pago para uso comercial) contra redistribuibilidad total (fila 1, gratis y
permisiva pero con cobertura OFAC-céntrica). 🟢 **Camino intermedio medido:**
[`AbgarSim/sieve-aml`](https://github.com/AbgarSim/sieve-aml) (**MIT**, 23 ★, empujado **hoy**) es el
único repo del plano que implementa **OFAC · SDN · BIS · SECO · UE consolidada · OFSI · ONU** sobre
listas primarias, sin corpus de pago. **Es pequeño (23 ★) y por eso se nombra como PUNTO DE PARTIDA,
no como producto.**

### 🧩 El hueco de plataforma, dicho entero

**No existe plataforma de alta de cliente (*onboarding*) permisiva, viva y mantenida.**
`ballerine-io/ballerine` (**2.456 ★**) era exactamente eso y lleva **archivado** desde antes del pase
13, con licencia **compuesta**. **Quien necesite el orquestador completo lo construye encima de las
filas 1-3; lo que el open source le da es el CRIBADO y el ENSAMBLADO, no el FLUJO.**
