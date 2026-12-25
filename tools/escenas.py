#!/usr/bin/env python3
"""Los GIF: el cartucho en marcha, con teclas, al ritmo del MSX (60 Hz). Una imagen por cada dibujo que acaba el juego (0x091B), con el tiempo
que estuvo en la pantalla.   Uso: escenas.py [carpeta] [nombre...]"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import jugador  # noqa: E402
import maquina as M  # noqa: E402
import partida  # noqa: E402
import vdp  # noqa: E402
from PIL import Image  # noqa: E402

PALETA = [v for c in vdp.PALETA for v in c]


class Camara:
    """Mira la maquina despues de cada paso y apunta la pantalla cuando el juego ha acabado un dibujo."""

    def __init__(self, m):
        self.m, self.fotos, self.activa = m, [], True
        self.antes = m.hasta

        def hasta(*dirs, tope=20000):
            """Lo mismo que Maquina.hasta, parandose tambien en cada dibujo acabado."""
            while True:
                r = self.antes(*(dirs + (0x091B,)), tope=tope)
                if r == 0x091B and self.activa:
                    self.fotos.append((m.reloj, m.indices()))
                if r != 0x091B or 0x091B in dirs:
                    return r
        m.hasta = hasta

    def gif(self, ruta, escala=2, desde=0, hasta=None, cola=1.0):
        fs = self.fotos[desde:hasta]
        o, t = [], []
        for k, (c, q) in enumerate(fs):
            if o and q == o[-1]:
                continue
            o.append(q)
            t.append((c - fs[0][0]) / 3579545)
        t.append((fs[-1][0] - fs[0][0]) / 3579545 + cola)
        cs = [round(100 * x) for x in t]
        ims = []
        for q in o:
            im = Image.frombytes("P", (256, 192), q)
            im.putpalette(PALETA + [0] * (768 - 48))
            ims.append(im.resize((256 * escala, 192 * escala), Image.NEAREST) if escala > 1 else im)
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(cs, cs[1:])], loop=0, disposal=1, optimize=False)
        print("%-28s %4d imagenes %6.1f s %8d bytes" % (os.path.basename(ruta), len(ims), t[-1], os.path.getsize(ruta)), flush=True)


def nueva(espera=0):
    m = M.Maquina()
    m.enciende()
    m.titulo()
    m.paso(espera + 1)
    return m


def titulo(s):
    m = nueva()
    c = Camara(m)
    m.paso(60 * 24)
    c.gif(s, 1)


def moya(s):
    m = nueva()
    m.paso(100)
    c = Camara(m)
    m.paso(30)
    for q in "moya":
        m.tecla(q)
        m.paso(12)
    m.paso(60 * 44)
    c.gif(s, 1)


def opciones(s):
    m = nueva()
    c = Camara(m)
    m.paso(40)
    for q in "dffddffd":
        m.tecla(q)
        m.paso(34)
    m.paso(60)
    c.gif(s, 1)


def demostracion(s):
    m = nueva(120)
    c = Camara(m)
    m.tecla("return")
    while not m.mem[M.ESTADO] & 0x80:
        m.paso()
    m.paso(60 * 14)
    c.gif(s, 1)


def trozo(n, a, b):
    """Los pasos a a b de un partido guardado."""
    p = partida.lee(n)
    m = partida.prepara(p)
    c = None
    for m, i in partida.repite(p, m):
        if i == a:
            c = Camara(m)
        if i == b:
            break
    return m, c


def gol(s):
    p = partida.lee(9)
    trozo(9, 0, p["goles"][0][0] + 330)[1].gif(s)


def gol_en_contra(s):
    n = next(g[0] for g in partida.lee(7)["goles"] if g[1] == 2)
    trozo(7, n - 260, n + 260)[1].gif(s)


def robo(s):
    """La nave 1 espera a que el droide 5 coja la bola, va a por el, se la quita de un empujon y la recoge."""
    j = jugador.Jugador(5, 0)
    m, b = j.m, j.m.mem
    c = Camara(m)
    n, fase = 0, 0
    while fase < 3 and n < 1500:
        r, t = (None, False) if fase == 0 else j.decide(1)
        j.da(r, t)
        if fase == 0 and b[0xC78B] == 0:
            fase, n0 = 1, len(c.fotos)
        elif fase == 1 and b[0xC78B] == 0 and b[0xC70D] == 0xFF:
            fase = 2
        elif fase == 2 and b[0xC70D] == 0:
            fase = 3
        elif not b[M.ESTADO] & 0x80:
            break
        n += 1
    print("robo: fase", fase, "pasos", n)
    m.nave((None, False))
    m.paso(40)
    c.gif(s, desde=max(0, n0 - 8))


def final(s):
    p = partida.lee(9)
    m = partida.prepara(p)
    n = len(p["ordenes"])
    c = None
    for m, i in partida.repite(p, m):
        if i == n - 150:
            c = Camara(m)
    m.pulsa()
    m.paso(300)
    c.gif(s)


def prorroga(s):
    """Nadie toca nada durante un minuto: 0 a 0. Luego la nave 1 marca y gana."""
    j = object.__new__(jugador.Jugador)
    j.m = m = nueva()
    m.empieza(0, 0, 1)
    b = m.mem
    while b[0x0113] or b[0x0112] or b[0x0111] > 2:
        m.paso()
    c = Camara(m)
    m.paso(330)
    n = 0
    while not b[M.ESTADO] & 8:
        c.activa = False                                               # las pruebas de tiro van en una copia
        r, t = j.decide(n) if b[M.ESTADO] & 0x80 else (None, False)
        c.activa = True
        j.da(r, t)
        n += 1
    m.pulsa()
    m.paso(200)
    c.gif(s, 1)


def pausa(s):
    m, _ = trozo(9, 0, 60)
    c = Camara(m)
    m.paso(30)
    m.tecla("h")
    m.paso(1)
    m.cuadros(1)
    c.gif(s, 1)


def fallo_del_marcador(s):
    """Droide 6 contra droide 6, sin tocar nada: un poste a una casilla se pinta encima de los puntos de la nave 1."""
    m = M.Maquina()
    m.enciende()
    m.titulo()
    m.cuadros(13)
    m.empieza(6, 6)
    b = m.mem
    c = Camara(m)
    while b[0xC719] <= 10:
        m.paso()
        c.fotos = c.fotos[-30:]
    while not b[M.ESTADO] & 0x30:
        m.paso()
    m.paso(420)
    print("puntos", b[0xC719], b[0xC797])
    c.gif(s)


def completo(n):
    def f(s):
        p = partida.lee(n)
        m = partida.prepara(p)
        c = Camara(m)
        for m, i in partida.repite(p, m):
            pass
        m.pulsa()
        m.paso(260)
        c.gif(s, 1)
    return f


ESCENAS = {"titulo": titulo, "moya": moya, "opciones": opciones, "demostracion": demostracion, "gol": gol, "gol_en_contra": gol_en_contra, "robo": robo, "final": final,
           "prorroga": prorroga, "fallo_del_marcador": fallo_del_marcador}
ESCENAS.update({"partido_droide_%d" % n: completo(n) for n in range(1, 10)})

if __name__ == "__main__":
    sale = sys.argv[1] if len(sys.argv) > 1 else "work/web"
    os.makedirs(sale, exist_ok=True)
    for n in sys.argv[2:] or ESCENAS:
        ESCENAS[n](os.path.join(sale, n + ".gif"))
