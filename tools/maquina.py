#!/usr/bin/env python3
"""El cartucho ejecutado: un MSX1 (tools/maquina.c, compilado y manejado con ctypes) con la BIOS de un ordenador japones de verdad, 32 KB
que no se distribuyen (variable MSX_BIOS, o la de la carpeta de abajo).

    m = Maquina(); m.enciende()      hasta la pantalla de carga; m.titulo(), pulsa una tecla y llega al bucle del juego (0x0898)
    m.empieza()                      S, la fanfarria y la bola en juego
"""
import ctypes as ct
import hashlib
import os
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

FUENTE = os.path.join(AQUI, "maquina.c")
with open(FUENTE, "rb") as _f:                                         # una por version: puede haber otra en marcha
    DLL = os.path.join(RAIZ, "work", "maquina_%s.dll" % hashlib.md5(_f.read()).hexdigest()[:8])
GCC = r"C:\msys64\mingw64\bin\gcc.exe"
JAPONESA = "FERPECT/FERPECT MSX1/MSX MSX - Firmware/National Matsushita CF-3300 MSX BIOS + BASIC v1.0 (1984)(Matsushita Electric Industrial)(JP)[MSX1.rom].rom"
CICLOS_LINEA = 228
# la matriz del MSX, con la disposicion internacional que supone la tabla de 0x01C8
MATRIZ = ["01234567", "89-=\\[];", "'`,./ ab", "cdefghij", "klmnopqr", "stuvwxyz"]
TECLAS = {c: (f, b) for f, s in enumerate(MATRIZ) for b, c in enumerate(s) if c != " "}
TECLAS.update({"return": (7, 7), "espacio": (8, 0), "esc": (7, 2)})
# rumbo de palanca (0 adelante, y de 45 en 45 hacia la izquierda) a teclas, por nave
NAVE_TECLAS = [dict(adelante="q", atras="a", izquierda="z", derecha="x", tiro="c"), dict(adelante="p", atras="l", izquierda="n", derecha="m", tiro=",")]
RUMBOS = [("adelante",), ("adelante", "izquierda"), ("izquierda",), ("atras", "izquierda"), ("atras",), ("atras", "derecha"), ("derecha",), ("adelante", "derecha")]

BUCLE, PASO, PASO_HECHO, DIBUJO = 0x0898, 0x0937, 0x0A10, 0x4384
ESTADO, MANDO1, MANDO2, PUNTOS1, PUNTOS2 = 0x0103, 0xC71B, 0xC799, 0xC719, 0xC797


def bios():
    for r in (os.environ.get("MSX_BIOS"), os.path.join(os.path.expanduser("~/Documents"), JAPONESA), os.path.join(RAIZ, "..", "..", "..", JAPONESA)):
        if r and os.path.exists(r):
            with open(r, "rb") as f:
                return f.read()[:0x8000]
    return None


class Z(ct.Structure):
    _fields_ = [(n, ct.c_uint16) for n in ("pc", "sp", "ix", "iy")] + [(n, ct.c_uint8) for n in "a f b c d e h l a2 f2 b2 c2 d2 e2 h2 l2 iff im halt r".split()]
    hl = property(lambda s: s.h << 8 | s.l)
    de = property(lambda s: s.d << 8 | s.e)
    bc = property(lambda s: s.b << 8 | s.c)


class Maquina:
    def __init__(self, rom=None, hz=60):
        if not os.path.exists(DLL):
            subprocess.check_call([GCC, "-O3", "-march=native", "-shared", "-o", DLL, FUENTE], env=dict(os.environ, PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))
        d = self.d = ct.CDLL(DLL)                                      # una maquina por proceso
        v = lambda n, t: t.in_dll(d, n)                                # noqa: E731
        self.mem, self.vram, self.vr = v("ram", ct.c_uint8 * 65536), v("vram", ct.c_uint8 * 16384), v("vr", ct.c_uint8 * 8)
        self.teclas, self.z, self.psg = v("teclas", ct.c_uint8 * 16), v("z", Z), v("psg", ct.c_uint8 * 16)
        self.visto, self.leido = v("visto", ct.c_uint8 * 65536), v("leido_de", ct.c_uint8 * 65536)
        self._son, self._sont, self._ns = v("sonido", ct.c_uint32 * (1 << 20)), v("sonido_t", ct.c_uint32 * (1 << 20)), v("n_sonido", ct.c_int)
        self._cuadro, self._reloj = v("cuadro", ct.c_int64), v("reloj", ct.c_int64)
        self._para, self._parado = v("para", ct.c_uint8 * 65536), v("parado", ct.c_int)
        self.palanca = v("palanca", ct.c_uint8 * 2)
        self.azar = v("azar", ct.c_int)
        self.desconocida = v("desconocida", ct.c_int)
        self.hz = hz
        lineas = v("LINEAS", ct.c_int)
        lineas.value = 262 if hz == 60 else 313
        self.ciclos_cuadro = CICLOS_LINEA * lineas.value
        b = bios()
        assert b, "hace falta la ROM de una BIOS japonesa de MSX1 (variable MSX_BIOS)"
        ct.memmove(v("bios", ct.c_uint8 * 0x8000), b, 0x8000)
        self.cartucho = v("cartucho", ct.c_uint8 * 0x10000)
        ct.memmove(self.cartucho, (rom or F.ROM), 0x10000)
        d.prepara()
        self.azar.value = -1

    cuadro = property(lambda s: s._cuadro.value)
    reloj = property(lambda s: s._reloj.value)

    def w(self, a):
        return self.mem[a] | self.mem[a + 1] << 8

    def pw(self, a, v):
        self.mem[a], self.mem[a + 1] = v & 255, v >> 8 & 255

    def cuadros(self, n):
        return self.d.corre(n)

    def hasta(self, *dirs, tope=20000):
        """Corre hasta que toque ejecutar una de esas direcciones (si ya esta en ella, hasta la proxima vez) y devuelve cual, o None."""
        for n in dirs:
            self._para[n] = 1
        self.d.corre(tope)
        for n in dirs:
            self._para[n] = 0
        return self._parado.value if self._parado.value >= 0 else None

    # ------------------------------------------------------------ el teclado y los mandos
    def pulsa(self, *que):
        """Esas teclas apretadas, y ninguna mas."""
        for i in range(16):
            self.teclas[i] = 0xFF
        for q in que:
            f, b = TECLAS[q]
            self.teclas[f] &= ~(1 << b) & 0xFF

    def nave(self, *ordenes):
        """Para cada nave (rumbo o None, tiro): las teclas que tocan."""
        o = []
        for n, (r, t) in enumerate(ordenes):
            k = NAVE_TECLAS[n]
            if r is not None:
                o += [k[x] for x in RUMBOS[r]]
            if t:
                o.append(k["tiro"])
        self.pulsa(*o)

    def tecla(self, q):
        """Una tecla de menu: se aprieta hasta que el juego la lee y se suelta."""
        self.pulsa(q)
        for _ in range(3):
            self.hasta(PASO_HECHO)
        self.pulsa()
        for _ in range(3):
            self.hasta(PASO_HECHO)

    # ------------------------------------------------------------ arrancar
    def enciende(self):
        assert self.hasta(F.W(2, F.ROM)) is not None                   # la BIOS encuentra el cartucho y salta a INIT
        ct.memset(self.leido, 0, 65536)                                # el arranque del MSX lee toda la memoria: no cuenta
        ct.memset(self.visto, 0, 65536)
        self._ns.value = 0
        assert self.hasta(0x402B) is not None                          # la pantalla de carga, pintada

    def titulo(self):
        """Pulsa la barra en la pantalla de carga y llega al titulo."""
        self.cuadros(10)
        self.pulsa("espacio")
        assert self.hasta(0x402E) is not None
        self.pulsa()
        assert self.hasta(BUCLE) is not None
        ct.memset(self.leido, 0, 65536)                                # lo leido y lo ejecutado, desde que el juego corre en la RAM
        ct.memset(self.visto, 0, 65536)
        assert self.hasta(PASO_HECHO) is not None

    def empieza(self, mando1=0, mando2=0, minutos=3, esperar=True):
        """Por los menus: F entra en las opciones y cambia, D pasa a la siguiente. Luego S y, si se pide, hasta que la bola echa a andar."""
        if (mando1, mando2, minutos) != (self.mem[MANDO1], self.mem[MANDO2], self.mem[0x016B]):
            if not self.mem[ESTADO] & 2:
                self.tecla("d")                                        # abre las opciones; esta D ya pasa a la siguiente
            for opcion, a, v in ((0, MANDO1, mando1), (1, 0x016B, minutos), (2, MANDO2, mando2)):
                while self.mem[a] != v:
                    if self.mem[0x0104] != opcion:
                        self.tecla("d")
                    else:
                        self.tecla("f")
        self.tecla("s")
        if esperar:
            while not self.mem[ESTADO] & 0x80:
                assert self.hasta(PASO_HECHO) is not None

    def paso(self, n=1):
        """n pasos del juego (interrupciones atendidas enteras)."""
        for _ in range(n):
            assert self.hasta(PASO_HECHO) is not None

    def llama(self, rutina, a=0):
        """Ejecuta una rutina suelta del juego y vuelve a dejar los registros como estaban (para el sonido)."""
        r = Z.from_buffer_copy(self.z)
        self.pw(0xEF00, 0xEFF0)
        self.z.sp, self.z.pc, self.z.a, self.z.iff = 0xEF00, rutina, a, 0
        assert self.hasta(0xEFF0, tope=50) == 0xEFF0, hex(rutina)
        ct.memmove(ct.byref(self.z), ct.byref(r), ct.sizeof(Z))

    def guarda(self):
        b = (ct.c_uint8 * self.d.estado(None, 1))()
        self.d.estado(b, 1)
        return b

    def recupera(self, e):
        self.d.estado(e, 0)

    # ------------------------------------------------------------ lo que se ve y lo que se oye
    def indices(self, sprites=True):
        b = (ct.c_uint8 * (256 * 192))()
        self.d.pantalla(b, int(sprites))
        return bytes(b)

    def pos(self, a):
        """Una posicion de 24 bits, en casillas."""
        return (self.mem[a] | self.mem[a + 1] << 8 | self.mem[a + 2] << 16) / 65536

    def vel(self, a):
        v = self.mem[a] | self.mem[a + 1] << 8 | self.mem[a + 2] << 16
        return (v - (1 << 24) if v & 0x800000 else v) / 65536

    def sonidos(self):
        """[(ciclo, registro, valor)] escritos en el PSG desde la ultima vez."""
        n = self._ns.value
        o = [(self._sont[i], self._son[i] >> 8, self._son[i] & 255) for i in range(n)]
        self._ns.value = 0
        return o


def imagen(indices, ancho=256):
    import vdp
    from PIL import Image
    im = Image.frombytes("P", (ancho, len(indices) // ancho), bytes(indices))
    im.putpalette([v for c in vdp.PALETA for v in c] + [0] * (768 - 48))
    return im
