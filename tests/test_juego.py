"""Con el cartucho en marcha (tools/maquina.c): hace falta gcc, PIL y la BIOS de un MSX1 (MSX_BIOS). Sin ella, falla."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
os.chdir(RAIZ)
import coteja  # noqa: E402
import formatos as F  # noqa: E402
import maquina as M  # noqa: E402
import partida  # noqa: E402
import pinta as P  # noqa: E402
import sonidos  # noqa: E402

CICLOS = 3579545


def nueva(*a, **k):
    m = M.Maquina(**k)
    m.enciende()
    m.titulo()
    m.paso(5)
    if a:
        m.empieza(*a)
    return m


def patrones(c):
    return b"".join(c.pat[0]) + b"".join(c.pat[1])


class Dibujo(unittest.TestCase):
    def test_pantalla_de_carga(self):
        m = M.Maquina()
        m.enciende()
        self.assertEqual(m.indices().replace(b"\0", b"\1"), P.portada())

    def test_las_dos_vistas(self):
        """800 dibujos de dos partidos enteros entre droides: 0 puntos distintos de 49.152 en cada uno (menos las dos filas del centro, que van aparte)."""
        for a, b in ((6, 9), (10, 4)):
            m = nueva(a, b)
            self.assertEqual(set(coteja.compara(m, 400, 11)), {0})

    def test_el_centro(self):
        m = nueva()
        vistas, faltan = {}, {"logo": patrones(P.Centro().logotipo())}
        faltan.update({a: patrones(P.Centro().texto(a)) for a in (0x2297, 0x22D7, 0x2317, 0x2357, 0x2397)})

        def mira(n):
            for _ in range(n):
                m.paso(20)
                v = bytes(m.vram[0x0B00:0x0D00])
                for k, q in faltan.items():
                    if q == v:
                        vistas[k] = 1
        mira(300)
        self.assertEqual(set(vistas), {"logo", 0x2297, 0x22D7})        # sin la clave no salen los otros
        for q in "moya":
            m.tecla(q)
        mira(700)
        self.assertEqual(set(vistas), set(faltan))
        m.empieza(0, 10, 3)
        b = m.mem
        for _ in range(12):
            m.paso(97)
            c = P.Centro().marcador(b[0xC719], b[0xC797]).reloj(b[0x0113], b[0x0112], b[0x0111], b[0x0110])
            self.assertEqual(patrones(c), bytes(m.vram[0x0B00:0x0D00]))


class Partidos(unittest.TestCase):
    def test_se_gana_a_los_nueve(self):
        for n in range(1, 10):
            r, gana, guardado = partida.resultado(n)
            self.assertTrue(gana, n)
            self.assertEqual(list(r), list(guardado))

    def test_puntos_segun_la_distancia(self):
        """TOCA LA MEMORIA: pone la bola a punto de entrar y a la nave a cada distancia."""
        m = nueva(0, 0)
        g = m.guarda()
        b = m.mem

        def marca(bola_y, quien, y):
            m.recupera(g)
            for a, v in ((0xC7FC, 10.5), (0xC7FF, bola_y), (0xC802, 0), (0xC805, 0.3 if bola_y > 27 else -0.3), (quien, y)):
                v = int(v * 65536) & 0xFFFFFF
                b[a], b[a + 1], b[a + 2] = v & 255, v >> 8 & 255, v >> 16
            c = (b[0x014E] | b[0x014F] << 8, b[0x015A] | b[0x015B] << 8)
            m.pw(0xC7FD, c[bola_y > 27] - 0x100)
            for _ in range(5):
                m.paso()
                if b[0x0103] & 0x30:
                    return b[0x0103] & 0x30, b[0x0165]
        for y, p in ((20, 3), (38.9, 3), (39.1, 2), (51.9, 2), (52.1, 1), (54, 1)):
            self.assertEqual(marca(54.9, 0xC703, y), (0x20, p), y)
        for y, p in ((35, 3), (16.1, 3), (15.9, 2), (3.1, 2), (2.9, 1), (1, 1)):
            self.assertEqual(marca(0.1, 0xC781, y), (0x10, p), y)

    def test_empate_y_prorroga(self):
        m = nueva(0, 0, 1)
        b = m.mem
        m.paso(3005)                                                   # 60 s de 50 pasos
        self.assertEqual((b[0x0103] & 0xC0, b[0xC719], b[0xC797]), (0xC0, 0, 0))

    def test_pausa(self):
        m = nueva(0, 0)
        m.paso(50)
        reloj = lambda: bytes(m.mem[0x010F:0x0114])                    # noqa: E731
        m.tecla("h")
        r = reloj()
        m.paso(80)
        self.assertEqual(reloj(), r)
        m.tecla("x")
        m.paso(10)
        self.assertNotEqual(reloj(), r)
        m.tecla("h")
        m.tecla("s")
        self.assertEqual(m.mem[0x0103], 1)                             # de vuelta al titulo

    def test_los_dos_mandos(self):
        m = nueva(1, 1)
        for p, a in ((0, 0xC71E), (1, 0xC79C)):
            m.palanca[p] = 0x3F & ~0x11
            m.paso(3)
            self.assertEqual((m.mem[a - 0x10], m.mem[a]), (0, 0xFF))
            m.palanca[p] = 0x3F
            m.paso(3)


class Ritmo(unittest.TestCase):
    def test_dibujos_por_segundo(self):
        for hz, lo, hi in ((60, 8.2, 9.8), (50, 9.5, 11.2)):
            m = nueva(6, 6, hz=hz)
            t = []
            while len(t) < 600:
                m.hasta(0x0918)
                t.append(m.reloj)
            f = CICLOS * 599 / (t[-1] - t[0])
            self.assertTrue(lo < f < hi, (hz, f))

    def test_velocidad_maxima(self):
        m = nueva(0, 0)
        for _ in range(85):
            m.nave(((0 - 2 * m.mem[0xC70C]) & 7, False))
            m.paso()
        self.assertTrue(0.15 < m.vel(0xC709) < 32 * 0x160 / 65536)


class Musica(unittest.TestCase):
    def test_frases_al_azar(self):
        """1500 frases del titulo: la principal, 1DE3 y 1E64; las otras dos, ninguna."""
        m = nueva()
        c, tirada, tiradas = {}, 0, set()
        for _ in range(1500):
            m.hasta(0x1D66)
            f = m.w(0x18E1)
            c[f] = c.get(f, 0) + 1
            if f == 0x1EAE:
                tiradas.add(tirada)
                tirada = 0
            else:
                tirada += 1
        self.assertEqual(set(c), {0x1EAE, 0x1DE3, 0x1E64})
        self.assertEqual(tiradas - {0}, {2, 4})
        self.assertEqual(sum(m.leido[0x1E08:0x1E64]), 0)

    def test_dos_efectos_mudos(self):
        self.assertTrue(sonidos.mudo(0x1826))
        self.assertTrue(sonidos.mudo(0x1852))
        self.assertFalse(sonidos.mudo(0x1846))


class Fallos(unittest.TestCase):
    def test_un_poste_rompe_el_marcador(self):
        """Droide 6 contra droide 6, sin tocar nada: la raya del poste se sale del bufer y los puntos de la nave 1 pasan de 3 a mas de 200."""
        m = M.Maquina()
        m.enciende()
        m.titulo()
        m.cuadros(13)
        m.empieza(6, 6)
        while m.mem[0xC719] <= 10 and m.cuadro < 12000:
            m.paso()
        self.assertGreater(m.mem[0xC719], 200)

    def test_el_codigo_sin_uso_no_se_ejecuta(self):
        m = nueva(8, 10)
        m.paso(9000)
        for a, b in ((0x186A, 0x187A), (0x2A04, 0x2F80), (0x2F86, 0x2FC1), (0x2FC7, 0x3002)):
            self.assertEqual(sum(m.visto[a:b]), 0)


if __name__ == "__main__":
    unittest.main()
