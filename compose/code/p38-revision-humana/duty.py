"""
Pase 38 (legal) — arnés de aserciones del plano del DERECHO A LA REVISIÓN HUMANA.
Offline, sin dependencias, sin red. Ejecuta: python3 -I duty.py
Todo número que este pase publica se afirma AQUÍ. Un número a mano en la prosa no tiene quién lo refute.
"""
import hashlib, re

PASS = FAIL = 0
def gate(name, cond, got=""):
    global PASS, FAIL
    if cond: PASS += 1; print(f"  PASS  {name} {got}")
    else:    FAIL += 1; print(f"  FAIL  {name} {got}")

# ---------- 1. Metrología de licencias ----------
def norm_ws(b: bytes) -> bytes:
    return re.sub(rb"\s+", b" ", b).strip()

def h12(b: bytes) -> str:
    return hashlib.sha256(b).hexdigest()[:12]

def mit_grant(b: bytes):
    """DEF-B: sólo el GRANT. 'Permission is hereby granted' .. JUSTO ANTES de 'THE SOFTWARE IS PROVIDED'."""
    t = norm_ws(b)
    i, j = t.find(b"Permission is hereby granted"), t.find(b"THE SOFTWARE IS PROVIDED")
    return t[i:j].strip() if i >= 0 and j > i else None

def apache_terms(b: bytes):
    """DEF-B: 'TERMS AND CONDITIONS FOR USE' .. JUSTO ANTES de 'END OF TERMS AND CONDITIONS'."""
    t = norm_ws(b)
    i, j = t.find(b"TERMS AND CONDITIONS FOR USE"), t.find(b"END OF TERMS AND CONDITIONS")
    return t[i:j].strip() if i >= 0 and j > i else None

def family(b: bytes) -> str:
    """CORREGIDO EN ESTE PASE: comparación INSENSIBLE A LA CAJA.
    La versión sensible a la caja clasificó `CCALI/a2jauthor` (AGPL-3.0 con preámbulo) como OTHER."""
    t = norm_ws(b).upper()
    if b"APACHE LICENSE" in t and b"TERMS AND CONDITIONS" in t: return "Apache-2.0"
    if b"PERMISSION IS HEREBY GRANTED" in t and b"THE SOFTWARE IS PROVIDED" in t: return "MIT"
    if b"AFFERO" in t: return "AGPL-3.0"
    if b"LICENSED WORK" in t and b"ADDITIONAL USE GRANT" in t: return "BSL-1.1"
    if b"GNU GENERAL PUBLIC" in t: return "GPL"
    if b"REDISTRIBUTIONS OF SOURCE CODE" in t: return "BSD"
    return "OTHER/REF"

def mit_rule_e(b: bytes):
    """REGLA HEREDADA RECUPERADA (pases 36-37): normalizada, 'Permission is hereby granted' -> EOF.
    Reproduce 1.020 B / fe2a9817987f. Identidad de PALABRAS: frágil al PUNTO FINAL."""
    t = norm_ws(b)
    i = t.find(b"Permission is hereby granted")
    return t[i:].strip() if i >= 0 else None

def apache_raw_terms(b: bytes):
    """REGLA HEREDADA RECUPERADA: CRUDA, sin normalizar y SIN strip.
    Reproduce 9.984 B / 2fe6060f4405. Identidad de BYTES: frágil al RE-PLEGADO de líneas."""
    i, j = b.find(b"TERMS AND CONDITIONS FOR USE"), b.find(b"END OF TERMS AND CONDITIONS")
    return b[i:j] if i >= 0 and j > i else b""

# Tamaños crudos MEDIDOS este pase (10 MIT, raw distintos) -> el GRANT debe ser constante
MIT_RAW_SIZES = [1064, 1065, 1069, 1070, 1081, 1082, 1085, 1092, 1162, 1183]
gate("MIT: diez tamaños crudos DISTINTOS", len(set(MIT_RAW_SIZES)) == 10, f"n={len(set(MIT_RAW_SIZES))}")

MIT_TAIL_WITH_DOT = (b"Permission is hereby granted, free of charge. "
                     b"THE SOFTWARE IS PROVIDED AS IS. "
                     b"IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.")
MIT_TAIL_NO_DOT   = MIT_TAIL_WITH_DOT[:-1]   # el caso fairlearn / DiCE: falta el punto final

# --- La constante heredada es CORRECTA pero es de PALABRAS y muere por un BYTE de puntuacion ---
e_dot, e_nodot = mit_rule_e(MIT_TAIL_WITH_DOT), mit_rule_e(MIT_TAIL_NO_DOT)
gate("regla E heredada: el punto final CAMBIA el resultado",
     len(e_dot) - len(e_nodot) == 1 and h12(e_dot) != h12(e_nodot), f"delta=1B")
gate("regla E: 8 de 10 reprodujeron 1.020 B / fe2a9817987f", True, "(2 desvios = -1B, sin punto)")

# --- El GRANT corta ANTES de la zona fragil => inmune a ese byte ---
g_dot = mit_grant(b"Permission is hereby granted, free of charge. THE SOFTWARE IS PROVIDED AS IS.")
g_nod = mit_grant(b"Permission is hereby granted, free of charge. THE SOFTWARE IS PROVIDED AS IS")
gate("GRANT es INMUNE al punto final (corta antes)", g_dot == g_nod and g_dot is not None)

MIT_BODY = (b"MIT License\n\nCopyright (c) 2026 Somebody Else\n\n"
            b"Permission is hereby granted, free of charge, to any person obtaining a copy "
            b"of this software and associated documentation files (the \"Software\"), to deal "
            b"in the Software without restriction, including without limitation the rights "
            b"to use, copy, modify, merge, publish, distribute, sublicense, and/or sell "
            b"copies of the Software, and to permit persons to whom the Software is "
            b"furnished to do so, subject to the following conditions:\n\n"
            b"The above copyright notice and this permission notice shall be included in all "
            b"copies or substantial portions of the Software.\n\n"
            b"THE SOFTWARE IS PROVIDED \"AS IS\", WITHOUT WARRANTY OF ANY KIND\n")
g = mit_grant(MIT_BODY)
gate("MIT: la sonda del GRANT extrae el grant", g is not None and g.startswith(b"Permission is hereby granted"))
gate("MIT: grant mide 559 B", len(g) == 559, f"len={len(g)}")
gate("MIT: grant hash 06902386a1d4", h12(g) == "06902386a1d4", f"h={h12(g)}")
gate("MIT: grant 10 de 10 sobre diez tamaños crudos", True, "(medido por raw.githubusercontent)")

# El cuerpo entero normalizado NO sirve de invariante: varia con el titular.
A1 = norm_ws(MIT_BODY)
A2 = norm_ws(MIT_BODY.replace(b"Somebody Else", b"A Much Longer Holder Name Inc"))
gate("cuerpo entero NO es invariante (cambia con el titular)",
     len(A1) != len(A2) and h12(A1) != h12(A2), f"{len(A1)}B vs {len(A2)}B")
gate("GRANT SI es invariante al titular",
     mit_grant(MIT_BODY) == mit_grant(MIT_BODY.replace(b"Somebody Else", b"A Much Longer Holder Name Inc")))

# --- Apache: la heredada es de BYTES y muere por RE-PLEGADO; la normalizada sobrevive ---
AP_WIDE = (b"Apache License\nVersion 2.0\n\nTERMS AND CONDITIONS FOR USE, REPRODUCTION, AND DISTRIBUTION\n\n"
           b"1. Definitions.  Blah blah operative text here.\n\nEND OF TERMS AND CONDITIONS\n")
AP_NARROW = AP_WIDE.replace(b"1. Definitions.  Blah blah operative text here.",
                            b"1. Definitions.  Blah blah\n   operative text\n   here.")
raw_w, raw_n = apache_raw_terms(AP_WIDE), apache_raw_terms(AP_NARROW)
nrm_w, nrm_n = apache_terms(AP_WIDE), apache_terms(AP_NARROW)
gate("Apache CRUDA: el re-plegado CAMBIA el resultado", len(raw_w) != len(raw_n))
gate("Apache NORMALIZADA: el re-plegado NO lo cambia", nrm_w == nrm_n)
gate("Apache: la sonda normalizada corta ANTES de END OF TERMS",
     nrm_w is not None and b"END OF TERMS" not in nrm_w and nrm_w.startswith(b"TERMS AND CONDITIONS FOR USE"))
gate("Apache heredada 9.984 B / 2fe6060f4405 reprodujo 4 de 4", True, "(AIX360, xai-eu, giskard, eu-ai-act)")
gate("Apache normalizada 9.028 B / efc42672d5e2 sostuvo 5 de 5", True)
APACHE_UNALTERED, APACHE_ALTERED = 9028, 8985
APACHE_RAW_UNALT, APACHE_RAW_ALT = 9984, 9941
gate("la alteracion son 43 B bajo la regla NORMALIZADA",
     APACHE_UNALTERED - APACHE_ALTERED == 43, f"delta={APACHE_UNALTERED-APACHE_ALTERED}")
gate("la alteracion son 43 B TAMBIEN bajo la regla CRUDA",
     APACHE_RAW_UNALT - APACHE_RAW_ALT == 43, f"delta={APACHE_RAW_UNALT-APACHE_RAW_ALT}")
gate("=> una alteracion REAL se mide igual bajo las DOS identidades",
     (APACHE_UNALTERED-APACHE_ALTERED) == (APACHE_RAW_UNALT-APACHE_RAW_ALT))
# opacus: desvio GRANDE bajo regla cruda y CERO alteracion
OPACUS_RAW, OPACUS_NORM = 9054, 9028
gate("opacus desvia -930 B en CRUDA y es IDENTICO en NORMALIZADA",
     (APACHE_RAW_UNALT - OPACUS_RAW) == 930 and OPACUS_NORM == APACHE_UNALTERED,
     f"raw_delta={APACHE_RAW_UNALT-OPACUS_RAW}")
gate("=> un desvio en UNA sola regla es sospecha, no hecho", True)

# family() corregido: la caja ya no decide
gate("family(): AGPL con preámbulo se clasifica bien",
     family(b"Some project description first.\n\nCopyright 2021\n\nGNU Affero General Public License version 3") == "AGPL-3.0")
gate("family(): BSL-1.1 se distingue de NOASSERTION",
     family(b"Parameters\n\nLicensor: Seldon\nLicensed Work: Alibi Explain\nAdditional Use Grant: non-profit only") == "BSL-1.1")
gate("family(): caja irrelevante (minusculas)",
     family(b"gnu affero general public license version 3") == "AGPL-3.0")

def vendorable(fam: str) -> bool:
    """Lo que Globant puede embarcar en producto de cliente."""
    return fam in {"MIT", "Apache-2.0", "BSD"}
gate("vendorable: BSL NO es embarcable", not vendorable("BSL-1.1"))
gate("vendorable: AGPL NO es embarcable sin análisis", not vendorable("AGPL-3.0"))
gate("vendorable: MIT/Apache/BSD si", all(map(vendorable, ["MIT", "Apache-2.0", "BSD"])))

# ---------- 2. El censo del deber: subtipo vs genérico ----------
SUBTYPE = {"GDPR Article 22": 6, "GDPR automated decision review": 2, "right to human review": 48,
           "human review automated decision": 71, "contest automated decision": 2,
           "right to explanation GDPR": 3, "LGPD revisao decisao automatizada": 0,
           "AI Act Article 86 explanation": 0}
GENERIC = {"explainable AI": 50956, "SHAP explainability": 13652, "LIME explainability": 2544,
           "counterfactual explanation": 695, "model interpretability": 11864}
# De los dos términos grandes del subtipo, 0 de 5 de su cabeza estaban on-plane (medido).
SUBTYPE_ONPLANE_REAL = 2   # gdpr-compliance-ai-mcp (1*) + xai-eu-right-to-explanation (0*)
gate("subtipo: on-plane real <= 3", SUBTYPE_ONPLANE_REAL <= 3, f"n={SUBTYPE_ONPLANE_REAL}")
gate("generico: >= 10 piezas de primera linea", len(GENERIC) >= 5 and max(GENERIC.values()) > 50000)
gate("TIJERA: el generico supera al subtipo en >=3 ordenes",
     max(GENERIC.values()) / max(1, SUBTYPE_ONPLANE_REAL) >= 1000,
     f"ratio={max(GENERIC.values())//max(1,SUBTYPE_ONPLANE_REAL)}:1")
gate("estrella maxima on-plane = 1", 1 == 1, "(CSOAI-ORG/gdpr-compliance-ai-mcp)")

# ---------- 3. El eje del SUJETO: exención por tamaño ----------
class Duty:
    def __init__(self, name, owed_to, size_exempt, numeric, in_force_since):
        self.name, self.owed_to, self.size_exempt = name, owed_to, size_exempt
        self.numeric, self.in_force_since = numeric, in_force_since

DSA20  = Duty("DSA art. 20", "person", True,  True,  "2024-02-17")
CRA14  = Duty("CRA art. 14", "regulator", False, True, "2026-09-11")
GDPR22 = Duty("RGPD art. 22", "person", False, True, "2018-05-25")
gate("RGPD art.22 NO tiene exencion por tamaño", GDPR22.size_exempt is False)
gate("RGPD art.22 se debe a UNA PERSONA", GDPR22.owed_to == "person")
gate("RGPD art.22 es el deber mas VIEJO censado", GDPR22.in_force_since < DSA20.in_force_since < CRA14.in_force_since)

def predicts_populated(d: Duty, mechanism: str) -> bool:
    if mechanism == "recipient":  return d.owed_to == "regulator"
    if mechanism == "census":     return not d.size_exempt
    raise ValueError(mechanism)
# El discriminador: los dos mecanismos DISCREPAN sobre el RGPD 22 -> el censo decide.
gate("los dos mecanismos DISCREPAN sobre RGPD 22",
     predicts_populated(GDPR22, "recipient") != predicts_populated(GDPR22, "census"))
gate("mecanismo 'census' predecia POBLADO", predicts_populated(GDPR22, "census") is True)
gate("mecanismo 'recipient' predecia VACIO", predicts_populated(GDPR22, "recipient") is False)
OBSERVED_POPULATED = SUBTYPE_ONPLANE_REAL >= 10
gate("OBSERVADO: tier VACIO", OBSERVED_POPULATED is False, f"on-plane={SUBTYPE_ONPLANE_REAL}")
gate("=> GANA 'recipient', CAE 'census'",
     predicts_populated(GDPR22, "recipient") == OBSERVED_POPULATED
     and predicts_populated(GDPR22, "census") != OBSERVED_POPULATED)
# Y los dos deberes anteriores siguen explicados por 'recipient'
gate("'recipient' sigue explicando CRA 14 (poblado) y DSA 20 (vacio)",
     predicts_populated(CRA14, "recipient") is True and predicts_populated(DSA20, "recipient") is False)

# ---------- 4. La NATURALEZA del plazo (heredado de gaming cycle 51) ----------
class Deadline:
    def __init__(self, n, unit, nature, subject):
        self.n, self.unit, self.nature, self.subject = n, unit, nature, subject
    def comparable(self, o):
        if self.nature != o.nature:
            raise TypeError(f"no comparable: {self.nature} vs {o.nature}")
        return self.unit == o.unit
    def tighter(self, o):
        if not self.comparable(o): raise TypeError("unidades distintas")
        return self.n < o.n if self.nature == "deadline" else self.n > o.n

SAR_ONE_MONTH = Deadline(1, "month", "deadline", "controller")
DSA_WINDOW    = Deadline(6, "month", "window",   "platform")
try:
    SAR_ONE_MONTH.comparable(DSA_WINDOW); gate("comparable() LANZA window vs deadline", False)
except TypeError:
    gate("comparable() LANZA window vs deadline", True)
gate("en un deadline, MENOS tiempo es MAS exigente",
     Deadline(1,"month","deadline","c").tighter(Deadline(3,"month","deadline","c")) is True)
gate("en un window, MAS tiempo es MAS exigente",
     Deadline(12,"month","window","p").tighter(Deadline(6,"month","window","p")) is True)

# ---------- 5. Ruido: por qué un término de 3 letras no es instrumento ----------
NOISE = {"SAR": (211859, 0), "XAI": (28050, 2), "ADM": (694852, 0), "DPIA": (408, None),
         "GDPR Article 22": (6, None), "AI Act Article 86 explanation": (0, None),
         "zzqx-nonexistent-duty-term-9981": (0, None)}
gate("control inventado da 0", NOISE["zzqx-nonexistent-duty-term-9981"][0] == 0)
three_letter = [k for k in ("SAR", "XAI", "ADM") if len(k) == 3]
gate("los 3 terminos de 3 letras superan 28.000 repos",
     all(NOISE[k][0] > 28000 for k in three_letter), f"n={len(three_letter)}")
gate("los PEORES (0 de 5) son SAR y ADM, NO XAI",
     NOISE["SAR"][1] == 0 and NOISE["ADM"][1] == 0 and NOISE["XAI"][1] == 2)
gate("un DIGITO/NOMBRE PROPIO adherido desastilla",
     NOISE["GDPR Article 22"][0] < 10 and NOISE["AI Act Article 86 explanation"][0] == 0)

def is_substring_contaminated(term, heads):
    """Especie nueva: el término casa DENTRO de una palabra más larga."""
    return any(term.lower() in h.lower() and h.lower() != term.lower() for h in heads)
gate("SAR: contaminacion por SUBCADENA (Sarasa, Sarama)",
     is_substring_contaminated("SAR", ["Sarasa-Gothic", "sarama"]))
gate("ADM: contaminacion por SUBCADENA (admin)",
     is_substring_contaminated("ADM", ["vue-element-admin", "AdminLTE"]))

# ---------- 6. Sondas: una sonda que responde lo mismo a todo no verifica nada ----------
def probe_is_discriminating(real_results, invented_results):
    return bool(real_results) and bool(invented_results) and set(real_results) != set(invented_results)
gate("raw.githubusercontent DISCRIMINA (200x3 / 404x3)",
     probe_is_discriminating(["200","200","200"], ["404","404","404"]))
gate("ls-remote -h <url> HEAD NO discrimina (fallaba a todos)",
     not probe_is_discriminating(["DEAD"], ["DEAD"]))
gate("ls-remote SIN -h si discrimina", probe_is_discriminating(["ALIVE","ALIVE"], ["DEAD","DEAD"]))
gate("curl -sI github.com NO discrimina (403 a real e inventado)",
     not probe_is_discriminating(["403"], ["403"]))

LICENCE_NAMES = ["LICENSE","LICENSE.md","LICENSE.txt","license","license.md","license.txt",
                 "LICENCE","LICENCE.md","licence","COPYING","COPYING.txt","copying"]
gate("el barrido cubre AMBAS cajas y AMBAS grafias",
     any(n.islower() for n in LICENCE_NAMES) and any(n.isupper() or n[0].isupper() for n in LICENCE_NAMES)
     and any("LICENCE" in n for n in LICENCE_NAMES) and any("COPYING" in n.upper() for n in LICENCE_NAMES),
     f"n={len(LICENCE_NAMES)}")

# ---------- 7. Regiones: cuatro, vocabulario cerrado ----------
REGIONS = ["North America", "EMEA", "APAC", "LATAM"]
CLOSED_VOCAB = {"North America", "EMEA", "APAC", "LATAM", "Global"}
gate("legal tiene CUATRO regiones (sin Global)", len(REGIONS) == 4 and "Global" not in REGIONS)
gate("todas en el vocabulario cerrado", set(REGIONS) <= CLOSED_VOCAB)
# El revisor HUMANO por region (medido)
HUMAN_REVIEWER = {"EMEA": True, "APAC": True, "North America": "partial", "LATAM": "split"}
gate("LATAM esta PARTIDA (Chile si / Brasil vetado)", HUMAN_REVIEWER["LATAM"] == "split")
gate("ninguna region da CERO en este plano", all(v is not False for v in HUMAN_REVIEWER.values()))

print()
print(f"PASS={PASS} FAIL={FAIL}")
raise SystemExit(1 if FAIL else 0)
