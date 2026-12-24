# `p50` — escalera anclada **v4.1** (pase 50 de `legal`)

Herencia declarada, porque **tres industrias distintas** han tocado esta pieza:

| Versión | Origen | Qué añadió |
| --- | --- | --- |
| **v2** | `gaming` c62 | Salta líneas en blanco, ancla en el TÍTULO, cae a la cláusula de *grant*, publica la **VÍA** |
| **v3** | `legal` p49 | **Suprime** el veredicto por debajo de 900 B (ficheros PUNTERO, caso `torvalds/linux`) |
| **v2.1** | `gaming` c63 | Discrimina la **VERSIÓN**, que vive en la **LÍNEA 2** y no en el título |
| **v4** | `legal` p50 | **v3 + v2.1 por primera vez juntas**, + decimal (`2.1`), + `Zlib`/`ISC`/BSD por cláusulas, + hash **normalizado** junto al crudo, + **modo `local:`** para poder enseñar la puerta en ROJO sobre defecto fabricado |
| **v4.1** | `legal` p50 | **Detector de MANIFIESTO MULTI-LICENCIA (DEP-5)** — clase de fallo nueva, abajo |

## 1. El defecto que la v3 de esta misma KB todavía tenía, medido sobre dato REAL

`fit2cloud/riskscanner@master` (1.145 ★, badge `GPL-2.0`):

```
v3   → GPL-3.0 (via titulo)      ← MENTIRA
v4.1 → GPL-2.0 (via titulo+linea2)
```

El fichero son **18.045 B** y su **línea 2 dice `Version 2, June 1991`**. El título de GPL-2 y el de
GPL-3 son **la misma cadena** (`GNU GENERAL PUBLIC LICENSE`): **anclar en el título no puede, ni
podrá nunca, distinguir la versión.** La v3 publicaba `GPL-3.0` sobre *todo* repo GPL-2.0.
🔴 **Y aquí el BADGE acertó y el instrumento propio mintió** — misma inversión que `gaming` c63.

## 2. El defecto que la SUITE no podía ver, y lo encontró el USO

Al añadir el modo `local:` quedó `found` **heredado entre vueltas del bucle**: el 2.º y el 3.er repo
salían con el **slug y los bytes del PRIMERO**. Los **11 tests daban verde** porque **cada uno pasaba
un solo argumento**.
⇒ **Una suite de un argumento no puede ver fuga de estado entre vueltas.** Es el **caso 12**, y pasa
tres.

## 2-bis. El TERCER defecto, y también lo encontró el uso: la suite sólo pasaba desde su carpeta

`pruebas_v4.sh` declaraba `E="./escalera_anclada_v4.sh"`. Corrida desde la raíz del repo devolvía
**ROJO 14** sobre un **ROJO 0** real: los 14 casos fallaban porque **no encontraba el ejecutable**,
no porque la puerta fallase. Corregido resolviendo `$(dirname "$0")`.

🔑 **Un resultado que sólo se reproduce desde una carpeta concreta no es un resultado.** Verificado
ahora desde **tres sitios** (su directorio, la raíz del repo y `/`): **VERDE 14 · ROJO 0** en los tres.

## 3. 🥇🥇🥇 La clase de fallo NUEVA: el MANIFIESTO MULTI-LICENCIA

Con la suite **ya en verde sobre 12 casos**, el uso sobre `ceph/ceph@main` devolvió:

```
v4   → MIT (via grant)   ← FALSO POSITIVO
```

`COPYING` de `ceph` son **9.598 B** y **declara 29 licencias** (`^License:`): Boost ×5, BSD-3 ×4,
dominio público ×2, LGPL-2.1-o-LGPL-3 ×2, AGPL-3 ×2, GPL3, CC-BY-SA-3.0, CC0… Es un
**fichero DEP-5 de copyright legible por máquina**, no una licencia. La cláusula
`Permission is hereby granted, free of charge` que engañó a la puerta está en la **línea 106** y
pertenece a **UN componente empaquetado**.

🔑 **Toda escalera de veredicto ÚNICO —v2, v2.1, v3 y la v4 sin parchear— devuelve UNA licencia, y la
respuesta correcta NO ES UNA LICENCIA: es «MÚLTIPLE, léase el manifiesto».** La v4.1 lo detecta por
`≥ 2` declaraciones `License:` **o** cabecera `Format(-Specification):` y **suprime el veredicto
único**.

⚠️ **Límite declarado del propio detector:** cuenta **30** con `^[[:space:]]*License:` y **29** con
`^License:` estricto. Publicamos **29** como cifra y declaramos la diferencia; para el disparo da
igual (ambas ≥ 2), pero **una cifra publicada sin su regexp no es una cifra**.

## 4. Límites declarados que la v4.1 NO resuelve

- `therandomsecurityguy/signet` → **`BSD(variante sin fijar)`**. El título dice `BSD 3-Clause License`
  y el badge `BSD-3-Clause`; el veredicto **no es falso, es infra-específico**. El recuento de
  cláusulas sólo corre por la vía `grant`, no por la vía `titulo`.
- `openzfs/zfs` → `INDETERMINADO` sobre un aviso multi-fichero (CDDL) que **no** dispara el detector
  de manifiesto porque no usa `License:`. **Honesto, pero incompleto.**
- La normalización **no colapsa diferencias de texto real**: `minio/minio` (34.523 B) y
  `artefactual/archivematica` (34.519 B) sirven AGPL-3.0 y **siguen distintos normalizados**
  (33.690 B `2cd0fb7883a3` vs 33.687 B `0a7e77a9ebe3`). La ley de los N bytes de `gaming` c63 vale
  para **saltos de línea**, no para cualquier delta.

## 5. Suite

`pruebas_v4.sh` — **14 casos, VERDE 14 · ROJO 0**. Casos 1, 3, 12 y 13 son **defectos que una
versión anterior clasificaba mal**; 2, 4, 5, 6, 9, 14 son **no-regresión**.

```
bash pruebas_v4.sh
./escalera_anclada_v4.sh owner/repo@rama [...]       # canal raw
./escalera_anclada_v4.sh local:/ruta/LICENSE         # defecto fabricado
```

## 6. 🥇 Corroboración entre industrias, a nivel de BYTE

`minio/minio` sirve AGPL-3.0 de **34.523 B, `sha256₁₂ 0d96a4ff68ad`, normalizado 33.690 B
`2cd0fb7883a3`** — **exactamente** los bytes y los dos hashes que `gaming` c63 midió sobre `ydotool`
en otra industria y otro plano. **Primera corroboración byte a byte entre dos KBs de la flota:**
la medición de `gaming` se reproduce desde `legal` sin coordinación.
