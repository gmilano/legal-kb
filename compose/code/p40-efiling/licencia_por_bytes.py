#!/usr/bin/env python3
"""
Pase 40 (legal) — medidor de licencias POR BYTES, con el CORTE PUBLICADO.

Regla de flota acatada (`gaming` c54, titular 5):
    «Una constante de bytes se publica SIEMPRE con su corte, o no se publica.»

Cortes implementados (cada constante con el suyo, explicitamente):

  MIT-PALABRAS  (constante local de los pases 36-39: 1020 B / fe2a9817987f)
      - se queda SOLO el GRANT: desde "Permission is hereby granted"
        hasta el final (fuera titulo y fuera linea de copyright)
      - CRLF -> LF
      - colapso de \\s+ a un solo espacio, y strip

  MIT-BYTES     (constante de flota `gaming` c54: 1022 B)
      - se queda SOLO el GRANT (igual que arriba: sin titulo y sin copyright)
      - CRLF -> LF
      - SIN colapsar espacios; strip final

  APACHE-BYTES  (constante local: 9984 B / 2fe6060f4405)
      - slice desde "TERMS AND CONDITIONS" hasta justo antes de
        "END OF TERMS AND CONDITIONS"
      - CRLF -> LF, SIN colapsar

  APACHE-PALABRAS (control negativo: se predice 9028 B y que NO reproduce nada)
      - el mismo slice, pero colapsando \\s+

Uso:  python3 -I licencia_por_bytes.py <fichero> [<fichero> ...]
      python3 -I licencia_por_bytes.py --selftest
"""
import hashlib
import re
import sys

GRANT_ANCHOR = "Permission is hereby granted"
APACHE_OPEN = "TERMS AND CONDITIONS"
APACHE_CLOSE = "END OF TERMS AND CONDITIONS"


def _lf(text):
    return text.replace("\r\n", "\n").replace("\r", "\n")


def corte_mit_grant(text):
    """Devuelve solo el GRANT del MIT: sin titulo y sin linea de copyright."""
    t = _lf(text)
    i = t.find(GRANT_ANCHOR)
    if i < 0:
        return None
    return t[i:]


def corte_mit_palabras(text):
    g = corte_mit_grant(text)
    if g is None:
        return None
    return re.sub(r"\s+", " ", g).strip()


def corte_mit_bytes(text):
    g = corte_mit_grant(text)
    if g is None:
        return None
    return g.strip()


def corte_apache(text, colapsar=False):
    t = _lf(text)
    i = t.find(APACHE_OPEN)
    if i < 0:
        return None
    j = t.find(APACHE_CLOSE, i + len(APACHE_OPEN))
    if j < 0:
        return None
    s = t[i:j]
    if colapsar:
        s = re.sub(r"\s+", " ", s).strip()
    return s


def medir(s):
    b = s.encode("utf-8")
    return len(b), hashlib.sha256(b).hexdigest()[:12]


def analizar(path):
    with open(path, "r", encoding="utf-8", errors="replace") as fh:
        raw = fh.read()
    crudo = len(raw.encode("utf-8"))
    out = {"fichero": path, "crudo_B": crudo}
    for nombre, fn in (
        ("MIT-PALABRAS", corte_mit_palabras),
        ("MIT-BYTES", corte_mit_bytes),
        ("APACHE-BYTES", lambda t: corte_apache(t, colapsar=False)),
        ("APACHE-PALABRAS", lambda t: corte_apache(t, colapsar=True)),
    ):
        s = fn(raw)
        out[nombre] = medir(s) if s is not None else None
    return out


# --------------------------------------------------------------------------
# Self-test: SIN RED. Fixtures positivos Y negativos construidos a mano.
# --------------------------------------------------------------------------
MIT_BODY = (
    "Permission is hereby granted, free of charge, to any person obtaining a copy\n"
    "of this software and associated documentation files (the \"Software\"), to deal\n"
    "in the Software without restriction, including without limitation the rights\n"
    "to use, copy, modify, merge, publish, distribute, sublicense, and/or sell\n"
    "copies of the Software, and to permit persons to whom the Software is\n"
    "furnished to do so, subject to the following conditions:\n"
    "\n"
    "The above copyright notice and this permission notice shall be included in all\n"
    "copies or substantial portions of the Software.\n"
    "\n"
    "THE SOFTWARE IS PROVIDED \"AS IS\", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR\n"
    "IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,\n"
    "FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE\n"
    "AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER\n"
    "LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,\n"
    "OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE\n"
    "SOFTWARE.\n"
)


def _assert(cond, msg, fails):
    if not cond:
        fails.append(msg)


def selftest():
    fails = []
    n = 0

    # 1. El corte MIT-PALABRAS es INVARIANTE al titulo y al copyright.
    for titulo in ("", "MIT License\n\n", "The MIT License (MIT)\n\n"):
        for cr in ("", "Copyright (c) 2026 A\n\n", "Copyright (c) 1999-2026 Foo Bar Ltd.\n\n"):
            a = corte_mit_palabras(titulo + cr + MIT_BODY)
            b = corte_mit_palabras(MIT_BODY)
            n += 1
            _assert(a == b, "MIT-PALABRAS no invariante a titulo/copyright", fails)

    # 2. El corte MIT-PALABRAS es INVARIANTE al reajuste de linea (wrap).
    rewrapped = MIT_BODY.replace("\n", " ")
    n += 1
    _assert(
        corte_mit_palabras(rewrapped) == corte_mit_palabras(MIT_BODY),
        "MIT-PALABRAS no invariante al reajuste de linea",
        fails,
    )

    # 3. El corte MIT-BYTES conserva el BYTE-COUNT bajo reajuste pero NO el hash.
    #    (es el hallazgo de `gaming` c54, titular 5, reproducido aqui sin red)
    nb1, h1 = medir(corte_mit_bytes(MIT_BODY))
    nb2, h2 = medir(corte_mit_bytes(rewrapped))
    n += 2
    _assert(nb1 == nb2, "MIT-BYTES: el byte-count NO aguanto el reajuste", fails)
    _assert(h1 != h2, "MIT-BYTES: el hash aguanto el reajuste (se esperaba que NO)", fails)

    # 4. FIXTURE NEGATIVO: un texto sin el ancla del grant devuelve None.
    n += 2
    _assert(corte_mit_palabras("GNU GENERAL PUBLIC LICENSE\nVersion 3") is None,
            "fixture negativo GPL: deberia ser None", fails)
    _assert(corte_mit_bytes("") is None, "fixture negativo vacio: deberia ser None", fails)

    # 5. FIXTURE NEGATIVO Apache: sin los dos anclas -> None.
    n += 3
    _assert(corte_apache(MIT_BODY) is None, "Apache sobre MIT: deberia ser None", fails)
    _assert(corte_apache("TERMS AND CONDITIONS\nsin cierre") is None,
            "Apache sin ancla de cierre: deberia ser None", fails)
    fake_ap = "x\nTERMS AND CONDITIONS\nAAA   BBB\nEND OF TERMS AND CONDITIONS\ny"
    _assert(corte_apache(fake_ap) is not None, "Apache fixture positivo: no deberia ser None", fails)

    # 6. Apache: colapsar REDUCE o iguala, nunca aumenta.
    nb_b, _ = medir(corte_apache(fake_ap, colapsar=False))
    nb_p, _ = medir(corte_apache(fake_ap, colapsar=True))
    n += 1
    _assert(nb_p <= nb_b, "colapsar aumento el tamano, imposible", fails)

    # 7. CRLF no cambia el corte de PALABRAS.
    n += 1
    _assert(
        corte_mit_palabras(MIT_BODY.replace("\n", "\r\n")) == corte_mit_palabras(MIT_BODY),
        "CRLF cambio el corte de PALABRAS",
        fails,
    )

    # 8. Determinismo: dos medidas del mismo texto coinciden.
    n += 1
    _assert(medir(MIT_BODY) == medir(MIT_BODY), "medir() no es determinista", fails)

    print("self-test: %d aserciones, %d fallos" % (n, len(fails)))
    for f in fails:
        print("  FALLO:", f)
    return 1 if fails else 0


if __name__ == "__main__":
    args = sys.argv[1:]
    if not args or args[0] == "--selftest":
        sys.exit(selftest())
    for p in args:
        r = analizar(p)
        print("%-26s crudo=%6d B" % (r["fichero"].split("/")[-1], r["crudo_B"]))
        for k in ("MIT-PALABRAS", "MIT-BYTES", "APACHE-BYTES", "APACHE-PALABRAS"):
            v = r[k]
            print("    %-16s %s" % (k, ("%6d B  %s" % v) if v else "n/a"))
