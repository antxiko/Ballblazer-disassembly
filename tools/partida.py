#!/usr/bin/env python3
"""Repite un partido guardado (tools/partidas/droideN.json) desde el encendido, solo con las teclas: ni lee ni toca la memoria para decidir.
En cada paso del juego aprieta las teclas de la nave 1 que dice la lista.   Uso: partida.py [N...]"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import maquina as M  # noqa: E402

CARPETA = os.path.join(os.path.dirname(os.path.abspath(__file__)), "partidas")


def lee(n):
    with open(os.path.join(CARPETA, "droide%d.json" % n), encoding="utf-8") as f:
        return json.load(f)


def prepara(p, hz=60):
    m = M.Maquina(hz=hz)
    m.enciende()
    m.titulo()
    m.paso(p["espera"] + 1)
    m.empieza(0, p["nivel"] + 1, p["minutos"])
    return m


def repite(p, m=None):
    """Va dando (maquina, numero de paso) despues de cada orden."""
    m = m or prepara(p)
    for i, q in enumerate(p["ordenes"]):
        m.nave((None if q < 0 or q & 15 == 15 else q & 7, q > 0 and bool(q & 16)))
        m.paso()
        yield m, i


def resultado(n):
    p = lee(n)
    for m, _ in repite(p):
        pass
    b = m.mem
    return (b[0xC719], b[0xC797]), bool(b[0xC718]), p["marcador"]


if __name__ == "__main__":
    for n in [int(x) for x in sys.argv[1:]] or range(1, 10):
        r, gana, guardado = resultado(n)
        print("droide %d: %d a %d, %s" % (n, r[0], r[1], "gana la nave 1" if gana else "NO GANA"), "igual que al grabarlo" if list(r) == list(guardado) else "DISTINTO")
