#!/usr/bin/env python3
"""Arnes del pase 39 (legal) — plano de la PORTABILIDAD DE DATOS (RGPD art. 20).

Tres cosas y nada mas:
  1. METROLOGIA DE LICENCIAS v5 — reimplementa las cuatro identidades de `P143` y anade
     la leccion de `gaming` cycle 52: la normalizacion es POR IDENTIDAD DECLARADA, y
     `9.984` y `9.028` son EL MISMO TEXTO bajo dos reglas, no una constante y un error.
  2. remote_state4 — el cuarto estado `EXISTE_POR_REDIRECCION`, que `rc` + longitud NO
     distinguen de `EXISTE_CON_REFS`. Hace falta el INDICE como tercer canal.
  3. AnchorClass con SEXTO EJE `suspendible` — el reloj que se PARA (art. 12(6)) no es
     el reloj que se ALARGA (art. 12(3)), y la tupla de cinco campos no los distingue.

Ejecutar:  python3 -I portabilidad.py
Convencion p47-p49: si este arnes crece a dos ficheros, el importador necesita
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
porque `python3 -I` quita del sys.path el directorio del script.
"""
import os
import re
import sys
from enum import Enum

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

# ---------------------------------------------------------------- 1. metrologia

def norm_ws(b: bytes) -> bytes:
    return re.sub(rb"\s+", b" ", b).strip()


def mit_grant(b: bytes):
    """PALABRAS, robusta (P143): solo el GRANT. Corta ANTES del punto final."""
    t = norm_ws(b)
    i, j = t.find(b"Permission is hereby granted"), t.find(b"THE SOFTWARE IS PROVIDED")
    return t[i:j].strip() if i >= 0 and j > i else None


def mit_to_eof(b: bytes):
    """PALABRAS, heredada: GRANT -> EOF. Muere por un punto final ausente."""
    t = norm_ws(b)
    i = t.find(b"Permission is hereby granted")
    return t[i:].strip() if i >= 0 else None


def apache_raw_terms(b: bytes):
    """BYTES, cruda (P143): reproduce 9.984 B. Muere por un replegado de lineas."""
    b = b.replace(b"\r\n", b"\n")
    i, j = b.find(b"TERMS AND CONDITIONS FOR USE"), b.find(b"END OF TERMS AND CONDITIONS")
    return b[i:j] if i >= 0 and j > i else None


def apache_norm_terms(b: bytes):
    """PALABRAS, robusta (P143): reproduce 9.028 B. Inmune al replegado."""
    t = norm_ws(b)
    i, j = t.find(b"TERMS AND CONDITIONS FOR USE"), t.find(b"END OF TERMS AND CONDITIONS")
    return t[i:j].strip() if i >= 0 and j > i else None


# Constantes heredadas, cada una CON SU REGLA al lado. Una cifra sin su regla no se
# puede confirmar ni refutar (P143 regla 1).
CONST = {
    "mit_grant":         (559,   "06902386a1d4"),
    "apache_raw_terms":  (9984,  "2fe6060f4405"),
    "apache_norm_terms": (9028,  "efc42672d5e2"),
}


def measure(fn, blob):
    import hashlib
    out = fn(blob)
    if out is None:
        return None
    return len(out), hashlib.sha256(out).hexdigest()[:12]


# -------------------------------------------------- 2. el cuarto estado del handle

class Remote(Enum):
    NO_EXISTE = 0
    EXISTE_SIN_REFS = 1
    EXISTE_CON_REFS = 2
    EXISTE_POR_REDIRECCION = 3   # <- el que rc + longitud NO ven


def remote_state4(ls_rc: int, ls_len: int, index_count):
    """`git ls-remote` y `raw` SIGUEN las redirecciones EN SILENCIO. El unico canal
    que delata un nombre muerto es el INDICE. Un 422 del indice NO es evidencia sobre
    el repo (3038-R6: captum/opacus/giskard dieron 422 y estan vivos) => se devuelve
    EXISTE_CON_REFS y se marca aparte, nunca NO_EXISTE."""
    if ls_rc != 0:
        return Remote.NO_EXISTE
    if ls_len <= 0:
        return Remote.EXISTE_SIN_REFS
    if index_count is None:          # 422 / indice no concluyente
        return Remote.EXISTE_CON_REFS
    if index_count == 0:
        return Remote.EXISTE_POR_REDIRECCION
    return Remote.EXISTE_CON_REFS


# ------------------------------------------- 3. AnchorClass con el eje SUSPENDIBLE

class AnchorClass(Enum):
    FIXED_DATE = 1
    WORLD_FACT = 2
    LATEST_OF = 3        # art. 19(3) 2019/770 (gaming c52): max() de DOS anclas
    COUNTERFACTUAL = 4   # IARC (gaming c52): no convertible a fecha ni en principio
    UNRESOLVED = 5


class Clock:
    """La tupla de CINCO campos no distingue el reloj que se ALARGA del que se PARA.
    art. 12(3) RGPD: prorroga de dos meses  -> el plazo EXISTE y se extiende.
    art. 12(6) RGPD: verificacion de identidad -> el plazo NO HA ARRANCADO.
    Son operaciones distintas sobre el mismo campo y hace falta un SEXTO eje."""

    __slots__ = ("numero", "unidad", "direccion", "hecho_generador", "sujeto",
                 "suspendible")

    def __init__(self, numero, unidad, direccion, hecho_generador, sujeto,
                 suspendible=None):
        self.numero = numero
        self.unidad = unidad
        self.direccion = direccion
        self.hecho_generador = hecho_generador
        self.sujeto = sujeto
        self.suspendible = suspendible   # None | "PRORROGABLE" | "NO_ARRANCA"

    def resolve(self):
        """Se NIEGA antes que inventar una fecha. Un plazo suspendido no es un plazo
        largo, y 'sin plazo' no es lo mismo que 'plazo sin resolver'."""
        if self.suspendible == "NO_ARRANCA":
            raise ValueError("SUSPENDIDO: el plazo no ha arrancado (art. 12(6)) — "
                             "no es convertible a fecha sin el hecho de verificacion")
        if self.suspendible == "PRORROGABLE":
            return ("RANGO", self.numero, self.numero + 2)   # art. 12(3)
        if self.numero is None:
            raise ValueError("UNRESOLVED_ANCHOR — distinto de 'sin plazo'")
        return ("EXACTO", self.numero, self.numero)


# ------------------------------------------------------------------- 4. el arnes

def run():
    P = F = 0

    def check(name, got, want):
        nonlocal P, F
        ok = got == want
        P, F = P + ok, F + (not ok)
        print(f"  {'PASS' if ok else 'FAIL'}  {name}: {got!r}" + ("" if ok else f" != {want!r}"))

    print("== 1. metrologia: la MISMA Apache bajo DOS identidades ==")
    here = os.path.dirname(os.path.abspath(__file__))
    apache = os.path.join(here, "apache-2.0.reference.txt")
    if os.path.exists(apache):
        blob = open(apache, "rb").read()
        raw, nrm = measure(apache_raw_terms, blob), measure(apache_norm_terms, blob)
        check("apache_raw_terms  == 9984/2fe6060f4405", raw, CONST["apache_raw_terms"])
        check("apache_norm_terms == 9028/efc42672d5e2", nrm, CONST["apache_norm_terms"])
        # La correccion a gaming c52: el colapso NO 'no reproduce nada'. Reproduce
        # OTRA constante, declarada y estable. Son el mismo texto, dos reglas.
        check("las dos identidades diﬁeren", raw[0] != nrm[0], True)
    else:
        print("  SKIP  sin fichero de referencia Apache en este directorio")

    print("== 2. remote_state4: el cuarto estado ==")
    check("vivo e indexado", remote_state4(0, 71, 1), Remote.EXISTE_CON_REFS)
    check("REDIRECCION (rc=0, len ok, indice 0)", remote_state4(0, 71, 0),
          Remote.EXISTE_POR_REDIRECCION)
    check("muerto", remote_state4(128, 0, 0), Remote.NO_EXISTE)
    check("sin refs", remote_state4(0, 0, 1), Remote.EXISTE_SIN_REFS)
    check("422 no es evidencia (3038-R6)", remote_state4(0, 71, None),
          Remote.EXISTE_CON_REFS)
    # MUTACION: si se omite el indice, redireccion y vivo se CONFUNDEN.
    check("MUT: sin indice los dos estados colapsan",
          remote_state4(0, 71, None) == remote_state4(0, 71, 1), True)

    print("== 3. el sexto eje: SUSPENDIBLE ==")
    art12_3 = Clock(1, "mes", "desde", "recepcion de la solicitud", "responsable",
                    "PRORROGABLE")
    art12_6 = Clock(1, "mes", "desde", "recepcion de la solicitud", "responsable",
                    "NO_ARRANCA")
    art20_1 = Clock(1, "mes", "desde", "recepcion de la solicitud", "responsable")
    check("art. 12(3) da RANGO 1..3", art12_3.resolve(), ("RANGO", 1, 3))
    check("art. 20 simple da EXACTO", art20_1.resolve(), ("EXACTO", 1, 1))
    try:
        art12_6.resolve()
        check("art. 12(6) se NIEGA", False, True)
    except ValueError as e:
        check("art. 12(6) se NIEGA", "SUSPENDIDO" in str(e), True)
    # MUTACION: con CINCO campos, 12(3) y 12(6) son el MISMO objeto => el eje hace falta.
    cinco_a = (art12_3.numero, art12_3.unidad, art12_3.direccion,
               art12_3.hecho_generador, art12_3.sujeto)
    cinco_b = (art12_6.numero, art12_6.unidad, art12_6.direccion,
               art12_6.hecho_generador, art12_6.sujeto)
    check("MUT: con 5 campos 12(3) y 12(6) son indistinguibles", cinco_a == cinco_b, True)
    check("con 6 campos ya se distinguen",
          art12_3.suspendible != art12_6.suspendible, True)
    # UNRESOLVED no es 'sin plazo'
    try:
        Clock(None, "mes", "desde", "hecho sin fecha", "responsable").resolve()
        check("UNRESOLVED se niega", False, True)
    except ValueError as e:
        check("UNRESOLVED se niega", "UNRESOLVED_ANCHOR" in str(e), True)

    print("== 4. mutaciones de metrologia ==")
    mit = (b"MIT License\n\nCopyright (c) 2026 X\n\nPermission is hereby granted, free "
           b"of charge, to any person obtaining a copy of this software.\n\n"
           b"THE SOFTWARE IS PROVIDED \"AS IS\".\n")
    g = mit_grant(mit)
    check("mit_grant no incluye la garantia", b"AS IS" not in g, True)
    check("mit_to_eof SI la incluye", b"AS IS" in mit_to_eof(mit), True)
    # MUT: quitar el punto FINAL DEL FICHERO mueve mit_to_eof y NO mueve mit_grant.
    # Defecto que este arnes cazo a su propio autor: la primera version de esta
    # mutacion quitaba un punto de DENTRO del grant ("this software.") y fallaba con
    # razon. `P143` dice "corta antes del punto final" = el ULTIMO del fichero, no
    # cualquiera. Una mutacion que cae DENTRO del span medido no prueba nada sobre
    # la frontera de ese span.
    sin_punto = mit.replace(b'"AS IS".\n', b'"AS IS"\n')
    check("MUT: el punto final NO mueve el GRANT",
          measure(mit_grant, mit)[0] == measure(mit_grant, sin_punto)[0], True)
    check("MUT: el punto final SI mueve la regla a EOF",
          measure(mit_to_eof, mit)[0] != measure(mit_to_eof, sin_punto)[0], True)
    # MUT: replegar lineas mueve la regla cruda y NO la normalizada.
    ap = (b"TERMS AND CONDITIONS FOR USE\n\n1. Definitions.\n   Indented and wrapped\n"
          b"   across several lines.\n\nEND OF TERMS AND CONDITIONS\n")
    ap_replegado = ap.replace(b"Indented and wrapped\n   across several lines.",
                              b"Indented and wrapped across several lines.")
    check("MUT: el replegado mueve la regla CRUDA",
          len(apache_raw_terms(ap)) != len(apache_raw_terms(ap_replegado)), True)
    check("MUT: el replegado NO mueve la NORMALIZADA",
          apache_norm_terms(ap) == apache_norm_terms(ap_replegado), True)
    check("licencia ausente devuelve None, no 0",
          apache_raw_terms(b"no hay licencia aqui"), None)

    print(f"\nPASS={P} FAIL={F}")
    return 1 if F else 0


if __name__ == "__main__":
    sys.exit(run())
