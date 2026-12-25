"""Lo que el reensamblado no puede cazar. Sin numpy ni PIL ni BIOS: solo la ROM y los listados."""
import hashlib
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import trozos  # noqa: E402
from formatos import JUEGO as J, W  # noqa: E402


def lee(*r):
    with open(os.path.join(RAIZ, *r), encoding="utf-8") as f:
        return f.read()


def apunta(a):
    return [i for i in range(0x100, 0xBC00) if J[i] == a & 255 and J[i + 1] == a >> 8]


ASM, NOTAS = lee("src", "juego.asm"), lee("src", "juego.notes")
INS = [(int(m.group(2), 16), re.sub(r"\s+", " ", m.group(1).strip()), "; " in m.group(3))
       for m in re.finditer(r"^\t(?!def[bwms]|org)([^;\n]+?)\s*;([0-9a-f]{4})(.*)$", ASM, re.M)]
DIR = {a for a, _, _ in INS}
DATOS = sorted((int(a, 16), int(b, 16)) for a, b in re.findall(r"^D 0x([0-9A-F]{4}) 0x([0-9A-F]{4})", NOTAS, re.M))


class Listado(unittest.TestCase):
    def test_la_rom(self):
        self.assertEqual(hashlib.sha256(F.ROM).hexdigest(), "f54c37e27a4d39ee7905af72e2cc3660b09b682f11191455e8c66915dceb7b1d")
        self.assertEqual((F.ROM[:2], W(2, F.ROM), F.ROM[0x3C:0x40]), (b"AB", 0x4010, b"JaM!"))

    def test_los_trozos_cubren_la_rom(self):
        t = sorted(x for _, q, _, _ in trozos.TROZOS for x in q)
        self.assertEqual(t[0][0], 0)
        self.assertEqual(t[-1][1], 65536)
        self.assertTrue(all(a[1] == b[0] for a, b in zip(t, t[1:])))

    def test_cabeceras(self):
        for n, *_ in trozos.TROZOS:
            self.assertIn("Ballblazer", lee("src", n + ".asm")[:200])

    def test_comentarios(self):
        self.assertGreater(len(INS), 10700)
        self.assertGreater(sum(c for _, _, c in INS) / len(INS), 0.44)

    def test_todo_lo_llamado_tiene_nombre(self):
        self.assertEqual(re.findall(r"\bcall (?:n?[zc],|p,|m,)?L_[0-9A-F]{4}", ASM), [])

    def test_notas_en_su_sitio(self):
        self.assertEqual([a for a in re.findall(r"^[CL] 0x([0-9A-F]{4})", NOTAS, re.M) if int(a, 16) not in DIR], [])

    def test_los_datos_no_se_pisan(self):
        self.assertTrue(all(b <= c for (_, b), (c, _) in zip(DATOS, DATOS[1:])))
        self.assertFalse([a for a in DIR for x, y in DATOS if x <= a < y])

    def test_ni_rastro_de_otros(self):
        self.assertIsNone(re.search(r"consola\b", ASM + NOTAS, re.I))
        for t in [ASM, NOTAS] + [lee("tools", n) for n in os.listdir(os.path.join(RAIZ, "tools"))
                                 if n.endswith((".py", ".c")) and n not in ("jekyll.py", "make_web.py", "estilo_web.py")]:
            self.assertIsNone(re.search(r"zanac|butamaru|eidolon|koronis", t, re.I))


class Datos(unittest.TestCase):
    def test_textos_y_traducciones(self):
        for ln in lee("tools", "traducciones.tsv").splitlines()[1:]:
            a, orig, es, en = ln.split("\t")
            self.assertTrue(es.strip() and en.strip())
            if a in ("04BB", "2247"):                                  # dibujados
                continue
            t = orig.split("/") if len(orig) > 60 else [orig]
            n = sum(map(len, t))
            self.assertEqual(J[int(a, 16):int(a, 16) + n].decode("ascii"), "".join(t))

    def test_droides(self):
        self.assertEqual(F.NIVELES, [0x1F, 0x3B, 0x57, 0x73, 0x8F, 0xAB, 0xC7, 0xE3, 0xFF])
        self.assertEqual([(n >> 4) + 4 + (n >> 3 & 1) for n in F.NIVELES], [6, 8, 9, 11, 13, 15, 16, 18, 20])

    def test_porterias(self):
        self.assertEqual([2 * v / 256 for v in F.MEDIA_PORTERIA], [2.5, 1.5, 1, 0.75, 0.625, 0.5625, 0.53125, 0.5])

    def test_partituras(self):
        fin = 0x1DC7
        for a in (0x1DC7, 0x1DE3, 0x1E07, 0x1E35, 0x1E64, 0x1EAE, 0x1F67, 0x1FC8, 0x1FE5):
            self.assertEqual(a, fin)
            filas, fin = F.partitura(a)
            self.assertTrue(all(n % 4 == 0 for _, f in filas for n in f if n is not None))
        self.assertEqual(fin, 0x2016)

    def test_el_salto_al_reves(self):
        """0x1D22-0x1D3E: con jr nc, ningun valor de 0 a 11 llega a 0x1E07 ni a 0x1E35."""
        self.assertEqual((J[0x1D24:0x1D2C], J[0x1D3C:0x1D40]), (bytes([0xFE, 6, 0x30, 0x14, 0xFE, 9, 0x30, 8]), bytes([0xFE, 3, 0x30, 8])))

        def frase(a, bien=False):
            if (a < 6) if bien else (a >= 6):
                return 0x1DE3 if a >= 3 else 0x1E07
            return 0x1E35 if a >= 9 else 0x1E64
        self.assertEqual({frase(a) for a in range(12)}, {0x1DE3, 0x1E64})
        self.assertEqual(len({frase(a, True) for a in range(12)}), 4)


class SinUso(unittest.TestCase):
    def test_codigo_que_nadie_llama(self):
        self.assertEqual((J[0x2F85], J[0x2FC6]), (0xC9, 0xC9))
        for a in (0x186A, 0x2F86, 0x2FC7):
            self.assertEqual(apunta(a), [])
        self.assertTrue(all(0x2F86 <= x < 0x3002 for a in (0x2A04, 0x2CC2) for x in apunta(a)))

    def test_datos_que_nadie_nombra(self):
        nombrados = {int(x, 16) for _, t, _ in INS for x in re.findall(r"\b0([0-9a-f]{4})h", t)}
        for a, b in ((0x0234, 0x034C), (0x049B, 0x04BB), (0x10F6, 0x10F8), (0x1DB6, 0x1DC7)):
            self.assertEqual({x for x in nombrados if a <= x < b} - {0x0259, 0x02A2, 0x02F5, 0x02F6, 0x02FF, 0x0300}, set())


if __name__ == "__main__":
    unittest.main()
