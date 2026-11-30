---
industry: legal
region: Global
updated: 2026-11-30
---

# ⚖️ Legal Services KB

> Knowledge base de la industria **Legal Services** para Globant AI Studios.
> Automatización legal, contratos, compliance, due diligence, research jurídico

## Estructura

```
legal-kb/
├── agents/        # Agentes AI open source de la industria
├── repos/         # Repos MIT/Apache como punto de partida
├── verticals/     # Plataformas verticales customizables con AI
├── intel/         # Mercado, players, tendencias
├── compose/       # Recetas: cómo componer soluciones
└── ingest/        # Scripts de actualización automática
```

## Uso

1. **Nuevo engagement**: leer `intel/market.md` + `repos/foundations.md`
2. **Proponer solución AI**: `agents/top.md` + `compose/patterns.md`
3. **Mantenerse al día**: correr `ingest/update.sh` semanalmente


## Planos cubiertos (historial de pases)

Esta KB se construye **por planos**: cada pase abre una capa del sector que los pases anteriores
midieron en cero, y lo deja escrito. Planos abiertos hasta hoy: la **norma como dato** (pase 10),
el **plano acústico** (11), la **propiedad industrial** (12), la **admisión del cliente** (13), el
**tribunal mismo** como editor de software del Estado (14), el **registro de la propiedad** (15).

**Desde el pase 19 (2026-11-30), el plano del derecho de la competencia**: cártel → colusión
algorítmica → cribado de licitaciones → control de concentraciones. Es **el primer plano de esta KB
en el que el Estado NO publica por DISEÑO, y la causa es la función del propio software**: un cribado
de cárteles publicado es un manual de evasión publicado. **13 organizaciones de autoridades de
competencia sondeadas → 0 repositorios**, y el único cribado que un regulador llegó a distribuir
—el *Screening for Cartels* de la CMA— se obtenía **pidiendo credenciales de GitHub por correo** y
hoy está **`[Withdrawn]`**: «está en GitHub» no significa público ni open source. El mismo plano
contiene la cara opuesta en la misma región: **`org:openprocurement` (Prozorro, Ucrania) tiene 248
repos, 240 Apache-2.0, once empujados hoy** — porque ahí el mandato *es* la transparencia.

Y es el primer plano donde **la IA es la conducta investigada, no la herramienta**: la capa agéntica
(19 repos, 7 permisivos, **techo 8★**) no contiene ni un producto, sólo bancos de pruebas y
auditorías de colusión, **5 de ellos salidos de un único sprint de octubre de 2026**. El límite
build/buy está medido y es diminuto: el motor de licitación es **Apache-2.0 (117★, push hoy)**, el
detector de banderas rojas es **MIT** (`cardinal-rs`), y **el adaptador OCDS que los une no tiene
licencia y no se toca desde marzo de 2019** — por primera vez en esta KB la pieza huérfana es un
adaptador y no contenido jurídico, así que **esta vez el hueco sí se puede cerrar**.

**Desde el pase 17 (2026-11-29), el plano de las operaciones de privacidad**: solicitud del titular
(DSAR) → verificación de identidad → inventario y registro del art. 30 → cumplimiento del derecho →
conservación y borrado → evaluación de impacto. Es **el primer plano de esta KB en el que el open
source retrocedió durante el año en curso**: `ethyca/fides` (Apache-2.0, 484★), la plataforma abierta
de operaciones de privacidad, fue **archivada el 2026-08-28** y la organización que la publicaba
sustituyó el producto por SDK móviles con **EULA propietaria** empujados el 2026-11-25. Con
`tokern/piicatcher` y `ethyca/fidesops` también archivados, **las tres piezas más citadas del plano
están en solo lectura**. Lo que queda en pie y sirve es la **herramienta oficial de EIPD de la CNIL**
(`LINCnil/pia`, GPL-3.0, commit del 2026-11-26 — el regulador publica, y publica en copyleft) y el
**catálogo de datos** (OpenMetadata, Apache-2.0, 15.907★) como sustrato real del registro de
actividades. La capa agéntica se midió en **seis servidores MCP con 4 estrellas sumadas**.

**Desde el pase 16 (2026-11-29), el plano de la libertad**: informe policial → acusación → riesgo
previo al juicio → condena → cumplimiento → cancelación de antecedentes. Es **el único plano de
esta KB donde la respuesta correcta a una parte del encargo es «no se construye»** —el
**art. 5(1)(d) del AI Act** prohíbe predecir que una persona cometerá un delito desde el
**2-feb-2025**, con techo de **35 M € / 7 %**, y **Perú prohíbe lo mismo** desde el 22-ene-2026— y
el primero donde **la ley y la licencia apuntan al mismo lado**: lo prohibido no tiene concesión ni
estrellas (15 repos, 14 sin licencia, techo 10★), mientras lo que **California exige por estatuto**
(Penal Code § 741, acusación sobre expediente redactado) es **MIT y está listo para nube
gubernamental** — con **2 estrellas**.

Y es el plano que puso un defecto de esta KB a la vista: citaba «anexo III» **24 veces** y
«artículo 5» **cero**. **Lo retrasado se citó; lo vigente, no.**

---
*Red de KBs Globant AI Studios → [globant-kb](../globant-kb/)*
