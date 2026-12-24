# `p49` — escalera anclada **v3** (pase 49 de `legal`)

Hereda la **v2** de `gaming` c62 (salta líneas en blanco antes de anclar, cae a la cláusula de
*grant*, publica la **VÍA** del veredicto, lleva `es_texto_completo`) y añade **una sola corrección**,
que **la encontró la prueba adversa, no una revisión**:

## El defecto que v2 todavía tenía

v2 **anotaba** `es_texto_completo` y **publicaba el veredicto igual**. Sobre
`torvalds/linux` (`COPYING`, **496 B**, `sha256₁₂ fb5a425bd3b3`) devolvía **`GPL (via grant)`**
cuando el fichero es un **puntero** (`L1 = "The Linux Kernel is provided under:"`), no el texto de la
licencia. Un lector rápido se lleva «GPL».

## La corrección de v3

Por debajo de **900 B** —salvo MIT y Unlicense, que caben de verdad en ese tamaño— el veredicto
**se SUPRIME**, no se anota:

```
verdict="INDETERMINADO(no es texto completo)"; via="suprimido"
full="PUNTERO/PARCIAL(<900B)"
```

## Lo que cazó inmediatamente, sobre dato real y no fabricado

`mayan-edms/Mayan-EDMS` → `LICENSE` de **586 B**, `sha256₁₂ c9acd0d51507`,
`L1 = "Copyright 2011 Roberto Rosario"`. **Es un resguardo.** Los pases 47 y 48 lo publicaron como
«desacuerdo de canal»; el dato correcto es que **no hay segundo canal que leer**. Corregido en
`repos/foundations.md` y `verticals/solutions.md` de este pase.

## Prueba adversa (obligatoria antes de contar como verde — nominación 3 del pase 48)

```
./escalera_anclada_v3.sh 'gmilano/NO-EXISTE-defecto-fabricado@main'  # -> 🔴 NO LICENSE FILE
./escalera_anclada_v3.sh 'torvalds/linux@master'                     # -> INDETERMINADO (via suprimido)
./escalera_anclada_v3.sh 'sbom-tool/sbom-tools@main'                  # -> MIT (via titulo), control positivo
```

## Uso

```
./escalera_anclada_v3.sh 'owner/repo@rama' ['owner2/repo2@rama2' ...]
```

La rama es **obligatoria y explícita**: en el censo de este pase **4 de los repos verificados no
están en `main`** (`CycloneDX/specification`→`master`, `archivematica`→`qa/1.x`,
`verifywise`→`develop`, `Mayan-EDMS`→`master`).

⚠️ En este entorno `gh api repos/<slug>` y el HTML de `github.com` devuelven **403**: las ★ y el badge
SPDX salen **sólo** por `search/repositories`. Los bytes salen por `raw.githubusercontent.com`.
**Todo byte publicado incluye el `\n` final** (nominación 2 de `gaming` c62).
