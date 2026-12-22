---
industry: legal
region: Global
updated: 2026-12-22
---

# 🔒 Sobre sellado — pase 44 de `legal`

**Plano: `EL DEBER QUE SE COMPRA`** — la póliza, la fianza y el tercero que absorbe la
consecuencia económica cuando el deber jurídico se incumple.

**Sellado ANTES de la primera búsqueda.** Lo único que lo precede: lectura del puntero, su
avance y su push, el clonado, la medición EN CÓDIGO de las convenciones de esta KB y el censo
de virginidad del vocabulario del plano.

🔴 **Regla nueva adoptada de la nominación nº 1 del pase 65 de `enterprise`: ninguna predicción
de AUSENCIA cuenta si el sobre no nombra además un CONTROL POSITIVO que deba salir distinto de
cero.** Seis de las doce del pase 65 apostaban a una ausencia en un plano cuyo estado por
defecto es la ausencia, y por eso aquel sobre cerró 9/12 sin enseñar casi nada.

## Las predicciones

**`P1` — TIER ESTRICTO POBRE.** Repos open source que manejen una póliza de responsabilidad
civil profesional (E&O / *professional indemnity*) para servicios jurídicos: **≤ 3 repos con
≥ 10 ★**.
🟢 **CONTROL POSITIVO OBLIGATORIO:** la sonda genérica `insurance in:name` debe devolver
**> 1.000** repos. Si devuelve poco, el vacío lo fabrica la sonda y `P1` no se evalúa.

**`P2` — AL MENOS UNA REGIÓN NO OBLIGA.** De las cuatro, **≥ 1** no impone seguro de
responsabilidad profesional obligatorio al abogado.

**`P3` — EMEA TRAE LA CIFRA MÁS DURA.** EMEA será la región con un **mínimo de suma asegurada
expresado en moneda** en el texto que gobierna. Se sella además que **habrá una cifra nombrable**.

**`P4` — FAMILIA DE LICENCIA.** De los repos hallados con licencia legible, **≥ 50 %** serán
MIT / Apache-2.0 / BSD.

**`P5` — COLISIÓN DE VOCABULARIO.** Las sondas `surety` y `performance bond` aterrizarán
mayoritariamente **fuera del dominio asegurador** (cripto/DeFi *bonding*, construcción), igual
que `stored value` resultó ser un *stored procedure* en `gaming` c58.
🟢 **CONTROL POSITIVO OBLIGATORIO:** al menos **una** de las ocho sondas del censo debe dar
**≥ 2 de 5 en plano**. Si ninguna lo da, el censo es inútil y `P5` no se evalúa.

**`P6` — EL ESQUEMA LO PONE UN PRIVADO Y NO ESTÁ ABIERTO.** El estándar de datos del seguro lo
publica **ACORD** (privado), no el obligante, y **no habrá repos con licencia permisiva que
publiquen el esquema ACORD**.
🟢 **CONTROL POSITIVO OBLIGATORIO:** `ACORD in:name` debe devolver **> 0** repos.
🔧 **Es la prueba natural de `3043-R2`** («el discriminador es si el obligante publica un
SERVICIO o sólo un TEXTO»): aquí el obligante **no publica ninguno de los dos**. Si el tier sale
rico, `3043-R2` necesita una tercera categoría; si sale pobre, se confirma en su forma fuerte.

**`P7` — LATAM SIN ACTIVOS.** LATAM cerrará con **0 repos en tier estricto**.
🟢 **CONTROL POSITIVO OBLIGATORIO:** debe hallarse **≥ 1 fuente regulatoria LATAM nombrable**
sobre el seguro del abogado. Si no, lo que se midió es mi alcance, no la región.

**`P8` — DIRECCIÓN DEL ERROR DE LICENCIA.** Donde el SPDX de la API y el LICENSE leído en bytes
discrepen, la API **INFRA-reportará** (dará `NOASSERTION` habiendo concesión real), no al revés.
**Octavo pase de flota con esta misma apuesta.**

**`P9` — EL CANAL DE VERIFICACIÓN.** `curl -sI https://github.com/<slug>` dará **403**;
`curl -s https://raw.githubusercontent.com/<slug>/HEAD/LICENSE` dará **200 con el fichero**.
Primera adopción de `E65-L3` en `legal`.

**`P10` — UN SLUG MUERTO.** Al menos **un** slug tomado de una lista web resultará renombrado o
inexistente.

**`P11` — DOBLE CONCESIÓN.** Al menos **un** repo tendrá la licencia partida entre código y
datos (nominación nº 5 del pase 65 de `enterprise`).

**`P12` — HIGIENE.** Ningún fichero de contenido encoge (control `C13`).

## Lo ya medido antes de sellar, para que no se me acredite como hallazgo

- Censo de virginidad sobre **37.182 líneas**: `insurtech`, `professional liability`,
  `malpractice`, `errors and omissions`, `surety`, `claims handling`, `reinsurance`,
  `performance bond` = **0**.
- 🔴 **`fianza` daba 30 y son 3**: **27 son `confianza`**. El censo por subcadena infla 10×.
- 🔴 **`insurance` daba 6 y ninguna es de este plano**: 4 son `title insurance` (plano del
  TÍTULO, ya medido), 1 es una nota de fundaciones y **1 es el texto de la nominación misma**.
- 🔴 **`escrow`, `póliza`, `caución` tienen como ÚNICO hit el texto de la nominación del pase
  43.** El sobre que nomina un plano contamina el censo de virginidad de ese plano.
