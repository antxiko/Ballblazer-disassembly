#!/usr/bin/env python3
"""Juega un partido entero con las teclas de la nave 1 (Q A Z X C) contra un droide. No toca la memoria del juego: la lee para decidir, y
para tirar prueba el disparo en una copia de la maquina (guarda y recupera). Lo que queda es una lista de ordenes, una por paso del juego,
que tools/partida.py repite desde el encendido.   Uso: jugador.py <droide 1-9> [cuadros de espera en el titulo]"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import maquina as M  # noqa: E402

DIAG = {(0, 1): 0, (1, 1): 1, (1, 0): 2, (1, -1): 3, (0, -1): 4, (-1, -1): 5, (-1, 0): 6, (-1, 1): 7}


class Jugador:
    def __init__(self, nivel, espera=0, minutos=3):
        self.m = m = M.Maquina()
        m.enciende()
        m.titulo()
        m.paso(espera + 1)
        m.empieza(0, nivel + 1, minutos)
        self.ordenes = []
        self.goles = []
        self.puntos_antes = (0, 0)

    def da(self, rumbo, tiro):
        self.m.nave((rumbo, tiro))
        self.m.paso()

    def rumbo(self, dx, dy, muerto=0.15):
        """De direccion del campo a palanca, segun hacia donde mira la nave."""
        k = (0 if abs(dx) < muerto else (1 if dx > 0 else -1), 0 if abs(dy) < muerto else (1 if dy > 0 else -1))
        if k == (0, 0):
            return None
        return (DIAG[k] - 2 * (self.m.mem[0xC70C] & 3)) & 7

    def prueba_tiro(self, rumbo, tope=170):
        """Dispara en la copia y mira en que acaba: los puntos si entra, 0 si no."""
        m = self.m
        g = m.guarda()
        r = 0
        for i in range(tope):
            self.da(rumbo if i < 2 else None, i < 2)
            e = m.mem[M.ESTADO]
            if not e & 0x80:
                r = m.mem[0x0165] if e & 0x20 else -1
                break
            if i > 6 and (m.mem[0xC78B] != 1 or m.mem[0xC70D] == 0 or m.vel(0xC805) < 0):
                break
        m.recupera(g)
        return r

    def decide(self, n):
        m, b = self.m, self.m.mem
        x, y = m.pos(0xC700), m.pos(0xC703)
        bx, by, vx, vy = m.pos(0xC7FC), m.pos(0xC7FF), m.vel(0xC802), m.vel(0xC805)
        d = max(abs(bx - x), abs(by - y))
        if b[0xC70D] == 0:                                             # la llevo
            meta = (m.w(0x015A) + m.w(0x0160)) / 512
            r = self.rumbo(meta - x, 1 if y < 52 else 0, 0.3)
            if b[0xC70C] == 0 and by > y and n % 2 == 0:
                p = self.prueba_tiro(r)
                if p > 0:
                    return r, True
            return r, False
        t = min(12.0, d / 0.25)
        tx, ty = bx + vx * t, by + vy * t
        tx, ty = min(max(tx, 0.5), 20.5), min(max(ty, 0.5), 54.5)
        r = self.rumbo(tx - x, ty - y)
        tiro = False
        if d < 1.9 and b[0xC78B] == 0:                                 # la lleva el: se la quito
            tiro = True
        elif d < 2 and abs(m.pos(0xC781) - by) < 2 and abs(m.pos(0xC77E) - bx) < 2 and n % 3 == 0:
            tiro = True
        return r, tiro

    def partido(self, tope=30000):
        m, b = self.m, self.m.mem
        for n in range(tope):
            e = b[M.ESTADO]
            if e & 8:
                break
            r, t = self.decide(n) if e & 0x80 else (None, False)
            self.ordenes.append(-1 if r is None and not t else (15 if r is None else r) | (16 if t else 0))
            if e & 0x30 and not self.goles or (e & 0x30 and self.goles[-1][0] < n - 200):
                self.goles.append((n, 1 if e & 0x20 else 2, b[0x0165], "%d:%d%d" % (b[0x113], b[0x112], b[0x111])))
            self.da(r, t)
        return b[0xC719], b[0xC797], b[0xC718], b[0xC796]


if __name__ == "__main__":
    niv, esp = int(sys.argv[1]), int(sys.argv[2]) if len(sys.argv) > 2 else 0
    j = Jugador(niv, esp)
    r = j.partido()
    print("droide", niv, "espera", esp, "marcador", r[:2], "gana", "yo" if r[2] else "el droide", "pasos", len(j.ordenes), "goles", j.goles, flush=True)
    if len(sys.argv) > 3 and r[2]:
        json.dump(dict(nivel=niv, espera=esp, minutos=3, marcador=r[:2], goles=j.goles, ordenes=j.ordenes), open(sys.argv[3], "w", encoding="utf-8"))
