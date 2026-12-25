#!/usr/bin/env python3
"""Coteja lo que dibuja tools/pinta.py con la pantalla del cartucho en marcha. El dibujo del juego tarda varios cuadros y la interrupcion le
mueve las cosas a medias; para comparar una foto quieta se corta la interrupcion mientras dibuja (bit 5 del registro 1), y nada mas."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import maquina as M  # noqa: E402
import pinta as P  # noqa: E402


def escena(m, antes, centro=None):
    w, b = m.w, m.mem
    quien = 1 if b[0xC70D] == 0 else 2 if b[0xC78B] == 0 else 0
    return P.Escena((w(0xC701), w(0xC704), b[0xC70C] & 3), (w(0xC77F), w(0xC782), b[0xC78A] & 3), (w(0xC7FD), w(0xC800)),
                    [w(a) for a in (0x014E, 0x0154, 0x015A, 0x0160)], quien, antes=antes, centro=centro)


def foto(m):
    """Deja que el juego haga un dibujo entero sin que lo interrumpan. No vale el dibujo de justo despues de un giro: los desvios de los postes
    los rehace la interrupcion (0x0C2D), que aqui no ha corrido aun. Devuelve (lo que pinta el cartucho, lo que pinta pinta.py)."""
    while True:
        assert m.hasta(0x0898) is not None
        g = m.mem[0xC70C], m.mem[0xC78A]
        assert m.hasta(0x0918) is not None
        if g == (m.mem[0xC70C], m.mem[0xC78A]):
            break
    m.vr[1] &= 0xDF
    antes = (m.mem[0xC87D], m.mem[0xC88B])
    assert m.hasta(0x091B) is not None
    e = escena(m, antes)
    e.par = (m.mem[0xC89B], m.mem[0xC8A9])
    pr = (m.mem[0xC87F], m.mem[0xC88D])
    e.parpadeo = pr[0]
    a = bytearray(m.indices().replace(b'\0', b'\1'))
    col = (m.vram[0x2100], m.vram[0x2E00]), (m.vram[0x2500], m.vram[0x3200]), (m.vram[0x2407], m.vram[0x3107])
    b1 = e.indices(*col)
    e.parpadeo = pr[1]
    b2 = e.indices(*col)
    b = bytearray(b1[:96 * 256] + b2[96 * 256:])
    m.vr[1] |= 0x20
    a[88 * 256:104 * 256] = b[88 * 256:104 * 256] = bytes(16 * 256)      # el centro se coteja aparte
    return bytes(a), bytes(b)


def compara(m, pasos, cada=5):
    """[(vuelta, puntos distintos)] de pasos dibujos."""
    o = []
    for k in range(pasos):
        a, b = foto(m)
        o.append(sum(x != y for x, y in zip(a, b)))
        m.paso(cada)
    return o


if __name__ == "__main__":
    m = M.Maquina()
    m.enciende()
    m.titulo()
    m.empieza(int(sys.argv[1]) if len(sys.argv) > 1 else 5, int(sys.argv[2]) if len(sys.argv) > 2 else 8)
    n = int(sys.argv[3]) if len(sys.argv) > 3 else 40
    for i in range(n):
        a, b = foto(m)
        d = [k for k in range(len(a)) if a[k] != b[k]]
        if d:
            print(i, "distintos", len(d), "primero", d[0] % 256, d[0] // 256, "estado", hex(m.mem[0x103]), [m.mem[x] for x in (0xC70C, 0xC78A, 0xC70D, 0xC78B)])
            P.imagen(a).save("work/ca.png"); P.imagen(b).save("work/cb.png")
        else:
            print("=", end="", flush=True)
        m.paso(20)
