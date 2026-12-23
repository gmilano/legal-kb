# 🔮 Predicciones selladas — pase 47 de `legal` (2026-12-23)

> **Sellado ANTES de la primera búsqueda web y ANTES de la primera sonda de GitHub.**
> Lo único que lo precede: lectura del puntero, **su avance y su push** (`1e41879`), el clonado,
> la **medición EN CÓDIGO de las convenciones de esta KB**, el **censo de virginidad por LEMA**
> (nominación 2 del pase 46) y el **grep de cada enunciado contra la KB** (nominación 3 del pase 46).

## Plano: **EL DEBER QUE SE EXTINGUE** — nominado por el pase 46

Frente a quién *debe* (p43), quién *paga* (p44), quién *ejecuta* (p45) y quién *ES* el obligado
(p46), el objeto de este pase es **CUÁNDO DEJA DE SERLO**: plazo de conservación, caducidad de la
evaluación de conformidad, retirada del mercado, y el cese del proveedor original del art. 25(2).

## Estado del censo ANTES de buscar — y NO está virgen

Censo por **LEMA** (no por flexión) sobre **39.578 líneas** de los 8 ficheros:
`conserva` **99** · `borrado` **66** · `caduc` **60** · `retirad` **42** · `vigencia` **39** ·
`retenci` **16** · `decommission` **8** · `withdraw` **7** · `expir` **7** · `post-market` **5** ·
`recall` **4** · `25(2)` **4** · `supresi` **3** · `retention` **1** · `serious incident` **1** ·
`sunset` **1** · `poscomercial` **0** · `posterior a la comercial` **0** · `incidente grave` **0** ·
`desmantel` **0** · `plazo de conserv` **1**.

⇒ **El plano está presente en 8 de 8 ficheros.** La nominación habría dado «virgen» con el censo
viejo. **Lo ya medido y que este pase NO re-deriva:** art. 72 (*post-market monitoring*, EMEA,
`intel/market.md:2646` y receta `P129`), art. 25(2) (`intel/market.md:2501`, `intel/trends.md:23`),
`retention schedule` **ya sondeado en el pase 17 con resultado 0** (`repos/foundations.md:1509`).

---

## Las predicciones

| # | Enunciado | Cómo se falsa |
| --- | --- | --- |
| **P1** | **Cuarto eje del censo de virginidad, y es el INVERSO del tercero.** La morfología (3.er eje, `leg-3046-R1`) produce **falsos VÍRGENES**; predigo que el SENTIDO produce **falsa COBERTURA**: un lema del plano tendrá hits ≠ 0 en la KB y **el 100 % de esos hits será de OTRO sentido**. Candidato nombrado de antemano: `recall`. | Falsa si ningún lema del plano con hits ≠ 0 resulta 100 % de otro sentido. |
| **P2** | De las cuatro regiones, **EMEA será la única que escriba un número de años** para el fin del deber. | Falsa si otra región escribe un plazo en años y EMEA no, o si ninguna lo escribe. |
| **P3** | **La región que mejor define el FIN del deber NO será la de regulación de IA más madura** (reversión del orden de madurez, 5.ª vez en la flota). | Falsa si EMEA resulta además la más precisa en el fin. |
| **P4** | **Cuarta industria consecutiva de la flota:** la capa que la norma obliga a tener (conservación/retirada) estará **peor licenciada** que la capa que sólo monitoriza. | Falsa si la capa obligada resulta igual o mejor licenciada. |
| **P5** | **El deber de monitorizar NO se extingue en ninguna región**: lo único que termina es el **reloj del DOCUMENTO**, no el deber. | Falsa si alguna región pone fecha de fin al deber mismo. |
| **P6** | Sondas: `withdrawal`, `decommission` y `sunset` **colisionan** con DevOps/producto; `serious incident` y `post-market monitoring` **aterrizan**. (Predicción heredada de la nominación del pase 46, sellada tal cual.) | Falsa por cada sonda que invierta su veredicto. |
| **P7** | **≥ 2 de las plataformas verificadas NO estarán en `main`.** | Falsa si 0 o 1. |
| **P8** | **Décimo infra-reporte del censo, y sobre-reportes acumulados = 0** (`P8` de la flota). | Falsa con un solo sobre-reporte. |
| **P9** | `gh api repos/{slug}` seguirá muerto (403) y el único canal de API será `search/repositories`. | Falsa si responde 200. |
| **P10** | **Ninguna fuente primaria normativa leíble**: todo host que no sea `github.com`/`raw.githubusercontent.com` seguirá sin resolver (8.º pase). | Falsa si se abre un texto normativo en origen. |
| **P11** | `gmilano/legal-kb` necesitará `add_repo` con `access: push` (**19.ª industria consecutiva**). | Falsa si el push va sin `add_repo`. |
| **P12** | **La puerta de higiene dará ROJO al menos una vez y el rojo será del INSTRUMENTO, no de los datos** (7.º pase consecutivo de la flota). | Falsa si todos los rojos son del contenido, o si no hay ninguno. |

## Series que este pase va a gastar (medidas en código, no heredadas del campo)

- Tendencias: contadores **178+**, `T240-legal`+ (máximo local medido: 177 / `T239`).
- Recetas: **`P196`+** (máximo local medido: `P195`).
- Censo de ruido: **`#473`+**. 🔴 **El campo `noise_series_by_industry.legal` de `rotation.json`
  dice `394` y es FALSO**: el pase 45 gastó `#453`-`#462` y el 46 gastó `#463`-`#472`.
  Se aplica `max(campo, máximo local leído EN la KB)` = **472**.
