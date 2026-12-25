#!/usr/bin/env python3
"""Musica y efectos: el motor del cartucho (0x18F1) ejecutado una vez por cuadro, y lo que escribe en el PSG, a MP3 con tools/psg_sintesis.py.
La musica del titulo sale del titulo en marcha: la compone el juego al azar y cada muestra es distinta.   Uso: sonidos.py [carpeta]"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import maquina as M  # noqa: E402

HZ = 60
FRASES = {0x1EAE: "principal", 0x1DE3: "suelta A", 0x1E07: "suelta B", 0x1E35: "suelta C", 0x1E64: "suelta D"}
# nombre, partitura
PARTITURAS = [("musica_saque", 0x1F67), ("musica_gol_nave_1", 0x1FC8), ("musica_gol_nave_2", 0x1FE5), ("musica_prorroga", 0x1DC7),
              ("frase_principal", 0x1EAE), ("frase_suelta_a", 0x1DE3), ("frase_suelta_b_no_suena", 0x1E07), ("frase_suelta_c_no_suena", 0x1E35), ("frase_suelta_d", 0x1E64)]
# nombre, rutina que lo pide, A al entrar
EFECTOS = [("bola_en_la_pared", 0x17E5, 0), ("nave_en_la_pared", 0x17EB, 0), ("choque_de_naves", 0x17F1, 0), ("captura", 0x1820, 0), ("bocina_del_final", 0x1864, 0),
           ("opcion", 0x187A, 0)]
# el disparo (0x1826) y el silbato (0x1852) no estan: se piden pero no suenan nunca (mudo())


def quieta():
    """El titulo, con el motor en manos de quien llama."""
    m = M.Maquina()
    m.enciende()
    m.titulo()
    m.z.iff = 0
    return m


def calla(m):
    for a in (0x0178, 0x019C, 0x019F, 0x01A2, 0x01A5, 0x01A6, 0x1CD3, 0x1CD4, 0x1CD6, 0x18F0):
        m.mem[a] = 0
    m.mem[0x1CD1], m.mem[0x1CD2], m.mem[0xC70E], m.mem[0xC78C] = 255, 255, 255, 255
    m.mem[0x18DD] = 0xFF                                               # sin partitura: mandan los efectos
    m.pw(0x18DF, 0x19E9)


def cuadro(m, azar=True):
    if azar:
        m.llama(0x081B)
    m.sonidos()
    m.llama(0x18F1)
    return [(r, v) for _, r, v in m.sonidos()]


def suena_partitura(a):
    m = quieta()
    calla(m)
    m.mem[0x0103] = 4
    m.pw(0x18E1, a)
    m.mem[0x18DE] = m.mem[0x18DD] = 1
    o = []
    while True:
        o.append(cuadro(m))
        if m.mem[0x18DD] & 0x80:
            return o
        assert len(o) < 3000


def suena_efecto(rutina, a=0, cuadros=90, antes=None):
    m = quieta()
    calla(m)
    m.mem[0x0103] = 0x40                                               # ni motor ni titulo
    if rutina:
        m.llama(rutina, a)
    o = []
    for n in range(cuadros):
        if antes:
            antes(m, n)
        o.append(cuadro(m))
    while len(o) > 2 and o[-1] == o[-2]:
        o.pop()
    return o


def motor(quien, antes=None, cuadros=4 * 96):
    """El ritmo del motor: sin bola, con la bola la nave 1 o con la bola la nave 2. Cuatro vueltas de dieciseis golpes."""
    m = quieta()
    calla(m)
    m.mem[0x0103] = 0x80
    m.mem[0x1CCE], m.mem[0x1CCF] = 1, 0xFF
    m.mem[0xC70D], m.mem[0xC78B] = (1, 0)[quien == 1], (1, 0)[quien == 2]
    m.mem[0x0840] = 0x55
    o = []
    for n in range(cuadros):
        m.mem[0x0840] = 0x55                                           # sin golpes al azar, para comparar
        if antes:
            antes(m, n)
        o.append(cuadro(m, False))
    return o


def pide(rutina):
    return lambda m, n: m.llama(rutina, 0) if n % 96 == 40 else None


def rumbo(m, n):
    if n % 48 == 20:
        m.mem[0xC70E] = n // 48 % 8


def mudo(rutina):
    """Lo que escribe en el PSG es lo mismo pidiendo ese efecto que sin pedirlo: ni en el partido ni parado."""
    m = quieta()
    calla(m)
    m.mem[0x0103] = 0x40
    m.llama(rutina, 0)
    solo = [cuadro(m) for _ in range(40)]
    return motor(0, pide(rutina), 200) == motor(0, None, 200) and not any(v & 15 for c in solo for r, v in c if r in (8, 9, 10))


def titulo(espera, segundos=75, arreglada=False):
    """La musica del titulo tal como sale. arreglada cambia un byte (0x1D26, jr nc por jr c): suenan las cuatro frases sueltas."""
    m = M.Maquina()
    m.enciende()
    m.titulo()
    m.paso(espera + 1)
    if arreglada:
        m.mem[0x1D26] = 0x38
    m.hasta(0x1D66)                                                    # empieza en una frase nueva
    m.sonidos()
    t0, o, fs = m.cuadro, [[] for _ in range(segundos * HZ)], [m.w(0x18E1)]
    while m.cuadro - t0 < segundos * HZ:
        r = m.hasta(0x1D66, tope=segundos * HZ - (m.cuadro - t0))
        if r is not None:
            fs.append(m.w(0x18E1))
    r0 = None
    for c, r, v in m.sonidos():
        r0 = c if r0 is None else r0
        k = int((c - r0) // m.ciclos_cuadro)
        if k < len(o):
            o[k].append((r, v))
    return o, [FRASES[f] for f in fs]


def mp3(cuadros, ruta, cola=0):
    import psg_sintesis as ps
    assert not ps.sonido_mudo(cuadros), ruta
    ps.a_mp3(ps.sintetiza(cuadros + ([] if cola else [[(8, 0), (9, 0), (10, 0)]] * 10), HZ, {7: 0xB8}), ruta, cola)
    print("%-32s %5.1f s" % (os.path.basename(ruta), len(cuadros) / HZ), flush=True)


def forcejeo(m, n):
    if n < 45:
        m.llama(0x180D, 0x40 - n)


def main(sale):
    os.makedirs(sale, exist_ok=True)
    p = lambda n: os.path.join(sale, n + ".mp3")                       # noqa: E731
    for k, e in enumerate((0, 500, 1300)):
        o, fs = titulo(e)
        mp3(o, p("musica_titulo_%d" % (k + 1)), 180)
        print("    frases:", ", ".join(fs))
    o, fs = titulo(0, 75, True)
    mp3(o, p("musica_titulo_salto_arreglado"), 180)
    print("    frases:", ", ".join(fs))
    for n, a in PARTITURAS:
        mp3(suena_partitura(a), p(n))
    for n, r, a in EFECTOS:
        mp3(suena_efecto(r, a), p("efecto_" + n))
    mp3(suena_efecto(None, antes=forcejeo), p("efecto_forcejeo"))
    for q, n in enumerate(("sin_bola", "bola_nave_1", "bola_nave_2")):
        mp3(motor(q), p("motor_" + n))
    mp3(motor(0, pide(0x1846)), p("motor_con_giros"))
    mp3(motor(0, rumbo), p("motor_con_cambios_de_rumbo"))
    print("no suenan: disparo", mudo(0x1826), "silbato", mudo(0x1852), "| si cambian algo: giro", not mudo(0x1846))


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web")
