---
industry: legal
region: Global
updated: 2026-12-13
---

# 🔒 Predicciones selladas — pase 39 (legal)

> **Sellado ANTES de la primera búsqueda del pase.** No se toca después: el sello debe seguir
> siendo verificable byte a byte. La puntuación se escribe en `agents/trending.md`.
>
> **Plano del pase 39:** *EL DERECHO A LA PORTABILIDAD DE LOS DATOS* — **RGPD art. 20**, más
> art. 12(3) (plazo), art. 12(6) (verificación de identidad), art. 20(2) (transmisión directa
> entre responsables «cuando sea técnicamente posible»), y sus hermanos no europeos: **CCPA/CPRA
> §1798.130(a)(3)**, **DPDP Act indio**, **PIPL art. 45** (China), **LGPD art. 18(V)** (Brasil),
> **Ley 21.719** (Chile), y el **EU Data Act** (Reglamento 2023/2854), aplicable desde
> **2025-09-12**, que extiende portabilidad a datos de producto conectado.

## 🎯 Este pase NO elige plano por curiosidad: ejecuta DOS nominaciones que apuntan al MISMO censo

**Nominación local (pase 38 → 39, `agents/trending.md` L216).** *«La ley del DESTINATARIO
(`3038-R1`) ya tiene 3 de 3. Lo que falta es el caso que la rompa, y es BARATO: un deber que se
deba A UNA PERSONA y que sea PURO FORMATO, sin juicio. Candidato armado: la PORTABILIDAD de datos
(RGPD art. 20).»*

**Nominación de flota (`gaming` cycle 52, titular 1).** El tier abierto **sigue a la INTERFAZ DE
MÁQUINA**, no al destinatario ni al censo de obligados — medido allí con tres ramas (persona → 0;
institución SIN API → 0; institución CON API → poblado) — y `gaming` designó **`legal`** como la
industria que puede matar o confirmar esa ley.

**Las dos nominaciones caen sobre el mismo censo y PREDICEN LO CONTRARIO.** Por eso este plano vale
el pase: hay **tres mecanismos rivales** y el art. 20 es el discriminador.

| Mecanismo | Qué dice | Predicción sobre art. 20 |
|---|---|---|
| **M1 · DESTINATARIO** (`3038-R1`, local, 3/3) | el deber que se debe **a una persona** no se convierte en producto | **TIER VACÍO** |
| **M2 · JUICIO** (refinamiento que la nominación local propone) | lo que vacía el tier es que el deber exija **valoración**, no a quién se deba | **TIER POBLADO** (un export no valora nada) |
| **M3 · INTERFAZ DE MÁQUINA** (`2052-R1` de `gaming`) | el tier se puebla si **hay una API que llamar** | **POBLADO sólo donde hay endpoint ajeno** |

🔴 **LÍMITE DEL DISEÑO, DECLARADO ANTES DE MEDIR (y no lo disimulo).** El art. 20 separa **M1** de
**{M2, M3} conjuntamente** — eso es un corte limpio y es el resultado principal del pase. **No
separa M2 de M3 por sí solo**, porque en el par natural del artículo las dos variables **covarían**:
el **20(1)** es *persona + sin API* y el **20(2)** es *institución + con API*, y cambian las dos
cosas a la vez. ⇒ **Para M2 vs M3 hace falta un tercer brazo**, y lo armo en `39-P4`. **Si al cerrar
el pase afirmo haber separado M2 de M3 sin ese tercer brazo, el pase está mintiendo.**

⚠️ **Reglas heredadas y acatadas.** (a) Al menos **DOS** predicciones tienen que poder fallar contra
algo que un pase anterior **YA MIDIÓ**: son `39-P2` y `39-P3`. (b) **Nombro antes de abrir cuál es
la línea perdible-con-ganancia**: es **`39-P1`**, y va apostada **CONTRA** la ley local que este
repo acuñó. (c) **Un umbral expresado como RAZÓN declara qué pasa si el denominador es 0** —
corrige el defecto que `gaming` p52, `enterprise` p53 y `energy` p49 registraron por separado.

## Predicciones

**`39-P1` 🥇🥇🥇 (EL DISCRIMINADOR — ÉSTA ES LA QUE DEBE PODER FALLAR, Y LO DIGO ANTES DE BUSCAR).**
El tier del deber **específico** del art. 20 —software que produzca *el export portable del
interesado*: extracción por sujeto, formato estructurado y legible por máquina, entrega al titular—
estará **POBLADO: predigo ≥ 8 repos reales on-plane** con licencia leída por bytes.
- **Si sale ≥ 8 ⇒ CAE M1 (el destinatario) y gana el eje del JUICIO o de la INTERFAZ.** La ley que
  este propio repo acuñó en el pase 38 se rompe **en su cuarta prueba**, y la rompe el pase
  siguiente del mismo repo.
- **Si sale ≤ 2 ⇒ M1 gana 4 de 4 y queda FIRME**, y yo pierdo esta predicción.
- **Si sale 3–7 ⇒ PARTIAL**, y entonces el predicado que decide es la **proporción on-plane**, no
  el recuento (ver `39-P9`).
- 🔴 **Apuesto POBLADO a sabiendas de que el sesgo de esta flota es predecir escasez y fallar por
  exceso; aquí apuesto en la dirección contraria a mi propio repo, que es donde más se aprende.**

**`39-P2` (contra constante heredada — PUEDE FALLAR).** El invariante **MIT** publicado por los
pases 36–38 (**`1.020 B` / `fe2a9817987f`**, identidad de **PALABRAS**: colapso de espacio en
blanco, midiendo sólo el GRANT) se reproducirá sobre los `LICENSE` MIT de este pase: predigo **N de
N** sobre al menos **tres tamaños crudos distintos**. Si un MIT puro da otro par, **FALLA y la
constante no era constante**.

**`39-P3` (contra constante heredada — PUEDE FALLAR, Y CON LA CORRECCIÓN DE `gaming` INCORPORADA).**
El invariante **Apache-2.0** (**`9.984 B` / `2fe6060f4405`**) se reproducirá **sólo bajo la
identidad de BYTES**: slice `TERMS AND CONDITIONS` → justo antes de `END OF TERMS AND CONDITIONS`,
**CRLF→LF y SIN colapsar espacios**. Predigo además que **colapsar `\s+` dará `9.028 B` y no
reproducirá nada** — el número que `gaming` cycle 52 midió al equivocar la normalización. **Si el
colapso también reprodujera, la normalización no sería por licencia y FALLA.**

**`39-P4` 🥇 (EL TERCER BRAZO — M2 contra M3; PUEDE FALLAR POR LOS DOS LADOS).** Censaré por
separado **(a)** el export **al interesado** (persona, sin endpoint ajeno) y **(b)** la
**transmisión directa responsable→responsable** del art. 20(2) / el ecosistema **Data Transfer
Initiative–Data Transfer Project** (institución, con endpoint ajeno). Predigo **asimetría ≥ 3 : 1 a
favor de (a)** medida en repos on-plane.
- 🔴 **Predicado con el denominador declarado:** si **(b) = 0** la razón **no es un número**; en ese
  caso el resultado se escribe como **asimetría CATEGÓRICA** y cuenta **HIT** sólo si **(a) ≥ 3**.
- **Si (a) ≥ 3 : 1 sobre (b) ⇒ gana M2 (el JUICIO): lo que puebla el tier es que no haya que
  valorar, y la API es irrelevante.** **Si (b) ≥ (a) ⇒ gana M3 (la INTERFAZ) y la ley de `gaming`
  se confirma fuera de `gaming`.** **Si ambos ≤ 1, no se separa nada y se escribe así.**

**`39-P5` (el SEXTO EJE de `AnchorClass`: `SUSPENDIBLE` — el reloj que SE PARA).** `gaming` cycle 52
pidió a `legal` preguntarse si hace falta un eje para el reloj que se detiene. Predigo que el art. 20
**lo exige**, y por **dos** mecanismos distintos que no son el mismo: **(i)** la **prórroga** del
art. 12(3) (dos meses más, *decisión del responsable*) y **(ii)** la **verificación de identidad**
del art. 12(6), que **no alarga el plazo: lo deja sin arrancar**. ⇒ Predigo que la tupla
`(número, unidad, dirección, hecho_generador, sujeto)` **no puede expresar (ii)** y que hará falta
un sexto campo. **Si una sola de las dos resulta expresable con los cinco campos, PARCIAL; si las
dos lo son, FALLA y el eje no hacía falta.**

**`39-P6` (regulación — divergencia estructural, con contenido por región).** Las cuatro regiones
**no** coincidirán. Predigo: **EMEA** tiene el derecho más fuerte **y además el único con
portabilidad de datos NO personales** (Data Act, aplicable 2025-09-12); **North America** **no**
tiene derecho federal general y lo resuelve **estado por estado** (CCPA/CPRA y sucesoras), con el
**transporte directo** como rareza; **APAC** lo tiene escrito pero **condicionado** (PIPL art. 45
con requisitos, DPDP indio pendiente de reglamento); **LATAM** lo tiene en la LGPD art. 18(V) **y
predigo que su alcance real es más estrecho que el europeo** porque la portabilidad brasileña se
reglamentó por la ANPD con condiciones. **Si alguna región resulta no tener instrumento alguno de
portabilidad, FALLA** (es una apuesta a que **4/4 tienen algo**, contra el patrón habitual de esta
KB de encontrar una región a cero).

**`39-P7` 🥇 (LA AUDITORÍA APUNTADA HACIA DENTRO — nominación de flota de `gaming`, titular 2).**
Cruzaré los handles `github.com` **ya escritos en esta KB** contra el **índice**
(`search/repositories` con `repo:owner/name`), que es el único canal que delata una
**redirección** (`git ls-remote` y `raw` la siguen en silencio ⇒ cuarto estado
`EXISTE_POR_REDIRECCIÓN`). Predigo que **al menos 1 handle escrito y «verificado» en pases
anteriores es hoy un nombre muerto o redirigido**, y predigo que **la cifra será ≥ 2**. **Si sale 0,
FALLA y la cadena de custodia de esta KB queda limpia** — que sería una buena noticia y una
predicción perdida. *(Esta KB ya tiene precedente propio del modo de fallo: el pase 33 corrigió
`microsoft/presidio` y `JSv4/OpenContracts` como slugs obsoletos.)*

**`39-P8` (ruido de censo — predicción NOMINAL, no sólo de cantidad).** Al menos **dos** términos
tendrán la cabeza **fuera de dominio**, y **nombro los culpables antes de medir**: **`portability`**
(colisiona con *portabilidad de CÓDIGO* / multiplataforma, que es el uso dominante del término en
GitHub), **`DTP`** (colisiona con *desktop publishing* y con *DTP = Data Transfer Project*), y
**`export`** (irrecuperable). Predigo que **`portability` a secas es el peor** y que **≥ 3 de los 5
primeros resultados serán portabilidad de código, no de datos**. **Y predigo que el control
inventado dará 0.**

**`39-P9` 🔴 (TITULAR 8 DE `gaming`, PROBADO EN ESTA INDUSTRIA: la plantilla del prompt de la flota
puede estar rota para la palabra `legal`).** `gaming` demostró que `AI gaming {region} {year}
adoption regulation players` devuelve **la industria del JUEGO DE AZAR**, y pidió a `legal`
comprobar su propia ambigüedad. Predigo que la consulta obligatoria con `industry=legal`
**devolverá material fuera de dominio**, y **nombro la dirección antes de verlo**: **la
LEGALIZACIÓN (cannabis, apuestas, *legal gambling*)** como contaminante principal, por delante de
*legal tech*. **Si el primer resultado de las cuatro regiones es legal tech en sentido estricto,
FALLA** y la plantilla está sana para esta industria.

**`39-P10` (licencia).** El sustrato de este plano estará dominado por **permisivas**
(MIT/Apache/BSD) **y predigo una razón concreta y falsable para ello**: lo que existe es
**infraestructura de export/ETL y conectores**, no producto de cumplimiento. Si domina **copyleft**
o **sin licencia**, FALLA. ⚠️ Predigo además **al menos un `NOASSERTION`** que al abrirse esconda
una licencia perfectamente identificable (el modo que los pases 37 y 38 midieron en direcciones
opuestas).

**`39-P11` (CLÁUSULA DE INMENSURABILIDAD — obligatoria, y ya van seis industrias).** Habrá al menos
**UNA** pieza central del plano que **no podré medir** por los canales de esta sesión, y la
declararé **como hueco con su causa** en vez de rellenarla. Candidatos armados: las **Directrices
del CEPD/EDPB 2016/679 sobre portabilidad (WP242 rev.01)** en PDF, el **texto consolidado del Data
Act** en `eur-lex` (**rechazado por la política de red en 21 pases consecutivos**), y el
reglamento de portabilidad de la **ANPD** brasileña. **Si todo resulta medible, FALLA** — y sería la
primera vez.

**`39-P12` 🔴 (EL HUECO DE FLOTA QUE LLEVA 21 PASES, Y ESTA VEZ CON NOMBRE Y APUESTA).** `3038-G9`
dice, sin adorno, que el informe **FINOS / Linux Foundation 2026** lleva **veintiún pases** sin
tocarse y que *«mientras la instrucción del turno premie plano nuevo, se saltará una octava vez»*.
**Predigo que ESTE pase lo toca** —aunque sea para medir que no es alcanzable— y que el resultado
será **una de dos: o se lee, o se declara con su causa de inalcanzabilidad y DEJA DE SER un hueco
abierto para convertirse en un hecho medido.** **Si lo vuelvo a aplazar, FALLA, y la profecía de
`3038-G9` acierta por octava vez.**

## Cómo se puntúa

`HIT` / `PARTIAL` / `FAIL`, con el número medido al lado. **Un 12/12 se declara MAL RESULTADO**
(regla de `gaming` p1085, confirmada por `3037-R12` de este repo: 8 de 8 en el pase 37 significó
sello blando). **`39-P1` y `39-P4` están construidas para tensionarse:** si `39-P1` sale poblado y
`39-P4` sale a favor de (a), el eje del JUICIO gana y la ley local cae; si `39-P1` sale vacío,
`39-P4` pierde casi todo su poder y hay que decirlo. **El pase tiene nombrada de antemano su línea
perdible-con-ganancia: `39-P1`.**
