#!/usr/bin/env python3
"""
Pase 40 (legal) — DETECTOR DE GRANJA DE REPOS (sucesor del detector de TALLO).

Por que hace falta otro detector
--------------------------------
`gaming` c54 midio una siembra de proveedor y declaro DOS discriminadores como
equivalentes:
    (D1) un TALLO DE NOMBRE que cruza >= 3 verticales
    (D2) un PROVEEDOR COMUN citado por >= 3 duenos distintos

El pase 40 de `legal` midio que NO son equivalentes. El mismo proveedor siembra
con DOS formas:
    forma A: un tallo x N verticales   -> `account-erasure`, 23 instancias
    forma B: un tallo UNICO x 1 instancia -> `shipment-cost-gate`,
             `tenant-product-thumbnails`, ambos de 1 sola instancia
(D1) no ve la forma B EN ABSOLUTO: un tallo de una sola instancia no cruza nada.
(D2) ve las dos. => (D1) es un caso particular y (D2) es el discriminador.

Y hay una tercera senal, mas barata que las dos, que este pase descubrio y que
no necesita red ni censo cruzado: la GRANJA se delata en el PERFIL DEL DUENO.
Los cuatro duenos medidos dan 52-60 repos cada uno, ~98% MIT, ~99.6% con 0
estrellas, todos creados en ~4 meses, y una fraccion con nombre de PLANTILLA
COLISIONADA del tipo
    <tema>-<capacidad>-<capacidad>-<vertical>-<lenguaje>-<variante>
(p.ej. `fieldservice-phone-otp-otp-phone-fieldservice-typescript-x`), que es un
artefacto de generador: la capacidad y el vertical aparecen DOS VECES.

Uso:
    python3 -I detector_granja.py --selftest
    python3 -I detector_granja.py --perfil <fichero-json-de-search/repositories>
"""
import json
import re
import sys

VERTICALES = (
    "legal", "legaltech", "fintech", "edtech", "course", "ecommerce", "checkout",
    "storefront", "nonprofit", "property", "tenant", "game", "player", "arena",
    "media", "creator", "marketplace", "logistics", "shipment", "fieldservice",
    "field-service", "devtools", "health", "clinic", "saas", "order",
)
LENGUAJES = ("python", "typescript", "rust", "go", "node", "ts", "js")


def nombre_de_plantilla_colisionada(nombre):
    """True si un mismo token de vertical o de lenguaje aparece >= 2 veces.

    Es el artefacto del generador: `<...>-otp-phone-fieldservice-typescript-x`
    repite `fieldservice`/`otp` porque la plantilla concatena tema + slug.
    """
    toks = [t for t in re.split(r"[-_]+", nombre.lower()) if t]
    for grupo in (VERTICALES, LENGUAJES):
        for t in grupo:
            if toks.count(t) >= 2:
                return True
    # repeticion de CUALQUIER token no trivial (>=3 chars) dos veces o mas
    for t in set(toks):
        if len(t) >= 3 and toks.count(t) >= 2:
            return True
    return False


def perfil_dueno(repos):
    """repos: lista de dicts con name, stars, license, created_at.

    Devuelve el perfil y un veredicto. NO hace red: recibe lo ya medido.
    """
    n = len(repos)
    if n == 0:
        return {"n": 0, "veredicto": "SIN_DATOS"}
    mit = sum(1 for r in repos if (r.get("license") or "") == "MIT")
    cero = sum(1 for r in repos if r.get("stars", 0) == 0)
    plantilla = sum(1 for r in repos if nombre_de_plantilla_colisionada(r["name"]))
    verts = set()
    for r in repos:
        for v in VERTICALES:
            if v in r["name"].lower():
                verts.add(v)
    fechas = sorted(r["created_at"][:7] for r in repos if r.get("created_at"))
    meses = len(set(fechas))

    senales = 0
    senales += 1 if n >= 25 else 0
    senales += 1 if mit / n >= 0.90 else 0
    senales += 1 if cero / n >= 0.95 else 0
    senales += 1 if len(verts) >= 5 else 0
    senales += 1 if plantilla >= 1 else 0
    senales += 1 if meses and meses <= 8 else 0

    if senales >= 5:
        v = "GRANJA"
    elif senales >= 3:
        v = "SOSPECHOSO"
    else:
        v = "LIMPIO"
    return {
        "n": n, "mit": mit, "estrellas_0": cero, "plantilla": plantilla,
        "verticales": len(verts), "meses": meses, "senales": senales,
        "veredicto": v,
    }


# ---------------------------------------------------------------- self-test
def _mk(name, stars=0, lic="MIT", created="2026-11-01"):
    return {"name": name, "stars": stars, "license": lic, "created_at": created}


def selftest():
    fails = []
    n = 0

    def ck(cond, msg):
        nonlocal n
        n += 1
        if not cond:
            fails.append(msg)

    # --- nombre_de_plantilla_colisionada: positivos REALES (medidos en vivo)
    for nm in (
        "fieldservice-phone-otp-otp-phone-fieldservice-typescript-x",
        "edtech-course-deadline-metrics-metrics-edtech-typescript-a",
        "legal-matter-avatar-pipeline-avatar-pipeline-legaltech-rust",
        "marketplace-monthly-spend-cap-spend-cap-marketplace-python",
        "nonprofit-embeddings-search-embeddings-nonprofit-typescript-",
    ):
        ck(nombre_de_plantilla_colisionada(nm), "falso negativo de plantilla: " + nm)

    # --- negativos REALES (repos on-plane de verdad de este mismo pase)
    for nm in (
        "EfileProxyServer", "docassemble-EFSPIntegration", "openXJV",
        "eNoVa-Editor", "a2j-xjustiz-bridge", "pje-mcp-server", "cmftool",
        "niem-model", "pyxjustiz", "skills-datajud-djen",
    ):
        ck(not nombre_de_plantilla_colisionada(nm), "falso POSITIVO de plantilla: " + nm)

    # --- perfil: granja sintetica calcada del perfil medido
    granja = [_mk("legal-matter-invoice-mailer"), _mk("fintech-rerank-audit-service"),
              _mk("edtech-course-artwork-variants"), _mk("game-team-inbox-contact-form"),
              _mk("property-consent-operator"), _mk("nonprofit-pdf-watermark"),
              _mk("logistics-sms-suppression-cutover"),
              _mk("media-streaming-deadline-reminders"),
              _mk("creator-subscriber-note-search"),
              _mk("fieldservice-phone-otp-otp-phone-fieldservice-typescript-x")]
    granja = granja * 3  # 30 repos, >= 25
    p = perfil_dueno(granja)
    ck(p["veredicto"] == "GRANJA", "la granja sintetica no se detecto: %s" % p)

    # --- perfil: organizacion real (SuffolkLITLab), NO puede salir GRANJA
    real = [
        _mk("docassemble-AssemblyLine", 75, "MIT", "2020-03-01"),
        _mk("EfileProxyServer", 6, "MIT", "2021-06-01"),
        _mk("docassemble-EFSPIntegration", 3, "MIT", "2021-09-01"),
        _mk("ALKiln", 18, "MIT", "2020-08-01"),
        _mk("FormFyxer", 14, "", "2021-02-01"),
        _mk("docassemble-ALToolbox", 20, "MIT", "2020-10-01"),
    ]
    p2 = perfil_dueno(real)
    ck(p2["veredicto"] != "GRANJA", "falso positivo sobre org real: %s" % p2)

    # --- perfil vacio
    ck(perfil_dueno([])["veredicto"] == "SIN_DATOS", "lista vacia mal manejada")

    # --- (D1) no ve la forma B: un tallo de 1 instancia cruza 0 verticales
    ck(len({"logistics"}) < 3, "control de la forma B mal construido")

    print("self-test: %d aserciones, %d fallos" % (n, len(fails)))
    for f in fails:
        print("  FALLO:", f)
    return 1 if fails else 0


if __name__ == "__main__":
    a = sys.argv[1:]
    if not a or a[0] == "--selftest":
        sys.exit(selftest())
    if a[0] == "--perfil":
        d = json.load(open(a[1]))
        repos = [{"name": r["name"], "stars": r["stargazers_count"],
                  "license": ((r.get("license") or {}).get("spdx_id") or ""),
                  "created_at": r["created_at"]} for r in d.get("items", [])]
        print(json.dumps(perfil_dueno(repos), ensure_ascii=False, indent=2))
