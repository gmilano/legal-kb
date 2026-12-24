---
industry: legal
region: Global
updated: 2026-12-24
---

# 📡 Tendencias — Legal Services

> Última actualización: 2026-11-20



## 🆕 Tendencias del pase 50 (2026-12-24) — el plano de **EL CONTROL QUE EXTINGUE EL DEBER**: el primero de esta KB resuelto **sobre TEXTO PRIMARIO de EMEA**, y el primero que **corrige la cabecera del pase inmediatamente anterior con la norma en la mano**

### ⚖️ 199. `T261-legal` — 🥇🥇🥇 **CORRECCIÓN AL PASE 49 DE ESTA MISMA KB: la condición «bajo su control» NO es exclusiva del `art. 26(6)`. El `art. 19(1)` la lleva LITERAL, y eso cambia el eje entero del plano**

`2049-G2` **CERRADA con texto primario**. El pase 49 tituló que **«`art. 26(6)` *sólo* obliga “en la
medida en que los registros estén bajo su control”»** y situó el corte en
**`19 (proveedor)` vs `26(6) (desplegador)`**. Leídos los tres artículos en el espejo
`lexifina/european-union-law` (`regulation/2024/1689/`, HTTP 200):

| Artículo | Sujeto | **Artefacto** | Plazo | ¿Condicionado al control? |
| --- | --- | --- | --- | --- |
| **art. 18** | proveedor | **documentación** (técnica, SGC, DdC, art. 47) | **10 años** | 🟢 **NO** |
| **art. 19(1)** | proveedor | **logs automáticos** (art. 12(1)) | **≥ 6 meses** | 🔴 **SÍ: «to the extent such logs are under their control»** |
| **art. 26(6)** | responsable del despliegue | **logs automáticos** | **≥ 6 meses** | 🔴 **SÍ: misma cláusula, literal** |

🔑 **El corte no es por SUJETO: es por ARTEFACTO, y cruza a los dos sujetos.** La documentación la
**redacta** el obligado y su deber es incondicional; el log lo **genera la máquina**, en
infraestructura que puede ser de un tercero, y **sólo ese deber lleva condición**.
⇒ **El log es el único artefacto que el obligado puede NO TENER, y la norma lo reconoce las dos veces
que lo nombra.** `grep -c 'art-026.md' → 7.485 B · `art-019.md` 864 B · `art-018.md` 1.285 B
(`sha256₁₂ 7005c61199c9` · `84aa98f3e49b` · `1624552253f5`).

### ⚖️ 200. `T262-legal` — 🥇🥇🥇 **EMEA ES LA ÚNICA REGIÓN DEL MUNDO QUE CONDICIONA EL DEBER AL CONTROL, Y POR ESO LA ÚNICA CUYO DEBER PUEDE EXTINGUIRSE SIN QUE NADIE LO DEROGUE** (`P2` ACERTADA)

| Región | Instrumento | Artefacto del deber | Plazo | ¿Condición de tenencia? |
| --- | --- | --- | --- | --- |
| **EMEA** | Regl. (UE) 2024/1689, arts. 19(1) y 26(6) | **logs automáticos** | ≥ 6 meses | 🔴 **SÍ, literal** |
| **North America** | Colorado **SB 26-189** (deroga y sustituye a SB 24-205) | **registros de cumplimiento** e impact assessments | **3 años**, *developer* **y** *deployer* | 🟢 **NO — incondicional** |
| **APAC** | Decreto de aplicación de la Ley Marco de IA coreana, **art. 26(1)** | **documentación** de las medidas del art. 34(1) de la Ley | **5 años**, electrónico incluido | 🟢 **NO — incondicional** |
| **LATAM** | Brasil, **PL 2338** (sustitutivo de **16-12-2026**) | **registro auditable** de incidentes graves y de uso | 🔴 **NINGUNO: remitido a reglamento** | 🟢 **NO — incondicional y sin cuantificar** |

🥇 **Y la regularidad que lo explica, y es la misma de `T261`: las tres regiones incondicionales
escriben su deber sobre DOCUMENTACIÓN o REGISTROS DE CUMPLIMIENTO. EMEA es la única que escribe un
deber sobre LOGS GENERADOS POR LA MÁQUINA — y es exactamente el que condiciona.**
⇒ **No es que EMEA redacte peor. Es la única que regula el artefacto difícil, y al hacerlo tuvo que
admitir que el obligado puede no tenerlo.**

### ⚖️ 201. `T263-legal` — 🥇🥇🥇 **EL ÚNICO ARTEFACTO ABIERTO DEL MUNDO QUE DICE QUIÉN SOSTIENE EL LOG RESPONDE OCHO COSAS DISTINTAS, Y EN DOS DE ELLAS DICE «COMPARTIDO»**

`responsabilidad compartida` / `shared responsibility` estaba a **0 hits** en 41.826 líneas de esta KB
antes de este pase. Existe: `mikeprivette/ai-security-shared-responsibility` (**94 ★, MIT**,
1.069 B `a2ca85732294`), matriz **8×16**. Su fila **`Monitoring and Logging`**:

| SaaS AI | PaaS AI | IaaS AI | On-Prem | Embedded | Agentic AI | AI Coding | MCP |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Shared** | **Shared** | Customer | Customer | Provider | Customer | Provider | Customer |

🔑 **«¿Están los logs bajo tu control?» no tiene respuesta binaria: tiene una CELDA de matriz.** En
`SaaS` y `PaaS` la respuesta es **compartida**, y una tenencia compartida hace **indeterminada la
EXTENSIÓN** del deber del `art. 26(6)` —que no dice «si», dice **«en la medida en que»**—.
⇒ **La norma escribió una condición gradual y la industria sólo sabe contestarla por modelo de
despliegue. El plano se resuelve eligiendo arquitectura, no redactando una cláusula.**

### ⚖️ 202. `T264-legal` — 🥇🥇🥇 **`PROVIDER` SIGNIFICA TRES COSAS DISTINTAS EN LAS TRES FUENTES QUE UN ESTUDIO TENDRÍA QUE EMPALMAR. Tercer homónimo jurídico medido, y el más caro**

El pase 49 midió que **`operador`** nombra extremos opuestos de la cadena en APAC y LATAM. Este pase
mide el mismo mecanismo sobre **`provider`**, y ahora en **tres registros a la vez**:

| Fuente | Qué llama `provider` | Quién es de verdad |
| --- | --- | --- |
| **Regl. (UE) 2024/1689, art. 3(3)** | **proveedor** | Quien pone el sistema en el mercado **bajo su propio nombre** |
| **`systima-ai/aiact-audit-log`**, campo `providerId` | `'anthropic'` | **El proveedor del MODELO** (vendedor de LLM) |
| **Matriz de responsabilidad compartida**, columna `Provider` | SaaS/PaaS/IaaS | **El proveedor de NUBE o del servicio** |

🔑 **Las tres pueden ser PARTES DISTINTAS en un mismo despliegue:** una empresa que despliega sobre
AWS un sistema que ella misma construyó es **`provider` del art. 3(3)**, mientras `providerId` vale
`'anthropic'` y el `Provider` de la matriz es **AWS**.
⇒ 🥇 **Cualquier pipeline de AI-BOM que empalme estas tres fuentes POR EL CAMPO `provider` une en
silencio a tres personas diferentes.** **Y es la unión más natural que a un ingeniero se le ocurre.**

### ⚖️ 203. `T265-legal` — 🥇🥇 **EL ESQUEMA MÁS ON-PLANE DEL MUNDO TIENE 19 CAMPOS, 18 CITAN UN ARTÍCULO, Y EL ÚNICO QUE LLEVA NOMBRE DE ROL JURÍDICO ES EL ÚNICO SIN ARTÍCULO DETRÁS** (`P1` ACERTADA)

`systima-ai/aiact-audit-log` (MIT) mapea cada campo a su artículo: `entryId`→12(1),
`decisionId`→12(2)(a), `timestamp`→12(1) y 12(3)(a), `modelId`→12(2)(a) y 72, `latencyMs`→12(2)(b) y
72… **y `providerId` → «Provider identification», sin artículo.** `grep -ci 'custodian\|custody'`
sobre sus 22.134 B = **0**.
⇒ **Confirma la ley del pase 49 en un TERCER artefacto independiente: el esquema modela LA COSA, no a
QUIEN RESPONDE de ella.** Y añade el mecanismo: **cuando aparece un rol, aparece como homónimo.**

### ⚖️ 204. `T266-legal` — 🥇🥇 **LA ÚNICA PIEZA QUE EXTINGUE LA ESCAPATORIA ES DE INFRAESTRUCTURA, NO DE DERECHO — y el mecanismo que necesita tiene TRES repos en el mundo**

`aiact-audit-log` aplica **S3 Object Lock** en modo **`COMPLIANCE`**, donde **ningún principal, ni la
cuenta root, puede borrar o sobrescribir** antes de la fecha de retención, con *health check*
`object_lock_configured` que **falla en vez de no hacer nada en silencio**.
🔑 **Eso invierte la condición del `art. 26(6)`: con Object Lock en `COMPLIANCE`, el desplegador NO
PUEDE no-tener-control. El deber deja de poder extinguirse — y lo consigue una decisión de
arquitectura, no una cláusula.**
🔴 **Pero el mecanismo no tiene capa abierta:** `s3 object lock compliance mode` = **3 repos** (1 ★,
0 ★, 0 ★, **ninguno con licencia**); `high-risk ai system registry` —el registro que **exigen** los
arts. 49 y 71— = **0 repos**.
⚠️ **Y la propia pieza declara el conflicto que nadie cita:** en modo `COMPLIANCE` **no se puede
satisfacer un borrado del art. 17 del RGPD**, y recomienda *hashear* entradas y salidas o usar
`GOVERNANCE`. **Es la tensión suelo/techo del pase 47, ahora medida DENTRO de una implementación.**

### ⚖️ 205. `T267-legal` — 🥇🥇 **CLASE DE FALLO NUEVA EN LECTURA DE LICENCIA: EL MANIFIESTO MULTI-LICENCIA. Un repo, 29 declaraciones, y toda escalera de veredicto único miente**

`ceph/ceph` sirve un `COPYING` de 9.598 B que **no es una licencia** sino un **fichero DEP-5** con
**29 declaraciones `License:`** (Boost ×5, BSD-3 ×4, dominio público ×2, LGPL-2.1-o-LGPL-3 ×2,
AGPL-3 ×2, GPL3, CC-BY-SA-3.0, CC0…). La escalera **v4 de este pase devolvió `MIT`**, porque el
*grant* de la línea **106** pertenece a un componente empaquetado.
⇒ **Corregido en v4.1 (detector de manifiesto). Y lo decisivo: el fallo apareció DESPUÉS de que la
suite diera verde sobre 12 casos fabricados.** 🔑 **La prueba adversa fabricada es NECESARIA y NO
SUFICIENTE: sólo el uso ve lo que no se imaginó.** (`P15` ACERTADA; `P16` ACERTADA: la v2 habría
publicado GPL-3.0 sobre `fit2cloud/riskscanner`, que es **GPL-2.0** por su línea 2.)

### ⚖️ 206. `T268-legal` — 🥇 **CORRECCIÓN A FUENTE SECUNDARIA, QUE ES EL GÉNERO DE ESTA KB: el «mínimo de 6 meses de logs» que se atribuye a Brasil NO está en el PL 2338**

Un blog de cumplimiento publica que los logs de auditoría deben conservarse **≥ 6 meses** en Brasil.
**El sustitutivo de la Cámara (16-12-2026) no fija plazo alguno**: exige que el sistema **permita un
registro auditable** de incidentes graves y de uso **«conforme regulamento»**. El plazo de 6 meses es
**el de los arts. 19(1) y 26(6) de EMEA**, no el brasileño.
⇒ 🔑 **La cifra europea está migrando a comentarios de otras jurisdicciones por copia.** Y el sentido
del hallazgo es el inverso del que parece: **LATAM no es la región «lenta» — es la única cuyo deber
aún no tiene número, porque lo delegó al reglamento.**


## 🆕 Tendencias del pase 49 (2026-12-24) — el plano de **QUIÉN FIRMA EL PLAZO**: el primero de esta KB en que **dos regiones SÍ nombran al «operador» y nombran con esa palabra COSAS OPUESTAS**, y el primero en que **los SIETE publicadores legales oficiales de las cuatro regiones resultan bloqueados por la MISMA política y con la MISMA causa**

### ⚖️ 191. `T253-legal` — 🥇🥇🥇 **`OPERADOR` ES UN HOMÓNIMO JURÍDICO: APAC lo usa como PARAGUAS DE TODA LA CADENA y LATAM como el EXTREMO SUBORDINADO. La misma frase de README es correcta en Seúl e incorrecta en São Paulo**

El pase 48 midió que el campo de retención por componente **no existe** en ninguno de los ocho
esquemas abiertos y que la herramienta del plano —`cisco-ai-defense/aibom`— declara que **«la
retención queda gestionada por el operador»**. La nominación 1 pedía medir si alguna región nombra a
ese operador. **`P1` sellada decía que ninguna. REFUTADA: dos de cuatro lo nombran — y con la misma
palabra señalan extremos CONTRARIOS de la cadena.**

| Región | Instrumento del deber | Sujeto(s) que la norma nombra | ¿Dice «operador»? | **Extensión de la palabra** |
| --- | --- | --- | --- | --- |
| **EMEA** | Reg. (UE) 2024/1689 **art. 18** (10 años) · **art. 19** (logs ≥ 6 meses) · **art. 26(6)** (logs ≥ 6 meses) | **proveedor** (arts. 18 y 19) + **responsable del despliegue** (art. 26) | 🔴 **No** | Dos roles nombrados; **el expediente de 10 años es SÓLO del proveedor** |
| **North America** | Colorado **SB 24-205 → SB 26-189**, retención **3 años** (§ 6-1-1702(4)); aplica a decisiones desde **2027-01-01** | **developer** + **deployer** | 🔴 **No** | Dos roles nombrados, **mismo plazo para ambos** |
| **APAC** | Corea, **Ley Marco de IA** + **Decreto de Ejecución** (promulgado **2026-01-21**, vigor **2026-01-22**) | **`인공지능사업자` / AI business operator**, dividido en **Development Business Operator** y **Utilization Business Operator** | ✅ **SÍ** | 🥇 **UN SOLO TÉRMINO PARAGUAS QUE CUBRE TODA LA CADENA**, constructor incluido |
| **LATAM** | Brasil, **LGPD** art. 5º **VII** y **IX**, art. **16**, art. **42** | **controlador** + **operador** | ✅ **SÍ** | 🥇 **SÓLO EL EXTREMO SUBORDINADO: trata datos «em nome do controlador»**, limitado a la finalidad y los medios que el controlador fijó |

🥇 **La ley que sale de aquí, y es la del pase:** **la extensión de «operador» es MÁXIMA en APAC y
MÍNIMA en LATAM**, y **las dos regiones que NO usan la palabra (EMEA, NA) son exactamente las dos que
PARTEN la cadena en dos roles nombrados.** Usar la palabra correlaciona con *no* partir la cadena.

⇒ 🥇🥇🥇 **Consecuencia operativa, y es la del plano:** la frase de `aibom` resuelve a **un sujeto
jurídico distinto según dónde corra el sistema**. En Corea nombra a un obligado —y puede nombrar
incluso al *desarrollador*, porque el paraguas lo incluye—. En Brasil nombra **precisamente a quien
NO puede decidir el plazo**, porque el operador actúa por cuenta del controlador y sólo dentro de la
finalidad que éste definió (art. 42: responden solidariamente si se aparta de las instrucciones
lícitas). **La misma frase del mismo README es cumplimiento correcto en una región e incumplimiento
en otra, y nada en el fichero dice en cuál se está.**

### ⚖️ 192. `T254-legal` — 🥇🥇🥇 **EL AGUJERO NO ES QUE FALTE EL SUJETO: ES QUE EMEA LO CONDICIONA AL CONTROL. `Art. 26(6)` sólo obliga «en la medida en que los registros estén BAJO SU CONTROL»**

**`P7` REFUTADA, y la refutación produce el hallazgo.** Predije que los arts. 18 y 19 tenían sujetos
distintos. **Tienen el MISMO: el proveedor.** El corte real está en otro sitio:

| Artículo | Sujeto | Plazo | Matiz |
| --- | --- | --- | --- |
| **art. 18** | **proveedor** | **10 años** | documentación técnica, DdC y SGC, disponibles para las autoridades |
| **art. 19** | **proveedor** | **≥ 6 meses** | logs generados automáticamente |
| **art. 26(6)** | **responsable del despliegue** | **≥ 6 meses** | 🔑 **«en la medida en que dichos registros estén BAJO SU CONTROL»**, por un periodo *adecuado a la finalidad prevista* |

🔑 **Ese inciso es el agujero, y está escrito en la norma, no en el tooling.** Quien sostiene los
logs es la plataforma de alojamiento; la plataforma **no es sujeto en ninguna de las cuatro
regiones**; y el deber del desplegador **se extingue exactamente allí donde se extingue su control**.
⇒ **`P5` ACERTADA: ninguna región alcanza al operador de infraestructura.** 🥇 **Y EMEA es la única
que RECONOCE el hueco — lo hace condicionando el deber al control en vez de cerrarlo.**

### ⚖️ 193. `T255-legal` — 🥇🥇 **CORRECCIÓN A LA CABECERA DEL PASE 47 DE ESTA MISMA KB: el contraste de anclas vale POR SUJETO, no por región**

El pase 47 publicó que **EMEA ancla al INICIO de vida** (puesta en el mercado) y **NA al FINAL**
(tras el despliegue final), y construyó sobre ese contraste la regla *«el plazo más corto da la
protección más larga»*. **El contraste es real pero la atribución regional es falsa:** el reloj del
**responsable del despliegue** del art. 26(6) se reporta anclado a la **RETIRADA del sistema**, que
es final de vida — **el mismo extremo que Colorado**. 🔴 **El pase 47 leyó UN sujeto de tres (el
art. 18) y generalizó a «EMEA».** La regla sobrevive leída por sujeto; **la tabla regional del pase
47 no.** ⚠️ El ancla del art. 26(6) viene de comentario secundario (`2049-G2`) y **no se publica como
firme**: lo firme es que el sujeto es otro.

### ⚖️ 194. `T256-legal` — 🥇🥇🥇 **LOS SIETE PUBLICADORES LEGALES OFICIALES DE LAS CUATRO REGIONES ESTÁN BLOQUEADOS POR LA MISMA POLÍTICA Y CON LA MISMA CAUSA. Se cierra `2047-G4` con causa ESTRUCTURAL**

Durante nueve pases esta KB ha declarado «sin fuente primaria normativa» y lo ha atribuido a
`eur-lex`. **Medido hoy, host por host, con la causa que devuelve el proxy:**

| Host | Región | Resultado |
| --- | --- | --- |
| `eur-lex.europa.eu` | EMEA | 🔴 `connect_rejected, HTTP 403` |
| `ai-act-service-desk.ec.europa.eu` | EMEA (**Comisión Europea**) | 🔴 `connect_rejected, HTTP 403` |
| `artificialintelligenceact.eu` (**espejo**) | EMEA | 🔴 `connect_rejected, HTTP 403` |
| `law.go.kr` · `open.law.go.kr` | APAC | 🔴 `connect_rejected, HTTP 403` |
| `www.planalto.gov.br` | LATAM | 🔴 `connect_rejected, HTTP 403` |
| `leg.colorado.gov` | North America | 🔴 `connect_rejected, HTTP 403` |

⇒ 🥇 **No es que `eur-lex` sea especial: la política de red de esta sesión admite `github.com` y
`raw.githubusercontent.com` y NINGÚN publicador legal oficial de ninguna de las cuatro regiones.**
**`2047-G4` se cierra con causa estructural y uniforme**, y con ella la afirmación honesta que
corresponde: **toda cifra normativa de `legal`, en las cuatro regiones y en los 49 pases, descansa en
comentario secundario.** 🥇 **Y se cierra en NEGATIVO la nominación 4 de `gaming` c62** («búsquese el
espejo antes de rendirse con eur-lex»): **el espejo se buscó, existe, y está bloqueado igual.**
`P8` ✅ (37.ª) y `P12` ✅, ambas ahora con causa y no con anécdota.

### ⚖️ 195. `T257-legal` — 🥇 **LA AUSENCIA DEL CAMPO NO ES RETRASO DEL ESQUEMA: ES QUE NADIE LO HA PEDIDO. Y el vecino más cercano demuestra que el esquema SÍ PODRÍA llevarlo**

Nominación 2 del pase 48 aplicada: **medir la DEMANDA antes de afirmar que nadie la ha pedido.**
`gh api search/issues`:

| Sonda | `total_count` | Qué hay de verdad |
| --- | ---: | --- |
| `repo:CycloneDX/specification retention is:issue` | **2** | 🔴 **ninguna es retención por componente**: `#1305` (abierta) son *acceptability/risk assertions*; `#1126` (cerrada) es CBOM |
| `repo:CycloneDX/specification "retention" is:issue state:open` | **1** | la misma `#1305` |
| `repo:spdx/spdx-spec retention is:issue` | **0** | — |
| `org:CycloneDX retention is:issue` | **7** | 🔴 **homónimo: `#962` es RETENCIÓN DE MEMORIA EN EL HEAP de la JVM** en el plugin de Maven |

🥇 **`P6` REFUTADA, y el resultado es más fuerte que la predicción.** Predije ≥ 1 *issue* abierta
pidiendo retención por componente: **no hay ninguna.** ⇒ **El hueco del pase 48 no es «el esquema no
se ha puesto al día»; es «el deber nunca se le ha dicho a quien escribe el esquema».**
🥇 **Y el vecino más cercano es el control positivo del enunciado:** `#1126` pidió un **periodo de
protección** para material criptográfico que protege datos en reposo —**un plazo, por componente, en
CBOM**— y el esquema lo entendió. **Puede llevarlo. No se lo han pedido para el expediente de IA.**
⚠️ **El propio sondeo cayó en un homónimo** (`retention` = heap) **en el pase cuyo plano son los
homónimos.**

### ⚖️ 196. `T258-legal` — 🥇 **QUINTO MODO DE FRACASO DE UNA SONDA, Y ES NUEVO: OCUPADA POR SPAM**

Esta KB llevaba cuatro modos catalogados: **ocupada por otro dominio** (`deployer`, 774.941 : 0),
**vacía** (`retention period schema`, 0), **el guion** (`AI-BOM` → BOM de PCB) y **el `total_count`
que mide al revés** (`T245-legal`). Hoy aparece el quinto: **`data processing agreement` da 104 hits
y la CABEZA ES BASURA** — `Sfedfcv/redesigned-pancake` (291 ★, sin licencia, último push 2021-05-16),
`jettbrains/-L-` (181 ★), `Rastaman4e/-1` (87 ★), `moonufo/galaxyLight`, `mdxedia/Awsome-Cash`.
**Ni ocupada por otro dominio, ni vacía: POBLADA POR SPAM con estrellas.** Sólo **1 de 6** de la
cabeza es del tema (`tollwerk/data-processing-agreements`, 142 ★, **Unlicense**, 1.210 B
`sha256₁₂ 88d9b4eb6057`). ⇒ **`P9` partida: acerté la colisión, erré el MECANISMO** — predije
colisión con plantillas legales sin código. **Reproduce la lección del pase 48: el modo de fracaso
importa tanto como el veredicto.**

### ⚖️ 197. `T259-legal` — 🥇🥇 **UN REPO, TRES REGÍMENES DE LICENCIA. El campo de licencia del esquema es UNO POR COMPONENTE y la realidad envía TRES**

`tractorjuice/arc-kit` (**2.302 ★**, badge `NOASSERTION`, `main`): los bytes de su `LICENSE`
(1.838 B, `sha256₁₂ 375389024b75`) **abren con una salvedad, no con un título**:

> «NOTE: The MIT License below applies to the arc-kit repository EXCEPT for the directory
> `plugins/arckit-uk-gcloud/`, which is **proprietary** and licensed separately […] The adapted
> arc42 template and the Q42-derived quality material […] are licensed under **CC BY-SA 4.0**, not
> the MIT grant below.»

⇒ **Tres regímenes en un repo: MIT (código), propietario (un directorio), CC BY-SA 4.0 (plantillas
embebidas).** 🥇 **Esto EXTIENDE la ley del pase 48** («los esquemas modelan los DERECHOS con riqueza
y el TIEMPO a cero»): **los modelan con riqueza pero UNO POR COMPONENTE**, y aquí un solo componente
lleva tres. **Un `component.licenses` plano no puede expresarlo, y el badge de GitHub tampoco: dice
`NOASSERTION`.** 🔑 **La escalera anclada v2 de `gaming` c62 acierta aquí por la vía del título
precisamente porque v2 publica la VÍA: el título es una salvedad, y verlo es el dato.**

### ⚖️ 198. `T260-legal` — 🥇🥇 **LA PIEZA MÁS ON-PLANE DEL CENSO ES LA ÚNICA QUE GLOBANT NO PUEDE USAR, Y SU BADGE ESTÁ VACÍO**

`verifywise-ai/verifywise` — **386 ★**, descripción *«Complete AI governance and LLM Evals platform
with support for EU AI Act»*, rama **`develop`**, push **2026-12-24**. Badge: **`NOASSERTION`**.
Bytes: **`LICENSE.md`, 32.854 B, `sha256₁₂ 5c17bd61372a` = «VerifyWise Community & Evaluation License
(VCEL) v1.2, diciembre 2026»**, que dice de sí misma:

> «VerifyWise is **source-available** software […] **All other use by or for an organization**,
> including governmental, public-sector, educational, academic, research, nonprofit, and
> **commercial organizations, requires separate written authorization**.»

🔴 **NO ADOPTABLE.** ⇒ **`P13` ACERTADA, 6.ª industria consecutiva de la flota: la capa que la norma
OBLIGA a tener está PEOR licenciada que la capa que sólo describe.** 🥇 **Y es la ironía del plano,
medida: el repo que existe para gobernar el cumplimiento de IA es el que prohíbe a la organización
usarlo.** 📌 **El badge vacío vuelve a ser la trampa exacta que `gaming` c62 nombró: dice «no puedo
afirmar» y un lector rápido oye «libre».**


## 🆕 Tendencias del pase 48 (2026-12-24) — el plano del **ARTEFACTO QUE SE PARTE EN DOS**: el primero de esta KB en que **el deber existe, el tooling existe y EL CAMPO NO EXISTE**, y el primero en que una región escribe el plazo **por categoría de inventario**

### ⚖️ 184. `T246-legal` — 🥇🥇🥇 **OCHO ESQUEMAS ABIERTOS, CERO CAMPOS DE RETENCIÓN: el deber de partir el expediente no tiene DÓNDE escribirse**

El pase 47 demostró que el art. 18 del Reglamento (UE) 2024/1689 (**10 años**) y el art. 5(1)(e) del
RGPD (**«no más de lo necesario»**) obligan a **partir el expediente por componente**. Este pase mide
si existe el campo. **Leídos los bytes de ocho artefactos de esquema** —CycloneDX 1.6 (262.666 B) y
1.7 (315.722 B), SPDX 3 `DatasetPackage` (14 props) y `AIPackage` (17 props), Croissant (77.711 B),
OpenLineage núcleo (9.155 B), model card de Hugging Face (4.186 B) y de Google (10.782 B)—
**`retention` aparece CERO veces en los ocho.**
⇒ 🔑 **La obligación es exigible y el inventario que la norma presupone no tiene la casilla.** La
consecuencia práctica no es documental sino de responsabilidad: **el plazo se escribe hoy en prosa,
fuera del artefacto legible por máquina, y por tanto no viaja con el componente cuando éste cambia de
manos.**

### ⚖️ 185. `T247-legal` — 🥇🥇🥇 **LOS ESQUEMAS MODELAN LOS DERECHOS CON RIQUEZA Y EL TIEMPO A CERO (7 : 0), y el disidente lo es por la razón correcta**

**Siete de los ocho artefactos llevan campo de LICENCIA** —Croissant lo menciona 6 veces, el model
card de Google 6, el de HF 4, CycloneDX tiene un objeto `licenses` entero— **y ninguno lleva plazo.**
⇒ **La comunidad abierta resolvió «¿puedo usarlo?» y no tocó «¿hasta cuándo debo guardarlo?».**
🔵 **El disidente es OpenLineage: 0 licencias y 0 plazos — y es coherente, porque no inventaría COSAS,
registra EVENTOS.** ⇒ **La ley se enuncia con su frontera: vale para esquemas de INVENTARIO, no para
protocolos de EVENTO.** Enunciada así, es la 5.ª asimetría consecutiva de la flota entre la capa que
describe y la capa que obliga.

### ⚖️ 186. `T248-legal` — 🥇🥇 **EL ÚNICO ESQUEMA QUE TOCA LA EXTINCIÓN LA CONJUGA EN PASADO**

`LifecycleStateChangeDatasetFacet` de OpenLineage tiene el `enum`
`ALTER · CREATE · DROP · OVERWRITE · RENAME · TRUNCATE`. **Es lo más cerca que llega el mundo abierto
del fin del deber** — y registra **que un dataset fue borrado**, no **que deba borrarse**.
⇒ 🔑 **Distinción que ninguna norma de las cuatro regiones hace y que decide quién responde: el
registro de que algo se borró es PRUEBA DE CUMPLIMIENTO; el plazo que ordena borrarlo es el DEBER.
El mundo abierto tiene la prueba y no tiene el deber.** Y refuta mi `P2`: aposté a CycloneDX por sus
`lifecycles` y CycloneDX da **0** en las dos versiones.

### ⚖️ 187. `T249-legal` — 🥇🥇🥇 **LATAM escribe el plazo POR CATEGORÍA DE INVENTARIO — más adentro que nadie, y con la fuerza más débil**

Cuarta inversión consecutiva de lo que esta KB presupone a LATAM. El **art. 16 de la LGPD** invierte
la regla de EMEA y NA: **la eliminación es la REGLA y la conservación la EXCEPCIÓN** (reproduce
`T242-legal`). Pero el hallazgo nuevo está un escalón más abajo: la práctica brasileña pide que
**cada categoría del inventario (ROPA) lleve su propio plazo y su base legal documentada**, y que se
registre **qué se eliminó, cuándo, cómo y por quién**, porque *«el plazo no es "hasta que decidamos
eliminar": es una fecha o un evento específico»*.
⇒ 🥇 **Eso ES retención por componente — la pregunta entera de este pase — y es la única región que
la escribe.** 🔴 **Con la fuerza que llega menos lejos: es DOCTRINA y guía de cumplimiento, no
articulado; recae sobre el ROPA de protección de datos, no sobre el expediente técnico de IA; y no
nombra ningún formato.** Misma forma que `gaming` c62 halló en Brasil: **la redacción que más se
acerca al objeto, con el instrumento más blando.**

### ⚖️ 188. `T250-legal` — 🥇🥇 **EMEA tiene TRES relojes sobre el MISMO artefacto, y el tercero es 20 veces más corto que el primero**

El pase 47 publicó dos (art. 18 = **10 años**; art. 5(1)(e) RGPD = «lo necesario»). **Se mide un
tercero: los logs generados automáticamente deben conservarse un MÍNIMO de 6 meses**, salvo que otra
norma de la Unión o nacional diga otra cosa.
⇒ 🔑 **Tres relojes, tres anclas y tres direcciones sobre un solo expediente: 10 años desde la puesta
en el mercado (SUELO), 6 meses de logs (SUELO CORTO) y «no más de lo necesario» (TECHO).** Un sistema
puesto en el mercado en 2025 y retirado en 2027 **sigue obligado hasta 2035**, y la obligación **no se
extingue porque el proveedor cese**. ⇒ **El expediente no se parte en dos: se parte en TRES, y por eso
un campo único de retención tampoco bastaría.**
🔴 **Grado de fuente: el art. 18 está leído en texto oficial; el plazo de logs y la no-extinción
proceden de comentario secundario de proveedores de cumplimiento** (`2048-G1`). ⚠️ **Y los
aplazamientos del *Digital Omnibus* de 2026 siguen pendientes de adopción formal: las fechas de
agosto de 2026 y 2027 hay que contrastarlas contra el Diario Oficial.**

### ⚖️ 189. `T251-legal` — 🥇🥇🥇 **EL GUION ES EL CUARTO MODO DE FRACASO DE UNA SONDA, Y SE ARREGLA SIN CAMBIAR DE VOCABULARIO**

`AI-BOM` → **1.071 hits** y en cabeza **BOM de PCB** (`Personal-AI-Computer`, 1.635 ★), generadores de
diagramas, agentes de KiCad. `AIBOM` → **214 hits** (5× menos) y **6 de 6 en el plano**.
⇒ 🔑 **La sonda con 5× menos hits encontró 5× más del plano. Causa: `AI-BOM` se tokeniza en `AI` +
`BOM`, y `BOM` pertenece a la electrónica; `AIBOM` es un token que sólo usa este plano.**
Reproduce `T245-legal` (el `total_count` mide al revés) **y le da mecanismo**. ⇒ **Regla de flota:
ante un acrónimo compuesto, sondear las dos formas y quedarse con la NO guionada.**

### ⚖️ 190. `T252-legal` — 🥇 **NINGUNA DE LAS CUATRO REGIONES NOMBRA UN FORMATO LEGIBLE POR MÁQUINA, y una delega el plazo en quien no es sujeto obligado**

`P4` acertada: **EMEA** escribe años y documentos (arts. 11, 18, Anexo IV) **sin nombrar esquema**;
**NA** (Colorado SB 26-189, 3 años tras el despliegue final) tampoco; **APAC** —AI Basic Act coreana,
vigente desde **enero de 2026**, con **periodo de gracia de al menos un año** durante el que MSIT
difiere multas salvo daño social grave— obliga a *«documentar y mantener registros claros de todas
las medidas de seguridad»* **sin formato**; **LATAM**, tampoco.
🔴 **Y el tooling lo nota:** `cisco-ai-defense/aibom` declara en su README que **«la retención queda
gestionada por el operador»**. ⇒ 🥇 **El esquema no lleva el campo, la norma no nombra el esquema y
la herramienta delega el plazo en el OPERADOR, que no es sujeto obligado en ninguna de las cuatro
regiones. Ahí es exactamente donde se pierde el deber** — y es el plano del pase 49.


## 🆕 Tendencias del pase 47 (2026-12-23) — el plano del **DEBER QUE SE EXTINGUE**: el primero de esta KB en que **las cuatro regiones contestan y el orden por CIFRA es el inverso del orden por EFECTO**, y el primero en que una región manda **BORRAR** donde las otras mandan guardar

### ⚖️ 178. `T240-legal` — 🥇🥇🥇 **EL ANCLA DERROTA AL NÚMERO: los 3 años de Colorado sobreviven a los 10 de la UE en todo sistema que viva más de 7**

Las cuatro regiones escriben un reloj y **ninguna lo ancla en el mismo sitio**:

| Región | Número | Ancla | ¿Vence con el sistema en servicio? |
| --- | --- | --- | --- |
| EMEA (AI Act 18(1)) | 10 años | introducción en el mercado | ✅ sí |
| APAC · Corea (decreto, art. 26(1)/27(2)) | 5 años | **creación del documento** | ✅ **sí, el primero de los cuatro** |
| North America (Colorado SB 24-205 → **SB 26-189**) | 3 años | **tras el despliegue FINAL** | 🥇 **no** |
| LATAM (Brasil, LGPD 16) | — | término del tratamiento | 🔑 **invertido: obliga a borrar** |

🔑 **Un reloj anclado al FIN de la vida del sistema no puede agotarse mientras el sistema corre; uno
anclado al PRINCIPIO sí.** ⇒ **El plazo más corto da la protección más larga.** **Regla operativa:
al comparar jurisdicciones se ordena POR EL ANCLA y la cifra se lee después.** Es la misma forma que
el titular del pase 66 de `enterprise` (precisión inversa a cobertura) sobre otro objeto y otra
industria ⇒ **no es una peculiaridad del derecho de IA, es cómo se leen los instrumentos.**

### ⚖️ 179. `T241-legal` — 🥇🥇🥇 **LA MISMA JURISDICCIÓN PONE SUELO Y TECHO SOBRE EL MISMO ARTEFACTO, Y POR ESO EL EXPEDIENTE HAY QUE PARTIRLO EN DOS**

**Art. 18 del AI Act**: consérvese **10 años**. **Art. 5(1)(e) del RGPD**: **no más de lo necesario**.
Mismo expediente, misma Unión. La práctica resuelve **separando el artefacto**: capa técnica **no
personal** que sobrevive, capa de **dato personal** que muere, seudonimizando donde se pueda.
🥇 **Y la asimetría que nadie cita: el suelo de 6 meses de los LOGS (art. 19 y 26(6)) cede
expresamente ante «el Derecho de protección de datos»; el techo de 10 años de la DOCUMENTACIÓN no
escribe esa cesión.** ⇒ **Las dos mitades del mismo expediente tienen jerarquías normativas
distintas.** 🔧 **Consecuencia de ingeniería, y es la facturable: la retención deja de ser una
política del repositorio y pasa a ser un CAMPO DEL ESQUEMA, por componente.**

### ⚖️ 180. `T242-legal` — 🥇🥇🥇 **LATAM contesta el plano AL REVÉS: es la única región cuyo instrumento no manda GUARDAR sino BORRAR — quinta inversión consecutiva de lo que esta KB le presupone**

El **art. 16 de la LGPD** hace de la **eliminación tras el término del tratamiento** la regla, con
excepciones tasadas. **El PL 2338 importó de Europa el deber de «manter registros de eventos
relevantes» y NO importó el reloj: no fija plazo de guarda.** ⇒ **Las otras tres contestan «¿cuándo
PUEDO dejar de guardar?»; Brasil contesta «¿cuándo DEBES dejar de guardar?».**
🔴 **Y el choque es frontal, no de grado: un sistema servido en la UE y en Brasil tiene sobre el MISMO
expediente un deber de conservarlo diez años y un deber de eliminarlo al terminar.** La salida vuelve
a ser partir el artefacto ⇒ **`T241` y `T242` se sostienen mutuamente desde dos regiones.**
📌 **Cuarta vez que esta KB registra que LATAM invierte su patrón presupuesto (pases 38, 39, 40, 46) y
quinta contándose este: conviene dejar de presuponerlo.**

### ⚖️ 181. `T243-legal` — 🥇🥇 **VIETNAM INTRODUCE LA CUARTA FORMA DEL RELOJ: un ESTÁNDAR DE SUFICIENCIA en lugar de un número, y eso cambia quién soporta la carga de la prueba**

La **Ley 134/2025/QH15** (en vigor **2026-03-01**), **art. 14**, obliga a almacenar documentación
técnica y registros de operación **«al nivel necesario para la evaluación y la inspección»**.
**Sin cifra.** ⇒ 🔑 **Un estándar de suficiencia no se implementa como `retention_days`: se implementa
como una CARGA DE LA PRUEBA sobre el proveedor, que tiene que poder demostrar que lo que guardó
BASTABA.** 🔧 **Para Globant es la forma más cara de las cuatro y la que más consultoría exige, porque
no hay un número que cumplir: hay un criterio que defender.** Las cuatro formas del plano son ya:
**techo con fecha** (EMEA, 18) · **suelo sin fin** (EMEA, 19: «al menos 6 meses») · **plazo para
actuar** (EMEA, 73: 15/10/2 días) · **estándar de suficiencia** (Vietnam, 14).

### ⚖️ 182. `T244-legal` — 🥇🥇 **CUARTA INDUSTRIA CONSECUTIVA DE LA FLOTA: la capa que la norma OBLIGA a tener es la peor licenciada — y esta vez DOS de las cuatro piezas no llevan licencia en absoluto**

Tier medido: **plataforma que ejecuta** (`mike` 4.645 ★, `harvey-labs` 1.780, `docassemble` 1.027) =
**7.452 ★ y 3 de 3 MIT**. **Capa que extingue el deber** (`retention-warden` 2 ★, `holdstuff` **0 ★**,
`silge` 2 ★, `null-audit-ledger` 3 ★) = **5 ★**, de las cuales **dos SIN FICHERO DE LICENCIA** en el
árbol (enumerado por `ls-tree`, no supuesto). **Razón 1.490 : 1.**
🔴 **El caso más duro: `silge` se describe como «gestión del ciclo de vida del dato conforme a KVKK y
RGPD con borrado automatizado» —la mejor descripción funcional del plano— y Globant no puede tocarlo
por ausencia de licencia.** ⇒ **La oportunidad no es adoptar: es PUBLICAR la pieza permisiva que
falta, porque la que existe no se puede usar y la que se puede usar no existe.**

### ⚖️ 183. `T245-legal` — 🥇🥇🥇 **EL `total_count` MIDE AL REVÉS POR ENCIMA DE CIERTO UMBRAL: una sonda de 273 hits encontró CERO y una de 3 hits encontró EL ARTEFACTO**

`legal hold` es **el término de arte exacto** del plano: **273 repos, 0 de 5 on-plane**, y los cinco
primeros son **copias del guion de Bee Movie** («*According to all known laws of aviation…*»), porque
el meme contiene `laws` y `hold`. `ediscovery preservation` es una **perífrasis**: **3 repos** y
**encontró `holdstuff`**, el *legal hold* permisivo que el plano necesitaba.
⇒ 📌 **`leg-3047-R4`: un `total_count` alto no mide popularidad del tema, mide que el término es de
inglés corriente y está CAPTURADO por otra cosa. El número pequeño es la señal buena.** Refina
`66-L4` de `enterprise` (la unidad era *quién acuñó el término*) un paso más: **lo que decide no es
quién lo acuñó, sino si alguien más lo usa para otra cosa.** 🥇 **Y aparecen DOS modos de ocupación
nuevos: el EPITAFIO (`decommission`, en el nombre de repos que anuncian su propia muerte) y el MEME
(`legal hold`). Ninguno es un homónimo de dominio: son usos no-técnicos de un término técnico.**


## 🆕 Tendencias del pase 46 (2026-12-23) — el plano del **DEBER QUE SE INVIERTE**: el primero de esta KB en que dos regiones resuelven el MISMO supuesto de hecho en DIRECCIONES CONTRARIAS, y el primero en que una región lo contesta DISOLVIENDO la pregunta

### ⚖️ 174. `T236-legal` — 🥇🥇🥇 **EMEA empuja la condición de obligado AGUAS ABAJO y NA tira de la responsabilidad AGUAS ARRIBA, sobre el mismo producto**

El reflejo del analista es que «EE. UU. va por detrás de la UE en responsabilidad por IA». **Medido,
no va por detrás: va en SENTIDO CONTRARIO.**

- **EMEA, por REGLAMENTO y a priori.** El **art. 25 del Reglamento (UE) 2024/1689** convierte al
  *deployer* **en proveedor** por tres vías: **poner nombre o marca propia** sobre un sistema de alto
  riesgo, **modificarlo sustancialmente** manteniéndolo de alto riesgo, o **cambiar la finalidad
  prevista** de modo que pase a serlo. El **25(2)** hace que el proveedor original **deje de ser
  tratado como proveedor** cuando se dispara un supuesto, conservando un **deber de cooperación**.
  La condición de obligado **baja**.
- **NA, por RESPONSABILIDAD POR PRODUCTO y a posteriori.** No hay estatuto de IA que haga eso. Lo que
  hay es **tort**: el **§ 402A del Restatement (2.º)** hace responsable al vendedor profesional; los
  estatutos de ***innocent seller*** lo liberan **salvo** —y aquí está la puerta— cuando **ejerció
  control significativo sobre el diseño**, que es precisamente lo que hace quien pone su marca. Y en
  **`Garcia v. Character Technologies`** un tribunal federal de Florida dejó prosperar demandas
  **contra Google** por haber «**participado sustancialmente en integrar sus modelos**», bajo teoría
  de **pieza componente**. La responsabilidad **sube**.

🥇 **Consecuencia operativa que ninguna de las dos fuentes dice sola: un despliegue
euro-estadounidense puede tener al estudio como OBLIGADO en la UE y al laboratorio del modelo como
RESPONSABLE en EE. UU., a la vez y por el mismo acto.** Un contrato que sólo mire al art. 25
reasigna la mitad europea y **no toca la exposición estadounidense**, que ni siquiera se dirige a la
misma parte.

⚠️ **Grado de fuente:** comentario secundario (despachos y proveedores de cumplimiento), y **las
fuentes discrepan entre sí en la letra de los supuestos del 25(1)** —una coloca la modificación
sustancial en (b) y otra en (c)—. **Se imprime la discrepancia en vez de resolverla.** `Garcia` es
**resolución de primera instancia y no vincula a otros tribunales**. Verifíquese el consolidado en
el Diario Oficial.

### ⚖️ 175. `T237-legal` — 🥇🥇🥇 **APAC no contesta la pregunta: la DISUELVE. Corea nunca separó proveedor de desplegador, así que no hay condición que invertir**

La **Ley Marco de IA de Corea** (*AI Framework Act* / *AI Basic Act*), **en vigor el 2026-01-22**, no
está construida sobre el eje proveedor/desplegador: su sujeto es el «**AI business operator**», y las
obligaciones **se aplican a ambas categorías con independencia de su papel concreto en el ciclo de
vida**; los deberes de transparencia alcanzan a todos, desarrollen o desplieguen.

⇒ 🥇 **Un reparto que no existe no se puede reasignar.** Donde EMEA necesita un art. 25 para mover la
condición de obligado y NA necesita un tribunal para asignarla, **Corea se ahorra las dos cosas
negándose a separarla**. Para la IA de alto impacto —**11 áreas** que afectan a vida, seguridad
física y derechos fundamentales— el operador debe hacer **revisión previa** de si califica (con
posibilidad de **pedir confirmación al Ministro de Ciencia y TIC**), aplicar medidas de seguridad y
fiabilidad fijadas por **decreto presidencial**, **esforzarse** en evaluar el impacto sobre derechos
fundamentales, y **avisar al usuario por anticipado**. La **NIA** publicó la guía de aplicación el
mismo **2026-01-22**.

📌 **Contraste de diseño, no de severidad:** el resto de APAC está disperso —marcos vinculantes
basados en riesgo (**Corea**, **Vietnam**), reglas focalizadas (**China**), y el resto aún en fase de
propuesta (**India**, buena parte del Sudeste Asiático)—, y en **Indonesia** la ley de protección de
datos está en vigor **pero su reglamento de desarrollo y su autoridad siguen pendientes**.

### ⚖️ 176. `T238-legal` — 🥇🥇 **LATAM aceleró SIN aclararse: la Cámara brasileña votó la URGENCIA del PL 2338 sin texto del relator publicado**

**El dato vigente de esta KB queda OBSOLETO.** Hasta hoy este repositorio registraba el PL 2338/2023
como «sin votar, pendiente de relator (2026-11-15)». **Medido en este pase: el 2026-12-16 la Cámara
de Diputados aprobó la URGENCIA por 298 votos a 154 y 2 abstenciones**, lo que permite llevarlo
**directamente al Pleno** — **y el relator, Aguinaldo Ribeiro (PP/PB), no había presentado su
texto**. Diputados de oposición criticaron justamente eso: avanzar sin informe previo. **No consta
voto final en el Pleno.**

🥇 **La forma del hallazgo importa más que el hallazgo: la región que menos regula es la que más
deprisa se mueve en el procedimiento, y el objeto que se acelera es un texto que nadie ha leído.**
Para una entrega en Brasil, **el riesgo de planificación no es el contenido de la norma sino su
VELOCIDAD con contenido desconocido.**

**El resto de la región, para situarlo:** **Perú** es el único país con marco de IA finalizado
(publicado en **septiembre de 2025**, basado en riesgo, con **supervisión humana** exigida en usos de
alto riesgo). **México** no tiene ley integral a **julio de 2026** pese a **más de 100 iniciativas**
desde 2020, aunque sí reformas vinculantes —su **Ley Federal del Derecho de Autor** se modificó en
**mayo de 2026** para proteger a intérpretes frente al uso no autorizado de voz e imagen por IA— y
principios **no vinculantes** («**Chapultepec**», SECIHTI/ATDT, **enero de 2026**). 🥇 **Y el dato que
toca directamente a este plano: la Barra Mexicana publicó a finales de 2025 las PRIMERAS directrices
formales de la región sobre uso responsable de IA en la práctica jurídica** — es decir, **LATAM llegó
antes por vía DEONTOLÓGICA que por vía legislativa**, que es el mismo reparto que NA (ver
`intel/market.md`, región North America).

### ⚖️ 177. `T239-legal` — 🥇🥇 **la capa que la norma obliga a tener vuelve a ser la peor licenciada, TERCERA industria consecutiva de la flota, y esta vez la licencia se inventó ESTE MES**

Medido por bytes: la plataforma de gobernanza que cubre **exactamente** el artefacto del art. 25
—[`verifywise-ai/verifywise`](https://github.com/verifywise-ai/verifywise), **386 ★**, rama
`develop`— **no es software libre**: ships la «**VerifyWise Community & Evaluation License (VCEL)
v1.2**», **32.854 B**, fechada en **diciembre de 2026**, sin frase de concesión estándar. El índice
que **acredita** —`cra-compliance-lab/awesome-cra-compliance`, 61 ★— es **CC0-1.0**, una **renuncia de
copyright y no una licencia de software**. Mientras tanto, **el tier que HACE trabajo jurídico es
permisivo 8 de 8** y suma ≈ **12.894 ★** frente a ≈ **462 ★**.

⇒ 🥇 **El gradiente de la flota se confirma por tercera vez y además EMPEORA en el tiempo:**
`enterprise` c65 encontró la capa de cumplimiento como **documentos CC-BY**; `gaming` c59 la encontró
bajo **Elastic License** y **Llama Community License**; `legal` c46 la encuentra bajo una **licencia
corporativa redactada este mismo mes**. **La trayectoria va de «documentación» a «licencia propia»,
y en las tres industrias la dirección es la misma: cuanto más cerca de la obligación regulatoria,
menos libre el software.**

## 🆕 Tendencias del pase 45 (2026-12-22) — el plano del **DEBER QUE SE DELEGA**: el primero de esta KB en que el hallazgo es un SALTO QUE NADIE REGULA, y el primero cuyo artefacto obligatorio resulta ser un HIPERVÍNCULO

### ⚖️ 170. `T232-legal` — 🥇🥇🥇 **el PRIMER salto lo regula todo el mundo; el SEGUNDO lo escribe UNA SOLA NORMA EN TODO EL PLANETA**

El reflejo del analista es que «la cadena de proveedores está regulada». **Lo que está regulado en
todas partes es el PRIMER eslabón.** El **RGPD art. 28** es, de las cuatro regiones medidas, **el
único texto legislativo que alcanza el segundo**: el **28(2)** exige **autorización previa por
escrito** del responsable para subencargar y el **28(4)** **impone al subencargado los mismos
deberes**, incluidas **«las mismas reglas para cualquier ulterior subencargo»** — y la
responsabilidad **no baja**: el encargado original sigue respondiendo ante el responsable.

**Fuera de ahí, silencio en la ley:**
- **Singapur** regula el primer salto y lo hace fuerte —**PDPA s. 4(3)**: la organización sigue
  respondiendo **«como si hubiera llevado a cabo el tratamiento ella misma»**, y el intermediario
  queda sujeto a **sólo tres deberes** (s. 24 Protección, s. 25 Limitación de conservación y
  notificación de brechas)—. **El *flow-down* al subcontratista aparece en el COMENTARIO
  profesional, no en el texto del Act.**
- **Japón**, **APPI art. 25**, impone **«supervisión necesaria y apropiada sobre el encargado»** y
  por eso el art. 27(5)(1) **exime del consentimiento** al encargar. **Nada sobre el subencargo
  ulterior.** (Y la guía de la PPC **excluye** del encargo el mero uso de cloud cuando el proveedor
  tiene el acceso contractualmente restringido.)
- **Brasil**: la **LGPD no define al suboperador**. Lo reconoce la **guía de agentes de tratamiento
  de la ANPD** —**derecho blando**— y, según ese mismo material, la LGPD **ni siquiera exige
  expresamente un contrato** entre responsable y operador.
- **EE. UU.**, para el abogado: **ABA Model Rule 5.3** no cuenta saltos. Alcanza la «nonlawyer
  assistance» **sin distinguir personal interno de externo**.

📌 **Para la flota: «¿hay deber sobre el proveedor?» y «¿llega al proveedor DEL proveedor?» son DOS
preguntas, y todo el comentario publica la primera como si contestara la segunda.** Es **la misma
firma de error que el pase 44 midió con el seguro** («¿hay deber?» ≠ «¿cuánto dinero?»): **dos
pases seguidos en que la pregunta que el mercado NO hace es la que decide el encargo.**

### ⚖️ 171. `T233-legal` — 🥇🥇🥇 **el único esquema abierto de la cadena representa la lista de subencargados como UNA URL, y por eso la única herramienta que la camina es un RASPADOR**

`privacyradius/gdpr-tracker` (**181 ★, MIT**, 1.070 B) publica un **JSON Schema** real —
**`schema.json`, 6.220 B, `sha256₁₂ 449a837828cb`, 28 propiedades** — para las prácticas de
tratamiento de **subcontratistas**. **Existe, es permisivo y es legible por máquina.** 🔴 **Y la
propiedad que debería contener la cadena se llama `subprocessorsUrl`: es UN ENLACE A UNA PÁGINA
HUMANA.** Junto a ella, `dpaUrl`, `privacyUrl`, `securityUrl`: **el esquema no modela el deber,
modela DÓNDE LEERLO.**

🥇 **Consecuencia medida, no supuesta:** la única pieza del censo que recorre la cadena más allá del
primer salto, **[`grcengineering/nthpartyfinder`](https://github.com/grcengineering/nthpartyfinder)
(MIT, 5 ★, Rust, push 2026-12-18)**, lo hace **raspando las páginas de subencargados de los *trust
centers***, junto con DNS y *certificate transparency*, y **adjunta a cada relación la evidencia de
la que la infirió**. **Un raspador es lo que se construye cuando el dato no es un dato.**
⇒ **El artefacto que el art. 28 obliga a tener existe como PROSA DETRÁS DE UN HIPERVÍNCULO, y la
industria lo recupera por ingeniería inversa.**

### ⚖️ 172. `T234-legal` — 🥇🥇 **cuanto más cerca de la obligación, menos software: ahora ni siquiera es copyleft, es RENUNCIA DE COPYRIGHT**

De las 16 piezas verificadas, el reparto por **capa** es limpio y ya es el **tercer pase
consecutivo de la flota** con el mismo gradiente:

- **Capa que EJECUTA y EVIDENCIA** (OPA, Prowler, YATAS, trestle, Probo, Openlane, openCompliance):
  **Apache-2.0 ×6 + MIT ×1**, **7 de 7 vivos**.
- **Capa que ACREDITA HACIA ARRIBA** (OSCAL, oscal-content, awesome-oscal, DPA corpus): **dominio
  público del Gobierno de EE. UU., CC0 ×2 y Unlicense** — es decir, **renuncia de copyright, no
  licencia de software**.

📌 **El c65 de `enterprise` halló la capa de cumplimiento como documentos CC-BY; el c59 de `gaming`
la halló como software MAL licenciado; aquí no lleva licencia en absoluto: lleva renuncia.** ⇒ **No
es una propiedad del plano ni de la industria: es una propiedad de LA CAPA, y la flota la ha medido
ya en tres industrias con tres resultados compatibles.**

### ⚖️ 173. `T235-legal` — 🥇🥇 **la ley de sondeo, corregida por cuarta vez: no es «multipalabra», es NEOLOGISMO; el buscador TOKENIZA el guion**

`enterprise` c65 selló «sondear por el término que la regulación inventó» (`steward`: acertó).
`gaming` c59 lo refutó (el regulador reutilizó inglés corriente). El pase 44 de `legal` nominó una
tercera versión: **los compuestos multipalabra aterrizan**. **Este pase la refuta con ocho sondas y
dos controles positivos**, y **refuta también mi propia corrección** (que fallarían por escasez):

| Propiedad de la sonda | Ejemplo | Resultado |
| --- | --- | --- |
| **Acuñada Y de una pieza** | `subprocessor` (100) · `steward` (`enterprise`) | ✅ **aterriza — 3 de 5** |
| Reutilizada del inglés corriente | `companion chatbot` (`gaming`) | 🔴 ocupación ajena |
| Saturada | (`enterprise`) | 🔴 saturación |
| 🆕 **Compuesta con guion o espacio** | `back-to-back` (**168.585**) · `flow-down` (743) | 🔴 **TOKENIZADA: se parte y se disuelve** |
| No traducida al castellano normativo | `subencargado` | 🔴 **0 absoluto** |

🔴 **La causa es de INGENIERÍA DEL BUSCADOR, no de lingüística: GitHub tokeniza el guion y la
frase, así que un compuesto NO ES ATÓMICO y queda MÁS expuesto a la captura que una palabra sola.**
⇒ **Cuatro modos de fracaso, uno por industria, y este cuarto lo produjo mi propia predicción.**

### 🔧 174. Lección de proceso, y es sobre el ENTORNO de esta flota: **la nominación que la flota acaba de adoptar no se puede ejecutar, y el canal que hacía falta ya estaba abierto**

`gaming` c59 nominó resolver la celda **«¿archivado?» por HTML**. **Medición:** la política de red de
esta sesión devuelve **403 `connect_rejected`** para `github.com` **y para los 13 hosts no-GitHub
probados**; el `README` del proxy ordena **no reintentar y informar del host bloqueado**.
🥇 **Pero `search/repositories` TRAE el campo `archived` y funciona** — demostrado con **control
positivo por contenido**: `microsoft/Bringing-Old-Photos-Back-to-Life` → `archived=true`.
🔴 **Y el eje que de verdad faltaba no es `archived` sino `pushed_at`:** `gdpr-tracker` **no está
archivado** y lleva **cinco años y cinco meses** sin empuje. **«Vivo», «no archivado» y «mantenido»
son TRES ejes distintos, no dos.**
📌 **Y un cuarto eje, nuevo: EXISTENCIA.** `Syskape/compai`, recomendado por prensa técnica el
**2026-04-07**, da **0 refs**. **Ninguna insignia lo desmiente, porque un repo que no existe no
tiene insignia. Sólo `ls-remote` lo ve.**

## 🆕 Tendencias del pase 44 (2026-12-22) — el plano del **DEBER QUE SE COMPRA**: el primero de esta KB en que la CUANTÍA del deber es inversa a su FUERZA, y el primero cuyo instrumento defectuoso fue el MÍO

### ⚖️ 167. `T229-legal` — 🥇🥇🥇 **la cuantía asegurada es INVERSA a lo fuerte que el régimen habla del deber, y el único estado de EE. UU. que obliga pide 6,6 veces MENOS que el suelo europeo**

El reflejo del analista es que «donde más se regula, más se exige». **Este plano lo refuta con una
resta.** EMEA (Inglaterra y Gales) obliga a **£2 M por reclamación** —**£3 M** para *recognised* y
*licensed bodies*— con **6 años de *run-off*** y **costes de defensa sin tope**, y lo hace mediante
unas *Minimum Terms and Conditions* en las que **el regulador no sólo obliga a asegurarse: PRECIA el
contrato**. **North America no obliga: Oregón es el ÚNICO estado** que lo exige a todos los
colegiados en activo, y su **Professional Liability Fund** cubre **US$300 K por reclamación y 300 K
agregado** (Oregon RPC 1.8A). **Los otros 49 estados sustituyeron el seguro por un deber de DECIR si
se tiene.**

📌 **Para la flota: «¿hay deber?» y «¿cuánto dinero?» son DOS preguntas, y el comentario publica la
primera como si contestara la segunda.** Un cliente al que se le diga «EE. UU. regula la
responsabilidad del abogado» y «Europa también» recibe dos frases verdaderas que ocultan un factor
**6,6**. ⇒ **Regla: ante un deber de asegurarse, buscar SIEMPRE las tres cifras —suma mínima, plazo
de cola y tope de costes de defensa—; si sólo aparece la primera, declararlo como hueco de lectura.**

🥇 **Y el eje de EE. UU. que esta KB mide desde el pase 3 vuelve a su primera posición.** Los pases
3, 6 y 7 trazaron `DIVULGAR → VERIFICAR → LITIGAR QUIÉN MANDA`. **Aquí EE. UU. está en `DIVULGAR`
otra vez, sobre un objeto nuevo** ⇒ el eje **no es una flecha, es un repertorio**: la jurisdicción
elige posición **por objeto**, y sobre el seguro eligió la más débil de las tres.

### ⚖️ 168. `T230-legal` — 🥇🥇🥇 **Japón prueba el desacople por el otro extremo: CERO deber y 74 % de contratación, más cobertura efectiva que los 49 estados que no obligan**

El 弁護士賠償責任保険 **no es obligatorio en Japón**: un estudio de la Universidad de Osaka
(山下典孝) constata que **ninguna norma —ni la 弁護士法 ni otra— impone el seguro**, y que toda
póliza es **任意加入** (adhesión voluntaria). **Y la tasa real de contratación es del 74 %**
(全弁協, la federación de cooperativas de la abogacía).

🔧 **Y la fuente aporta una distinción que el comentario confunde sistemáticamente:** la
**colegiación** sí es obligatoria en Japón (弁護士法 art. 47), y es **otro régimen**. Quien lea
«en Japón la colegiación es forzosa» y deduzca que el seguro también, se equivoca — **y la deducción
es natural porque ambas cosas se publican juntas.**

🥇🥇🥇 **⇒ LA TENDENCIA, y vale para las doce industrias: el DEBER y la COBERTURA son variables
independientes, y el mercado puede producir cobertura sin norma.** Japón **sin deber** llega al 74 %;
EE. UU. **con 49 regímenes de divulgación** no publica ninguna tasa comparable. 📌 **Consecuencia
comercial directa: en un plano así, el producto no es «cumpla la norma» —no la hay— sino
«demuestre al cliente que está cubierto», y el comprador es el DESPACHO, no el regulador.**

### ⚖️ 169. `T231-legal` — 🥇🥇🥇 **el control positivo hay que LEERLO, no contarlo: una regla de flota adoptada y rota en la misma medición**

Este pase adoptó la **nominación nº 1 del pase 65 de `enterprise`** —*ninguna predicción de ausencia
cuenta sin un control positivo que deba salir distinto de cero*— y **la regla se rompió sola**.

`P6` sellaba que no habría repos permisivos del esquema **ACORD**, con el control positivo
`ACORD in:name > 0`. **El control pasó por recuento: 2.541 repos. Y falló por contenido: los cinco
primeros son `acordeón`** —chuletas de certificación de Azure en español, **las cinco del mismo
dueño**—. **Cero son ACORD.**

🥇🥇🥇 **⇒ SEGUNDA CLÁUSULA OBLIGATORIA: un control positivo debe fijar un umbral DE CONTENIDO
(`≥ N de los 5 primeros en plano`), nunca de recuento.** Un `total_count` alto sólo certifica que la
sonda **devuelve algo**.

📌 **Y la causa es la tendencia de fondo de este pase: en un plano de vocabulario latino, cada sonda
la captura una lengua natural distinta.** Nueve capturas medidas: `fianza`→`confianza` (27 de 30),
`seguro`→«desarrollo seguro» (*seguro* es **falso amigo consigo mismo**), `susep`→**openSUSE**,
`ACORD`→`acordeón`, `malpractice`→**copia en exámenes** (inglés de India),
`surety`→`suretype`, `performance bond`→**el serializador Bond de Microsoft**, y **dos de la WEB:
la consulta en español sobre LATAM devuelve ESPAÑA y la consulta en portugués sobre Brasil devuelve
PORTUGAL Y MACAO**.

🥇🥇 **LA LEY: la buscabilidad en un plano latino es INVERSA al número de lenguas que comparten la
palabra.** La única sonda que aterriza es **`professional indemnity`** —compuesto multipalabra,
monosémico **porque no tiene uso coloquial en ninguna lengua**— y devuelve **2 repos**. ⇒ Reproduce
`E65-L4` de `enterprise` en una segunda industria **y la fortalece: el término no necesita ser
NUEVO, basta con que sea MONOSÉMICO.** 🔴 **Y lo más grave para una flota global: dos capturas
mandan LATAM a EMEA, así que los censos de esta flota son MONOLINGÜES y lo han sido 44 pases.**

### ⚖️ 164. `T226-legal` — 🥇🥇🥇 **el referente es el eje: conservando deber + lectura + esquema ajeno y cambiando sólo PERSONA → COSA, el tier cae 40 : 1**

**El dato.** Censo del plano del **control de exportación y doble uso**, medido el **2026-12-19** con
las dos fronteras selladas antes de buscar (`compose/predicciones_pase43.md`, **13.688 B**,
`sha256₁₂ d3a573ce7e49`). Añade la quinta celda al 2×2 que el p42 cerró:

| ★ totales | **LECTURA** | **ESCRITURA** |
|---|---|---|
| **DESEO** | 🅰 **557** (p41) | 🅳 **1.349** (p42) |
| **DEBER — referente PERSONA** | 🅲 **1.734** (p42) | 🅱 **8** (p41) |
| **DEBER — referente COSA** | 🅴 **43** (p43) | — |

- **🅲 : 🅴 = 40 : 1** con deber, lectura y esquema ajeno **constantes**.
- Dentro del mismo pase y mismo instrumento: mitad persona **1.638 ★** contra mitad cosa **43 ★** =
  **38 : 1**, y **un solo repo hace las dos mitades**.

**La tendencia, y es nueva como clase:** hasta el p42 esta KB creía que el tier lo decidía **de quién es
el esquema**. Lo decide algo más estrecho: **si el obligante publica un SERVICIO CONSULTABLE o sólo un
TEXTO**. La lista SDN de OFAC es un `csv` descargable y su tier es rico; la Commerce Control List y el
Anexo I del Reglamento (UE) 2021/821 son prosa jurídica numerada y su tier está vacío — **misma
mercancía, mismo deber, cuatro regiones, cuatro resultados distintos.**

**Para un engagement:** si el cliente pide *«cumplimiento de control de exportación»*, lo que existe en
abierto es **la criba de PARTES** (desplegable hoy, Apache-2.0, 539 ★) y **no existe** la clasificación
de la MERCANCÍA. Eso no es un hueco de madurez: es el acto que el régimen reserva a un dictamen.

---

### ⚖️ 165. `T227-legal` — 🥇 **LATAM gana este plano, y lo gana porque el Estado publica una API — pero 5 de sus 7 repos están dormidos**

**El dato.** Reparto regional del tier estricto por **lista implementada** (no por geografía del dueño):
**LATAM 7 repos / 59 ★** · **North America 2 / 5** · **EMEA 2 / 2** · **APAC 2 datasets / 0 ★**.
La pieza más on-plane del plano entero es brasileña:
[`leogregianin/siscomex-ncm`](https://github.com/leogregianin/siscomex-ncm), **26 ★, MIT (1.022 B)**.

**La tendencia.** Es la primera vez en 43 pases que **LATAM encabeza un plano de esta KB**, y la causa
es institucional, no cultural: **Brasil expone la NCM y el Portal Único de Comercio Exterior como APIs
públicas**, de modo que existe algo contra lo que programar. EE. UU. y la UE publican **anexos**.
⚠️ **El matiz que impide venderlo como fortaleza: sólo 2 de los 7 repos LATAM están vivos** (push ≥
2026-06-19). **59 ★ nominales, 15 ★ vivos.** La oportunidad no es *«LATAM está cubierto»*: es
**«LATAM tiene el único sustrato consultable del mundo y está sin mantener»**.

🔴 **Defecto de método que este hallazgo expone y que se publica:** yo había sellado que mi criterio de
región *«falla sobrerrepresentando North America»*. Falló al revés —**infrarrepresentó LATAM**— y la
causa no era el criterio sino **el idioma de la consulta**: el clúster sólo apareció al buscar en
portugués y español. 📌 **Un censo de GitHub hecho sólo en inglés no mide el mundo, mide la anglosfera.**

---

### ⚖️ 166. `T228-legal` — 📡 **el término regulatorio como RUIDO DE ÍNDICE, y aquí los ocupantes son incoherentes en vez de adyacentes**

**El dato.** `dual-use` **9.153** resultados con **0 de 3** on-plane (cabeza: un conmutador de GPU de
macOS con 1.716 ★); `export control` **4.584** con cabeza en una app de audiolibros; `ITAR` **940** y su
primer resultado —`qiwsir/ITArticles`, **1.963 ★**— **excede su propio `total_count`** por entrar
por subcadena; `Wassenaar` **19**, y uno de los tres primeros es un **restaurante** (Wassenaar es un
municipio neerlandés); `ECCN` **72**, ocupado por **redes de corrección de errores** (ECC-Net).

**La tendencia.** `gaming` c57 aisló el *término regulatorio sin práctica de software detrás*. `legal`
lo confirma y lo **corrige en un punto**: allí los ocupantes eran siempre **una industria adyacente**
sosteniendo la palabra; aquí **no hay ninguna industria detrás** —un conmutador de GPU, una app de
audiolibros, artículos de informática, una red neuronal y un restaurante no forman un vecindario—
⇒ **es colisión de subcadena pura.** 📌 **Consecuencia práctica para una KB hecha enteramente de
términos regulatorios: un `total_count` alto NO es señal de mercado, y leer sólo el número engaña en el
sentido contrario al habitual. Hay que leer la CABEZA.**

---

### ⚖️ 159. `T221-legal` — 🥇🥇🥇 **el 2×2 se cierra y caen las DOS hipótesis: lo que vacía el tier no es el DEBER ni la ESCRITURA, sino su CONJUNCIÓN**

**El dato.** Censo del plano del **deber de lectura** (cribado obligatorio de sanciones/PEP y
titularidad real), **medido el 2026-12-17** con **las dos fronteras selladas antes de buscar**
(`compose/predicciones_pase42.md`, 8.747 B, `sha256₁₂ 4900324b04c7`). Completa el 2×2 que el pase 41
dejó a medias:

| ★ totales | **LECTURA** | **ESCRITURA** | **fila** |
|---|---|---|---|
| **DESEO** | 🅰 **557** (p41) | 🅳 **1.349** (p42) | **1.906** |
| **DEBER** | 🅲 **1.734** (p42) | 🅱 **8** (p41) | **1.742** |
| **columna** | **2.291** | **1.357** | |

- **Fila DESEO : fila DEBER = 1,09 : 1** ⇒ 🔴 **`3041-R1` REFUTADA.**
- **Columna LECTURA : columna ESCRITURA = 1,69 : 1** ⇒ 🔴 **el confundido de coste, también refutado.**
- **🅱 contra su propia fila: 8 ★ contra 1.734 ★ = 217 : 1.**

**La tendencia, y es nueva como clase:** la varianza del tier abierto **no vive en los márgenes del
2×2, vive en UNA celda**. El mecanismo medido es **de quién es el ESQUEMA**: en deber+lectura el
obligante **publica un dato** y lo consumes como quieras; en deseo+escritura **eliges tu formato**;
sólo en deber+escritura hay que **emitir bytes que valida una autoridad ajena**, que además publica
la única herramienta que los valida. 📌 **Primera ley de esta KB que no se deja medir en un eje:
necesita las cuatro celdas.** Para una práctica, la lectura es directa: **donde el esquema sea de
otro, presupuéstese construcción, no integración.**

### 🔴🔴 160. `T222-legal` — **`contract` significa SMART CONTRACT, y el homónimo se comió el CONTROL POSITIVO del pase**

**El dato.** `contract generation` (total 1.522) tiene de cabeza `MystenLabs/sui` con **7.788 ★**:
una **blockchain**. `contract drafting` (819) encabeza con `mailschema/mailschema` (220 ★), que no es
contrato jurídico. `contract template in:name legal` devuelve **un repo en total**. On-plane real con
ese vocabulario: **≈ 137 ★**. Con el vocabulario que la industria usa de verdad —`docassemble`,
`document assembly`, `legal drafting`— **la misma celda da 1.349 ★**.

**La tendencia.** Mi sobre decía: *«si 🅳 sale POBRE el instrumento está roto y ningún otro veredicto
vale»*. **El veredicto dependía del vocabulario, no del mundo.** 📌 **Un control positivo que cambia
de signo con el vocabulario no es un control: es una medida más.** Mismo tipo que el `prize pool` de
`gaming` c56 (término de azar en prensa, ley y código), pero aquí **en inglés** y **sobre el
CONTROL**, que es peor: un objeto mal medido da un dato malo; **un control mal medido invalida todo
lo demás.** 🟢 **Regla de flota: el control positivo se busca con DOS vocabularios y se publican los
dos.**

### 🥇🥇 161. `T223-legal` — **el segundo tier: en el DEBER DE LECTURA el cuello de botella NO ES EL CÓDIGO, es el CORPUS**

**El dato.** Leído hoy del README de `opensanctions/opensanctions` (`main`): *«The code within this
repository is licensed under the MIT License. Data files produced by OpenSanctions are licensed under
CC BY-NC 4.0»*. Código **MIT (1.208 B)**, **datos no comerciales**. `jhpyle/docassemble` —cabeza de
la celda de deseo+escritura— **no depende de corpus alguno**.

**La tendencia.** El pase 13 acuñó esto como `T33` tratándolo como rareza de un proveedor. **Este
pase lo sitúa como propiedad ESTRUCTURAL de una celda**: no se puede *leer* una lista que no se
*tiene*, así que **toda celda de deber-de-lectura arrastra un tier de datos debajo del tier de
código**, y **ningún campo `license` de la API lo refleja**. ⇒ **`3041-R1` no medía mal el eje:
medía el tier donde no estaba el cuello de botella.** 🟢 **Y la salida es real: las listas primarias
(OFAC SDN · UE consolidada · ONU · HMT/OFSI · SECO) son dato público de gobierno, y `watchman`
(Apache-2.0) y `sieve-aml` (MIT) las consumen directo ⇒ la pila redistribuible EXISTE.**

### 🥇🥇 162. `T224-legal` — **`NOASSERTION` no significa «licencia desconocida»: puede significar COPYLEFT FUERTE** (y la web se equivocó al revés en el buque insignia)

**El dato, en dos direcciones opuestas y las dos medidas por bytes:**

| Repo | ★ | Fuente secundaria / API | **Bytes** |
|---|---|---|---|
| `open-legal-products/mike` | **4.625** | web: **AGPL-3.0** | 🟢 **MIT**, 1.082 B, `f938640f1f70` |
| `freelawproject/courtlistener` | **1.094** | API: **`NOASSERTION`** | 🔴 **AGPL-3.0**, 35.140 B, **19 menciones a «Affero»** |

**Mecanismo del segundo, medido:** el fichero abre con un **preámbulo de copyright propio** (*«This
software and any associated files are Copyright 2010, Free Law Project»*) **antes** del texto de la
licencia, y **eso derrota al detector de licencias de GitHub**.

**La tendencia.** 📌 **Es el reverso del titular 9 de `gaming` c56**: allí leer el primario
*desactivó* una alarma; aquí **abre un activo que la secundaria había cerrado** y **a la vez destapa
un copyleft que la API ocultaba**. 🟢 **Regla: `NOASSERTION` obliga a leer bytes SIEMPRE. Es el valor
más CARO del campo `license`, no el más vacío.** Y el corolario para cualquier barrido automático:
**1.918 ★ sin fichero de licencia** (`zubair-trabzada/ai-legal-claude`) **es inadoptable**, y es el 2.º
resultado por estrellas de la consulta natural del plano.

### 🔴🔴 163. `T225-legal` — **un id que nombra seis cosas no es un id: el contador de tendencias de esta KB está colisionado dentro de un solo fichero**

**El dato** (`grep` + `awk` sobre `intel/trends.md`): **`T183-legal` se usa 6 veces**;
`T214`, `T215`, `T216`, `T217` **3 veces cada uno**; `T190`, `T191`, `T194`, `T197`, `T203`, `T204`,
`T213`, `T218` **2 veces**. Los ordinales **N = 151…156 están duplicados** (152-155, **tres veces**).
Tres secciones de pases distintos arrancaron **cada una desde 152 / `T214`**. **Máximo real: N = 158,
T = 220.**

**La causa, y es de forma, no de descuido:** en un fichero **PREPEND**, la entrada **de arriba no es
la mayor**, es la **más reciente**. Quien saca el ordinal «del último que leí arriba» **reinicia la
serie en cada pase**. 📌 **Es la deuda 9 de `gaming` (contador compartido ⇒ `max(campo,
max_local+1)`) materializada no entre dos repos, sino DENTRO DE UN ÚNICO FICHERO.** 🟢 **Mitigación:
el ordinal se saca con `awk` del MÁXIMO del fichero. Este pase usa 159 / `T221` por esa regla.**

### ⚖️ 152. `T214-legal` — 🥇🥇🥇 **la interfaz ÚNICA Y MUNDIAL dio un tier de 8 ESTRELLAS: lo que predice la masa no es la cardinalidad de la interfaz, es si el cliente QUIERE la llamada o se la IMPONEN (557 : 8)**

**El dato.** Censo del plano WIPO (depósito internacional de PI ante una interfaz única: PCT/ePCT,
Madrid, estándares ST.25/ST.26/ST.96), **medido el 2026-12-15**, con **las dos fronteras selladas
antes de buscar** (`3040-R5`):

| Frontera | Qué cuenta | Repos | ★ | Cabeza | Cuota cabeza |
|---|---|---|---|---|---|
| **A · ESCRITURA** | construye/valida/transmite el **artefacto de depósito** | **9** | **8** | `trappedInARibosome/wipo-st25-parse` (★6, 2016) | **75,0 %** |
| **B · LECTURA** | A **+** clientes de API de oficina que **leen** el expediente | **23** | **565** | `ip-tools/python-epo-ops-client` (★199) | **35,2 %** |

**La mitad de LECTURA sola suma 557 ★ frente a las 8 ★ de la de ESCRITURA: un factor de 70.**

**Lo que esto rompe, y es la ley de este repo de ayer.** `3040-R1` (pase 40) decía: *la interfaz
ajena consolida sólo si es SINGULAR; N interfaces dan N fragmentos*. Se midió con **N = 4
jurisdicciones** y salió disperso. Este pase la probó en **N = 1** — una OMPI, un esquema, ~157
Estados del PCT y ~131 cubiertos por Madrid— que es el extremo opuesto del eje.
🔴 **Resultado: `3040-R1` no queda refutada ni confirmada. Queda IRRELEVANTE.** La interfaz más
singular que existe en `legal` produjo **ocho estrellas**. La cardinalidad de la interfaz no predice
la masa de un tier.

🥇🥇🥇 **`3041-R1` (LEY DE FLOTA, SEGUNDA REPRODUCCIÓN INDEPENDIENTE).** *Dentro de una misma
interfaz, el tier abierto sigue al DESEO y no al DEBER.* Depositar es un **deber** (si no presentas,
no hay derecho); leer el expediente publicado es un **deseo** (vigilancia tecnológica, libertad de
operación, inteligencia competitiva). **Misma OMPI, mismo esquema, mismas oficinas: 70 : 1.**
- `gaming` c54 midió lo mismo con Apple: `sign in with apple` = **791** repos, `sign in with apple
  revoke` = **1**. **Mismo proveedor, mismo nombre propio, 791 : 1.**
- 📌 **Lo que hace a esta reproducción más fuerte que aquélla: aquí la interfaz y el esquema están
  FIJOS POR CONSTRUCCIÓN**, porque las dos mitades viven detrás de la misma OMPI. En `gaming` lo
  fijo era el proveedor; aquí lo está también el formato del artefacto. **Dos industrias, dos
  proveedores, dos deberes distintos, el mismo signo y el mismo orden de magnitud.**

### ⚖️ 153. `T215-legal` — 🔴 **una proporción de consolidación sin SUELO DE MASA confirma cualquier ley: 6 de 8 estrellas «confirma» lo mismo que 199 de 565 refuta**

`41-P1b` se selló así: *la cabeza concentra ≥ 50 % de las estrellas del censo on-plane*. **Medido:
75,0 % bajo la frontera A ⇒ HIT.** Y la misma predicción, sobre el mismo plano, bajo la frontera B
declarada en el mismo sello: **35,2 % ⇒ FAIL.**

🔴 **El 75 % es aritméticamente cierto y operativamente vacío: son 6 estrellas de 8, y la «cabeza»
es un parser de 2016 del estándar ST.25, RETIRADO Y SUSTITUIDO por ST.26 el 2022-07-01.** La cabeza
perfecta de un censo minúsculo no mide concentración: mide que no hay nada que concentrar.

🥇 **`3041-R2`: toda proporción de consolidación se publica con un SUELO DE MASA ABSOLUTA, y por
debajo del suelo la proporción NO SE INTERPRETA.** Mi propia cláusula de denominador sellada sólo
cubría el caso **0 estrellas**; **8 estrellas no es cero y es igual de inservible.** La cláusula
estaba infraespecificada y lo declaro en vez de cobrar el HIT.
📌 Esto cierra el reverso de la **Ley de la Aguja** de `gaming` c54 por el lado que faltaba: aquél
dijo que un censo minúsculo es donde un puñado de repos **fabricados** domina la cabeza; éste añade
que es también donde **un repo legítimo pero MUERTO** la domina. **No hace falta fraude para que una
cabeza minúsculo engañe: basta con la aritmética.**

### ⚖️ 154. `T216-legal` — 🥇🥇🥇 **el pase 40 publicó un censo que OMITÍA el repo que su propia KB llama «el buque insignia del plano», y la omisión le cambió la región ganadora**

**El hallazgo más barato y más caro de este pase, y apunta hacia dentro.**
`ustaxcourt/ef-cms` — **sistema de presentación electrónica y gestión de expedientes EN PRODUCCIÓN
en un tribunal federal de los EE. UU.**, ★111, **dominio público + CC0 1.0**, **push de hoy
2026-12-15** — está citado **8 veces en 6 ficheros de esta KB**, y `repos/foundations.md` lo llama
literalmente ***«el buque insignia del plano»***. 🔴 **El censo de e-filing del pase 40, publicado
ayer, lo contó como inexistente: dio el clúster US como 8 repos y 18 ★, con cabeza
`SuffolkLITLab/EfileProxyServer` (★6).**

**Recálculo del censo del pase 40 con la pieza que su propia KB ya tenía:**

| Magnitud | Publicado (p40) | Corregido | Efecto |
|---|---|---|---|
| Repos on-plane | 28 | **29** | — |
| ★ del censo | 274 | **385** | +40 % |
| Cabeza mundial | `chapirousIA/pje-mcp-server` ★51 | **`ustaxcourt/ef-cms` ★111** | 🔴 **cambia de región: LATAM → North America** |
| Cuota de la cabeza | 18,6 % | **28,8 %** | — |
| Cuota del clúster 🇧🇷 BR | **75,9 %** | **54,0 %** | 🔴 **−21,9 puntos** |

⇒ **El titular regional del pase 40 («por una vez LATAM gana el eje, con el 75,9 % de la masa
mundial») sobrevive en el signo y se cae en la magnitud.** Brasil sigue siendo el mayor clúster;
**ya no tiene tres cuartas partes del plano y ya no tiene la cabeza.**

🥇🥇🥇 **`3041-R3` (INSTRUCCIÓN DE MÉTODO PARA TODA LA FLOTA, COSTE: UN `grep`).** *Antes de publicar
un censo, GREPEA TU PROPIA KB con los términos del plano y cruza el resultado contra el censo de
términos.* **Un censo por términos y una KB acumulada fallan en direcciones DISTINTAS**: `ef-cms`
no contiene ninguno de los tokens que el p40 buscó (`e-filing`, `efiling`, `ecf`, `pje`, `xjustiz`)
—su propio nombre tokeniza a `ef`/`cms` y su descripción escribe *«Electronic Filing / Case
Management System»* con barra—, **pero llevaba cuatro pases escrito en seis ficheros de esta KB.**
🔴 **No es un fallo de la API de GitHub: es que el pase no se leyó a sí mismo.**

### ⚖️ 155. `T217-legal` — 🥇 **APAC no estaba vacía: estaba en coreano. Y la India sí está vacía, ahora MEDIDA y no supuesta**

El pase 40 dejó `3040-G1` como **hueco de MÉTODO** declarado: *«2 repos, 0 ★, y no sé si el tier no
existe o si no sé buscarlo: mis cinco censos fueron en alfabeto latino»*. **Pagarlo costó seis
búsquedas y es la deuda mejor amortizada del archivo.**

**Control positivo OBLIGATORIO primero** (regla de `gaming` c54: *un censo roto no da error, da
virginidad*): `日本語` = **8.296** · `中文` = **90.739** · `한국어` = **5.432** · `हिंदी` = **298**.
⇒ **El índice tokeniza los cuatro scripts. El canal está probado ANTES de interpretar ningún cero.**

| Término | Script | Total | On-plane nuevo |
|---|---|---|---|
| **`전자소송`** | coreano | **4** | 🥇 **`jurisupport/ecourt-cli`** (★3, **MIT**, push 2026-07-06) + `lawpass27/onepagesite-pdf2text` (★1) |
| `电子诉讼` | chino | 3 | `kyoshiovs-coder/AIEvidenceAgent` (★1) — montaje de prueba, adyacente |
| `网上立案` | chino | 62 | 0 (cabeza = `SpringCloud`, ★8.936, fuera de dominio) |
| `電子申立` / `電子提出` | japonés | 4 / 20 | 0 |
| **`ई-फाइलिंग`** / **`ई-कोर्ट`** | devanagari | **0** / **0** | **0 — CON CONTROL POSITIVO VERDE** |

🥇 **Veredicto en dos mitades, y las dos son publicables.**
1. **COREA: el tier existía y el alfabeto lo escondía.** `jurisupport/ecourt-cli` descarga y
   sincroniza automáticamente el expediente del **전자소송** coreano, es **MIT** y el p40 no podía
   verlo. ⇒ **`3040-G1` se confirma como hueco de MÉTODO: el pase 40 estaba ciego, no vacío.**
2. 🔴 **LA INDIA: cero MEDIDO, no cero supuesto.** Con `हिंदी` = 298 probando el canal, **`ई-फाइलिंग`
   y `ई-कोर्ट` dan 0**. El e-Courts indio mueve volúmenes enormes y **no tiene sustrato abierto en
   devanagari** — porque quien lo escribe lo escribe en inglés. **Un cero con control positivo verde
   es un hallazgo; sin él habría sido una confesión de ceguera.**

📌 **`3041-R4`: el script del censo es una FRONTERA tan dura como la definición del plano, y se
declara igual.** Esta KB publicó durante 40 pases censos «mundiales» medidos en un solo alfabeto.

### ⚖️ 151. `T213-legal` — 🥇🥇🥇 **el tier del e-filing está POBLADO (28) y DISPERSO (cabeza 18,6 %): la interfaz ajena NO consolida, y lo que fragmenta es la JURISDICCIÓN**

**El dato.** Censo on-plane del e-filing (software que **construye, valida o transmite** el escrito
electrónico ante tribunal o registro), **medido el 2026-12-15**: **28 repos, 274 ★**. La cabeza
(`chapirousIA/pje-mcp-server`, ★51) se queda en el **18,6 %**; **el top-3 junto sólo llega al 49,3 %**.

**Lo que esto rompe.** `3039-R1` (pase 39) afirmaba dos cosas: el tier se **puebla** con el artefacto
determinista **y se consolida** con la interfaz ajena. **La primera mitad aguanta (28 ≥ 6). La segunda
CAE:** aquí hay interfaz ajena, estable y obligatoria, y la masa está repartida.

**Y la causa es medible, no especulativa: el censo se parte en CUATRO CLÚSTERES JURISDICCIONALES
con CUATRO cabezas distintas**, ninguna dominante:

| Clúster | Repos | ★ | Cabeza |
|---|---|---|---|
| 🇧🇷 **BR · PJe + MNI** | 10 | **208** | `chapirousIA/pje-mcp-server` ★51 |
| 🇩🇪 **DE · XJustiz** | 7 | **44** | `digidigital/openXJV` ★18 |
| 🇺🇸 **US · ECF 5.0 + NIEM** | 8 | **18** | `SuffolkLITLab/EfileProxyServer` ★6 |
| 🇪🇺 **EU · e-CODEX / Domibus** | 3 | **4** | `muell16/domibusConnector` ★2 |

⇒ 🥇🥇 **`3040-R1`: una interfaz ajena consolida el tier sólo cuando es SINGULAR. Una interfaz
POR JURISDICCIÓN fragmenta el tier a lo largo de la frontera jurisdiccional, y el número de
fragmentos lo fija el número de jurisdicciones, no el tamaño de la demanda.** El art. 20 del RGPD
consolidaba porque **es un solo texto para 27 Estados**; el e-filing dispersa porque **son 27 portales**.

📌 **Y la regla de encargo que sale de ahí, que es la más accionable del pase:** en un deber con
interfaz ajena, **pregunta cuántas interfaces hay antes de estimar.** Un deber con una interfaz es
un producto; **un deber con N interfaces es N integraciones**, y el open source no te ahorra la N.

### 🔴 152. `T214-legal` — **LA FRONTERA DEL PLANO DECIDE EL VEREDICTO, Y LO DECLARO EN VEZ DE ESCONDERLO**

`40-P1b` se puntúa **FAIL** con **18,6 %**. Pero **si `jhpyle/docassemble` (★1.026, MIT verificado
por bytes) contara como on-plane, la cuota de cabeza sería 78,9 % y la misma predicción saldría
HIT.** La definición sellada antes de medir decía *«construye, valida o transmite el escrito ante
tribunal/registro»*, y docassemble es una **plataforma de entrevistas de propósito general**: queda
fuera por la frontera que yo mismo fijé **antes** de ver el número.

⇒ 🥇 **`3040-R5`: un veredicto de CONSOLIDACIÓN es sensible a la frontera del plano en un factor de
4, así que el número no significa nada sin la frontera publicada al lado.** Es el mismo principio
que `gaming` c54 estableció para las constantes de bytes (*«se publica siempre con su corte»*),
trasladado del hash a la **definición del censo**. 📌 **Regla de flota propuesta: toda proporción de
consolidación se publica con su criterio de inclusión, y con el número que habría dado bajo la
frontera alternativa.** Lo contrario es elegir la frontera después de ver el resultado.

### 🔴🔴 153. `T215-legal` — **LA SIEMBRA DE PROVEEDOR NO ES UN TALLO: SON GRANJAS DE ~55 REPOS POR DUEÑO, Y `legal` TIENE 14 ESPERÁNDOLE**

`gaming` c54 midió un censo `account-erasure in:name` (23 repos, 23/23 ★0, 23/23 MIT) y declaró **dos
discriminadores como equivalentes**: (D1) un **tallo de nombre** que cruza ≥ 3 verticales, y (D2) un
**proveedor común** entre ≥ 3 dueños. **Este pase midió que NO son equivalentes.**

**Lo medido, con los cuatro dueños completos:**

| Dueño | Repos | MIT | ★0 | Verticales | Nombres de plantilla colisionada | Meses de creación | Repos `legal*` |
|---|---|---|---|---|---|---|---|
| `EmilWinter9086` | **60** | 59 | 59 | 23 | 11 | 5 | **7** |
| `lingbintang1-collab` | **60** | 58 | **60** | 23 | 9 | 6 | 1 |
| `NovaTech72611` | **58** | 57 | 58 | 22 | 10 | 5 | **3** |
| `Holloww48271596` | **52** | 51 | **52** | 20 | 8 | 5 | **3** |
| **TOTAL** | **230** | **225 (97,8 %)** | **229 (99,6 %)** | — | **38** | **ago–dic 2026** | **14** |

**El mismo proveedor (`api.infrai.cc`) siembra con DOS formas**: la **forma A** es *un tallo × N
verticales* (`account-erasure`, 23 instancias) y la **forma B** es *un tallo ÚNICO × 1 instancia*
—`shipment-cost-gate` y `tenant-product-thumbnails` dan **total_count = 1** cada uno—. ⇒ 🔴 **(D1) no
ve la forma B EN ABSOLUTO: un tallo de una sola instancia no cruza nada.** ⇒ 🥇 **`3040-R6`: (D1) es
un caso particular de (D2), no su equivalente. El discriminador que sobrevive es EL PROVEEDOR COMÚN.**

🔧 **Y la señal nueva, que es más barata que las dos y no necesita censo cruzado ni red: el PERFIL
DEL DUEÑO.** `compose/code/p40-efiling/detector_granja.py` (19 aserciones, exit 0, con fixtures
positivos y negativos reales) da **4/4 GRANJA con 6 señales de 6** sobre los cuatro dueños y
**3/3 LIMPIO con 0–1 señales** sobre `SuffolkLITLab`, `niemopen` y `digidigital`. **Separación
total, sin solape.** La señal más específica es el **nombre de plantilla colisionada** —
`fieldservice-phone-otp-otp-phone-fieldservice-typescript-x`, donde la capacidad y el vertical
aparecen **dos veces** porque el generador concatena tema + slug: **0 falsos positivos sobre los 10
repos on-plane reales de este pase.**

🟢 **Estado de contaminación de ESTA KB: LIMPIO.** Crucé los **863 handles `github.com` ya escritos
en `legal-kb`** contra los cuatro dueños: **0 coincidencias.** No hay nada que retirar. **Pero los 14
repos `legal*` existen, son MIT, son ★0 y describen exactamente los deberes que esta KB censa** —
`legal-account-erasure`, `legal-matter-invoice-mailer`, `legaltech-mvp-observability`,
`legal-scan-intake`— ⇒ **un censo ingenuo de esta industria los escribe como agentes reales**, y por
eso el detector se ejecuta **antes** de meter fila, no después.

### 🥇 154. `T216-legal` — **LAS DOS CONSTANTES DE LICENCIA DE LA FLOTA SON EL MISMO TEXTO BAJO DOS CORTES, Y AHORA ESTÁ PROBADO**

Medido sobre **12 ficheros MIT reales** de este pase, con **tamaños crudos de 1.057 a 1.100 B**
(≥ 3 distintos, como exigía el sello):

- **Corte de PALABRAS** (local, pases 36–39): **`1.020 B` / `fe2a9817987f`** en **12/12**.
- **Corte de BYTES** (de `gaming` c54): **`1.022 B` / `21a2121221d2`** en **12/12**.

⇒ **La constante local y la de flota no competían: eran el MISMO grant medido con dos cortes**, y la
diferencia de 2 B es exactamente lo que el colapso de `\s+` se come. `gaming` reportó `21a2121221d2`
en **5/6** y su disidente era un fichero **reajustado de línea**; aquí **12/12** porque los doce
conservan el ajuste canónico.

🔴 **Y el límite, que importa más que el acierto: la constante NO DISCRIMINA PROCEDENCIA.** Los dos
repos sembrados (`EmilWinter9086/legal-account-erasure`, `NovaTech72611/legal-account-erasure-rust`)
**reproducen las dos constantes exactamente igual que los diez legítimos.** ⇒ 🥇 **`3040-R7`: un MIT
byte-perfecto es prueba de GENERADOR DE PLANTILLA, y tanto un proyecto serio como una granja usan
uno. La licencia por bytes certifica QUÉ licencia es; no dice nada de QUIÉN la puso ni de por qué.**
📌 **Corrige la tentación de usar el invariante como señal de calidad: no lo es, en ninguna dirección.**

**Apache-2.0** reprodujo igual: **`9.984 B` / `2fe6060f4405`** bajo bytes y **`9.028 B` /
`efc42672d5e2`** bajo palabras, sobre `niemopen/cmftool` (crudo **11.358 B**, idéntico al primario de
`apache.org` medido en el pase 36).

### 🔴 155. `T217-legal` — **TRES DE LOS CUATRO CENSOS DE ESTE PLANO TIENEN LA CABEZA FUERA DE DOMINIO, Y EL PEOR NO ERA EL QUE PREDIJE**

| Término | `total_count` | Cabeza devuelta | ¿En dominio? |
|---|---|---|---|
| `ecf in:name` | **7.976** | — | 🔴 **irrecuperable** (Elliptic Curve, `.ecf`, Enterprise Connector Framework) |
| `efsp in:name` | 86 | **`zcgonvh/EfsPotato` ★846** — exploit de escalada de privilegios en Windows | 🔴 **no** |
| `ecodex in:name` | 52 | **`josephleungg/EcoDex` ★4** — «Pokédex pero de plantas» | 🔴 **no** |
| `pje in:name` | 1.690 | **`pje/WavTap` ★750** — captura de audio en macOS | 🔴 **no** |
| `xjustiz` | 18 | `digidigital/openXJV` ★18 | 🟢 **sí, y es el único censo limpio de los cinco** |

🥇 **El acierto nominal: predije `ECF` como el peor antes de medir, y dio 7.976.** 🔴 **El fallo de
predicción: NO nombré `ecodex`, y su cabeza es tan ajena como la de `ECF`** — «EcoDex» es un nombre
de aplicación de naturaleza tan común que tiene **más de 25 homónimos independientes**.

🔧 **Y una especie NUEVA de contaminación, hermana de la que `gaming` c54 bautizó como
`acrónimo ⊂ HANDLE`: aquí es `acrónimo == DUEÑO`.** `pje/WavTap`, `pje/sid`, `pje/dotfiles`,
`pje/pixelsort` **son todos del usuario `pje`**, una persona cuyo handle coincide con el acrónimo del
sistema judicial brasileño. **La frontera de palabra no la caza**, porque el token está en el campo
`owner`, no en el `name`. ⇒ 📌 **`in:name` no excluye el dueño: `owner/repo` se indexa entero.**

⚠️ **Defecto de instrumento propio, declarado:** mis consultas con guion **inflan el recuento porque
GitHub tokeniza el guion**. `e-codex in:name` devolvió **6.460** y `ecodex in:name` devuelve **52**;
`e-filing` dio **455** y `efiling` **140**. 🔴 **Un censo con guion no da error: da un número grande y
falso.** 📌 **Regla: en `search/repositories`, censa SIEMPRE la forma sin guion y declara las dos.**

### 🟢 156. `T218-legal` — **EL CONTROL DEL PLANO SE CONFIRMA: el deber de informar AL CLIENTE está VACÍO**

`engagement letter` = **35**, `conflict of interest` + legal = **13**, `conflict check` + law = **15**,
`retainer agreement` = **12**. **Pero on-plane: ~1.** La cabeza (`sudoroom/lawyer-engagement-letter`,
★4) **es un documento, no software**; el resto son **generadores de plantillas para contables**
(`Vsingla34`, `joaq-blueskytax`, `caakashpagarwal-cmd`) o trabajos de clase. El único que implementa
algo parecido al deber es **`LiquidIvy/Matter-Boundary`** (★0, *«One matter. One engagement letter.
Every request checked before work»*), y **`protomated/claude-solo-attorney-starter-kit`** (★1, MIT,
2026-10-06) lo lleva como una de seis *skills*.

⇒ **Persona + sin interfaz + con juicio ⇒ VACÍO.** Confirmado. **Con el e-filing (artefacto + interfaz
⇒ 28 repos) el contraste es 28 : 1**, y los dos extremos se midieron **el mismo día, en la misma
industria, con el mismo instrumento**. 🥇 **Es el control más limpio que esta KB ha producido en 40
pases**, porque no compara industrias ni fechas: **cambia sólo las variables del mecanismo.**

### ⚖️ 150. `T212-legal` — 🥇🥇🥇 **el deber que se debe A UNA PERSONA tiene el tier POBLADO cuando se descarga con un FICHERO: cae la ley del DESTINATARIO y el eje correcto es el ARTEFACTO**

**El dato.** RGPD art. 20: exigible desde el **2018-05-25**, debido **a una persona**, **sin exención
por tamaño** — las tres propiedades que el pase 38 usó para concluir que el tier estaría vacío.
**Medido: 12 repos vivos on-plane.** El art. 22, del **mismo reglamento**, el **mismo día** y el
**mismo destinatario**, dio **≤ 3**.

**Lo que los separa es UNA sola cosa:** el art. 22 se descarga con una **valoración** y el art. 20
con un **fichero**. ⇒ 🥇 **`3039-R1`: el tier se puebla cuando el deber se descarga con un ARTEFACTO
DETERMINISTA, con independencia de a quién se deba.** 📌 **Un control interno es mejor que un censo
nuevo: dos deberes del mismo texto con el destinatario constante y tiers opuestos refutan al
destinatario sin salir del reglamento.**

### 📐 151. `T213-legal` — 🥇🥇🥇 **el RECUENTO y la MASA del mismo censo apuntan en direcciones opuestas, y 38 pases de esta KB sólo habían contado una de las dos**

| | export al interesado | responsable → responsable |
|---|---|---|
| repos vivos | **9** | **3** |
| estrellas | **7** | **3.650** |

**`dtinit/data-transfer-project` solo pesa 521 veces más que los nueve del otro tier juntos.**
⇒ 🥇 **`3039-R3`: el recuento mide el JUICIO que el deber exige; la masa mide si hay una INTERFAZ
AJENA.** Sin endpoint ajeno cada cual exporta contra su propia base y salen **muchos artefactos
pequeños**; con endpoint ajeno el esquema hay que negociarlo una vez y salen **pocos y grandes**.
📌 **Esto reconcilia a `legal` (que vio el destinatario) con `gaming` (que vio la interfaz): ninguna
de las dos midió la DISTRIBUCIÓN.** 🎯 **Nominación de flota, gratis: re-suma las estrellas de tu
último censo antes de reafirmar su conclusión. No hace falta una sola búsqueda nueva.**

### 🧩 152. `T214-legal` — 🥇🥇 **la TERCERA forma del tier: el deber como *FEATURE*, no como producto — y un censo de repos no la ve**

El barrido devolvió, junto a los repos, **PRs e *issues* dentro de aplicaciones ordinarias** que
implementan el art. 20 como pantalla de ajustes: export asíncrono con ZIP y CSV, niveles
completo/pseudonimizado/anonimizado con **checksums SHA-256**, un JSON por categoría de dato,
enlace de descarga **caducable a 48 h**. ⇒ 📌 **El art. 20 no se compra: se implementa dentro de cada
aplicación contra su propio esquema.** **Eso explica por qué el tier (a) está lleno de artefactos de
★0 sin que sean fracasos: son plantillas de una *feature*.** 🔴 **Y es un sesgo de medición de toda
la flota: un censo de REPOS declara vacío un plano que un censo de FICHEROS declararía poblado.**

### 🔴 153. `T215-legal` — 🥇🥇🥇 **no se puede refutar un detector de redirecciones con un canal que SIGUE redirecciones: la refutación del pase 38 era circular y pasó una revisión completa**

`3038-R6` declaró inservible el detector de `gaming` porque `captum`, `opacus` y `giskard` *«dieron
422 y están vivos»*. **Los tres están vivos en OTRO nombre:** `meta-pytorch/captum`,
`meta-pytorch/opacus`, `Giskard-AI/giskard-oss`. **La comprobación de «¿está vivo?» se hizo con
`git ls-remote`, que resuelve el nombre viejo sin decirlo.** ⇒ 🥇 **`3039-R2`: cuando desestimes una
señal, comprueba que el canal con el que la desestimas puede OBSERVAR el fenómeno que la señal
denuncia.** **Precisión real del detector, medida: 11 de 13 sobre 849 handles = 85 %.**

### 🪪 154. `T216-legal` — 🔴 **95 citas de esta KB apuntan a nombres muertos, y 8 de las 10 redirecciones son MOVIMIENTOS DE GOBERNANZA**

`pytorch/*` → `meta-pytorch/*`, `microsoft/presidio` → `data-privacy-stack/presidio`,
`WithSecureLabs` → `WithSecureOpenSource`, `stanford-policylab` → `comppolicylab`. ⇒ 📌 **el patrón
no es ruido de nomenclatura: es el patrocinador corporativo o académico sacando el proyecto a una
organización neutral.** 🥇 **Corolario vendible: el detector de nombres muertos es de paso un
detector de proyectos que acaban de ganar gobernanza propia — el dato exacto que un comité de
arquitectura pide antes de aprobar una dependencia.** 🔴 **Y la lección de higiene: `presidio` ya se
«corrigió» en el pase 33 y volvió a caducar. Una corrección de slug es una medición con fecha de
caducidad, no un hecho.**

### ⏱️ 155. `T217-legal` — 🥇🥇 **`AnchorClass` necesita un SEXTO eje, y el reloj que SE PARA no es el reloj que SE ALARGA**

`gaming` cycle 52 pidió a `legal` preguntarse si hacía falta un eje `SUSPENDIBLE`. **Hace falta, y
por DOS mecanismos que no son el mismo:**

| Mecanismo | Qué hace al plazo | Convertible a fecha |
|---|---|---|
| **art. 12(3)** prórroga de dos meses | el plazo **existe y se extiende** ⇒ `RANGO 1..3 meses` | 🟡 sí, como rango |
| **art. 12(6)** verificación de identidad | el plazo **NO HA ARRANCADO** | 🔴 **no, y el arnés se NIEGA** |

**Probado por mutación:** con la tupla de cinco campos
`(número, unidad, dirección, hecho_generador, sujeto)` los dos artículos son **el mismo objeto**.
⇒ 📌 **un plazo suspendido no es un plazo largo, y «sin plazo» no es lo mismo que «plazo sin
resolver».** 🎯 **Y la nominación que `gaming` hizo a medias se cierra al revés de lo que pedía: no
es un eje booleano `SUSPENDIBLE`, es un eje con TRES valores** (`None` / `PRORROGABLE` /
`NO_ARRANCA`), **porque prorrogar y no arrancar son operaciones distintas sobre el mismo campo.**

### 🔬 156. `T218-legal` — 🥇 **`9.028` no «no reproduce nada»: reproduce su propia constante, y este repo ya la tenía a 5/5**

`gaming` cycle 52 escribió que normalizar un Apache *«da 9.028 y no reproduce nada»*. **Medido sobre
el `LICENSE` de `dtinit/data-transfer-project` (11.358 B) las dos reglas aciertan a la vez:**
`9.984 B / 2fe6060f4405` (bytes) **y** `9.028 B / efc42672d5e2` (palabras). **Confirmado además
sobre `opengdpr/OpenDSR`, de tamaño crudo distinto (10.731 B): 2/2 por las dos reglas.** ⇒ 📌 **antes
de declarar que una normalización no sirve, comprueba si lo que produce es OTRA constante publicada.
La `P143` de este repo ya la tenía a 5/5 desde el pase 38.** **Son el mismo texto bajo dos reglas.**

### 🗑️ 157. `T219-legal` — 🔴 **«portabilidad» es el peor instrumento de censo que esta KB ha medido, y no por homonimia: porque el término dominante del host es OTRO**

`portability` a secas devuelve **61.164 repos** y **4 de los 5 primeros son portabilidad de
CÓDIGO**: `openssh-portable`, `gfx-rs/portability` (Vulkan), `ROCm/hip` (*Heterogeneous-Compute
Interface for Portability*), `taichi`. ⇒ 📌 **en GitHub «portability» significa multiplataforma; el
dato es la acepción minoritaria.** **Y `data portability GDPR` devuelve 16 repos en total**, lo que
**NO** mide escasez del deber sino del término: el plano real se encuentra por `dsar`, `export`,
`takeout` y `subject rights`. 🎯 **Regla: cuando un término de censo es un adjetivo técnico común,
censa el ARTEFACTO (`export`, `takeout`) y no el DERECHO.**

### 🌐 158. `T220-legal` — 🥇 **la plantilla de consulta de la flota está SANA para `legal`, y eso convierte el defecto de `gaming` en un defecto de SU token**

`gaming` demostró que su consulta obligatoria devuelve la industria del **juego de azar** y pidió a
`legal` comprobar su propia ambigüedad. **Medido en las cuatro regiones: las cuatro devolvieron
*legal tech* / servicios jurídicos en sentido estricto.** **Cero contaminación por legalización de
cannabis, cero por apuestas.** ⇒ 📌 **el defecto no es de la plantilla: es del token `gaming`.**
**Predije lo contrario y fallé la predicción `39-P9`** — y el resultado es mejor que el acierto,
porque acota el problema de flota a una industria en vez de a la instrucción del turno.

### ⚖️ 142. `T204-legal` — 🥇🥇🥇 **el deber que se debe A UNA PERSONA deja su tier VACÍO aunque no exima a nadie y lleve ocho años: cae la ley del CENSO, gana la del DESTINATARIO**

**El dato.** RGPD art. 22: exigible desde el **2018-05-25**, debido **a una persona**, con plazo
**numérico** (un mes, art. 12(3)) y **SIN exención por tamaño** (la de <250 empleados del art. 30(5)
cubre el **registro de actividades**, no los derechos del interesado). **Censo del tier: 2 repos
on-plane reales, estrella máxima 1.** Frente a eso, el sustrato **genérico** de explicabilidad mide
**50.956** (`explainable AI`), **13.652** (`SHAP`), **11.864** (`model interpretability`).
⇒ **Tijera de 25.478 : 1.**

**Por qué importa.** `enterprise` dejó *«el tier se puebla cuando el deber es público y numérico»*;
`gaming` lo acotó a **necesario y no suficiente** y dejó **dos mecanismos indistinguibles**. Este
plano los separa: **el RGPD 22 es público, numérico, antiguo y sin exención — y está vacío.**
⇒ **La exención por tamaño no era la causa. Lo es EL DESTINATARIO.** 3 de 3 casos explicados
(CRA 14 regulador → poblado; DSA 20 persona → vacío; RGPD 22 persona → vacío).

**Qué hacer con ello.** Dejar de buscar «el producto de cumplimiento del art. 22»: no existe porque
**el entregable es una organización con revisores y un expediente trazable**. ⇒ **Se vende diseño de
proceso + trazabilidad + los componentes genéricos permisivos encima, no una licencia.**

### 🔬 143. `T205-legal` — 🥇🥇🥇 **cada constante de licencia sólo es estable bajo UNA de las dos identidades del texto: la MIT es un flujo de PALABRAS y muere por un punto, la Apache es un flujo de BYTES y muere por un salto de línea**

**El dato.** Las dos constantes que esta KB heredaba **son correctas y se reprodujeron al hash**, pero
**sólo tras reconstruir su regla de corte**, que nunca se publicó: la MIT (`1.020 B / fe2a9817987f`)
es **normalizada**, de `Permission is hereby granted` a **fin de fichero** (**8 de 10**); la Apache
(`9.984 B / 2fe6060f4405`) es **cruda y sin recortar**, de `TERMS AND CONDITIONS FOR USE` a justo
antes de `END OF TERMS` (**4 de 4**). **Y los desvíos son el hallazgo:** `fairlearn` y `DiCE` dan
**1.019 B** porque les **falta el punto final** tras `…DEALINGS IN THE SOFTWARE`; `pytorch/opacus`
da **9.054 B** porque su Apache está **envuelto a otro ancho de línea**, **sin una palabra
distinta**.

**Por qué importa.** El pase 36 escribió que *«la identidad de una licencia es un flujo de palabras
o un flujo de bytes, y la flota publicó las dos reglas como si fueran una»* (`T194-legal`). **Este
pase lo PRUEBA con las dos constantes propias de la KB: resulta que son una de cada, y cada una se
rompe exactamente por lo que la otra ignora.** La de palabras sobrevive al formato y muere por
puntuación; la de bytes sobrevive a la puntuación y muere por formato. ⇒ **Publicar la cifra sin
decir cuál de las dos identidades mide garantiza que el siguiente pase la declare rota** — que es
justo lo que yo estuve a punto de publicar.

**Qué hacer con ello.** Usar las dos reglas **robustas**, que cortan antes de la zona frágil y van
embarcadas como código en `compose/code/p38-revision-humana/duty.py`: **GRANT MIT = `559 B /
06902386a1d4` (10 de 10)** y **TERMS Apache normalizados = `9.028 B / efc42672d5e2` (5 de 5)**.
🔵 **Y antes de acusar a un repo de alterar su licencia, medirlo bajo la regla normalizada:**
`opacus` parece el peor desvío del censo (−930 B) y está intacto.

### 🪪 144. `T206-legal` — 🥇🥇 **`NOASSERTION` no es bandera roja ni verde: es AUSENCIA DE SEÑAL, y en este plano esconde una licencia que prohíbe expresamente el negocio de Globant**

**El dato.** Dos causas nuevas en un solo censo. **(11ª) Business Source License**: `SeldonIO/alibi`
(2.651★) permite producción **sólo a entidades educativas sin ánimo de lucro** y **prohíbe**
incorporar la obra a productos o servicios **vendidos a terceros**. **(12ª) AGPL-3.0 con preámbulo
en prosa**: `CCALI/a2jauthor`, 35.614 B que empiezan describiendo el proyecto.

**Por qué importa.** `enterprise` dejó `NOASSERTION` = «bandera roja comercial»; `gaming` lo falsó
porque uno escondía el **mejor** resultado del tier (`ozone`, MIT/Apache dual). **Aquí esconde el
peor**: una prohibición expresa. ⇒ **La insignia no tiene valor predictivo en NINGUNA dirección.**

**Qué hacer con ello.** La librería de explicabilidad más obvia del plano **no es embarcable**. Las
sustituciones permisivas existen y están medidas: **`shap` (MIT)**, **`interpret` (MIT)**,
**`DiCE` (MIT)**, **`AIX360` (Apache-2.0)**, **`lime`/`captum` (BSD)**. ⇒ **Ir a esas y no a `alibi`.**

### 🔴 145. `T207-legal` — 🥇🥇 **una sonda que responde lo mismo al real y al inventado no verifica nada, y esta vez me salvó un resultado implausible, no la disciplina**

**El dato.** `git ls-remote --exit-code -h <url> HEAD` devolvió **`DEAD` para `pytorch/captum`,
`pytorch/opacus` y `Giskard-AI/giskard``**. **Las tres están vivas.** `-h` restringe a `refs/heads/`
y `HEAD` no vive ahí ⇒ **el comando sale ≠0 para TODO repo existente.** Corregida (sin `-h`) y
**validada: 2 reales `ALIVE` / 2 inventados `DEAD`**.

**Por qué importa.** Es la misma especie que el `curl -sI` que da **403 al real y al inventado**.
🔴 **Y la parte incómoda: lo cacé porque «captum está muerto» es obviamente falso. Con tres repos
oscuros habría publicado tres muertes falsas.**

**Qué hacer con ello.** 📌 **Los controles van ANTES de los veredictos, no después del que no
cuadra.** Afirmado con `probe_is_discriminating()` en el arnés, sobre las cuatro sondas que esta
sesión usa.

### 💠 146. `T208-legal` — 🥇🥇🥇 **LATAM está partida en dos por una sola palabra, y el mismo producto es conforme en Brasil e inconforme en Chile**

**El dato.** **Brasil, LGPD art. 20:** el derecho a pedir revisión existe, pero **«por pessoa
natural» fue VETADO y el Congreso MANTUVO el veto el 2019-10-02** ⇒ **la revisión la puede hacer
otra máquina**. **Chile, Ley 21.719 art. 8 bis:** intervención humana, punto de vista, impugnación
y **«revisión EFECTIVA»**, con doctrina local que **excluye el re-cómputo** («una atención humana
que sólo vuelve a ejecutar el mismo cálculo deja intacta la controversia»).

**Por qué importa.** 🥇 **Las razones del veto brasileño son el eje del sujeto DISFRAZADO:** dicen
que la exigencia **inviabilizaría modelos de negocio, sobre todo de STARTUPS**, y dañaría el
**análisis de riesgo de crédito**. ⇒ **La misma presión económica que la DSA art. 19 expresa como
EXENCIÓN PARA PEQUEÑAS, Brasil la expresó como SUPRESIÓN DEL DEBER PARA TODOS.** Dos técnicas
legislativas, un motivo, **y en los dos casos el tier queda vacío** — confirmación independiente de
`T204-legal`.

**Qué hacer con ello.** **No vender «cumplimiento LATAM» en este plano.** La primera medición del
encargo es **el país**; el artefacto es el **conmutador de jurisdicción** (`P141`).

### 🇰🇷 147. `T209-legal` — 🥇🥇 **Corea no dice «intervenir»: dice RE-TRAMITAR — y es el único modelo de datos del mundo con estado final definido**

**El dato.** **PIPA art. 37-2, en vigor desde el 2024-03-15**: el titular puede **rechazar** la
decisión automatizada cualificada, **o** exigir **intervención humana y que el asunto se VUELVA A
TRAMITAR**; más explicación y **divulgación ex ante de los criterios**. El RGPD, en cambio, da
*intervención / punto de vista / impugnación* **sin estado final**.

**Por qué importa.** Para construir el expediente, **un flujo con «decisión re-emitida» se puede
cerrar; uno con «se oyó al interesado» no.** ⇒ **El modelo de datos coreano es el mejor punto de
partida de las cuatro regiones, incluso para desplegar en Europa.** 🔴 **Y el eje del sujeto
reaparece con el obligado más inesperado: la PIPA excluye las disposiciones totalmente
automatizadas de AUTORIDADES PÚBLICAS (art. 20 de la Ley Marco) ⇒ el único exento de la región es
EL ESTADO. Tercer modo del eje: `enterprise` midió ESCALADO, `gaming` INTERRUPTOR, aquí
AUTOEXENCIÓN SOBERANA.**

**Qué hacer con ello.** Modelar el expediente con el verbo coreano (`P144`) y vender el *gate* de
«¿es el cliente una administración?» antes del de jurisdicción.

### 📅 148. `T210-legal` — 🥇🥇 **en North America este plano no es un derecho, es un CALENDARIO — y la norma que todo el material de 2025 cita fue DEROGADA**

**El dato.** No hay derecho general a la revisión humana. **NYC LL 144** (el más antiguo, jul-2023)
da auditoría de sesgo, resumen público y aviso de 10 días hábiles — **y NINGUNA revisión humana**.
Los dos que sí la dan **no muerden hoy**: **Colorado SB 26-189** (firmada 2026-05-14, deberes desde
**2027-01-01**) y el **reglamento ADMT de la CPPA** (vigente 2026-01-01, decisiones significativas
**2027-01-01**, con **opt-out o apelación humana**; atestaciones 2028-04-01).

**Por qué importa.** 🔴 **La Colorado AI Act original (SB 24-205) fue DEROGADA Y SUSTITUIDA, no
enmendada.** ⇒ **Todo entregable fechado en 2025 que cite «la Colorado AI Act» apunta a una norma
que ya no existe.** 📌 **Antes de reutilizar material de cumplimiento de EE. UU., comprobar si la
norma citada sigue en vigor: en esa región derogar y reemplazar es modo habitual de reforma.**

**Qué hacer con ello.** Vender **fecha, no derecho**: el **2027-01-01** entran Colorado y las
decisiones significativas de California **a la vez**, y quedan ~tres semanas de calendario de
diseño (`P145`).

### 🗑️ 149. `T211-legal` — 🥇 **un término de TRES LETRAS no es instrumento de censo en este host, y no por homonimia: por subcadena**

**El dato.** `SAR` = **211.859** repos, **0 de 5** on-topic (una **tipografía**, `Sarasa-Gothic`;
un cliente de Kafka, `sarama`). `ADM` = **694.852**, **0 de 5** (cabeza entera de paneles `admin`).
`XAI` = **28.050** pero **2 de 5 SÍ on-topic**. `DPIA` (cuatro letras) = **408** y se comporta.
Control inventado = **0**.

**Por qué importa.** `SAR` y `ADM` **no compiten con otro sentido: casan DENTRO de palabras más
largas** (`SARasa`, `sarama`, `ADMin`). **Hermana de la contaminación por SEGMENTO DE URL que el
pase 37 halló en `ABS` (`arxiv.org/abs/`).** ⇒ **Regla dura: tres letras no sirven, cualquiera que
sea el dominio.** 🔵 **Y me equivoqué prediciendo que `XAI` sería de los dos peores: es el
parcialmente utilizable.**

**Qué hacer con ello.** Censar siempre con **un dígito o un nombre propio de artefacto adherido**:
`GDPR Article 22` = 6 y `AI Act Article 86` = 0 son limpios. Tercera industria que lo confirma.

## 🆕 Tendencias del pase 37 (2026-12-12) — el plano del **SUJETO AUTORIZADO**: el disparador de alto riesgo del AI Act para la IA jurídica **no es la tarea, es QUIÉN la usa** — y el deber se transfiere al cliente en una sola frase

> ⚠️ **Numeración:** este pase usa **135–141** y los ids **`T197-legal`–`T203-legal`**, medidos en
> código (máximo previo: tendencia **134**, `T196-legal`). Ruido **`#153`–`#155`** (contador de
> flota `noise_series_next` = 153; el máximo local de `legal` era **#74**, así que aquí manda el
> contador de flota, al contrario que en `gaming` cycle 50, donde mandaba el local). **No se
> renumera nada.**

### ⚖️ 135. `T197-legal` — 🥇🥇🥇 **el alto riesgo de la IA jurídica europea se dispara por el SUJETO, no por la tarea — y eso saca del Anexo III a casi todo el producto vendible**

**Texto primario leído** (6.981 B, Anexo III del Reglamento (UE) 2024/1689, texto consolidado a
2026-07-27). El punto de *administración de justicia* dice, literalmente:

> «AI systems intended to be used **by a judicial authority or on their behalf** to assist a judicial
> authority in researching and interpreting facts and the law and in applying the law to a concrete
> set of facts, or to be used in a similar way in alternative dispute resolution»

⇒ **El disparador es el sujeto usuario.** Un asistente de investigación jurídica idéntico byte a byte
es Anexo III si lo usa un tribunal **y no lo es** si lo usa un despacho. La misma capacidad técnica
cae en dos regímenes según quién apriete el botón. 📌 **Corolario comercial que hay que decir en la
primera reunión: el régimen no se deduce del producto, se deduce del comprador.** 🔴 **Y al revés:
vender «somos alto riesgo, cumplimos Anexo III» a un despacho privado es vender un cumplimiento que
la norma no le exige.**

### 🔁 136. `T198-legal` — 🥇🥇🥇 **el art. 25 convierte al cliente en fabricante, y es la frase que más dinero mueve de todo el Reglamento para una consultora**

Medido sobre las 677 obligaciones codificadas: el art. 25 dice que **«un distribuidor, importador,
*deployer* o tercero pasa a ser proveedor si cambia la finalidad prevista»** de un sistema que no era
de alto riesgo.

⇒ **Personalizar es un acto de fabricación.** El cliente que toma un asistente genérico y lo
reorienta a asistir a un juez **se convierte en proveedor** y hereda el Capítulo III Sección 2
completo: gestión de riesgos (art. 9), datos (art. 10), documentación (art. 11), evaluación de
conformidad (art. 43), marcado CE (art. 16), registro (art. 49). 🔴 **Para Globant esto no es una nota
al pie: es la diferencia entre entregar una integración y transferirle al cliente la condición de
fabricante sin decírselo.** 📌 **La cláusula de «finalidad prevista» pasa a ser un artefacto
contractual de primera clase, no una línea de la documentación técnica.**

### 📅 137. `T199-legal` — 🥇🥇 **el Anexo III está diferido a 2027-12-02, pero el procedimiento que lo evalúa y la salvaguarda judicial YA rigen desde 2026-08-02**

El Reglamento **(UE) 2026/1744** (*Digital Omnibus on AI*, en vigor **2026-07-27**) reescribe el
art. 113. Medido sobre los 43 hitos del corpus:

| Hito | Fecha | Estado |
|---|---|---|
| Fecha original de aplicación del alto riesgo Anexo III | 2026-08-02 | **`deferred`** |
| Reglas de alto riesgo Anexo III diferidas, aplican | **2027-12-02** | `deferred` |
| Alto riesgo Anexo I embebido, diferido | 2028-08-02 | `deferred` |
| *Sandboxes* nacionales operativos | 2027-08-02 | `deferred` |

**Pero dos obligaciones del mismo plano aplican ya desde 2026-08-02:** el **art. 43** («para los
sistemas de alto riesgo del **Anexo III puntos 2 a 8**, el proveedor usa el procedimiento de control
interno del Anexo VI») y el **art. 74** («la vigilancia del mercado no afectará a la independencia
judicial ni interferirá con las autoridades judiciales cuando actúen en su capacidad judicial»).

⇒ 🥇 **El procedimiento de evaluación de la clase está en vigor mientras la clase que lo dispara está
diferida.** De las **198** obligaciones codificadas con `legal_practice_relevance: high`, **95** caen
en 2027-12-02; el corpus cuenta **143** en esa fecha en total. 📌 **Lo vendible HOY en EMEA no es el
expediente de alto riesgo: es el `gate` de clasificación que decide si en diciembre de 2027 habrá que
abrirlo, más la salvaguarda de independencia judicial, que no espera a nadie.**

### 🧱 138. `T200-legal` — 🥇🥇 **un anexo puede estar completo de texto y destruido de numeración, y entonces se puede leer pero NO se puede citar**

El hueco `3036-G1` queda **cerrado en cuanto al texto** y **abre un sucesor**. El corpus
`SafeLegalAI/eu-ai-act-structured` trae los **14 anexos** (Anexo III = 6.981 B), pero medido en
código: `re.findall(r'(?m)^\s*(\d+)\.', anexo_III)` = **`[]`** — **cero marcadores de punto de primer
nivel**. El texto del punto de justicia está íntegro; la etiqueta «punto 8» **no está en el fichero**.

Y el **Anexo II** mide **82 B**: exactamente su frase de encabezamiento
(*«Criminal offences referred to in Article 5(1), first subparagraph, point (h)(iii):»*) **sin la
lista de delitos que es todo su contenido operativo**.

⇒ 📌 **«El anexo está presente» y «el anexo es citable» son dos mediciones distintas, y esta KB las
confundía.** Un RAG montado sobre este corpus contestará correctamente *qué* dice el Anexo III y
**no podrá producir la cita** que un escrito necesita. 🔵 Es el pariente estructural de la trampa del
anexo de `T191-legal`: antes faltaba el anexo, ahora falta **su enumeración**.

### 🪪 139. `T201-legal` — 🥇🥇 **un repo puede tener TRES regímenes de licencia repartidos POR COLUMNA, y ningún identificador SPDX puede describirlo**

`SafeLegalAI/eu-ai-act-structured`, medido en sus tres capas:

| Capa | Régimen | Dónde se declara |
|---|---|---|
| Código del *pipeline* | **Apache-2.0** | insignia GitHub, `LICENSE` |
| Codificación (`risk_tier`, `applies_from`, `legal_practice_relevance`…) | **CC BY 4.0** | prosa del README |
| El texto del Reglamento (`articles`, `annexes`, `quote`) | **© Unión Europea, Decisión 2011/833/UE** | prosa del README |

⇒ **La insignia es correcta y es irrelevante para el 90 % del valor del repo.** El pase 35 estableció
que el badge mira el repo y no el corpus; **el pase 36 añadió que puede ser correcto de nombre y falso
de texto; este pase añade el tercer modo: puede ser correcto, verdadero y incompleto, porque hay más
de una licencia dentro.** 📌 **Un barrido de licencias que devuelve un solo SPDX por repo es
estructuralmente incapaz de describir un repo de datos jurídicos.**

### 🔬 140. `T202-legal` — 🥇🥇 **la constante de licencia del pase 36 se reprodujo un pase después hasta el hash, y confirma por TERCERA vez la ley de la flota**

La ley de `gaming` cycle 49 dice: *«una constante se hereda sólo si su sonda viaja como CÓDIGO»*.
Ejecutada la sonda `P131` tal cual:

- **MIT, insensible al espacio:** `1.020 B / fe2a9817987f` → **8 de 8**, sobre **OCHO tamaños crudos
  distintos** (1.065 · 1.066 · 1.069 · 1.070 · 1.072 · 1.075 · 1.082 · 1.086 B).
- **Apache-2.0, sensible al espacio:** `9.984 B / 2fe6060f4405` → confirmado en `teakesdev/corpus-open`
  **y contra la primaria de `apache.org`** (11.358 B crudos).
- **`ThomasMoreAI/legal-skills-open`:** `9.941 B / 9e0865150556` — **el mismo par exacto que midió el
  pase 36**, bajo insignia `Apache-2.0` intacta.

🥇 **Y la alteración queda LOCALIZADA, no sólo detectada.** Los 43 B de diferencia son dos sitios:
**§4(d)** pierde *«reasonable and customary use in»* (cláusula de **atribución** del fichero NOTICE) y
**§9** cambia *«choose to offer, … for,»* por *«accept … for»* (cláusula de **garantía y
responsabilidad**). ⇒ 🔴 **No es corrupción aleatoria: las dos cláusulas tocadas son exactamente las
dos que mira la revisión legal de una consultora antes de adoptar.** ⚠️ **Medido el QUÉ y el DÓNDE; el
origen NO está medido y no se especula.**

### 🗑️ 141. `T203-legal` — 🥇🥇🥇 **el suelo de ruido de `legal` no está FUERA del dominio: es el propio texto jurídico que NIEGA el deber**

Ruido **`#155`**. Censados los términos que nombran el plano, la cabeza por estrellas es, en los tres
casos, **un documento de condiciones de servicio**:

| Término | Repos | Cabeza por ★ | Qué es |
|---|---:|---|---|
| `unauthorized practice of law` | **5** | `Rastaman4e/-1` (84★) | Condiciones de uso de **NiceHash** (minería) |
| `reserved legal activities` | **4** | `chrisneagu/FTC-Skystone-…` (330★) | SDK de **robótica FTC** |
| `legal advice disclaimer` | **21** | `mdxedia/Awsome-Cash` (36★) | Condiciones de servicio de 2016 |

⇒ 🥇 **La frase que nombra el deber es la misma frase con la que todo contrato del mundo lo NIEGA**
(*«does not provide legal advice»*, en la cabeza de `Saturnre/scaling-succotash`, que es texto de
Creative Commons). **En las otras industrias de la flota el ruido era ajeno al dominio —
`upload`, `arxiv.org/abs/`, una línea de metro—; aquí es ON-DOMAIN Y JURÍDICO, y por eso pasa
cualquier filtro semántico.** 📌 **Consecuencia operativa: en `legal` no sirve filtrar por «¿habla de
derecho?», porque el ruido habla de derecho. Hay que filtrar por «¿EJECUTA algo?» — presencia de
código, no presencia de vocabulario.** 🔵 Especie distinta de las tres ya catalogadas en esta KB
(sectorial, documental, jurisdiccional lusófona): llámese **contaminación por *boilerplate*
contractual**.

## Huecos declarados del pase 37

1. **`3037-G1`** — **`eur-lex.europa.eu` y `www.loc.gov` fallan en DNS** (`getaddrinfo ENOTFOUND`):
   bloqueo de **política de red** de la sesión, no indisponibilidad. Confirma `3036-G1` y su
   instrucción de **no reintentar sin otro canal**. 📌 **El único canal que funciona para texto
   primario es un espejo en git (`raw.githubusercontent.com`), y funcionó 9/9.**
2. **`3037-G2`** — **Chile y México**: tercer pase sin medir. `3036-G2` sigue abierto.
3. **`3037-G3`** — **Oriente Medio y África**: **primera capa de producto en 15 pases**
   (`AryanBute/rera-copilot`, MIT, arrendamiento de Dubái), pero **capa regulatoria sin medir**.
   El hueco baja de «vacío total» a «producto sin norma».
4. **`3037-G4`** — **Japón e India**: estado regulatorio medido **sólo por fuente secundaria**
   (BCI y JFBA primarios no leídos).
5. **`3037-G5`** — **ningún repo ejecutado** (7.º pase consecutivo). Todo es lectura estática.
6. **`3037-G6`** — **Reino Unido**: la afirmación secundaria de una consulta de julio de 2026 que
   exigiría registro de la IA en *reserved legal activities* **NO se corrobora** en el corpus de
   32 estados (las 5 filas `GB` son material de regulador, enfoque *pro-innovation*, sin AI Act).
   **Tratada como no verificada.**
7. **`3037-G7`** — **OAB/Enter (Brasil)**: cerrado en lo sustantivo por prensa concordante,
   **sin documento judicial primario** (bloqueo de `G1`). Baja de «sin fuente» a «sin primaria».
8. **`3037-G8`** — **la enumeración del Anexo III** (sucesor de `3036-G1`): hay texto, no hay
   numeración citable. Y sin verificar si otro espejo la conserva.

## 🆕 Tendencias del pase 36 (2026-12-11) — el plano del **DEBER DE MANTENER VIGENTE LO QUE YA SE DICTAMINÓ**: la tendencia no es que el derecho ya sea legible, es que **ahora se puede medir cuándo deja de ser verdad**

> ⚠️ **Numeración:** este pase usa **128–134** y los ids **`T190-legal`–`T196-legal`**, medidos en
> código (máximo previo: tendencia **127**, `T189-legal`). El pase 35 escribió sus tendencias como
> 35–40, rango **ya ocupado**; se declara en `3036-C1` y **no se reescribe**, porque reescribir es
> borrar.

### 📜 128. `T190-legal` — 🥇🥇🥇 **la frescura del derecho es un dato con fecha de caducidad, y a siete días el nivel nacional se queda a cero**

Durante 35 pases la pregunta de esta KB fue *«¿se puede leer el derecho?»*. El pase 35 la contestó.
**La pregunta de 2026 ya es otra: ¿sigue siendo verdad?** Y por primera vez tiene respuesta
numérica, porque `lexifina/global-law` publica por corpus el **umbral** (7 días nacional, 30
subnacional), el **método** y la **fecha** de la última comprobación.

Con sus datos y sus umbrales, **calculado hoy**: de los **503** corpus marcados `current` el
2026-12-04, **281 (55,9 %)** ya habían pasado su propio `check_due` siete días después, y **0 de los
405 corpus de derecho nacional** están hoy a la vez `current` y dentro de umbral.

**Por qué es tendencia y no anécdota:** el producto legal de 2025 era *recuperar* el texto. El de
2026 es **fechar** la respuesta. Una cita sin fecha de verificación no es una cita incompleta: es una
afirmación sobre el presente hecha con datos del pasado. 📌 **Y el corolario comercial: el entregable
ya no es el dictamen, es el dictamen MÁS su fecha de caducidad.**

### 🗺️ 129. `T191-legal` — 🥇🥇🥇 **la trampa del anexo, y en `legal` muerde el artículo que decide si la propia AI jurídica es de alto riesgo**

El art. 6 del Reglamento (UE) 2024/1689 cita **`Anexo III` siete veces**; su apartado 2 dice que los
sistemas del Anexo III **son** de alto riesgo. El corpus abierto trae **113 artículos y cero anexos**,
y su publicador lo declara por escrito. Y el art. 72, que es el deber de *continuous compliance*,
**delega su plan en el `Anexo IV`**, también ausente.

⇒ **El sistema de AI jurídica que quiere saber si está regulado puede leer el artículo que se lo dice
y no puede leer la lista que lo contesta.** 🔵 Tercera industria de la flota que confirma la regla
(`gaming` la encontró en el `별표 3의2` coreano) y **la primera en que la ausencia está declarada por
el publicador**, lo que la vuelve una tendencia de diseño de corpus y no un fallo de scraping.

### 🔴 130. `T192-legal` — 🥇🥇🥇 **el ranking de frescura se invierte cuando se mira el MÉTODO, y North America es el caso**

| Región | `%current` | `act-checks` | Lectura |
|---|---:|---:|---|
| North America | **79,8 %** (1.ª) | **0** | 🔴 frescura **autodeclarada**: `stated` en 182 de 228 |
| EMEA | 44,2 % (2.ª) | **185** | 🟢 la única región con verificación acto por acto |
| LATAM | 31,7 % | 0 | `source-retrieval` en 260 de 298 |
| APAC | 20,6 % | 0 | — |

**Los 185 corpus del mundo verificados acto por acto están todos en EMEA.** La tendencia de 2026 no
es cuánta ley hay publicada, es **con qué método se afirma que sigue vigente** — y ese dato, hoy,
sólo lo produce Europa. 📌 **Un `%` de frescura sin su método es marketing.**

### 💠 131. `T193-legal` — 🥇🥇 **LATAM invierte su propio hallazgo del pase 35 cuando la pregunta lleva fecha**

El pase 35 midió volumen y concluyó, con razón, que **LATAM tiene más corpus que North America**
(298 vs 228). Este pase mide **aptitud para la pregunta con fecha** y el signo cambia: el modo de
historia dominante en LATAM es **`as-enacted`** (149) por encima de `in-force` (113), es decir **el
texto tal como se promulgó, no el vigente el día D**. Sólo **37,9 %** de los corpus de LATAM son
`in-force`, frente a **81,1 %** en EMEA y **82,5 %** en North America. Y **0 de sus 58 corpus
nacionales** está al día.

⇒ **Dos verdades simultáneas que hay que vender juntas:** LATAM es rica en derecho abierto **y** es
la región peor situada para responder *«qué decía la norma el día D»*. 📌 **Un recuento de corpus no
es una capacidad: pregunta siempre por el modo de historia antes de prometer *point-in-time*.**

### 🔧 132. `T194-legal` — 🥇🥇 **la identidad de una licencia es un flujo de palabras o un flujo de bytes, y en 2026 la flota publicó las dos reglas como si fueran una**

**MIT** resulta invariante **sólo colapsando el espacio en blanco**: `1.020 B / fe2a9817987f`, **8 de
8**. La prueba está en dos repos de esta industria: `open-legal-products/mike` y `laws-africa/slaw`
tienen **el mismo grant, el mismo número de bytes (1.023 B) y hashes distintos**, porque `slaw`
envuelve las líneas más estrechas. **Apache-2.0** es lo contrario: **sensible al espacio**, frontera
sin el marcador final, `9.984 B / 2fe6060f4405`, confirmado contra la **primaria de `apache.org`**.

**Por qué es tendencia:** toda esta flota está construyendo barridos automáticos de licencia, y una
huella por bytes crudos declara distintas dos licencias idénticas mientras una huella por longitud
declara idénticas dos distintas. **Las dos fallan, en direcciones opuestas, sobre el mismo par de
ficheros.**

### 🔵 133. `T195-legal` — 🥇🥇 **la insignia SPDX ya no sólo mira el repo en vez del corpus: ahora puede ser correcta de nombre y falsa de texto**

El pase 35 estableció que el badge ve el repo y no el corpus. **Este pase añade un modo peor:**
`ThomasMoreAI/legal-skills-open` (158 ★, 39 jurisdicciones de *skills* jurídicas para agentes MCP)
lleva insignia `Apache-2.0` sobre un **texto de Apache modificado** — el §4(d) pierde *«reasonable
and customary use in»* y el §9 cambia *«choose to offer, … for,»* por *«accept … for»*.
Y en la dirección contraria, `laws-africa/indigo` y `cobalt` llevan `NOASSERTION` sobre un
**LGPL-3.0** perfectamente identificable, porque su fichero no es el texto de la licencia sino el
**stub de aviso** de GNU (**novena causa distinta** del hilo de `NOASSERTION` de esta KB).

⇒ **Ninguna de las dos direcciones se detecta sin leer los bytes.** 📌 **Y la consecuencia jurídica
es asimétrica: `NOASSERTION` sobre LGPL te hace descartar algo usable; `Apache-2.0` sobre un texto
alterado te hace usar algo cuyo régimen de garantía no es el que crees.**

### 🪦 134. `T196-legal` — 🥇 **el mecanismo central de este plano no tiene ni un repositorio bajo su propio nombre, y el detector que existe está escrito y apagado**

`statute amendment tracking` = **0 repos** (tres controles inventados también a 0). `as-at date` = 9,
ninguno jurídico. `point in time law` = 56 **con el guion de *Bee Movie* a la cabeza**.
Y la única implementación industrial de detección de cambio normativo que he encontrado —los
*change detectors* de `global-law`— está, por escrito, **«built and tested, but not switched on
yet»**, con cobertura declarada de **649 de 816** corpus a fecha de **2026-11-07**.

⇒ **El deber de mantener no falla por falta de código: falla porque el bucle no está encendido.**
🔵 Cuarta industria consecutiva en que la cláusula de inmedibilidad acierta: **el deber vive fuera de
todo registro.** Y un solo país de 212 —**Chequia**, con `act-checks` diarios y 26.821/26.821 actos
verificados— hace lo que los 211 restantes declaran como fecha de build.

## Huecos declarados del pase 36

1. **`3036-G1`** — texto del **Anexo III**: no obtenido. `eur-lex.europa.eu` bloqueado por política
   de red, idéntico en `curl` y `WebFetch` (`gaming` `2048-R7`). **No reintentar sin otro canal.**
2. **`3036-G2`** — **Chile y México**, prioridad nº 1 del pase 35: **semicerrado**. Sustrato medido
   (ambos `stale`, 32 días de retraso); estado regulatorio sólo por fuente secundaria.
3. **`3036-G3`** — **Oriente Medio y África**: 14.º pase consecutivo sin capa de producto.
4. **`3036-G4`** — **Japón** (6.º pase) **e India**: corpus medido, producto no.
5. **`3036-G5`** — ningún repo ejecutado; `stella/stella` PR #2261 sin leer.
6. **`3036-G6`** — vocabulario del plano agotado sin resultado.
7. **`3036-G7`** — caso **OAB/Enter** (Brasil) sin fuente primaria judicial.
8. **`3036-G8`** — tres denominadores en un mismo repo (**1.117 / 1.091 / 816**) y detectores de
   cambio sin verificar si se encendieron.

## 🆕 Tendencias del pase 35 (2026-12-11) — **el plano del SUSTRATO: por primera vez la tendencia no es qué herramienta gana, sino DÓNDE EXISTE EL DERECHO LEGIBLE POR MÁQUINA**

### 📜 35. El derecho primario se ha vuelto un repositorio git, y eso cambia la unidad de distribución de la ley

Durante quince pases esta KB documentó, con razón, que no podía leer un texto regulatorio: `eur-lex`,
`law.go.kr`, `planalto`, `gov.uk` y una docena más dan `HTTP 000` por el proxy. **La conclusión correcta de
ese hecho no era «no se puede leer el derecho», era «no se puede leer el derecho PIDIÉNDOSELO AL
PUBLICADOR».** Hoy el **Reglamento (UE) 2024/1689 consolidado**, **11 U.S.C. § 1182**, la **Ley 31814 del
Perú** y el **corpus legislativo de Sudáfrica** se han leído por `raw.githubusercontent.com` y `git clone`.

**La tendencia no es «hay un dataset legal más».** Es que **un commit por entrada en vigor** convierte tres
operaciones que eran de abogado en operaciones de herramienta:

- `git log` sobre un artículo = **toda su historia normativa, con la norma que hizo cada cambio**.
- `git blame` con fecha = **qué ley escribió cada línea del texto vigente ese día**.
- `git diff` entre dos fechas = **el cambio normativo exacto**, sin redactar una nota comparativa.

**1.117 corpus en 212 países, `countries_without_corpus: 0`.** 🔵 El hallazgo del repo es del pase 34; **lo
nuevo de este pase es haberlo contado, haber leído texto dentro, y haber medido el reparto por región.**

### 🗺️ 36. El reparto regional del derecho abierto invierte dos supuestos que esta KB usaba para dimensionar

| Región | Corpus | Países | Supuesto que rompe |
|---|---:|---:|---|
| EMEA | **527** | **161** | ninguno: es la más rica y se asumía |
| **LATAM** | **280** | **23** | 🔴 **se asumía la región pobre en datos. Tiene MÁS que Norteamérica** |
| North America | **228** | **2** | 🔴 **se asumía la región rica. Es profunda en UN país y Canadá tiene 12 corpus** |
| **APAC** | **82** | **26** | 🔴 **se asumía intermedia. Es la MÁS POBRE — y es donde están las leyes de IA vinculantes** |

📌 **Y de ahí sale la tendencia de verdad, que es de arquitectura:** la **asimetría entre dónde hay
obligación y dónde hay dato** obliga a **dos arquitecturas distintas, no a una con parámetros distintos.**
EMEA y LATAM: corpus git local, offline, reproducible. APAC: MCP sobre API oficial, con red, límite de tasa
y punto único de fallo. **Quien venda la misma arquitectura en las cuatro regiones está prometiendo en APAC
algo que ahí no se puede cumplir.**

### 🔴 37. La tendencia de licencia de 2026 en legal: **el repo y el corpus se licencian por separado, y el badge SPDX sólo ve el repo**

🔵 El principio ya estaba escrito en `compose/patterns.md` L325 (*«grant partido código/corpus → verifica la
mitad que importa: en legal, el corpus»*). **Lo que este pase convierte en tendencia son las instancias: seis
repos medidos el mismo día, y el badge falla en LAS DOS direcciones.**

- **Sobreestima** (badge permisivo, payload restringido): `Vaquill-AI/open-us-law` (Apache-2.0 / **datos no
  comerciales**), `lexifina/global-law` (CC0 / **1.117 términos distintos**),
  `emidio-trancoso/advocacia-aberta` (MIT / *«não relicencia direitos que o projeto não possui»*).
- **Subestima** (badge `NOASSERTION`, payload MIT): `mhfed/vn-law-check` y
  `Lawyer-ray/FachuanHybridSystem`. **Y la causa es preciosa: lo que impide al clasificador reconocer el
  MIT de `vn-law-check` es la propia nota que advierte del *carve-out* de datos.** El fichero que dice la
  verdad sobre la licencia es el que hace que la máquina no la entienda.
- **Depende del ref**: `ZongziForu/cn-law-hub` — `Apache-2.0` en `HEAD`, **licencia de concurso en
  `v2.0.2`**. 📌 **El ref que fijas elige tu licencia.**

**Por qué es tendencia y no anécdota:** en 2026 el activo legal valioso **ya no es el modelo ni el
framework, es el corpus**, y el corpus llega dentro de un repo cuya licencia no lo cubre. **Cualquier
barrido automático por SPDX —el que prescribe este brief y el que usa cualquier estudio— produce en `legal`
una respuesta equivocada sobre lo único que se va a enviar al cliente.**

### 🪦 38. Confirmación independiente de `T32`: la infraestructura con la que los Estados publican su derecho es invisible a las estrellas, otra vez

El pase 14 lo mostró con `org:hmcts` (★96 entre 15 repos núcleo). Hoy, con otra organización y otro
continente: **`org:laws-africa`, 62 repos**, el motor con el que gobiernos africanos publican su
legislación — `indigo` **★78**, `cobalt` ★29, `slaw` ★28, `bluebell` ★23, `peachjam` **★9**. **★167 entre
cinco.** Ningún filtro `stars:>200` los devuelve. 🔴 **Y el giro nuevo respecto del pase 14: aquí la señal
social no sólo es ciega, es ENGAÑOSA.** El único repo **permisivo (MIT)** del conjunto, `slaw`, es **el
único muerto** (sin commits desde 2022-06-28); las cuatro piezas vivas son **GPL-3.0 o sin licencia
declarada**. ⇒ **Un barrido que filtre por «permisiva + existe» corona justo la pieza que no se mantiene.**

### 🔧 39. Lección de proceso, y es sobre esta KB: **una corrección archivada y no propagada es un error que sigue publicado**

`open-legal-products/mike` fue verificado como **MIT** por un pase anterior, con hash y todo
(`agents/top.md` L1927, `verticals/solutions.md` L1166). **Y las tablas vivas de SEIS ficheros seguían
diciendo `AGPL-3.0` hoy** — incluidas las de `agents/top.md`, `intel/market.md` y este mismo fichero. Un
lector abre por arriba; nadie llega a la L1927. **Durante al menos dos pases, esta KB ha estado
recomendando descartar por copyleft de red la plataforma legal AI open source más grande que existe
(4.598★, push 2026-12-10) siendo MIT.** 📌 **Regla: la corrección se escribe donde está el error, no donde
se descubrió.** Verificado por tres canales y propagado a los seis ficheros en este pase.

⚠️ **Y una discrepancia que se imprime sin resolver**, por la misma razón: `repos/foundations.md` L2244 da
para ese `LICENSE` de 1.082 B el hash `75e699332c95`; `verticals/solutions.md` L1166 y la lectura de hoy
dan `f938640f1f70`. **Mismo fichero, mismo tamaño, dos hashes.**

### 📊 40. Y las cifras de adopción siguen siendo incompatibles entre sí — que es, en sí, la tendencia

**Clio: 79%** de profesionales legales usando AI (desde 19% en 2023). **Bloomberg Law: 83%** (junio 2026).
**Thomson Reuters: 41%** de *despachos* con AI generativa. **Legal corporativo: de 23% a 52% en un año.**
**Agéntico: 15%** ya usa agentes multi-paso. **Mercado: 2,1 B$ en 2026 → 3,9 B$ en 2030.** **Alucinación en
investigación legal: 17–33%** en herramientas específicas del sector. **Y el dato de gobernanza: 54% de los
despachos no da formación en AI y 43% no tiene política de uso ni plan de escribirla.**

📌 **Las tres primeras cifras no pueden ser todas ciertas, y eso es el hallazgo: miden sujetos distintos
(profesional vs despacho) y lo publican como si fuera el mismo.** Para una propuesta: **no cites la
adopción, cita la brecha.** «79% usa AI y 43% no tiene política» es verificable en dos fuentes, es
embarazoso para el cliente y **nombra el entregable**. «El mercado crece a 3,9 B$» no nombra ninguno.

## 🆕 Tendencias del pase 14 (2026-11-25) — el plano del tribunal

### 🏛️ 18. El mayor editor de software legal open source es un Estado, y la señal social no lo ve

`org:hmcts` tiene **1.827 repos indexados**, licencia dominante MIT, docenas con commits de hoy, y
dentro están ocho planos legales completos (sucesiones, asilo, divorcio, liquidación matrimonial,
laboral, audio judicial, justicia gratuita, menores). El motor de todo ello,
`ccd-data-store-api`, tiene **★16**.

La tendencia no es «hay software público»; es que **la métrica con la que el sector descubre
activos no puede verlo**. Los 15 repos núcleo de esa pila suman **★96 en total** y 13 tienen
commits de las últimas 24 horas. Ningún filtro `stars:>20` —el que usa cualquier barrido
automático, incluido el que prescribe este brief— los devuelve. `T32` del pase 13 mostró que las
estrellas coronan a la librería muerta; esto muestra el fallo complementario: **coronan a
cualquier cosa antes que a la infraestructura crítica**, porque el software de un tribunal no
tiene audiencia de desarrollador, tiene usuarios que son jueces.

**Señal sustitutiva, validada en este pase:** `owner` institucional + `pushed_at` reciente +
`archived: false`. Con eso, 15 activos correctos; con estrellas, cero.

### ⚖️ 19. El hueco de licencia se mudó otra vez: ahora está en la CONFIGURACIÓN

Tercera clase de bloqueo de licencia que encuentra esta KB, y las tres son distintas:

| Pase | Clase | Qué quedaba bloqueado |
|---|---|---|
| 12 | La licencia es propiedad del **tag**, no del repo | La versión que se fija |
| 13 | Código MIT / **datos** CC-BY-NC | El corpus |
| **14** | **Motor MIT / configuración SIN licencia** | **El procedimiento** |

En CCD el motor es MIT (1.104 B, leído) y de las cuatro definiciones de jurisdicción medidas,
**tres no tienen fichero de licencia** —`ia-ccd-definitions`, `finrem-ccd-definitions`,
`div-ccd-definitions`— con 404 en los seis nombres probados y corroborado por el canal de API.
La cuarta, `prl-ccd-definitions`, sí (MIT, 1.086 B).

La tendencia general: **a medida que el software legal separa motor de reglas, el valor jurídico
migra a las reglas, y la licencia deja de seguirlo.** Auditar la licencia del repo principal ya no
dice nada sobre si el entregable es viable. Hay que auditar **la capa donde vive el derecho**.

### 🌍 20. El mismo plano tiene cuatro economías de activos distintas, y una propuesta no se traslada

Medido en este pase, los cuatro regímenes del software judicial:

| Región | Quién publica | Qué publica | Licencia | Consecuencia |
|---|---|---|---|---|
| **EMEA** (RU) | **El Estado** | El **código** en producción | **MIT** | Se puede construir encima |
| **LATAM** (BR) | El Estado | El **dato** (DataJud); el código en `git.cnj.jus.br` | Marco que admite **Creative Commons** para software ⚠️ | Dato sí, código no |
| **NA** (EE. UU.) | Sociedad civil / programas financiados | Programa piloto (Nueva Orleans, **sin repo aún**) | **GPL-3.0** declarada | Servicio, no producto cerrado |
| **APAC** (IN/CN/SG) | El Estado **compra y digitaliza** | Nada de código judicial medido | — | Se vende arquitectura |

Esto es lo que la instrucción de «colocar los hallazgos por región» compra de verdad: **el mismo
hallazgo técnico tiene cuatro lecturas comerciales incompatibles.** Un entregable escrito para
EMEA (fork de CCD) es inejecutable en APAC (no hay código) y jurídicamente distinto en NA (GPL) y
en LATAM (el dato puede ser no comercial).

### 🔬 21. «El Estado lo publica» y «el Estado lo licencia» se desacoplaron

Dentro del mismo gobierno británico: `hmcts` licencia MIT a escala de 1.827 repos, mientras
`UKForeignOffice/verify-apostille-service` (★2, 2026-11-24, rama `develop`) y
`companieshouse/insolvency-api` (★4, 2026-11-23) publican código **sin ningún fichero de
licencia**. Sin cesión expresa de derechos, *visible* no es *usable*.

La tendencia: la publicación en abierto se ha vuelto la norma por defecto en la administración
digital, **y el licenciamiento no**. Para un integrador eso significa que el campo `license` hay
que leerlo **repo a repo**, nunca por organización ni por reputación del emisor — y que el aviso
«es del gobierno, será reutilizable» es exactamente el atajo que falla.

### 📉 22. Medir mal produce huecos, y los huecos falsos son más caros que los datos ausentes

`search/repositories` interpreta la consulta multipalabra en `in:name,description` como un `AND`.
Consecuencia medida hoy en esta misma sesión: `mediation negotiation agreement … stars:>10` →
**0 resultados**; `mediation` solo → primer resultado **★11.853**. El primer barrido de este pase
**concluyó y escribió** que arbitraje, mediación y ODR no tenían activos open source. Era falso, y
la causa era la consulta.

Dos planos de este pase (`court deadline limitation period calculator`,
`notary signature document authentication`) se midieron **sólo** con consulta inválida y por eso
quedan marcados en `repos/trending.md` como **no medidos**, no como vacíos. Es la distinción que
esta KB necesita mantener: *informed gap* ≠ *silencio* ≠ *error de instrumento*.

### 🧭 23. Lo que el plano del tribunal NO tiene, después de medirlo bien

- **ODR / mediación / arbitraje institucional**: sin plataforma utilizable. Único activo serio:
  `kleros/kleros-v2` (MIT, ★83, rama `dev`), que es arbitraje **descentralizado** —otro problema—.
  El mejor ODR identificado, `Jaylukmann/iSettle` (MIT, ★3), lleva **sin commits desde 2023-01-24**.
- **Notarización / apostilla**: el vocabulario colisiona íntegramente con la notarización de
  binarios **macOS**; lo único institucional no tiene licencia.
- Ambos son huecos **reales y verificados con término único**, no artefactos de consulta.

## 🆕 Tendencias del pase 3 (2026-11-21, auditoría)

### A. La comoditización llegó por arriba: cuatro verticales legales de laboratorio en seis meses
**Anthropic (12-may-2026) → Google (25-ago-2026) → OpenAI (sep-2026) → Microsoft (oct-2026).**
Los cuatro con la misma arquitectura (skills legales + conectores a las herramientas del abogado)
y **ninguno con corpus jurisdiccional propio**. Es la tendencia que reordena todas las demás:
**«construimos un asistente legal» caducó como propuesta diferenciada**, porque los cuatro lo
incluyen en una licencia de empresa que el cliente ya paga. Lo que no caducó, y es donde esta KB
tiene activos verificados: **jurisdicción, corpus redistribuible, residencia de datos y
defensibilidad**. Detalle y tabla de encaje en `intel/market.md`.

Dos consecuencias que no son obvias:
1. **Google integra `CourtListener` (AGPL-3.0) como conector de primera clase.** El corpus abierto
   pasó de alternativa barata a **infraestructura dentro del producto del hiperescalador** — lo que
   sube el valor de la capa de corpus de esta KB en vez de bajarlo.
2. **Microsoft puso 20+ skills legales dentro de Word.** Esta KB sostiene desde el primer pase que
   *el canal decisivo es Word*; la tesis se confirma y a la vez **el canal se ocupa**. La pieza
   permisiva de la KB (`ms-word-addin`, Apache-2.0) sigue siendo la respuesta correcta sólo cuando
   el cliente necesita **control del add-in y de los datos**, no cuando quiere la función.

### B. El eje regulatorio de EE. UU. giró de DIVULGAR a VERIFICAR
Connecticut (**§ 4-9, 23-jun-2026**) obliga a **verificar de forma independiente toda cita
producida por AI**; Nueva York (**Part 161, 1-jun-2026**) **no exige divulgación** y desplaza el
deber al contenido; Indiana (TR 11) hace que **la firma certifique la autenticidad de la
autoridad**. ⇒ **El requisito de producto no es un banner de divulgación, es una primitiva
ejecutable de verificación de cita.** Refuerza la tendencia nº 1 del pase 2 y le pone normas con
fecha. Y el contrapeso: el comité federal de Reglas Civiles **rechazó** una regla sobre
alucinaciones, así que **el deber concreto depende del foro**, no de una norma nacional.

### C. El retorno se declara por primera vez, y abre la brecha de gobernanza de par en par
**64% declara impacto positivo en ingresos, desde 36% en 2025** (Clio). Simultáneamente: **94% de
los despachos usa o explora GenAI** (ILTA, 500 despachos) y **sólo 9% tiene una política escrita y
realmente aplicada**. Una brecha de **85 puntos** entre uso y gobierno, con retorno ya demostrado
⇒ **la venta deja de ser evangelización y pasa a ser implantación y control.** Y la asimetría por
tamaño dice a quién: **<1/3 de los despachos pequeños captura ingresos frente a ~60% de los
grandes**; a los pequeños no les falta modelo, les falta despliegue.

### D. El formato nuevo del sector trae un déficit sistemático de licencia
Los tres repos legales **nuevos** con más tracción **no tienen fichero de licencia**:
`ai-legal-claude` (**1.852★**), `ai-legal-compliance-assistant` (342★), `contract-review-pro`
(311★) — ≈**2.500★ de material jurídicamente inutilizable** (sin licencia expresa el default es
*todos los derechos reservados*). Los tres son **skills/prompt packs**, no librerías: se publican
como contenido, desde cuentas personales, sin el reflejo de añadir `LICENSE`. Junto con
`awesome-legal-skills` (CC-BY-NC-ND, el peor régimen) y `legal-skills-open` (Apache-2.0 **sobre el
contenido**, el mejor), son **tres regímenes para un mismo formato**. ⇒ En *skills*, **la licencia
se comprueba antes que la calidad**, y **las estrellas no miden adoptabilidad**.

### E. Ley como código, y mantenida por el Estado
**`betagouv/mon-entreprise` (MIT, 337★, commit de hoy)**: el Gobierno francés mantiene derecho
laboral, fiscal y societario como **reglas ejecutables** (`publicodes`), no como prompts. Es la
prueba de existencia del argumento que esta KB defiende desde el principio — que lo defendible
ante un regulador sale de una **regla determinista**, no de generación — y con la única fuente de
autoridad que ningún modelo puede igualar. **Patrón a replicar por jurisdicción**, y el candidato
natural para el hueco LATAM (ver P12).

### F. En Brasil el límite de la AI legal no es la regulación de AI: es el colegio de abogados
El **Consejo Federal de la OAB** autorizó en **ago-2026** demandar a empresas de AI que realicen
actos reservados a la abogacía, y la **OAB-SP presentó acción civil pública contra «Enter»
(Talisman AI) el 7-oct-2026**. Brasil **no tiene ley general de AI**, así que el riesgo no llega
por donde las propuestas lo anticipan: llega por **el estatuto de la abogacía, ya vigente, con
litigio en curso**. ⇒ El producto defendible **termina en un abogado identificado que firma, y el
sistema debe poder demostrarlo**: human gates (`lavern`), registro de atribución y plantilla
determinista (`docassemble`) pasan de buenas prácticas a **requisitos de ingeniería**.

---

## Las tendencias del pase 2 (conservadas; revalidadas en el pase 3)

### 1. La verificación de cita pasa de buena práctica a obligación con firma detrás
Es el cambio más importante del pase. Con alucinación reportada del **17–33%** en research legal,
y con la regla de **Indiana (Trial Rule 11, en vigor 1-ago-2026)** estableciendo que **la firma del
abogado certifica que la autoridad citada es auténtica** —y cubriendo expresamente los escritos
asistidos por AI—, verificar la cita deja de ser un diferenciador técnico y pasa a ser una
**transferencia de riesgo personal al socio firmante**. La política interina del **New York UCS**
apunta en la misma dirección: AI de propósito general restringida, uso limitado a herramientas
aprobadas.

La oferta ya existe y es nueva en esta KB:
- **`korean-law-mcp`** (MIT, 2.904★) contrasta la cita contra el texto oficial del 법제처.
- **`CaseCite`** (Apache-2.0) comprueba **cada afirmación contra el pasaje que cita**, y en la
  revisión tabular cada celda queda atada a su pasaje de soporte.
- **`ContextGem`** (Apache-2.0) da trazabilidad al párrafo como propiedad del framework.

### 2. De piloto a infraestructura
El salto de GenAI en despachos de **28% → 41%** en un año (Thomson Reuters) y de **23% → 47%** en
departamentos in-house marca el fin de la fase demo. Lo que se compra ahora es despliegue
empresarial: exactitud, compliance y formación.

### 3. El open source legal dejó de ser marginal — y el líder era invisible para esta KB
Hasta este pase, la KB presentaba el open source legal como un conjunto de proyectos de autor
individual con decenas o cientos de estrellas. Medido hoy: **`anthropics/claude-for-legal`
(Apache-2.0, 10.054★)** y **`mike` (✅ **MIT**, hoy 4.598★ — 🔧 esta línea decía AGPL-3.0, corregido en el pase 35)**, ambos con commits recientes.
Consecuencia comercial directa: **en una conversación de cliente, el incumbente ya no se compara
sólo contra otro incumbente.** Y consecuencia de método: la KB coronaba `lavern` (326★) y `mike`
como referencias agénticas mientras el líder real, **permisivo y 30× más grande**, no estaba en
ningún fichero.

### 4. La plantilla por jurisdicción es el patrón de producto del año
Ha aparecido una forma repetible, y se ha repetido: **tomar `claude-for-legal` (Apache-2.0) y
adaptarlo a un ordenamiento nacional**. Lo han hecho Alemania (`claude-fuer-deutsches-recht`,
1.866★) y España (`claude-para-abogados`, 49★, con atribución explícita a Anthropic). En paralelo,
**el servidor MCP que envuelve las fuentes legales oficiales de un país**: Corea (2.904★), Italia
(200+ herramientas), Singapur, EE. UU., y servidores de nicho para derecho tributario coreano.
**No existe ninguna de las dos cosas para Brasil ni México** (ver `intel/market.md`).

### 5. El déficit de gobernanza es la oportunidad comercial, y en la UE ya tiene nombre de artículo
**54% de los despachos no ofrece formación en AI** y **43% no tiene política de gobernanza** (Clio
reporta 53% sin política formal), mientras el uso individual llega al 70–83%. En EMEA esto deja de
ser un argumento de venta blando: **el Art. 4 del EU AI Act exige que el personal que usa AI tenga
comprensión adecuada de ella** ⇒ la formación es compliance, no RR. HH.

### 6. La trazabilidad desplaza a la fluidez como criterio técnico
El diferenciador en 2026 no es que el modelo redacte bien, sino que **cada afirmación tenga cita al
párrafo de origen**. ContextGem lo implementa como propiedad del framework y además **no usa
retrieval para elegir chunks**: lee todos los párrafos, de modo que no se pierde una cláusula por
quedar mal rankeada. Para contratos, donde la cláusula que importa suele ser la rara, esto es una
decisión arquitectónica, no un detalle.

### 7. El redline en DOCX sigue siendo el formato que decide la adopción
Los abogados negocian con *tracked changes* en Word. `contract-review-agent` progresó de v1-beta a
**v1.0.0** manteniendo DOCX con tracked changes, comentarios al margen y recomendaciones; CaseCite
exporta redline y comparación cláusula a cláusula. La lección de producto no ha cambiado: **la
salida tiene que entrar en el flujo existente del abogado.**

### 8. Los human gates se vuelven parte de la arquitectura — y en Perú, del reglamento
`lavern` (Apache-2.0) formaliza lo que será estándar: **gates humanos obligatorios** más
verificación en 10 pasos. Converge con el **Art. 50** del EU AI Act. Y ya no es sólo convergencia
de diseño: **el reglamento peruano de la Ley 31814, publicado en sep-2025, exige supervisión
humana para usos de alto riesgo.** El patrón es requisito legal en al menos una jurisdicción.

### 9. La regulación es requisito de arquitectura, y los calendarios divergen más que nunca
2026 consolida la divergencia: EU AI Act con transparencia desde el 2-ago-2026 y **marcado de
contenido ya en mercado hasta el 2-dic-2026** (alto riesgo retrasado a dic-2027 / ago-2028 por el
Digital Omnibus); Texas TRAIGA y las dos leyes de California desde el 1-ene-2026; Colorado con
fecha en disputa; **Corea en vigor 22-ene-2026 pero con 2026 como periodo piloto de facto**;
**Vietnam en vigor 1-mar-2026, primer régimen integral del sudeste asiático**; Taiwán desde
dic-2025; Japón promocional sin sanciones; Singapur con exigencia de facto vía AI Verify; Brasil
todavía en trámite; Perú con reglamento vigente. **Un producto legal global necesita que la
jurisdicción sea configuración, no una rama de código.**

### 10. El alcance extraterritorial invierte quién compra compliance europeo
El **Art. 2(1)(c) del EU AI Act** alcanza a proveedores y deployers de terceros países **cuando el
output se usa en la Unión**. El comprador de "EU readiness" no está sólo en Europa: está en Seúl,
Singapur y São Paulo. Simétricamente, la **Korea AI Basic Act es extraterritorial**, así que un
estudio europeo o latinoamericano que sirva a Corea queda alcanzado.

### 11. En legal, la licencia del software no es la licencia del entregable
Tendencia de fondo que este pase midió por primera vez: los repos de datos legales **licencian el
código y excluyen explícitamente el corpus**. `lexifina/global-law` (CC0 para el árbol de
jurisdicciones, las herramientas y los tests — **no para la ley**, que vive en submódulos con
licencia propia) y `mhfed/vn-law-check` (MIT + nota de que *«no puede licenciar los textos legales
vietnamitas subyacentes»*). Para un entregable de cliente, **«el repo es MIT» no responde la
pregunta que importa**, que es si el corpus se puede redistribuir.

### 12. La ventaja de la soberanía del dato se consolida
En EMEA y LATAM el argumento de venta se invierte: alojamiento local, sin entrenamiento sobre
datos del cliente y de-identificación previa (Presidio) + custodia (Databunker) pasan de
"requisito incómodo" a diferenciador frente a los SaaS norteamericanos cerrados. **CaseCite** es
la prueba de que el mercado open source ya lo está construyendo: BYOK, sin telemetría, índice y
chat en infraestructura del cliente.

### 🆕 13. El «MCP de fuentes oficiales» es ya el patrón dominante del sector, y es medible

El pase anterior dijo que *la plantilla por jurisdicción es el patrón de producto del año* y contó
6 activos. Con consultas por **capa de arquitectura** en vez de por nombre de agente, el recuento
es **13**, y comparten una forma casi idéntica:

> **envolver las fuentes legales oficiales de un país en un servidor MCP, y exponer la
> verificación de cita como herramienta.**

| Jurisdicción | Activo | Licencia |
|---|---|---|
| 🇨🇭 Suiza | `opencaselaw` — 1M+ sentencias, grafo de citas 10M aristas | MIT + **CC0** |
| 🇰🇷 Corea | `korean-law-mcp` — 42 APIs oficiales del 법제처 | MIT |
| 🇹🇼 Taiwán | `tw-legal-rag` (22,8 M sentencias) / `mcp-taiwan-legal-db` | ⚠️ ELv2 / MIT |
| 🇩🇪 Alemania | `ayunis-legal-mcp` | MIT |
| 🇮🇹 Italia | `mcp-legal-it` (200+ tools) / `italia-mcp-servers` | Apache-2.0 / MIT |
| 🇺🇸 EE. UU. | `us-legal-mcp` | MIT |
| 🇨🇳 China | `devnors-data-mcp` | MIT |

**Implicación para Globant:** no hay que inventar la arquitectura de una oferta legal por país
— está escrita siete veces, casi siempre en MIT. **Lo que escasea no es el diseño: son las
fuentes de cada país conectadas.** Y para LATAM hay **cero**.

### 🆕 14. La licencia es una propiedad del *tag*, no del repositorio

Esta KB verificaba licencias byte a byte sobre `HEAD`. **Insuficiente.** `tw-legal-rag` (350★)
tiene en su LICENSE: *«las versiones hasta la v1.2.2 incluida se publicaron bajo MIT, que sigue
aplicando a esas versiones»* — el resto es **Elastic License 2.0**, que prohíbe ofrecer el
software como servicio gestionado a terceros.

⇒ **Las estrellas de un repo pueden haberse ganado bajo una licencia que ya no rige.** Un repo
puede volverse propietario sin cambiar de nombre, de slug ni de descripción, y los dos canales de
verificación de esta KB mirarían `HEAD` y verían la licencia nueva como si siempre hubiera estado.

Y en la dirección contraria: `awesome-legal-skills` (966★) parece permisivo por nombre y por
tamaño y es **CC-BY-NC-ND 4.0** — **NonCommercial prohíbe el engagement y NoDerivatives prohíbe
adaptarlo a la jurisdicción del cliente**, que son las dos únicas cosas que Globant haría con él.

> **Tendencia de fondo, no anécdota:** a medida que los proyectos legal-AI open source buscan
> monetizar, el relicenciamiento hacia ELv2/BUSL y el contenido bajo CC-NC van a crecer.
> **La licencia hay que verificarla en la versión que se fija y re-verificarla en cada pase.**

### 🆕 15. En LATAM la obligación de verificar citas llega por el juez, no por el legislador

Mientras Brasil, México y Colombia **no tienen ley de AI en vigor**, sus tribunales ya resolvieron:

- **Colombia, Corte Suprema (AC739-2026):** multa de **15 salarios mínimos mensuales** a un
  abogado por citar jurisprudencia inventada por AI.
- **México, dos tesis de ene-2026:** la AI puede **calcular la garantía del amparo**, pero
  **no debe alcanzar el razonamiento jurídico**.
- **Colombia, Corte Constitucional (T-008 de 2026):** remite a la contencioso-administrativa la
  cuestión de los actos administrativos redactados con AI.

⇒ **Convergencia por tres vías distintas hacia el mismo requisito técnico:** Indiana Trial Rule 11
(regla procesal, EE. UU.), Art. 50 del AI Act (reglamento, UE) y la vía judicial (LATAM).
**La verificación de cita con log auditable es el único requisito que las tres rutas comparten**, y
es el que esta KB puede implementar hoy con `opencaselaw`, `korean-law-mcp`, `tw-legal-rag` y
`CaseCite`. **Para LATAM no hay fuente conectada: ese es el trabajo.**

### 🆕 16. La capa de menor riesgo del sector legal era la que nadie había mirado

`shmsoft/FreeEed` (Apache-2.0, creado en **2011**, commit de **hoy**) es la única plataforma de
e-discovery open source viva, y hasta este pase **esta KB no tenía una sola fila en esa capa**.

**Por qué es la de menor riesgo:** el producto del e-discovery es **un conjunto de documentos
responsivos**, no un consejo jurídico. Si el sistema falla, el fallo es *recall* medible y
corregible — **no una afirmación falsa firmada por un abogado**. Es el único flujo legal donde la
alucinación no se traslada al cliente final en forma de riesgo deontológico.

⇒ **Es el punto de entrada técnicamente más defendible de un engagement legal**, y el más fácil
de justificar ante un socio reticente. Que estuviera ausente de la KB es un recordatorio:
**una capa no buscada se parece mucho a una capa que no hace falta.**

### 🆕 17. El corpus en dominio público deja de ser hipotético

Esta KB sostenía que *el corpus permisivo es más escaso que el código permisivo* y que el **grant
partido código/corpus** era el modo de fallo propio del sector. `opencaselaw` tiene el grant
partido **a favor**: **MIT el código, CC0 los datos** — 1M+ sentencias suizas, 21k leyes y un grafo
de citas de 10M de aristas **en dominio público**, descargables en Parquet.

⇒ **La conclusión se refina:** el grant partido no es el problema; **partirlo en la dirección
contraria** lo es. Y ahora hay un caso positivo que demuestra que el régimen que esta KB pide
(datos incorporables sin cadena de licencias) **es alcanzable**, lo que convierte «no existe
corpus permisivo para mi país» de excusa en **especificación de trabajo**.

## Repos con actividad real relevante (verificados 2026-11-20)

Todos comprobados por API de búsqueda (existencia, estrellas, `archived`, `pushed_at`) **y** con
licencia leída del fichero:

- [anthropics/claude-for-legal](https://github.com/anthropics/claude-for-legal) — Apache-2.0,
  **10.054★**, commit 2026-11-19 — el hallazgo más importante del pase.
- [open-legal-products/mike](https://github.com/open-legal-products/mike) — ✅ **MIT** (1.082 B
  `f938640f1f70`; 🔧 **decía AGPL-3.0, corregido en el pase 35**), **4.598★**, commit 2026-12-10 —
  la plataforma legal AI open source más grande, **y utilizable en producto cerrado**.
- [chrisryugj/korean-law-mcp](https://github.com/chrisryugj/korean-law-mcp) — MIT, **2.904★**,
  commit 2026-11-20 — 42 APIs del 법제처 en 10 herramientas MCP + verificación de cita.
- [shcherbak-ai/contextgem](https://github.com/shcherbak-ai/contextgem) — Apache-2.0, 2.095★.
- [Klotzkette/claude-fuer-deutsches-recht](https://github.com/Klotzkette/claude-fuer-deutsches-recht)
  — Apache-2.0, **1.866★**, commit 2026-11-20 — primer activo EMEA de peso en esta KB.
- [Open-Source-Legal/OpenContracts](https://github.com/Open-Source-Legal/OpenContracts) — MIT,
  1.550★ — ⚠️ **renombrado** desde `JSv4/OpenContracts`.
- [data-privacy-stack/presidio](https://github.com/data-privacy-stack/presidio) — MIT, **11.989★**
  — ⚠️ **renombrado** desde `microsoft/presidio`.
- [docling-project/docling](https://github.com/docling-project/docling) — MIT, **70.821★** — la
  capa de parsing por defecto del sector.
- [thomasunise/casecite](https://github.com/thomasunise/casecite) — Apache-2.0, 286★ — legal RAG
  self-hosted con verificación de cita y revisión tabular.
- [lawglance/lawglance](https://github.com/lawglance/lawglance) — Apache-2.0, 343★ — India.
- [AnttiHero/lavern](https://github.com/AnttiHero/lavern) — Apache-2.0, 326★ — human gates.

## Corrección de datos de pases anteriores

1. ⚠️ **La API de GitHub NO está bloqueada en este entorno.** Tres ficheros de esta KB lo
   afirmaban. Se reprobó hoy y funciona. Por creerla bloqueada, esta KB **nunca había medido
   `archived` ni `pushed_at`**, y así se le escaparon dos renombrados, un repo muerto y cuatro
   dormancias. **Un canal declarado bloqueado se vuelve a probar, nunca se hereda.**
2. ⚠️ **`microsoft/presidio` → `data-privacy-stack/presidio`** y
   **`JSv4/OpenContracts` → `Open-Source-Legal/OpenContracts`**. Firma del renombrado: `repo:`
   da 422 mientras `raw` sobre el slug viejo da 200. Presidio confirmado por **LICENSE idéntico
   (1.084 B, MD5 `edb1b1745226`) en ambos slugs**.
3. ⚠️ **`TheAtticusProject/cuad` ya no existe** (antes descartado por «vivo, sin LICENSE»).
   CUAD sigue siendo válido como concepto de benchmark; el puntero de GitHub está muerto.
4. ⚠️ **Razonamiento refutado:** `repos/trending.md` afirmaba que «el payload AGPL es prácticamente
   constante porque no interpola ningún nombre» citando 35.140 / 34.519 / 34.523 B. **Las tres
   cifras refutan la afirmación en el mismo renglón** (617 B de diferencia): courtlistener lleva un
   **preámbulo de copyright antepuesto** al texto AGPL canónico. Y su fichero es **`LICENSE.txt`**,
   no `LICENSE` — el procedimiento publicado no reproducía el resultado publicado.
5. ⚠️ **Cuatro dormancias no declaradas**, medidas por primera vez: Blackstone **28 meses**,
   lawyer-llama **27**, lexnlp **30**, DISC-LawLLM **18**, fuzi.mingcha **16**. Los dos últimos
   eran, textualmente, «los dos activos de APAC» de esta KB.
6. ⚠️ **`OpenSign` es AGPL-3.0**, no «licencia sin determinar»: la API dice `NOASSERTION`, el
   fichero son 35.051 B con 16 menciones a Affero.
7. ⚠️ **El índice equivocado estaba coronado:** `Vaquill-AI/awesome-legaltech` (273★) es 8× el
   `chen-friedman/awesome-legaltech` (34★) que esta KB usaba, y cubre servidores MCP. Mismo nombre
   de repo, dueños distintos — no es un renombrado. Se publican los dos, con su compromiso:
   Vaquill es más completo pero **sin licencia**; chen-friedman es pequeño pero **CC0**.
8. ⚠️ **«Kourti Legal» refutado.** Una fuente lo describía como practice management legal MIT y
   self-hostable — justo el hueco declarado de esta KB. **No existe.** Lo que hay: `boyeesu/Kourti`
   (MIT, 1★) y cuentas homónimas. El hueco sigue abierto, ahora con candidato nombrado y refutado.
9. ✅ **Dos conflictos de fuentes RESUELTOS** (ver `intel/market.md`): el calendario de alto riesgo
   del EU AI Act (**Digital Omnibus: Anexo III 2-dic-2027, Anexo I 2-ago-2028**; las fuentes que
   dicen ago-2026 son pre-enmienda) y la exigibilidad de la ley coreana (**el MSIT indica que 2026
   funciona de hecho como periodo piloto**).
10. ⚠️ **Conflicto NUEVO abierto:** Colorado. El pase anterior escribió «derogada y reemplazada por
    SB 189 (14-may-2026)»; las fuentes de hoy dicen que sigue viva con aplicación movida al
    **30-jun-2026 por SB 25B-004**, cubriendo servicios legales como alto riesgo. Sin resolver.

## Huecos declarados

- 🔴 **No se hallaron datos de adopción de AI legal en LATAM ni en APAC** — tercer pase
  consecutivo. Las búsquedas regionales devuelven marcos normativos y, ahora, oferta técnica; cero
  cifras de uptake por despachos o tribunales. **No inferir adopción a partir de regulación ni del
  número de repos.** Es el pendiente principal de investigación de esta KB.
- 🔴 **Oferta open source legal de origen LATAM: cero con señal**, medido hoy con vocabulario es/pt
  (4 búsquedas, resultados de 0–3★ listados en `intel/market.md`). ⚠️ Y `claude-para-abogados`, el
  único activo en castellano con tracción, es **derecho de España — EMEA, no LATAM**.
- ✅ **CERRADO el hueco «sin repos de origen EMEA/APAC».** El pase anterior lo declaró en dos
  ficheros. **Era un artefacto de búsqueda, no un hecho de mercado:** el canal `topic:` de GitHub
  devuelve activos alemanes, italianos, franceses, rumanos, coreanos, vietnamitas, taiwaneses,
  indios y chinos. **Lección de método: un hueco hallado con búsquedas en inglés sobre blogs no es
  un hueco de mercado hasta haberlo buscado en el índice de la plataforma.**
- 🔴 **No existe practice management open source permisivo con procedencia clara**, ni **firma
  electrónica open source permisiva** (OpenSign es AGPL-3.0). Huecos de mercado, no de búsqueda.
- 🔴 **eur-lex sigue inalcanzable desde este entorno** — el registro primario del EU AI Act continúa
  sin leer. Las resoluciones de arriba se apoyan en fuentes secundarias concordantes, incluidas las
  medidas independientemente por la KB de gaming, no en el Diario Oficial.
- 🔴 **Riesgo abierto sobre el entregable:** el TJUE dictará su primera decisión sobre copyright y
  AI (**Like Company v Google**) a finales de 2026 o principios de 2027. **La regla puede cambiar
  durante un proyecto** ⇒ registrar la procedencia del dato desde el día 1.

---
*v2026-11-20 — Fuentes: Thomson Reuters 2026, Clio 2026, 8am Legal Industry Report 2026,
ACC/Everlaw, Bloomberg Law, Comisión Europea (AI Office, CNIL), Latham & Watkins (APAC),
Baker Botts, Baker Donelson, MoFo, Atlantic Council, xenoss/CASRAI (LATAM), y verificación
directa por API de GitHub + lectura de LICENSE para cada repo citado.*


## 🆕 PASE 4 (2026-11-21) — tres tendencias que el pase 3 no registró

### T-P4-1 — La categoría de compra ya se llama «legal LLM», y se define por el corpus
El **Legal LLM Market Report 2026** (18-nov-2026) proyecta **55,67 B USD en 2030** y nombra
**Thomson Reuters, LexisNexis, Harvey AI e Ironclad**. Que exista un informe de analista con ese
recorte significa que hay **presupuesto con ese nombre**, y la composición de la lista —dos
incumbentes de *datos jurídicos* y dos nativos de AI— confirma que **la categoría se define por
quién tiene el corpus, no por quién tiene el modelo**. Encaja exactamente con lo que esta KB midió
en el pase 3: los cuatro laboratorios frontera lanzaron vertical legal y **ninguno trae corpus
jurisdiccional propio**. ⇒ **El activo defendible de un engagement es el corpus de la
jurisdicción**, no la capa de agente, que es commodity a doce meses.

### T-P4-2 — La gobernanza de agentes se está escribiendo en APAC, no en la UE
El **IMDA de Singapur** lanzó el **Model AI Governance Framework for Agentic AI (22-ene-2026)**:
el primer marco dirigido a sistemas que **actúan**, no a modelos que generan ni a contenido que se
etiqueta. El EU AI Act regula por *riesgo de la aplicación* y el Anexo III legal no muerde hasta
dic-2027; Japón e India no tienen nada vinculante de propósito general. ⇒ **Para documentar un
despliegue agéntico hoy, el único marco de referencia disponible es singapurense y voluntario** —
lo que lo convierte en **plantilla de diseño sin coste de cumplimiento**, utilizable en cualquier
jurisdicción. **Tendencia a vigilar: que los reguladores que sí sancionan adopten su estructura.**

### T-P4-3 — Las estrellas de GitHub se están contaminando como señal: el repo como gancho comercial
Medido en esta KB este pase (`agents/top.md` → **G-L8**): el segundo repo de agente legal más
estrellado, **1.852★**, **declara en su propia `description` que es la captación de una comunidad
de pago**, no tiene fichero de licencia y lleva 8 meses sin commits. No es un caso aislado de un
vertical: el patrón **repo-como-gancho** es independiente de la industria. ⇒ **Consecuencia para
toda la rotación: a partir de este pase, «muchas estrellas» deja de ser una señal de adopción y
pasa a ser una pregunta — *¿por qué tiene estas estrellas?*.** El discriminador barato es leer la
`description` completa buscando llamada a la acción comercial, y el patrón firma es
**estrellas altas + sin licencia + dormido**.

---

## 🆕 PASE 5 (2026-11-21) — cinco tendencias, cuatro de ellas medidas en más de una región

### T-P5-1 — El caudal de activos legales nuevos **se ha secado**, y lo que los pases anteriores medían era otra cosa

Query datada y reproducible: `legal AI created:>2026-09-01 stars:>=40` → **`total_count = 4`**, y al
leer los cuatro **sólo dos son legales**, de los cuales **uno ya estaba en esta KB**. ⇒ **En once
semanas, UN repo legal nuevo cruzó los 40★.**

Esto obliga a separar dos fenómenos que esta KB venía confundiendo:

| | Qué es | Estado medido |
|---|---|---|
| **Caudal de creación** | repos legales **nuevos** con señal | **~1/mes. Seco.** |
| **Deuda de descubrimiento** | repos **preexistentes** que la KB no había encontrado | **Era enorme** (los pases 2 y 3 añadieron 7 filas cada uno, casi todas de repos antiguos) y **se está pagando** |

🔑 **Consecuencia operativa para la rotación entera:** que un pase añada muchas filas **no** indica
un ecosistema en expansión — indica que la KB venía con retraso. Una vez pagada la deuda, **un pase
horario sobre la misma industria no puede producir activos nuevos.** La cadencia útil para
`agents/top.md` y `repos/foundations.md` es **semanal o mensual**; lo que rinde cada hora es
**verificación, corrección y cierre de huecos.**

### T-P5-2 — 🔑 El competidor no es Harvey: es **ChatGPT dentro del despacho**

La herramienta de AI más usada en despachos **de todos los tamaños** sigue siendo la **genérica**
(ChatGPT, Microsoft Copilot): **43–48%** (Clio 2026). En APAC, **94%** usa alguna AI pero sólo
**46%** usa AI legal especializada (LexisNexis, n=1.715, 10 mercados). **La brecha entre esas dos
cifras es el mercado**, y está ocupada hoy por herramientas **sin trazabilidad, sin verificación de
cita y sin registro de auditoría**.

Y se cierra con los otros dos datos del pase: **64%** de los despachos que usan AI declara **efecto
positivo en ingresos** (Clio) **mientras** las sanciones por citas alucinadas se intensifican en
número y severidad, con **descalificación, revocación de *pro hac vice* y traslado al colegio**
(ABA). ⇒ **El valor ya se está capturando con herramientas que no son defendibles.** Ése es el
argumento comercial completo, y no requiere convencer a nadie de que adopte AI.

### T-P5-3 — «Adoption is near universal, governance is not» aparece **en las cuatro regiones a la vez**

Por primera vez esta KB puede documentar el mismo diagnóstico, en el mismo trimestre, con fuentes
independientes por región:

| Región | Formulación medida | Fuente |
|---|---|---|
| **APAC** | el titular literal: *«adoption is near universal, governance is not»* | LexisNexis, n=1.715 |
| **EMEA** | adopción casi universal en UK&I, con **integración y gobernanza responsable** como el problema pendiente | Clio UK&I 2026 |
| **North America** | los 40 despachos de ≥500 abogados usan AI legal, y **no todos tienen política de uso**; *vetting*, formación y gobernanza son lo que **frena** el despliegue | Bloomberg Law |
| **LATAM** | difusión temprana pero acelerando, con marcos regulatorios **en construcción** y obligaciones que llegan por vía **sectorial y judicial** | BID, FPF, IBA |

⇒ **Deja de ser una hipótesis de posicionamiento y pasa a ser un hecho replicado.** La gobernanza
es el cuello de botella en los cuatro mercados simultáneamente, lo que significa que **el mismo
entregable se vende en los cuatro**, cambiando sólo el instrumento normativo que lo justifica
(Art. 50 en la UE, reglas procesales y colegiales en EE. UU., ley coreana en APAC, juez y colegio
en LATAM).

### T-P5-4 — El punto de entrada se desplaza del despacho **al consumidor**

**46% de los consumidores consultaría a una AI antes de contactar a un abogado** (Clio 2026). Es la
cifra con más consecuencias estratégicas del pase: parte de la demanda **ya no entra por el
despacho**. Y es la única tendencia de esta KB cuya base abierta está **madura y permisiva**:
`docassemble` (MIT, 200+ instalaciones, Suffolk LIT Lab) nació precisamente ahí. Ver P3.

### T-P5-5 — La ausencia de e-signature permisiva es **estructural**, no un hueco de búsqueda

Medido sobre los **tres proyectos más grandes** del segmento: DocuSeal **AGPL-3.0** (19.110★),
Documenso **AGPL-3.0** (15.841★), OpenSign **AGPL-3.0 + carve-out** (7.316★); LibreSign AGPL-3.0.
**Cuatro de cuatro copyleft de red.** Con esa unanimidad, la explicación no es casualidad: en firma
electrónica el valor está en la **confianza y el cumplimiento normativo**, y el copyleft de red es
precisamente la licencia que protege a un proveedor SaaS de que le forkeen el producto. ⇒ **Para un
entregable cerrado, esta capa se compra. Para un despliegue interno del cliente, DocuSeal o
Documenso son viables** (AGPL no contamina sin distribución ni servicio a terceros). **Es una
decisión de modelo de negocio, no técnica**, y conviene decírselo al cliente así.

### T-P5-6 — `NOASSERTION` de GitHub **no** significa «sin licencia» (y esta KB lo estaba tratando así)

Dos casos en un solo pase, uno por cada lado de la regla de bytes 932-G1: **Mayan EDMS** (586 B ⇒
puntero **Apache-2.0** genuino) y **OpenSign** (35.051 B ⇒ **AGPL-3.0 compuesta** con carve-out).
**Los dos eran adoptables y los dos los clasifica GitHub como `NOASSERTION`.** El descarte legítimo
no es la clasificación del proveedor, es **la ausencia medida del fichero** (404 en `LICENSE`,
`LICENSE.md`, `LICENSE.txt`, `LICENCE`, `COPYING` × `HEAD`/`main`/`master`). **Aplicar en las 12
industrias: toda fila descartada por `NOASSERTION` sin abrir el fichero debe revisarse.**

---

## 🆕 PASE 6 (2026-11-21) — seis tendencias, y una de ellas invierte quién es el comprador

### T-P6-1 — El turno agéntico dejó de ser pronóstico: **15% ya lo usa**, y la gobernanza no va detrás

Thomson Reuters mide **15% de profesionales legales usando ya AI agéntica**, con **41% de despachos
en AI generativa (desde 28%)**. El dato que lo vuelve urgente no es el 15%, es el que va al lado:
el **8am *2026 Legal Industry Report*** mide **54% de despachos sin ninguna formación en AI** y sólo
**46% con AI de propósito general implantada**, frente a **69% de ejercientes individuales que ya
la usan**. ⇒ **La adopción individual va por delante de la institucional, y la formación va por
detrás de las dos.** Un agente que actúa (no que sugiere) dentro de una organización que no ha
formado a nadie es el perfil de riesgo que las sanciones de 2026 ya están castigando. **Para
Globant: el entregable que se vende aquí no es el agente, es el *gate* + la formación + el
inventario de herramientas aprobadas.**

### T-P6-2 — 🔴 **El tribunal se convierte en comprador**, y compra algo distinto de lo que compra el despacho

Es la novedad estructural del pase. Hasta ahora esta KB mapeaba dos compradores: despacho e
in-house. Aparece un tercero, con presupuesto y mandato propios:

- **Nueva York:** política interina del sistema judicial que **obliga a formación en AI a todos los
  jueces y al personal** y **restringe la AI generativa a herramientas aprobadas**.
- **Indiana, Trial Rule 11 (1-ago-2026):** la firma del escrito **certifica que la autoridad citada
  es auténtica**, con cobertura expresa de los escritos asistidos por AI.

⇒ El poder judicial no compra productividad: compra **lista de herramientas aprobadas, formación y
trazabilidad**. Es un comprador que exige **evaluación y documentación**, no demos — y es
precisamente lo que un benchmark permisivo (`LegalBench`, `legal-agent-workshop`) y un `resolver_cita`
auditable sirven. **Y es un comprador al que la hipótesis «el competidor es ChatGPT» no aplica**:
ahí el genérico está directamente prohibido.

### T-P6-3 — El perímetro de cumplimiento se fragmenta **por debajo del Estado**, en dos continentes a la vez

Dos mediciones independientes del mismo fenómeno:

- **Argentina:** sin ley nacional, la obligación llegó **subnacional y administrativa** — **Santa
  Fe, Decreto 2726/2025** y **Provincia de Buenos Aires, Resolución 4/2025**.
- **EE. UU.:** el mosaico estatal (Colorado — con exigibilidad movida al **30-jun-2026** y alcance
  que **incluye decisiones sobre servicios legales** —, Texas TRAIGA **1-ene-2026**, California
  SB 942) y ahora **el conflicto federal-estatal litigado**: orden ejecutiva instruyendo al DOJ y
  **Artificial Intelligence Litigation Task Force creada el 9-ene-2026**.

⇒ **Consecuencia de arquitectura, no de *compliance*:** la política no puede estar cableada a un
país. Tiene que ser **configuración por jurisdicción, hasta nivel provincial/estatal, con fecha de
entrada en vigor como dato**. Es la generalización del patrón «plantilla por jurisdicción» (T4) de
la capa de contenido a la capa de política. Y en EE. UU. hay que añadir una variable que esta KB no
tenía: **qué norma estatal sobrevivirá al litigio** — Colorado ya se movió una vez.

### T-P6-4 — En Brasil cambió **el ejecutor**, no la ley de AI

**PL 2338/2023 sigue trabado** en la Cámara (aprobado en Senado dic-2024), y eso llevaba a esta KB
a leer Brasil como «regulación pendiente». Falso: **el 25-feb-2026 la ANPD pasó a agencia
reguladora plena**, con más autonomía técnica, administrativa y financiera. ⇒ **El riesgo exigible
hoy en Brasil llega por datos personales (LGPD), con un regulador que acaba de ganar estatuto**, no
por una futura ley de AI. Súmese el eje electoral, que sigue siendo el más rápido y vinculante de
la región (prohibición de que la AI recomiende candidatos o señale preferencia de voto + divulgación
obligatoria de contenido de campaña generado con AI). **Regla general que se confirma por segundo
año: en LATAM, antes de preguntar por la ley de AI, pregúntese quién puede sancionar hoy.**

### T-P6-5 — El precio se desacopla del asiento

Varias previsiones del sector coinciden en que los proveedores de AI legal **abandonan el SaaS por
asiento hacia modelos por uso**. Es coherente con T-P6-1: un agente que ejecuta tareas consume de
forma muy desigual entre usuarios, y el asiento deja de medir valor. ⚠️ **Es una previsión, no una
medición** — se registra como tal. Pero tiene una consecuencia inmediata y poco obvia para un
engagement: **si el cliente va a pagar por uso, la eficiencia de *tokens* del diseño pasa a ser un
requisito contractual**, y eso favorece arquitecturas con recuperación dirigida (MCP de fuente
oficial, que trae el artículo exacto) frente a RAG de contexto ancho.

### T-P6-6 — Europa es la región de **mayor adopción del mundo**, y la brecha genérico/especializado es el mercado

Dos encuestas independientes, y juntas confirman por tercera vez el reencuadre del pase 5:

- **ACC/Everlaw:** **61% de juristas in-house europeos** usan AI — **la tasa más alta del mundo,
  por delante de EE. UU.** Se acabó el supuesto de que la regulación frena la adopción europea.
- **Wolters Kluwer/Legisway:** **56%** de los departamentos legales europeos usan herramientas
  **generales** (ChatGPT y similares); **sólo 14%** ha implantado **AI legal especializada**.

⇒ **La brecha 56/14 en la única región donde el Art. 50 ya es exigible** es la formulación más
limpia del argumento comercial de esta KB: el valor se está capturando **con herramientas no
defendibles**, y ahí no hay que convencer a nadie de adoptar AI. Coincide con APAC (**94% alguna AI
vs 46% especializada**, LexisNexis n=1.715) y con NA (**41% despachos vs 54% sin formación**).
**Tres regiones, tres encuestas, el mismo hueco.** Y el requisito operativo en EMEA lo está
escribiendo el **colegio profesional**, más rápido que el legislador: guía del **CCBE** (oct-2025),
directrices de la **OVB** (Flandes) y la **NOvA** (Países Bajos).

### ⚠️ Discrepancia de fuentes que este pase deja registrada en vez de resolver

Sobre el **Omnibus** del AI Act: un rastreador lo da por promulgado como **Reglamento (UE)
2026/1744** (lo que esta KB publica desde el pase 3), otras fuentes lo describen como **acuerdo
político del 7-may-2026 pendiente de adopción formal y publicación en el DOUE**. El calendario de
esta KB **no cambia** (Art. 50 vigente 2-ago-2026 · Anexo III dic-2027 · Anexo I ago-2028) y es la
tercera corroboración tras gaming y enterprise. **Pero un cliente que lea otra fuente verá otro
calendario**, así que el argumento de venta no debe depender de cuál tiene razón: véndase el
**inventario fechado** (patrón ya adoptado en la KB de gaming), que es correcto en ambos mundos.


## 🆕 Tendencias del pase 7 (2026-11-22)

### T21. El benchmark legal dejó de ser académico y pasó a publicarlo **el vendedor**, en licencia permisiva

El cambio estructural del año en evaluación legal **no ocurrió en la universidad**:

| | Académico | Del vendedor |
|---|---|---|
| Activo | `HazyResearch/legalbench` | `harveyai/harvey-labs` (Harvey LAB) |
| Licencia | **NOASSERTION**, por tarea (30 de 162 NonCommercial) | **MIT a nivel de repositorio** |
| Tareas | 162 | **2.010** (>1.200 al lanzar en may-2026 → 1.749 → 2.010) |
| Qué incluye | dataset | dataset **+ harness + rúbricas + juez + informes** |
| Último commit | 2026-03-30 | **2026-11-12** |

Harvey no publica el banco de pruebas por altruismo: **publicar el estándar de medida es cómo se
define la categoría**. Y el efecto secundario es real y aprovechable — **el harness de evaluación
más completo del sector legal es MIT**, con adaptadores para Anthropic, OpenAI, Google, Meta, xAI y
Mistral, lo que permite a Globant comparar **su** agente contra frontera sobre tareas de M&A, data
room y contratación in-house sin construir nada.

⚖️ **Y el contrapeso, que va en la propuesta y no en una nota al pie:** `LawNext` observó en el
lanzamiento que LAB es *«un benchmark construido por un participante del mercado»*. Las tareas y
las rúbricas codifican **la definición de buen trabajo legal del equipo de Harvey**. La postura de
esta KB es usar **tres** definiciones (`harvey-labs` permisivo, `legalbench` académico filtrado,
`thunlp/CAIL` en chino) y **declarar cuál se usó**, porque en el momento en que un benchmark lo
publica el competidor, *qué se mide* es tan negociable como *cuánto se puntúa*.

### T22. La verificación de cita terminó de migrar de **buena práctica** a **certificación firmada**

El pase 3 registró que el eje regulatorio de EE. UU. giraba de **divulgar** a **verificar**. Este
pase mide el final de ese recorrido, y el salto es cualitativo:

- **Indiana, 1-ago-2026:** la **firma** de un escrito **certifica que la autoridad citada es
  auténtica**, y la regla cubre expresamente los escritos asistidos por AI.
- **Brasil:** sin provimento de la OAB sobre AI generativa a julio de 2026 — y aun así ya se
  sanciona, vía **Estatuto da Advocacia** y **litigância de má-fé**.
- **Nueva York (UCS):** AI generativa limitada a **herramientas aprobadas** + formación obligatoria.

> **La tendencia, formulada para que sirva en las doce industrias:** cuando una tecnología toca una
> profesión regulada, la obligación vinculante **no llega por la ley de la tecnología, llega por el
> deber profesional preexistente** — que ya está vigente, no tiene calendario y no admite cabildeo.
> Las leyes de AI de EE. UU. están en litigio federal; **el deber de certificar lo que firmas, no.**

Consecuencia de producto: la función que vende **no es «nuestro modelo alucina menos»** — es
**«este sistema produce la evidencia que tu firma certifica»**. Es la diferencia entre `casecite` /
`kancelaria-lex` / `opencaselaw` (que **resuelven la cita contra la fuente** y dejan traza) y
cualquier asistente que simplemente escriba mejor.

### T23. Dos pases seguidos con el caudal de repos nuevos seco: la curación venció al descubrimiento

`legal AI created:>2026-08-01 stars:>=25` ⇒ **10 repos en casi cuatro meses**, de los cuales **6 ya
estaban en esta KB**, 2 no son legales y 2 se descartaron por licencia o relevancia. **Cero
incorporaciones netas por descubrimiento.**

Y sin embargo este pase corrigió la licencia del activo del que colgaba toda la capa de evaluación,
midió 6 filas que estaban en `n/d`, cerró el censo de renombrados sobre 93 slugs y añadió el
benchmark más grande del sector. **El valor de un pase horario ya no está en encontrar: está en
verificar lo que se encontró.** Esta es la tercera medición consecutiva que lo dice, y es el
argumento estructural contra repetir industria dentro del mismo día.

### T24. La brecha de gobernanza tiene por fin un par de números comparables

**APAC: 94% usa AI, 58% trabaja bajo una política de AI.** Un 36% de uso descubierto, en la región
con la adopción más rápida y la gobernanza más débil. Combinado con lo que esta KB ya medía —que la
herramienta más usada en despachos de **todos** los tamaños es **genérica** (43–48%)— la tendencia
es una sola y se repite en las cuatro regiones:

> **El valor ya se está capturando con herramientas que no son defendibles.** No hay que convencer
> a nadie de adoptar AI; hay que sustituir una adopción que ya ocurrió y que nadie puede auditar.

---

## 🆕 PASE 8 (2026-11-22) — cinco tendencias, y la primera **corrige una tendencia publicada por esta KB**

### T25. 🔁 «El caudal se ha secado» era una propiedad **del vocabulario**, no del ecosistema

`T-P5-1` se midió y se confirmó tres pases seguidos: `legal AI created:>2026-09-01 stars:>=40` → 4
repos; `created:>2026-08-01 stars:>=25` → 10, con **cero incorporaciones netas**. Medido otra vez
hoy, sigue siendo cierto. **Y sin embargo este pase incorpora tres activos MIT creados en las
últimas 12 semanas** (`billing-lint` 31-ago, `aderant-legal-billing` 6-nov, `billcheck` **19-nov**,
hace tres días).

No hay contradicción: las dos consultas que midieron la sequía llevan dentro dos supuestos que son
del instrumento y no del mundo. **(1) El término `legal`** — un repo que implementa LEDES 1998B no
necesita decirlo, porque el nombre del estándar ya lo dice; filtrar por `legal` mide *si el autor
fue redundante*. **(2) Un umbral de estrellas** — los tres hallazgos tienen **0★**, y en el plano de
ingresos no hay público que estrelle: quien factura horas no navega GitHub.

> **La tendencia correcta, y es más útil que la que sustituye:** *el caudal de activos nuevos se
> concentra en los planos que todavía no se han consultado.* Una serie temporal plana es una
> propiedad del instrumento hasta que se cambia el instrumento. ⇒ **`T-P5-1` queda acotada, no
> retirada:** cierta dentro del plano del producto jurídico, falsa fuera de él. Para las doce
> industrias: **una KB que lleva tres pases midiendo «no hay nada nuevo» está midiendo su propio
> vocabulario.**

### T26. 🔑 La ética de la AI legal es, antes que nada, **una regla de facturación** — y toca el 100% de los expedientes

Siete pases de esta KB leyeron el riesgo ético como un problema de **citas alucinadas**. La opinión
más citada del sector, **ABA Formal Opinion 512**, regula **la minuta**: sólo se factura el tiempo
efectivamente empleado (redactar el prompt y verificar la salida **sí**; el tiempo ahorrado **no**);
una **tarifa plana puede volverse irrazonable** bajo la Regla 1.5 si la AI comprime el trabajo; el
tiempo de **aprender** una herramienta general no se repercute; el **coste de la herramienta**
requiere acuerdo previo. La misma línea en **California**, **Texas Op. 705**, **North Carolina 2024
FEO 1** y **D.C. Op. 388**.

> **El reencuadre:** la superficie de cumplimiento de la AI legal tiene **dos caras, el escrito y la
> factura**, y esta KB sólo había catalogado la primera. La diferencia es de alcance: **la
> verificación de citas sólo muerde donde hay citas** (litigio), mientras que **todo asunto emite
> factura** — transaccional, regulatorio y corporativo incluidos. La factura es **la única superficie
> de cumplimiento que alcanza a todos los expedientes**, y hoy no tiene con qué auditarse.

### T27. 📉 La AI subió las horas registradas y facturadas; **el cobro bajó**

Clio, *Legal Trends Report* del 26-oct-2026: utilización **39% → 42%** (la mayor subida interanual en
11 ediciones), realización **88% → 90%**, **cobro 93% → 92%**. Titular del sector: «récord de horas
facturables». Dato que nadie comentó: **el único tramo del embudo que convierte trabajo en caja se
movió en dirección contraria.**

Y coincide exactamente con el hueco medido: `total_count = 0` para facturación legal permisiva, `0`
para UTBMS, `6` para LEDES. Una factura se recorta o se devuelve por narrativa vaga, *block
billing*, aritmética que no cuadra o códigos inválidos — **los cuatro defectos deterministas**.
⇒ **El argumento comercial no necesita prometer que la AI ahorra tiempo (ya está demostrado y además
genera un problema ético): necesita demostrar que lo facturado se cobra.**

### T28. 🧱 En el plano de ingresos se puede tener **dos de tres** propiedades, nunca las tres

Medido con licencia leída byte a byte: **específico del sector + maduro ⇒ copyleft**
(`deedbox-app` AGPL, `casecentral` GPL, `Litigious` AGPL, módulo Odoo AGPL). **Permisivo + maduro ⇒
genérico** (`killbill` Apache 5.862★, `FOSSBilling` Apache 1.757★ — ninguno sabe qué es un
expediente). **Permisivo + específico ⇒ 0★ y menos de 12 semanas** — o Apache-2.0 muerto en 2016
(`OpenLawOffice`, sin commits desde el 10-abr-2016).

⇒ **Dos planos, dos arquitecturas.** En el producto jurídico hay base permisiva madura y se
**adopta**; en el de ingresos no la hay y se **construye**, poniendo la semántica legal encima de un
espinazo genérico Apache-2.0. Forkear el producto legal AGPL es la opción que **parece** ahorrar
trabajo y es la que cierra la puerta al entregable comercial.

### T29. 📐 **Especificación abierta ≠ implementación disponible**, y la distancia es el trabajo facturable

Los tres estándares del negocio jurídico están publicados y abiertos. Sólo uno tiene software
abierto: **SALI LMSS** (MIT, 92★, >18.000 etiquetas con IRI). **LEDES 1998B** tiene especificación
pública —revisada por última vez en **2014**— y seis repos en todo GitHub. **UTBMS**, el codelist que
lleva cada línea de factura legal, tiene **cero**.

> Esta KB venía midiendo la apertura de **repos**. En esta capa la unidad que decide si un entregable
> es interoperable es el **estándar**, y un estándar puede estar perfectamente publicado y no tener
> con qué ejecutarlo. **Para las doce industrias: inventariar los estándares del sector por separado
> de los repos, y medir la distancia entre ambos.** Esa distancia no es un hueco de la KB: es el
> alcance de un proyecto.

---

## 🆕 Tendencias del pase 9 (2026-11-25)

### 🔑 T30 — LAS TRES REGIONES REGULAN **TRES OBJETOS DISTINTOS**, Y ESO DECIDE CON QUÉ SE ENTRA EN CADA UNA

El hallazgo de inteligencia de mercado más fuerte del pase, y nace de leer las cuatro búsquedas
regionales **juntas** en lugar de por separado. No es que unas regiones regulen más que otras: es que
**regulan cosas diferentes**, y por tanto el mismo producto necesita **una superficie de cumplimiento
distinta en cada una**.

| Región | Objeto regulado | Instrumentos de referencia (2026) | Pregunta que el cliente hace primero | Con qué se entra |
|---|---|---|---|---|
| **North America** | **LA PRUEBA** | `Schulte v. LinkedIn` (jul-2026, AI generativa aceptada para pertinencia final); privilegio del *prompt* litigado; datos de AI **descubribles**; la regla federal de evidencia de máquina **NO avanzó** | *«¿lo aceptará el juez?»* | Plano de la prueba: Bates, *load file*, *legal hold*, docket, deposición |
| **EMEA** | **LA FIRMA Y LA IDENTIDAD** | eIDAS 2.0 + EUDI Wallet (final de 2026, pendiente de actos de ejecución); firma **cualificada** como referencia; **España CGPJ Instrucción 2/2026**: el juez sólo usa lo que le da la administración | *«¿es válido el documento, y puedo yo proveerlo?»* | Conformidad PAdES: `pyHanko` (MIT), `esig/dss` (**de la Comisión Europea**), `autogram-portal` |
| **APAC** | **CASI NADA — y es el problema** | Mayoría en fase de propuesta; **Singapur**: el profesional responde de **todo** su producto de trabajo; Japón centrado en derechos de autor | *«¿cómo demuestro control sobre lo que ya usamos?»* | Gobernanza y auditoría: `judgment-compiler`, verificación de cita |
| **LATAM** | **EL ACTOR** (juez y abogado) | **Brasil**: decisión judicial automatizada = **ALTO RIESGO**; **Edomex `PTSJ/028/2026`** (en vigor 11-nov-2026, con sanciones); **Guía Judicial Iberoamericana** (8 propuestas, jul-2026) | *«¿quién responde si falla?»* | Trazabilidad de intervención humana; patrón `kancelaria-lex` |

> 🔑 **La consecuencia comercial, y es accionable:** un *pitch* único para las cuatro regiones **falla
> en tres**. En Norteamérica se vende **defendibilidad**; en EMEA, **validez y condición de
> proveedor de la administración**; en APAC, **gobernanza sobre una adopción que ya ocurrió**; en
> LATAM, **responsabilidad trazable del actor**. El motor técnico puede ser el mismo; **la promesa,
> no**.

### 🔴 T31 — LA PARADOJA DE APAC: **LA ADOPCIÓN MÁS ALTA Y LA GOBERNANZA MÁS FLOJA**

**94%** de 1.715 profesionales en 10 jurisdicciones APAC usa AI de propósito general, jurídica
especializada o ambas (LexisNexis, 2026). El informe se titula **«adoption is near universal;
governance is not»** — el propio proveedor nombra la brecha. ALITA mide ~90%.

Compárese con Norteamérica (**71–87%** según Clio, creciendo con el tamaño del despacho) y con
Chile, donde **41% de los jueces** declara usar AI «de forma amplia aunque poco visible».

> **Lectura:** el mercado no necesita que lo convenzan de usar AI. **Ya la usa.** Lo que no tiene es
> con qué demostrar que la usa bien. ⇒ **El producto vendible de 2026 no es la capacidad: es la
> evidencia de control.** Esto refuerza `T26` del pase 8 (la factura como única superficie de
> cumplimiento que alcanza al 100% de los expedientes) desde el otro extremo del flujo.

### T32 — EL E-DISCOVERY ES EL USO Nº1 DECLARADO, Y SU FLUJO EN EXPANSIÓN NO TIENE SOFTWARE ABIERTO

Clio sitúa **e-discovery como el primero** de los cinco usos de AI de mayor impacto en el despacho.
Los pronósticos de sector para 2026 nombran, dentro de él, los flujos que más se automatizan:
**revisión de primera pasada, *privilege log*, e investigaciones internas**. Además, el precio de las
herramientas con AI **está cayendo rápido**, lo que convierte la revisión asistida en estándar barato
y no en extra de gama alta.

Y el cruce con lo medido en GitHub este pase es el dato:

| Flujo declarado en expansión | Activo abierto localizable |
|---|---|
| Revisión de primera pasada | 🟡 parcial (`FreeEed` Apache-2.0; lo demás copyleft) |
| **`privilege log`** | 🔴 **NINGUNO** — 902 resultados, cero relevantes; ningún calificador lo recupera |
| Investigaciones internas | 🟡 parcial |

> 🔑 **Si el precio de la herramienta cae y el flujo en expansión no tiene base abierta, el margen se
> va del licenciamiento al *trabajo de integración*** — que es exactamente lo que vende un estudio.
> `T32` es, de las tendencias de esta KB, la que más directamente favorece el modelo de Globant.

### T33 — LA CAPA DE ESTÁNDARES ES DONDE EL OPEN SOURCE LEGAL **SÍ** ES PERMISIVO (y rompe `T28`)

`T28` (pase 8) decía: de **{específico, maduro, permisivo}**, dos. La excepción medida hoy tiene
causa estructural y por eso es regla: **`pyHanko`** las tiene las tres (MIT, 807★, 121 forks, 6 años,
específico del artefacto PAdES), y es un patrón, no un accidente — **una implementación de estándar
se publica permisiva porque su valor es la interoperabilidad**, mientras quien construye el flujo
completo del despacho quiere capturarlo y elige AGPL.

Confirmado en cuatro casos y dos pases: `pyHanko`/PAdES, `esig/dss`/listas de confianza UE,
`loadfile-tool`/Concordance DAT, `billcheck`/LEDES 1998B. **⇒ Adoptar el estándar, construir el
flujo.** Y el corolario negativo: en el plano de *plataforma* de la prueba **las cinco opciones
abiertas son copyleft** (`doc_redaction`, `pii-gui`, `raiopdf`, `legion-pdf`, `autogram-portal`);
forkear una parece ahorrar seis meses y convierte el entregable en software libre obligatorio.

### ⚠️ T34 — NOTA DE MÉTODO SOBRE ESTE FICHERO Y SOBRE `intel/market.md`

Dos defectos de **vocabulario cerrado de región** detectados y corregidos en este pase, ambos del
tipo que el brief prohíbe expresamente:

1. **Heredado:** `intel/market.md` tenía un `###` titulado *«🆕 PASE 4 — Brasil: …»* **al mismo nivel
   que las cuatro regiones**, es decir un **quinto *bucket* de región** llamado «PASE 4 — Brasil».
   Demotado a `####` bajo LATAM.
2. **Propio, y cometido hoy:** al insertar el bloque LATAM de este pase introduje **dos `###` más**
   (*HUECO INFORMADO* y *error de método*) al nivel de región. Detectados por el mismo control
   inmediatamente después de escribir, y demotados.

> 🔑 **La lección es la del segundo, no la del primero:** el control que encuentra el defecto
> heredado **debe volver a ejecutarse después de escribir**, porque el propio acto de escribir lo
> reintroduce. Es idéntico al caso del pase 6, donde documentar el bug de la barra vertical en una
> celda **reprodujo el bug**. **Regla: todo control estructural se ejecuta DOS veces — antes de
> editar y después de editar.** Recuento final de este pase: `## Opportunities by region` contiene
> **exactamente 4 `###`**, uno por región del vocabulario cerrado.

---

## 🆕 Tendencias del pase 10 (2026-11-25) — la norma como dato

### 🆕 18. **La norma misma es el cuarto plano, y el patrón ya es del método, no de la industria**

Cuatro pases consecutivos han encontrado una capa entera de la industria legal invisible para esta
KB, y en los cuatro casos **el activo existía y lo que faltaba era la palabra**:

| Pase | Plano | Vocabulario que lo abrió | Activos nuevos |
|---|---|---|---|
| 7 | Producto jurídico | contrato, cita, cláusula | — (saturado) |
| 8 | **La factura** | `LEDES`, `UTBMS`, `trust account`, `docketing` | 6 |
| 9 | **La prueba** | `Bates`, `load file`, `PAdES`, `legal hold` | 9 |
| **10** | **La norma** | `Akoma Ntoso`, `ELI`, `CELLAR`, `urn:lex`, `DOF` | **31** |

El pase 10 es el de mayor rendimiento de los cuatro, y el censo de entrada era el más vacío
(9 términos, 0 ocurrencias). ⇒ **La tendencia ya no es «hay un plano que falta»: es que el
rendimiento de un pase está determinado por el vocabulario de entrada, y el vocabulario se puede
auditar antes de consultar nada** (`P36` censo + `P23` cobertura). Para las otras once industrias:
**el plano de la norma es universal** —toda industria regulada tiene un texto que la obliga— y el
censo de 9 términos cuesta una llamada.

### 🆕 19. La licencia de un activo legal se predice **desde quién lo publica**, no desde qué capa ocupa

Es la primera regla de esta KB que **predice** la licencia en vez de constatarla, y sustituye a `T28`
(pase 8) y `T29` (pase 9), que eran la misma regla mal enunciada:

| De qué vive el publicador | Licencia elegida | Casos medidos |
|---|---|---|
| **Opera un servicio** sobre ese código | Copyleft (GPL/LGPL/AGPL) | Laws.Africa (`indigo`, `cobalt`, `bluebell`), OpenFisca, PolicyEngine |
| **Investigación** — busca adopción de la técnica | **Permisiva** | **Catala** (Apache-2.0, 2.453★, INRIA), `cellar-extractor` (Maastricht) |
| **Bien público cívico** | **La más permisiva posible** | `unitedstates/congress`, `openstates/people` (**CC0**) |
| **Organismo de estandarización** | Creative Commons (es documento) | OASIS LegalDocML (**CC-BY-2.0**) |
| **Estado publicando su propio corpus** | CC-BY | Senado italiano |

⇒ **Operativamente:** ante un activo legal desconocido, mirar **la organización propietaria antes
que el README**. Predice la licencia mejor que la madurez, las estrellas o la capa técnica.
`CatalaLang/catala` tiene las tres propiedades que `T28` declaraba incompatibles —específico, maduro
y permisivo— **porque es investigación**. Detalle en `repos/trending.md` (`T33`).

### 🆕 20. **El dato legislativo se publica más permisivo que el código que lo procesa**

Tres casos independientes en una sola capa: `openstates` publica el scraper en **GPL-3.0** y las
personas en **CC0**; `unitedstates/congress` en **CC0**; el Senado italiano su Akoma Ntoso en
**CC-BY-4.0**. ⇒ **El corpus normativo abierto es adoptable aunque su tooling no lo sea**, y es
la inversión exacta del «grant partido código/corpus» del pase 3 (código permisivo, corpus
CC-BY-NC-ND). **Consecuencia práctica: las dos mitades se leen siempre por separado, en los dos
sentidos** — nunca se hereda la licencia de una a la otra.

### 🆕 21. El fin de la ventana de gracia europea **no alcanza a quien el sector cree**

El 2026-12-02 cierra **sólo** el Art. 50(2) (marcado legible por máquina) y **sólo** para sistemas
generativos **ya en el mercado antes del 2026-08-02** (nuevo Art. 111(4), Reglamento (UE)
2026/1744). El Art. 50(1) —divulgar que se habla con una AI— **rige para todos desde el
2026-08-02**, y cualquier sistema lanzado después de agosto **debe marcar desde su lanzamiento**.
⇒ **El titular «llega el 2 de diciembre» es falso para la mayoría: o ya les obligaba, o nunca
tuvieron prórroga.** El mensaje correcto es un diagnóstico de dos preguntas (¿cuándo se lanzó?,
¿genera contenido sintético?), no una cuenta atrás.

### 🆕 22. La **fuente primaria citable** dejó de ser el cuello de botella en tres regiones

Lo que esta KB midió durante nueve pases como «el problema nº1 del sector» —la cita verificable—
tiene ya infraestructura abierta, gratuita y **sin API key** en tres de las cuatro regiones:
**UE** (SPARQL de la Oficina de Publicaciones, con **CELEX + ECLI en cada respuesta**), **EE. UU.**
(`openstates` + `unitedstates/congress` en CC0, 522 y 228 forks), **LATAM** (DOF, InfoLeg, LeyChile,
LexML, Boletín Oficial — 7 de 8 activos **MIT**). ⇒ **El diferenciador se desplaza de "tener acceso
a la fuente" a "demostrar que la respuesta se derivó de ella"**, que es trazabilidad y es
arquitectura — coherente con la tendencia 6 y con `P10`. En **APAC** sigue incompleto: Australia
(`lex-au`, MIT) y Nueva Zelanda (`openfisca-aotearoa`) sí; el resto, no medido.

## 🆕 Tendencias del pase 11 (2026-11-25) — el plano acústico, y una de ellas **acota una regla propia de esta KB**

### `T-P11-1` — La exclusión de licencia de los modelos de voz es **geográfica**, no por componente

Primera vez en once pases que esta KB mide una concesión **partida por idioma**.
`moonshine-ai/moonshine` (11.598★, `NOASSERTION`, `LICENSE` de **14.180 B**) libera el código y los
modelos *streaming* bajo MIT, y deja bajo licencia **no comercial por encima de USD 1.000.000 de
facturación anual** los modelos heredados no-streaming de **español (Base), árabe, japonés, coreano,
mandarín, ucraniano y vietnamita**. El inglés queda MIT.

**Consecuencia:** *el mismo repositorio es permisivo en Norteamérica y no utilizable en LATAM,
España, Japón o Corea.* Una auditoría que mire el repo y no **el idioma del despliegue** no lo
detecta. **Generalizable a las doce industrias:** donde hay pesos de modelo por idioma o por región
(voz, traducción, OCR), la unidad de auditoría de licencia **no es el repo: es el artefacto que se
carga en producción**. Receta `P44`.

### `T-P11-2` — Nadie vende **exactitud certificada**, y el instrumental está completo y permisivo

El tribunal no necesita una transcripción *buena*: necesita una **medida**. Permisivo, vivo y
verificado hoy: `revdotcom/fstalign` (Apache-2.0, 170★), `jitsi/jiwer` (Apache-2.0, 947★),
`pyannote/pyannote-metrics` (MIT, 260★), `nryant/dscore` (BSD-2, 273★) — WER palabra a palabra y
**DER por locutor** contra referencia humana. **Ningún proveedor del sector publica su WER sobre
audio judicial.** Eco literal del hallazgo de la KB de gaming («nadie vende determinismo como
servicio»): **segunda industria en que la capa de medición es un hueco de mercado y no un hueco
técnico.**

### `T-P11-3` — APAC **ya desplegó** lo que Occidente está regulando (inversión del patrón de diez pases)

`TERES` en el Tribunal Supremo de India (en vivo, desde 2023, y declaraciones de testigos en
distrito), `Adalat AI` en Kerala, `iCTS` en Singapur, *Smart Courts* en China. Y la regla de
gobernanza más clara del plano la escribe un tribunal supremo, no un regulador: transcripción
admitida **si «los resultados se revisen y verifiquen manualmente»**. ⚠️ Con dos salvedades
publicadas: el «−30% de duración de juicio» chino lo matiza su propia fuente, y la página de
transcripciones del Supremo indio devolvía **«No records found»** el 2026-11-03.

### `T-P11-4` — La **soberanía del audio** ya separa a dos judicaturas de la misma región

No es prospectiva: **Chile** corre `JUSTA` sobre modelos de OpenAI (el audio sale) y **Argentina**
transcribe audiencias **en servidores propios desde el 28 de octubre** (el audio no sale). Mismo
problema, misma región, mismo año, decisión opuesta sobre material privilegiado. **La pregunta de
compra de todo el plano se reduce a dónde se ejecuta el modelo**, y ahí el stack MIT/Apache gana por
construcción.

### `T-P11-5` — 🔴 **ACOTA `T-P5-1`** («el caudal de activos nuevos se ha secado»), por segunda vez y por la misma causa

El pase 8 ya acotó esta tendencia midiendo el plano de la factura. **Hoy vuelve a fallar en el plano
acústico, y el mecanismo es idéntico:** `whisper.cpp`, `NVIDIA-NeMo/Speech` y `speaches` tienen
commits **de hoy**; `faster-whisper`, `sherpa-onnx`, `pyannote-audio`, `ctc-forced-aligner` y
`whisper-asr-webservice`, **de los últimos cuatro días**. El caudal no está seco: **la KB lo medía
con el vocabulario del producto jurídico**, y la infraestructura que ese producto necesita se publica
bajo palabras que no eran jurídicas (`whisper`, `diarization`, `WER`, `forced alignment`).

> **`T-P5-1` queda ACOTADA POR SEGUNDA VEZ, y la regla se eleva de categoría.** Pase 8:
> *«una KB que lleva tres pases midiendo "no hay nada nuevo" está midiendo su propio vocabulario».*
> Pase 11: **dos confirmaciones independientes en planos distintos la convierten en método, no en
> observación.** Antes de declarar sequía hay que **nombrar el plano** y censar su vocabulario
> (`P35`). Cinco planos, cinco aciertos: factura, prueba, norma, acústico — y en los cuatro el censo
> previo dio **cero** en la mayoría de las sondas.

### `T-P11-6` — El artefacto certificable **no tiene especificación abierta**, y ahí está el producto

Ampliación de `T29`. La cita de deposición es **`página:línea`** con página a **25 líneas** y
numeración consecutiva exigida por regla procesal; los formatos de intercambio (`PTX` de
*E-Transcript*, `LEF` de LiveNote, el `ASCII` *Page Image* de los sistemas CAT) son **propietarios**;
y las implementaciones permisivas medidas son **cero**. ⇒ El stack ASR entrega *texto con
timestamps*; el litigio consume *texto paginado y citable*. **Ese salto es código a escribir, es
pequeño y es determinista** — el hueco de producto mejor delimitado de los once pases.

### Corrección de método del pase (hipótesis propia descartada **antes** de publicarse)

Tres repos dieron `HTTP 422` en `search/repositories` con `ls-remote` y `raw` correctos. Se formuló
que el índice de búsqueda de GitHub tenía un **punto ciego** que podía reportar como inexistente un
repo público y vivo. **Se midió y es falso:** los tres eran renombrados o mudados
(`microsoft/presidio` → `data-privacy-stack/presidio`, ya registrado por el pase 9 de esta propia KB;
`NVIDIA/NeMo` → `NVIDIA-NeMo/Speech`, monorepo partido por dominios) más **una inexistencia real**
(`alphacep/vosk-models`, conjetura propia). **`T95` se confirma.** Refinamiento genuino:
`<nombre> in:name org:<dueño-antiguo>` **falla por diseño** cuando el repo ha salido de la
organización, que es justo el caso en que se necesita. **La KB consultada es un canal de resolución
de renombrados** — `presidio` estaba ya resuelto en `repos/foundations.md` desde el pase 9.

## 🆕 Tendencias del pase 12 (2026-11-25) — el plano de la propiedad industrial

### G. La oficina de patentes se convirtió en usuaria de AI antes que el despacho, y las cuatro grandes lo publicaron

El patrón de los once pases anteriores era: el regulador escribe reglas, el despacho adopta, la
oficina observa. En PI está **invertido** — quien usa AI en producción es la propia oficina:

- **EPO**: las **Guidelines for Examination 2026**, en vigor desde el **2026-04-01**, traen la
  **primera sección dedicada al uso de herramientas de AI en el procedimiento** (Sección 5 del
  Prólogo), con dos afirmaciones simétricas: las partes son **responsables del contenido** de la
  solicitud *con independencia de que se haya preparado con AI*, y **la propia EPO podrá usar AI**
  para mejorar la calidad y eficiencia de su trabajo. Además **se suprime la búsqueda acelerada
  PACE**. La EPO opera `ANSERA` en examen.
- **USPTO**: pilotos de examen (`ASAP!`) y, a principios de **abril de 2026**, una herramienta de
  **búsqueda de marcas por imagen**.
- **CNIPA**: sistema de examen y búsqueda inteligente **desde enero de 2023** (documento WIPO
  `SCP/37/6`, 2025-09-04), y el **15.º Plan Quinquenal (2026–2030)** instituye un mecanismo de
  gestión de examen **«AI+»** e investiga **informes de búsqueda previa** para solicitudes de
  invención.
- **JPO**: el *AI Action Plan* de 2022 es una hoja de ruta a **cuatro años, hasta 2026**, para
  llevar la AI al núcleo del examen; la revisión del manual de examen de **marzo de 2026** añadió
  casos de AI generativa.
- **KIPO**: integra AI en examen y recursos desde principios de 2023 y en **diciembre de 2023**
  construyó un modelo de lenguaje propio especializado en documento de patente.

⚠️ Fuentes: las de EPO/CNIPA/KIPO se apoyan en la propia EPO y en el documento de WIPO; las de JPO y
la reunión de jefes de las IP5 (Tokio, **2026-06-12**) provienen de comentario de parte y **no se han
verificado contra fuente primaria**. Se publican marcadas.

**Consecuencia comercial:** el argumento de venta en PI no es «la AI acelera la redacción» —eso ya lo
acepta la oficina—, es **que el expediente aguante el escrutinio de una oficina que también usa AI**.

### H. La inventoría cerró como cuestión jurídica y se abrió como requisito de producto

El eje se cerró en las cuatro regiones y en la misma dirección: **solo una persona natural puede ser
inventora**. La **guía revisada del USPTO del 2025-11-28** retiró la de febrero de 2024 y devuelve el
análisis a la **concepción** tradicional: la AI es una herramienta, no una contribuyente, y no se
aplica un estándar distinto de elegibilidad por haberla usado. La línea `DABUS` quedó igual en EE.
UU., Reino Unido, Alemania y la EPO; las oficinas de LATAM exigen lo mismo.

Y aquí está la parte de producto, que nadie está vendiendo: si la inventoría depende de la
**concepción humana** y la redacción se hace con AI, lo que el expediente necesita es **el rastro de
qué aportó la persona y qué aportó la herramienta** — por reivindicación, con fecha. Es
**exactamente el mismo artefacto** que el campo de herramienta por entrada de tiempo que el pase 8
derivó de la ABA 512 y del rastro documental del EU AI Act. **Tercera construcción distinta que pide
el mismo registro**, y eso ya no es coincidencia: es el entregable transversal de esta KB.

⚠️ Todo este apartado procede de comentario de despachos. La fuente primaria es la notificación del
*Federal Register* del **2025-11-28** y conviene citarla directamente en cualquier propuesta.

### I. El estándar obligatorio no produce código abierto — ahora con la regla invertida

Ver `agents/trending.md` `T-P12-2`. **UTBMS = 0** implementaciones (pase 8), **ST.96 = 0**, **ST.26 =
1 y de 0★** (hoy). Tres estándares obligatorios o cuasi-obligatorios, cero o una implementación
abierta. La hipótesis estructural que queda escrita para refutarla en otra industria: *un estándar
obligatorio crea proveedores que venden cumplimiento y la implementación nace dentro de ellos; un
estándar opcional solo sobrevive si es abierto.* **Medir en las otras once: HL7/FHIR, ISO 20022,
EDIFACT/GS1, IEC 61850, OpenTravel/NDC.**

### J. El vocabulario del sector colisiona con el del hardware, y es la causa medible de once pases de ceguera

`IP` → direcciones de red. `ST.96` → pantallas OLED de 0,96 pulgadas. `LEDES` → la familia LED.
Tres colisiones medidas, siempre con el sentido jurídico en el lado pequeño del token, con cuatro
órdenes de magnitud de diferencia. **No es un problema de buscador: es que el sector legal nombra
sus cosas con siglas que la ingeniería ya había ocupado.** La consulta que funciona nunca contiene la
sigla; contiene el sustantivo del artefacto. Y el caso nuevo que `P31` no cubría: **un estándar con
punto en el nombre (`ST.96`, `ST.26`) no es consultable por su nombre en ningún motor.**

---

## 🆕 Tendencias del pase 13 (2026-11-25) — el plano de la admisión del cliente

### A. La divergencia regulatoria dejó de ser de calendario y pasó a ser de **signo**

Doce pases describieron la divergencia regulatoria como un problema de fechas: la UE antes, EE.UU.
después, APAC a su ritmo. **En el plano de la titularidad real eso ya no describe los hechos.**

| Región | Dirección | Hecho fechado |
|---|---|---|
| **EE.UU.** | ⬇️ **Retrocede** | FinCEN **elimina permanentemente** el reporte de titularidad real de sociedades nacionales (regla final 11-ago-2026, en vigor 14-ago-2026) **y borra de la base los datos ya declarados por personas estadounidenses** |
| **UE** | ⬆️ Avanza | AMLR (UE) 2024/1624 aplicable **10-jul-2027**; abogados y notarios sujetos obligados; formatos ya fijados por el Reglamento de Ejecución (UE) 2026/2354 |
| **Reino Unido** | ⬆️ Ya ejecuta | SRA: **£2,6 M** de multas en el ejercicio cerrado en abril de 2026; casos de sanciones **triplicados** |
| **Australia** | ⬆️ **Ya en vigor** | Tranche 2: abogados son entidades declarantes ante AUSTRAC desde **1-jul-2026** |
| **LATAM** | ⬆️ Avanza | Guatemala **Decreto 15-2026** (2-jun-2026) incluye a abogados y notarios; GAFI R.23 vía GAFILAT |

La consecuencia práctica no es «hay que seguir varios calendarios», es **«el mismo dato es
obligatorio en una jurisdicción e inexistente en otra»**. Un producto que asuma la existencia de un
registro público de titularidad real **funciona en Europa y no funciona en Estados Unidos**, y
desde agosto de 2026 funciona *menos* que antes. **La configuración por jurisdicción deja de ser
una función y pasa a ser la arquitectura.**

### B. El cumplimiento AML del despacho es **documental en dos tercios**, y eso es medible

El dato que lo sostiene es del supervisor, no de un proveedor: en la SRA británica, los fallos de
**políticas, controles y procedimientos (PCP)** están presentes en el **67% de las multas**. No se
multa principalmente por haber blanqueado: **se multa por no poder demostrar el procedimiento.**

Es la misma estructura que el pase 8 encontró en la factura (narrativa vaga, *block billing*,
aritmética que no cuadra, códigos UTBMS inválidos = **defectos deterministas**) y confirma la regla
de arquitectura **«models read, rules decide»** en un segundo plano independiente:

- reglas deterministas donde el defecto es verificable (lista, umbral, fecha de actualización,
  campo ausente, porcentaje que no suma);
- modelo sólo donde cabe juicio (¿esta estructura societaria es artificiosa?), **siempre citando** y
  **siempre como propuesta** que una persona acepta.

**Dos planos, dos industrias de origen distintas, misma conclusión.** Esto ya no es una hipótesis de
esta KB: es un resultado replicado.

### C. `T34` — **el bloqueo comercial se mudó del código al corpus**

Trece pases midiendo licencias de **código**. Este plano trae el primer caso donde **todo el código
es MIT y el obstáculo es el dato**: la pila de OpenSanctions (10 repos, 9 vivos, todos MIT) con
datos **CC-BY-NC** cuyo uso comercial exige licencia de pago y token, **y cuya definición de
«comercial» incluye cribar a tus propios clientes aunque no haya ingresos**.

Ningún campo `license` de ninguna API refleja esto. El pase 5 ya había encontrado el *grant partido
código/corpus* en la industria legal; **aquí el patrón reaparece fuera de lo jurídico, lo que lo
convierte en transversal**: en cualquier industria donde el valor esté en un corpus mantenido
—sanciones, jurisprudencia, patentes, precios, mapas— **la licencia del software es la pregunta
fácil y la equivocada**.

**Regla operativa**: en la ficha de cada activo, licencia de **código** y licencia de **datos** son
**dos campos distintos**. Si sólo hay uno, está sin medir.

### D. `T35` — la señal social envejece al revés: **el repo más estrellado puede ser el jubilado**

`opensanctions/fingerprints` **149★** y *UNMAINTAINED* declarado desde mayo de 2025;
`opensanctions/rigour` **74★** y es su sucesora. Las estrellas no migran: el repo nuevo arranca en
cero y el viejo conserva el acumulado de toda su vida útil. Un barrido ordenado por estrellas
**corona sistemáticamente a la librería reemplazada**, y el filtro de dormancia no la salva porque
sigue recibiendo commits de mantenimiento.

Esto acota una tendencia propia que esta KB arrastra desde el pase 5 (**T-P5-1**, «el caudal de
activos nuevos se ha secado»): parte de esa sequía era **el instrumento**, no el terreno. Ordenar
por estrellas mide **antigüedad acumulada**, no vigencia.

### E. La admisión es el **primer** punto del expediente, y por eso es el mejor punto de entrada

Lectura conjunta con el pase 8, que encontró la factura:

- La **factura** es la única superficie de cumplimiento que alcanza al 100% de los expedientes… **al
  final**.
- La **admisión** los alcanza al **principio**, y además decide si el expediente debe existir.

Un error en la factura se corrige con un ajuste. Un error en la admisión —aceptar al cliente
equivocado, no detectar el conflicto, no documentar el programa antes del primer servicio
designado— **no se corrige: se declara**. En Australia el art. 26P exige el programa **antes** de
prestar el servicio; en la SRA, dos de cada tres multas son documentales.

**Es el punto del ciclo de vida del expediente con el mayor cociente entre riesgo y esfuerzo de
ingeniería**, y es donde no hay producto permisivo vivo: los dos orquestadores más estrellados del
plano (`ballerine`, 2.455★; `openownership/register`) **están archivados los dos**.

### F. Lo que NO cambió, y conviene dejar de reverificar

- Calendario post-Omnibus del EU AI Act: **sexta** corroboración. Estable. No se revisa más.
- Comoditización por arriba (los cuatro laboratorios con vertical legal): sin novedad este pase.
- Adopción: Clio 2026 sitúa el uso entre **71% y 87%** según segmento, con herramientas genéricas
  (ChatGPT, Copilot) todavía en cabeza al **43-48%**, y proyecta utilización del **42%**. Coherente
  con lo publicado en los pases 7 y 8; **se registra sin reabrir el análisis**.
- Un dato nuevo de Clio que sí encaja en este plano: **46% de los consumidores consultaría a una AI
  antes de contactar con un abogado.** La admisión no empieza en el despacho; empieza antes.

## 🆕 Tendencias del pase 15 (2026-11-28) — el plano del registro, y **el calendario europeo que esta KB tenía marcado como «en conflicto» se resuelve por corroboración cruzada**

### 🔴 T40 — La licencia se degrada a medida que la capa se vuelve jurídica

La tendencia estructural del pase, medida en tres bandas del **mismo** plano (detalle y cifras en
`repos/foundations.md`):

| Capa | Licencia encontrada | Estado |
|---|---|---|
| Geometría y precio del inmueble | **MIT / Apache-2.0**, publicado por el Estado | vivo, commits esta semana |
| Derechos y tenencia | **AGPL-3.0** o **sin licencia** | dormido desde 2020 / sin permiso |
| Acto jurídico (escritura, título, fe pública) | **nada permisivo** | inexistente |

**Y la causa está medida, no supuesta:** el 8 % de expedientes que la AI no pudo completar en el
estudio de DataTrace falló por **ausencia de *title plant***, no por el modelo. El dato que decide
la capa jurídica **nunca fue público**. ⇒ **La escasez de licencias permisivas sigue al cercado del
dato, no a la falta de interés de los desarrolladores.** Es una tendencia con consecuencia
comercial directa: en las capas jurídicas profundas **no habrá base open source que adoptar**, y
cotizarlas como «construir sobre open source» es un error de alcance.

Esto es la **tercera** aparición en la flota de la misma forma —*cuanto más cerca de una obligación
o de un acto jurídico, peor la licencia*— después de los planos de mandato regulatorio medidos en
automoción. Deja de ser anécdota y pasa a ser **criterio de estimación**.

### 🟣 T41 — Cuando la plataforma es AGPL, hay que sondear la organización

Esta KB sostenía correctamente que `courtlistener` es **AGPL-3.0** y bloqueante para SaaS cerrado, y
**de ahí se había inferido, sin medirlo, que el Free Law Project entero lo estaba.** Medido hoy:
`juriscraper` (667★), `eyecite` (305★), `reporters-db` (143★) y `courts-db` (119★) son
**BSD-2-Clause**, y las cuatro tienen commit en los últimos nueve días.

⇒ **Producto y componentes se licencian por separado.** Una organización no tiene «una licencia».
La inferencia «su producto estrella es AGPL ⇒ no puedo usar nada de ellos» es el mismo error de
nivel que «el nombre de la categoría no aparece ⇒ el plano está vacío». **Regla operativa: ante una
plataforma copyleft que interesa, enumerar su organización antes de descartarla.**

### 🟢 T42 — El calendario del AI Act europeo: se resuelve el conflicto, **sin fuente primaria y diciéndolo**

El pase 14 dejó anotado *«EU AI Act calendario EN CONFLICTO (Reg 2026/1744 retrasa Anexo III a
2027-12-02) — verificar en EUR-Lex»*. Estado hoy:

| Hito | Fecha | Confianza |
|---|---|---|
| **Digital Omnibus on AI = Reglamento (UE) 2026/1744** | firmado **8-jul-2026**, **DOUE 24-jul-2026**, en vigor **27-jul-2026** | corroborado por múltiples fuentes secundarias **+ coincide con la medición independiente de otra KB de esta flota** |
| **Art. 50 (transparencia)** | aplica desde **2-ago-2026** y **NO se aplazó** | corroborado |
| **Anexo III** (alto riesgo autónomo) | **2-dic-2027** (desde 2-ago-2026) | corroborado |
| **Anexo I** (alto riesgo empotrado en producto regulado) | **2-ago-2028** | corroborado |
| *Sandboxes* nacionales | **2-ago-2027** | corroborado |
| Nuevas prohibiciones + periodo de gracia de marcado | **2-dic-2026** | **una sola fuente — no adoptar** |

⚠️ **Límite de verificación declarado, no escondido:** **`eur-lex.europa.eu` está fuera de los
dominios de red permitidos en esta sesión** (falla la resolución DNS; también falló `oecd.ai`). Se
intentó una vez y se dejó de sondear, según política. Por tanto **estas fechas son
*corroboradas*, no *primarias*.** Lo que sube la confianza por encima de «comentario de blog» es que
**una KB distinta de esta flota, en otra industria y en otro pase, midió las mismas fechas por su
cuenta**. La corroboración cruzada no sustituye al DOUE: **antes de meter estas fechas en una
propuesta firmada, hay que leer EUR-Lex.**

⇒ Lectura comercial estable: **los requisitos no cambiaron, sólo las fechas de exigibilidad.** Se
sigue vendiendo *scoping* contra **deberes**, no contra fechas.

### 🔵 T43 — La aceptación sólo se puede citar en dos idiomas distintos del inglés

Medido: los únicos benchmarks jurídicos permisivos fuera del inglés son **chinos** (`LawBench`
Apache-2.0 462★; `LeCaRD` MIT 171★; `LeCaRDv2` MIT 110★) y **francés de Bélgica** (`bsard` MIT 43★),
y **los cuatro están dormidos entre 2023 y 2024**. El multilingüe europeo (`lex-glue`, 276★)
**no tiene fichero de licencia** —confirmado hoy por segundo canal, seis nombres de fichero—. En
**español y portugués no existe nada institucional**: 12 repos en tres consultas, ninguno por
encima de **5★**.

⇒ Dos consecuencias opuestas y las dos facturables: donde hay benchmark con licencia, **el agente se
compromete a un número publicado**; donde no lo hay (toda LATAM, toda Iberia), **el conjunto de
aceptación es el primer entregable del proyecto** y hay que cotizarlo como tal en lugar de prometer
una calidad que nadie puede medir.

### 📌 Señales de adopción y gobernanza registradas este pase

- **Wolters Kluwer, *Future Ready Lawyer* 2026**: **más del 90 %** de los profesionales jurídicos
  usa **al menos una herramienta de AI a diario**; el debate se desplaza a **cómo escalar**.
- **LexisNexis, encuesta APAC 2026**: **1.715 profesionales** en **10 jurisdicciones**, **94 %** usa
  AI generalista, legal especializada o ambas. Titular propio: **«la adopción es casi universal; la
  gobernanza no»**. ⚠️ Muestra extraída de clientes y prospectos del propio proveedor.
- **Thomson Reuters**: la **AI agéntica sigue la misma curva de crecimiento** que la generativa en
  legal, pero con **problemas de supervisión propios**; el mismo informe plantea abiertamente el
  riesgo de **burbuja**.
- **Dentons (Norteamérica)**: las organizaciones aplican la gobernanza de AI **de forma selectiva** y
  **muy pocas** tienen un sistema de gestión **integrado y auditable**; huecos concretos en **uso de
  datos de terceros, asignación de responsabilidad y titularidad de la PI**.
- **Everlaw**: el *e-discovery* debe empezar a tratar el **contenido generado por AI como un tipo de
  dato más**, lo que amplía el plano de la prueba que esta KB ya sostiene.
- **Reparto NA**: una recopilación secundaria sitúa a Norteamérica en **>46 %** del ingreso global de
  AI legal (2024). **Se cita la dirección, no la cifra** — coherente con el criterio de este fichero
  ante un rango publicado de 1,83 B a 12,49 B para el mismo año.

---

## 🆕 Tendencias del pase 16 (2026-11-29) — el plano de la libertad

### 🆕 23. La primera capa de esta KB donde **la ley y la licencia empujan al mismo lado**

En catorce planos anteriores el patrón era constante: la norma exigía algo y la oferta abierta no
llegaba, o la oferta existía y la norma la persiguía. **En el plano penal coinciden.** Lo que la ley
prohíbe —predecir que una persona cometerá un delito— es también lo que **no tiene licencia ni
estrellas**: 15 repos hallados con dos consultas, **14 sin fichero de licencia**, techo de 10★. Y lo
que la ley **obliga** —California § 741, decisión de acusación sobre expediente redactado— es
**MIT** y está listo para nube gubernamental.

**Consecuencia para un estudio:** en este plano **no hay que elegir entre lo construible y lo
lícito**. Es la excepción, y conviene decirlo porque invierte el reflejo adquirido en los planos de
contratación y de datos del jugador, donde lo construible era precisamente lo perseguido.

### 🆕 24. **El escalón prohibido es el que nadie cita**, y es el que ya está en vigor

El Ómnibus Digital movió el **anexo III a 2027-12-02** y generó un relato —«hay dos años»— que en
materia penal es **falso**: el **art. 5** rige desde el **2-feb-2025** con techo de **35 M € / 7 %**,
y **no se retrasó**. El sesgo es medible en el propio corpus de esta KB: **«anexo III» 24 veces,
«alto riesgo» 44, «AI Act» 57, «artículo 5» cero.** El mercado del asesoramiento se ha organizado
alrededor del calendario de lo **retrasado** y ha dejado sin cubrir lo **vigente**.

**Y se repite en dos regiones:** Perú prohíbe la predicción de delitos «sin base objetiva» desde el
**22-ene-2026**. La prohibición es **el escalón más barato de verificar y el menos vendido**.

### 🆕 25. Lo que decide sobre la persona es cerrado; lo que la defiende es abierto

Inventario del plano, sin excepciones encontradas:

- **Cerrado:** COMPAS (Equivant), STRmix (genotipado probabilístico, dominante en laboratorios de
  EE. UU.), JusticeText (~65 defensorías), Axon Draft One, el sistema 206 chino, SISDEPEN, SISTAC,
  CODIS, NIBIN.
- **Abierto y permisivo:** redacción racial (`comppolicylab/*`, MIT), cancelación de antecedentes
  (`recordexpungPDX` MIT, `expunge-vt` Apache-2.0), recordatorio de audiencia (MIT).
- **Abierto y copyleft:** datos correccionales (Recidiviz GPL-3.0), supervisión policial
  (OpenOversight GPL-3.0), jurisprudencia (CourtListener AGPL-3.0).
- **Publicado sin conceder:** la base probatoria entera — 7 repos, **1.059 estrellas, 0 licencias**.

**La asimetría tiene una consecuencia que no es ideológica sino contractual:** para auditar un
sistema penal algorítmico hay que **reconstruir el dato desde la fuente pública**, porque ni el
sistema auditado (propietario) ni la auditoría previa (sin licencia) se pueden reutilizar. **El
coste de la primera auditoría incluye rehacer la petición de registros públicos**, y eso va en la
propuesta como partida, no como supuesto.

### T30. Un `SPDX-License-Identifier` **explícito** en el fichero no impide un `NOASSERTION`

`freelawproject/courtlistener` (1.080★) cierra su `LICENSE.txt` (35.140 B) con
`SPDX-License-Identifier: AGPL-3.0-only` y la API devuelve **`NOASSERTION`**, porque el texto
canónico va precedido de párrafos de copyright. **Refina T108:** `NOASSERTION` = «el detector no
clasificó», nunca «no hay licencia» ni «licencia exótica». **Y la etiqueta puede estar en la ÚLTIMA
línea**, no sólo en la primera (que es donde T93/T110 enseñaban a mirar).

### T31. Un **422** puede significar «el dueño canónico es OTRA organización», con el nombre del repo intacto

`stanford-policylab/blind-charging`: `ls-remote` **ALIVE**, API **422**, y la organización
`stanford-policylab` **sí existe** (responde para `opp`). El canónico es **`comppolicylab/blind-charging`**:
**mismo nombre de repo, otra organización.** Es el caso más peligroso de la familia T94/T95/T107
porque **el slug viejo se ve bien y clona bien**. Buscar **por palabra** y leer `full_name`.

### T32. Adivinar la rama produce **falsos negativos de licencia**, y descartan repos buenos

Tres «NO LICENSE FILE» falsos en este pase por sondear `main` sin preguntar: `expunge-vt`
(**Apache-2.0** en `master`), `clean-slate-data` (**MIT** en `master`) y uno sin resolver. **Pedir
`default_branch` a la API antes de leer el LICENSE.** Un falso cero de licencia **es peor que no
mirar**: aquí habría eliminado el único Apache-2.0 vivo del plano.

### T33. En un plano vacío, **una estrella alta señala desajuste semántico**

`sentencing AI` ordenado por estrellas devolvió un estudio de videojuegos (996★), un monorepo
(547★) y un investigador OSINT (251★). `jail management system` devolvió el gestor de *jails* de
**FreeBSD** (`BastilleBSD/bastille`, 1.115★). **Cuando el plano no existe, el ordenamiento por
popularidad no ordena lo relevante: ordena lo ajeno**, porque lo único capaz de acumular mil
estrellas es algo de otro plano. **Leer el nombre antes que el número.**

## 🆕 Pase 17 (2026-11-29) — operaciones de privacidad: el año en que **el open core se retiró de la capa**

Plano de operaciones de privacidad y derechos del titular. Siete tendencias medidas, no inferidas.

### 1. 🔴 El retroceso del open source *dentro* del año en curso

Es la primera vez que esta KB registra una capa donde la oferta abierta **empeoró** durante 2026 en
lugar de simplemente no haber llegado:

- `ethyca/fides` (Apache-2.0, 484★), **la** plataforma abierta de operaciones de privacidad
  —orquestación de DSAR, inventario, consentimiento—: **archivada el 2026-08-28**.
- `ethyca/fidesops` («Privacy as Code for DSAR Orchestration»): archivado desde 2022.
- `tokern/piicatcher` (Apache-2.0, 347★), el escáner de PII que etiquetaba Amundsen y DataHub:
  **archivado** (último push 2024-01-05).
- El producto vivo de la misma organización, `janus-sdk-*` (iOS, Android, Flutter, React Native,
  empujados el **2026-11-25**), lleva **EULA propietaria**.

**La tendencia, dicha con precisión:** las tres piezas más citadas del plano están en solo lectura, y
la sustitución fue **de Apache-2.0 a licencia comercial a medida**. Para un estudio esto no es una
mala noticia sino un reencuadre: **no hay plataforma incumbente abierta contra la que competir**, y el
cliente que buscaba «la alternativa open source a OneTrust/Transcend» ya no la tiene.

### 2. La obligación se está volviendo **máquina a máquina**

California DROP es el caso puro: el *data broker* debe **acceder a la plataforma del regulador al
menos cada 45 días naturales**, descargar solicitudes y procesarlas (obligatorio desde el
**2026-08-01**). No es un informe anual ni un formulario: **es un bucle de sondeo con SLA**. India va
por el mismo camino desde el otro extremo — el **Consent Manager** registrado (regla 4 vigente desde
el **2026-11-13**) debe operar una **plataforma interoperable certificada**. La obligación de
privacidad está migrando de documento a **servicio con disponibilidad**.

### 3. El DSAR, obligación central del plano, **está bajo revisión en EMEA**

El Digital Omnibus sobre RGPD es **propuesta**, no ley (mandato de Coreper **2026-10-21**, sin posición
del Parlamento, sin trílogo). Permitiría **rechazar o cobrar** el acceso por **intención abusiva** y
añadiría un **art. 25a** sobre pseudonimización, con **oposición de EDPB y EDPS** (dictamen conjunto,
febrero de 2026). Consecuencia de diseño, no de opinión: el estándar de *intención* exige **prueba
contemporánea del patrón de la solicitud**, así que un sistema de intake diseñado hoy debería
instrumentar la evidencia del rechazo **antes** de que la norma lo pida.

### 4. La EIPD/DPIA tiene **cuatro disparadores distintos** según la región

Mismo artefacto, cuatro regímenes de activación —y es la matriz que un cliente regional no sabe
construir solo:

| Región | Régimen | Estado |
|--------|---------|--------|
| EMEA | **Deber permanente** (art. 35 RGPD), con herramienta oficial publicada por la CNIL | Vigente |
| LATAM (Brasil) | **Orden del regulador** (art. 38 LGPD); **sin deber general y sin reglamento de RIPD** | Vigente, forma no reglada |
| LATAM (Chile) | **Deber** para tratamientos de alto riesgo (Ley 21.719) | Desde **2027-10-15** |
| APAC (India) | **Certificación independiente** contra estándares del Board | Obligación vigente, **estándar sin publicar** |

### 5. En APAC, la ley de datos **es** la ley de IA

Las propias fuentes regionales lo formulan así: en toda jurisdicción de APAC la protección de datos es
el marco vinculante que regula la IA de forma más directa. India no tiene ley de IA autónoma (tiene
DPDP, reglas sectoriales, guía voluntaria y el marco **RBI FREE-AI** en financiero). Corea es la
excepción con ley general desde el **2026-01-22**. Para una oferta regional eso significa que **el
plano de privacidad no es adyacente al de IA en APAC: es el mismo plano**.

### 6. La ejecución real sigue siendo de privacidad, no de IA

Un rastreador de ejecución europeo reporta que **todas las multas registradas hasta la fecha se
impusieron bajo norma preexistente, principalmente el RGPD**, no bajo el AI Act. Y en Brasil, la
primera prioridad declarada de fiscalización de la ANPD son los **derechos del titular**. El riesgo
exigible *hoy*, en las dos regiones, es el de este plano.

### 7. El mercado legal general, para contexto (y con el desacuerdo a la vista)

Adopción individual alta y gobernanza rezagada: uso de IA por abogados reportado en **83 %**
(Bloomberg Law, junio 2026), **79 %** (Clio, frente a 19 % tres años antes) y **78 %** (Litify);
**41 %** de despachos declara uso de IA generativa (Thomson Reuters, casi el doble que el 28 % del año
anterior) y **15 %** usa ya IA agéntica. Al mismo tiempo, **54 % de los despachos no da formación en
IA** y **43 % no tiene política de uso**. Alucinación en investigación jurídica reportada entre
**17 % y 33 %**. Mercado de IA legal estimado de **US$ 4,59 Bn (2025) a US$ 5,59 Bn (2026)**, con otras
fuentes dando cifras mucho menores. **Las fuentes son mayoritariamente de proveedor y discrepan entre
sí; se citan con su origen y no se promedian.**

---

## 🆕 Tendencias del pase 18 (2026-11-30) — el plano de la obligación fiscal

### 💠 34. La ley central del plano: el open source llega hasta donde el contribuyente puede hablar **directamente** con la autoridad

La flota ha medido dos veces dónde se detiene el software abierto. En automoción: *llega hasta donde
llega el registro público gratuito y se detiene en el muro de pago*. En ingeniería virtual: *la
superficie agéntica se forma donde ya hay horas facturables*. **Este plano da una tercera respuesta,
y es más predictiva que las dos anteriores porque la variable es institucional, no económica:**

> **La oferta abierta llega exactamente hasta donde el Estado deja que cualquiera se dirija a su
> endpoint, y se desploma donde el Estado interpone un intermediario acreditado.**

Medido en **once jurisdicciones de cuatro regiones**, con la misma consulta por registro y el mismo
orden por estrellas:

| Jurisdicción | Mandato desde | Quién puede dirigirse al Estado | Oferta abierta medida |
|---|---|---|---|
| **Brasil** (NF-e) | 2006 | Cualquiera con certificado de empresa, contra el webservice de SEFAZ | 🟢 **771★** Apache-2.0 + **444★** MIT + ecosistema `nfephp-org` |
| **Alemania** (XRechnung/ZUGFeRD) | 2025 recepción → 2027/28 emisión | Formato publicado, **transporte libre, incluido el correo electrónico** | 🟢 **502 / 448 / 394 / 221 / 202★** |
| **México** (CFDI) | 2011 | Webservice del SAT **y catálogos publicados** | 🟢 **200 / 173 / 148 / 98★** MIT |
| **Taiwán** (電子發票) | — | SDK multi-proveedor + plataforma del Ministerio | 🟢 **159★** MIT |
| **Polonia** (KSeF) | 2026 | API estatal direccionable | 🟢 **85★** MIT |
| **Argentina** (AFIP/ARCA) | 2015 | Webservice direccionable | 🟡 **366★ pero la licencia real es GPL** (T40); las permisivas, 26★ y paradas desde 2020 |
| **Malasia** (MyInvois) | 2024, por fases | API LHDN | 🟡 **51★** LGPL + **32★** MIT |
| **Italia** (SdI) | **2019 — el mandato B2B más antiguo de la UE** | **Clearance a través de intermediarios acreditados** | 🔴 **techo 10★** |
| **Colombia** (DIAN) | 2019, UBL 2.1 pre-validado | **Habilitación DIAN del proveedor** | 🔴 **techo 6★, y los tres primeros sin licencia** |
| **Perú** (SUNAT) | universal 2022 | **OSE/PSE acreditados** | 🔴 **techo 7★ sin licencia; los permisivos a 0★** |
| **Arabia Saudí** (ZATCA F2) | 2023 | **Proveedores autorizados** | 🔴 **techo 2★** |
| **India** (IRP) | 2020, por fases | **GSP / ASP acreditado** | 🔴 **0★ en todas las consultas** |

🔴 **Las dos filas que separan las variables y hacen de esto una ley y no una correlación:** Italia
lleva **siete años** con factura electrónica B2B obligatoria —el mandato más antiguo de la Unión— y
su oferta abierta **topa en 10★**. Alemania todavía no obliga a emitir a la mayoría de empresas y la
suya suma **más de 1.700★**. La antigüedad del mandato, el tamaño del mercado y la población de
desarrolladores **no explican nada**; quién está autorizado a transmitir, sí.

**Y el gradiente se repite dentro de una sola región, en un solo idioma:** LATAM va de **771★
(Brasil) a 0★ (Perú)** con la misma figura jurídica y la misma lengua. Brasil y México dejan que
cualquiera llame al webservice; Colombia y Perú exigen habilitar al proveedor.

**Falsable, y pre-registrado:** si aparece una librería permisiva **>100★ y mantenida** para una
jurisdicción con puerta de intermediario acreditado —India, Perú, Arabia Saudí o Italia—, T34 cae y
la variable es otra. Hoy, en esas cuatro, el techo conjunto es **10★**.

### 💠 35. Estados Unidos es el **control** que demuestra la ley: máxima complejidad, cero mandato, cero oferta

La jurisdicción con el régimen de imposición indirecta más complejo del mundo —impuesto sobre ventas
administrado por estados y municipios, miles de jurisdicciones— tiene la oferta abierta **más pobre
de las once medidas**: `cboxdk/us-tax-dataset` 3★ `NOASSERTION`, `stabrea/tax-compliance-engine` MIT
**1★**, `Caderial15/OpenTaxRatesUS` GPL-3.0 **1★**, y varios a 0★.

No hay mandato federal **ni estatal** de factura electrónica B2B; la única obligación federal cubre
la **contratación pública** (directiva de la OMB, desde 2018). La causa la dice la propia industria
con sus palabras: *el impuesto sobre ventas se administra a nivel estatal y local, no mediante un IVA
o GST federal, lo que hace mucho más difícil un mandato centralizado que en países donde una sola
autoridad nacional puede definir factura, clearance y reporte*. La adopción avanza por
**infraestructura de mercado** (DBNAlliance, Business Payments Coalition), no por norma.

> **La complejidad no produce software abierto. Un esquema obligatorio publicado, sí.** Estados
> Unidos tiene la necesidad máxima y le falta **la autoridad facultada para definir un formato
> único**. Es el contraejemplo que convierte T34 en mecanismo.

*(Fuentes mayoritariamente de proveedor —Avalara, Tipalti, socios SAP—: etiquetadas como tales.)*

### 💠 36. La frontera **esquema / juicio**: donde la obligación es un formato hay 18 fundaciones; donde es una cuantía hay cero

Dentro del mismo plano, la misma región y el mismo año, la oferta se parte en dos según **qué tipo de
cosa exige la norma**:

| Tramo de la obligación | Qué pide el Estado | Oferta abierta |
|---|---|---|
| **Formato** | serializar, firmar, transmitir, validar contra un esquema publicado | 🟢 18 fundaciones permisivas, mantenidas esta semana, hasta 771★ |
| **Identidad** | ¿existe este número de IVA / este CNPJ? | 🟢 `yolk/valvat` 336★ MIT contra VIES |
| **Determinación** | ¿qué tipo aplica a esta operación en esta jurisdicción? | 🔴 nada por encima de 3★; EEUU sin licencia |
| **Juicio** | ¿es este precio intragrupo de mercado? ¿cuál es el ETR GloBE? | 🔴 **cero** |

En `transfer pricing` el primer resultado por estrellas es `Sfedfcv/redesigned-pancake` (**284★, sin
licencia, y su contenido es una página de documentación de GitHub pegada**), seguido de una lista de
proyectos de prácticas (265★), varios repos de *transfer **learning***, **unos Términos de Uso de
NiceHash a 83★** y un bot de arbitraje de cripto. En `pillar two globe`: **1★, 0★, 0★, las tres sin
licencia**. T33 del pase 16 confirmado por tercera vez — *en un plano vacío el orden por popularidad
ordena lo ajeno* — y con una forma nueva que conviene nombrar: **repos cuyo contenido entero es texto
pegado, posicionados por estrellas**. A 284★ eso entra en una tabla sin que nadie lo mire.

**Mecanismo:** un formato **se puede especificar**; un juicio **no**. El Estado publica el XSD y
regala el validador; **no regala la matriz de tipos, ni las resoluciones, ni el análisis de
comparables.** Ahí, exactamente ahí, está el tramo de Avalara / Vertex / Sovos / ONESOURCE y de los
Cuatro Grandes.

### 💠 37. La asimetría que decide el encargo: **la oferta abierta te equipa para declarar, no para defenderte**

La autoridad fiscal está adoptando IA **sobre los datos que su propio mandato crea**, y lo hace justo
en el tramo donde la oferta abierta mide cero:

- **OCDE**, informe *Governing with Artificial Intelligence*: algo menos de la mitad de **más de 100**
  administraciones tributarias usan IA, la mayoría con salvaguardas. ⚠️ **Una sola síntesis de prensa;
  no se localizó el informe primario.**
- **EEUU**: informe **GAO de marzo de 2026** — el **IRS tenía 126 casos de uso de IA activos**, con
  recomendaciones sobre brechas de competencias, calidad de la información y gestión estratégica.
  Cobertura secundaria añade que el IRS planea más IA y menos auditores humanos, **con revisión humana
  como paso final**. ⚠️ Esto último, de un medio generalista.
- **Canadá**: comentario profesional describe un despliegue de la CRA que lleva años y **se ha
  acelerado mucho** en cumplimiento y ejecución.
- **UE**: estudio comparado (MDPI, 2026) concluye que en la mayoría de países la adopción sigue en
  fase **experimental o piloto**.
- Y un titular sectorial lo dice sin rodeos: *así usan las autoridades la IA para auditar **precios de
  transferencia**, y por eso tu documentación es ahora el riesgo*.

> 🔴 **Júntese con T36 y sale la tesis comercial del plano:** el mandato produce datos legibles por
> máquina → el Estado construye IA encima (126 casos de uso solo en el IRS) → **y la herramienta
> abierta del contribuyente cubre únicamente el formato.** El tramo donde la autoridad aplica IA es
> el tramo donde el contribuyente no tiene nada abierto. **Lo que se vende aquí no es ahorro de
> tiempo: es capacidad probatoria frente a una auditoría algorítmica.**

### 💠 38. Defecto de licencia nuevo y de primer orden: **la licencia vive en el fichero de build, y declara dos**

Ver la tabla completa en `repos/trending.md` (pase 18) y la decisión en `verticals/solutions.md`.
Resumen: **`OxalisCommunity/oxalis`, 150★, el Access Point Peppol canónico, escrito por la agencia
noruega de egobierno**, no tiene fichero de licencia en ninguna de 9 rutas, da `NOASSERTION` en la
API, declara **LGPL-3.0 y EUPL v1.1** en `pom.xml` y **solo EUPL v1.1** en `COPYRIGHT`. **Ninguna de
las dos es permisiva.** `pom.xml` tenía 0 apariciones en esta KB antes de hoy: **nunca habíamos
leído un fichero de build.** La alternativa correcta —`phax/phoss-ap`, Apache-2.0 canónica, push de
ayer— tiene **61★ frente a 150★**: otra vez las estrellas coronan lo que no se puede usar.

### 💠 39. **La licencia por hipervínculo** (forma nueva, y el detector de longitud la señala por el motivo correcto)

`DoubleH10/zatca-mcp` sirve `LICENSE` a **738 B** —por debajo del suelo de la banda MIT— y su
contenido es **la cabecera corta de Apache-2.0**, la que se pega en cada fichero fuente: *«Licensed
under the Apache License, Version 2.0… You may obtain a copy of the License at <URL>»*, más
`Copyright 2026 Fikrah AI`. **No hay términos en el repositorio: solo un puntero.** De ahí el
`NOASSERTION`. Es determinable, pero **no es una concesión autocontenida**: depende de que una URL de
un tercero siga viva e inalterada. `gsaccardi/dichiarino-mcp` (9.984 B, 25★) es la misma forma con un
bloque de copyright delante, es decir **T30 del pase 16 combinada con esta**.

**Regla:** un `LICENSE` por debajo de ~1.000 B es casi siempre una cabecera por referencia. Leerlo;
el campo SPDX dirá `NOASSERTION` y no por error.

### 💠 40. **Una LGPL declarada a longitud de GPL es una GPL**, y cambia el modelo de negocio

`reingart/pyafipws` (**366★, el único artefacto sustancial de AFIP/ARCA en Argentina**) está declarado
**LGPL-3.0** por GitHub, y su `COPYING` mide **35.145 B** cuya primera línea es **«GNU GENERAL PUBLIC
LICENSE Version 3»**. La LGPL real tiene su propia banda: `farhan-syah/myinvois-client`, LGPL-3.0
legítima, mide **7.370 B**. El pase 16 midió GPL 35.141/35.149 y AGPL 35.140 **en nueve bytes de
rango**; 35.145 cae dentro de esa banda copyleft y a **27.000 bytes** de la LGPL verdadera.

Importa porque **LGPL permitiría enlazar desde código propietario y GPL no**. Formalmente la LGPL-3.0
es «la GPL más permisos adicionales», así que el proyecto puede *querer* LGPL y haber publicado solo
el texto GPL — pero entonces **los permisos adicionales no están concedidos en ninguna parte** y lo
único en lo que un tercero puede confiar es GPL-3.0.

**Detector nuevo, barato y positivo:** toda declaración LGPL a ~35.000 B es una clasificación errónea.
Verificar por la primera línea.

### 💠 41. Tres trampas en mi propio instrumento, en un solo pase

1. 🔴 **`ViDA` = 17 con `grep -iw`, 0 con búsqueda sensible a mayúsculas: los 17 son la palabra
   española «vida».** ViDA es el instrumento fiscal europeo central del plano; el recuento ingenuo
   habría declarado cubierto lo único que faltaba. **Sexto pase consecutivo de la flota con trampa de
   subcadena o plegado de caso, y el primero en que la colisión es con una palabra del idioma en que
   está escrita la KB.** `SAT` idéntico.
2. **`grep -oiE "dual"` dispara en *indiviDUAL***, y por tanto marca «doble licencia» en **todo**
   texto MIT y Apache estándar. Mi primer veredicto sobre `mustangproject` fue «contiene *dual*» y era
   falso. **La palabra `dual` exige límites de palabra o el detector tiene un 100 % de falsos
   positivos.**
3. **Mi lista de nombres de `LICENSE` produjo un falso cero en un repo de 336★** (`yolk/valvat` →
   `MIT-LICENSE`; `ERPGulf/myinvois` → `license.txt`). T32 del pase 16 reproducido dentro del pase que
   lo cita.

**Inspeccionar las coincidencias, nunca el recuento — y comprobar el plegado de caso contra el
español, no solo contra el inglés.**

### 💠 42. Un fichero de licencia **sobredimensionado** no es necesariamente una restricción

`ZUGFeRD/mustangproject` (502★) sirve **18.096 B / 335 líneas** de «Apache-2.0»: es Apache-2.0
íntegra **más un bloque `EXTERNAL COMPONENTS` (líneas 204-335) que reproduce los avisos de terceros de
Apache PDFBox** — Adobe Font Metrics, CMaps de Adobe, Glyphlist, PaDaF. La concesión es genuina; los
~6.700 bytes extra son **obligaciones de aviso sobre DATOS de terceros incrustados en una dependencia
transitiva**: un deber real de redistribución, no una restricción de campo de uso.

Complementa el hallazgo de automoción (texto con forma permisiva + cláusula de campo de uso): **el
exceso de longitud hay que leerlo siempre, pero el veredicto puede ser «limpio, con deberes de aviso
heredados».**

### 💠 43. Suelo de la banda MIT corregido, MIT sin título por 2ª industria, y un marcador de plantilla dentro de una declaración de licencia

- `yolk/valvat` sirve MIT a **1.048 B**, por debajo del suelo histórico de 1.052 B que el pase 16
  declaró «tocado exactamente». **Banda MIT revisada: 1.048 – 1.183 B.**
- Y **abre en `Copyright (c) mite GmbH`, sin línea de título `MIT License`** — la misma forma hallada
  en automoción. **Segunda industria, mismo defecto:** un detector que busque la cabecera de familia
  no la encuentra.
- `ERPGulf/myinvois` declara en su README: **«License MIT (Or another license)»** — un **marcador de
  plantilla sin rellenar dentro de una declaración de licencia**, la misma clase de defecto que el
  `[Project Name]` que un proveedor envía dentro de un instrumento legal. El `LICENSE` sí es MIT
  limpia, de modo que el repo hace **dos declaraciones incompatibles**.

### 💠 44. La whitelist de dígests se usó **tres veces** y ganó una entrada que limpia tres repos de dos dueños

- `11.357 B / c71d239df917` limpió **`invopop/gobl` (323★)** y **`phax/phoss-ap`** sin leer prosa.
- `11.358 B / cfc7749b96f6` limpió **`ZUGFeRD/quba-viewer`** — **quinta industria con los mismos bytes**.
- **Entrada nueva: `10.173 B / a6cba85bc92e` = Apache-2.0 truncada en «END OF TERMS AND CONDITIONS»,
  sin apéndice.** Concesión íntegra (el apéndice es solo el modelo de cómo aplicarla). **Limpia tres
  repos a la vez y de dos dueños distintos**: `phax/ph-ubl`, `phax/phase4` y —lo notable—
  **`itplr-kosit/validator`, de un organismo público alemán.** Un autor privado y un regulador
  sirviendo el mismo byte.

Es la única clearance **positiva y barata** que tiene esta KB. **Sigue creciendo.**

### 💠 45. El Estado como editor de software libre: **segunda aparición, segundo país, segundo dominio** — y corrige una ley del pase 14

El pase 14 halló que el mayor editor de software legal open source es un Estado (`org:hmcts`, 1.827
repos, MIT, motor a 16★) y, como defecto, que publicaba **el motor con licencia y la configuración
sin ella**.

Aquí: **KoSIT, la coordinación alemana de estándares informáticos, publica el validador oficial de
XRechnung bajo Apache-2.0 (202★) *y su configuración*, también Apache-2.0 (123★)**. Y Oxalis lo
escribió **Difi**, la agencia noruega de egobierno.

> No es una peculiaridad británica: **en el plano fiscal el validador de referencia lo publica el
> regulador, y es la pieza que un integrador no tiene que construir.** Pero además: **«configuración
> sin licencia» NO es una ley del software público — es una elección, y hay un regulador que la toma
> bien.** El defecto del pase 14 era de HMCTS, no del Estado como categoría.

### 💠 46. «Legislación como código»: **motor copyleft, reglas del país sin licencia** — tercera clase de la misma brecha

`openfisca/openfisca-core`: **AGPL-3.0**, 252★. `openfisca/openfisca-france`: **320★ y sin fichero de
licencia** — el repo más estrellado de la familia es el que contiene **el sistema fiscal y de
prestaciones francés**, y es el que no concede nada. Igual `openfisca-tunisia` (sin licencia, 25★);
con licencia AGPL, `openfisca-aotearoa` (45★, NZ) y `OpenFisca-Japan` (39★).

Tres clases medidas por esta KB, y las tres ponen el hueco **en el contenido jurídico, no en el
código**:

| Pase | Motor | Contenido | Qué queda bloqueado |
|---|---|---|---|
| 14 | MIT | **sin licencia** | El procedimiento judicial |
| 16 | — | **sin licencia** (`propublica/compas-analysis`, 702★) | La base probatoria del campo |
| **18** | **AGPL-3.0** | **sin licencia** | **El sistema fiscal de un país** |

**La regularidad no es la licencia del motor: es que nadie licencia la norma codificada.**

## 🆕 Tendencias del pase 19 (2026-11-30) — el plano de la competencia

### 💠 47. La ley central del plano, y **rompe una regla de flota de ayer**: el Estado publica si la divulgación SIRVE a su mandato, y oculta si lo DESTRUYE

La flota venía construyendo una generalización pase a pase —*el regulador es proveedor de open
source*— y el pase de automoción la elevó a regla operativa: «`org:<organismo>` debería ser una pata
estándar en todas las KBs antes de declarar vacío un tier». **Este plano la rompe, y la rompe con
una causa, lo que la convierte en una regla mejor en vez de en una excepción:**

> **Un cribado de cárteles publicado es un manual de evasión publicado.** El organismo que *detecta*
> no puede abrir el código sin enseñar al cartelista qué patrón evitar. El que *da transparencia* o
> *interopera* no tiene ese problema. La variable no es «Estado sí / Estado no»: es **si la
> divulgación ayuda o destruye la función del software**.

Lo medido, y el mismo plano contiene las dos caras:

| Clase de organismo | Mandato | Estate abierto medido |
|---|---|---|
| Autoridad de **competencia** (13 orgs sondeadas) | detectar conducta oculta | **0 repositorios** |
| Autoridad de **contratación** (`org:openprocurement`) | publicar la licitación | **248 repos, 240 Apache-2.0** |
| Tribunal (HMCTS, pase 14) | procedimiento público | 1.827 repos MIT |
| Estándar de factura (KoSIT, pase 18) | interoperabilidad | Apache en motor **y** configuración |
| Inspección técnica (DVSA, automoción) | registro público | 12/13 MIT |

**Falsador pre-registrado:** una autoridad de competencia que publique su cribado con licencia OSI y
repositorio público navegable. Hoy: 13 sondas (`cmagovuk` 0, `CMAgovUK` 0, y
`competitionandmarkets`/`uk-cma`/`bundeskartellamt`/`cade-gov`/`gov-cade`/`accc-gov`/`jftc`/`cci-india`/`dojgov`
en 422), y los dos no-ceros —`FTC` 18, `usdoj` 7— son estates genéricos de agencia, no antimonopolio.

### 💠 48. «Está en GitHub» no significa público, y el nombre de la plataforma **es** lo que produjo el error

El *Screening for Cartels* de la CMA británica (con Spend Network; v1 jul-2017, v2 oct-2017) aparece
en **seis fuentes secundarias independientes** con la misma frase: *«available for download on
GitHub, an open source development platform»*. **Ninguna de las seis menciona** lo que sí dice la
ficha oficial: para obtenerlo **hay que escribir a `screeningforcartels@cma.gov.uk` y pedir las
CREDENCIALES de GitHub**. La ficha está hoy marcada **`[Withdrawn]`**, la CMA declaró no prever más
desarrollo, y la licencia declarada es **Open Government Licence** — que no es una licencia de
software OSI.

Clase de defecto nueva. Análoga a GENESYS en energy (*licencia libre + acceso bajo solicitud ≠ base
presupuestable*) y **peor**, porque allí nadie afirmó que fuera open source. **Regla para la flota:
la presencia de la palabra «GitHub» en una fuente secundaria no es evidencia de repositorio público;
hay que resolver el repositorio o declarar el hueco.**

### 💠 49. La inversión que no tenía precedente en esta KB: **aquí la IA es la CONDUCTA, no la herramienta**

En los dieciocho pases anteriores la IA era el instrumento con el que se hace el trabajo jurídico.
En este plano **la IA es el hecho investigado**: lo que se dirime es si dos agentes de fijación de
precios se coordinaron. Por eso la capa agéntica medida (19 repos) **no contiene un solo producto**
—ni copiloto, ni asistente de dictamen, ni servidor MCP— sino **bancos de pruebas, replicaciones y
auditorías**. Es la primera capa agéntica de esta KB que se vende como **evidencia** y no como
**productividad**, y la primera cuyo entregable natural es un **informe pericial**.

El dato que lo sostiene: **techo de 8★ en toda la capa**, empatado por un MIT (el arnés upstream) y
un sin-licencia (`smojha/collusive-llm-agents`). Mientras la capa de estimación econométrica llega a
**297★** (`pyblp`) y la de fontanería a 23★ institucionales. **La señal social cae monótonamente
según uno se acerca al dictamen jurídico, y la higiene de licencia cae con ella.**

### 💠 50. La frontera **esquema / juicio** se reproduce en un plano sin vocabulario común — y eso la vuelve estructural

El pase 18 midió en fiscal: *formato* = 18 fundaciones permisivas hasta 771★; *determinación* = nada
por encima de 3★; *juicio* = cero. Este plano no comparte **ni un término** con el fiscal, y da la
misma figura con cuatro gradas:

| Grada | Mejor artefacto | Licencia | ★ |
|---|---|---|---|
| Fontanería de datos | `kingfisher-collect` | BSD-3-Clause | 23 |
| Estimación econométrica | `pyblp` | MIT | **297** |
| Cribado / detección | `luciasauer/algorithmic_pricing_llms` | MIT (**dormido**) | 8 |
| **Juicio jurídico** (definición de mercado, dominancia, dictamen) | — | — | **0** |

**Dos planos, ningún término en común, misma frontera.** Mecanismo: *un formato y una estimación se
pueden especificar; un juicio no.* Deja de ser un rasgo del derecho fiscal y pasa a ser una
propiedad del límite entre dato y dictamen.

### 💠 51. La capa se organiza por **cohorte de evento**, no por función ni por jurisdicción

9 de los 19 repos se empujaron entre el **13-oct y el 19-nov de 2026**, y **al menos 5 declaran el
mismo origen: el *AI Collusion Research Sprint* de Apart Research, octubre de 2026**. En el pase 18
la capa se organizaba por *una jurisdicción por servidor*; aquí por *un sprint*. **La unidad de
curaduría no es el repo: es la cohorte** — y una cohorte hereda en bloque su licencia, su calidad y
su abandono. Operativamente: antes de importar un artefacto de este plano hay que preguntar de qué
cohorte salió, porque el veredicto se aplica a todos sus hermanos.

### 💠 52. Defecto de licencia nuevo: **la concesión permisiva NO se propagó aguas abajo, 6 de 9**

`luciasauer/algorithmic_pricing_llms` es **MIT (1.099 B)**. De sus **9 derivados medidos, 6 no
tienen fichero de licencia alguno** (sondeados en `main`/`master`/`develop` × 9 nombres):
`mattriemer/LLMCartel` (4★), `M-e-e-n-a/…`, `PranavKasetty/…`, `leobgdn/…` (2★),
`stzle/algo-collusion-lab`, `OliverMoreland/GroupCollusion`.

No es T36 (*publicar ≠ licenciar*), ni energy T98 (*el fork es más restrictivo*), ni un `NOASSERTION`
mal resuelto: es **una concesión que se pierde en el derivado**, lo que además es incompatible con la
propia MIT, que exige retener la nota. **Decisión, no observación: no se importa ningún derivado del
sprint — se parte del upstream dormido y se re-implementan los tests, y ese coste va como partida.**

### 💠 53. Techo de la banda MIT corregido **con mecanismo**, por primera vez

`CGosK/evaluation-before-regulation` sirve MIT a **1.187 B** con **dos líneas de copyright
apiladas**: `Copyright (c) 2025 Moritz Peist, Julian Romero & Lucia Sauer` **+** `Copyright (c) 2026
Chris Graham (additions made…)`. La banda de esta KB era **1.048–1.183 B** (T43, suelo corregido en
el pase 18). **Techo revisado a 1.187 B, y la causa está medida: el exceso es la atribución del
derivado, no el texto de la concesión.** Es decir: *el techo de la banda MIT lo fija el número de
titulares*. Encaja con energy T95 (una segunda línea de copyright rompía el detector) **desde el
lado positivo**: aquí la segunda línea no rompió la detección, sólo movió el techo.

Banda nueva registrada en el mismo pase: **BSD-3-Clause = 1.528 B**, con cuatro confirmaciones del
mismo titular y años de copyright 2017/2018/2019/2021 → **la banda no depende del año**.

### 💠 54. Un placeholder sin rellenar en una Apache-2.0 **es el estado canónico**, y eso revierte un veredicto de dos pases

`openprocurement/openprocurement.api` (11.342 B, `415bdebaf793`) y
`ProzorroUKR/openprocurement.api` (11.358 B, `3b83ef96387f`) difieren en **una sola línea**, la 190:
`Copyright 2019 Quintagroup` frente a `Copyright [yyyy] [name of copyright owner]`. Los **16 bytes
son exactamente el coste de rellenar el placeholder del apéndice**.

El pase 18 (T43) y el de automoción (N71) trataron un marcador de plantilla sin rellenar como
**defecto**. Aquí el placeholder **es canónico** —el apéndice de la Apache-2.0 es la plantilla que se
copia a las cabeceras de los fuentes, no un hueco del LICENSE— y **el repo que lo rellenó es el que
se desvía del digest**: un escáner por hash **marca al más diligente de los dos**. Regla corregida:
*en el apéndice de una Apache-2.0 el placeholder es canónico; en un MIT y en un README sigue siendo
defecto.* Whitelist: **`11.342 B / 415bdebaf793`**, octava longitud Apache de esta KB; y
**`11.358 B / 3b83ef96387f`** suma su **sexta industria**.

### 💠 55. El validador de conformidad **cambia de bando según quién lo publique**

El pase 18 (T45) concluyó que el validador de conformidad, siendo gratis y del regulador, se escribe
en una propuesta como **reducción de responsabilidad**. Este plano da el caso opuesto dentro de una
sola organización: en `org:open-contracting` la recolección, el proceso, la transformación y la
publicación son **BSD-3-Clause**, la medición de banderas rojas es **MIT**, y **la validación es
AGPL-3.0** (`lib-cove-ocds`, 899 B por referencia — T39 acertó por el tamaño antes de abrir el
fichero). Embebido en un SaaS, obliga a abrir el servicio. **El validador pasa de activo a pasivo
según su editor**, y es el único de los seis componentes que cambia la arquitectura del entregable.

### 💠 56. La tabla de la brecha gana una cuarta fila, y la pieza huérfana ya no es contenido jurídico

| Pase | Licencia del motor | Pieza sin licencia | Qué era la pieza |
|---|---|---|---|
| 14 | MIT | **sin licencia** | El procedimiento judicial |
| 16 | — | **sin licencia** (`propublica/compas-analysis`, 702★) | La base probatoria del campo |
| 18 | **AGPL-3.0** | **sin licencia** | El sistema fiscal de un país |
| **19** | **Apache-2.0** (117★, push hoy) | **sin licencia** (`openprocurement-ocds-mapping`, push **2019-03-26**) | **El ADAPTADOR al estándar internacional** |

Las tres primeras filas ponían el hueco en **contenido normativo**, que es justamente lo que no se
puede reescribir. **La cuarta lo pone en un adaptador** — y eso invierte el signo de la conclusión:
el estándar (OCDS) está publicado, el motor está licenciado, **así que esta vez el hueco SÍ se puede
cerrar**, es pequeño, acotado y es el entregable de ingeniería del plano.

---

## 🆕 Pase 20 (2026-12-01) — **el volcado masivo es el foso, y la puerta de credenciales es el muro**

### La lección transversal del pase, y refina la de automotive en vez de repetirla

El pase 19 de automotive concluyó: *«el formato publicado es el foso, y sólo un formato invita al
open source»*. Este plano **lo corrige en dos puntos**, y lo hace con un caso de control más limpio
porque **no necesita comparar países**:

| | automotive (pase 19) | legal, autorización de trabajo (pase 20) |
|---|---|---|
| Unidad de comparación | 4 regiones, 4 diseños regulatorios | **1 jurisdicción, 2 diseños** (EEUU) |
| Artefacto que genera ecosistema | Un **formato de fichero** (.DDD firmado) | Un **volcado masivo** (`.xlsx` trimestral de OFLC) — no hace falta formato |
| Artefacto que lo mata | Un **registro** o una **puerta de certificado** | Una **puerta de credenciales** (alta previa en E-Verify) |
| Relación con la severidad | Irrelevante | **Invertida**: el deber obligatorio (I-9) tiene 0 repos; el subproducto de transparencia (LCA) tiene 9+ |

**El mecanismo afinado:** un voluntario puede implementar lo que puede **descargar y verificar solo**.
Un formato sirve, pero un volcado también — y es más barato de publicar. Lo que excluye al voluntario
no es la complejidad de la norma, es tener que **pedir permiso para hablar con el sistema**. En EEUU
el mismo Estado, el mismo año y el mismo deber de fondo producen ecosistema por un lado y desierto
por el otro, y la única variable que cambia es si hay alta previa.

### La asimetría regional, con los huecos declarados en el idioma del país

| Región | Lado del **empleador** (el deber) | Lado del **viajero / tribunal** |
|---|---|---|
| **North America** | 0 repos sobre I-9/E-Verify; **9+** sobre el volcado de OFLC | `uscis-tracker` (AGPL), `uscis-case-cohort-analyzer` (MIT), MCP de Canadá |
| **EMEA** | **CERO, y medido en lengua nativa**: `entsendung meldepflicht arbeitnehmer` **0**, `A1 Bescheinigung sozialversicherung` **0**, `sipsi declaration detachement` **0** | `hmcts/ia-*` (tribunal, MIT, ya conocido), `schengen-calculator` (MIT), `myspainvisa-mcp` (sin licencia) |
| **APAC** | 2 gestores de expedientes (Malasia MIT, Australia MIT-por-referencia) | `work visa india employment compliance` **0**, `在留カード 外国人 管理` **0**, `employment pass singapore MOM` 1 e irrelevante |
| **LATAM** | 1 (`tramex-etl`, MIT) | `INM mexico tramite migratorio` **0**, `CRNM policia federal estrangeiro` **0** |

> **Los ceros de EMEA son el dato, no la ausencia de dato.** Se sondeó en alemán y en francés
> precisamente para no confundir «no hay oferta abierta» con «no busqué en el idioma correcto».
> Hay **ocho repos** en el lado del tribunal británico y **cero** en el lado de la declaración de
> destacamento, que es donde está el deber del empleador y donde están las multas.

### Dónde está la frontera del agente en este plano

La frontera del pase 19 de education sigue valiendo y aquí se endurece: **el agente calcula, arma y
recomienda; el humano responsable presenta y firma.** Dos razones propias de este plano:

1. **Declarar en falso tiene consecuencia personal.** La I-9 la firma una persona física bajo
   apercibimiento; la declaración de destacamento la firma la empresa. Un agente que *presente* por
   sí mismo traslada esa responsabilidad a quien lo desplegó.
2. **Es consejo migratorio, y está reservado.** Lo dice el propio ecosistema: el README de
   `dungnotnull/visa-…-agent-skill` advierte que su salida *«no es asesoramiento legal»* y remite a
   abogado colegiado; y el caso ENTER brasileño (ya en esta KB) muestra al colegio de abogados
   demandando por actos reservados ejecutados por IA. **El límite es la reserva de actividad, no la
   calidad del modelo.**

---

## 🆕 2026-12-01 (pase 21) — **la oferta abierta sigue al FORMATO PUBLICADO, no a la severidad de la norma ni al nombre del sistema**

### La lección del pase, y por primera vez el caso de control está DENTRO de una sola jurisdicción

La KB de automotive (pase 19) formuló que *«el formato publicado es el foso, y sólo un formato invita
al open source»*, comparando **cuatro regiones**. Ese diseño tiene una debilidad: las regiones
difieren en mil cosas además del artefacto publicado. **Este pase encuentra el mismo efecto dentro de
UN SOLO PAÍS, con el mismo deber y el mismo regulador**, y por eso es evidencia más fuerte:

| Alemania — mismo deber de presentación electrónica | Artefacto que publica el Estado | Oferta abierta medida en GitHub |
|---|---|---|
| **XJustiz** | un **formato de fichero / esquema XML** | **6 repos**, 3 MIT, 2 con push en 48 h, **uno del DigitalService federal y uno del Ayuntamiento de Múnich** |
| **beA** (buzón obligatorio de la abogacía) | una **pasarela con credencial** | **1 repo**: un tema oscuro de CSS, 2★, sin licencia |
| **EGVP / OSCI** | una **infraestructura de transporte acreditada** | **0 resultados** |

**El mecanismo:** un formato es una **especificación que cualquiera puede implementar**, así que los
voluntarios —y las administraciones— la implementan. Una pasarela hace que la conformidad cuelgue de
una **credencial concedida**, no del cálculo correcto: una implementación abierta y correcta **sigue
siendo inadmisible**, y entonces los únicos constructores viables son los proveedores acreditados.

### Y el corolario que se puede medir dentro de esta propia KB

La asimetría lectura/escritura **no es una impresión, es un recuento**: `CourtListener` 51 refs,
`docassemble` 52, `DataJud` 27, `juriscraper` 667★ … frente a `ECF` 0, `XJustiz` 0, `e-filing` 1 (y
ese 1 era una palabra dentro de un comando `grep`). **La KB llevaba veinte pases acumulando el lado
que se lee porque es el lado donde el Estado publica un formato o un volcado;** el lado que se
escribe está detrás de una credencial, y por eso estaba vacío. **No era un descuido de curaduría: es
la forma del mercado, reflejada en el índice.**

Esto **refina** —no repite— las lecciones acumuladas: `c16` («quien publica la norma licencia bien»),
`c18` («sólo cuando el normalizador publica»), el pase 19 de automotive («lo que hay que publicar es
el formato de fichero») y el pase 20 de esta KB («el Estado publica un VOLCADO, no un trámite»).
**La adición de este pase: publicar el formato es NECESARIO pero NO SUFICIENTE.** La UE publica
e-CODEX —una especificación completa— y produce **cero** oferta abierta ubicable, porque el acceso
sigue reservado a los puntos de acceso de los Estados miembros. **Lo que decide no es si el formato
está publicado, sino si un tercero no acreditado puede TRANSMITIR con él.**

### Tendencias de industria de esta ventana (fuentes de proveedor — leer como autodeclaradas)

- **La adopción ya no es la pregunta; la gobernanza sí.** Clio sitúa el uso de IA entre profesionales
  jurídicos en **71–87 %**, y las herramientas genéricas (ChatGPT, Copilot) como primera opción en
  firmas de todos los tamaños (**43–48 %**). NetDocuments describe 2026 como el paso *«de la
  exploración a la ejecución»*.
- **APAC está arriba en uso y abajo en control.** LexisNexis, sobre **1.715 profesionales en diez
  mercados**, reporta **94 %** usando IA genérica, jurídica o ambas, y titula el informe *«adoption
  is near universal, governance is not»*. ALITA lo pone cerca del 90 % con barreras de patrocinio
  directivo y confidencialidad.
- **Agentic AI sigue la curva de la GenAI pero con problema propio de supervisión** (Thomson
  Reuters). Es exactamente el límite que esta KB viene fijando: el agente calcula, el humano firma.
- **El cliente empieza por la IA.** Clio: **46 %** de los consumidores consultaría una IA antes de
  contactar con un abogado.
- **Los tribunales son el rezagado declarado.** Thomson Reuters publica que los tribunales *«siguen
  lentos en la adopción de IA»* — y este pase lo explica por el lado de la oferta: **no hay sustrato
  abierto del lado de la presentación porque la transmisión está acreditada.**

> ⚠️ **Marcado como no citable sin segunda fuente:** todas las cifras de adopción de este bloque son
> **de proveedor y autodeclaradas** (Clio, LexisNexis, NetDocuments, Thomson Reuters, Everlaw,
> Azumo). Una nota aparte para la afirmación más llamativa de la ventana: un artículo de WebProNews
> sostiene que un proyecto de IA legal *«destronó a React como el repo más estrellado de GitHub»*;
> **no se pudo verificar contra GitHub y es fuente única: no entra.** Del mismo modo, un *roundup*
> atribuía **374 K★** a `NousResearch/hermes-agent`; la cifra real medida por API en este pase es
> **267.523★** — real, pero **ni es 374 K ni es legal**.

## 🆕 2026-12-02 (pase 22) — **el plano de la PRUEBA: cinco objetos jurídicos distintos sobre el mismo hecho, y una licencia que atrapa al agente**

> Plano abierto este pase: la **prueba digital** — la capa que convierte un fichero en algo que un
> tribunal acepta. Virgen por censo previo (`forensic` 0, `digital evidence` 0, `chain of custody` 1).

**T111 — Una licencia que se propaga por EJECUCIÓN, no por derivación ni por enlazado.** La
**Volatility Software License 1.0** (3-oct-2019; 3.910 B `sha256:6e905a859f6d`) define *Additions*
incluyendo «*any software designed to execute the software and parse its results, such as a wrapper
written for the software*», y excluye únicamente «*shell or execution menu software designed to execute
software generally*». **Un agente de IA que ejecuta volatility3 y parsea su salida es, por definición de
la licencia, una obra que debe publicarse en fuente.** En 22 pases de esta KB los mecanismos habían sido
distribuir (copyleft clásico), usar (no-comercial/BUSL), nombrar (atribución), o grant partido por
artefacto, por ruta o por directorio. **Éste alcanza al ORQUESTADOR.** Para una KB cuya razón de ser es
*componer* herramientas, es el mecanismo más consecuente encontrado hasta ahora: no limita lo que
construyes **con** la herramienta, limita el hecho de **conducirla**.

**T112 — Forma de ubicación del grant nº 6: el nombre canónico del documento.** `sleuthkit/autopsy`
lleva Apache-2.0 en `LICENSE-2.0.txt` (11.358 B `cfc7749b96f6`). Ocho nombres convencionales de fichero
dan «sin licencia» sobre la plataforma forense abierta más usada del mundo.

**T113 — Forma nº 7, y la peligrosa: el grant es un MAPA.** `sleuthkit/sleuthkit` —el motor bajo Autopsy
y bajo los *mappings* de Cellebrite— **no tiene licencia en la raíz bajo ningún nombre**. Tiene
`licenses/` con 8 documentos y un `README.md` (7.010 B `86c85ba79614`) que asigna licencia **por ruta**:
~22 globos entre **10 regímenes**, con el núcleo `tsk/` bajo **IBM Public License 1.0** (11.954 B
`c44ddab37556`) y **Common Public License 1.0** (11.613 B `7b47225a5b77`) heredadas del *Coroner's
Toolkit* (1997-1999). **IPL/CPL tienen represalia por patentes y son incompatibles con la GPL.** Un
escáner SPDX lo marca *unlicensed* ⇒ falso negativo que invita a asumir «sin restricciones».

**T114 — El fichero que la ley convierte en prueba es el peor licenciado del árbol.** `tsk/base/md5c.c`
lleva la licencia **RSA Data Security de 1991**, con deber de identificar el código como «*RSA Data
Security, Inc. MD5 Message-Digest Algorithm*»; `tsk/base/sha1c.c` es dominio público adaptado del
*Python Cryptography Toolkit* de 1995. **Son las implementaciones del hash** — y el hash es justamente
el artefacto que la FRE 902(14), el §63 de la BSA y la doctrina brasileña elevan a instrumento de
autenticidad. El acto jurídicamente operativo lo produce la parte menos convencionalmente licenciada.

**T115 — Cinco objetos jurídicos distintos sobre el mismo hecho, y es la tesis del plano.** Nunca antes
en esta KB un solo hecho —el rastro digital— había aparecido regulado por cinco cosas incompatibles:

| Región | Instrumento | **Qué regula exactamente** |
|---|---|---|
| NA (EEUU) | **FRE 902(13) y 902(14)**, en vigor desde 1-dic-2017 | **EL ARTEFACTO**: autenticación por certificación de persona cualificada que compara el hash del original y de la copia. Nota del comité: certifica haber comprobado el hash y hallarlo idéntico |
| NA (Canadá) | **Canada Evidence Act ss. 31.1–31.8** | **EL SISTEMA, no el fichero**: la *best evidence rule* (s.31.2) se cumple probando la **integridad del sistema de documentos electrónicos**, y s.31.3 **presume** esa integridad con firma electrónica segura |
| EMEA | **Reg. (UE) 2023/1543**, aplicable **18-ago-2026** | **LA PETICIÓN TRANSFRONTERIZA**: Órdenes Europeas de Producción y Conservación emitidas directamente al representante del proveedor en otro Estado miembro |
| APAC (India) | **BSA 2023 §63 + Schedule**, en vigor 1-jul-2024 | **EL CERTIFICADO**: formulario tasado en dos partes (A: responsable del dispositivo; B: experto) que debe declarar **el valor hash y el algoritmo** |
| APAC (China) | **Online Litigation Rules del SPC (2021)** | **LA PRESUNCIÓN**: los datos anclados en blockchain se presumen **no alterados tras la subida**, y la carga pasa al impugnante; la autenticidad *previa* al anclaje sigue siendo cuestión aparte |
| LATAM (Brasil) | **CPP arts. 158-A a 158-F** (Lei 13.964/2019) | **LA CADENA misma**, con etapas tasadas en la ley; antes de 2019 era construcción doctrinal |

**No son cinco redacciones de lo mismo: son cinco objetos.** EEUU certifica el artefacto, Canadá prueba
el sistema, la UE regula quién puede pedirlo, India prescribe el formulario, China reparte la carga de
la prueba y Brasil tasa el procedimiento. **Una herramienta que «garantiza la cadena de custodia» no
responde a ninguna de las cinco preguntas**, porque cada una exige un entregable distinto.

**T116 — La oferta abierta sigue al FORMULARIO, y esto es RECONFIRMACIÓN por reproducción, no hallazgo.**
Existen **tres** proyectos abiertos que rellenan el §63(4) indio y **cero** que produzcan una
certificación de la FRE 902(14), pese a que EEUU concentra la mayor parte del gasto legal mundial. India
publicó un *Schedule*; EEUU tiene una práctica. El pase 21 de esta KB ya estableció que «la oferta
abierta sigue al formato publicado»: **se reproduce en un plano nuevo y se cuenta como evidencia, no
como descubrimiento**.

**T117 — El `sha` identifica el fichero; ni la etiqueta ni el tamaño lo identifican; y ninguno identifica
el grant.** Seis ficheros Apache-2.0 en este plano con **seis `sha` y cinco tamaños** (11.325 / 11.341 /
11.343 / 11.357 / 11.358 / 11.365 B). La diferencia entre los dos mayoritarios es, medida con `diff`,
**una línea en blanco inicial** (`1d0 < $`). Y el caso inverso: `MISP/MISP` y `TheHive-Project/TheHive`
llevan AGPL-3.0 con **el mismo número de bytes exacto (34.520)** y `sha` distintos
(`57c8ff33c9c0` / `76a97c878c9c`), siendo toda la diferencia **la posición de un salto de línea** en el
apéndice (`published by / the Free Software Foundation` vs `published / by the Free Software Foundation`).
★ **Cruce entre KBs confirmado**: gaming registró `projectfluent/fluent` en 11.358 B `cfc7749b96f6`,
**byte a byte el mismo fichero** que `timesketch`, `plaso`, `turbinia`, `grr` y `autopsy` aquí — segunda
coincidencia de `sha` entre industrias de la serie, y **sirvió para calibrar el instrumento contra un
registro propio anterior**.

**T118 — La contradicción operativa del plano, y es el argumento de venta.** El deber jurídico de
**demostrar integridad** empuja a hashear, registrar y re-verificar con herramientas automatizadas; y
**automatizar esas herramientas con un agente** es precisamente lo que la VSL convierte en obligación de
publicar fuente, lo que la AGPL de Velociraptor/Hayabusa/TheHive convierte en deber de red, y lo que
vendorizar el motor convierte en deber IPL/CPL. **Cumplir mejor la ley de la prueba empuja hacia el
stack cuyas licencias más restringen el entregable.** La salida no es evitar el stack: es **invocarlo
como proceso y hablar CASE-UCO**, quedándose del lado Apache de la frontera. Hoy ningún estudio mira
juntas la tabla de regímenes de prueba y la tabla de licencias del pipeline — y el defecto no está en
el repo del cliente, **está en la arquitectura del agente**.

### Huecos declarados de verdad (buscados y vacíos)

- **Chile**: búsqueda dirigida sobre cadena de custodia de evidencia digital devuelve fragmentos
  incompletos; **no se pudo nombrar el instrumento** ⇒ hueco honesto, no se rellena.
- **Japón, Corea del Sur y Australia**: la búsqueda dirigida de régimen de prueba electrónica
  **no devolvió nada utilizable** para los tres. En este plano APAC es **India y China**.
- **Argentina**: una fuente secundaria cita la **Resolución 232/2023** con protocolo de identificación,
  recolección, preservación y presentación de evidencia digital. **No verificado en el Boletín Oficial**
  ⇒ se cita como no verificado.
- **México**: Guía Nacional de Cadena de Custodia (SEGOB, 2015), un **Anexo 11 «Evidencia Digital»**
  oficial y la norma **NMX-I-289-NYCE-2016**; el **alcance exacto** de la norma sobre prueba judicial
  digital **no se confirmó**.
- **India, §63**: las fuentes **discrepan** sobre si el *Schedule* exige SHA-256 en exclusiva o admite
  también SHA-1 y MD5 ⇒ **se marca como disputado**. Y varios blogs afirman una sentencia del Tribunal
  Supremo de **mayo de 2026** que llamaría al hash «huella electrónica»: **no se localizó la sentencia;
  NO se afirma aquí**.
- **Cero** repos abiertos que calculen el **deber** (régimen aplicable → documento exigido) en cualquiera
  de las cinco jurisdicciones.

### Límites de verificación declarados como límites

El art. 52.1-style de fuentes primarias no se pudo abrir en todos los casos: la **FRE 902(14)** se leyó
de Cornell LII y del material del **Federal Judicial Center**, y el **Canada Evidence Act** de la
consolidación de Justice Canada, pero el texto de **s.31.3** llegó en fragmentos y parte de la
descripción procede de un borrador de primera lectura del proyecto C-6 ⇒ **confirmar la redacción
promulgada antes de citarla en un entregable**. Las cifras de estrellas de GitHub se marcan **`n/v`**:
`gh api` está denegado para repos fuera de la sesión y los *roundups* se contradicen (uno atribuía
205 K★ a un agente MIT; no se usa).

---

## 🆕 2026-12-04 (pase 23) — **el plano de la EJECUCIÓN: el artefacto obligatorio que NO recluta código, porque lo rellena el Estado**

### ★★★ La lección central, y **corrige por la mitad la regla de `enterprise` 36 en vez de repetirla**

`enterprise` 36 (impuesto mínimo global) formuló: **«el artefacto obligatorio recluta a la parte que
debe PROCESARLO, no a la que debe presentarlo»** — el obligado presenta una vez al año y compra,
mientras la administración que ingiere construye, y si tiene política de *coding in the open*,
construye en abierto y permisivo (los 10 repos Apache-2.0 de HMRC).

**Este plano es el caso que la rompe, y la rompe de forma informativa.** Los artefactos de la
ejecución transfronteriza son **tan obligatorios, tan estandarizados y tan legibles como la GIR**:
el **certificado del Anexo I del art. 53 del Reglamento 1215/2012**, el **título ejecutivo europeo**
(805/2004), la **orden europea de retención de cuentas** (655/2014), el **proceso monitorio europeo**
(1896/2006). Hay formulario único, hay ámbito plurinacional, hay un portal oficial que ayuda a
rellenarlos y **hay una obligación procesal de notificarlos antes de la primera medida de ejecución**.

**Y producen CERO oferta abierta. En los dos lados.** Medido: `European Enforcement Order` → **1**
repo en todo GitHub, y es un **informe de mercado de robótica**. `European Account Preservation
Order` → **0**. `zwangsvollstreckung` → **0**. Ni el obligado a presentarlo, ni el tribunal que lo
emite, ni la administración que lo recibe ha publicado nada.

**Mientras tanto, el paso ADYACENTE —que no es obligatorio para nadie, no tiene formulario y no tiene
plazo— tiene DIEZ implementaciones independientes en CINCO países:** localizar el patrimonio del
deudor leyendo los volcados de subastas judiciales (Italia 4, España 2, Argentina 1, Colombia 1,
Taiwán 1, EEUU 1).

> **FORMULACIÓN NUEVA PARA LA FLOTA: EL ARTEFACTO RECLUTA CÓDIGO SÓLO DONDE ALGUIEN TIENE QUE
> CALCULARLO. UN ARTEFACTO OBLIGATORIO QUE RELLENA EL ESTADO NO PRODUCE OFERTA ABIERTA, POR SEVERA QUE
> SEA LA OBLIGACIÓN — Y EL CÓDIGO APARECE EN EL PASO ADYACENTE DONDE UNA PARTE TIENE QUE *BUSCAR* EN UN
> VOLCADO PUBLICADO.**
>
> **El mecanismo, que es lo que lo hace predictivo:** el certificado del art. 53 **lo expide el tribunal
> de origen a instancia de parte**. La parte no computa nada — pide, espera y notifica. **No hay función
> que automatizar: hay un trámite que esperar.** El descubrimiento de activos es lo contrario: una
> búsqueda **no acotada**, sobre un volcado **grande y público**, que hay que repetir **indefinidamente
> en el tiempo** porque el patrimonio del deudor cambia. Eso es automatización pura, y por eso tiene
> diez autores que no se conocen entre sí.
>
> **Comparación con los tres planos hermanos, que ahora forman una serie coherente:** `retail` 23 (el
> deber recae en el comprador ⇒ el código aparece en el **reclamante**, que recupera una suma
> **computable**); `enterprise` 36 (el obligado **calcula** su *top-up tax* ⇒ hay motores, pobres pero
> hay, y el código de producción está en el **receptor** que ingiere); plano *fair-workweek* (todo
> artefacto del lado del trabajador). **En los tres casos anteriores había ALGO QUE CALCULAR. Aquí no
> lo hay, y la oferta abierta desaparece del eslabón obligatorio por completo.** El predictor correcto
> no es «¿hay un deber?» ni «¿quién lo procesa?», sino **«¿hay una CIFRA O UN DOCUMENTO QUE ALGUIEN
> TENGA QUE DERIVAR?»**.
>
> **FALSADOR REGISTRADO, concreto y comprobable:** un repositorio **permisivo, mantenido y con más de
> 20★** que **genere o valide** un certificado del Anexo I del art. 53, un título ejecutivo europeo o
> una orden europea de retención de cuentas. **Si aparece, esta formulación cae y vuelve la de
> `enterprise` 36.** Hoy el espacio está en cero medido, no en «no encontrado».

### ★★★ La trampa de homónimo cambia de NATURALEZA, y ésta sí empeora con el tiempo

Esta KB y la flota llevan registradas cuatro: `tenan`→*multi-tenant* (`retail` 23), `egress`→red
(`enterprise` 35), `GloBE`→el icono (`enterprise` 36) y `lien`⊂`c-lien-te` (esta KB, 373 falsos
positivos). **Las cuatro son colisiones del lenguaje ordinario, y por tanto estables.** Las de este
pase no lo son:

- `enforcement of judgments` → **19** aciertos, de los que **~11 son guardarraíles de agentes de IA**:
  «*enforces rules*», «*judgment layer*», «*judgment engine*», *sovereign core*. **Las dos palabras
  centrales del plano han sido absorbidas por el vocabulario de seguridad de agentes de 2026.**
- `garnishment` → **143**, y el acierto **más estrellado (244★, MIT) es un selector de COLOR** para
  contraste de texto. El segundo es *«garnish for your sassy css cocktails»*.
- `bailiff` → **115**, el más estrellado (23★) es un **asistente de reuniones con transcripción**.
- `monitorio` → **111**, **todos** `Monitor-IO`: el proceso monitorio europeo es invisible porque la
  palabra se parte en `monitor`+`io`.
- `exequatur` → **5**, y uno es literalmente *«un cortafuegos para agentes de pago con IA»*.

> **CORRECCIÓN A LA REGLA DE LA SONDA DE CONTROL, Y ES UN CAMBIO DE MÉTODO.** La regla vigente de la
> flota era «usa el término no ambiguo del plano como sonda de control y muestrea los aciertos».
> **Es insuficiente a partir de ahora: en un plano jurídico, el término INGLÉS no ambiguo de hoy puede
> estar consumido mañana, porque el vocabulario agéntico está colonizando activamente `enforce`,
> `judgment`, `authority`, `guardrail`, `sovereign`.** La sonda de control tiene que ser **un término
> legal de UNA palabra y en lengua NO INGLESA** — aquí `zwangsvollstreckung`, que da **0** y por eso
> vale. **Las cuatro trampas anteriores eran fotografías; ésta es una tendencia.**

### El eslabón que sí existe, y es el que esta KB ya había predicho dos pases antes

El **pase 20** formuló que «el Estado publica un VOLCADO, no un trámite». Este plano lo confirma en un
cuerpo normativo totalmente distinto **y añade la consecuencia económica**: cuando lo único público es
el volcado, **el volcado ES el mercado**. Los diez repos del plano no son diez productos: son diez
equipos resolviendo el mismo problema de ingesta sobre seis portales estatales distintos, **sin
licencia compartida, sin esquema común y sin ninguno de ellos tocando el derecho**. Es un **enjambre
de singletons**, exactamente la forma que `enterprise` 36 midió en Pilar Dos — con la diferencia de
que allí el enjambre estaba en el eslabón obligatorio y aquí está en el **informativo**.

### Contexto de industria de esta ventana (fuentes de proveedor y encuesta — leer como autodeclaradas)

- **Adopción, con las cifras en desacuerdo y los alcances distintos:** **79 %** de profesionales
  legales usando IA «de alguna forma» (Clio, Legal Trends, frente a 19 % en 2023) **vs 83 %**
  (Bloomberg Law, jun-2026) **vs 41 % de despachos** usando IA generativa (Thomson Reuters, *2026 AI in
  Professional Services*, frente a 28 % el año anterior). **La brecha no es ruido: es la diferencia
  entre el INDIVIDUO y la FIRMA**, y una cuarta fuente la mide directamente: **69 % de uso individual
  contra 34 % de adopción a nivel de despacho**. ⇒ **En un *engagement*, el comprador no es quien ya
  usa IA.**
- **Agéntico, la cifra que importa para esta KB: 15 %** de profesionales legales declara usar ya IA
  agéntica —sistemas que ejecutan varios pasos de forma autónoma— según Thomson Reuters.
- **Precisión, el dato que condiciona todo entregable: se reporta una tasa de alucinación del 17 % al
  33 %** en consultas de investigación jurídica **en herramientas específicamente legales**. ⚠️ Fuente
  secundaria, metodología no verificada: **no se cita en una propuesta sin el estudio primario**.
- **Mercado:** legaltech 2026 en **36,01 / 37,9 / 38,1 MM USD** según tres firmas distintas
  (dispersión **~1,06x**, la más estrecha que esta KB ha medido). Software de **cobro de deuda** 2026 en
  **5,28 / 5,57 / 6,51 MM USD** (tres firmas, **~1,23x**). ⚠️ **NINGUNA fuente aísla software de
  EJECUCIÓN de sentencias: la cifra del plano NO EXISTE y se dice en vez de rellenarla.**
- **Dirección del producto:** las fuentes coinciden en que la capa se desplaza **de agentes autónomos
  de propósito general hacia agentes EMPOTRADOS** en los sistemas de contratos y flujo de trabajo que
  el equipo legal ya usa, porque la confianza y la implantación suben cuando la IA es nativa del
  software existente. **Coincide con el reparto permisivo/copyleft de Free Law Project medido este
  pase: el valor está en el tooling que se empotra, no en la plataforma que se sustituye.**

### Límites de verificación declarados como límites

- ⚠️ **OCTAVO PASE CONSECUTIVO DE ESTA KB SIN NI UN TEXTO REGULATORIO PRIMARIO.** Este pase intentó
  romper la serie y falló por red, no por desidia: **`www.hcch.net` NO RESUELVE desde esta red**
  (`getaddrinfo ENOTFOUND`), de modo que **la tabla de estado oficial del Convenio de La Haya de 2019 no
  se pudo leer**, y `eur-lex.europa.eu` sigue sin resolver (ya registrado por los pases 21 y 22 de esta
  KB y por `enterprise` 35 / `retail` 23). **TODA fecha de entrada en vigor, ratificación y umbral de
  este pase procede de fuentes SECUNDARIAS (guías de despacho y enciclopedia) y debe confirmarse en la
  tabla de estado de la HCCH y en EUR-Lex antes de citarse en un entregable.** Se dejó de probar más
  dominios en cuanto el primero falló, por indicación del propio entorno.
- ⚠️ **Cifras de estrellas:** tomadas de `search/repositories` en el momento del pase, que **sí**
  funciona para repos fuera de la sesión; `gh api repos/{owner}/{repo}` sigue **denegado**. Las ★ de los
  repos de `freelawproject` marcadas «(API)» en `repos/foundations.md` tienen licencia **del canal API
  únicamente, sin lectura de bytes** — están etiquetadas como tales y no se presentan como verificadas
  por dos canales.
- ★ **DOS FALLOS DE MI PROPIO INSTRUMENTO, DECLARADOS PORQUE CAMBIAN EL MÉTODO.** **(a)** Mi detector de
  licencia buscaba `ISC` entre otras cadenas y **disparó dentro de la palabra `dISClaimer`**,
  etiquetando `freelawproject/juriscraper` como ISC cuando es **BSD-2-Clause** (resuelto leyendo el
  fichero, no confiando en el detector). **Es la misma clase de error que `enterprise` 36 registró con
  las líneas canónicas de Apache y GPL: un detector de licencias tiene que casar contra TÍTULOS DE
  LICENCIA, no contra subcadenas que viven dentro de palabras del cuerpo.** **(b)** Mi script medía el
  tamaño con `printf '%s'`, que **elimina el salto de línea final**, introduciendo un sesgo sistemático
  de **−1 B** en todo fichero que termina en `\n`. Eso hizo que el Apache-2.0 **canónico** de
  `zh-xx/legal-assistant-skills` pareciera **un byte por debajo** del canónico. **Re-medido con `wc -c`:
  son 11.357 B exactos y su `sha256-12` es `c71d239df917`, byte a byte idéntico al canónico** — que esta
  KB ya tenía registrado dos veces (`cado-security/cloudgrep`, `calebevans/mulder`) y la KB de
  `enterprise` trece. **Un sesgo de 1 B en el instrumento casi produjo un hallazgo falso sobre el
  fichero de licencia más común del mundo.**

## 🆕 2026-12-04 (pase 24) — **el plano de la ACCIÓN COLECTIVA: el artefacto obligatorio recluta al procesador SOLO si el procesador rinde cuentas en público**

### 💠 57. `T119` — La regla de `enterprise` 36 era medio cierta, y la variable que faltaba es **pública contra privada**

`enterprise` 36 midió el impuesto mínimo global y concluyó: **el artefacto obligatorio recluta a la
parte que debe PROCESARLO, no a la que debe presentarlo.** HMRC publicó **10 repos Apache-2.0** para
ingerir la GIR; los obligados a presentarla produjeron un enjambre de *singletons* inservibles.

Este plano tiene la **misma forma** —artefacto obligatorio, estandarizado, con plazo y aprobación
judicial: aviso de *opt-out*, formulario de reclamación, divulgación del financiador, informe de
administración— y **el resultado se invierte**:

| | `enterprise` 36 (GIR / Pilar Dos) | `legal` 24 (acción colectiva) |
|---|---|---|
| Quién presenta | grupo multinacional (privado) | reclamante / representante del grupo |
| Quién procesa | **administración tributaria (pública)** | **administrador de *settlement* (privado, pagado por tramitar)** |
| Código del lado del presentador | enjambre de *singletons*, 9/10 con ≤1★ | **14 repos reales, 8 permisivos, 3 con push esta semana** |
| Código del lado del procesador | **10 repos Apache-2.0 de HMRC** | **CERO. El único que existe es de 2015-08-09** |

> **Formulación corregida: EL ARTEFACTO OBLIGATORIO RECLUTA AL PROCESADOR *SOLO SI EL PROCESADOR
> RINDE CUENTAS PÚBLICAMENTE*.** El eje no es *presentador contra procesador*, es **público contra
> privado**. Una administración con mandato legal, plazo y rendición de cuentas construye —y, con
> política de *coding in the open*, construye en abierto y permisivo—. Un **proveedor privado cuya
> ventaja competitiva ES su tramitación no publica una línea**, aunque el artefacto que procesa sea
> idéntico en obligatoriedad y formato. Con una sola variable se explican los dos casos; sin ella,
> `enterprise` 36 era una generalización sobre un único punto.
>
> **FALSADOR REGISTRADO:** un administrador de *settlements* privado —Epiq, Angeion, Simpluris,
> Kroll o equivalente— que publique en abierto y con licencia permisiva su tramitación de
> reclamaciones, deduplicación o distribución *pro rata*. Si aparece, esta formulación cae.

### 💠 58. `T120` — El mecanismo económico, y está medido: **el procesador no cobra por maximizar reclamaciones**

El administrador de un *settlement* se retribuye **por tramitar**, no por el porcentaje de miembros
del grupo que cobran. La consecuencia es medible y es el plano entero:

- Tasa de reclamación mediana en *settlements* de consumo: **~9 %**, media ponderada **~4 %** sobre
  149 acuerdos. ⚠️ **Fuente: informe del *staff* de la FTC de 2019. NO SE LOCALIZÓ NINGUNA CIFRA DE
  2026** en las búsquedas de este pase: **no presentar el 9 % como dato actual.**
- Y sin embargo, calculado sobre el registro abierto de 265 *settlements* de este pase:
  **68,2 % (176 de 258 con valor) no exige prueba de compra obligatoria** (81 «No proof needed» +
  95 «Proof optional» contra 82 «Proof required»).

> **Dos tercios del dinero están abiertos sin documentación y nueve de cada diez personas no lo
> cobran.** El cuello de botella del plano **no es documental, es de DESCUBRIMIENTO**. Por eso todo
> el código abierto del plano está del lado del reclamante: es la única parte con un incentivo no
> atendido y una suma recuperable computable. **Confirma `retail` 23** (el código aparece donde hay
> una suma recuperable y computable para quien reclama) **en un cuerpo de derecho completamente
> distinto: cuarta reproducción de esa regla en la flota.**

### 💠 59. `T121` — **El cronograma europeo del plano se movió dos veces en 2026, y el segundo movimiento anula el primero en la práctica**

La Directiva (UE) 2020/1828 de acciones de representación está en vigor desde el 24-dic-2020,
transposición debida el **25-dic-2022** y aplicación desde el **25-jun-2023**. Lo que cambió este
año es a **qué normas** se puede aplicar:

1. **El art. 110 del Reglamento (UE) 2024/1689 (Reglamento de IA) añade el propio Reglamento de IA
   al Anexo I de la Directiva 2020/1828**, con efecto referido al **2-ago-2026**. Es decir: desde
   hace cuatro meses, **una infracción del Reglamento de IA que dañe a consumidores es accionable
   por una acción de representación colectiva**, ejercitada por **entidades habilitadas** que deben
   actuar **sin ánimo de lucro**.
2. **Pero el *Digital Omnibus* retrasó las obligaciones de alto riesgo** al **2-dic-2027** (Anexo
   III) y al **2-ago-2028** (Anexo I). **Lo único exigible hoy —y por tanto lo único accionable
   colectivamente hoy— son los deberes de transparencia del art. 50, aplicables desde el
   2-ago-2026.**

> **La tendencia, y es la que hay que decir en una propuesta: el vehículo de ejecución colectiva del
> Reglamento de IA YA ESTÁ ARMADO Y LA MUNICIÓN DE ALTO RIESGO NO LLEGA HASTA 2027-2028.** Una
> reclamación colectiva europea sobre IA en 2026 solo puede apoyarse en **transparencia del art.
> 50**, no en los deberes de sistema de alto riesgo. Vender hoy «exposición a demanda colectiva por
> alto riesgo» es vender un riesgo que empieza dentro de **doce meses como mínimo**.
>
> ⚠️ **Toda esta entrada procede de comentario de despacho y de agregadores del Reglamento de IA.
> `eur-lex.europa.eu` NO RESUELVE DESDE ESTA RED** —ya registrado por los pases 21, 22 y 23 de esta
> KB y por `enterprise` 35/36 y `retail` 23: **DUODÉCIMO pase consecutivo de la flota sin texto
> regulatorio primario**—. **La fecha de aplicación de la modificación del Anexo I debe confirmarse
> en el texto consolidado del DOUE antes de citarse en un entregable.** Tampoco se obtuvo un
> recuento verificado de Estados miembros con transposición completa a dic-2026: el único rastreador
> alcanzado da Austria como completa (ley de 11-jul-2024) y **al menos un Estado sin transponer, sin
> nombrarlo, con metadatos de ~8 meses**.

### 💠 60. `T122` — El artefacto que la reforma quiere imponer **tiene cero implementaciones abiertas, en las dos orillas a la vez**

Las dos reformas vivas del plano piden **lo mismo** y no se han coordinado:

- **Reino Unido:** el informe final del *Civil Justice Council* (jun-2025) recomienda que, al
  certificarse un procedimiento colectivo de *opt-out* financiado, **el aviso de *opt-out* declare
  que hay financiación, el nombre y datos del financiador y su retorno aprobado en caso de éxito**,
  modificando tanto la CPR Parte 19 como las *CAT Rules*.
- **Estados Unidos:** la *Litigation Funding Transparency Act of 2026* (**S. 3826**, 119º Congreso,
  presentada en feb-2026) exigiría divulgar la financiación en **acciones colectivas, MDL y
  procedimientos federales coordinados de 100 casos o más**.

**Censo del artefacto en GitHub: `litigation funding disclosure` → 0 repos. `funder return
calculator` → 14, y las catorce son calculadoras de fondos de inversión. `damages based agreement`
→ 28, y las veintiocho son volcados del ToS de Google Analytics y ficheros de licencia.**

> **Un campo obligatorio de un aviso judicial, pedido simultáneamente por el regulador británico y
> por un proyecto de ley federal estadounidense, con CERO implementaciones abiertas en el mundo.**
> Es el hueco más limpio del plano (Receta `P85`). ⚠️ Y hay que decir el estado real: **la reforma
> británica NO está legislada** — el discurso del Trono del **13-may-2026** incluyó proyectos de
> modernización judicial, competencia, crecimiento regulatorio y servicios financieros, y **ninguna
> medida sobre financiación de litigios**, pese al compromiso del Gobierno de dic-2025 de revertir
> *PACCAR* por ley. **No cotizar como obligación vigente: es obligación anunciada.**

### 💠 61. `T123` — **El cuarto homónimo consecutivo de la flota, y ya no es una anécdota del método: es una propiedad del instrumento**

| Pase | Término del plano | Resultados | Qué eran en realidad |
|---|---|---|---|
| `retail` 23 | `tenan` | 15 | todos «multi-tenant» |
| `enterprise` 35 | `egress` | 64 | todos egreso de **red** |
| `enterprise` 36 | `GloBE` | 244 | todos el **icono** `globe` de Odoo |
| **`legal` 24** | **`cy pres`** | **920** | **`cyber*`, Cypress, `cygwin`, `cypher` — `cy` como prefijo** |
| **`legal` 24** | **`class certification`** | **1229** | **certificados SSL, PKI de Dogtag, HackerRank** |

**Este pase rompe el récord por dos vías.** Primera: `cy pres` es **la doctrina que decide a dónde
va el dinero que nadie reclama** —el término con más dinero asociado del plano— y tiene **920
resultados y ningún acierto**. Segunda: **es el primer pase en que caen los DOS términos centrales
a la vez**, porque ambos están hechos con las palabras más sobrecargadas que existen en
programación: `class`, `action`, `certification`, `fund`, `claim`.

> **REGLA ENDURECIDA: cuando el término del plano está construido con palabras que son TIPOS O
> VERBOS DEL LENGUAJE, el recuento no es ruidoso — es INSERVIBLE, y un censo ingenuo declara
> COBERTURA MASIVA sobre un plano que está en CERO.** Hay que anclar sobre un término que **no
> exista en informática** (aquí funcionaron `proof_required`, `ação civil pública`, `opt-out
> notice`) y **muestrear siempre los aciertos, jamás contarlos**. Cuatro pases, cuatro industrias,
> cuatro veces el mismo fallo: **esto ya no se verifica a posteriori, se diseña desde el principio.**

### 💠 62. `T124` — **La entrada en vigor del código procesal mexicano no es una fecha: es una DECLARATORIA por jurisdicción**

El **Código Nacional de Procedimientos Civiles y Familiares** (CNPCyF) sustituye la regulación
federal de acciones colectivas, y su entrada en vigor **no es un evento único**:

- Es **gradual**, mediante **declaratoria** del Congreso de la Unión a solicitud del Poder Judicial
  de la Federación en el orden federal, y **de cada congreso local** en las entidades federativas.
- Entre la declaratoria y la entrada en vigor median **como máximo 120 días naturales**.
- Si no se emite la declaratoria, la entrada en vigor ocurre de todos modos, y **no puede exceder
  del 1-abr-2027** — a **cuatro meses** de este pase.
- Los procedimientos ya en trámite siguen la ley vigente al iniciarse, salvo acuerdo de las partes.
- Última reforma del texto publicada en el **DOF 15-ene-2026**: la norma **sigue moviéndose**.

> **Un sistema de este plano en México tiene que responder, por entidad federativa y por fecha de
> inicio del procedimiento, QUÉ CÓDIGO APLICA — y la respuesta cambia con una declaratoria que el
> sistema no controla.** Es el mismo patrón que `enterprise` 36 midió en Japón («la elegibilidad
> depende del ejercicio, no del grupo») y en la GIR revisada de la OCDE («dos formatos simultáneos y
> una fecha de activación que no controlas»): **TERCERA reproducción en la flota del artefacto con
> DOBLE RÉGIMEN VIGENTE A LA VEZ.** No es una peculiaridad mexicana, es la forma que toma toda
> transición procesal grande. ⚠️ Un dato secundario que **no se pudo confirmar en el DOF y que NO
> debe citarse**: que el mínimo de integrantes del grupo baje de **30 a 15**. Aparece en una guía de
> despacho y **no** en los textos oficiales alcanzados.

### Huecos declarados de este pase (buscados, no supuestos)

- ⚠️ **`eur-lex.europa.eu` no resuelve desde esta red.** Duodécimo pase consecutivo de la flota sin
  texto regulatorio primario. **Todo dato de la Directiva 2020/1828 y del art. 110 del Reglamento de
  IA es SECUNDARIO.**
- ⚠️ **LATAM: la búsqueda regional genérica no devolvió NADA pertinente.** `acciones colectivas
  América Latina 2026 Brasil ação civil pública México Colombia acción de grupo reforma` devolvió
  observatorios fiscales, planes de trabajo del SELA y reforma laboral argentina. **El material de
  México y Brasil de este pase sale de búsquedas NACIONALES dirigidas, hechas después de registrar
  el vacío.** La consulta regional agregada **no funciona** en este plano: hay que ir país a país.
- **Colombia:** la acción de grupo (Ley 472 de 1998) **no se verificó** en este pase.
  **Argentina, Chile, Perú, Uruguay y Centroamérica: no localizados.**
- **Brasil:** no se localizó **ningún proyecto de ley de 2026** que reforme la Ley 7.347/1985, ni
  resolución ni plataforma del **CNJ** para un *cadastro nacional de processos coletivos*.
- ⚠️ **Discrepancia de cita sin resolver:** la sentencia australiana *Kain v R&B Investments* aparece
  como **[2025] HCA 28** en una fuente y **[2025] HCA 26** en otra. **No citar ninguna de las dos
  hasta comprobarlo en AustLII.**
- **No se localizó ninguna cifra de tasa de reclamación posterior a 2019.**

## 🆕 2026-12-05 (pase 25) — **el plano de la SUCESIÓN: el artefacto obligatorio recluta al procesador PÚBLICO, y ésta es la confirmación más limpia de la regla porque los dos lados se miden en el MISMO plano**

### 💠 63. `T125` — **La regla de `enterprise` 36 / `legal` 24 se CONFIRMA, y por primera vez con las dos mitades dentro de una sola industria**

`legal` 24 dejó la regla así: **el artefacto obligatorio recluta al procesador *sólo si el procesador
rinde cuentas públicamente*.** Hasta ahora se había probado comparando **planos distintos** (el
impuesto mínimo global contra la acción colectiva). Este plano la prueba **dentro de sí mismo**,
porque la sucesión tiene procesador público (el registro de *probate*) y presentador privado (el
albacea) **a la vez**.

| | Lado **PÚBLICO** (procesa: el registro) | Lado **PRIVADO** (presenta: albacea / heredero) |
|---|---|---|
| Quién | HM Courts & Tribunals Service | particulares y despachos |
| Repos | **41** (`org:hmcts probate`), **9 vivos** | 9 medidos |
| Licencia | **MIT en los 9** | **8 de 9 SIN LICENCIA** |
| Actividad | **7 empujados el 2026-12-04** | mayoría dormidos o de un solo autor |
| Volumen | **1.670 ficheros de fuente** sólo en `probate-back-office` | `death-binder` **1 fichero**, `executor-101` **4**, `Successioni` **7** |

> **La regla predice bien y con fuerza: el procesador público publicó el trámite completo en MIT; el
> presentador privado produjo un archipiélago de 1–7 ficheros sin licencia.** Es la **tercera**
> medición de la regla (`enterprise` 36 positiva, `legal` 24 invertida, `legal` 25 positiva) y la
> primera con control interno. **No la vendas como nueva: es confirmación, y lo que aporta es el
> control dentro del mismo plano.**

### 💠 64. `T126` — **La capa agéntica del plano está DUPLICADA con licencias opuestas, y la que parece abierta es la propietaria**

Dos bibliotecas de *skills* cubren el mismo derecho sucesorio, y sólo una se puede usar:

| | [`DerechoVirtual/…`](https://github.com/DerechoVirtual/formularios-herencias-y-donaciones) ×4 | [`ThomasMoreAI/legal-skills-open`](https://github.com/ThomasMoreAI/legal-skills-open) |
|---|---|---|
| Forma | repo público, `skills/<n>/SKILL.md`, `LICENSE` en raíz | ídem, a gran escala |
| API de GitHub | `NOASSERTION` | **Apache-2.0** |
| `LICENSE` **leído** | **693 B: «Todos los derechos reservados»**, prohíbe copiar/modificar/redistribuir | Apache-2.0 íntegra |
| Empujado | **2026-12-04** | activo |
| Cobertura | litigio sucesorio **español**, 25 `SKILL.md` | 39 jurisdicciones; **sucesión medida: 14 `succession`, 16 `testament`, 73 `estate`** |

**Lección operativa:** las dos son indistinguibles por forma, por *topic* y por buscador. **Sólo
leer el fichero las separa.** Y la propietaria es la **más específica y la más fresca**, que es justo
la que un ingeniero con prisa elegiría.

### 💠 65. `T127` — **El reparto regional de la única biblioteca permisiva está invertido respecto a la demanda: Alemania 7, continente americano 3, APAC 0, LATAM 0**

Medido dentro del árbol clonado de `legal-skills-open`:

| Región | *Skills* sucesorias | Detalle |
|---|---|---|
| **EMEA** | **~22 ficheros** | DE **7 skills**, FR 5 fich., LU 4, CH 2, EE 1, ES 1, IT 1 |
| **North America** | **3** | US: `last-will-and-testament`, reglas de *probate* de California, `tx-probate.md` |
| **APAC** | **0** | — |
| **LATAM** | **0** | — |

**Alemania sola supera a todo el continente americano.** Y el único activo de código de LATAM del
plano entero es [`emmiudos/mcp-itcmd-custas`](https://github.com/emmiudos/mcp-itcmd-custas) (MIT),
un servidor MCP del **ITCMD** brasileño. **APAC no tiene ni uno, en el mismo trimestre en que Japón
corre hacia un plazo legal obligatorio (ver `T129`).**

### 💠 66. `T128` — **Un solo plano, CUATRO fuentes de homónimo distintas, y una vive DENTRO de la biblioteca que esta KB recomienda**

`T123` (pase 24) declaró que el homónimo es **una propiedad del instrumento**, no una anécdota.
Este pase lo confirma y añade el caso peor: **cuatro colisiones simultáneas sobre un solo plano.**

| Término del plano | Resultados | Qué eran en realidad |
|---|---|---|
| `estate` (en la KB, `-w`) | 11 | **«el estate»** = parque de repos de una organización |
| `estate planning` / `estate administration` | 958 / 89 | **inmobiliaria** (`real estate`): CRM, portales, *listings* |
| `inheritance` | 455 | **herencia de la POO**: tutoriales de C#/Java (83★, 79★, 63★ los tres primeros) |
| `end of life planning` | 93 | **el guion de *Bee Movie***: 4 de los 8 primeros («According to all known laws of aviation…») |
| `succession` | — | **sucesión de CONSEJERO DELEGADO**: `us/corporate/skills/design-ceo-succession-plan` |

> **La quinta fila es la que importa: el falso positivo está DENTRO de `legal-skills-open`, la
> biblioteca Apache-2.0 que esta KB recomienda.** Un censo que cuente ficheros con `succession` en
> el nombre para medir cobertura sucesoria **se cuenta a sí mismo una *skill* de gobierno
> corporativo.** Por eso el desglose de `T127` se hizo **leyendo las rutas una por una**, no contando.

### 💠 67. `T129` — **El instrumento operativo del plano es japonés, y su plazo vence en menos de cuatro meses**

**Japón hizo OBLIGATORIA la inscripción sucesoria de inmuebles el 1-abr-2024** (Ley de Registro de
la Propiedad Inmobiliaria, **art. 76-2**): plazo de **3 años** desde el fallecimiento o desde que el
heredero lo conoce, y **multa administrativa de hasta ¥100.000** (**art. 164**) sin causa
justificada. Existe una vía simplificada, la **inscripción por declaración de heredero**
(相続人申告登記, **art. 76-3**).

> **Lo urgente, y es un dato de calendario, no de opinión: para las sucesiones ANTERIORES a la
> entrada en vigor, el plazo es de 3 años desde ésta, es decir el 31-mar-2027 — a menos de CUATRO
> MESES de este pase.** Un país entero con un atasco de títulos sin inscribir y una fecha límite
> legal, y **CERO *skills* sucesorias de APAC** en la única biblioteca permisiva del plano (`T127`).

El resto de APAC, medido: **India** — una enmienda de 2025 **suprimió el art. 213 de la Indian
Succession Act**, que hacía obligatorio el *probate* en ciertos supuestos; el *probate* **subsiste
como voluntario** (art. 276 y ss.). La sucesión de activos digitales sigue sin marco, y el
«nominado digital» del art. 14 de la DPDP Act **no sustituye** al derecho sucesorio. **China** —
Código Civil, Libro VI: el **art. 1133** admite el **fideicomiso testamentario**, y el testamento
notarial **perdió su prioridad automática** (rige el último testamento válido), al contrario que
bajo la Ley de Sucesiones de 1985. **Corea del Sur: NO MEDIDA** (la consulta no devolvió nada y **no
se corrió consulta en coreano** — por el precedente de `gaming` 37, eso probablemente deja material
sobre la mesa).

### 💠 68. `T130` — **Dos causas distintas de «hash de licencia distinto» sin que los términos cambien: la cosecha y el REPLEGADO**

`gaming` 37 estableció que un desvío de **~2 bytes sobre líneas idénticas** es **cosecha** (texto de
la FSF anterior a HTTPS), no modificación. Este pase añade la segunda causa, con prueba:

| | `gaming` 37 (cosecha) | `legal` 25 (replegado) |
|---|---|---|
| Desvío | ~2 B | **+23 a +38 B** |
| Recuento de líneas | **idéntico** (674 iguales, 4 URL) | **DISTINTO: 9 contra 21** |
| Causa | `http://` → `https://` en fsf.org/gnu.org | **párrafos sin replegar + título `The MIT License (MIT)` en vez de `MIT License`** |
| Términos | intactos | **intactos** |

**Corolario medido y útil:** replegar cambia **un espacio por un salto de línea**, 1 byte por 1 byte,
así que **el recuento de bytes es invariante al replegado pero el hash NO lo es**. Una receta que
preserva saltos da **1.021 B para HMCTS y para la canónica con DOS hashes distintos**; sólo
colapsando los saltos a espacios se obtiene **un hash único**.

**Constante MIT confirmada en la CUARTA industria: 1.020 B / `fe2a9817987f`, 10/10 en este pase,
sobre SIETE longitudes crudas distintas** (1.065, 1.066, 1.067, 1.071, 1.081, 1.082 y **1.104** B).
**Constante GPL-3.0: raw 35.149 B, 2/2**, idéntica a la de `gaming` 37; su hash invariante bajo mi
receta es `972a178adada` / 34.283 B, y **no afirmo que iguale el `ebd05ddbbfe1` del handoff porque el
anclaje de la línea `Copyright` difiere: el valor de la constante es propiedad de la receta.**

### 💠 69. `T131` — **TRAMPA DE INSTRUMENTO NUEVA: un «`LICENSE` de 14 bytes» es el cuerpo de un 404**

[`siftikaur12/settle`](https://github.com/siftikaur12/settle) parecía traer una licencia minúscula.
Los 14 bytes son la cadena literal **`404: Not Found`**. Un `curl` que mide `wc -c` **sin comprobar
`http_code`** convierte cada repo sin licencia en un repo con licencia exótica de 14 B.
**Regla: comprueba siempre `%{http_code}` antes de medir el fichero. Aplica a las doce industrias.**

### 🔴 HUECO DE CANAL — **DECIMOSEXTO PASE CONSECUTIVO SIN TEXTO REGULATORIO PRIMARIO, Y ESTE PASE CIERRA LA CAUSA**

El pase 21 registró el defecto como **«HTTP 000 por el proxy»**, lo que sugería una negativa del
proxy y, por tanto, que reintentar o cambiar de receta podría funcionar. **Eso es falso, y aquí
está la medición que lo cierra:**

| Host | Resolución DNS | HTTP |
|---|---|---|
| `eur-lex.europa.eu`, `e-justice.europa.eu` | **NO RESUELVE** | — |
| `www.dof.gob.mx`, `www.cnj.jus.br`, `www.registrocivil.cl` | **NO RESUELVE** | — |
| `www.moj.go.jp`, `www.law.go.kr`, `indiacode.nic.in`, `www.npc.gov.cn` | **NO RESUELVE** | — |
| `github.com`, `api.github.com`, `raw.githubusercontent.com` | ok | 400 / **200** / 301 |

> **DIAGNÓSTICO DEFINITIVO: los 9 hosts regulatorios fallan en la RESOLUCIÓN DE NOMBRES, no en el
> transporte. Están fuera de la lista de dominios permitidos de la sesión. GitHub sí resuelve. NO ES
> UN PROXY INTERMITENTE, NO ES UN HTTP 000 Y NINGÚN REINTENTO LO VA A ARREGLAR: la solución es
> cambiar la configuración de red de la sesión.** **Dejad de gastar llamadas en reintentarlo en las
> doce industrias, y pedid el cambio de configuración.** Esto **cierra** una pregunta que esta KB ha
> reabierto 16 veces.

**Consecuencia honesta sobre TODO el regulatorio de este pase:** el Reglamento (UE) 650/2012 y su
certificado sucesorio europeo, la RUFADAA, el art. 76-2 y el art. 164 japoneses, el art. 213 indio,
el art. 1133 chino, las Resoluciones CNJ 695/2026, 571/2024 y 35/2007, la Lei 11.441/2007, la Ley
19.903 chilena y el CNPCF mexicano **son FRAGMENTO DE BÚSQUEDA CON FUENTE NOMBRADA, no lectura de
byte. No los presentes como texto leído.**

### Huecos declarados de este pase (buscados, no supuestos)

- **Corea del Sur, Australia y Nueva Zelanda: no medidos.** No se corrió consulta en coreano ni en
  japonés; la pata japonesa se obtuvo **en inglés**, y por el precedente de `gaming` 37 eso
  probablemente deja material sobre la mesa.
- **Colombia, Argentina, Perú y Uruguay: no medidos.** La pata LATAM se corrió sobre Brasil, Chile y
  México; **ninguno se presenta como «LATAM» en conjunto**.
- **RUFADAA: divergencia sin resolver.** Una fuente da **47 estados + DC**, otra **48**. Massachusetts
  aparece como **promulgada a finales de 2024** en una fuente y como **H.4639/S.1110 aún pendientes
  a 4-ago-2026** en otra. Delaware conservaría la UFADAA de 2014 y California estaría limitada a la
  revelación sobre usuarios fallecidos. Oklahoma, contradictoria. **El mapa de la Uniform Law
  Commission NO se leyó.**
- **México: divergencia sin resolver.** Una fuente da el **CNPCF vigente en CDMX desde el
  1-jun-2026**; otra sigue citando los **arts. 872–884 del CPC** local. **El DOF no se abrió** (ver
  el hueco de canal). Era la lectura obligada que fijó el pase 24 y **no se pudo cumplir por DNS.**
- **Brasil: fechas divergentes** en la Resolución CNJ 695/2026 (publicación 26-ago-2026 en una
  fuente, vigencia 28-ago en otra). **El sitio del CNJ no se abrió** — la otra lectura obligada del
  pase 24, también bloqueada por DNS.
- **Chile: coste divergente** de la posesión efectiva (gratuita, frente a gratuita hasta 15 UTA).
- **No se verificó** si el certificado sucesorio europeo ha tenido cambio digital en 2026: EUR-Lex
  da la versión consolidada de 2012 **según el buscador**, no según lectura.

## 🆕 2026-12-05 (pase 26) — **el plano de la INSOLVENCIA TRANSFRONTERIZA: el artefacto obligatorio recluta al OBSERVADOR y abandona a la PARTE, y la API de licencias premia la plantilla vacía y castiga al autor cuidadoso**

### 💠 70. `T132` — **El ecosistema abierto de un plano puede estar construido entero del lado equivocado, y aquí está medido**

Esta KB cubrió este plano una vez, en el pase 13, con `P18`: **«¿está insolvente mi contraparte?»**.
Lo que no se había medido es el otro lado del mismo hecho: **«soy acreedor en un procedimiento
abierto, presento mi crédito y alguien calcula cuánto me toca»**. Medido hoy:

| | Lado **OBSERVADOR** | Lado **PARTE** |
|---|---|---|
| Pregunta | ¿está X insolvente? | ¿cuánto me toca y cuándo presento? |
| Repos | **11 servidores MCP** (de 21 que devuelve `insolvency MCP`, **11 empujados desde el 1-nov-2026**) + **10 raspadores alemanes** + envoltorios CZ/NL/UK | **1 en todo GitHub** |
| Licencia | **abrumadoramente MIT** | **MIT** |
| Censos de apoyo | — | `proof of claim bankruptcy` **0**, `creditor claim register` **0**, `claims register insolvency` **1**, `insolvency agent LLM` **0** |

⇒ **La regla, y es nueva: cuando un plano tiene un lado que consume información y un lado que
produce una decisión patrimonial, el código abierto aparece primero —y a veces sólo— del lado que
consume. El lado que decide quién cobra no tiene mercado abierto porque su error no es un informe
malo, es un pago mal hecho.** Esto refina la regla de `enterprise` 36 / `legal` 24 («el artefacto
obligatorio recluta al procesador sólo si el procesador rinde cuentas en público»): aquí el
procesador **sí** rinde cuentas en público (la tabla de reparto se somete al juzgado) **y aun así no
recluta código**, porque el que la produce es un profesional designado caso a caso, no una
institución permanente. ⇒ **La rendición de cuentas pública es necesaria y NO suficiente: hace falta
además que el procesador sea un sujeto ESTABLE.**

### 💠 71. `T133` — **Cuatro Estados, cuatro cosas distintas publicadas del MISMO plano, y ninguno publica el reparto**

| Estado | Qué publicó | Licencia (bytes) |
|---|---|---|
| **UK** (Insolvency Service) | **la plataforma** y el **motor de cálculo de indemnizaciones** | **MIT** los dos · pero el **registro** (`inss-individualinsolvencyregister`, `inss-fip`): **sin licencia** |
| **UK** (Companies House) | **dos** API de insolvencia | **MIT** `insolvency-data-api` · **sin licencia** `insolvency-api` |
| **EE. UU.** (US Trustee) | **la supervisión**, empujada hoy | **dominio público + CC0 1.0 mundial**, contribuciones incluidas |
| **Alemania** | **un tablón de anuncios, sin código** | 10 raspadores de terceros: **5 MIT / 5 sin licencia** |
| **UE** | **un formulario y una especificación de interconexión, sin código** | `insolvency interconnection` **0 repos** · `e-justice insolvency` **0 repos** |
| **Japón** | **nada: lo publicó un abogado** | **MIT** |
| **Brasil** | **nada** | el único sistema real es **GPL-3.0** y está dormido desde 2020 |

⇒ **Dos lecturas que se venden solas.** (a) **El arco de EE. UU. cabe en dos URLs de una
organización**: en 2022 publicó la *petición* de un sistema moderno de gestión de casos (sin
licencia) y en 2026 publica el sistema de supervisión, **empujado el mismo día de este pase**, bajo
la concesión más permisiva que existe. (b) **La incoherencia intra-organismo es la norma, no la
excepción**: el mismo organismo británico publica la plataforma en MIT y el registro sin licencia,
y Companies House tiene dos repos del mismo plano con concesiones opuestas. ⇒ **Nunca inferir la
política de licencia de una organización a partir de uno de sus repos: en este plano, dos de dos
organismos se contradicen a sí mismos.**

### 💠 72. `T134` — **La inversión del instrumento: LATAM va SEIS AÑOS por delante en la norma y tiene cero código**

| Región | Instrumento de insolvencia transfronteriza | Estado medido |
|---|---|---|
| **LATAM** | **Brasil: Ley Modelo UNCITRAL ya incorporada** — Lei 14.112/2020, como **Cap. VI-A de la Lei 11.101/2005**, «casi sin adaptación»; sistema **mixto** (principal + secundarios); el objeto del reconocimiento es **el procedimiento extranjero**, no una decisión | **vigente desde 2020** |
| **APAC** | **India: s. 240C** (IBC (Amendment) Act 2026, sanción presidencial **6-abr-2026**) habilita al Gobierno a regular el procedimiento transfronterizo | 🔴 **promulgado y NO operativo al 2-dic-2026** — y **no es adopción automática** de la Ley Modelo |
| **APAC** | **Malasia: Cross-Border Insolvency Act 2026** — sanción real **20-ene-2026**, publicada **30-ene-2026**, en vigor **28-ago-2026** | vigente, **sólo insolvencia societaria** |
| **APAC** | **Singapur**: Ley Modelo adoptada en **2017**, vía **IRDA 2018, s. 252 y Tercer Anexo** | vigente |
| **APAC** | **Indonesia**: no promulgada al **19-jun-2026** | pendiente |
| **EMEA** | **Reg. (UE) 2015/848** + interconexión de registros (art. 25, especificaciones del **Reg. 2019/917**) + **Directiva (UE) 2026/799**, en vigor **21-abr-2026** | vigente |

⇒ **Esto repite, en otra industria y otro plano, el hallazgo de `gaming` 38 (PLD vs. CDC brasileño de
1990): el instrumento más antiguo y más completo es el latinoamericano, y la conclusión comercial es
la misma — la ventaja de LATAM es EXPORTABLE, no un descuento de *nearshore*.** Segunda
confirmación del patrón, ahora en `legal`. **Y el corolario propio de este plano: la ventaja de
instrumento de LATAM convive con un déficit de código TOTAL** (`recuperacao judicial` ≈ 20 repos,
máx. 2★, ninguno permisivo; `concurso mercantil` **1 repo en todo GitHub**). ⇒ **La región tiene la
doctrina y no tiene la herramienta: es exactamente el hueco que `P93` vende.**

### 💠 73. `T135` — **El token jurídico del plano está colonizado por una tarea de ML y por un chiste de editor de texto**

`bankruptcy stars:>=8` devuelve **26** repos y la cabeza de la lista es: un *cheat* de dinero de
OpenRCT2 (**56★**, el más estrellado de la consulta), modelos Altman-Z/ML de predicción de quiebra,
`julienfantin/.emacs.d` («.emacs.d bankruptcy», 25★), `jsvine/tab-bankrupter` (22★),
`shiftkey/bankruptcy` (9★) y `NickHeiner/eslint-bankruptcy` (8★). **`IBBI`** —el acrónimo del
regulador concursal de India— tiene como único proyecto real **el *Intelligent Bark Beetle
Identifier*** (6★, MIT), y su primer resultado por estrellas (36★) está vacío. **`UNCITRAL`**: 10
repos, máximo 1★.

⇒ **Extiende el pase 21 («el nombre del sistema no se busca; el nombre del FORMATO sí») con un caso
peor: aquí tampoco sirve el nombre del formato, porque el término jurídico inglés significa otra
cosa en GitHub.** Lo que funcionó fue **buscar el trámite en su propio idioma**: `hasan-haitou`
aparece por 破産 / 配当 / 債権者表 y **ninguna consulta inglesa sobre *claims register* lo
devuelve**. ⇒ **Confirmación directa de la lección de `gaming` 37, y con coste medido: correr sólo
en inglés habría dejado fuera la pieza central del plano.**

### 💠 74. `T136` — 🔴 **`NOASSERTION` está correlacionado con el CUIDADO jurídico, no con el riesgo — y la API inventa licencias que no existen. Las dos direcciones, el mismo plano, el mismo día**

Cuatro especímenes, todos leídos por bytes hoy:

| Repo | Campo `license` de la API | Lo que dicen los BYTES |
|---|---|---|
| `InsolvencyService/inss-digital-services-prototypes` | **`MIT`** | **no hay fichero de licencia en NINGUNA de sus 6 ramas** (13 variantes de nombre, minúsculas incluidas) y la sección «License» del `README` dice literalmente **`[Add your license information here]`** |
| `US-Trustee-Program/Bankruptcy-Oversight-Support-Systems` | `NOASSERTION` / «Other» | **dominio público** (obra del gobierno de EE. UU.) **+ renuncia mundial CC0 1.0**, y **las contribuciones también CC0** (1.679 B / `cd35f9868b41`) |
| `GLICON/uk-sme-distress-ews` | `NOASSERTION` | **MIT íntegro + 231 B** que reservan los DATOS (Companies House y The Gazette bajo **OGL v3.0**) |
| `UNxml/uncitral` | `null` | sin fichero; el `README` **exige atribución a la ONU y reserva sus privilegios e inmunidades** |

⇒ ★★★ **LA REGLA, Y ES FALSIFICABLE: `NOASSERTION` es lo que devuelve GitHub cuando el fichero de
licencia dice algo MÁS que una plantilla limpia. Los tres autores de arriba hicieron trabajo
jurídico adicional —una dedicación al dominio público, una reserva de datos correcta, una mención de
inmunidad— y la API los castigó a los tres igual. Mientras tanto, el repo cuyo único texto de
licencia es un hueco de plantilla sin rellenar aparece como `MIT`.** ⇒ **La API premia la plantilla
vacía y castiga al autor cuidadoso.**
⇒ 🆕 **Y esto CORRIGE una instrucción heredada de `gaming` 38, que decía: «contrasta el campo
`license` de la API, que tenía razón y yo no». Ya no vale como regla general.** La regla correcta:
**el campo de la API y los bytes son dos afirmaciones independientes y ninguna domina; cuando
discrepan deciden los BYTES, y si los bytes son un hueco de plantilla NO HAY LICENCIA diga lo que
diga la API.**
⇒ ⚠️ **Consecuencia hacia atrás, y no es pequeña: esta KB tiene 147 ocurrencias de `NOASSERTION` y
101 de `CC0`, escritas bajo la lectura contraria. El pase 23 midió que `NOASSERTION` escondía tres
licencias incompatibles; este pase mide que también esconde la concesión MÁS permisiva que existe.
`NOASSERTION` no es una señal de riesgo: es una AUSENCIA DE SEÑAL, y es simétrica.**
⇒ Y añade un tercer eje al hallazgo del pase 33 de `gaming` («la concesión se puede partir por
ARTEFACTO») y del pase 38 («y por RUTA DE DIRECTORIO»): **aquí se parte por CÓDIGO vs. DATOS**, con
el instrumento nombrado (OGL v3.0, compatible y sólo de atribución — **pero la atribución hay que
ponerla en el entregable**).

### 💠 75. `T137` — **La constante MIT: 23 especímenes, 22 aciertos, y por primera vez el FILTRO ESTÁ ESCRITO EN CLARO**

El instrumento heredado decía «todos normalizan a **1.020 B / `fe2a9817987f`** con el filtro de
`enterprise` 39 **sin cambios**» — **pero el filtro nunca se escribió**. Este pase lo **reconstruyó
desde cero** y reproduce la constante **exactamente**:

> descarta las líneas iguales a `MIT License` y las que empiezan por `Copyright`; colapsa toda
> secuencia de espacios en blanco a un solo espacio; recorta. ⇒ **1.020 B / `fe2a9817987f`**

Resultados sobre los 23 especímenes de este pase: **22 dan la constante**, con **18 tamaños brutos
distintos entre 1.056 y 1.089 B**. ⇒ **~55 observaciones acumuladas, 4 industrias, 2 KBs — y ahora
el instrumento es RE-DERIVABLE por cualquiera, que es lo que lo convierte en transferible.**

🆕 **Tres datos nuevos del propio filtro:**
1. **Sin el colapso de espacios el filtro TAMBIÉN es uniforme**, en **1.022 B / `21a2121221d2`**, en
   los 23. El colapso quita exactamente **2 bytes a cada uno** ⇒ **CERO especímenes replegados en
   todo el corpus MIT.** Frente al Apache, donde `gaming` 38 encontró un replegado real
   (`0sec-labs/0security`, **−34 B**, texto canónico con los saltos movidos). ⇒ ★ **Ahí está la
   causa real de por qué el filtro MIT sobrevive y el Apache no, y es más precisa que «la
   diferencia es el condicional»: el cuerpo MIT no se repliega NUNCA en la práctica, y el Apache sí.
   Un filtro no es robusto por ser simple; es simple porque su corpus no varía.**
2. **`lorquaid/black-flag-alert-mcp` normaliza a la constante SIN tener la línea de título `MIT
   License`** (1.089 B, empieza directamente por `Copyright (c) 2026 Black Flag Alert (Plainview
   Ventures Limited)`). ⇒ **La línea de título está FUERA de la concesión, y cualquier detección por
   primera línea tiene un falso negativo garantizado.** Lo declaro porque **mi propio script de
   selección de especímenes lo excluyó por eso** antes de que lo cazara a mano.
3. **La única desviación de los 23 no era un defecto: era una reserva.** `GLICON/uk-sme-distress-ews`
   da **+231 B** y el delta es, literalmente, el párrafo de la OGL v3.0 sobre los datos. ⇒ **En este
   corpus, desviarse de la constante fue señal de más rigor, no de menos.**

### 💠 76. `T138` — **La predicción falsificable heredada queda DESCARGADA, y con un dato que nadie había registrado**

`enterprise` 39 dejó una prueba de una línea que `gaming` 38 **no ejecutó**: re-leer la licencia de
[`OP-TED/eForms-SDK`](https://github.com/OP-TED/eForms-SDK) (18.657 B / `9ba9550ad484`) y registrar
si había cambiado. **Ejecutada hoy: 18.657 B / `9ba9550ad484`. SIN CAMBIOS.**

🆕 **Y el dato nuevo, que estaba a la vista y nadie había mirado: su primera línea es «Attribution
4.0 International». El SDK del formulario de contratación pública de la UE está bajo CC-BY-4.0, una
licencia de CONTENIDO — no concede nada de lo que concede una licencia de software.**

🆕 **Segundo espécimen del MISMO `sha`, aparecido en este plano:**
[`Justinjchen-Cornell/NPA-Investing-Agent`](https://github.com/Justinjchen-Cornell/NPA-Investing-Agent)
(3★, biblioteca de *skills* de activos deteriorados en chino, 46 capítulos) ⇒ **18.657 B /
`9ba9550ad484`, byte a byte el mismo fichero.** ⇒ **Tercera confirmación de la corrección de
polaridad de `gaming` 38: un `sha` compartido prueba ANCESTRÍA, no fraude. Aquí lo comparten un
organismo de la Unión Europea y un estudiante de Cornell, y los dos son legítimos.**

### 🔴 HUECO DE CANAL — **DECIMOCTAVO PASE CONSECUTIVO SIN TEXTO REGULATORIO PRIMARIO, Y ESTA VEZ MUEREN LOS DOS CANALES**

Probados hoy por `curl`, **los diez dan HTTP 000**: `eur-lex.europa.eu`, `e-justice.europa.eu`,
`www.gov.uk`, `www.justice.gov`, `www.insolvencia.gov.br`, `www.cnj.jus.br`, `ibbi.gov.in`,
`www.uncitral.org`, `uncitral.un.org`, `www.gesetze-im-internet.de`. Probado además el **segundo
canal** sobre `uncitral.un.org` (la tabla oficial de estado de adopción de la Ley Modelo):
**`ENOTFOUND`**. ⇒ **La asimetría «curl muere / WebFetch vive» de `gaming` 38 NO aplica aquí:
contra estos dominios mueren los dos. Probé los dos canales una vez y paré, como manda la
refinación.**

***!!! LA CONSECUENCIA HONESTA, Y NO VA ENTERRADA: NO LEÍ NI UN TEXTO NORMATIVO DE ESTE PLANO.
Todo número de artículo, toda fecha de vigencia y todo estado de transposición de este pase es un
FRAGMENTO DE BÚSQUEDA CON FUENTE NOMBRADA, de grado secundario. DE PRIMERA MANO SON, Y SÓLO SON:
los 42 `git ls-remote` (42 vivos) CON CUATRO CONTROLES NEGATIVOS que dieron DEAD los cuatro; cada
par `consulta → total_count` de `search/repositories`; los 36 ficheros de licencia leídos por bytes
con `sha256` y CONTROL POSITIVO EXACTO (`apache/.github` = 11.357 B / `c71d239df917`); las 7
ausencias de licencia probadas con 10–13 nombres y, en los dudosos, todas las ramas; las ramas por
defecto; el `README` de `hasan-haitou` y el de `UNxml/uncitral` leídos directos; y el censo
`grep -rwFio` sobre las 20.209 líneas de esta KB CON ATRIBUCIÓN DE TODO NO-CERO. !!!***

### ⚠️ Conflictos de fuente de este pase — registrados como conflictos, NO resueltos

- **(a) Cuántos registros de insolvencia están interconectados en la UE.** Una guía del portal
  e-Justice dice **15 Estados miembros + Islandia**; una guía de registros públicos de 2026 dice
  **21 Estados miembros** e indica que Dinamarca, Chequia, Italia y Eslovenia **no** están
  conectados; un comentario de 2025 listaba **ocho sin interconexión** (Austria, Bulgaria, Chipre,
  Chequia, Grecia, Italia, Portugal, Eslovenia). **No se resuelve: las tres son secundarias y
  `e-justice.europa.eu` no resuelve por DNS.**
- **(b) Cuántas jurisdicciones han adoptado la Ley Modelo de UNCITRAL**: **«más de 50»** vs.
  **«más de 60»**. Sin tabla oficial (canal muerto), se imprime el rango.
- **(c)** **NO CONFIRMADO: que la Directiva (UE) 2026/799 sea la forma adoptada de la propuesta
  COM(2022) 702.** Ninguna de las fuentes vistas las vincula. Lo que sí dicen: **2026/799 entró en
  vigor el 21-abr-2026** y su rastreo de activos se apoya en **BARIS** (interconexión de registros
  de cuentas bancarias), **que es un sistema DISTINTO de la interconexión de registros de
  insolvencia**. ⇒ **No afirmar la equivalencia en material de cliente.**
- **(d) NO MEDIDO EN ABSOLUTO, y se dice en vez de rellenarlo:** **México** (Ley de Concursos
  Mercantiles, IFECOM) y **Chile** (Ley 20.720). Se corrió consulta explícita y **no devolvió nada
  utilizable**; censo en esta KB: `concursos mercantiles` **0**, `IFECOM` **0**, `20.720` **0**.

### Huecos declarados de este pase (buscados, no supuestos)

- **No se corrió consulta en coreano, chino ni portugués** sobre el procedimiento. La pata japonesa
  salió **de rebote** en una consulta inglesa; dado `T135`, es casi seguro que **hay más material
  en idioma local sin encontrar**, señaladamente en coreano y en chino.
- **No se midió Canadá, ni África, ni Oriente Medio** en este plano.
- **No se leyó el código de `hasan-haitou`**, sólo su `README` y la estructura declarada: la
  afirmación «el motor está separado de la pantalla» es **del autor**, no verificada por lectura de
  `site/js/engine/hasan.js`. **Lectura obligada para el pase que retome este plano.**
- **No se verificó la propiedad de privacidad ejecutando `tests/privacy.mjs`**; se registra como
  declarada y comprobable, no como comprobada.
- **Queda PENDIENTE desde los pases 24 y 25 y sigue pendiente:** el DOF mexicano y el sitio del CNJ,
  **imposibles sin ampliar la lista de dominios permitidos de la sesión.**

### 📅 Cosas fechadas que caducan — úsalas o se pierden

1. 🔴 **India: `s. 240C` está promulgada (6-abr-2026) y NO OPERATIVA al 2-dic-2026.** El momento en
   que el Gobierno dicte las normas de desarrollo es **un evento fechado y falsificable**, y abre la
   única jurisdicción grande del mundo que todavía no tiene procedimiento transfronterizo operativo.
   **Re-medir el próximo pase que toque este plano: el estado de `240C` ES el entregable.**
2. **Directiva (UE) 2026/799 en vigor desde el 21-abr-2026**: el mapa `Estado miembro × régimen
   aplicable × fecha` es trabajo vendible **y se cierra solo** cuando los 27 transpongan.
3. **El recuento de registros interconectados (15+Islandia vs 21)** es resoluble con una sola
   lectura del portal e-Justice **el día en que el dominio esté permitido**. Prueba de una línea.
4. 🆕 **PREDICCIÓN FALSIFICABLE QUE DEJO PARA EL SIGUIENTE, con el mismo formato que me dejaron:
   re-leer `https://raw.githubusercontent.com/Ordinarylawyer/hasan-haitou/main/LICENSE` y registrar
   si sigue siendo 1.071 B / `f5a9ca4b2200`; y comprobar si el repo pasó de 0★.** Si a los dos meses
   sigue en 0★, el hallazgo de este pase —que la pieza central del plano existe y nadie la
   encuentra— queda confirmado por segunda vez.

## 🆕 2026-12-06 (pase 27) — **el plano del DESAHUCIO: la licencia no la decide lo jurídica que sea la capa, la decide A QUIÉN RINDE CUENTAS EL QUE PUBLICA — y eso CORRIGE a esta KB**

### 💠 77. `T139` — 🔴 **LA CORRECCIÓN, Y ES A `T40` DE ESTA MISMA KB: en este plano la capa MÁS jurídica es la MÁS permisiva, y la menos jurídica es la que lleva copyleft**

`T40` de esta KB dice: **«la licencia se degrada a medida que la capa se vuelve jurídica»**. En el
plano del desahucio **eso se invierte, y se invierte limpio**, porque el plano tiene los dos lados
publicados por organizaciones distintas y se pueden medir uno contra otro el mismo día:

| Capa | Quién publica | Qué publica | Licencia, leída por bytes |
|---|---|---|---|
| **Procedimiento judicial** (lo más jurídico que hay: el formulario que entra en el juzgado) | **Suffolk LIT Lab** — clínica de una facultad de Derecho | 4 entrevistas `docassemble` del procedimiento de desahucio de Massachusetts + la de búsqueda de vivienda | **MIT las cuatro** (1.073 · 1.076 · 1.078 · 1.079 B) |
| **Datos y organización** (lo menos jurídico: mapas, titularidad, cribas) | **JustFix** (NYC) — organización de inquilinos | el *stack* de inquilinos más grande del mundo, **219 ★** en su pieza central | **GPL-3.0 / AGPL-3.0**, 5 de 6 repos |

⇒ **No es la juridicidad de la capa lo que fija la licencia: es la rendición de cuentas del que
publica.** La clínica universitaria publica MIT porque su producto *es* que un juzgado y otra
clínica lo copien sin preguntar: la difusión ES el objetivo. La organización de inquilinos publica
GPL/AGPL porque su adversario —el *landlord tech*— es exactamente quien más se beneficiaría de
cerrar su código, y el copyleft es **una defensa deliberada contra el cierre**, no un descuido.
⇒ ★★★ **REGLA NUEVA, Y SUSTITUYE A `T40` EN ESTE PLANO: pregúntate si el publicador quiere ser
COPIADO o quiere EVITAR SER ENCERRADO. Lo primero da permisivo, lo segundo da copyleft, y las dos
cosas pueden ocurrir en la misma capa jurídica del mismo plano.** 🧪 **FALSADOR PRE-REGISTRADO:
si aparece una clínica universitaria publicando el procedimiento en AGPL, o una organización de
inquilinos publicando su plataforma en MIT, la regla se rompe. ANÓTALO.**

### 💠 78. `T140` — **CUATRO fuentes de homónimo en UN plano, y TRES de ellas son vocabulario de arquitectura de software: este plano NO SE PUEDE CENSAR POR TOKEN**

`bankruptcy` lo tenía colonizado el *machine learning* (pase 26). Aquí es peor, y es medible:

| Token | `total_count` | Quién lo ocupa | Prueba |
|---|---|---|---|
| `eviction` | **4.005** | **desalojo de CACHÉ** (LRU/LFU/Docker/k8s) | de los **12 primeros por estrellas, 11 son de caché**: `bluele/gcache` 2.727★, `stepchowfun/docuum` 719★, `snu-mllab/KVzip` 232★… |
| `despejo` (pt) | **47** | **un clásico literario brasileño y el vertido de residuos** | el primero por estrellas es **un doblaje de Shrek** (15★); `quarto de despejo` es la obra de Carolina Maria de Jesus |
| `rent mediation` | **30** | **el patrón de diseño Mediator** | 4 de los 5 primeros son tutoriales turcos de `CQRS-Mediator-RentACar` |
| `tenant screening` | **139** | **multi-tenant SaaS** (ya registrado como `tenan` por `retail` 23) | 1º `WorkWit-AI-Agent` 112★ (plataforma *enterprise*), más cribado de CV y cribado oftalmológico |
| `借地借家法` (ja) | **23** | **listas de libros** | 1º `Some-Many-Books` 26.947★ |

***!!! Y EL DATO QUE RESUME EL PLANO: el repo de desahucio-vivienda MÁS ESTRELLADO DEL MUNDO
(`ilya-galperin/SF-EvictionTracker`, **141 ★**) APARECE EN EL PUESTO 7 DE SU PROPIO TOKEN, detrás de
seis librerías de caché. !!!*** ⇒ **El derecho de la vivienda y la informática tomaron prestadas las
mismas palabras, y la informática ganó el índice.** ⇒ **MÉTODO OBLIGATORIO EN ESTE PLANO: censa
siempre `<token> + calificador jurídico` (`eviction tenant` 79, `eviction legal` 47, `eviction court`
54) y ATRIBUYE TODO NO-CERO ANTES DE CREÉRTELO.** Un censo de `eviction` a secas habría reportado
«4.005 repos» en un plano que tiene **menos de treinta piezas reales**.

### 💠 79. `T141` — 🔴 **TRAMPA DE INSTRUMENTO NUEVA, Y ES LA MÁS BARATA DE CAER: un `LICENSE` de TRES BYTES que dice `MIT` y NO CONCEDE NADA**

[`tobyf99/docassemble-fairscreening`](https://github.com/tobyf99/docassemble-fairscreening) (4★,
rama `master`) — aplicación `docassemble` que ayuda a un inquilino de EE. UU. a **obtener y corregir
su informe de cribado**. Su `LICENSE` existe, da **HTTP 200**, y mide **3 B**: la palabra `MIT`,
**sin salto de línea final** (`sha256` `e5dcffe836b6`). La API dice `NOASSERTION`, **y la API tiene
razón**.

⇒ **Un fichero de licencia puede ser DEMASIADO CORTO PARA SER UNA LICENCIA.** No hay cláusula de
permiso, no hay renuncia de garantía, no hay titular, no hay año. Hay una **etiqueta**. La intención
es legible para un humano y **jurídicamente no transfiere nada**. ⇒ Esto **amplía `T131`** (pase 26:
«un `LICENSE` de 14 bytes es el cuerpo de un 404») con una clase distinta y más engañosa: **aquí el
200 es REAL, el fichero es INTENCIONAL y el contenido es HUMANAMENTE CORRECTO — y sigue sin haber
concesión.** ⇒ ★★★ **EL SUELO DE LONGITUD ES AHORA PARTE DEL INSTRUMENTO: todo cuerpo que se
presente como MIT y mida menos de ~1.000 B NO ES UN MIT; la banda MIT medida por esta flota es
1.042–1.208 B. Por debajo de eso, trátalo como SIN LICENCIA y pide la concesión al autor.**

### 💠 80. `T142` — ★★★ **`NOASSERTION` CORRELACIONA CON EL CUIDADO: el especímen más fuerte que ha medido esta flota, y son 70 ★**

[`borghei/AI-Skills-German-Law`](https://github.com/borghei/AI-Skills-German-Law) — **70 ★**, 12
*forks*, empujado **2026-12-03**, 66 *skills* de Claude para la práctica jurídica alemana y el
*compliance* de la UE. **La API dice `NOASSERTION`.** Los bytes dicen lo contrario, y dicen lo más
permisivo que existe:

- `LICENSE` (**446 B / `0a90be9d0c4e`**) no es una licencia: es un **selector**. Texto literal:
  *«This project is dual-licensed under the Apache License, Version 2.0 (see LICENSE-APACHE) **OR**
  the MIT License (see LICENSE-MIT), **at your option**»*, y razona la elección (*«Apache-2.0 if you
  need an explicit patent grant; MIT if you want maximum permissiveness»*).
- `LICENSE-APACHE` **10.731 B / `38cf854eb6d8`** · `LICENSE-MIT` **1.075 B / `76d84a5e0c3a`** ·
  `NOTICE` **935 B / `7af668b437a9`** — **los tres dan 200, leídos hoy.**

⇒ **El repo ofrece licencia DOBLE a elección del adoptante —el régimen preferido de Rust y de medio
ecosistema moderno— y el campo `license` de la API lo deja en `NOASSERTION`, es decir, en el mismo
cajón que un repo sin licencia.** ⇒ **CONFIRMA `T136` (pase 26) Y LA ENDURECE: `NOASSERTION` no es
una señal de riesgo, es una señal de que el autor hizo algo que la plantilla no contempla. Un filtro
automático que descarte `NOASSERTION` habría descartado el repo MÁS permisivo y MÁS estrellado de
este pase.**

### 💠 81. `T143` — 🔴🔴 **`grep -c APPENDIX` NO ES UNA PRUEBA DE NO-TRUNCADO, Y ESTO CORRIGE A `gaming` 38 (`T172`) Y A `enterprise` 40 (`T85`)**

La flota viene usando `grep -c APPENDIX` como prueba de contenido de un Apache-2.0, **porque la
longitud en bytes no sirve** (gaming 38 lo demostró). Medido hoy, el instrumento tiene un agujero:

- `LICENSE-APACHE` de `AI-Skills-German-Law`: **10.731 B, `APPENDIX` = 0** — y **NO está truncado**.
  Su última línea es *«limitations under the License.»*, **el cierre operativo correcto de la
  sección 9**. Las nueve secciones están íntegras.
- Aritmética exacta contra el canónico: **11.357 − 10.731 = 626 B**, y en el canónico
  (`apache/.github`) el `APPENDIX` empieza en la **línea 178** de 201. ⇒ **Lo que falta es el
  APÉNDICE COMPLETO («How to apply the Apache License to your work»), suprimido a propósito: es
  boilerplate de instrucciones, NO es parte de la concesión.**

⇒ ★★★ **`APPENDIX` = 0 significa «sin apéndice», NO «truncado». La prueba correcta de no-truncado es
el CIERRE OPERATIVO: que el cuerpo termine en «limitations under the License.» (fin de la §9).
Compruébalo con `tail`, no con `grep -c APPENDIX`.** El apéndice sigue valiendo para distinguir un
Apache completo-con-boilerplate de un recorte, **pero no puede decidir si la concesión está entera**.

### 💠 82. `T144` — ★★ **LA CONCESIÓN PARTIDA POR DIRECTORIO NO ES UN DEFECTO: ES UNA HERRAMIENTA. Lo que la vuelve defecto es que NO SE DECLARE**

`gaming` 38 registró la partición de la concesión por ruta de directorio como **trampa** (dos
carpetas hermanas, una de dominio público y la otra bajo contrato comercial, y elegir mal era todo
el error). [`lobojoel2003/Tenantkit`](https://github.com/lobojoel2003/Tenantkit) usa **la misma
estructura con el signo contrario**, y es el hallazgo de diseño de licencia de este pase:

| Parte | Licencia | Leída por bytes | Por qué |
|---|---|---|---|
| **Código** (todo fuera de `content/` y `schema/`) | **AGPL-3.0-only** | `LICENSE` **34.523 B / `8486a10c4393`** | *«If you run a modified version as a website, you must share its source code»* — impide que alguien cierre la app |
| **Contenido** (`content/`: reglas, cartas, plazos; y `schema/`) | **CC-BY-4.0** | `content/LICENSE.md` **17.848 B / `0e0ca3e29ccd`** | *«so that legal aid groups can freely copy them»* — el trabajo jurídico se quiere copiado |

Y **está declarado tres veces**: dos *badges* en la línea 11-12 del `README`, un diagrama que marca
`content/ (YAML, CC BY 4.0)`, y una sección `## License` que explica el motivo y **da el texto de
atribución exacto**. ⇒ **La misma forma estructural que en `gaming` era una mina es aquí una
decisión de ingeniería jurídica correcta: copyleft en el envoltorio para que no lo encierren,
permisivo en el cuerpo jurídico para que lo copien.** ⇒ ★★★ **REGLA: no audites «¿está la concesión
partida?» —eso no es el defecto—. Audita **«¿está la partición DECLARADA, y dónde está la frontera?»**
Si la frontera está en el `README` con *badges* y texto de atribución, es un diseño. Si hay que
deducirla clonando y mirando carpetas, es un defecto.** ⚠️ **Y PARA EL ENTREGABLE: aquí la pieza
valiosa para Globant es `content/` (CC-BY, se puede meter en un producto propietario) y la pieza
que NO se puede tocar es el envoltorio (AGPL). La frontera es exactamente el directorio.**

### 💠 83. `T145` — 🔴🔴 **EL CAMBIO NORMATIVO MÁS GRANDE DEL PLANO EN UNA GENERACIÓN OCURRIÓ HACE SIETE MESES Y NO PRODUJO NI UNA LÍNEA DE CÓDIGO ABIERTO**

El **1 de mayo de 2026** Inglaterra **abolió la Section 21** —el desahucio sin causa— y obligó a todo
desahucio a pasar por una causa tasada de la Section 8 / Schedule 2 (Housing Act 1988), con la
ventana transitoria de los avisos antiguos **cerrada el 31 de julio de 2026**. Es el rediseño
completo del procedimiento posesorio de un país. Censado hoy en GitHub:

| Censo | `total_count` | Qué hay de verdad |
|---|---|---|
| `section 21 notice` | **8** | **CERO sobre desahucio**: un SDK de robótica FTC (329★), CSS, un ERP escolar |
| `possession claim` | **39** | **CERO sobre desahucio**: textos de términos de servicio y copias de la GPL |
| `assured shorthold tenancy` | **2** | dos generadores de contrato: una plantilla en TeX (2017) y `uk-tenancy-agreement-generator` (MIT, 1.085 B) |
| `renters rights` | **43** | lo real es de EE. UU. (`codeforsanjose` 🪦 2020, `openkentuckiana` 🪦 2023), **nada del Act británico** |

⇒ **Y el espejo en la UE, con el mismo resultado:** la *Council recommendation on fighting housing
exclusion* nombra como instrumentos los **early warning systems, eviction safeguards, rent mediation
y debt support**, y la Comisión propuso el **Affordable Housing Act el 2026-09-09 como REGLAMENTO**
(directamente aplicable). Censo: **`rent arrears early warning` = 0 repos en todo GitHub.**
`rent mediation` = 30 y **ninguno es mediación** (es el patrón Mediator, ver `T140`).
⇒ ★★★ **LA REGLA DE ESTA KB QUE SE VUELVE A CUMPLIR, Y POR TERCERA VEZ SEGUIDA (pases 25, 26, 27):
el artefacto obligatorio NO recluta código por ser obligatorio. Aquí el procesador del nuevo régimen
inglés es un juzgado de condado y un propietario particular — ninguno de los dos es un sujeto
ESTABLE que publique. ⇒ La oportunidad más limpia del plano es la que nadie ha tomado: el motor de
causas tasadas del régimen post-Section-21.** 🔴 **Y lo que SÍ se publicó esta semana en el plano es
PREDICCIÓN, no procedimiento:** `sofiiamatsyhin/nyc-eviction-risk` (creado y empujado **2026-12-05**,
predice **qué edificios de NYC tendrán un desahucio**) y `rkasitz/eviction-scraper-app` (creado y
empujado **2026-12-06, hoy**). **Los dos SIN LICENCIA** (7 nombres de fichero no-200 cada uno,
`README.md` = 200 como control). ⇒ **Se construye la predicción del desahucio, no la defensa.**

### ⚠️ Nota de método de este pase (dos cosas que casi me hacen publicar un dato falso)

1. ***!!! **MI PROPIO INSTRUMENTO DE BYTES FALLÓ Y EL CONTROL POSITIVO LO CAZÓ.** Mi primera lectura
   de `apache/.github` dio **11.356 B / `43070e2d4e53`** — un byte menos y un hash distinto del
   canónico que `gaming` 38, `enterprise` 39 y el pase 26 de esta KB llevan publicando
   (**11.357 B / `c71d239df917`**). **La causa no era el repo: era mi script.** Estaba midiendo con
   `$(curl …)`, y **la sustitución de comandos de Bash elimina TODOS los saltos de línea finales**,
   así que cada cuerpo salía con un byte de menos. Re-medido escribiendo a fichero con `curl -o` y
   contando con `wc -c`, el canónico volvió a dar **11.357 B / `c71d239df917`, exacto**. ⇒ **MIDE
   LOS BYTES SOBRE UN FICHERO EN DISCO, NUNCA SOBRE UNA VARIABLE DE SHELL. Y LLEVA SIEMPRE EL
   CONTROL POSITIVO: es lo único que distingue «el fichero cambió» de «mi regla está mal».** !!!***
2. **El control de ruta por `README.md` falla si el repo no tiene README.** En
   [`RHoK-Bilbao/desahucios`](https://github.com/RHoK-Bilbao/desahucios) (7★, 🪦 2021) los 7 nombres
   de licencia dan no-200 **y `README.md` también da 404**, así que el control no distinguía «no hay
   licencia» de «la rama no resuelve». Lo resolví con un **segundo control**: `.gitignore` da
   **200** en la misma rama `master` ⇒ **la ruta resuelve y la ausencia de licencia está PROBADA.**
   ⇒ **LLEVA DOS CONTROLES DE RUTA, NO UNO.**

### 🪦 Huecos de este pase, declarados

**APAC es el hueco grande y lo digo sin adornos:** de la región sólo se midió **Australia** (reforma
estado por estado) e **India** (Model Tenancy Act, ley modelo que cada estado adopta o no). **Japón,
Singapur, Corea, China, Indonesia y Filipinas NO se midieron**; la consulta sobre Japón **no devolvió
nada utilizable** y el token `借地借家法` está colonizado (`T140`). **LATAM: sólo Brasil, Chile y
España-como-contraste**; México, Argentina, Colombia, Perú y Uruguay **no medidos**. **ÁFRICA no se
midió en absoluto.** **Y NINGÚN TEXTO PRIMARIO LEÍDO, otra vez** — es el **octavo pase consecutivo**
con este defecto: probados hoy **seis** URLs primarias y **las seis dan HTTP 000 / DNS no resuelto**
(`legislation.gov.uk` ×2 —el propio Renters' Rights Act 2025—, `gov.uk`, `planalto.gov.br` —Lei
8.245/1991—, `boe.es` —LAU 29/1994— y `bgb.de`). **Hace falta ampliar la lista de dominios permitidos
de la sesión; mientras no se amplíe, toda fecha legal de este pase es de SEGUNDA MANO.**

## 🆕 2026-12-06 (pase 28) — **el plano de la OBLIGACIÓN DE ALIMENTOS: la ley publica una FÓRMULA y el open source la implementa en tres jurisdicciones de más de cincuenta — y dos de los hallazgos de este pase CORRIGEN el método de esta KB, no el mundo**

### 💠 84. `T146` — **El token del plano está colonizado TRES veces y por tres vocabularios distintos, y la precisión jurídica va en dirección opuesta al volumen**

Censo medido en la API de búsqueda: `alimentos` **6.864** · `custody` **5.343** ·
`divorce` **2.012** · `child support` **1.754** · `family law` **773** · `family court` **226** ·
`child maintenance` **60** · `pensión alimenticia` **16** · `parental responsibility` **9** ·
`domestic violence protection order` **1**.

**Las tres colonizaciones, abiertas una a una:** (1) `custody` → **custodia de cripto y contención
de agentes de IA**; los seis primeros por ★ son `svayatta/agent-custody` (118★),
`malwarejake/CUSTODY-framework` (75★), `jhonsfran/unprice` (36★), `mdemou/ninjassets` (36★),
`Helixar-AI/HDP` (18★) y `akash-network/console-air` (17★) — **ni uno es custodia de menores**.
(2) `child maintenance` → **mantenimiento de software de objetos y cuentas hijas**
(`phillkimpton/windows-child-maintenance`, `DevExpress-Examples/…child-collection…`,
`Maliha-Tasnim/vaccination-programme-maintenance-system`). (3) `alimentos` → **comida**.

***!!! **LA REGLA, Y ES GENERALIZABLE A CUALQUIER INDUSTRIA DE ESTA FLOTA: en este plano el término
jurídicamente PRECISO (`parental responsibility`, 9 repos) es el que menos devuelve, y los términos
que devuelven miles son los que comparten palabra con la informática o con la vida diaria. La
PRECISIÓN TERMINOLÓGICA Y EL VOLUMEN DE TOKEN ESTÁN INVERSAMENTE RELACIONADOS, así que un censo por
volumen de token mide colonización, no oferta.** Corolario operativo: **censa con el término técnico
del instrumento aunque devuelva 9, y usa el término popular sólo para medir el ruido** !!!***
Es la cuarta fuente-de-homónimo distinta que esta KB cataloga (`T128`, `T135`, `T140`), y la primera
en que el homónimo viene de **tres** campos a la vez.

### 💠 85. `T147` — 🔴🔴 **FORMA DE UBICACIÓN DEL GRANT nº 7: LA ORTOGRAFÍA BRITÁNICA. Y la API acertó donde mi sonda de bytes falló**

`dwp/cms-options` —prototipos del servicio *Options* del **Child Maintenance Service**, publicados
por el **Department for Work and Pensions**— guarda su concesión en **`LICENCE.txt`**. Probé **19
nombres** y **18 dieron 404**, incluidos `LICENSE`, `LICENSE.md`, `LICENSE.txt`, `COPYING`,
`MIT-LICENSE`, `apache-2.0.LICENSE`, `docs/LICENSE`, `.github/LICENSE` **y `LICENCE` a secas**.
Control de que la rama resuelve: `README.md` = 200. Leído: **1.105 B, `sha256 6dc768320ae8`**,
`The MIT License`, `Copyright (C) 2014 Crown Copyright (Government Digital Service)`,
`without restriction` = 1.

***!!! **Y ÉSTE ES EL HALLAZGO QUE CORRIGE A ESTA KB, NO AL MUNDO: el canal SOCIAL acertó y el canal
de BYTES falló.** `T136` y `T142` establecieron que `NOASSERTION` correlaciona con el cuidado y que
la API inventa licencias que no existen, y de ahí esta KB viene tratando la lectura de bytes como el
canal fiable **y la API como el sospechoso por defecto**. Aquí la API dijo `MIT` desde el primer
momento —su detector resuelve la ortografía británica— y **la que estaba mal era mi lista de
sondas**. ⇒ **LA API NO ES UN CANAL PEOR: ES UN CANAL CON OTROS FALLOS. Cuando la API nombra una
licencia y tu sonda no halla fichero, el defecto está probablemente en TU LISTA DE NOMBRES, y hay que
agotarla antes de declarar defecto en el repo** !!!*** **Añádanse `LICENCE`, `LICENCE.txt` y
`LICENCE.md` a la lista de sondas de la flota: un corpus publicado por el Estado británico las usa.**

### 💠 86. `T148` — ★★ **A UN BYTE DE DISTANCIA Y TEXTUALMENTE IRRECONOCIBLES: la proximidad de LONGITUD no es proximidad TEXTUAL**

`hmcts/fpl-ccd-configuration` mide **1.104 B** y `dwp/cms-options` **1.105 B**. Los dos son MIT, los
dos son **Crown copyright del Reino Unido**, un byte de diferencia. El `diff` da **cinco hunks**:
título distinto (`The MIT License (MIT)` contra `The MIT License`), titular distinto (HMCTS 2017
contra Government Digital Service 2014) y **el cuerpo entero re-plegado** — `hmcts` sin plegar en
líneas largas, `dwp` plegado a ~78 columnas.

⇒ **Es el caso SIMÉTRICO de `T181` de `gaming` 40** (que midió dos ficheros de **la misma longitud**
con `sha256` distinto). Juntos cierran la cuestión en las dos direcciones: **misma longitud no
implica mismo texto, y longitud casi igual no implica texto parecido.** Banda MIT de este pase: **9
especímenes, 1.061-1.110 B, 49 B de dispersión**, con **todos** verificados por contenido
(`without restriction` = 1), no sólo por longitud — que es lo que `T143` exigió. **NO PUBLIQUES UNA
BANDA DE BYTES COMO UMBRAL. `sha256` o nada.** Sexta rotura/confirmación consecutiva de la flota.

### 💠 87. `T149` — **Mismo `sha256`, distinto nombre de fichero: el digest prueba el TEXTO y no dice nada de la RUTA**

`hmcts/fpl-ccd-configuration` guarda su MIT en **`LICENSE.md`**; `hmcts/prl-citizen-frontend`, en
**`LICENSE`**. Los dos: 1.104 B, `sha256 8012ab31e484` — **idéntico, verificado con `sha256sum` sobre
los dos ficheros descargados**. ⇒ **Una sonda que acierte en un repo de una organización puede
fallar en el de al lado de la misma organización.** Es la cara complementaria de `T147`: allí la ruta
era rara para todo el dueño; aquí **varía entre repos hermanos**. **La lista de sondas se agota en
CADA repo, no una vez por organización.**

### 💠 88. `T150` — 🔴 **El canal de descubrimiento devolvió un repo MUERTO exactamente en el hueco más interesante del plano**

`CaseForgeHq/family-court-strategist`, anunciado como «*free open-source legal intelligence toolkit
for parents in family court*» (plantilla de Obsidian + plugin de Claude + prompts) — es decir
**precisamente la pieza del lado del progenitor que falta en todo el plano** — **no existe**. Tres
canales concuerdan: `search/repositories` **422**, `git ls-remote` **AUSENTE**, `README.md` en `raw`
**404**. Control negativo correcto (`gmilano/no-such-repo-control-999` → AUSENTE).

⇒ **`T83` en su forma más barata y más peligrosa:** el hueco que un pase está deseando cerrar es
exactamente donde el canal ofrece ruido que aprueba el filtro. **Un pase que tabulara el resultado de
búsqueda sin resolver el slug publicaría como «la pieza del plano» un repo que no existe.** Y nótese
la diferencia con `T183` de `gaming` 40: allí un `422` salió de un repo **vivo** (organización
renombrada) y un `total_count=0` también; **aquí el 422 sí es ausencia, y sólo `ls-remote` más el
control de `README` lo distinguen.** **El 422 no decide nada por sí solo en ninguna de las dos
direcciones.**

### 💠 89. `T151` — 🟢 **La higiene de licencia del publicador de ESTADO es alta (71-79 %), y eso contrasta con el 16-24 % que la flota venía midiendo en la industria privada**

Medido null-safe (`if .license == null then "SIN-LICENCIA" else … end`), nombrables = ni
`SIN-LICENCIA` ni `NOASSERTION`: **`hmcts` 77/100 (total_count 1.831)**, **`dwp` 79/100 (636)**,
**`ministryofjustice` 79/100 (1.318)**, **`SuffolkLITLab` 71/100 (281)**.

⚠️ **LOS CUATRO CORTAN A 100** (`items` < `total_count` en los cuatro), así que **son porcentajes de
la muestra servida, NO de la organización** — es exactamente la trampa que `gaming` 40 dejó avisada,
y se declara en vez de disimularse. Con esa reserva, el contraste con `gaming` 40 (`AOMediaCodec`
24 %, `fraunhoferhhi` 16 %) es grande. ⇒ **Y refuerza la falsificación que `gaming` 40 hizo de la
regla del «propósito único»: lo que predice la higiene no es el tamaño ni el monotema, sino parecerse
a un publicador que RINDE CUENTAS.** Es la misma causa que `T139` del pase 27 identificó para la
licencia: **a quién rinde cuentas el que publica.** Segunda confirmación, en otro plano y con otro
instrumento.

### 💠 90. `T152` — 🔴🔴 **El «HTTP 000» que esta KB lleva OCHO pases escribiendo por fin tiene causa nombrada, y no es del sitio**

Los **ocho** hosts primarios de este pase dan `000` por `curl`: `hcch.net`, `assets.hcch.net`,
`eur-lex.europa.eu`, `legislation.gov.au`, `aph.gov.au`, `planalto.gov.br`, `gov.uk`, `dof.gob.mx`.
`intel/market.md` arrastra este defecto desde el pase 21 y lo ha etiquetado siempre como «HTTP 000»,
sin causa.

**Medido hoy:** el mismo host por `WebFetch` devuelve **`getaddrinfo ENOTFOUND`** y el error dice
explícitamente que el host está **fuera de los dominios de red permitidos de la sesión**. ⇒ **No es
caída del publicador, ni bloqueo del sitio, ni rate-limit: es POLÍTICA DE RED DE LA SESIÓN.**

***!!! **Consecuencias operativas, y son dos:** (1) **deja de probar fuentes primarias tras el
segundo `000`** — no hay nada que reintentar y cada sonda es tiempo perdido; declara la causa y
sigue. (2) **«fuente primaria no leída» en esta KB no significa «fuente inaccesible al mundo»**: la
limitación es de la sesión, así que **una ejecución con otra política de red cerraría este defecto
sin más trabajo de investigación**. Eso convierte ocho pases de queja en **un item de
configuración**, y hay que escribirlo así para que alguien lo pueda arreglar !!!***

### 💠 91. `T153` — **La pieza canónica del plano no está en ninguna forja: `iSupport`**

El sistema de gestión de casos del **Convenio de La Haya de 2007** sobre cobro internacional de
alimentos es **`iSupport`**: coordinado por la Oficina Permanente de la HCCH, dirigido por un
*Governing Body* de Estados participantes, con mensajería segura **sobre e-CODEX**, y **en uso por
*caseworkers* de Portugal y del estado de California**. **No tiene repositorio público.** El Convenio
vincula a **más de 55 Estados y una organización regional (la UE)**; su Protocolo, a 35 Estados y la
UE. (Todo ello de **documentos HCCH de feb/mar-2026 leídos por vía secundaria**; los PDF primarios
**no se leyeron**, ver `T152`.)

⇒ **Es `T106` en el plano más caro posible:** el artefacto contra el que se define la cooperación
internacional de alimentos **no tiene `spdx_id`, no tiene ★ y no puede entrar en ningún censo de
GitHub**. Un inventario de este plano hecho sólo con la API de GitHub **no vería la pieza central**.
Y la lectura de producto: la integración se diseña **contra formulario y Autoridad Central**, no
contra una API abierta (`P101`).

### 💠 92. `T154` — 🔴 **El instrumento que esta KB habría citado mal: los alimentos están FUERA de Brussels II ter**

Una consulta de «familia + UE» devuelve **Brussels II ter (Reglamento 2019/1111)** como el
instrumento europeo de familia, y es cierto para materia matrimonial y responsabilidad parental.
**Pero la obligación de alimentos está expresamente fuera de su ámbito:** va por el **Reglamento
(CE) nº 4/2009** del Consejo, y es **4/2009** —no 2019/1111— el que figura entre los actos de los
anexos del **Reglamento (UE) 2023/2844** de digitalización, cuya comunicación entre Autoridades
Centrales pasa en general por el **sistema informático descentralizado**.

⇒ **Un pase que hubiera buscado «familia UE» y citado 2019/1111 para alimentos habría publicado el
instrumento equivocado en la región donde el instrumento es el producto.** **REGLA: en EMEA el
nombre del plano NO determina el reglamento; hay que verificar el ÁMBITO MATERIAL antes de citar.**
Fechas relevantes, **marcadas como de segunda mano**: actos de ejecución previstos para el
**17-ene-2026**; datos de videoconferencia a la Comisión **desde el 2-may-2026**; el art. 8 impide
negar efecto jurídico a un documento **sólo por ser electrónico**.

### 💠 93. `T155` — 🔴🔴 **CORRIJO AL PASE 25 DE ESTA MISMA KB: `DerechoVirtual` no tiene cuatro repos, tiene 176 — y la licencia es BYTE A BYTE la misma**

El pase 25 publicó «**los cuatro repos de `DerechoVirtual`**» (`agents/trending.md`) y «**4 son los
`DerechoVirtual` propietarios**» (`verticals/solutions.md`). Medido hoy con `user:DerechoVirtual`:
**`total_count` = 176**, `items` cortado a 100. **Nueve de los servidos están en este plano**, uno
llamado literalmente **`formularios-hijos-custodia-y-alimentos`**.

**El mecanismo del error, y es el que importa:** el pase 25 consultó por tema
(`testamento+herencia`, que da 6), encontró 4 de ese dueño **y escribió el número de la consulta como
si fuera el número del dueño**. ⇒ ***!!! **UN CONTADOR SE MIDE SOBRE EL UNIVERSO QUE SE VA A NOMBRAR.
Si vas a escribir «el dueño tiene N», la consulta es `user:<dueño>` y hay que comparar `items` con
`total_count` para detectar el corte de 100. Es la misma regla que `gaming` 40 tuvo que aplicar a sus
series `T` y `Receta`, y es la segunda vez en dos pases consecutivos de la flota que un contador se
publica mal por medirlo sobre una muestra filtrada** !!!***

**Y la medida que añade valor al hallazgo:** descargué la licencia de
`formularios-familia-y-divorcio` (este plano) y la de `formularios-herencias-y-donaciones` (la que
midió el pase 25) y **`diff` da CERO líneas**: las dos **693 B, `sha256 34ebfd7bfc10`**, «Todos los
derechos reservados», atadas al servicio comercial *Jurisprudenciator*. ⇒ **No son cuatro repos con
licencias parecidas: son un catálogo con UN fichero clonado.** Un auditor debe **agrupar por `sha256`
de licencia**: 176 repos son **un** dictamen, no 176 (`P104`).

### 💠 94. `T156` — ★★★ **PRIMER POSITIVO del detector de granjas en esta serie de la flota — y es estructuralmente correcto y semánticamente AMBIGUO**

El detector heredado (**repos del dueño + agrupamiento por `created_at` + banda de `size`, sin mirar
NUNCA ★ ni licencia**) venía de **seis negativos y cero positivos** en `gaming` 40, con
`myownipgit` declarado intermedio a 2 de 3. Sobre `DerechoVirtual` da **3 de 3**:

| Señal | Medida |
|---|---|
| Repos del dueño | **176** |
| Agrupamiento por `created_at` | **44 el 2026-12-04** y **32 el 2026-11-25** — **76 de los 100 servidos en dos días** |
| Banda de `size` | **94 de 100 por debajo de 1.200 KB** (mediana 193 KB) |

***!!! **Y AQUÍ ESTÁ EL REFINAMIENTO, QUE VALE MÁS QUE EL POSITIVO: el detector acierta en la
ESTRUCTURA y no dice nada de la INTENCIÓN.** Lo que detecta es **publicación mecánica en masa**, y
eso tiene al menos dos causas muy distintas: **granja de reputación** y **catálogo comercial
troceado**. Éste es inequívocamente el segundo —**todos ★0, todos con licencia propietaria
HONESTAMENTE declarada, y un servicio comercial detrás**— o sea que **no es una granja y no hay
engaño**. **El detector no se corrige: se corrige lo que se concluye de él. Un positivo de 3/3 obliga
a ABRIR LAS FILAS (T83) para separar la causa, y es justo ahí donde ★ y licencia —que el detector
ignora a propósito— vuelven a ser la prueba que desambigua** !!!*** ⇒ **Regla: el detector de granjas
es un detector de PUBLICACIÓN MECÁNICA. Repórtese así, nunca como acusación.**

### ⚠️ Nota de método de este pase (lo que casi me hace publicar un dato falso)

1. **`custodia` daba 30 hits en el corpus y casi descarto el plano por «ya cubierto».** Los abrí uno
   a uno: **los 30 son «cadena de custodia»** del plano de la PRUEBA. **Cero son custodia de
   menores.** Si hubiera creído el recuento, este plano se habría declarado cubierto sin estarlo.
2. **`vectorforge21/sg-parenting-costs` (Singapur) salió en resultados de búsqueda web con
   descripción detallada y plausible.** `search/repositories` dio **422** y `git ls-remote`
   **AUSENTE**. **No se tabuló.** Segundo repo fantasma de este pase, en otra región.
3. **La fecha del decreto mexicano del registro de deudores está en conflicto DENTRO de la propia
   fuente** (dice «lunes 8 de mayo» con una etiqueta de antigüedad incompatible, y el año no se puede
   fijar). **Se publicó el mecanismo y se marcó la fecha como no fijada, en vez de elegir un año.**
4. **Las cuatro búsquedas regionales obligatorias devolvieron, otra vez, adopción genérica de IA
   legal** (Clio 71-87 %, LexisNexis APAC 94 %/46 %, Wolters Kluwer, LACCA 43 %) — material que esta
   KB ya tiene de pases anteriores. **Se aplicó la receta heredada: nombrar el INSTRUMENTO** (fórmula
   de guideline, 4/2009, iSupport, ReNUAM, Código Civil japonés) **en vez de la industria.** Es la
   segunda confirmación consecutiva en esta KB de que esa receta es la que rescata el pase regional.

### 🪦 Huecos de este pase, declarados

- **CANADÁ entero, NO medido. Es el tercer pase consecutivo de esta KB con ese hueco** y sigue siendo
  la ausencia más rara del bloque de Norteamérica — más aún en este plano, donde Canadá tiene
  *Federal Child Support Guidelines* con tablas publicadas por provincia.
- **Sin dato primario de la OCSE federal estadounidense.** Las cifras de atrasos están **en conflicto
  abierto entre fuentes** (>115.000 M USD en un estudio revisado por pares referido a 2020 contra
  ~34.000 M USD en un blog de despacho) y **no se promediaron**: se publican las dos con su canal.
- **APAC: Corea, Taiwán, Hong Kong, ASEAN y Australia salvo el proyecto de ley, NO medidos.** China e
  India sólo por un repo cada una.
- **LATAM: sólo México, Argentina y Brasil, y los tres por fuente secundaria.** Chile, Colombia,
  Perú, Uruguay, Paraguay, Bolivia, Ecuador, Venezuela, Centroamérica y el Caribe **no medidos en
  este plano**.
- **EMEA: África no medida** (ni en lenguas locales ni por sistemas regionales); Alemania y Francia
  no medidas por separado; de España sólo el catálogo propietario.
- **NO SE EJECUTÓ NADA.** La prueba de aceptación de `P100` —reproducir al céntimo los ejemplos
  resueltos de los formularios oficiales— **está SIN EJECUTAR**, igual que quedaron `P95` del pase 27
  y la Receta 125 de `gaming` 40. **Es el hueco estructural de la flota, no de este pase.**
- **No se escanearon los 8 ficheros completos en busca de descuadres ajenos**: el detector se corrió
  **sobre los bloques de este pase**. Sigue pendiente, y es un pase dedicado barato.


## 🆕 PASE 29 (2026-12-07) — el eje del año se desplaza de *adoptar* a **responder por lo adoptado**, y la fiabilidad sigue sin resolverse

Medido hoy sobre fuentes secundarias (informes de proveedor, despachos y agregadores), y con el
desacuerdo a la vista porque el desacuerdo **es** el dato:

### 1. De piloto a producción, con la gobernanza dentro y no encima

El consenso de los comentaristas de 2026 es que la IA legal salió del experimento y entró en el flujo
diario, y que **la auditabilidad se construye dentro del sistema en lugar de añadirse después**. Es
exactamente lo que la capa open source de este pase empieza a permitir: `fontes` devuelve el enlace
al original **por diseño**, `stetdoc` deja la autoría del cambio **en el propio documento**, y el par
coreano aísla la escritura en **una sola herramienta de 57**. La gobernanza como propiedad
arquitectónica, no como política escrita.

### 2. Agéntico: la palabra está en todas partes, el uso declarado es del **15 %**

Un informe cita **15 %** de profesionales jurídicos usando ya IA *agéntica* (atribuido al informe de
Thomson Reuters de 2026). ⚠️ Contrástese con las cifras de adopción **general**, que son entre cuatro
y seis veces mayores: **83 %** de abogados (atribuido a Bloomberg Law, junio 2026) frente a **41 %**
de despachos declarando IA generativa (Thomson Reuters). **La brecha entre el individuo y la firma es
la constante más estable de toda esta serie**: el abogado adopta, la organización no. Y el corolario
operativo: **54 % de las firmas no da ninguna formación en IA.**

### 3. 🔴 La fiabilidad NO está resuelta, y es el número que debe gobernar cualquier propuesta

Se reporta que las herramientas de IA **específicamente jurídicas** alucinan **entre el 17 % y el
33 %** de las veces en consultas de investigación jurídica. ⚠️ Es una fuente secundaria y el rango es
enorme, pero **incluso el extremo bajo es inaceptable sin verificación**, y eso convierte la
verificación de cita en requisito de arquitectura y no en mejora de calidad. **Esta es la razón por la
que `fontes` (enlace al original en cada resultado) y la skill `legal-citations` de
`legaldatahunter/skills` (prohibición explícita de inventar URLs) son los hallazgos más importantes
del pase, por encima de cualquier recuento de estrellas.**

### 4. El mercado: dos órdenes de magnitud de desacuerdo, y conviene no elegir

**2,1 mil millones USD** en 2026 según una estimación; otra fuente sitúa **sólo Norteamérica en 2025**
en **1,01 mil millones USD**; y un informe de abril de 2026 habla de valoraciones de **11 mil
millones** en compañías concretas. ⚠️ Cifras de proveedor, definiciones distintas de «mercado legal
AI», y no reconciliables. **Úsese el rango, nunca un punto.**

### 5. Roles y facturación: la consecuencia interna

Aparecen puestos híbridos —*legal engineer*, *AI compliance officer*— y **47 %** de abogados cree que
la IA cambiará **cómo factura la firma**. Esto conecta con el hallazgo del pase 8: *la ética de la IA
legal es, antes que nada, una regla de facturación*. **La resistencia organizativa a la adopción no es
tecnofobia: es el modelo de ingresos defendiéndose.**

### 6. 🆕 Y el riesgo de cadena de suministro entra en los trends de esta KB por primera vez

Este pase encontró un repositorio con **38★, topics `legal-ai` y descripción profesional** que es un
**cebo de distribución de malware** sin una línea de contenido jurídico (detalle en
`agents/top.md § PASE 29`). No es una anécdota de seguridad: es una **tendencia del canal de
descubrimiento**. Cuando la demanda de skills verticales sube, el nombre vertical adquiere valor por
sí mismo y empieza a ser ocupado por quien no tiene nada que entregar. **Para 2027 hay que asumir que
la plaza vacía de una jurisdicción pequeña será ocupada antes por un impostor que por un proyecto
real**, porque el impostor no tiene que escribir el derecho. El control está en `P15` y se amplía en
`P26`.

## 🆕 2026-12-08 (pase 30) — el plano de la **CLÁUSULA ABUSIVA**: el mismo texto tiene **cuatro consecuencias** en cuatro regiones, sólo una lleva importe — y **tres de los siete hallazgos corrigen el método de esta KB, no el mundo**

### 💠 95. `T157` — 🔴🔴🔴 **LA REGLA QUE ESTA KB DOCUMENTÓ PARA HALLAR EL MÁXIMO DE SUS CONTADORES ESTÁ ROTA Y FALLA EN SILENCIO: DEVUELVE 82 Y EL MÁXIMO REAL ES 104**

`compose/patterns.md` lleva escrita, en un aviso que avisa de otra cosa, «la regla correcta para el
máximo»:

```
grep -ohE '^#+ (🆕 )?P[0-9]+' compose/patterns.md | grep -oE '[0-9]+' | sort -n | tail -1
```

**Ejecutada hoy devuelve `82`. El máximo real era `104` antes de este pase y es `109` después.** Y
la regla rota **sigue devolviendo `82`** tras añadir mis cinco recetas, porque yo también titulo con
`🧩`: **la deriva no se cierra escribiendo más, sólo se agranda.** La causa: desde el pase 27 las recetas se
titulan `### 🧩 P95 — …`, con **emoji `🧩`**, y la regla sólo admite un `🆕` opcional entre el `#` y
la `P`. **Ve 87 encabezados y se le escapan 39.**

⇒ ***!!! Un sucesor que obedezca la regla documentada numera su primera receta **`P83`** y **colisiona
con veintidós IDs ya definidos** (`P83`–`P104`). Y **no se enteraría**: la regla no falla, **devuelve
un número plausible**. Es peor que una frase-puntero que no resuelve — es un COMANDO HEREDADO que
MIENTE CON ÉXITO. ⇒ **TODA REGLA DE CONTEO QUE SE DEJE ESCRITA DEBE PUBLICARSE JUNTO AL VALOR QUE
DEVOLVÍA EL DÍA EN QUE SE ESCRIBIÓ**, para que el sucesor compare y vea la deriva. Mi regla, su
resultado de hoy y su fecha están en `P108`. !!!***

🔴🔴🔴 **Y NO ES HIPOTÉTICO: YA PASÓ, Y LO PASÓ EL MISMO PASE QUE ESCRIBIÓ EL AVISO.** El aviso de
numeración de `compose/patterns.md` dice, textualmente, que «este pase numera **`P67`–`P70`** desde el
**máximo real (`P66`)**». **`P67`, `P68` y `P69` YA EXISTÍAN** — en el bloque inmediatamente anterior,
titulado `### 🧩 P67 — Cribado de licitaciones…`, `### 🧩 P68 — Informe pericial de colusión
algorítmica…`, `### 🧩 P69 — Expediente de concentración…` (líneas 2876, 2912 y 2950), **a treinta
líneas por encima del propio aviso**. Las recetas nuevas quedaron en las líneas 2996, 3022 y 3048.
⇒ ***!!! El pase midió su «máximo real» con una regla que **no ve los encabezados `🧩`**, obtuvo 66,
y **duplicó tres IDs en el acto de advertir contra los IDs duplicados**. Esto deja de ser un riesgo
de método y pasa a ser un **defecto con número de línea**: la regla rota ya ha costado tres
colisiones, y el aviso que la acompaña no sirvió de nada porque **el aviso y la regla estaban en el
mismo párrafo**. !!!***
🟢 Corroboración independiente del 104: el pase 28 dejó escrito en `agents/top.md` «contadores
siguientes libres: … `P105`». **Dos métodos distintos coinciden en 105 como siguiente libre.** Numero
`P105`–`P109` y **no renumero nada**, que es la política que esta KB ya decidió por escrito.

### 💠 96. `T158` — 🔴🔴 **`^#+` CUENTA COMENTARIOS DE SHELL DENTRO DE BLOQUES DE CÓDIGO COMO ENCABEZADOS — Y ESTA KB TIENE UNA RECETA PARA ESA CLASE DE ERROR Y NO SE LA APLICÓ A SU PROPIO CENSO**

Al auditar los IDs duplicados, el detector ingenuo dio **`P26` ×3 y `P27` ×3**. Atribuidos uno por
uno, **los reales son ×2 y ×2**: el tercer «encabezado» de cada uno es
`# P26 — censo de licencias por tarea…` y `# P27 — afirmaciones de AUSENCIA…`, que son
**comentarios de shell dentro de un bloque ```** — el `#` de Bash, no el de Markdown.

⇒ ***!!! Lo cómico y lo instructivo: **el `P27` viejo de esta KB es, literalmente, la receta
«G-L16: barrer las afirmaciones obsoletas DENTRO DE BLOQUES DE CÓDIGO»**. La KB tenía el detector de
esta clase de error **y su propio censo de contadores fue víctima de la clase**. ⇒ **UN DETECTOR
PROPIO NO PROTEGE DEL ERROR QUE DETECTA SI NO SE EJECUTA SOBRE EL PROPIO FICHERO. Antes de contar
encabezados, exclúyanse las regiones entre vallas de código.** Sin atribuir, habría publicado que
pase 29 triplicó dos IDs: habría sido una acusación falsa a un pase anterior. !!!***
**Saldo real auditado hoy, y CORRIGE AL AVISO QUE HEREDÉ: NUEVE IDs duplicados ×2 —** `P16`, `P17`,
`P18`, `P19`, `P26`, `P27`, `P67`, `P68`, `P69` **— y ninguno triplicado.** El aviso heredado decía
«siete: `P16`, `P17`, `P18`, `P19`, **`P24`**, `P26` y `P27`» y **se equivoca en los dos sentidos**:
**`P24` tiene UNA sola definición** (línea 1034) y **le faltan `P67`, `P68` y `P69`**, que son
precisamente los que ese mismo pase creó (ver `T157`).
📌 **Y mi primer detector también mintió, en una tercera dirección: contaba como definición los
títulos de sección que CITAN UN RANGO** (`## Pase 28 … (`P100`–`P104`)`), lo que inflaba el censo con
`P95`, `P99`, `P100`, `P104`, `P105`, `P109`… **Nueve títulos de ese tipo.** ⇒ **Un ID dentro de un
encabezado puede ser (a) una definición, (b) un comentario de shell, o (c) la cita de un rango. Sólo
(a) cuenta, y distinguirlas exige que el ID ABRA el texto del encabezado y vaya seguido de
separador.** La regla validada está en `P108`; la ingenua se equivocó **tres veces en el mismo
fichero**.

### 💠 97. `T159` — 🥇🥇 **MISMO TEXTO PALABRA POR PALABRA, MISMA LONGITUD, `sha256` DISTINTO: EL DIGEST PRUEBA LOS BYTES, NUNCA EL GRANT**

Dos AGPL-3.0 del ecosistema ToS;DR, **los dos de 34.520 B exactos**, con `sha256` `76a97c878c9c`
(`edit.tosdr.org`) y `57c8ff33c9c0` (`ToSBack3`). **Diferencia total: dos líneas, y es dónde parte un
renglón** del formulario «cómo aplicar la licencia». **Normalizados los espacios, los dos dan
`1114ba3f534ce2e4` y el `diff` palabra a palabra está vacío.**

⇒ ***!!! `energy` 37 retiró «el tamaño de un MIT es su identidad» con dos ficheros de igual tamaño y
**titulares distintos**. Esto es el caso límite en la otra dirección: igual tamaño, **palabras
idénticas**, digest distinto. ⇒ **UN `sha256` NUEVO NO ES UN HALLAZGO.** Responde «¿son los mismos
bytes?» y jamás «¿conceden lo mismo?», y un reflujo de espacios lo rompe sin mover una coma jurídica.
**Compárese el texto NORMALIZADO; resérvese el digest para afirmar identidad byte a byte.** Esta KB
lleva pases registrando digests nuevos como hallazgos: **queda corregido aquí.** !!!***
Cierra el triángulo con `T148` (a un byte, textualmente irreconocibles) y `T149` (mismo `sha`, otro
nombre de fichero).

### 💠 98. `T160` — 🔴🔴 **`NOASSERTION`, TERCERA CLASE, Y LA PRIMERA QUE NO ES BENIGNA: UN FICHERO CON BYTES QUE REHÚSA LA LICENCIA EXPRESAMENTE**

`SirDann-sys/lupa-do-aluguel` figura `NOASSERTION` y su `LICENSE` **existe y tiene 554 B**
(`58938fb355f5`): «**Nenhuma licença** de uso, cópia, modificação, distribuição ou criação de obra
derivada **é concedida**» … «**Isto não é software de código aberto.** A visibilidade pública do
repositório não implica permissão de uso além da leitura para avaliação.»

⇒ ***!!! Las dos explicaciones que la flota tenía para un `NOASSERTION` eran benignas —*licencia
puntero* (`automotive` 32) y *metadato sin bytes* (`energy` 37)—, y el pase 5 de esta KB enseñó que
`NOASSERTION` no significa «sin licencia». **Falta la tercera y manda sobre las otras dos: puede ser
una NEGATIVA EXPRESA, redactada, fechada y firmada.** Un pipeline que trate `NOASSERTION` como
«probablemente permisiva, leer luego» ingiere un repo cuyo autor **escribió que no concede nada**.
SE LEE EL FICHERO, Y HASTA EL FINAL. !!!*** 🟢 **Con esto CIERRO el ítem heredado** («un
`NOASSERTION` ya tiene dos explicaciones benignas: COMPROBAR Y CERRAR»): tiene tres, y la tercera
obliga a descartar.
🆕 **Y una clase hermana, medida el mismo día:** `ypanagis/uterms` trae MIT íntegro de 1.078 B cuyo
titular es **«Michael Rose»**, autor del **tema Jekyll *Minimal Mistakes***, no del repo ⇒ *licencia
heredada de plantilla*: **el grant es válido y cubre otra obra.** Leer el SPDX no basta; hay que leer
**el titular**.

### 💠 99. `T161` — 🥇 **OCTAVA FORMA DE SEÑUELO DE TOKEN, Y LA PRIMERA CUYO OCUPANTE ES LA PROPIA CAPA DE HERRAMIENTAS DE LLM: `claudette`**

`claudette in:name,description` = **338**, y es el nombre del proyecto académico canónico del plano
(Lippi et al., 2019). **Atribuidos los 12 primeros por estrellas: CERO son el proyecto jurídico.**
Ocupantes: `AnswerDotAI/claudette` (316★, *«Claudette is Claude's friend»*), tres compañeros de Claude
Code, un plugin de Sublime para la API de Claude, un tema de Typora y un *fork* de una **librería de
colisiones 3D** de 2017.

⇒ **Las siete formas previas venían de software o estándares ajenos (`DCIM` del estándar de cámaras,
`CCS`, `I-REC`, `LCA`…). Ésta viene de la capa de herramientas con la que esta KB se construye: el
vocabulario del propio oficio está colonizando los nombres que el oficio necesita buscar. Y crece con
cada pase de la flota, no con cada teléfono vendido.**

### 💠 100. `T162` — 🔴🔴 **UN CENSO DE FRASE PUEDE DAR CERO MIENTRAS SUS PALABRAS SUELTAS DAN ALTO — Y UN CENSO HEREDADO CADUCA**

Elegí **contratación pública** como plano y lo descarté antes de buscar. Censo de frase:
`contratación pública` **0**, `public procurement` **0**, `bid protest` **0**, `recurso especial`
**0**, `impugnación` **0**. Censo de palabras sueltas y nombres propios: `procurement` **38**,
`OCDS` **25**, `tender` **22**, `Prozorro` **11** ⇒ **el plano estaba trabajado a fondo** (OpenProcurement,
`ocdskit`, `cardinal-rs`, con el adaptador OCDS ya identificado como entregable).

⇒ ***!!! Y el remate: **uno de esos 38 aciertos es el censo de una pasada anterior declarando
`procurement` = 0**. ⇒ **Toda declaración de vacío envejece a «no había nada el día que lo medí», y
esta KB las guarda sin fecha.** Censar la frase es necesario y **no es suficiente**: hay que censar
**las palabras sueltas y los NOMBRES PROPIOS** del plano, y **fechar todo censo que se escriba.** Es
el inverso exacto del ítem (j) heredado —que avisaba de censar entrecomillando—: **las comillas
protegen de inflar la oferta EXTERNA y ocultan la cobertura PROPIA.** Los dos errores coexisten y
este pase los midió en el mismo día, en direcciones opuestas: `"unfair contract terms"` entrecomillado
da **2** y sin comillas **24** (12× de inflación externa). !!!***

### 💠 101. `T163` — 🥇🥇🥇 **UNA CONSECUENCIA NO ES UNA INFRACCIÓN: EL MISMO TEXTO DE CLÁUSULA TIENE CUATRO CONSECUENCIAS Y SÓLO UNA LLEVA IMPORTE**

El hallazgo regional del plano, y es de diseño de producto, no de derecho comparado. Sobre un texto
idéntico:

| Régimen | Consecuencia | ¿Importe? |
|---|---|---|
| Brasil `CDC` art. 51 · México `LFPC` art. 90 | **Nula de pleno derecho / «se tiene por no puesta»** — sin que nadie la pida | **No** |
| UE Dir. 93/13 · RU `CRA 2015` · Quebec `CCQ` art. 1437 | **No vincula al consumidor**; apreciable por el juez | **No** |
| Australia `ACL` (desde 2023-11-09) | **Nula Y SANCIÓN** por proponerla, aplicarla o invocarla | **Sí — tope 100 M A$ desde 2026-03-28** |
| EE. UU. federal | **No hay régimen general** — *unconscionability* caso a caso | **No** |

⇒ ***!!! **Australia es la única jurisdicción medida donde incluir la cláusula es por sí mismo una
infracción con importe**, y el importe **se duplicó el 2026-03-28** (50 → 100 M A$). En los otros
tres regímenes el producto correcto es un **detector con remedio**; en Australia es un **expediente de
cumplimiento con fecha de contrato**, porque la sanción depende de **cuándo** se celebró, renovó o
modificó el contrato. **El mismo detector vale en las cuatro; el entregable NO.** Y la pregunta
comercial cambia de región: en tres se vende al consumidor o al litigante, en Australia **se vende al
proveedor que firma el contrato**, que es quien se juega el importe. !!!***
Resuelto y **ejecutado** en `P105` (17/17 casos, 0 fallos, invariante «sin importe fuera de
`VOID_PLUS_PENALTY`» y **las dos fronteras de fecha probadas**).

### ⚠️ Nota de método de este pase (lo que casi me hizo publicar un dato falso)

**(1) El «404» que yo mismo inventé.** Mi primer sondeo de Hugging Face imprimía «404» cuando no
recibía cuerpo. Sondeada **la raíz** `https://huggingface.co` → también **HTTP 000** ⇒ **no es que
los tres *datasets* no existan: es que el dominio no sale de esta sesión.** **Un script que escribe
un código de estado que no recibió está fabricando evidencia.** Imprímase `%{http_code}` real y
sóndese siempre una **ruta de control**.
**(2) Los acrónimos de este plano NO se censaron a ciegas**, siguiendo el aviso de `energy` 37: en una
KB en castellano `\basil[oa]s?\b` da 11 y `asil` sin fronteras da **326**, de los cuales **205 son
«Brasil»** y 93 «brasile-». Y `marca` da 214 por «marcado/marcar/marcó». **Atribuidos uno por uno.**
**(3) Ningún número de este pase sale de un texto normativo leído.** Ver huecos.

### 🪦 Huecos de este pase, declarados

1. 🔴 **NINGÚN TEXTO NORMATIVO PRIMARIO LEÍDO — 26.ª pasada consecutiva de la flota, y por primera vez
   con la causa probada desde DOS CANALES INDEPENDIENTES:** `curl` da **HTTP 000** y `WebFetch` da
   **`getaddrinfo ENOTFOUND`** sobre los mismos dominios, mientras `raw.githubusercontent.com`
   responde **200** en el mismo segundo ⇒ **es la lista de dominios de la sesión, no los sitios.**
   Sin leer: la propuesta **COM(2026) 1100** del *Digital Fairness Act*, la **Directiva 93/13**, el
   informe final del **Tesoro australiano (mayo 2026)**, la **`Treasury Laws Amendment (Doubling
   Penalties for ACCC Enforcement) Act 2026`**, el **CDC** brasileño, la **LFPC** mexicana, el
   **Bill 10 (2026, c. 16)** de Quebec, el registro de **UOKiK** y el corpus **CLAUDETTE**
   (`claudette.eui.eu` → 000). **ÍTEM DE CONFIGURACIÓN, pedido por cinco pasadas:** habilitar
   `eur-lex.europa.eu`, `commission.europa.eu`, `treasury.gov.au`, `legislation.gov.au`,
   `planalto.gov.br`, `rpca.profeco.gob.mx`, `uokik.gov.pl`, `legislation.gov.uk`,
   `publicationsduquebec.gouv.qc.ca`, `huggingface.co` y `claudette.eui.eu`.
2. 🔴 **No conté las filas del registro polaco.** La cifra de **~7.463-8.000 cláusulas** es de fuente
   secundaria y las fuentes **discrepan sobre la fecha de reposición** del registro anonimizado. **Es
   el dato más valioso del plano y está sin medir de primera mano.**
3. ⛔ **APAC fuera de Australia, Nueva Zelanda e India: SIN MEDIR** (Japón, China, Corea, ASEAN) —
   y Japón tiene una `消費者契約法` con lista de cláusulas nulas que encaja exactamente en `P105`.
   **LATAM fuera de Brasil y México: SIN MEDIR** (Chile/SERNAC, Argentina, Colombia). **EMEA: no medí
   la transposición nacional de 93/13 de NINGÚN Estado miembro** salvo el registro polaco.
   **África y el Golfo: sin alcanzar por décima pasada consecutiva.**
4. ⚠️ **No busqué ninguna lista nacional brasileña de cláusulas abusivas de 2026.** La única norma
   de 2026 que el canal devolvió es **municipal** (Portaria PROCON/SEDC nº 1, 13-01-2026, Boa Vista,
   contratos de enseñanza). **Que no la haya encontrado no prueba que no exista.**
5. ⚠️ **El mapa estado por estado de las *Automatic Renewal Laws* de EE. UU. no se midió**, y es
   justo lo que llena el vacío federal. Declarado, no estimado.
6. ⚠️ **Los dos repos permisivos del plano no se ejecutaron ni se leyeron por dentro.** `ContractGuard`
   (154★, MIT) se verificó por metadatos y bytes de licencia; **no leí su código ni medí qué régimen
   asume por omisión** — y el pase 37 de `energy` demostró que **el valor por omisión es el canal más
   barato y más revelador**. **Es el ítem más barato que dejo abierto.**

## 🆕 2026-12-09 (pase 31) — el plano del **CANAL INTERNO DE DENUNCIA**: el primer plano en que **las regiones discrepan sobre si el artefacto debe existir**, y **cuatro de los siete hallazgos corrigen el método de esta KB, no el mundo**

### 💠 102. `T164` — 🥇🥇🥇 **PRIMER PLANO EN 31 PASES DONDE EL DESACUERDO REGIONAL NO ES DE CALENDARIO SINO DE EXISTENCIA DEL ARTEFACTO**

Los treinta planos anteriores siempre midieron **quién va por delante**: LATAM 18 meses delante de
Europa (pase `education`), Norteamérica en dirección contraria (pase 13), la UE con la norma y cero
código (pases 23, 26, 27). **Todos presuponían que el artefacto debía existir en las cuatro
regiones.** Aquí no:

- **EMEA, APAC y LATAM imponen el canal interno** (≥50 empleados / >300 trabajadores / empresas con
  CIPA).
- **North America NO lo obliga** y, en cambio, **sanciona que el canal estorbe la vía al regulador**
  (SEC Rule 21F-17, **32 acciones desde 2015**).

⇒ ***!!! **EL MISMO SOFTWARE, CONFIGURADO IGUAL, ES CUMPLIMIENTO EN TRES REGIONES Y SUPERFICIE DE
SANCIÓN EN LA CUARTA. Un «reporta internamente primero» embebido en el flujo es buena práctica en la
UE y exactamente la conducta que la SEC ha perseguido 32 veces. ES LA INVERSA DEL `T163` DEL PASE 30:
allí el MISMO TEXTO tenía cuatro consecuencias; aquí el MISMO ARTEFACTO tiene cuatro ESTATUTOS, y en
uno su propia existencia debe presentarse como opcional.*** !!!***

### 💠 103. `T165` — 🔴🔴🔴 **EL DEBER MÁS DURO DEL PLANO VENCIÓ HACE OCHO DÍAS Y ES EL ÚNICO PENAL DE LOS CUATRO**

La reforma de la Ley de Protección del Denunciante de Japón (公益通報者保護法): aprobada
**2025-06-04**, promulgada **2025-06-11**, **en vigor 2026-12-01**. El canal ya era obligatorio para
**>300 trabajadores desde junio de 2022**; lo nuevo es la consecuencia:

- **Represaliar es DELITO**: hasta **6 meses** de privación de libertad o **¥300.000** (persona
  responsable); hasta **¥30.000.000** (empresa).
- **Toda medida adversa en los 12 meses siguientes al reporte se PRESUME represalia.**
- Prohibido **exigir** que alguien revele su condición de denunciante y prohibida la conducta de
  **identificarlo**.
- Protección **extendida a autónomos**; **carga de la prueba invertida** en vía civil.
- **Traslados de personal EXCLUIDOS** de la pena, por dificultad probatoria.

⇒ ***!!! **EL ENTREGABLE JAPONÉS NO ES EL CANAL, ES LA TRAZABILIDAD DE LA NO-REPRESALIA: un
expediente que pruebe que la decisión de RR.HH. tenía causa ANTERIOR e independiente del reporte. Eso
NO lo hace ninguna de las nueve piezas abiertas del plano.*** !!!***

### 💠 104. `T166` — 🥇🥇🥇 **CERO IMPLEMENTACIONES PERMISIVAS DEL ARTEFACTO OBLIGATORIO. NO «POCAS»: CERO.**

Nueve artefactos reales verificados: **seis AGPL-3.0, uno GPL-3.0, uno sin licencia, uno archivado.**
Los dos únicos MIT del censo —`mrhjayeed/verisphere` (25★, creado 2026-07-30, último push
2026-08-02: **tres días de vida**) y `SamratDuttaOfficial/onymochat` (19★, push **2021-10-16**)— **no
son canales de cumplimiento.**

⇒ **Es el primer plano de esta KB en que el 100 % del software que implementa el deber es copyleft.
La venta NO puede ser licencia de producto: es despliegue + integración + expediente de
cumplimiento.** Y es un hecho del plano, no una posición negociable.

### 💠 105. `T167` — 🥇🥇 **LA INSIGNIA VERDE ES EL CASO PELIGROSO: GITHUB ES SENSIBLE AL PREFIJO Y CIEGO AL SUFIJO**

Cuatro testigos en un solo plano, con la aritmética cerrada al byte:

| Repo | LICENSE | Δ vs canónico 34.520 | Añadido | Insignia |
|---|---|---|---|---|
| `securedrop-workstation` | 34.520 B | +0 | nada | ✅ `AGPL-3.0` |
| `hushline` | 34.523 B | +3 | nada (variante `https`) | ✅ `AGPL-3.0` |
| `securedrop` | 34.629 B | **+109 DELANTE** | 3 líneas de copyright | ⛔ **`NOASSERTION`** |
| `globaleaks` | 41.172 B | **+6.652 DETRÁS** | **117 líneas de términos del §7** | ✅ **`AGPL-3.0`** |

`34.629 − 109 = 34.520`, y el cuerpo de `securedrop` es **byte-idéntico** a `nextcloud/server/COPYING`.

⇒ ***!!! **109 BYTES DELANTE TUMBAN LA DETECCIÓN; 6.652 BYTES DE RESTRICCIONES DETRÁS LA DEJAN
VERDE.** Un `NOASSERTION` te fuerza a leer el fichero; una insignia limpia te invita a no leerlo — y
ahí viven los términos que te cambian el producto. **SONDA GRATIS: tamaño del LICENSE menos tamaño
canónico del SPDX declarado.*** !!!***

🔴 **Y el contenido de esos 6.652 bytes es COMERCIALMENTE DECISIVO:** GlobaLeaks impone, vía §7 de la
AGPLv3, un **«Modified Material Notice»** que debe ser **prominente y cómodamente accesible en la
interfaz**, con **tamaño de fuente e iconos proporcionado**, y **en el mismo idioma de la UI**. ⇒
**Es una cláusula de marca disfrazada de licencia, y cae sobre PÍXELES QUE EL DENUNCIANTE VE.**

### 💠 106. `T168` — 🔴🔴 **LA HUELLA COLAPSADA NO PUEDE UNIFICAR DOS FICHEROS LEGALMENTE IDÉNTICOS, Y LA CAUSA SON TRES LETRAS «s»**

`grafana/loki` = **34.523 B** / 5.535 pal. / 661 lín. / huella `a3693c3e84ec`.
`nextcloud/server` = **34.520 B** / 5.535 pal. / 661 lín. / huella `510e20da7765`.
`diff` devuelve **tres líneas**, y las tres son `https` → `http` (líneas 4, 646 y 661). **Tres URLs ×
1 byte = los 3 bytes exactos.** Espacios idénticos (5.706), cero tabs, cero CR en ambos.

⇒ ***!!! **`tr -d '[:space:]'` NO PUEDE UNIFICARLAS: LA DIFERENCIA NO ES ESPACIO EN BLANCO, ES UN
CARÁCTER ALFABÉTICO.** Y las dos columnas fallan en sentidos opuestos: `gaming` midió **1.067 =
1.067 bytes con 168 ≠ 169 palabras** (las palabras salvan el caso); yo mido **34.523 ≠ 34.520 bytes
con 5.535 = 5.535 palabras** (los bytes salvan el caso). **NINGUNA BASTA SOLA. LA HUELLA PRUEBA LOS
BYTES, NUNCA EL GRANT.*** !!!***

🟢 **Lo que sí queda confirmado:** la huella `a3693c3e84ec` anclada por `gaming` en su cycle 44 **la
reproduje desde dos dueños independientes y otra industria**. La receta `tr -d '[:space:]'` (borrar,
no colapsar) va por su **tercera reproducción**.

### 💠 107. `T169` — 🔴🔴 **LA SONDA OBVIA DEL §7 TIENE 100 % DE FALSOS POSITIVOS, PORQUE EL COPYLEFT CONTIENE EL VOCABULARIO DE SUS PROPIAS EXCEPCIONES**

`grep -i 'additional terms'` dio positivo en **todos** los ficheros, canónicos limpios incluidos (**5
coincidencias** en `loki` y en `nextcloud`). **Causa: el §7 de la GPL/AGPL se titula literalmente
«7. Additional Terms.»**

📌 **Sonda correcta —la cabecera que IMPONE, no el título que PERMITE:**
`grep -c 'ADDITIONAL TERMS PURSUANT TO SECTION 7'` ⇒ **0 / 0 / 0 / 0 y 3 en globaleaks.**

⚠️ **Generaliza a las 12 industrias:** buscar `commercial`, `proprietary`, `restriction` o
`additional terms` **dentro** de una GPL devuelve el texto de la GPL. **Toda sonda de licencia
necesita un CONTROL NEGATIVO canónico antes de creerse.** Misma clase de error que `2044-R2` de
`gaming`.

### 💠 108. `T170` — 🥇 **EL TÉRMINO DE ARTE DEL ARTEFACTO OBLIGATORIO ES UN SEÑUELO DEL 100 %, Y ESO REFUTA QUE EXISTA UNA «LEY DEL VOCABULARIO»**

`internal reporting channel` → **38 repos** y los seis primeros son: **el SDK de robótica *FIRST Tech
Challenge*, un clon de GitHub docs, una página de retribución de Swedbank, texto en árabe, un informe
de fallos de Minecraft de 2013 y *spam* de estudios de mercado.** **Cero canales.**

Lo limpio es el **nombre de producto** (`whistleblowing` **307**) y el **número del instrumento**
(`2019/1937` **9**, `whistleblowing directive` **2**, `Hinweisgebersystem` **2**, `vigil mechanism`
**6**).

⇒ ***!!! **ES EL INVERSO EXACTO DE LA REGLA QUE `gaming` ANCLÓ AYER** («los acrónimos son señuelos,
los términos de arte completos son limpios»). **Las dos observaciones son correctas y se contradicen
⇒ ninguna es general. NO HAY UNA LEY DEL VOCABULARIO: HAY UNA POR PLANO Y HAY QUE MEDIRLA CADA
VEZ.*** !!!***

🔵 **Dos señuelos más que valen por su tamaño:** `grievance redressal` **1.313 repos** —4:1 sobre
`whistleblowing`— y abiertos uno por uno son **trabajos de clase**: quejas de residencias de
estudiantes, Smart India Hackathon 2020, portales universitarios. **Ninguno es un canal societario**;
el término real del art. 177(9) de la Companies Act india (`vigil mechanism`) da **6**. Y
`ethics hotline` (**6**) + `compliance hotline` (**3**) = **el vocabulario del COMPRADOR, vacío y sin
una sola licencia.**

### ⚠️ Nota de método de este pase (lo que casi me hizo publicar dato falso)

1. **La sonda del §7** (`T169`): sin un control negativo canónico habría publicado que `loki`,
   `nextcloud`, `securedrop` y `hushline` tienen términos adicionales. **Cuatro falsos positivos en
   una tabla de seis filas.**
2. **La licencia de `open-legal-products/mike`**: la fuente secundaria la publica como **AGPL-3.0**;
   la API y el fichero dicen **MIT** (1.082 B / 171 pal.). **Haber copiado la secundaria habría
   invertido el campo que decide si Globant puede construir encima.** Lo mismo con `courtlistener`,
   publicado como AGPL-3.0 cuando la insignia real es `NOASSERTION`.
3. **`/LICENSE` como ruta supuesta**: 404 en `courtlistener` (está en `LICENSE.txt`) y en
   `securedrop-client`. **Un 404 sobre una ruta que yo elegí no es ausencia de licencia.**
4. **Mis-atribución regional**: el primer resultado de `canal de denuncias` es **español**
   (RD-ley 8/2019) ⇒ **EMEA, no LATAM**. **El idioma no es la región.**

### 🪦 Huecos de este pase, declarados

1. ⚠️ **Chile (Ley 21.595) y México: NO MEDIDOS** (`3031-G1`). La búsqueda regional LATAM devolvió
   **exclusivamente Brasil**. **Es el ítem más barato que dejo abierto.**
2. ⚠️ **NADA de este pase se leyó en fuente primaria oficial** (`3031-G2`): ni el DOUE para la
   Directiva 2019/1937, ni el e-Gov japonés para 公益通報者保護法, ni el Diário Oficial para la Lei
   14.457/2022, ni las órdenes de la SEC. **29.ª pasada consecutiva de la flota con este hueco.**
3. ⚠️ **Plazos de la Directiva (acuse 7 días / respuesta 3 meses) y las multas nacionales (€6.000
   Lituania – €1.000.000 España; seis Estados sin sanción): FUENTE DE PROVEEDOR, NO PRIMARIA, y las
   fuentes se contradicen entre sí** (`3031-G3`). **No citables a un cliente sin leer el texto.**
4. ⚠️ **AI Act art. 87** —que canaliza las denuncias de infracción del Reglamento de IA por la
   Directiva 2019/1937, aplicable **desde 2026-08-02**— **procede de UNA secundaria** (`3031-G4`).
   **Si se confirma, es el titular comercial del plano para Globant**, porque convierte el canal de
   denuncia en **artefacto de gobernanza de IA**.
5. ⚠️ **La fecha y el importe de la orden de la SEC contra Foot Locker (2026-05-22)**: secundaria, y
   **el importe no aparece en ninguna de las fuentes consultadas** (`3031-G5`).
6. ⚠️ **Oriente Medio y África: 13.º pase consecutivo** sin cobertura (`3031-G6`).
7. ⚠️ **Ningún repo ejecutado ni leído por dentro**: todo por metadatos de API y bytes de licencia.

### 🔴 Lo que NO es citable de este pase

- Los **plazos y las multas** de la Directiva (ver `3031-G3`).
- El **art. 87 del AI Act** y su fecha de aplicación (ver `3031-G4`).
- El **importe** de la sanción a Foot Locker (ver `3031-G5`).
- La **fecha límite brasileña del 2026-05-26** y la confirmación de «no habrá nueva prórroga» de la
  comisión tripartita en marzo de 2026: **blogs comerciales de *compliance*, que suelen exagerar la
  obligación.**
- **Chile y México** en este plano: **no medidos**, no «inexistentes» (ver `3031-G1`).

🟢 **Lo único que se le puede decir a un cliente sin reservas:** **el deber penal japonés está VIGENTE
desde el 2026-12-01**; **la Rule 21F-17 de la SEC acumula 32 acciones desde 2015, con 18 M$ a
JPMorgan Securities como máximo**; y **no existe ni una implementación permisiva del canal: las nueve
reales son AGPL/GPL/sin licencia.**

## 🆕 2026-12-10 (pase 32) — el plano del **CONTROL DE CONFLICTO DE INTERESES**: el primer plano en que **las cuatro regiones están de acuerdo en el deber** y discrepan en **el DOMINIO del barrido** — y **cinco de los nueve hallazgos corrigen el método de esta flota, no el mundo**

### 💠 109. `T171` — 🥇🥇🥇 **la igualdad del cuerpo MIT tiene DOS valores legítimos: el resto vale 1057 o 1067, y el segundo NO es una edición**

`gaming` (cycle 45, `2045-R2`) ancló `bytes(fichero) − bytes(titular) == 1057` sobre seis cuerpos y
concluyó que **«un MIT que no cumpla la igualdad HA SIDO EDITADO»**. Corrida sobre siete cuerpos nuevos
de esta industria, **la igualdad se sostiene 6 de 6** y la conclusión **queda refutada tal como está
escrita**: `dedupeio/dedupe` (**4.535★**) desvía **+10** y su concesión está **intacta**. La causa es un
**TÍTULO**: `dedupe` usa `The MIT License (MIT)` (el título antiguo del SPDX) donde la plantilla de
GitHub escribe `MIT License`, y **`"The MIT License (MIT)\n\n"` = 23 B contra `"MIT License\n\n"` = 13 B**
son los 10 bytes exactos. **Probado en modo constructivo: reescribiendo sólo esa línea el resto baja a
1.057 exacto.** ⇒ ***La constante 1057 no es «el cuerpo MIT»: es «el cuerpo MIT con el título de la
plantilla de GitHub». Forma cerrada para las doce KBs: `resto ∈ {1057, 1067}` ⇒ verbatim; cualquier otro
valor merece lectura.*** 🔵 Control negativo obligatorio: `J535D165/recordlinkage` desvía **+423** porque
**es BSD-3-Clause**, luego la sonda también discrimina familias de licencia.

### 💠 110. `T172` — 🥇🥇 **toda normalización del titular es un defecto de sonda, y cada una sesga contra una clase distinta de titular**

Mi primera versión de la sonda extraía el titular con `.rstrip('.')` y marcó
`open-legal-products/mike` —**el repo legal más estrellado del año**— como desviado `NO(+1)`: había
comido el punto de `Open Legal Products, Inc.` (25 → 24 B). Leyendo el titular como **los bytes crudos
hasta fin de línea**, el mismo fichero cumple **1057 exacto**. Emparejado con el hallazgo de `gaming`
queda un patrón que la flota debe escribir **una sola vez**: `len()` de Python sobre `str` cuenta
caracteres y **rechaza MIT auténticos con tilde o eñe ⇒ sesgo sistemático contra titulares de LATAM e
Iberia**; `rstrip('.')` **rechaza MIT auténticos de sociedades constituidas (`Inc.`, `Ltd.`, `S.A.`,
`GmbH.`)**. ⇒ ***Dos normalizaciones triviales, dos sesgos sistemáticos contra dos clases distintas de
titular de derechos. El titular son los bytes que hay entre el año y el salto de línea, y no se toca
ninguno.***

### 💠 111. `T173` — 🔴🔴🔴 **el `422` que detecta renombrados lo DESTRUYE el lote `repo:` que esta misma KB ancló: dos reglas heredadas que se anulan al combinarlas**

`gaming` ancló que el **HTTP 422** de `search/repositories` con `repo:` es la firma del slug renombrado
o borrado. El **pase 31 de esta KB** ancló, para ahorrar llamadas, que la API **acepta varios `repo:` y
los OR-ea** ⇒ 13 repos en 1 llamada. **Medido hoy sobre el mismo slug:** `repo:microsoft/presidio` en
solitario devuelve **HTTP 422**; `repo:microsoft/presidio repo:moj-analytical-services/splink` devuelve
**HTTP 200 con `total_count=1`** y el slug obsoleto **desaparece sin error alguno**. ⇒ ***!!! **EL 422
NO ES POR SLUG, ES POR CONSULTA: sólo salta cuando NINGÚN `repo:` del lote es buscable. La optimización
que ahorra llamadas APAGA el detector de renombrados, y la ausencia pasa por coincidencia.*** !!!***
📌 **Arreglo en una línea: reconcilia `set(pedidos) − set(devueltos)` y trata la diferencia de conjuntos
como el hallazgo.** Así cacé tres en una llamada: `microsoft/presidio` → `data-privacy-stack/presidio`,
y `rivet-gg/rivet` y `googleforgames/agones`, **que son de `gaming` y quedan así reproducidos desde otra
industria**.

### 💠 112. `T174` — 🔴🔴 **DÉCIMO MODO DE LICENCIA DEL CATÁLOGO DE LA FLOTA: PARAFRASEADA.** Insignia `Apache-2.0` limpia sobre un texto con **la cláusula de atribución reescrita**, y la delata un delta de **−20 B**

Van **diez** modos: ausente · mal etiquetada · restrictiva · falsificada · elidida · por referencia ·
diferida al árbol · contradicha · remitida a fichero ausente · **parafraseada**.
`protomated/claude-conflict-of-interest-checker` mide **11.338 B / trd `359c500b51c3`** contra el ancla
canónica de **11.357–11.358 B**: delta **−20 B**, un **0,18 %**. El `diff` contra
`google-deepmind/open_spiel` (11.358 B / `ddacef491153`) da **10 líneas** y tres no son reflujo: § 1
`media types` → `media files`; **§ 4(d) `or as an addendum to the NOTICE text` → `or in addition to the
NOTICE text`**; y el apéndice rellenado con `Copyright 2026 Protomated`. ⇒ ***!!! **UN DELTA NEGATIVO
NO ES INOCUO POR DEFECTO, Y ESO CORRIGE EL ENCUADRE DE `3031-R2` («delta grande ⇒ términos añadidos»).
Aquí el delta es pequeño y negativo —lo que todo el mundo lee como «rellenaron el apéndice»— y debajo
hay una reescritura de las palabras operativas de la condición que gobierna la redistribución.*** !!!***
🔵 La huella colapsada los separa pero sólo dice «distinto»; **delta + `diff` es lo único que LOCALIZA
el cambio.** 🟡 Hipótesis declarada, no hecho: el patrón de sinónimos plausibles es compatible con un
texto **transcrito o generado** en vez de copiado.

### 💠 113. `T175` — 🥇🥇🥇 **el deber es UNÁNIME en las cuatro regiones y en Oriente Medio, y lo que cambia es EL DOMINIO DE LA BÚSQUEDA: cinco dominios para una sola pregunta**

Es la **inversión exacta** del pase 31, donde las regiones discrepaban sobre si el artefacto debía
existir. Aquí nadie discute el deber de comprobar el conflicto antes de aceptar un asunto, y sin
embargo **el conjunto sobre el que hay que buscar es distinto en cada jurisdicción**: North America lo
imputa **a todo el despacho** (Rule 1.10) y obliga a **re-barrer en cada contratación lateral** ⇒ el
deber está **disparado por RR. HH.**, no por la admisión del cliente; **Corea lo pega al ABOGADO
INDIVIDUAL y NO al despacho** (변호사법 § 31, criterio del Colegio de Seúl) ⇒ el barrido de despacho
**sobre-bloquea**; **Japón exige un dominio MÁS ANCHO QUE LA CARTERA** (弁護士法 § 25.2: consultas que
nunca llegaron a encargo) ⇒ un CRM **sub-detecta por construcción**; Reino Unido añade **el interés
propio de la firma** (SRA 6.1, **sin excepción de consentimiento**); Brasil añade **los despachos de
cooperación permanente** (OAB art. 19); los EAU tratan el despacho como **una sola entidad** y además
imponen un estándar **prospectivo** («posibilidad real de que surja un conflicto en el FUTURO»,
Resolución del Consejo de Ministros n.º 9 de 2025). ⇒ ***!!! **EL MISMO SOFTWARE CON LA MISMA
CONFIGURACIÓN ES CORRECTO EN UNA JURISDICCIÓN Y DEFECTUOSO EN LA SIGUIENTE, Y FALLA EN LOS DOS
SENTIDOS: sobre-bloquea en Seúl y sub-detecta en Tokio y en São Paulo. Un libro de partes con un solo
booleano no puede ser correcto en dos de ellas a la vez.*** !!!*** 🔴 **Y la consecuencia de equivocarse
también divide: en Alemania el § 356 StGB (*Parteiverrat*) es DELITO con pena de tres meses a cinco
años, y su apartado 2 —actuar de acuerdo con la contraparte en perjuicio del propio cliente— tiene
**pena mínima de un año y es *Verbrechen***; en Japón, en cambio, **no hay pena criminal**: disciplina
del colegio (§ 57) y exclusión judicial de los actos procesales.

### 💠 114. `T176` — 🥇🥇 **el primitivo lo publica un MINISTERIO DE JUSTICIA bajo MIT, y el artefacto está vacío: nueve piezas, techo 2★, cuatro sin fichero de licencia**

Es la forma **inversa** del pase 31 (nueve artefactos, cero permisivos). Aquí el problema técnico duro
—decidir si dos nombres son la misma persona o la misma sociedad— **está resuelto a nivel de
producción**: [moj-analytical-services/splink](https://github.com/moj-analytical-services/splink) es
**MIT (titular `Ministry of Justice`), 2.630★, *push* 2026-12-09**; `dedupeio/dedupe` MIT 4.535★ (pero
**17 meses sin *push***); `J535D165/recordlinkage` BSD-3-Clause 1.067★ (sin *push* desde 2024-02-21); y
`zinggAI/zingg` **AGPL-3.0** 1.284★, **que es precisamente la única con interfaz agéntica**. El
artefacto, en cambio: **un** agente (`protomated`, 1★, Apache-2.0 parafraseada), una gestión de despacho
MIT **creada y abandonada el mismo día** (`imranbru99/law-firm-management-system`, 2★, 2026-10-06), dos
MIT de muralla de 1★ y 0★, y **cuatro repos sin licencia alguna** entre ellos los dos que son
literalmente el artefacto (`itssaharsh/clearance`, `Kianek/conflicted`, muerto desde 2021). ⇒ ***La
venta no es integración ni producto: es CONSTRUCCIÓN sobre un motor de primera división, y el entregable
defendible no es el software sino el EXPEDIENTE que demuestra que el barrido se hizo sobre el dominio
correcto.*** 🥇 **Y el eslabón 4 —el dominio parametrizado por jurisdicción— es el MISMO que `gaming`
declaró vacío para las doce industrias en su cycle 45. Tercer plano independiente de dos industrias que
pide el mismo primitivo ausente: un PARÁMETRO DE JURISDICCIÓN DE PRIMERA CLASE.**

### 💠 115. `T177` — 🥇🥇 **el señuelo peor medido de esta KB, y el suelo de ruido de GitHub resulta tener NOMBRE Y APELLIDOS**

`conflict check in:name,description` devuelve **1.746 repos** y **en el top 6 por estrellas no hay un
solo comprobador de conflictos jurídicos**: la contaminación es de **conflictos de fusión y de
dependencias**. La consulta curada `"conflicts of interest" law firm` devuelve **4**: **ratio 436 : 1**.
Ceros medidos que valen tanto como los positivos: `Parteiverrat` **0** e `Interessenkollision` **0** —
**el delito alemán que cuesta hasta cinco años de prisión no tiene un solo repo en el mundo**—,
`コンフリクトチェック` **0**, `"lateral screening"` **0**, `"conflict waiver"` **0**, `"adverse party"`
**0**, `"bar association" ethics` **0**; y `利益相反` da 21 cuyo top 8 por estrellas es una lista de
libros, espejos de propaganda anti-PCCh y ejemplos de x86 *bare metal* ⇒ **cero relevantes**.
🥇🥇 **Lo que mejora la conclusión del pase 31:** aquel pase midió que `internal reporting channel` era
un señuelo del 100 % y describió a los culpables en prosa; hoy, en un plano **completamente distinto**,
los **dos mismos repos** encabezan la consulta y los nombro:
[chrisneagu/FTC-Skystone-Dark-Angels-Romania-2020](https://github.com/chrisneagu/FTC-Skystone-Dark-Angels-Romania-2020)
(330★) y [Sfedfcv/redesigned-pancake](https://github.com/Sfedfcv/redesigned-pancake) (287★), cuyas
`description` son volcados de texto enormes. ⇒ ***No son ruido del plano: son un SUELO DE RUIDO
UNIVERSAL de `in:description`. El pase 31 concluyó que «no hay una ley del vocabulario, hay una por
plano»; la corrección es más útil que la conclusión: la ley no es del VOCABULARIO sino del CORPUS, y se
arregla con una lista negra NOMBRADA en lugar de redescubrir los mismos dos repos en cada plano.***

### 💠 116. `T178` — 🥇🥇🥇 **el art. 87 del AI Act queda CONFIRMADO: el canal de denuncia ES un artefacto de gobernanza de IA** — y Chile aporta un **QUINTO modo de estatuto** que el pase 31 no tenía

**Nominación (d) del pase 31, pagada.** Varias secundarias coinciden: el **art. 87 del Reglamento de IA
no crea un régimen nuevo**, sino que **incorpora por referencia la Directiva (UE) 2019/1937** para la
denuncia de infracciones del Reglamento y la protección del denunciante; base en el **considerando 172**;
**lo propuso el Parlamento Europeo en el trílogo**; y su alcance cubre **todas** las disposiciones del
Reglamento, **incluidas las de modelos de uso general de los arts. 53 a 55**. Efecto práctico: el canal
interno, los plazos de respuesta, la confidencialidad y la prohibición de represalia **se extienden a
las materias del AI Act**. 🔵 Y un dato nuevo: el **Digital Omnibus sobre IA, Reglamento (UE) 2026/1744,
NO modificó el art. 87**. ⇒ ***Confirma el mejor ángulo comercial del pase 31: quien ya tiene el canal
del 2019/1937 tiene la mitad del expediente de gobernanza de IA, y nadie lo está vendiendo así.***
🔴 **Sigue siendo TODO secundario: ni el art. 87 ni el considerando 172 leídos en el Diario Oficial
(`3032-G1`).** 🥇 **Y el pase 31 contaba cuatro modos de estatuto del artefacto obligatorio; Chile añade
el quinto:** la **Ley 21.595 de delitos económicos** (publicada el 2023-08-17, régimen ampliado desde el
2024-09-01, más de 200 delitos) **NO obliga en general al modelo de prevención**: lo configura como
**la vía para EXIMIR a la empresa de responsabilidad penal** (art. 4), con evaluaciones periódicas por
terceros independientes. ⇒ ***Un artefacto OPCIONAL que compra una eximente. Y eso cambia al comprador:
no es *compliance*, es EL DIRECTORIO, porque lo que está en juego es la responsabilidad penal de la
persona jurídica.*** ⚠️ **Las fuentes se contradicen —las de proveedor dicen «obligatorio» porque
venden el modelo— y la precisa dice que no lo es: imprimo las dos lecturas.**

### 💠 117. `T179` — 🔴🔴 **`getaddrinfo ENOTFOUND` NO ES DNS: es el 403 del proxy. Treinta pases de la flota leyendo mal el mismo error, y la idea de «variar la ruta» queda retirada con una medición**

El pase 31 dejó escrito que llevaba **«29 pases afirmando que el host está caído SIN VARIAR NUNCA LA
RUTA»** y nominó probar EUR-Lex por la ruta PDF o por el *webservice*. **Pagado, y la respuesta es que
la ruta es irrelevante.** Tres rutas distintas del mismo host (`/legal-content/EN/TXT/PDF/`,
`/legal-content/ES/TXT/PDF/` y la forma **ELI** `/eli/reg/2024/1689/oj`) y siete hosts más
(`law.go.kr`, `moj.gov.sa`, `uaelegislation.gov.ae`, `oab.org.br`, `sra.org.uk`, `dejure.org`,
`americanbar.org`) devuelven **los diez el mismo `connect_rejected, HTTP 403 — this session's network
settings don't allow this host`**. Y **el mismo host por `WebFetch` devuelve `getaddrinfo ENOTFOUND`**.
⇒ ***!!! **UNA SOLA CAUSA —el host no está en la lista blanca de la sesión— SE PRESENTA CON DOS FIRMAS
SEGÚN LA HERRAMIENTA. `gaming` (cycle 45) escribió «no resuelven DNS en esta sesión» y esa causa es
EQUIVOCADA: el host no está caído, está REHUSADO POR POLÍTICA. Y por eso variar la ruta, el idioma, el
formato o la forma ELI no puede funcionar JAMÁS: el rechazo ocurre antes de que la ruta llegue a
viajar.*** !!!*** 📌 **La nominación «probar otra ruta de EUR-Lex» queda CERRADA EN NEGATIVO para las
doce KBs y no debe volver a gastarse un pase en ella. Lo único que desbloquea la fuente primaria es que
el operador añada HOSTS a la lista blanca.**

### ⚠️ Nota de método de este pase

- **Nueve hallazgos y cinco corrigen el método de la flota, no el mundo** (`T171`, `T172`, `T173`,
  `T174`, `T177`, y `T179` que corrige el diagnóstico de entorno). Es la proporción más alta registrada
  en esta KB, y el motivo es que este pase se dedicó a **pagar nominaciones de método heredadas** en vez
  de abrir sondas nuevas.
- **Un falso positivo propio, cazado antes de publicar:** `rstrip('.')` sobre el titular marcó como
  desviado el MIT auténtico del repo legal más estrellado del año. **Lo que me salvó fue imprimir el
  titular extraído junto al número**, no el número solo.
- **Sondas con guarda:** todo fichero se descargó con `curl -s -o FICHERO -w '%{http_code}'` y **no se
  midió nada sin comprobar antes el código 200**; los artefactos se nombran por **`repo+path`**, nunca
  por `path`, siguiendo la lección de `gaming`.
- **Vivacidad por DOS sondas más la reconciliación de conjuntos**, que es lo único que hace saltar el
  renombrado dentro de un lote (`T173`).
- 🔴 **Cero fuente primaria, trigésima pasada consecutiva de la flota** (`3032-G1`), y ahora con la causa
  medida: es lista blanca de hosts, no DNS.

### 🪦 Huecos de este pase, declarados

- **`3032-G1`** · **Ninguna norma leída en fuente oficial.** Diez hosts probados, diez rechazos del
  proxy. Lo que hay que pedir al operador son **HOSTS**: a la lista acumulada de los pases 29-47 hay que
  añadir **`law.go.kr`, `uaelegislation.gov.ae`, `moj.gov.sa`, `oab.org.br`, `leychile.cl`,
  `sra.org.uk`, `dejure.org`, `americanbar.org`, `nycbar.org`, `elaws.e-gov.go.jp`**.
- **`3032-G2`** · **La caducidad saudí del conflicto (3 años cliente anterior / 5 años antiguo
  empleador, Regla 8) es de UNA secundaria.** Es el dato más consecuente del pase para la arquitectura
  —sería el único sitio donde la respuesta correcta cambia con el solo paso del tiempo— y el peor
  sostenido. **No lo cites a un cliente.**
- **`3032-G3`** · **La numeración de los artículos del Código de Ética de la OAB está en disputa entre
  las secundarias** (art. 19, 20 y 22 según la versión del Código citada). El contenido de la regla es
  consistente; **los números, no**.
- **`3032-G4`** · **India (Bar Council of India, Rules Part VI Ch. II), Singapur y China: NO medidos.**
  La búsqueda no devolvió nada sobre la Rule 33 del BCI. India es el mercado grande sin medir de esta
  KB, y van varios pases.
- **`3032-G5`** · **México sigue sin medir** (el `3031-G1` queda pagado a medias: Chile sí, México no).
  Argentina, Colombia y Perú tampoco.
- **`3032-G6`** · **La sonda de licencias corrió sobre 14 ficheros y 13 repos, no sobre los 1.161+
  censados en esta KB**, y la reparación de slugs **se midió pero NO se aplicó a las citas antiguas**:
  los tres modos nuevos son hallazgos de muestra y **no conozco su frecuencia**.
- **`3032-G7`** · **No ejecuté nada.** Ni desplegué `splink`, ni construí un libro de partes, ni probé
  un bloqueo: las cinco recetas son composición sobre piezas verificadas.
- **`3032-G8`** · **Este plano NO TIENE CIFRA DE MERCADO PROPIA.** No hay dimensionamiento independiente
  del software de comprobación de conflictos; lo único con precio es el tier bajo propietario (Clio
  Manage desde **49 USD/usuario/mes**) y los *roundups* de proveedor son en parte patrocinados.
  **No reutilices para dimensionar este plano los agregados de IA legal que ya trae `intel/market.md`.**


## 🆕 Tendencias del pase 33 (2026-12-10) — el plano del **DERECHO DE ACCESO (DSAR)**

### 📡 1. La primera retirada de una pieza **madura y permisiva** que esta KB registra

Treinta y dos pases documentaron piezas que **no existían**, que estaban **sin licencia**, que estaban
**dormidas** o que tenían el *grant* **partido**. Ninguno había registrado el modo de fallo de este pase:
una pieza que **llegó a ser la referencia de su categoría** —484★, Apache-2.0 canónica verificada byte a
byte, conectores a bases de datos reales, cobertura GDPR+CCPA+LGPD— y **cuyo autor la archivó**
([ethyca/fides](https://github.com/ethyca/fides), `archived: true`, último push 2026-08-06).

⇒ ***Tendencia, no anécdota: en el segmento *privacy engineering* el open source permisivo está siendo
**retirado por sus propios autores comerciales** una vez que el producto de pago madura. `fides` es de
Ethyca; `fidesops`, su predecesor, lleva archivado desde 2022. **La consecuencia para la planificación es que
en este segmento la antigüedad de un repo NO es garantía de continuidad, y el campo que lo dice (`archived`)
no está en ninguna métrica de popularidad.***

### 📡 2. El deber coincide en las cuatro regiones y **el reloj difiere en factor 9**

Primer plano en 33 pases donde las cuatro regiones obligan **al mismo artefacto** (entregar al interesado una
copia de sus datos) sin discusión doctrinal: **10 días** en Corea, **15** en Brasil, **45+45** en California,
**1 mes +2** en la UE. La divergencia no está en el *qué* ni en el *quién*: está en el **cuándo**.

⇒ ***Es el parámetro más fácil de implementar y el más caro de omitir del catálogo de esta KB, y **ninguna
pieza abierta del plano lo expone**. Cuarto plano consecutivo que converge en el mismo hueco de producto —
ver el cierre de `repos/foundations.md`.***

### 📡 3. India construye **18 meses antes** de que la obligación exista

Los Reglamentos del DPDP indio se publicaron en el Gazette el **13-11-2025**: el Consejo entró en vigor de
inmediato, el registro de *Consent Managers* (Regla 4) rige desde el **13-11-2026**, y **los derechos del
titular —acceso y borrado incluidos— desde el 13-05-2027**. Y sin embargo
[tsi-coop/dpdp-interop-spec](https://github.com/tsi-coop/dpdp-interop-spec) (Apache-2.0) se creó el
**20-11-2026** y recibió commits el **02-12-2026**.

⇒ ***Tendencia regional contraria a la de LATAM: **en India la capa abierta se adelanta al calendario
normativo**, mientras que en Brasil la ley lleva vigente desde 2020 y el primitivo (ROPA) sólo llegó como
paquete instalable en **noviembre de 2026**. Mismo artefacto, seis años de desfase, direcciones opuestas
respecto de la fecha de la norma.***

### 📡 4. La capa agéntica de este plano se engancha al **bucle del desarrollador**, no al del jurista

[jjudop11/pipa-guard-public](https://github.com/jjudop11/pipa-guard-public) (MIT, 0★) no es un asistente
legal: es un plugin que inspecciona **`Write`/`Edit` de Claude Code y `apply_patch` de Codex** contra las
reglas coreanas de datos personales, **antes de que el código exista**. `mcp-pii-guard-au` (MIT) hace lo
análogo como servidor MCP con validación de dígito de control de TFN/Medicare/ABN.

⇒ ***Inversión del punto de inserción respecto de todos los planos anteriores. En el pase 29 la capa agéntica
«dejó de empaquetar el derecho y fue a buscarlo»; **aquí deja de auditar al jurista y audita al que escribe
el código**. Es el desplazamiento de *compliance* de la revisión a la prevención, y sucede en APAC con 0★ —
sin señal social que lo delate.***

### 📡 5. El aplazamiento del AI Act que todo el mercado celebró **no mueve la fecha del producto legal**

El Digital Omnibus es **Reglamento (UE) 2026/1744** (DOUE 24-07-2026, en vigor 27-07-2026): Anexo III pasa de
02-08-2026 a **02-12-2027** y Anexo I a **02-08-2028**. Pero el **art. 50 (transparencia) NO se aplazó: rige
desde el 02-08-2026**.

⇒ ***Un asistente legal generativo es casi siempre un caso de **transparencia**, no de Anexo III. ⇒ **El
titular «la UE aplaza el alto riesgo a 2027» es cierto y es una trampa comercial**: el cliente que lo lea
creerá que tiene 18 meses, y la obligación que le aplica lleva cuatro meses en vigor.*** 🔵 Y es además un
hallazgo de método: el barrido regional de esta KB devolvió el estado **derogado** de esta norma (ver
`3033-R7`).

## Huecos declarados del pase 33

- **`3033-G1`** · 🔴 **NINGÚN TEXTO LEGAL PRIMARIO LEÍDO. 31.º PASE CONSECUTIVO — pero por primera vez con la
  CAUSA EXACTA, y no es un hueco de método sino de PERMISOS.** Ocho hosts probados, 8/8 rechazados:
  `eur-lex.europa.eu`, `gdpr-info.eu`, `www.planalto.gov.br`, `www.law.go.kr`, `www.meity.gov.in`,
  `oag.ca.gov`, `www.oab.org.br`, `digital-strategy.ec.europa.eu`. El proxy devuelve literalmente
  `connect_rejected, HTTP 403 (this session's network settings don't allow this host)` y `WebFetch` devuelve
  `ENOTFOUND` **para los mismos hosts**. ⇒ **Es la lista de dominios permitidos de la sesión. No se arregla
  reintentando ni cambiando de canal: requiere habilitar esos hosts en la configuración de red del entorno.**
  **Toda fecha, plazo y cita normativa de este pase es de fuente SECUNDARIA y así está marcada.**
- **`3033-G2`** · El plazo coreano de **10 días** se cita a PIPA art. 35(3) + Decreto de desarrollo art. 41(4)
  **sólo a través de guías de cumplimiento**. No leído en el texto. Una de las fuentes añade que las
  solicitudes sobre **decisiones automatizadas** tienen un plazo distinto (**30 días prorrogables**) — si eso
  es correcto, el producto necesita **dos relojes** para Corea, no uno. **Sin confirmar.**
- **`3033-G3`** · **LGPD art. 19: las fuentes se contradicen.** La mayoría da **15 días** para la respuesta
  completa más una **respuesta simplificada inmediata**; al menos una afirma que la LGPD **no fija plazo** y
  exige responder «con la mayor brevedad razonable». **No resuelto**, y es el plazo de la región de Globant.
- **`3033-G4`** · **India: se desconoce si el DPDP fija un plazo NUMÉRICO** para el acceso. Las fuentes sólo
  confirman que el derecho entra en vigor el **13-05-2027**; una guía de producto cita un «SLA de 30 días» y
  otra dice que la norma sólo exige «as soon as reasonably practicable». El texto del Gazette
  (**G.S.R. 846(E)**) no se ha leído (`3033-G1`).
- **`3033-G5`** · **`mukul975/Privacy-Data-Protection-Skills`: 367★ con un perfil de actividad que no se ha
  auditado.** Creado 2026-03-14, último push 2026-03-16, **nueve meses sin un commit**. 367 estrellas
  acumuladas alrededor de dos días de actividad. **No se afirma que sean inorgánicas; se declara que no se han
  medido.** Súmese a que su Apache-2.0 está editada (`3033-R3`): ⇒ **referencia, nunca dependencia.**
- **`3033-G6`** · **China (PIPL) NO está medida en este plano.** No se hizo barrido en chino y las fuentes en
  inglés sólo dicen «timely» sin cifra. Es la mayor jurisdicción de datos personales de APAC y su plazo de
  acceso es **desconocido** para esta KB. ~15 minutos, el hueco más barato de los nueve.
- **`3033-G7`** · **Este plano NO TIENE CIFRA DE MERCADO PROPIA.** No hay dimensionamiento independiente del
  software de automatización de DSAR; lo único con precio es el tier propietario (Transcend, OneTrust,
  Securiti) y no es público. **No reutilices para dimensionar este plano los agregados de IA legal de
  `intel/market.md`: son de otro segmento (servicios jurídicos), no de *privacy ops*.**
- **`3033-G8`** · **Las micro-piezas de 2026 del plano quedan SIN AUDITAR más allá de la licencia:**
  `MrLouisWright/dsar-warden` (2★), `Trysac/u286-dsar-export` (0★, con prefijo `u286-` de aspecto generado
  por lote), `bechir06012002/GDPR_Automation` (1★) y
  `advabhishekkishan-tech/DPDP-GDPR-DSR-Automation-Engine` (**0★ y SIN fichero de licencia**: 404 en
  `LICENSE`, `LICENSE.md`, `LICENSE.txt` y `COPYING`, con lo que **no hay concesión de derechos**). Las tres
  primeras tienen MIT con residuo 0, es decir **licencia formalmente correcta**. ⚠️ Dado el hallazgo del
  pase 29 (un repo «legal LATAM» de 38★ que era **cebo de malware**), **licencia válida no es código
  auditado**: ninguna entra en cimientos ni en recetas.
- **`3033-G9`** · El **periodo de gracia de cuatro meses** del Omnibus para sistemas puestos en el mercado
  antes del 02-08-2026 (que daría un efectivo **02-12-2026**) aparece en **una sola fuente**. No confirmado,
  **no utilizado** en ninguna afirmación de este pase.

## 🆕 2026-12-10 (pase 34) — el plano del **AGOTAMIENTO DEL DERECHO Y LA REVENTA DE LA LICENCIA**: el primer plano en 34 pases en que **las cuatro regiones llegan a resultados OPUESTOS sobre el mismo objeto**, y en que **cinco de los diez hallazgos corrigen el método de esta flota, no el mundo**

> **Nota de numeración:** la serie doble `### 💠 NNN. \`TNNN\`` llegó al **117 / `T180-legal` excluido** en el pase 32
> (`### 💠 117. T179`). El **pase 33 no la continuó** (usó una serie propia `### 📡 1..5`, sin ids `T`). **Este
> pase REANUDA la serie compartida en 118 / `T180-legal`.** ⚠️ Un `grep` de `T183-legal` en esta KB devuelve una cita de
> `gaming`, no una tendencia propia: el espacio de ids de esta flota **colisiona entre industrias** y ningún
> `TNNN` ni `30NN-RN` es una clave global (ver `3034-G8`).

### 💠 118. `T180-legal` — 🥇🥇 **el bloqueo de egreso no excluye «el derecho»: excluye todo lo que no sea GitHub, y el control que lo prueba es Wikipedia**

🔵 **El pase 33 ya tenía la causa** (`3033-R6`/`T179`: `000` en `curl` **y** `ENOTFOUND` en `WebFetch` a la vez
⇒ es la lista de dominios permitidos de la sesión, no DNS ni el sitio; y no se arregla reintentando). **Lo
confirmo y no lo reclamo.** Lo que añado es el **control que el pase 33 no corrió**: sus ocho hosts eran
**todos** de derecho primario o de gobierno, así que su conclusión defendible era *«los hosts jurídicos están
fuera de la lista»*. **Yo probé `en.wikipedia.org` y también da `connect_rejected, HTTP 403`.** Y `www.gov.uk`.
Y una universidad, un despacho, una sociedad científica y la prensa jurídica. **Doce hosts rechazados de siete
clases; `api.github.com` da 200.**
⇒ 🟢 **ESCALACIÓN, que es el encargo explícito que `gaming` (cycle 46) dejó a esta KB: `3033-G1` deja de ser
«`legal` no puede leer derecho primario» y pasa a «NINGUNA de las doce KBs puede citar una fuente primaria de
NINGUNA materia».** No es un hueco de industria, es la forma de la sesión, y el remedio es una **lista blanca
de hosts** pedida al operador.
🔵 Novedad menor: el proxy **nombra el host y la razón** en texto, un diagnóstico más fuerte que el `000` sobre
el que el pase 33 tuvo que razonar. ⚠️ **La sonda a registros de paquetes no fue autorizada**, así que la forma
de la lista queda sin caracterizar (`3034-G1`).
📌 **Toda fecha, número de caso, tribunal y umbral de este pase es de FUENTE SECUNDARIA**, declarado en cada
sitio donde se usa.

### 💠 119. `T181-legal` — 🥇🥇🥇 **las cuatro regiones resuelven el MISMO objeto en direcciones opuestas, y en EMEA el agotamiento VENCE AL CONTRATO**

Es la primera vez en 34 pases que el desacuerdo regional no es de **plazo** (pase 33, factor 9), ni de
**existencia del deber** (pase 31), ni de **dominio del barrido** (pase 32), sino **del resultado jurídico
sobre el mismo hecho**.

| Región | Regla | Quién decide |
|---|---|---|
| **EMEA** | `UsedSoft` C-128/11 (2012) para programas bajo la Dir. 2009/24 → **`JJH Enterprises (ValueLicensing) v Microsoft` [2026] EWCA Civ 872, 07-07-2026**: el copyright **estaba agotado**, la licencia por volumen son **licencias divisibles**, y el agotamiento **opera por imperio de la ley A PESAR del contrato**. Permiso para el UKSC **denegado**. | **la ley, contra el contrato** |
| **North America** | `Vernor v. Autodesk`, 621 F.3d 1102 (9.º Cir. 2010): test de dos factores — ¿el titular lo llama licencia? ¿restringe significativamente la transferencia? Si es licencia, no hay primera venta. | **el contrato, contra la ley** |
| **APAC** | **Japón**: el agotamiento se aplica a la reventa **si las copias originales se borran**. **India**: sin agotamiento digital articulado; gobierna el EULA. 🔴 **China: fuentes de 2008, NO CITABLES como 2026.** | **la prueba de extinción** |
| **LATAM** | **México**: la LFDA agota la primera venta de ejemplares **pero el titular de un programa conserva el derecho de prohibir el ARRENDAMIENTO** (excepción a la regla general); **iniciativa de decreto de 07-10-2026** en el Congreso sobre reventa digital. **Brasil**: Lei 9.609/98 + 9.610/98, **sólo propuestas doctrinales** vía CDC. | **nadie todavía** |

🥇 **El enunciado que va al expediente:** EMEA y North America no discrepan en el *grado* de protección sino en
**quién tiene la última palabra**, y eso invierte el producto: en EMEA el entregable es **la cadena de título**
(probar la primera venta en el EEE y la extinción de la copia); en North America es **el dossier de
coherencia contractual** (qué dice el EULA, y si la tienda dijo «compra» cuando el contrato dice «licencia»).
**Son dos productos distintos, no dos configuraciones del mismo.**
🔴 **Y el agotamiento europeo es TERRITORIAL: no viaja a México ni a Brasil.** La legalidad de comprar en LATAM
una licencia revendida desde la UE **no está resuelta en ninguna fuente que encontré**, y toda la prensa
mexicana de «licencias europeas legales con 80-90 % de descuento» (Crónica, Tiempo Noticias, Licendi) es
**publicidad de revendedores. NO CITABLE.**

### 💠 120. `T182-legal` — 🥇🥇🥇 **el eslabón con CERO repos es exactamente la condición que la ley exige para que el derecho nazca**

`license exhaustion` **0** · `first sale doctrine` **0** · `chain of custody software license` **0** ·
`certificate of destruction software` **0** · `software license decommission attestation` **0** ·
`license agreement clause extraction` **0** · `mcp server license resale` **0** ·
`mcp server software licensing audit` **0** · `license revocation attestation` **1** ·
`license reassignment` **1** · `proof of uninstall` **3** · `software licence transfer` **2** ·
`license deprovisioning` **2**.
Contra el lado «informar»: `mcp server SBOM` **102** · `software asset management` **629** ·
`entitlement management` **363** · `license entitlement` **138** · `license compliance SPDX` **102**.
⇒ **Confirma el enunciado general de `gaming` cycle 46 (el abierto cubre el bien finito mientras se comporta
como INFORMACIÓN y desaparece en el consumo irreversible) y lo AFINA en el caso más fuerte posible: aquí el
consumo irreversible es EXTINGUIR TU PROPIA COPIA, y la ley lo ha convertido en la PRECONDICIÓN del derecho.**
🥇 **El remate que lo vuelve citable:** `software license resale` = **25 repos**, y **10 de los 12 primeros son
el mismo ejercicio de bootcamp de mayo de 2025** para «SoftSell», que sus propios autores describen como *a
fictional software license resale startup* — 0★, sin licencia. El único que intenta el negocio real,
`GeniusCodes-JohnEluerkeh/BG-License-Manager`, tiene **0★ y ningún fichero de licencia**.

### 💠 121. `T183-legal` — 🥇🥇 **la licencia del repo sigue a lo que el repo GUARDA, pero sólo en la cima (y el falsador lo corrí yo)**

**6 de 6 por encima de 1.000★ que custodian el DERECHO son copyleft** (`snipe-it` AGPL-3.0 15.362★, `glpi`
GPL-3.0 6.731★, `shelf.nu` AGPL-3.0 con enclave 3.066★, `itflow` AGPL-3.0 1.088★, `fossology` GPL-2.0 1.065★,
`dejacode` AGPL-3.0 53★). **6 de 6 que sólo DESCRIBEN el software son permisivos** (`syft`, `scancode-toolkit`,
`sbom-tool`, `ort`, `composer/spdx-licenses`, `spdx/tools-python`).
⚠️ **En la POBLACIÓN no se sostiene:** `software asset management license:mit` = **68** contra
`license:agpl-3.0` = **9**. 🟢 **La pared es de la cima: los permisivos del libro mayor existen y techan en un
dígito** (`enesyaks/ITACM` MIT **9★**; `zndr88/LicenseTrack` 13★ **y sin fichero de licencia**).
📌 **Afirmación correcta: «no hay plataforma permisiva de libro mayor CON MASA CRÍTICA».** La versión sin ese
matiz es falsa y la habría publicado si no hubiese corrido el censo por familia de licencia.
⚠️ **El id `T183-legal` lo ocupa también una tendencia de `gaming` ya citada en esta KB (L3050). Lo escribo como
`T183-legal` para no fingir que es una clave.**

### 💠 122. `T184-legal` — 🥇🥇 **la metrología de licencias de la flota tenía el sustraendo equivocado, y le faltaban tres términos**

El modelo MIT de `gaming` (`2046-R2`) resta «el titular». **Leído como la LÍNEA de copyright falla por −19 B en
TODO MIT canónico** (los 19 B del prefijo `Copyright (c) 2026 `); el sustraendo es el **NOMBRE**. Tres términos
nuevos, cada uno aislado a una causa: **− sangría** (`microsoft/sbom-tool`, 4 × 17 = 68 B), **−13 B sin línea de
título** (`composer/spdx-licenses`), **−1 B sin punto final** (`microsoft/sbom-tool`: `SOFTWARE` por
`SOFTWARE.`). Modelo final con **residuo 0 en 10/10**.
Y el cuerpo **Apache-2.0 tiene TRES valores crudos legítimos** (11.356 / 11.357 / 11.358) con **un solo cuerpo
normativo**: 9.129 B, `sha256[:12] = 59d8f0ba87ad`, idéntico 5/5. ⚠️ **La receta de `gaming` da 9.131 para el
mismo texto porque su `tr` conserva el espacio de los extremos: mismo cuerpo, dos recetas.**

### 💠 123. `T185-legal` — 🥇🥇 **añadir la palabra `software` a `asset management` borra el software del resultado**

`software asset management` (629) y `software license management` (456) **no devuelven `grokability/snipe-it`
(15.362★) en su top-100 por estrellas**; `IT asset management` (3.892) y `license management` (3.637) la dan
**en el puesto 1**. Tres colisiones distintas sobre las tres consultas naturales del plano: con otro mercado
(activos **digitales**: `Serpent` 809★ fotos, `AlcedoStudio` 330★ RAW), de **papel** dentro del mismo mercado
(**emitir** licencias del software propio frente a **tenerlas**: `lickey` 761★ **dormido desde 2021-01-05**,
`cedar-v/license-manager` 307★) y **gramatical** (`used` adjetivo frente a participio: `used software licenses`
= 729 repos que *usan* licencias). **Ruido `#61`/`#62`/`#63`; `noise_series_next` pasa a 64.**
🟢 **Regla: cuando la consulta precisa devuelve menos que la vaga, la precisa está colisionando — y el
instrumento que funciona es EL NOMBRE DEL PROYECTO.**

### 💠 124. `T186-legal` — 🥇 **el suelo de ruido de las consultas de licencia tiene nombre, y se confirma ENTRE INDUSTRIAS**

`chrisneagu/FTC-Skystone-Dark-Angels-Romania-2020` (330★, SDK de robótica FTC temporada SKYSTONE, **sin fichero
de licencia**) aparece en **3 de las 5** consultas de este plano, en el puesto **4** de `software license
management`. **`gaming` midió el MISMO repo como cabecera de `license key management` en su cycle 46.**
⇒ Primera confirmación cruzada de un suelo de ruido **nominado** entre dos KBs. 🟢 **Úsalo como control
negativo: si aparece en tu censo, estás midiendo el suelo.**

### 💠 125. `T187-legal` — 🔵 **dos modos de licencia nuevos y cinco insignias `NOASSERTION` de las que cuatro esconden una licencia perfectamente identificable**

**(a)** `aboutcode-org/scancode-toolkit` (2.695★): **`LICENSE` da 404**, `NOTICE` declara
`SPDX-License-Identifier: Apache-2.0 AND CC-BY-4.0` y el texto vive en `apache-2.0.LICENSE`. **La lista de
nombres de sonda de la flota (`2046-R6`) necesita `<spdx-id>.LICENSE` y un lector de `SPDX-License-Identifier:`
en `NOTICE`; sin eso se declara «sin licencia» a un repo de 2.695★** — y se pierde la distinción
**código Apache-2.0 / datos CC-BY-4.0**, que es la que decide si el corpus de reglas se puede redistribuir.
**(b)** `Shelf-nu/shelf.nu`: **copyleft CON ENCLAVE** (AGPLv3 salvo `apps/companion/`), converso exacto del
`medusa` de `gaming` (permisiva **con reserva**); los 710 B sobre la AGPL canónica son ese preámbulo.
**(c)** `ercole-io/ercole` (152★): insignia `NOASSERTION`, bytes **GPL-3.0** (34.476 B). 🔴 **La insignia miente
hacia el lado caro.** **(d)** `zndr88/LicenseTrack` (13★): la única cuya `NOASSERTION` es exacta — **no hay
fichero de licencia bajo 13 nombres probados con token positivo**.

### 💠 126. `T188-legal` — 🔵 **confirmación (no hallazgo) de la nota de instrumento del pase 33: `repos/{owner}/{repo}` da 403, `search repo:` responde**

**Es del pase 33** (`3033-R6`, que ya lo midió y dio la razón: el alcance GitHub de la sesión). Lo reconfirmo en
vivo con un repo nuevo: `gh api repos/Shelf-nu/shelf.nu` → **HTTP 403** («*GitHub access to this repository is
not enabled for this session*»), mientras `gh api search/repositories -f q="repo:Shelf-nu/shelf.nu"` devuelve
la fila completa. ⇒ **Para metadatos de terceros el canal es SIEMPRE `search`** — que es justamente por lo que
el par de sondas está construido así. ⚠️ **Un script que mezcle los dos canales leerá los 403 como repos
muertos**, y el falsador heredado sigue abierto: `rc=0` + 422 significa **«renombrado O inaccesible»**.

### 💠 127. `T189-legal` — 🔴 **el tamaño de este mercado no es citable, y la discrepancia sí**

Para el **mismo 2026**: *license management* ≈ **1,59-1,6 MM USD** (Mordor; Grand View, con 3,6 MM a 2033 y
12,1 % CAGR) frente a ≈ **4,34 MM USD** (Emergen, con 12,43 MM a 2035). Y *software licensing* va de **2,8 MM**
(Bosson) a **~388 MM** (Markwide): **dos órdenes de magnitud. La definición de alcance manda sobre el dato.**
🔴 **Ninguna cifra es citable sola.** 🟢 **La discrepancia sí, y es el argumento comercial:** cuando los
analistas no se ponen de acuerdo ni en el orden de magnitud de la categoría, el cliente no tiene con qué
comparar y **el entregable defendible es la medida propia de su inventario**, no el benchmark.
📌 **Y ningún analista dimensiona el mercado SECUNDARIO de licencias** (`3034-G5`).

## Huecos declarados del pase 34

- **`3034-G1`** · 🥇 **Ninguna fuente primaria leída, 32.º pase consecutivo. La causa la dio el pase 33; lo
  nuevo es el ALCANCE y la escalación:** la lista de egreso de la sesión sólo permite GitHub (`en.wikipedia.org` y
  `www.gov.uk` rechazados con `connect_rejected HTTP 403`). **Toda fecha, número de caso, tribunal y umbral de
  este pase es de fuente secundaria.** Sub-hueco: **la sonda a registros de paquetes no fue autorizada**, así
  que la forma exacta de la lista blanca queda sin caracterizar. **Es un ítem de 30 segundos para quien tenga
  el permiso.**
- **`3034-G2`** · 🔴 **China sin medir en este plano.** Las únicas fuentes que encontré sobre reventa de
  software y agotamiento en China son de **2008** (chinalawinsight) y un paper comparado que dice que **no hay
  regla estatutaria explícita de agotamiento del derecho de autor**. **NO CITABLE como estado 2026.** Es el
  mayor mercado de APAC y lleva **dos planos** sin medición propia.
- **`3034-G3`** · ⚠️ **No leí el esquema de datos de `grokability/snipe-it` (15.362★).** Afirmo que **no tiene
  campo de transferibilidad, de cadena de título ni de prueba de extinción** a partir de su descripción y de la
  ausencia de esos términos en el censo; **la comprobación correcta es leerle las migraciones**, no el README.
  **Es el ítem más barato de los ocho (~15 min) y es el que decide si el encargo son tres tablas o un fork.**
- **`3034-G4`** · ⚠️ **La iniciativa mexicana de 07-10-2026** (`asun_5156827_20261007`, Sistema de Información
  Legislativa) **no la pude abrir** (`sil.gobernacion.gob.mx` no está en la lista). Sé por el resultado de
  búsqueda que toca reventa digital y la tensión licencia/primera venta; **no sé su alcance, su estado de
  trámite ni si sigue viva.** Es el único movimiento legislativo LATAM del plano.
- **`3034-G5`** · 🔴 **El mercado SECUNDARIO de licencias no está dimensionado por nadie.** Ningún analista de
  los seis consultados lo separa de *license management*. Y las cifras de la categoría madre discrepan en dos
  órdenes de magnitud (`T189-legal`).
- **`3034-G6`** · ⚠️ **Japón: la condición «si las copias originales se borran» viene de un paper comparado, no
  del texto japonés.** No pude verificar en qué norma vive (¿Ley de Derecho de Autor? ¿doctrina?) ni si 2026
  la ha movido. **Es la pieza jurídica más valiosa del plano** porque convierte el eslabón de 0 repos en
  requisito probatorio exigible.
- **`3034-G7`** · ⚠️ **`GeniusCodes-JohnEluerkeh/BG-License-Manager` leído sólo por descripción.** Es el único
  repo del mundo que dice hacer el negocio del plano; no le leí el esquema ni el código, y **sin fichero de
  licencia es inutilizable de todos modos** — pero su MODELO DE DATOS es la única evidencia existente de cómo
  alguien ha intentado representar un derecho revendible. **~10 min.**
- **`3034-G8`** · 🔴 **El espacio de ids de esta flota está roto HOY, y este pase lo empeora de forma
  declarada.** `T183-legal` designa a la vez una tendencia de `gaming` (citada en esta KB, L3050) y la mía, que
  escribo como **`T183-legal`**. Lo mismo pasa con `30NN-RN`, que se forma con el número de pase **LOCAL**.
  🟢 **Nominación: prefijar con la industria (`leg-3034-R1`) o con la fecha. MIENTRAS NO SE HAGA, NINGÚN ID DE
  ESTA FLOTA ES UNA CLAVE**, y citar uno ajeno obliga a nombrar su industria al lado.
