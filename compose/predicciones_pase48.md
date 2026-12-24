# 🔮 Predicciones selladas — pase 48 de `legal` (2026-12-24)

> **Sellado ANTES de la primera búsqueda web y ANTES de la primera sonda de GitHub.**
> Lo único que lo precede: lectura del puntero, **su avance y su push** (`claude/ecstatic-mccarthy-hmxy04`),
> el clonado, la **medición EN CÓDIGO de las convenciones de esta KB** (8 ficheros, `grep` de
> cabeceras: PREPEND, español, `pase`, **CUATRO** buckets regionales y **NINGUNO `Global`** — *no*
> los cinco de `gaming`), el **censo de virginidad por LEMA con EJE DE SENTIDO** y el `grep` de cada
> enunciado contra la KB.

## Plano: **EL ARTEFACTO QUE SE PARTE EN DOS** — nominado por el pase 47 (nominación 1)

El pase 47 demostró que el expediente de alto riesgo **tiene que** separar lo que sobrevive 10 años
(art. 18 del Reglamento (UE) 2024/1689, SUELO) de lo que debe morir (art. 5(1)(e) RGPD, TECHO).
Eso es una obligación **por componente**. La pregunta de este pase es si existe **el campo** donde
escribirla: ¿algún esquema abierto de inventario —**CycloneDX, SPDX, OpenLineage, Croissant,
model cards**— tiene **RETENCIÓN POR COMPONENTE**?

## Estado del censo ANTES de buscar — **VIRGEN EN EL SENTIDO DEL PLANO, con una falsa cobertura de 144 hits**

Censo por **LEMA** sobre **40.392 líneas** de los 8 ficheros, con el **4.º eje (SENTIDO)** aplicado:

| Lema | Hits | Sentido de los hits |
| --- | --- | --- |
| `spdx` | **144** | 🔴 **FALSA COBERTURA: 144 de 144 son el IDENTIFICADOR DE LICENCIA** (badge de `search/repositories`, `spdx_id`, canal de verificación). **CERO en el sentido de ESQUEMA DE INVENTARIO.** |
| `sbom` | 39 | mixto; incluye la fila `sbom-tool/sbom-tools` que el propio pase 47 sembró como candidato |
| `componente` | 67 | casi todo «componente» genérico de arquitectura |
| `por componente` | 6 | 🟡 **2 de 6 son la nominación misma**; 1 es exclusión *geográfica*, no de retención |
| `cyclonedx` · `openlineage` · `croissant` · `model card` | **2 cada uno** | 🟢 **VÍRGENES: los 2 hits de cada uno son LA NOMINACIÓN** (`agents/trending.md:125`, `intel/market.md:9465`) y nada más |
| `per-component` · `dataset card` · `bill of materials` · `vex` · `tiering` · `lifecycle` · `segregac` | **0** | vírgenes |
| `retención` 41 · `retention` 21 · `seudonimiz` 9 · `linaje` 10 · `procedencia` 66 | — | del plano del pase 47 y de los planos de procedencia de la flota, **no del esquema** |

⇒ **El plano es VIRGEN donde importa y la KB parecía cubrirlo 144 veces.** Es el 4.º eje del censo
funcionando como el pase 47 predijo: **el sentido produce FALSA COBERTURA, no falsos vírgenes.**

---

## Las predicciones

| # | Enunciado | Cómo se falsa |
| --- | --- | --- |
| **P1** | 🥇 **NINGUNO de los cinco esquemas tiene un campo de PERIODO DE RETENCIÓN por componente.** (Enunciado nominado por el pase 47, sellado tal cual.) | Falsa en cuanto UNO lo tenga como campo del esquema, no como texto libre. |
| **P2** | **El que más se acerque será CycloneDX**, por su `lifecycles`/`validUntil` de VEX, **no SPDX**. | Falsa si el más cercano es SPDX, Croissant, OpenLineage o model cards. |
| **P3** | 🥇 **LA LEY QUE PREDIGO: los esquemas abiertos modelan los DERECHOS con riqueza y el TIEMPO a cero.** Los cinco tendrán campo de **licencia**; ninguno, de **plazo**. Asimetría ≥ 5:0. | Falsa si algún esquema carece de campo de licencia, o si alguno tiene plazo. |
| **P4** | **Ninguna de las cuatro regiones nombra un FORMATO LEGIBLE POR MÁQUINA** en el deber de conservación. El deber se escribe en años; el artefacto, en prosa. | Falsa si una norma de cualquier región cita CycloneDX/SPDX/un esquema por su nombre. |
| **P5** | Si el campo de retención existe en algún sitio del censo, estará en una **plataforma de gestión documental** (`mayan-edms`, `archivematica`) y **no** en un esquema de IA/ML. | Falsa si aparece primero en un esquema de IA/ML. |
| **P6** | **Quinta industria consecutiva de la flota:** la capa que la norma OBLIGA a tener estará **peor licenciada** que la capa que sólo describe. | Falsa si la capa obligada resulta igual o mejor licenciada. |
| **P7** | **≥ 2 de los repos verificados NO estarán en `main`.** (`P13` de `gaming`, 10.º pase consecutivo.) | Falsa si 0 o 1. |
| **P8** | Sondas: **`AI-BOM` aterriza**; **`retention period schema` colisiona** con bases de datos/k8s; **`data retention policy as code` colisiona** con observabilidad (Prometheus/Loki). | Falsa por cada sonda que invierta su veredicto. |
| **P9** | **`eur-lex` seguirá inalcanzable desde este entorno (36.ª vez).** | Falsa si responde 200. |
| **P10** | **≥ 1 repo en que la licencia de la web ≠ la licencia de los BYTES.** (11 pases seguidos acertando.) | Falsa si los canales coinciden en todos. |
| **P11** | **La nominación 2 (`2047-G5`, ancla del decreto coreano) NO se cerrará con fuente primaria** desde este entorno. | Falsa si se lee el decreto coreano en fuente oficial. |
| **P12** | **LATAM no nombrará ningún esquema**; su único anclaje seguirá siendo el art. 16 LGPD (eliminación tras el fin del tratamiento). | Falsa si un instrumento LATAM cita un formato. |
| **P13** | **El control positivo volverá verde a la primera y NO rescatará ninguna fila** (4.º pase consecutivo de la flota; 12 controles, 0 rescates). | Falsa si rescata una fila. |
| **P14** | **Habrá ≥ 5 repos fundacionales reales del plano, pero < 5 AGENTES nuevos on-plane.** El tier del esquema es de FORMATO, no de agente. | Falsa si hay ≥ 5 agentes nuevos on-plane, o < 5 fundacionales. |
| **P15** | **El `total_count` de la API volverá a medir al revés** al menos una vez: una sonda de más hits encontrará menos del plano que una de menos hits. (`T245-legal`, reproducción.) | Falsa si el orden por hits coincide con el orden por utilidad en todas las sondas. |

## Ruido reservado

Serie de ruido de `legal` en **482** al abrir. Este pase abre en **`#483`**.
