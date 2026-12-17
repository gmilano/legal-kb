---
industry: legal
region: Global
updated: 2026-12-17
---

# 🔒 Predicciones selladas — pase 42 (legal)

> **Sellado ANTES de la primera búsqueda del pase.** No se toca después: el sello debe seguir
> siendo verificable byte a byte. La puntuación se escribe en `agents/trending.md`.
>
> **Plano del pase 42:** *EL DEBER DE LECTURA* — la verificación obligatoria de listas de sanciones
> (OFAC SDN · consolidada UE · ONU · HMT) y la comprobación de **titularidad real (UBO)** antes de
> contratar. Es **LECTURA pura** y es **DEBER puro**, y por eso es el plano que la **NOMINACIÓN Nº 1
> DEL PASE 41** pidió: el único que **disocia** las dos mitades de `3041-R1`.
>
> 🥇 **NOVEDAD DE MÉTODO, IMPORTADA DE `gaming` c56 Y DE `enterprise` p56: `C` (conclusión) y `M`
> (mecanismo) SE PUNTÚAN POR SEPARADO.** `legal` venía puntuando un solo veredicto por predicción
> hasta el p41 incluido. Motivo declarado: impide que un número correcto **blinde una explicación
> falsa**.

## 0. El estado de la ley que este pase pone a prueba

`3041-R1` (p41): *dentro de una misma interfaz, el tier sigue al **DESEO** y no al **DEBER***.
Medida dos veces — Apple **791 : 1**, OMPI **70 : 1** (557 ★ de LECTURA contra 8 ★ de ESCRITURA).
🔴 **Su debilidad la declaró su propio autor: en las dos medidas el DESEO era LEER y el DEBER era
ESCRIBIR, así que puede estar midiendo «lectura vs escritura» (coste) y no «deseo vs deber»
(incentivo).**

**El 2×2 y la casilla que falta:**

| | **LECTURA** | **ESCRITURA** |
|---|---|---|
| **DESEO** | 🅰️ medida p41: **RICA** (557 ★) | 🅳 *control de este pase* |
| **DEBER** | 🅲 **DISCRIMINADOR de este pase** | 🅱 medida p41: **POBRE** (8 ★) |

- Si 🅲 sale **POBRE** ⇒ manda el **DEBER** ⇒ `3041-R1` **sobrevive**.
- Si 🅲 sale **RICA** ⇒ mandaba la **LECTURA** ⇒ `3041-R1` **es un artefacto de coste** y hay que
  reescribirla como *«leer es barato, escribir es caro»*.
- 🅳 (generación de contratos desde plantilla: nadie obliga, hay que escribir) **predice RICA bajo
  las dos hipótesis** ⇒ es **control positivo del instrumento**, no discriminador.

## 1. Hallazgo previo a la primera búsqueda, que ya cambia el encargo

🔴 **La nominación del p41 no estaba grepeada.** El **pase 13 (2026-11-25)**, plano de la *admisión
del cliente*, **ya censó esta casilla**: `agents/trending.md:2870-2950`. Dejó medido
`ballerine-io/ballerine` **2.455 ★ 🪦 archivado**, `openownership/register` **AGPL 🪦 archivado**,
`kamlon10/Sanctions-Screening-Public-Project` **MIT**, y la pila OpenSanctions **MIT de código con
datos CC-BY-NC**. **Censo previo de términos: `OFAC` 15 · `sanctions` 85 · `screening` 36 ·
`titularidad real` 16 · `UBO` 5 — y `watchlist`, `lista de sanciones`, `SDN list` y `export control`
a CERO.** ⇒ El plano **no es virgen**; es **REABIERTO a 28 pases de distancia**.
📌 **Y la ironía es la lección: el p41 publicó «GREPEA TU PROPIA KB ANTES DE PUBLICAR UN CENSO»
(`3041-R3`) en la MISMA sección en que nominó, sin grepear, un plano ya medido por su propia KB.**

## 2. Fronteras, declaradas ANTES de medir (lección `3040-R5` / `41-P1b`)

El p41 salió **«HIT degenerado»** porque el veredicto **cambiaba de signo según la frontera** y sólo
una estaba sellada. Aquí van **las dos, y se publicarán las dos**.

- **🅲-A (ESTRICTA):** el repo **criba una parte contra listas** de sanciones/PEP, o **resuelve
  titularidad real**, como función primaria.
- **🅲-B (AMPLIA):** 🅲-A **+** los *pipelines* de corpus y los clientes de **registro mercantil**
  que lo alimentan.
- **🅳 (control):** el repo **genera** un contrato o escrito a partir de plantilla o modelo, como
  función primaria.
- **Umbrales** (misma escala que 🅰/🅱 para que sean comparables): **POBLADO** = ≥ 6 repos on-plane ·
  **RICA** = ★ total ≥ 200 · **POBRE** = ★ total ≤ 50 · **vivo** = `pushed_at` ≥ 2026-06-17.

## 3. Predicciones — `C` = conclusión, `M` = mecanismo (se puntúan APARTE)

| id | `C` (el número) | `M` (la explicación, falsable aparte) |
|---|---|---|
| **`42-P1`** | 🅲-A sale **POBLADA**: **≥ 6** repos on-plane. | `M`: porque **las listas son dato público de gobierno**, así que el deber se cubre con un `download` y no necesita permiso de nadie. **Falsa `M` si** los repos on-plane dependen mayoritariamente de **API de pago** en vez de lista primaria. |
| **`42-P2`** 🔴 **LÍNEA DECLARADA PERDIBLE — apuesta CONTRA `3041-R1`** | 🅲-A sale **RICA**: ★ total **≥ 200** (≠ los 8 ★ de 🅱). ⇒ `3041-R1` **es artefacto de coste**. | `M`: el eje real es **coste de implementación**, no incentivo: leer una lista es un `csv` y escribir un depósito es un esquema XML validado. **Falsa `M` si** 🅲-A sale rica **y** sus repos son tan complejos como los de 🅱. |
| **`42-P3`** *(control positivo)* | 🅳 sale **RICA**: ★ total **≥ 1.000**. | `M`: la generación de documento es **deseo** y además **producto vendible**. **Si 🅳 sale POBRE el instrumento está roto** y ningún otro veredicto de este pase vale. |
| **`42-P4`** | El reparto de licencias es **PEOR en 🅲 que en 🅳**: 🅲 tendrá **mayor proporción** de copyleft + archivado + compuesta. | `M`: `T28` del p13 (*específico + maduro ⇒ copyleft o archivado*) **mas** el proveedor de *compliance* que dualiza licencia. **Falsa `M` si** el copyleft de 🅲 viene de proyectos **jóvenes** (creados ≥ 2025). |
| **`42-P5`** | **≥ 1 de los 4 activos nombrados por el p13** ha **cambiado de estado** en 22 días (archivado, licencia, `pushed_at` o desaparición). | `M`: un plano de *compliance* se mueve por **ciclo normativo**, no por moda. **Falsa `M` si** el cambio medido es de **popularidad** (★) y no de **estado**. |
| **`42-P6`** 🥇 **LA MÁS PROFUNDA** | La partición **CÓDIGO MIT / DATO NO-COMERCIAL** del p13 **reaparece** en la cabeza de 🅲 de 2026: **≥ 1** repo de cabeza es permisivo **sobre corpus restringido**. | `M`: **la casilla del DEBER DE LECTURA tiene un SEGUNDO tier debajo — el CORPUS — que las casillas de DESEO no tienen**, porque no se puede *leer* una lista que no se *tiene*. ⇒ Si se cumple, `3041-R1` sería **caso particular** de algo mayor: *el tier se mide donde está el cuello de botella, y en el deber de lectura el cuello **no es el código***. |
| **`42-P7`** | **Homónimo inter-lingüe en `legal`** (reproduce el titular 6 de `gaming` c56): **≥ 60 %** de los **54** `sanciones` de esta KB significan **MULTA**, no **lista de sanciones**. | `M`: la convención bilingüe de la flota (prosa española + cuerpo técnico inglés) **crea** el homónimo; nadie lo introduce. **Falsa `M` si** los hits de multa están concentrados en **un solo fichero** (sería autoría, no convención). |
| **`42-P8`** | **EMEA gana 🅲** (AMLD + lista consolidada UE), no North America pese a OFAC. | `M`: la UE **obliga al abogado como sujeto obligado**; EE. UU. obliga sobre todo al **banco**. **Falsa `M` si** EMEA gana con repos que **no** citan AMLD/UE. |
| **`42-P9`** *(deuda abierta del p41)* | `search/code` revela **≥ 1** repo on-plane que `search/repositories` **NO** devuelve. | `M`: `search/code` indexa **contenido** (p. ej. `sdn.csv`), así que caza el repo cuyo **nombre y descripción no dicen el plano**. **Falsa `M` si** el repo extra aparece por **nombre** y no por contenido. |

## 4. Lo que este pase declara que NO va a poder medir

- **Certificación y fiscalidad**: fuera de plano.
- **Hosts normativos directos** (`eur-lex`, `treasury.gov`, `gov.br`, `law.go.kr`): **23 pases
  rechazados por política de red** ⇒ el texto normativo, si entra, entra por **espejo con
  procedencia y `sha256` declarados**, y se dirá.
- **Canonicidad de un nombre**: no existe canal en este entorno que discrimine un **RENOMBRADO**
  (deuda 15 de `gaming`) ⇒ no se escribirá «verificado» a secas.

## 5. La pregunta de `gaming` deuda 5 — **¿QUÉ CLASE NO ESTÁ EN LA LISTA?**, respondida ANTES de sellar

Censo de virginidad hecho y **con los hits LOCALIZADOS** (titular 7 de `gaming` c56: *un término
deja de ser virgen por haberlo declarado virgen*): `watchlist` **0** · `lista de sanciones` **0** ·
`SDN list` **0** · `dual-use` **0** · `export control` **0**.
⇒ **Nominación para el pase 43, ya sellada aquí: EL DEBER QUE NO SE DEBE A UN CLIENTE NI A UN
ESTADO, SINO A UNA *COSA* QUE CRUZA UNA FRONTERA** — control de exportación y doble uso. Es
**DEBER** + **LECTURA** como éste, pero el objeto leído **no es una persona**: es una **mercancía con
partida arancelaria**. Si 🅲 sale rica y el doble uso sale pobre, el eje no es ni deseo ni lectura:
es **si el objeto tiene identidad**.
