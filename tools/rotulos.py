#!/usr/bin/env python3
"""Dibujo con rotulos en dos idiomas: cada lamina es una funcion que recibe el idioma; se guarda nombre.png en espanol y nombre_en.png en
ingles y, si pasa de 900 puntos de ancho, tambien nombre_peq.png y nombre_en_peq.png a la mitad."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import vdp  # noqa: E402
from PIL import Image, ImageDraw, ImageFont  # noqa: E402

FONDO, TINTA, FLOJO, REALCE = (24, 24, 32), (235, 235, 235), (150, 150, 165), (255, 210, 90)
FUENTE = r"C:\Windows\Fonts\arial.ttf"


def fuente(n):
    return ImageFont.truetype(FUENTE, n)


def a_rgb(indices, ancho=256, escala=1):
    im = Image.frombytes("P", (ancho, len(indices) // ancho), bytes(indices))
    im.putpalette([v for c in vdp.PALETA for v in c] + [0] * (768 - 48))
    return im.convert("RGB").resize((im.width * escala, im.height * escala), Image.NEAREST)


class Lamina:
    def __init__(self, ancho, alto, idioma):
        self.im = Image.new("RGB", (ancho, alto), FONDO)
        self.d = ImageDraw.Draw(self.im)
        self.i = idioma

    def t(self, xy, es, en=None, n=15, color=TINTA, ancla="la"):
        self.d.text(xy, es if self.i == "es" or en is None else en, font=fuente(n), fill=color, anchor=ancla)

    def pega(self, im, xy, marco=True):
        self.im.paste(im, xy)
        if marco:
            self.d.rectangle((xy[0] - 1, xy[1] - 1, xy[0] + im.width, xy[1] + im.height), outline=(90, 90, 105))

    def flecha(self, a, b, color=REALCE, g=2):
        import math
        self.d.line((a, b), fill=color, width=g)
        w = math.atan2(b[1] - a[1], b[0] - a[0])
        for s in (2.6, -2.6):
            self.d.line((b, (b[0] + 9 * math.cos(w + s), b[1] + 9 * math.sin(w + s))), fill=color, width=g)


def guarda(funcion, nombre, sale):
    """funcion(idioma) -> Lamina o Image."""
    for i, suf in (("es", ""), ("en", "_en")):
        x = funcion(i)
        im = x.im if isinstance(x, Lamina) else x
        im.save(os.path.join(sale, nombre + suf + ".png"), optimize=True)
        if im.width > 900:
            im.resize((im.width // 2, im.height // 2), Image.BOX).save(os.path.join(sale, nombre + suf + "_peq.png"), optimize=True)
    print(nombre, im.size, flush=True)
