#!/usr/bin/env python3
"""Las pantallas, dibujadas con codigo propio desde la ROM: transcribe el dibujo del juego (0x4384-0x604B), el marcador (0x1660), el reloj
(0x12DC), las letras (0x173D) y el logotipo (0x2193). Entra donde estan las cosas y salen 256 x 192 colores. tests/test_juego.py lo coteja
con la pantalla del cartucho en marcha."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from formatos import JUEGO as J, W  # noqa: E402

BASES = [0x82A6, 0x8472, 0x866A, 0x888A, 0x8AB6, 0x8CFE, 0x8F5E, 0x91F6, 0x94CE, 0x975A, 0x9A16, 0x9D02, 0xA01E, 0xA36A, 0xA6E6, 0xAA92, 0xAE02, 0xB12E, 0xB47E, 0xB7F2]
PASOS = [0x38, 0x3C, 0x41, 0x43, 0x4C, 0x4A, 0x51, 0x59, 0x50, 0x56, 0x5C, 0x62, 0x68, 0x6E, 0x74, 0x7A, 0x64, 0x69, 0x6D, 0x72]
s16 = lambda v: v - 65536 if v & 0x8000 else v                         # noqa: E731


def sprite_vacio():
    return (223, 0, 0, 0, None)


# ---------------------------------------------------------------- el suelo (0x44FB, 0x4851)
def suelo(x, y, o):
    """40 lineas de 32 bytes: lo que ve quien esta en (x, y), en 1/256 de casilla, mirando a o (0, Y=55; 1, X=21; 2, Y=0; 3, X=0)."""
    if o & 1:
        lado, frente, casilla, fondo = (y & 255) ^ J[0x44EB + o], (x & 255), y >> 8, x >> 8
    else:
        lado, frente, casilla, fondo = (x & 255) ^ J[0x44EB + o], (y & 255), x >> 8, y >> 8
    e = frente ^ J[0x44EF + o]
    rayas = [J[0x7656 + e + 256 * k] >> 2 for k in range(7)]
    quedan = (7 - fondo if o & 2 else fondo - J[0x44F3 + o]) - 1
    paso = 3 * (~lado & 255)
    fase = [(0x80 + (5 + j) * paso) >> 8 for j in range(40)]
    vuelta = 0 if fondo & 1 else 0xFF
    b = o & 1
    if o in (1, 2):
        a = casilla - 8 if casilla < 8 else max(0, casilla - J[0x44F5 + b])
    else:
        a = 8 - casilla if casilla <= 8 else min(0, J[0x44F5 + b] - casilla)
    a += 7
    if a == 7:
        a = 8 if casilla & 1 else 7
    elif a < 7:
        a += 1
        vuelta ^= 0xFF
    ix = 5
    o_ = []

    def cruza(linea):
        nonlocal ix, vuelta, quedan
        if rayas[ix] == linea:
            ix -= 1
            vuelta ^= 0xFF
            quedan -= 1
    for k in range(20):
        cruza(2 * k)
        if quedan >= 0:
            t = bytes([0xAA if k & 1 else 0x55]) * 32
        else:
            q = s16(W(0x7D56 + 68 * k + 2 * a)) + fase[2 * k]
            d = BASES[k] + (q & 7) // 2 * PASOS[k] + (q >> 3)
            t = bytes(v ^ vuelta for v in J[d:d + 32])
        cruza(2 * k + 1)
        o_ += [t, t]
    return o_


# ---------------------------------------------------------------- quien esta a que lado (0x0EDA) y donde se ve (0x5CB0)
def relacion(ax, ay, bx, by):
    """De A a B, en 1/256: (lado, distancia, desvio). El desvio es negativo hacia la izquierda de quien mira a ese lado."""
    dx, dy = (bx - ax) & 0xFFFF, (by - ay) & 0xFFFF
    b, de = (0, dx) if dx < 0x8000 else (2, -dx & 0xFFFF)
    c, hl, cy = (0, dy, 1) if dy < 0x8000 else (2, -dy & 0xFFFF, 0)
    if hl - de - cy >= 0:
        return c, hl, dx if c else -dx & 0xFFFF
    return b | 1, de, dy if not b else -dy & 0xFFFF


def proyecta(dist, desvio, se_hunde=False):
    """(columna, fila), o None si no se ve."""
    h = dist >> 8
    if h == 0 or h >= 16:
        return None
    a = J[0x7556 + dist] >> 2 if h < 8 else 0
    n, hl, de = 3 * a + 16, 0x8080, desvio
    neg = de & 0x8000
    while True:
        if n & 1:
            hl += de
            if (hl > 0xFFFF) != bool(neg):
                return None
            hl &= 0xFFFF
        n >>= 1
        if not n:
            break
        de *= 2
        if (de > 0xFFFF) != bool(neg):
            return None
        de &= 0xFFFF
    if h >= 8 and se_hunde:
        a = (dist - 0x800) * 7 >> 11
    return hl >> 8, a


def barra(lineas, col, fila):
    """Un poste (0x5E89) en las 48 lineas de la vista: 8 de cielo y 40 de suelo."""
    alto = fila + 4
    ancho = alto // 3
    izq, der = max(col - ancho // 2, 0), min(col + ancho - ancho // 2 - 1, 255)
    for y in range(5, min(5 + alto, len(lineas))):                     # el juego no mira si se sale del bufer
        v = bytearray(lineas[y])
        for x in range(izq, der + 1):
            v[x >> 3] |= 0x80 >> (x & 7)
        lineas[y] = bytes(v)


# ---------------------------------------------------------------- la nave rival y la bola
def espejo(sp):
    r = bytes(int("{:08b}".format(v)[::-1], 2) for v in sp)
    return r[16:] + r[:16]


def dibujo_nave(k, al_reves=False):
    """(filas, columnas, medio ancho, x e y del brillo, [32 bytes del brillo], [filas de abajo arriba de columnas de 32 bytes])."""
    a, fil, col, medio, bx, by = F.ficha_nave(k)
    p = [J[a + 5 + 32 * i:a + 37 + 32 * i] for i in range(1 + fil * col)]
    cuerpo = [p[1 + col * f:1 + col * f + col] for f in range(fil)]
    if al_reves:
        p[0] = espejo(p[0])
        cuerpo = [[espejo(q) for q in f[::-1]] for f in cuerpo]
    return fil, col, medio, bx, by, p[0], cuerpo


def x_sprite(x, color):
    """Con el bit que corre el sprite 32 puntos a la izquierda cuando no cabe (0x5C7A)."""
    return ((x + 32) & 255, color | 0x80) if x >> 8 & 1 else (x & 255, color)


COLOR_NAVE = {n: [J[0x0351 + 2 * i + 1] for i in r] for n, r in ((0, range(14, 21)), (1, range(21, 28)))}


def nave(vista, col, fila, lejos, giro, brillo):
    """Los siete sprites del rival: el brillo y hasta seis del cuerpo. giro, cuartos de vuelta entre las dos naves."""
    k = J[0x6073 + (0 if lejos else fila)] + (14 if giro & 1 else 0)
    fil, cols, medio, bx, by, luz, cuerpo = dibujo_nave(k, giro == 3)
    pie = fila + (0x27, 0x8F)[vista]
    ancho = 32 * cols
    x0 = col - (ancho - medio if giro == 3 else medio)
    o = []
    if giro:
        x, c = x_sprite(x0 + (ancho - 32 - bx if giro == 3 else bx), brillo)
        o.append(((pie - 32 - by) & 255, x, 1, c, luz))
    else:
        o.append(sprite_vacio())
    n = 1
    for f in range(fil):
        for q in range(cols):
            x = x0 + 32 * q
            if (q == 0 and x < -32) or (q == 1 and x >= 256):
                o.append(sprite_vacio())
            else:
                xx, c = x_sprite(x, COLOR_NAVE[vista][n])
                o.append(((pie - 32 - 32 * f) & 255, xx, 1, c, cuerpo[f][q]))
            n += 1
    return o + [sprite_vacio()] * (7 - len(o))


# ---------------------------------------------------------------- la pantalla entera
class Escena:
    """n1 y n2: (x, y, hacia donde mira), en 1/256 de casilla; bola: (x, y); puertas: X de los cuatro postes (Y=0: +X, -X; Y=55: +X, -X)."""

    def __init__(self, n1, n2, bola, puertas, de_quien=0, parpadeo=0, par=(0, 0), antes=(0, 0), centro=None):
        self.n, self.bola, self.puertas, self.de_quien = (n1, n2), bola, puertas, de_quien
        self.parpadeo, self.par, self.antes, self.centro = parpadeo, par, antes, centro

    def vista(self, v):
        """(48 lineas de 32 bytes, sprites 0 a 31 que tocan a esta vista, columnas: bola, rival, postes)."""
        yo, rival = self.n[v], self.n[1 - v]
        o = yo[2]
        lin = [bytes(32)] * 8 + suelo(*yo)
        sp = {}

        def ve(cx, cy, hunde=False):
            """Se mide como el juego: de la nave 1 a la cosa, y de la cosa a la nave 2."""
            l, d, lat = relacion(yo[0], yo[1], cx, cy) if v == 0 else relacion(cx, cy, yo[0], yo[1])
            p = proyecta(d, lat, hunde) if (l if v == 0 else l ^ 2) == o else None
            return p and p + (d >> 8 >= 8,)
        b, r = ve(*self.bola), ve(rival[0], rival[1], True)
        tapa = False
        y = (24, 128)[v]
        if b:
            col, fila, _ = b
            k = J[0x60A3 + fila]
            if k >= 8:
                k ^= self.par[v]
            x, c = x_sprite(col - 16, (0x0A, 0x0D, 0x09)[self.de_quien])
            tapa = self.antes[v] < fila
            sp[(12 if tapa else 28) + v] = (y, x, 1, c, J[0x7496 + 32 * k:0x7496 + 32 * k + 32])
        primera = 4 + 4 * v
        limite = (0x4F, 0xB7)[v]
        cuantas = 4
        if r:
            col, fila, lejos = r
            if lejos:
                limite, cuantas = limite - 40, 3 if tapa else 4
            lleva = self.de_quien == 2 - v
            brillo = ((6, 8), (13, 6))[v][self.parpadeo] if lleva else 1
            for i, q in enumerate(nave(v, col, fila, lejos, (rival[2] - o) & 3, brillo)):
                sp[14 + 7 * v + i] = q
        for i in range(cuantas):
            sp[primera + i] = (limite, 0, 1, 14, bytes(32))
        if o & 1:
            y0 = yo[1] >> 8 < 0x1B
        else:
            y0 = o == 2
        postes = [ve(px, 0x0010 if y0 else 0x36F0) for px in (self.puertas[:2] if y0 else self.puertas[2:])]
        for p in postes:
            if p:
                barra(lin, p[0], p[1])
        return lin, sp, (b, r, postes)

    def indices(self, cielo=(0xF4, 0xF4), suelo_=(0xF2, 0xF2), borde=(0xF5, 0xF5)):
        """La pantalla: 256 x 192 colores. cielo y suelo_, los bytes de color de cada vista (cambian con las luces del gol)."""
        o = bytearray([1]) * (256 * 192)
        sprites = {i: (0xE7, 0, 1, 14, bytes(32)) for i in range(4)}
        for v in (0, 1):
            y0 = 8 + 104 * v
            lin, sp, _ = self.vista(v)
            sprites.update(sp)
            for y in range(24):
                o[(y0 + y) * 256:(y0 + y + 1) * 256] = bytes([cielo[v] & 15]) * 256
            for y, l in enumerate(lin):
                c = (cielo[v] if y < 6 else borde[v]) if y < 8 else suelo_[v]
                pinta_linea(o, y0 + 24 + y, l, c >> 4, c & 15)
        if self.centro:
            for y in range(16):
                o[(88 + y) * 256:(89 + y) * 256] = self.centro[y * 256:(y + 1) * 256]
        pon_sprites(o, [sprites.get(i, sprite_vacio()) for i in range(32)])
        return bytes(o)


def pinta_linea(o, y, bytes_, alto, bajo):
    for i, v in enumerate(bytes_):
        for b in range(8):
            o[y * 256 + 8 * i + b] = alto if v >> (7 - b) & 1 else bajo


def pon_sprites(o, lista, solo=None):
    """Los sprites como el TMS9918: 16 x 16 al doble, cuatro por linea, el de menor numero encima."""
    for y in range(192):
        n, puesto = 0, set()
        for i, (sy, sx, _p, c, dib) in enumerate(lista):
            f = (y - sy - 1) & 255
            if f >= 32:
                continue
            n += 1
            if n > 4:
                break
            if dib is None:
                continue
            f >>= 1
            bits = dib[f] << 8 | dib[16 + f]
            x0 = sx - (32 if c & 0x80 else 0)
            for k in range(16):
                if bits >> (15 - k) & 1:
                    for x in (x0 + 2 * k, x0 + 2 * k + 1):
                        if 0 <= x < 256 and x not in puesto:
                            puesto.add(x)
                            if c & 15:
                                o[y * 256 + x] = c & 15


# ---------------------------------------------------------------- las dos filas del centro
class Centro:
    """Las filas de letras 11 y 12: patrones y colores."""

    def __init__(self):
        self.pat = [[bytes(8)] * 32 for _ in range(2)]
        self.col = [[0xA1] * 32 for _ in range(2)]
        for f in range(2):
            for c in range(11):
                self.col[f][c], self.col[f][21 + c] = 0xD1, 0x91

    def texto(self, a, n=64, col=0, fila=0):
        for i in range(n):
            c = J[a + i]
            self.pat[fila + (col + i) // 32][(col + i) % 32] = J[0x051B + 8 * (c - 32):0x0523 + 8 * (c - 32)]
        return self

    def cifra(self, k, col):
        """0x130B: el dibujo k (0 a 9, 10 dos puntos, 11 punto, 12 hueco)."""
        for c in range(2):
            v = b"".join(bytes([J[0x03B9 + 10 * k + c + 2 * i]] * 2) + b"\0" for i in range(5)) + b"\0"
            for f in range(2):
                self.pat[f][col + c] = v[8 * f:8 * f + 8]
        return self

    def reloj(self, minutos, decenas, segundos, decimas):
        for k, c in ((10, 12), (11, 18), (minutos, 11), (decenas, 14), (segundos, 16), (decimas, 19)):   # en este orden: se pisan
            self.cifra(k, c)
        return self

    def punto(self, n, dibujo):
        c = J[0x1656 + n]
        for f in range(2):
            for i in range(2):
                self.pat[f][c + i] = J[dibujo + 16 * f + i:dibujo + 16 * f + i + 16:2]
        return self

    def marcador(self, p1, p2):
        for n in range(10):
            self.punto(n, 0x043B)
        for n in range(1, p1 + 1):
            self.punto(n - 1, 0x045B)
        for n in range(1, p2 + 1):
            self.punto(10 - n, 0x047B)
        return self

    def prorroga(self):
        for f in range(2):
            for c in range(6):
                self.pat[f][13 + c] = bytes(J[0x04BB + 48 * f + 6 * i + c] for i in range(8))
        return self

    def logotipo(self):
        def dobla(v):
            return sum(3 << 2 * b for b in range(4) if v >> b & 1)
        for f in range(2):
            for k in range(10):
                q = J[0x2247 + 4 * f + 8 * k:0x224B + 4 * f + 8 * k]
                izq, der = [dobla(v >> 4) for v in q], [dobla(v & 15) for v in q]
                self.pat[f][6 + 2 * k] = bytes(x for v in izq for x in (v, v))
                self.pat[f][7 + 2 * k] = bytes(x for v in der for x in (v, v))
        return self

    def colores(self, c):
        self.col = [[c] * 32 for _ in range(2)]
        return self

    def indices(self):
        o = bytearray(256 * 16)
        for f in range(2):
            for c in range(32):
                a, b = self.col[f][c] >> 4, self.col[f][c] & 15
                for y in range(8):
                    for x in range(8):
                        o[(8 * f + y) * 256 + 8 * c + x] = (a if self.pat[f][c][y] >> (7 - x) & 1 else b) or 1
        return bytes(o)


def portada():
    """La pantalla de carga: 768 letras con su patron y sus colores."""
    o = bytearray(256 * 192)
    for t in range(768):
        for y in range(8):
            p, c = F.PORTADA[0x79 + 8 * t + y], F.PORTADA[0x1879 + 8 * t + y]
            for x in range(8):
                o[(t // 32 * 8 + y) * 256 + t % 32 * 8 + x] = (c >> 4 if p >> (7 - x) & 1 else c & 15) or 1
    return bytes(o)


def imagen(indices, ancho=256):
    import vdp
    from PIL import Image
    im = Image.frombytes("P", (ancho, len(indices) // ancho), bytes(indices))
    im.putpalette([v for c in vdp.PALETA for v in c] + [0] * (768 - 48))
    return im
