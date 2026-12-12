---
industry: legal
region: Global
updated: 2026-12-12
---

# 🔒 Predicciones selladas — pase 37 (legal)

> **Sellado ANTES de la primera búsqueda del pase.** No se toca después: el sello debe seguir
> siendo verificable byte a byte. La puntuación se escribe en `agents/trending.md`.
>
> **Plano del pase 37:** *el SUJETO AUTORIZADO* — quién puede ejercer la abogacía, y qué régimen
> se aplica cuando el que contesta es software. Ejercicio no autorizado (UPL), actividades
> reservadas, propiedad no-letrada del despacho y supervisión del artefacto. Es el primer plano de
> esta KB que no pregunta *qué* se entrega, sino **quién tiene derecho a entregarlo**.
>
> ⚠️ **Regla heredada de `gaming` y acatada aquí:** al menos DOS predicciones tienen que poder
> FALLAR contra algo que un pase anterior YA MIDIÓ. Son `37-P1`, `37-P2` y `37-P3`.
>
> ⚠️ **Sesgo declarado Y APOSTADO EN CONTRA CON UN NÚMERO.** La lección `2050-R11` de `gaming`
> dice que un sesgo advertido en prosa es una intención y sólo un umbral es un instrumento. El
> sesgo de esta flota es **predecir escasez y fallar por exceso**. Por eso `37-P4` NO dice
> «habrá poco»: dice **≥ 4 piezas on-plane**, y si hay 3 o menos, FALLA.

## Predicciones

**`37-P1` (contra constante heredada — PUEDE FALLAR).** Aplicando la sonda de identidad MIT que el
pase 36 publicó como `P131` (colapsar el espacio en blanco y medir sólo el GRANT), los `LICENSE` MIT
nuevos de este pase darán el invariante **`1.020 B / fe2a9817987f`**. Predigo **6 de 6** sobre
ficheros MIT con al menos **tres tamaños crudos distintos**. Si algún MIT puro da otro par, FALLA.

**`37-P2` (contra constante heredada — PUEDE FALLAR).** El invariante Apache-2.0 del pase 36
(**`9.984 B / 2fe6060f4405`**, frontera `TERMS…END OF TERMS` sin marcador final, sensible al espacio)
se reproducirá sobre los Apache de este pase. Y predigo además que **al menos UNO** de los ficheros
con insignia `Apache-2.0` de este plano medirá **distinto** de ese invariante (texto alterado bajo
insignia correcta, el modo que el pase 36 encontró en `ThomasMoreAI/legal-skills-open`).

**`37-P3` (contra número heredado — PUEDE FALLAR).** `ThomasMoreAI/legal-skills-open` seguirá vivo,
seguirá declarando insignia `Apache-2.0` y **seguirá teniendo el texto alterado** en §4(d)/§9. Un
`LICENSE` ya corregido, o el repo caído, hace FALLAR esta predicción. (El repo cubre *skills*
jurídicas por jurisdicción: es la pieza de la flota más cercana al plano del sujeto autorizado.)

**`37-P4` (ANTI-SESGO, con umbral numérico — PUEDE FALLAR POR LOS DOS LADOS).** El tier del deber
estará **POBLADO**: predigo **≥ 4 repos reales on-plane** (verificación de credencial letrada, gate
de alcance de consejo, *disclaimer* forzado, supervisión/escalado a humano), licencia leída por
bytes. **Si hay ≤ 3, FALLA por escasez. Si hay ≥ 25, FALLA por exceso** y habré vuelto a medir mal
el suelo de ruido.

**`37-P5` (regulación — divergencia estructural).** Las cuatro regiones **no** coincidirán en el
régimen del sujeto: predigo que **al menos una jurisdicción permite ya la propiedad NO letrada** de
una firma que presta servicios jurídicos (candidato armado: **Arizona ABS**, EE. UU.), y que **al
menos una lo prohíbe de plano**. ⇒ El mismo producto es lícito y ilícito según la región, y eso es
vendible como *gate* de arquitectura, no como nota al pie.

**`37-P6` (cierre de hueco `3036-G7`).** En **Brasil**, el régimen del sujeto estará en manos de la
**OAB** (no de un regulador estatal de IA) y el acto de dictaminar sin inscripción seguirá
prohibido. Predigo que **no** encontraré una resolución judicial de última instancia que autorice a
un proveedor de software a dictaminar.

**`37-P7` (licencia).** El sustrato abierto de este plano estará dominado por **permisivas**
(MIT/Apache), **invirtiendo** el patrón del pase 36 — porque lo que existe no es el deber, son
*frameworks* de agentes genéricos. Si domina copyleft o *sin licencia*, FALLA.

**`37-P8` (ruido).** Al menos **dos** de los términos de censo de este plano tendrán la cabeza
**fuera de dominio**. Candidatos armados: **`UPL`** (siglas ocupadas en software ajeno),
**`bar admission`**, **`reserved activities`**, **`ABS`** (sistema de frenos / `.abs`), y
**`practice of law`**. Predigo que `UPL` y `ABS` son los dos peores.

## Cómo se puntúa

`HIT` / `PARTIAL` / `FAIL`, con el número medido al lado. **Un 6/8 sin ningún fallo se declara MAL
RESULTADO** (regla de `gaming` p1085: significa que se predijo barato). **Y si las cuatro
predicciones contra constante/número heredado (`P1`,`P2`,`P3`) aciertan todas sin esfuerzo, se
anota que el sello fue blando.**
