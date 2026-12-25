#!/usr/bin/env python3
"""Las laminas de la web, dibujadas desde la ROM con tools/pinta.py: ninguna es una captura.   Uso: imagenes.py [carpeta] [nombre...]"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pinta as P  # noqa: E402
import rotulos as R  # noqa: E402
import vdp  # noqa: E402
from formatos import JUEGO as J  # noqa: E402
from PIL import Image, ImageDraw  # noqa: E402

C = 256                                                                # una casilla
MITAD = (10 * C + 128 + 0x140, 10 * C + 128 - 0x140) * 2               # las dos porterias centradas y sin estrechar
PAL = vdp.PALETA
NEGRO = PAL[1]


def cas(x):
    return int(round(x * 256))


def escena(n1, n2, bola, puertas=MITAD, **k):
    return P.Escena((cas(n1[0]), cas(n1[1]), n1[2]), (cas(n2[0]), cas(n2[1]), n2[2]), (cas(bola[0]), cas(bola[1])), puertas, **k)


def puertas_de(goles, centro=10.5):
    a = F.MEDIA_PORTERIA[goles]
    return (cas(centro) + a, cas(centro) - a) * 2


LEJOS = (10.5, 99, 0)
FUERA = (0, 99)


def media(e, v, escala=3, desde=0, hasta=72):
    """Una de las dos vistas, sola: de la linea 8 (o 112) a la 79 (o 183)."""
    o = e.indices()
    y = 8 + 104 * v
    return R.a_rgb(o[(y + desde) * 256:(y + hasta) * 256], 256, escala)


# ---------------------------------------------------------------- pantallas
def portada(i):
    return R.a_rgb(P.portada(), 256, 2)


def inicio(centro):
    return R.a_rgb(P.Escena((0x0A80, 0x0DC0, 0), (0x0A80, 0x2940, 2), (0, 0x1B80), MITAD, centro=centro).indices(), 256, 2)


def titulo(i):
    return inicio(P.Centro().logotipo().colores(0xB1).indices())


PAGINAS = [("logotipo", None, "Logotipo", "Logo"), ("copyright", 0x2297, "Copyright", "Copyright"), ("adaptacion", 0x22D7, "Adaptación", "Conversion"),
           ("moya_1", 0x2317, "Tras teclear MOYA", "After typing MOYA"), ("moya_2", 0x2357, "Tras teclear MOYA", "After typing MOYA"), ("moya_3", 0x2397, "Tras teclear MOYA", "After typing MOYA")]


def paginas(i):
    L = R.Lamina(800, 6 * 56 + 16, i)
    for k, (_, a, es, en) in enumerate(PAGINAS):
        c = P.Centro()
        (c.texto(a) if a else c.logotipo())
        L.pega(R.a_rgb(c.colores(0xF1).indices(), 256, 2), (16, 16 + 56 * k))
        L.t((545, 24 + 56 * k), es, en)
    return L


def opciones(i):
    c = P.Centro()
    c.texto(0x15FD, 8, 1).texto(0x15FD + 80, 8, 23, 1).reloj(3, 0, 0, 0)
    return inicio(c.indices())


def marcador(i):
    L = R.Lamina(780, 250, i)
    for k, (a, b, es, en) in enumerate(((0, 0, "Al empezar: diez puntos vacíos y el reloj", "At the start: ten empty dots and the clock"),
                                       (4, 3, "4 a 3: cada nave llena desde su lado", "4 to 3: each craft fills from its own side"),
                                       (7, 3, "7 a 3: no quedan huecos; el siguiente gol le quita puntos al otro", "7 to 3: no dots left; the next goal takes points from the rival"))):
        L.pega(R.a_rgb(P.Centro().marcador(a, b).reloj(*((3, 0, 0, 0), (1, 2, 5, 8), (0, 4, 0, 1))[k]).indices(), 256, 2), (16, 34 + 60 * k))
        L.t((16, 14 + 60 * k), es, en, 14, R.FLOJO)
    L.pega(R.a_rgb(P.Centro().marcador(5, 5).prorroga().indices(), 256, 2), (16, 214))
    L.t((545, 222), "Empate: prórroga", "Tie: overtime")
    return L


def letras(i):
    o = bytearray([1]) * (16 * 9 * 6 * 9)
    w = 16 * 9
    for n in range(96):
        for y in range(8):
            for x in range(8):
                if J[0x051B + 8 * n + y] >> (7 - x) & 1:
                    o[(n // 16 * 9 + y) * w + n % 16 * 9 + x] = 15
    return R.a_rgb(o, w, 4)


def cifras(i):
    L = R.Lamina(13 * 52 + 16, 110, i)
    for k in range(13):
        c = P.Centro().cifra(k, 0).indices()
        L.pega(R.a_rgb(b"".join(c[y * 256:y * 256 + 16] for y in range(16)), 16, 2), (16 + 52 * k, 16))
        L.t((32 + 52 * k, 58), "0123456789:. "[k] if k < 12 else "hueco", "0123456789:. "[k] if k < 12 else "blank", 13, R.FLOJO, "ma")
    return L


def puntos(i):
    L = R.Lamina(520, 120, i)
    for k, (a, col, es, en) in enumerate(((0x043B, 0xA1, "vacío", "empty"), (0x045B, 0xD1, "nave 1", "craft 1"), (0x047B, 0x91, "nave 2", "craft 2"), (0x049B, 0xF1, "sin uso", "unused"))):
        c = P.Centro().colores(col).punto(0, a)
        x = J[0x1656] * 8
        q = c.indices()
        L.pega(R.a_rgb(b"".join(q[y * 256 + x:y * 256 + x + 16] for y in range(16)), 16, 4), (24 + 124 * k, 14))
        L.t((56 + 124 * k, 88), es, en, 14, R.FLOJO, "ma")
    return L


# ---------------------------------------------------------------- sprites
def une(lista, ancho, alto, fondo=2):
    o = bytearray([fondo]) * (256 * 192)
    # cada dibujo por separado: aqui no hay limite de cuatro por linea
    for s in reversed(lista):
        if s[4]:
            P.pon_sprites(o, [s])
    return b"".join(o[y * 256:y * 256 + ancho] for y in range(alto))


def nave_sola(k, vista, giro, brillo=1, fondo=2):
    """El dibujo de tamano k entero, en 64 x 96 puntos de pantalla."""
    fil, cols, medio, bx, by, luz, cuerpo = P.dibujo_nave(k + (14 if giro & 1 else 0), giro == 3)
    col = P.COLOR_NAVE[vista]
    o = []
    if giro:
        x = 32 * cols - 32 - bx if giro == 3 else bx
        o.append(((95 - 31 - by - 1) & 255, x, 1, brillo, luz))
    for f in range(fil):
        for q in range(cols):
            o.append(((95 - 32 * (f + 1)) & 255, 32 * q, 1, col[1 + f * cols + q], cuerpo[f][q]))
    return R.a_rgb(une(o, 64, 96, fondo), 64, 2)


def naves(giro, vista, es, en):
    def f(i):
        L = R.Lamina(7 * 140 + 16, 2 * 232 + 40, i)
        L.t((16, 10), es, en, 16)
        for k in range(14):
            x, y = 16 + 140 * (k % 7), 40 + 232 * (k // 7)
            L.pega(nave_sola(k, vista, giro), (x, y))
            filas = [r for r in range(48) if J[0x6073 + r] == k]
            L.t((x + 64, y + 196), "%d" % k, None, 14, R.TINTA, "ma")
            L.t((x + 64, y + 212), ("línea %d a %d" if i == "es" else "line %d to %d") % (min(filas), max(filas)) if filas else ("sin fila propia" if i == "es" else "no row of its own"), None, 11, R.FLOJO, "ma")
        return L
    return f


def naves_giros(i):
    L = R.Lamina(4 * 150 + 90, 2 * 226 + 20, i)
    for v in (0, 1):
        for g, (es, en) in enumerate((("por detrás", "from behind"), ("de costado", "side on"), ("de frente", "head on"), ("el otro costado", "the other side"))):
            x, y = 90 + 150 * g, 14 + 226 * v
            L.pega(nave_sola(0, v, g, (13, 9)[v] if False else 1), (x, y))
            L.t((x + 64, y + 198), es, en, 13, R.FLOJO, "ma")
        L.t((12, 100 + 226 * v), "nave 2" if v == 0 else "nave 1", "craft 2" if v == 0 else "craft 1", 15)
    return L


def bolas(i):
    L = R.Lamina(14 * 72 + 110, 3 * 80 + 40, i)
    for f, (c, es, en) in enumerate(((10, "suelta", "loose"), (13, "nave 1", "craft 1"), (9, "nave 2", "craft 2"))):
        L.t((12, 40 + 80 * f), es, en)
        for k in range(14):
            o = bytearray([2]) * (256 * 192)
            P.pon_sprites(o, [(255, 0, 1, c, J[0x7496 + 32 * k:0x74B6 + 32 * k])])
            L.pega(R.a_rgb(b"".join(o[y * 256:y * 256 + 32] for y in range(32)), 32, 2), (96 + 72 * k, 12 + 80 * f))
    for k in range(14):
        L.t((128 + 72 * k, 252), str(k), None, 13, R.FLOJO, "ma")
    L.t((12, 252), "0, la más lejana", "0, the farthest", 13, R.FLOJO)
    return L


# ---------------------------------------------------------------- el campo desde arriba
def campo(i):
    e = 16
    x0, y0 = 60, 60
    L = R.Lamina(x0 + 55 * e + 60, y0 + 21 * e + 150, i)
    d = L.d
    for a in range(55):
        for b in range(21):
            d.rectangle((x0 + a * e, y0 + b * e, x0 + a * e + e - 1, y0 + b * e + e - 1), fill=PAL[2] if (a + b) & 1 else PAL[15])
    for a, c, es, en in ((39, (255, 210, 90), "3 puntos", "3 points"), (52, (255, 150, 60), "2", "2")):
        d.line((x0 + a * e, y0 - 8, x0 + a * e, y0 + 21 * e + 8), fill=c, width=3)
    yz = y0 + 21 * e + 12
    for a, b, t in ((0, 39, 3), (39, 52, 2), (52, 55, 1)):
        d.line((x0 + a * e + 2, yz, x0 + b * e - 2, yz), fill=R.REALCE, width=3)
        L.t((x0 + (a + b) * e // 2, yz + 6), str(t), None, 20, R.REALCE, "ma")
    L.t((x0, yz + 34), "Puntos de la nave 1 según dónde esté cuando la bola entra por la derecha: 3 con Y menor que 39, 2 hasta 52, 1 desde ahí.",
        "Points for craft 1 by where it is when the ball goes in on the right: 3 below Y=39, 2 up to 52, 1 beyond.", 15)
    L.t((x0, yz + 56), "Para la nave 2 es lo mismo del revés: 3 con Y de 16 en adelante, 2 de 3 a 16, 1 con menos de 3.",
        "Craft 2 mirrors it: 3 from Y=16 up, 2 from 3 to 16, 1 below 3.", 15)
    L.t((x0, yz + 78), "La medida es la casilla: 55 de largo (Y) por 21 de ancho (X).", "Measured in squares: 55 long (Y) by 21 wide (X).", 15, R.FLOJO)
    for lado in (0, 55):
        x = x0 + lado * e
        d.line((x, y0 + int((10.5 - 1.25) * e), x, y0 + int((10.5 + 1.25) * e)), fill=(255, 60, 60), width=7)
    L.t((x0 - 6, y0 - 44), "Portería que ataca la nave 2", "Goal craft 2 shoots at", 14, (255, 130, 130))
    L.t((x0 + 55 * e + 6, y0 - 44), "Portería que ataca la nave 1", "Goal craft 1 shoots at", 14, (255, 130, 130), "ra")

    def ficha(px, py, c, r=9):
        cx, cy = x0 + py * e, y0 + px * e
        d.ellipse((cx - r, cy - r, cx + r, cy + r), fill=c, outline=(0, 0, 0), width=2)
        return cx, cy
    ficha(10.5, 13.75, PAL[13])
    ficha(10.5, 41.25, PAL[9])
    a = ficha(0.2, 27.5, PAL[10], 6)
    b = ficha(20.8, 27.5, PAL[10], 6)
    L.flecha((a[0], a[1] + 10), (a[0], a[1] + 60), (0, 0, 0))
    L.flecha((b[0], b[1] - 10), (b[0], b[1] - 60), (0, 0, 0))
    L.t((x0 + 13.75 * e, y0 - 22), "nave 1", "craft 1", 14, PAL[13], "ma")
    L.t((x0 + 41.25 * e, y0 - 22), "nave 2", "craft 2", 14, PAL[9], "ma")
    L.t((x0 + 27.5 * e, y0 - 22), "la bola, por un lado u otro al azar", "the ball, from either side at random", 14, PAL[10], "ma")
    return L


def porterias(i):
    L = R.Lamina(4 * 262 + 14, 2 * 190 + 20, i)
    for g in range(8):
        e = escena((10.5, 51, 0), LEJOS, (0, 0), puertas_de(g))
        x, y = 12 + 262 * (g % 4), 12 + 190 * (g // 4)
        L.pega(R.a_rgb(e.indices()[8 * 256:80 * 256], 256, 1).resize((256, 144), Image.NEAREST), (x, y))
        w = 2 * F.MEDIA_PORTERIA[g] / 256
        n = ("%.3f" % w).rstrip("0").rstrip(".")
        L.t((x + 128, y + 150), ("con %d goles: %s casillas" % (g, n.replace(".", ","))) if g != 1 else "con 1 gol: %s casillas" % n.replace(".", ","), "%d goal%s: %s squares" % (g, "" if g == 1 else "s", n), 14, R.TINTA, "ma")
    return L


# ---------------------------------------------------------------- la perspectiva
def bandas(i):
    """De la tabla a la pantalla: 20 tiras, cada una ampliada, y la vista que sale."""
    x, y = cas(10.3), cas(20.6)
    lin = P.suelo(x, y, 0)
    L = R.Lamina(1060, 20 * 22 + 150, i)
    L.t((16, 10), "20 tiras ya dibujadas en la ROM, una por cada dos líneas de pantalla (0x82A6 a 0xBB99; aquí, la primera de sus cuatro copias)",
        "20 strips already drawn in the ROM, one per two screen lines (0x82A6 to 0xBB99; here, the first of four copies)", 16)
    for k in range(20):
        yy = 40 + 22 * k
        n = P.PASOS[k]
        q = bytearray()
        for v in J[P.BASES[k]:P.BASES[k] + n]:
            q += bytes(15 if v >> (7 - b) & 1 else 2 for b in range(8))
        L.pega(R.a_rgb(bytes(q) * 6, 8 * n, 1), (60, yy), False)
        L.t((16, yy - 1), "%2d" % k, None, 13, R.FLOJO)
        # el trozo que se copia
        lado, casilla = x & 255, x >> 8
        a = 7 if not casilla & 1 else 8
        fase = 0x80 + (5 + 2 * k) * 3 * (~(lado ^ J[0x44EB]) & 255) >> 8
        s = P.s16(F.W(0x7D56 + 68 * k + 2 * a)) + fase
        L.d.rectangle((60 + s, yy - 3, 60 + s + 255, yy + 8), outline=(255, 60, 60), width=2)
    yy = 40 + 22 * 20 + 6
    L.t((16, yy), "Marco rojo: los 256 puntos que se copian estando la nave en X = 10,3. Más cerca, casillas más anchas (de 16 a 130 puntos).",
        "Red frame: the 256 pixels copied when the craft is at X = 10.3. The closer, the wider the squares (16 to 130 pixels).", 14)
    b = bytearray()
    for l in lin:
        b += bytes(15 if v >> (7 - k) & 1 else 2 for v in l for k in range(8))
    L.pega(R.a_rgb(bytes(b), 256, 2), (16, yy + 24))
    L.t((545, yy + 40), "El suelo que sale: 40 líneas", "The resulting floor: 40 lines", 15)
    L.t((545, yy + 62), "Al cruzar una raya, las casillas cambian de color:", "At each line crossed, the squares swap colours:", 14, R.FLOJO)
    L.t((545, yy + 80), "la tira se copia en negativo (cpl, 0x4845)", "the strip is copied inverted (cpl, 0x4845)", 14, R.FLOJO)
    return L


def distancias(i):
    """Distancia a linea de pantalla, medida en la tabla de 0x7656."""
    L = R.Lamina(860, 420, i)
    d, x0, y0, ex, ey = L.d, 70, 60, 46, 6
    L.t((16, 12), "En qué línea del suelo se ve cada distancia (tabla de 0x7656)", "Which floor line each distance falls on (table at 0x7656)", 16)
    d.rectangle((x0, y0, x0 + 16 * ex, y0 + 49 * ey), outline=(90, 90, 105))
    d.rectangle((x0 + 8 * ex, y0, x0 + 16 * ex, y0 + 49 * ey), fill=(34, 34, 48))
    d.line((x0, y0 + 40 * ey, x0 + 16 * ex, y0 + 40 * ey), fill=(90, 90, 105))
    ant = None
    for k in range(256, 2048, 4):
        p = (x0 + k / 256 * ex, y0 + (J[0x7556 + k] >> 2) * ey)
        if ant:
            d.line((ant, p), fill=R.REALCE, width=3)
        ant = p
    ant = None
    for k in range(2048, 4096, 8):
        p = (x0 + k / 256 * ex, y0 + ((k - 0x800) * 7 >> 11) * ey)
        if ant:
            d.line((ant, p), fill=PAL[9], width=3)
        ant = p
    d.line((x0 + 8 * ex, y0, x0 + 16 * ex, y0), fill=PAL[10], width=3)
    for k in range(0, 17, 2):
        L.t((x0 + k * ex, y0 + 49 * ey + 6), str(k), None, 13, R.FLOJO, "ma")
    for k in (0, 10, 20, 30, 40, 49):
        L.t((x0 - 8, y0 + k * ey), str(k), None, 13, R.FLOJO, "rm")
    L.t((x0 + 8 * ex, y0 + 49 * ey + 24), "casillas de distancia", "distance in squares", 14, R.FLOJO, "ma")
    L.t((x0 + 3.2 * ex, y0 + 19 * ey), "delante del horizonte", "this side of the horizon", 14, R.REALCE)
    L.t((x0 + 8.3 * ex, y0 + 9 * ey), "detrás: la nave rival se hunde de 0 a 7 líneas;", "beyond it: the rival sinks 0 to 7 lines;", 14, PAL[9])
    L.t((x0 + 8.3 * ex, y0 + 12 * ey), "la bola y los postes se quedan en la línea 0", "the ball and posts stay on line 0", 14, PAL[10])
    L.t((x0 + 8.3 * ex, y0 + 41 * ey), "más abajo de 40 ya no hay suelo", "below 40 there is no floor", 13, R.FLOJO)
    return L


def horizonte(i):
    ds = (1.5, 3, 5, 7.5, 9, 11, 13, 15.5)
    L = R.Lamina(4 * 262 + 14, 2 * 172 + 20, i)
    for n, q in enumerate(ds):
        e = escena((10.5, 15, 0), (10.0, 15 + q, 2), (11.4, 15 + q))
        x, y = 12 + 262 * (n % 4), 12 + 172 * (n // 4)
        L.pega(R.a_rgb(e.indices()[8 * 256:80 * 256], 256, 1).resize((256, 144), Image.NEAREST), (x, y))
        L.t((x + 128, y + 148), "a %s casillas" % str(q).replace(".", ","), "%s squares away" % q, 14, R.TINTA, "ma")
    return L


def tapaderas(i):
    """La misma escena con el limite de cuatro sprites por linea y sin el."""
    L = R.Lamina(2 * 524 + 14, 460, i)
    e = escena((10.5, 15, 0), (10.45, 16.07, 2), FUERA)
    sp = {k: (0xE7, 0, 1, 14, bytes(32)) for k in range(4)}
    for v in (0, 1):
        sp.update(e.vista(v)[1])
    base = P.Escena(e.n[0], (e.n[1][0], 99 * C, 2), e.bola, e.puertas, centro=P.Centro().marcador(0, 0).reloj(2, 5, 8, 0).indices())
    for q in (0, 1):
        o = bytearray(base.indices())
        if q == 0:
            for k in sorted((k for k in sp if sp[k][3] & 15 != 14), reverse=True):
                P.pon_sprites(o, [sp[k]])
        else:
            P.pon_sprites(o, [sp.get(k, P.sprite_vacio()) for k in range(32)])
        im = R.a_rgb(o, 256, 2)
        d = ImageDraw.Draw(im)
        if q:
            for y0, y1 in ((0, 8), (80, 112)):
                d.rectangle((0, 2 * y0, 63, 2 * y1 - 1), outline=(255, 60, 60), width=2)
        L.pega(im, (12 + 524 * q, 40))
    L.t((12, 12), "Sin tapaderas: la nave se saldría de su media pantalla", "Without covers: the craft would spill out of its half", 16)
    L.t((536, 12), "Con tapaderas (marcos rojos): cuatro sprites vacíos por línea", "With covers (red frames): four blank sprites per line", 16)
    L.t((12, 430), "El TMS9918 solo pinta cuatro sprites en cada línea. Los cuatro vacíos van delante en la lista, y la nave ya no cabe ahí.",
        "The TMS9918 only draws four sprites on each line. The four blank ones come first in the list, so there is no room for the craft.", 15, R.FLOJO)
    return L


def giros(i):
    L = R.Lamina(2 * 524 + 14, 2 * 176 + 14, i)
    for o in range(4):
        e = escena((3.4, 48.5, o), LEJOS, FUERA)
        x, y = 12 + 524 * (o % 2), 12 + 176 * (o // 2)
        L.pega(R.a_rgb(e.indices()[8 * 256:80 * 256], 256, 2), (x, y))
        L.t((x + 256, y + 147), ("mirando a Y = 55", "mirando a X = 21", "mirando a Y = 0", "mirando a X = 0")[o], ("facing Y = 55", "facing X = 21", "facing Y = 0", "facing X = 0")[o], 15, R.TINTA, "ma")
    return L


# ---------------------------------------------------------------- los droides
ALCANCE = [(n >> 4) + 4 + (n >> 3 & 1) for n in F.NIVELES]


def droides(i):
    L = R.Lamina(880, 9 * 38 + 92, i)
    L.t((110, 12), "De cada 100 cuadros, cuántos piensa", "Frames out of 100 in which it thinks", 15)
    L.t((500, 12), "Desde cuántas casillas de la portería tira", "How many squares from the goal it shoots", 15)
    for k, n in enumerate(F.NIVELES):
        y = 44 + 38 * k
        p = n / 256
        L.t((16, y + 4), "Droid %d" % (k + 1), None, 16)
        L.d.rectangle((110, y, 110 + int(300 * p), y + 24), fill=PAL[13])
        L.t((118 + int(300 * p), y + 4), "%d" % round(100 * p), None, 15)
        L.d.rectangle((500, y, 500 + 15 * ALCANCE[k], y + 24), fill=PAL[9])
        L.t((508 + 15 * ALCANCE[k], y + 4), str(ALCANCE[k]), None, 15)
    L.t((16, 44 + 38 * 9 + 8), "Las dos cosas salen del mismo número (0x2627): ", "Both come from the same number (0x2627): ", 14, R.FLOJO)
    L.t((16, 44 + 38 * 9 + 26), " ".join("%02X" % n for n in F.NIVELES), None, 14, R.FLOJO)
    return L


def droide_apunta(i):
    e = escena((9.6, 44, 0), (12.4, 49.5, 2), (9.75, 45.15), (0, 0) + puertas_de(1, 10.4)[:2], de_quien=1)
    _, _, (b, r, postes) = e.vista(0)
    L = R.Lamina(3 * 256 + 24, 3 * 72 + 150, i)
    L.pega(media(e, 0, 3), (12, 40))
    L.t((12, 12), "Lo que mira un droide para tirar: cuatro columnas de su pantalla", "What a droid looks at to shoot: four columns of its own screen", 16)
    cols = [(b[0], PAL[13], "bola", "ball"), (r[0], PAL[9], "rival", "rival")]
    cs = sorted(p[0] for p in postes)
    cols += [(cs[0], (255, 255, 255), "poste", "post"), (cs[1], (255, 255, 255), "poste", "post")]
    for n, (x, c, es, en) in enumerate(cols):
        L.d.line((12 + 3 * x, 40, 12 + 3 * x, 262), fill=c, width=2)
        L.t((12 + 3 * x, 264 + (n in (1, 2, 3)) * 16), es, en, 14, c, "ma")
    L.t((12, 304), "Dispara si la bola queda entre los dos postes y el rival está a más de 24 puntos de ella (0x259D-0x25BC),",
        "It fires if the ball is between the posts and the rival is more than 24 pixels from it (0x259D-0x25BC),", 15)
    L.t((12, 324), "y si la portería está dentro de su alcance.", "and if the goal is within its range.", 15)
    return L


def gobierno(i):
    """Los tres estados de la bola respecto a una nave."""
    L = R.Lamina(3 * 340 + 20, 250, i)
    casos = ((escena((10.5, 20, 0), LEJOS, (10.9, 23)), "1: suelta", "1: loose", "amarilla", "yellow"),
             (escena((10.5, 20, 0), LEJOS, (10.5, 21.13), de_quien=1), "0: sujeta, a 1,125 casillas", "0: held, 1.125 squares ahead", "del color de quien la lleva", "in its holder's colour"),
             (escena((10.5, 20, 0), LEJOS, (10.5, 21.9)), "FF: empujada, hasta las 2 casillas", "FF: pushed, until 2 squares away", "otra vez amarilla", "yellow again"))
    for k, (e, es, en, e2, n2) in enumerate(casos):
        L.pega(R.a_rgb(e.indices()[8 * 256:80 * 256], 256, 1).resize((324, 182), Image.NEAREST), (12 + 340 * k, 12))
        L.t((174 + 340 * k, 202), es, en, 15, R.TINTA, "ma")
        L.t((174 + 340 * k, 222), e2, n2, 14, R.FLOJO, "ma")
    return L


def colores_de_gol(i):
    """Las luces del gol: el suelo y el cielo de quien marca cambian de color."""
    L = R.Lamina(2 * 262 + 14, 2 * 172 + 14, i)
    for v in (0, 1):
        for q in (0, 1):
            cielo = [0xF4, 0xF4]
            suelo = [0xF2, 0xF2]
            cielo[v] = ((0xD6, 0xDD), (0x89, 0x88))[v][q]
            suelo[v] = (0xD6, 0x89)[v]
            e = escena((10.5, 44, 0), (10.5, 12, 2), FUERA)
            o = e.indices(cielo, suelo, tuple(cielo[k] if k == v else 0xF5 for k in (0, 1)))
            y = 8 + 104 * v
            x0, y0 = 12 + 262 * q, 12 + 172 * v
            L.pega(R.a_rgb(o[y * 256:(y + 72) * 256], 256, 1).resize((256, 144), Image.NEAREST), (x0, y0))
            L.t((x0 + 128, y0 + 148), "gol de la nave %d, luz %d" % (v + 1, q + 1), "craft %d scores, light %d" % (v + 1, q + 1), 14, R.TINTA, "ma")
    return L


LAMINAS = {"pantalla_de_carga": portada, "titulo": titulo, "paginas_del_titulo": paginas, "opciones": opciones, "marcador": marcador, "letras": letras, "cifras": cifras,
           "puntos_del_marcador": puntos, "nave_de_frente": naves(2, 0, "La nave 2 de frente: 14 tamaños", "Craft 2 head on: 14 sizes"),
           "nave_de_costado": naves(1, 1, "La nave 1 de costado: 14 tamaños", "Craft 1 side on: 14 sizes"), "naves_giros": naves_giros, "bola": bolas,
           "campo": campo, "porterias": porterias, "tiras_del_suelo": bandas, "distancia_a_linea": distancias, "tras_el_horizonte": horizonte, "tapaderas": tapaderas,
           "cuatro_giros": giros, "droides": droides, "droide_apunta": droide_apunta, "estados_de_la_bola": gobierno, "luces_del_gol": colores_de_gol}

if __name__ == "__main__":
    sale = sys.argv[1] if len(sys.argv) > 1 else "work/web"
    os.makedirs(sale, exist_ok=True)
    for n in sys.argv[2:] or LAMINAS:
        R.guarda(LAMINAS[n], n, sale)
