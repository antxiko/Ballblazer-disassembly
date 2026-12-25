#!/usr/bin/env python3
"""Partidos de tres minutos entre droides, sin tocar nada: cada nivel contra el 5, y cuantas veces un poste cercano estropea la memoria
(la raya del poste se sale del bufer y pisa las variables de 0xC700).   Uso: torneo.py [partidos por nivel]   -> work/torneo.json"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import maquina as M  # noqa: E402


def partido(a, b, espera):
    m = M.Maquina()
    m.enciende()
    m.titulo()
    m.paso(espera + 1)
    m.empieza(a + 1, b + 1)
    mem = m.mem
    desborda, roto, antes, goles = 0, None, None, []
    while True:
        r = m.hasta(0x0918, 0x5E0D, 0x15BF, 0x147F, tope=20000)
        if r is None:
            return dict(a=a, b=b, espera=espera, gana=0, colgado=True, desborda=desborda, roto=roto, goles=goles)
        if r == 0x5E0D:
            desborda += m.z.b >= 52
        elif r == 0x147F:
            if mem[0x0103] & 0x30:
                goles.append((1 if mem[0x0103] & 0x20 else 2, mem[0x0165]))
                antes = None
        elif r == 0x0918:
            s = (mem[0xC719], mem[0xC797], mem[0xC71A], mem[0xC798], mem[0xC71B], mem[0xC799])
            if not roto and (s[0] + s[1] > 10 or s[4:] != (a + 1, b + 1) or max(s[2:4]) > 7):
                roto = s
        else:
            p1, p2 = mem[0xC719], mem[0xC797]
            return dict(a=a, b=b, espera=espera, puntos=(p1, p2), gana=1 if mem[0xC717] else 2, reloj=[mem[x] for x in (0x0113, 0x0112, 0x0111)],
                        prorroga=bool(mem[0x0103] & 0x40), desborda=desborda, roto=roto, goles=goles)


if __name__ == "__main__":
    n = int(sys.argv[1]) if len(sys.argv) > 1 else 20
    o = []
    for a in range(1, 10):
        for k in range(n):
            o.append(partido(a, 5, 1 + 7 * k))
        q = o[-n:]
        print("droide %d contra 5: gana %d de %d; prorrogas %d; con desborde %d; memoria estropeada %d" % (
            a, sum(x["gana"] == 1 for x in q), n, sum(bool(x.get("prorroga")) for x in q), sum(x["desborda"] > 0 for x in q), sum(x["roto"] is not None for x in q)), flush=True)
    json.dump(o, open("work/torneo.json", "w", encoding="utf-8"))
