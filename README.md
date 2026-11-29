---
industry: legal
region: Global
updated: 2026-11-29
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
