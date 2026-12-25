#!/usr/bin/env python3
"""Parte la ROM de Ballblazer en trozos, cada uno en la direccion de memoria donde trabaja, y hace con todos lo mismo:
trazar, generar el listado, reensamblar y comprobar.

El cartucho lleva cuatro bancos de 16 KB (mapper ASCII16: el banco de 0x4000-0x7FFF se elige escribiendo en 0x6000), pero el juego
NO corre en el: es un programa de 64 KB de RAM que el arranque copia a su sitio.

    banco 0   0x00000-0x0003F  cabecera del cartucho, en 0x4000            -> cab
              0x00040-0x0010F  el montador, que se copia a 0xF87F          -> montador
              0x00110-0x001FF  ceros                                      -> hueco1
              0x00200-0x03278  la pantalla de carga, que se copia a 0x9000 -> portada
              0x03279-0x03FFF  ceros                                      -> hueco2
    banco 3   0x0C000-0x0FFFF  RAM 0x0000-0x3FFF  \\
    banco 2   0x08000-0x0BFFF  RAM 0x4000-0x7FFF   > juego (48 KB seguidos)
    banco 1   0x04000-0x07FFF  RAM 0x8000-0xBFFF  /

Uso: trozos.py traza | listado | verify | sanity | densidad | mapa
"""
import hashlib
import json
import os
import subprocess
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.environ.get("WORK", "work")
ROM = "ballblazer.rom"
# nombre, [(desde, hasta) en la ROM], direccion en memoria, titulo
TROZOS = [
    ("cab", [(0x0000, 0x0040)], 0x4000, "cabecera del cartucho"),
    ("montador", [(0x0040, 0x0110)], 0xF87F, "el montador: pasa el juego del cartucho a la RAM"),
    ("hueco1", [(0x0110, 0x0200)], 0x4110, "ceros entre el montador y la pantalla de carga"),
    ("portada", [(0x0200, 0x3279)], 0x9000, "la pantalla de carga"),
    ("hueco2", [(0x3279, 0x4000)], 0x7279, "ceros hasta el final del banco 0"),
    ("juego", [(0xC000, 0x10000), (0x8000, 0xC000), (0x4000, 0x8000)], 0x0000, "el juego, montado en la RAM"),
]


def rom():
    return open(os.path.join(RAIZ, ROM), "rb").read()


def pieza(nombre, datos=None):
    """Los bytes de un trozo, en el orden en que quedan en memoria."""
    d = datos or rom()
    for n, tramos, _org, _t in TROZOS:
        if n == nombre:
            return b"".join(d[a:b] for a, b in tramos)
    raise KeyError(nombre)


def direccion(nombre):
    return next(org for n, _t, org, _ in TROZOS if n == nombre)


def corre(*orden, **kw):
    r = subprocess.run([sys.executable] + list(orden), **kw)
    if r.returncode:
        sys.exit(r.returncode)


def traza():
    for n, _t, org, _ in TROZOS:
        open(f"{W}/{n}.bin", "wb").write(pieza(n))
        for ext in ("entries", "nocode", "notes"):
            if not os.path.exists(f"src/{n}.{ext}"):
                open(f"src/{n}.{ext}", "w", encoding="utf-8").close()
        corre("tools/z80trace.py", f"{W}/{n}.bin", hex(org), f"src/{n}.entries", f"{W}/{n}", f"src/{n}.nocode")


def listado():
    # con el juego en marcha la pagina 0 es RAM: ahi no hay BIOS, y ningun `call` bajo lleva su nombre
    open(f"{W}/sin.sym", "w", encoding="utf-8").close()
    for n, _t, org, tit in TROZOS:
        corre("tools/mkasm.py", f"{W}/{n}.bin", hex(org), f"{W}/{n}.trace.json", f"src/{n}.notes", f"{W}/{'sin' if n == 'juego' else 'msx'}.sym",
              f"src/{n}.asm", f"Ballblazer - {tit}")


def verify():
    """Ensambla cada listado, junta los trozos en su sitio de la ROM y compara la ROM entera."""
    orig = rom()
    vuelta = bytearray(len(orig))
    puesto = bytearray(len(orig))
    for n, tramos, _org, _ in TROZOS:
        r = subprocess.run(["pasmo", "--bin", f"src/{n}.asm", f"{W}/{n}.out.bin"], capture_output=True, text=True)
        if r.returncode:
            sys.exit(f"FALLO: pasmo no ensambla src/{n}.asm\n{r.stderr[:800]}")
        b = open(f"{W}/{n}.out.bin", "rb").read()
        largo = sum(h - d for d, h in tramos)
        if len(b) != largo:
            sys.exit(f"FALLO: src/{n}.asm da {len(b)} bytes y tenian que ser {largo}")
        i = 0
        for d, h in tramos:
            vuelta[d:h] = b[i:i + h - d]
            for k in range(d, h):
                puesto[k] += 1
            i += h - d
        print(f"  {n:10s} {largo:6d} bytes  {'igual' if b == pieza(n, orig) else 'DISTINTO'}")
    if any(p != 1 for p in puesto):
        sys.exit("FALLO: los trozos no cubren la ROM una vez cada byte")
    a, b = hashlib.sha256(vuelta).hexdigest(), hashlib.sha256(orig).hexdigest()
    print(f"  ensamblado {len(vuelta)} bytes  {a}\n  original   {len(orig)} bytes  {b}")
    if a != b:
        sys.exit("DIFIERE: %d bytes" % sum(x != y for x, y in zip(vuelta, orig)))
    print("OK: reproducible byte a byte")


def reparto(n, org):
    """Por cada byte del trozo: 1 codigo, 2 datos con nombre, 0 sin explicar."""
    t = len(pieza(n))
    e = bytearray(t)
    for tipo, a, b in json.load(open(f"{W}/{n}.trace.json"))["blocks"]:
        if tipo == "c":
            e[a - org:b - org] = b"\1" * (b - a)
    for ln in open(f"src/{n}.notes", encoding="utf-8"):
        if ln.startswith("D "):
            p = ln.split(None, 3)
            for i in range(int(p[1], 0) - org, int(p[2], 0) - org):
                if not e[i]:
                    e[i] = 2
    return e


def sanity():
    env = dict(os.environ)
    tot = [0, 0, 0]
    for n, _t, org, _ in TROZOS:
        print(f"== {n}")
        env["JUEGO"] = n
        corre("tools/check_trace.py", f"{W}/{n}.trace.json", f"src/{n}.nocode")
        corre("tools/check_datos_como_codigo.py", W, "src", "--umbral=1", env=env)
        corre("tools/check_entradas.py", f"src/{n}.entries", f"src/{n}.notes", f"src/{n}.nocode")
        corre("tools/check_notas.py", f"src/{n}.notes", f"src/{n}.asm")
        e = reparto(n, org)
        for k in range(3):
            tot[k] += e.count(k)
        i = 0
        while i < len(e):
            if e[i] == 0:
                j = i
                while j < len(e) and e[j] == 0:
                    j += 1
                print(f"  SIN EXPLICAR 0x{org + i:04X}..0x{org + j - 1:04X} ({j - i} bytes)")
                i = j
            else:
                i += 1
    s = sum(tot)
    print("== la ROM entera, %d bytes" % s)
    for k, t in ((1, "codigo trazado"), (2, "datos con nombre"), (0, "sin explicar")):
        print("  %-18s %6d  %6.2f %%" % (t, tot[k], 100 * tot[k] / s))
    if tot[0] or s != len(rom()):
        sys.exit("FALLO: quedan bytes sin explicar")
    print("  OK: ni un byte de la ROM sin asignar")


if __name__ == "__main__":
    os.chdir(RAIZ)
    os.makedirs(W, exist_ok=True)
    o = sys.argv[1] if len(sys.argv) > 1 else ""
    if o == "densidad":
        for n, *_ in TROZOS:
            print("==", n)
            subprocess.run([sys.executable, "tools/densidad.py", f"src/{n}.asm"])
    elif o == "mapa":
        for n, tr, org, t in TROZOS:
            print(n, [(hex(a), hex(b)) for a, b in tr], hex(org), t)
    elif o in ("traza", "listado", "verify", "sanity"):
        globals()[o]()
    else:
        sys.exit(__doc__)
