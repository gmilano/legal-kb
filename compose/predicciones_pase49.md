# 🔮 Predicciones selladas — pase 49 de `legal` (2026-12-24)

> **Sellado ANTES de la primera búsqueda web y ANTES de la primera sonda de GitHub.**
> Lo único que lo precede: lectura del puntero, **su avance y su push** (`claude/ecstatic-mccarthy-9sy82t`
> **y `main`**, ámbito `rotation.json` SOLO, diff verificado antes de cada push), el clonado, la
> **medición EN CÓDIGO de las convenciones de esta KB** (8 ficheros, `grep` de cabeceras: PREPEND,
> español, unidad `pase`, **CUATRO** buckets regionales y **NINGUNO `Global`** — *no* los cinco de
> `gaming`; series `P208`, `T253-legal`/nº 191, ruido `#505`), el **censo de virginidad por LEMA con
> EJE DE SENTIDO** y el `grep` de cada enunciado contra la KB.

## Plano: **QUIÉN FIRMA EL PLAZO** — nominado por el pase 48 (nominación 1), sellado con su enunciado

El pase 48 midió que **el campo de retención por componente no existe en ninguno de los ocho esquemas
abiertos** y que la herramienta del plano —`cisco-ai-defense/aibom`— declara en su README que
**«la retención queda gestionada por el operador»**. La pregunta de este pase es **a quién nombra la
norma**: ¿quién responde del plazo cuando el esquema no lo lleva — el **proveedor**, el
**responsable del despliegue** o el **operador de la plataforma**?

## Estado del censo ANTES de buscar — **VIRGEN EN EL SENTIDO DEL PLANO, con una FALSA COBERTURA de 34 hits y UN hit real que ya apunta a refutación parcial**

Censo por **LEMA** sobre **42.383 líneas** de los 8 ficheros, con el **4.º eje (SENTIDO)** aplicado:

| Lema | Hits | Sentido de los hits |
| --- | --- | --- |
| `operador` | **34** | 🔴 **FALSA COBERTURA CASI TOTAL: el sentido dominante es el *operador* de la LGPD = ENCARGADO DEL TRATAMIENTO** (`patterns.md:451-453`, `top.md:208`, `suboperador` ×6), que es el extremo SUBORDINADO de la cadena. 🟡 **PERO 1 hit sí es del plano y ya apunta en contra de `P1`:** `market.md:4849` nombra al **«operador de IA de alto impacto»** coreano como obligado a conservar 5 años |
| `deployer` | **28** | 🔴 **COBERTURA DE MÉTODO, NO DE SUJETO:** 26 de 28 son *la sonda está ocupada por DevOps* (774.941 : 0) y la regla «prohibido sondear por el rol que la norma define». Sólo `trending.md:643` toca el sujeto (art. 25: un *deployer* **se convierte en** proveedor) |
| `sujeto obligado` | **11** | 🔴 **OTRO PLANO: 8 de 11 son el ABOGADO como sujeto obligado de AMLD/FATF** (blanqueo, pases 42/46). 3 son la nominación misma |
| `art. 26` | 6 | 🟡 **HOMÓNIMO DE ARTÍCULO: 5 de 6 son el art. 26(1) del DECRETO COREANO** (retención), **no el art. 26 del Reglamento (UE) 2024/1689** (obligaciones del responsable del despliegue), que es el que pide el plano |
| `importador` 4 · `distribuidor` 3 · `cadena de valor` 3 · `downstream` 3 | — | 🟡 restos del plano del pase 45; **ninguno con el sujeto del plazo** |
| `implementador` 1 · `operator` 7 · `business operator` 4 | — | 🟡 marginales; `operator` es casi todo prosa inglesa citada |
| `responsable del despliegue` · `obligated subject` · `usuario profesional` · `representante autorizado` · `authorised representative` · `value chain` · `corresponsab` · `joint controller` · `titular del tratamiento` · `quien explota` · `quien conserva` · `AI operator` · `high-impact` · `사업자` | **0** | 🟢 **VÍRGENES** |

⇒ **El plano es VIRGEN donde importa, la KB parecía cubrirlo 34 veces, y el eje de SENTIDO vuelve a
producir FALSA COBERTURA y no falsos vírgenes (3.ª reproducción consecutiva).** 🔵 **Declarado antes
de buscar: el único hit on-plane del censo (`market.md:4849`) ya hace probable que `P1` —el enunciado
que el pase 48 nominó— sea al menos PARCIALMENTE REFUTADO. Se sella tal cual, sin corregirlo, porque
corregir una predicción con lo que ya se sabe es exactamente lo que el sobre existe para impedir.**

---

## Las predicciones

| # | Enunciado | Cómo se falsa |
| --- | --- | --- |
| **P1** | 🥇 **NINGUNA de las cuatro regiones nombra al OPERADOR** como sujeto del deber de conservación; el delegatario de facto de `aibom` no es sujeto obligado en ningún sitio. *(Enunciado nominado por el pase 48, sellado SIN retocar pese al hit del censo.)* | Falsa en cuanto UNA región nombre a un «operador» como obligado del plazo. |
| **P2** | 🥇🥇🥇 **LA LEY QUE PREDIGO — `operador` ES UN HOMÓNIMO QUE SEÑALA EXTREMOS OPUESTOS DE LA CADENA.** En las dos regiones que usan la palabra denota figuras **inversas**: en APAC (Corea) el **principal obligado**; en LATAM (Brasil) el **subordinado que actúa por cuenta del controlador**. Misma palabra, extremos contrarios, y por eso la delegación de `aibom` es ambigua *en derecho*, no sólo en ingeniería. | Falsa si ambas regiones lo usan para la misma posición de la cadena, o si una de las dos no lo usa. |
| **P3** | **El art. 18(1) del Reglamento (UE) 2024/1689 obliga al PROVEEDOR, no al responsable del despliegue.** El reloj de 10 años de EMEA **no alcanza al operador en absoluto**. | Falsa si el art. 18 nombra al *deployer*/operador como obligado del plazo. |
| **P4** | **North America (Colorado SB 24-205 → SB 26-189) nombra `developer` y `deployer` y NUNCA `operator`.** | Falsa si el texto usa «operator» como sujeto. |
| **P5** | 🥇 **NINGUNA región nombra al OPERADOR DE INFRAESTRUCTURA** —quien de hecho fija el TTL del almacenamiento—, en ninguna de las cuatro. Ése es el hueco real del plano, y es distinto del de `P1`. | Falsa si alguna norma alcanza al operador de plataforma/alojamiento. |
| **P6** | **Nominación 2: YA EXISTE demanda del campo.** Habrá **≥ 1 issue/discussion abierta** en `CycloneDX/specification` pidiendo retención/ciclo de vida por componente. Esta KB midió la ausencia; **predigo que la demanda SÍ está escrita**. | Falsa si no hay ninguna petición localizable. |
| **P7** | **Nominación 3 (`2048-G1`): el art. 19 (logs) y el art. 18 (10 años) tienen sujetos DISTINTOS**, y ésa —no el número— es la razón de que no se solapen limpiamente. | Falsa si ambos recaen sobre el mismo sujeto. |
| **P8** | **`eur-lex` seguirá inalcanzable (37.ª vez), y por POLÍTICA DE RED, no por caída** (causa cerrada en el pase 48). | Falsa si responde 200. |
| **P9** | Sondas: **`AI governance` aterriza**; **`operator` colisiona catastróficamente con los Kubernetes operators**; **`data processing agreement` colisiona con plantillas legales sin código**. ⛔ **`deployer` NO SE SONDEA: medido ocupado 774.941 : 0.** | Falsa por cada sonda que invierta su veredicto. |
| **P10** | **≥ 2 de los repos verificados NO estarán en `main`.** (`P13` de `gaming`, 11.º pase consecutivo.) | Falsa si 0 o 1. |
| **P11** | **≥ 1 repo con licencia de la web ≠ licencia de los BYTES.** (12 pases seguidos acertando.) | Falsa si los canales coinciden en todos. |
| **P12** | **`2047-G5` (ancla del decreto coreano) NO se cerrará con fuente primaria** desde este entorno (`open.law.go.kr` incluido). | Falsa si se lee el decreto en fuente oficial. |
| **P13** | **6.ª industria consecutiva de la flota:** la capa que la norma OBLIGA a tener estará **peor licenciada** que la capa que sólo describe. | Falsa si la capa obligada resulta igual o mejor licenciada. |
| **P14** | **Habrá ≥ 5 repos fundacionales reales del plano, pero < 5 AGENTES LLM nuevos on-plane** (criterio estricto del pase 48: *herramienta* ≠ *agente*). | Falsa si hay ≥ 5 agentes LLM nuevos on-plane, o < 5 fundacionales. |
| **P15** | **El control positivo volverá verde a la primera y NO rescatará ninguna fila** (5.º pase consecutivo; 12+ controles, 0 rescates). | Falsa si rescata una fila. |
| **P16** | **Nominación 3 del pase 48 aplicada: TODA puerta nueva se verá dar ROJO ante un defecto fabricado antes de contar como verde.** Predigo que **≥ 1 control fallará esa prueba** a la primera, como en los pases 46 y 48. | Falsa si todos los controles pasan la prueba adversa a la primera. |

## Ruido reservado

Serie de ruido de `legal` cerrada en **504** por el pase 48 (`agents/trending.md:77`).
⚠️ **`rotation.json` leía 482 —el valor de APERTURA del pase 48— y era FALSO; corregido a 504 en el
commit del puntero.** Este pase abre en **`#505`**.
