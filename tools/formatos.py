#!/usr/bin/env python3
"""Los formatos de la ROM: el juego montado en su sitio (JUEGO, 48 KB desde 0x0000), la pantalla de carga y como se lee cada cosa."""
import os
import struct

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
with open(os.path.join(RAIZ, "ballblazer.rom"), "rb") as _f:
    ROM = _f.read()
JUEGO = ROM[0xC000:0x10000] + ROM[0x8000:0xC000] + ROM[0x4000:0x8000]      # bancos 3, 2 y 1
PORTADA = ROM[0x0200:0x3279]                                              # en 0x9000


def W(a, d=JUEGO):
    return struct.unpack_from("<H", d, a)[0]


# ---------------------------------------------------------------- textos
def letras(a, n):
    return JUEGO[a:a + n].decode("ascii")


# ---------------------------------------------------------------- sprites
def ficha_nave(k):
    """El dibujo k de la nave rival (0 a 13 de frente, 14 a 27 de costado): (direccion, columnas, sprites de alto, medio ancho, medio de costado, alto)."""
    a = W(0x6452 + 2 * k)
    return (a,) + tuple(JUEGO[a:a + 5])


def fila_de(d):
    """Fila de la vista (0, el horizonte) de lo que esta a d casillas: tabla de 0x7656, entre 1 y 8."""
    return JUEGO[0x7556 + int(d * 256)] >> 2


NIVELES = list(JUEGO[0x2627:0x2630])
MEDIA_PORTERIA = [W(0x0AFB + 2 * i) for i in range(8)]


# ---------------------------------------------------------------- partituras
def partitura(a):
    """[(cuadros, [nota A, nota B, nota C])], con None en lo callado; y donde acaba."""
    o = []
    while JUEGO[a]:
        n, a, f = JUEGO[a], a + 1, []
        for _ in range(3):
            x = JUEGO[a]
            a += 1
            if x == 0xFF:
                break
            f.append(x)
        o.append((n, f + [None] * (3 - len(f))))
    return o, a + 1


def nota(x):
    """(periodo, resbalon, volumen) de la nota x: tabla de 0x2016."""
    a = 0x2016 + x
    r = JUEGO[a + 2]
    return W(a), r - 256 if r > 127 else r, JUEGO[a + 3] & 15
