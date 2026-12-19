#!/usr/bin/env python3
"""
Pase 43 (legal) — SONDA DEL REFERENTE: licencia por bytes + desacuerdo de canal.

Implementa las Recetas P172 y P173 del pase 43.

HERENCIA, NO REESCRITURA (deuda nº 1 de `gaming` c57)
-----------------------------------------------------
El corte `MIT-BYTES` (1022 B) y `medir()` NO se reimplementan aqui: se IMPORTAN
por `importlib` de `compose/code/p40-efiling/licencia_por_bytes.py`, que ya los
tenia desde el pase 40 y cuyo `--selftest` pasa 20/20.

    `gaming` c57 perdio tres cycles adivinando una constante que su propio repo
    ya tenia ejecutable. `legal` la tenia desde el p40. La leccion no es
    importar el corte de otra industria: es DEJAR DE REESCRIBIR EL PROPIO.

QUE AÑADE ESTE PASE
-------------------
(1) `clasificar_mit()` — byte-count normalizado como IDENTIFICADOR (robusto)
    frente al sha256 del mismo corte (fragil). `gaming` c57 midio 15/15 con el
    byte-count y 6/9 con el hash, y declaro que la varianza del hash es HUELLA
    DEL PUBLICADOR. Aqui se comprueba sobre otro dominio.

(2) `diagnostico_canal()` — Receta 211 de `gaming` c57 CORREGIDA. Aquella decia:
        rc=0 (ls-remote) + 422 (search repo:)  =>  MUDANZA
    Este pase midio un CONTRAEJEMPLO vivo (`Mickeyzer/tariffsense`): clona bien
    con su propio nombre, el remote no redirige, y aun asi da 422. La causa era
    NO ESTAR EN EL INDICE DE BUSQUEDA, no una mudanza.
    => El desacuerdo tiene AL MENOS DOS causas y NO las distingue por si solo.
       Hace falta un TERCER canal (clonar y leer el remote efectivo).
    La firma correcta es:
        rc=128 + 422            -> NO_EXISTE
        rc=0   + total_count=1  -> VIVO_E_INDEXADO
        rc=0   + 422 + clon redirige a otro nombre  -> MUDADO
        rc=0   + 422 + clon conserva el nombre      -> VIVO_NO_INDEXADO
Uso:
    python3 -I sonda_referente.py --autotest
    python3 -I sonda_referente.py <LICENSE> [<LICENSE> ...]
"""
import importlib.util
import os
import sys

_P40 = os.path.join(
    os.path.dirname(os.path.abspath(__file__)),
    "..", "p40-efiling", "licencia_por_bytes.py",
)


def _cargar_p40():
    """Importa el medidor del p40 SIN reescribirlo. Falla ruidosamente."""
    ruta = os.path.normpath(_P40)
    if not os.path.exists(ruta):
        raise SystemExit("FALTA el instrumento del p40 en %s — no se reimplementa" % ruta)
    spec = importlib.util.spec_from_file_location("licencia_por_bytes_p40", ruta)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    for req in ("corte_mit_bytes", "corte_mit_palabras", "medir"):
        if not hasattr(mod, req):
            raise SystemExit("el instrumento del p40 no expone %s" % req)
    return mod


P40 = _cargar_p40()

# Constante de flota, con su corte publicado (regla `gaming` c54, titular 5):
#   MIT-BYTES = solo el GRANT (sin titulo, sin linea de copyright), CRLF->LF,
#   sin colapsar espacios, strip final.
MIT_BYTES_CANONICO = 1022


def clasificar_mit(texto):
    """Devuelve (veredicto, bytes, hash12) usando el corte HEREDADO del p40."""
    s = P40.corte_mit_bytes(texto)
    if s is None:
        return ("NO_MIT_SIN_GRANT", None, None)
    nb, h = P40.medir(s)
    if nb == MIT_BYTES_CANONICO:
        return ("MIT_CANONICO", nb, h)
    return ("MIT_VARIANTE_DE_PUBLICADOR", nb, h)


def diagnostico_canal(rc_lsremote, total_count, sha_pedido=None, sha_candidato=None):
    """Receta 211 de `gaming` c57, con el TERCER CANAL CORREGIDO por el p43.

    🔴 DEFECTO DE INSTRUMENTO QUE ESTE PASE COMETIO Y PUBLICA:
    la primera version resolvia el desacuerdo con «el nombre tras clonar»,
    leido de `git remote -v`. ESO NO ES UN CANAL: `git remote -v` se limita a
    repetir la URL que se le tecleo, de modo que NUNCA puede delatar una
    redireccion. Con ese falso canal este pase concluyo «no esta mudado» sobre
    `Mickeyzer/tariffsense` y SE EQUIVOCO.

    Lo que si resolvio el caso fue la IDENTIDAD DE `HEAD`:
        Mickeyzer/tariffsense -> c6fb5d1edefda91278c7674402418779013fbd62
        Mickeyzer/precedent   -> c6fb5d1edefda91278c7674402418779013fbd62
    mismo sha => es EL MISMO repo con dos nombres, y el indexado (`precedent`)
    es el vigente. Y la pista inicial no la dio git: la dio el CONTENIDO (el
    titulo del README y la URL del badge de CI apuntando a otro nombre).

    => el tercer canal es `git ls-remote <nombre_candidato> HEAD`, no el clon.
    """
    if rc_lsremote != 0 and not total_count:
        return "NO_EXISTE"
    if rc_lsremote == 0 and total_count:
        return "VIVO_E_INDEXADO"
    if rc_lsremote == 0 and not total_count:
        if sha_candidato is None:
            return "DESACUERDO_SIN_RESOLVER"      # <- falta el tercer canal
        if sha_pedido and sha_pedido == sha_candidato:
            return "MUDADO"
        return "VIVO_NO_INDEXADO"
    return "INCOHERENTE"


def analizar_fichero(path):
    with open(path, "r", encoding="utf-8", errors="replace") as fh:
        raw = fh.read()
    crudo_b = len(raw.encode("utf-8"))
    _, crudo_h = P40.medir(raw)
    ver, nb, h = clasificar_mit(raw)
    return {"fichero": path, "crudo_B": crudo_b, "crudo_sha": crudo_h,
            "veredicto": ver, "corte_B": nb, "corte_sha": h}


# ---------------------------------------------------------------- autotest
_GRANT = (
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


def autotest():
    fails, n = [], 0

    def ok(c, m):
        nonlocal n
        n += 1
        if not c:
            fails.append(m)

    # 1. POSITIVO: titulo+copyright distintos -> MISMO byte-count, DISTINTO hash.
    a = clasificar_mit("MIT License\n\nCopyright (c) 2026 Alice\n\n" + _GRANT)
    b = clasificar_mit("The MIT License\n\nCopyright (c) 1999-2026 Bob Industries Ltd\n\n" + _GRANT)
    ok(a[0] == "MIT_CANONICO" and b[0] == "MIT_CANONICO", "MIT canonico no reconocido")
    ok(a[1] == b[1], "el byte-count del corte NO fue invariante al publicador")
    ok(a[2] == b[2], "mismo grant deberia dar mismo hash del CORTE")

    # 2. El hash del CRUDO si cambia con el publicador: por eso el crudo es fragil.
    _, h1 = P40.medir("Copyright (c) 2026 Alice\n\n" + _GRANT)
    _, h2 = P40.medir("Copyright (c) 1999-2026 Bob Industries Ltd\n\n" + _GRANT)
    ok(h1 != h2, "el hash CRUDO deberia variar con el publicador")

    # 3. NEGATIVO: un no-MIT no debe medir 1022 ni clasificarse como MIT.
    ok(clasificar_mit("GNU GENERAL PUBLIC LICENSE\nVersion 3")[0] == "NO_MIT_SIN_GRANT",
       "GPL clasificada como MIT")
    ok(clasificar_mit("")[0] == "NO_MIT_SIN_GRANT", "vacio clasificado como MIT")
    ok(clasificar_mit("Apache License\nVersion 2.0")[0] == "NO_MIT_SIN_GRANT",
       "Apache clasificada como MIT")

    # 4. REGRESION: el corte heredado debe seguir siendo el del p40, no uno local.
    ok(P40.corte_mit_bytes("x\n\n" + _GRANT) == _GRANT.strip(),
       "el corte heredado dejo de quitar titulo/copyright")

    # 5. REGRESION DURA: prohibe volver a usar el CRUDO como umbral de identidad.
    #    (es el fallo que `gaming` c57 refuto: 9 hashes crudos distintos para 9 MIT)
    #
    #    🔴 DEFECTO PROPIO DEL p43, DETECTADO POR ESTE MISMO AUTOTEST Y PUBLICADO:
    #    la primera version de esta asercion comparaba 2019 contra 2026 y FALLO,
    #    porque cambiar SOLO EL AÑO deja el byte-count crudo IDENTICO (ambos son
    #    cuatro digitos) aunque el hash crudo cambie. De donde sale una precision
    #    que `gaming` c57 no tenia:
    #        - el byte-count CRUDO es ciego al año  (no distingue 2019 de 2026)
    #        - el hash CRUDO es ciego a nada        (distingue hasta el año)
    #    => los dos fallan, pero EN DIRECCIONES OPUESTAS, y por eso la identidad
    #       no se puede apoyar en ninguno de los dos: se apoya en el CORTE.
    mismo_ancho = {len(("Copyright (c) %d X\n\n" % y + _GRANT).encode())
                   for y in (2019, 2026)}
    ok(len(mismo_ancho) == 1,
       "cambiar solo el año deberia dejar el byte-count crudo IGUAL")
    _, hy1 = P40.medir("Copyright (c) 2019 X\n\n" + _GRANT)
    _, hy2 = P40.medir("Copyright (c) 2026 X\n\n" + _GRANT)
    ok(hy1 != hy2, "cambiar el año deberia cambiar el hash crudo")
    anchos = {len(("Copyright (c) 2026 %s\n\n" % q + _GRANT).encode())
              for q in ("A", "Bob Industries Ltd")}
    ok(len(anchos) > 1,
       "publicadores de distinto largo deberian dar bytes crudos distintos")

    # 6. diagnostico_canal: las cuatro firmas, y el contraejemplo vivo del p43.
    ok(diagnostico_canal(128, 0) == "NO_EXISTE", "firma NO_EXISTE")
    ok(diagnostico_canal(0, 1) == "VIVO_E_INDEXADO", "firma VIVO_E_INDEXADO")
    ok(diagnostico_canal(0, 0) == "DESACUERDO_SIN_RESOLVER",
       "un desacuerdo sin tercer canal NO debe concluir mudanza")
    # especimen VIVO del p43: mismo HEAD en los dos nombres => MUDADO
    _SHA = "c6fb5d1edefda91278c7674402418779013fbd62"
    ok(diagnostico_canal(0, 0, _SHA, _SHA) == "MUDADO",
       "firma MUDADO por identidad de HEAD (especimen Mickeyzer del p43)")
    ok(diagnostico_canal(0, 0, _SHA, "0" * 40) == "VIVO_NO_INDEXADO",
       "HEAD distinto => no es mudanza, es no-indexado")
    # REGRESION: prohibe volver a resolver el desacuerdo con `git remote -v`,
    # que solo repite la URL tecleada y por eso no distingue nada.
    ok(diagnostico_canal(0, 0, None, None) == "DESACUERDO_SIN_RESOLVER",
       "sin tercer canal real NO se puede concluir")

    print("autotest: %d aserciones, %d fallos" % (n, len(fails)))
    for f in fails:
        print("  FALLO:", f)
    return 1 if fails else 0


if __name__ == "__main__":
    args = sys.argv[1:]
    if not args or args[0] == "--autotest":
        raise SystemExit(autotest())
    print("%-62s %8s %-12s %-28s %8s %s" %
          ("FICHERO", "CRUDO_B", "CRUDO_SHA", "VEREDICTO", "CORTE_B", "CORTE_SHA"))
    for p in args:
        r = analizar_fichero(p)
        print("%-62s %8s %-12s %-28s %8s %s" %
              (r["fichero"][:62], r["crudo_B"], r["crudo_sha"], r["veredicto"],
               r["corte_B"], r["corte_sha"]))
