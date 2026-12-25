#!/usr/bin/env python3
"""Hace src/juego.notes: las notas escritas a mano (src/juego.mano) y, en cada instruccion sin comentario que lee o escribe una variable
conocida (tools/variables.py), que variable es. Sigue HL mientras el codigo lo mueve de uno en uno, que es como trabaja casi todo el juego:
la aritmetica de 24 bits va byte a byte con `sbc a,(hl) / inc hl`.   Uso: anota.py"""
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from variables import nombre  # noqa: E402
import subprocess  # noqa: E402

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
IXYS = [  # tramo de codigo, quien apunta IX o IY, y a que
    (0x23FD, 0x2627, "iy", 0xC700, "la nave 1", "la nave que piensa"), (0x3159, 0x31D5, "ix", 0xC700, "", ""), (0x31D5, 0x3247, "ix", 0xC77E, "", ""),
    (0x5EC2, 0x604C, "ix", 0xC875, "rival en la vista 1", "ese dibujo")]


def lineas():
    """(direccion, instruccion) de todo el codigo del juego, de z80dasm."""
    t = json.load(open("work/juego.trace.json"))
    d = open("work/juego.bin", "rb").read()
    for k, a, b in t["blocks"]:
        if k != "c":
            continue
        open("work/_an.bin", "wb").write(d[a:b])
        s = subprocess.run(["z80dasm", "-a", "-g", hex(a), "work/_an.bin"], capture_output=True, text=True, env=dict(os.environ, TMP="work", TEMP="work")).stdout
        for ln in s.splitlines():
            m = re.match(r"\t(\S.*?)\s*;([0-9a-f]{4})\b", ln)
            if m and not m.group(1).startswith("org"):
                yield int(m.group(2), 16), m.group(1).strip()


def vram(d):
    """Que hay en esa direccion de la VRAM (SCREEN 2 con la tabla de nombres en orden)."""
    d &= 0x3FFF
    if 0x1B00 <= d < 0x1B80:
        return "VRAM 0x%04X: %s del sprite %d" % (d, ("Y", "X", "patron", "color")[d & 3], (d - 0x1B00) >> 2)
    if d >= 0x3800:
        return "VRAM 0x%04X: patron del sprite %d" % (d, (d - 0x3800) >> 5)
    if d < 0x1800 or 0x2000 <= d < 0x3800:
        return "VRAM 0x%04X: %s, fila %d, columna %d" % (d, "patrones" if d < 0x1800 else "colores", d >> 8 & 31, (d & 255) >> 3)
    return "VRAM 0x%04X" % d


def main():
    os.chdir(RAIZ)
    mano = open("src/juego.mano", encoding="utf-8").read()
    con = {int(m, 16) for m in re.findall(r"(?m)^C 0x([0-9A-Fa-f]{4})", mano)}
    destinos = set(json.load(open("work/juego.trace.json"))["entries"])
    rutina = {int(m[0], 16): m[1].split(":")[0].split(". ")[0][:90] for m in re.findall(r"(?m)^L 0x([0-9A-Fa-f]{4}) \w+ (.+)$", mano)}
    auto, hl = [], None
    todo = list(lineas())
    ind = {a: k for k, (a, _) in enumerate(todo)}
    for a, i in todo:
        if a in destinos:
            hl = None
        c = None
        m = re.match(r"ld a,\(0([0-9a-f]{4})h\)$", i)
        n = re.match(r"ld \(0([0-9a-f]{4})h\),(\w+)$", i)
        o = re.match(r"ld (hl|de|bc|ix|iy),0([0-9a-f]{4})h$", i)
        q = re.match(r"ld (hl|de|bc|ix|iy),\(0([0-9a-f]{4})h\)$", i)
        if m or q:
            x = nombre(int((m or q).group(1 if m else 2), 16))
            c = x and "lee: " + x
        elif n:
            x = nombre(int(n.group(1), 16))
            c = x and "guarda: " + x
        elif o:
            x = nombre(int(o.group(2), 16))
            c = x and "%s -> %s" % (o.group(1).upper(), x)
        elif "(hl)" in i and hl is not None and nombre(hl):
            x = nombre(hl)
            p = i.split()[0]
            c = {"sbc": "menos, con el prestamo: ", "sub": "menos: ", "adc": "mas, con el acarreo: ", "add": "mas: ", "rr": "entre dos, con signo: ", "sla": "por dos: ",
                 "rl": "por dos, con el acarreo: ", "cp": "contra: ", "ld": "guarda: " if i.startswith("ld (hl)") else "lee: ", "inc": "uno mas: ", "dec": "uno menos: ",
                 "or": "junto con: ", "xor": "comparado con: ", "and": "y con: "}.get(p, "") + x
        for t0, t1, r, base, viejo, nuevo in IXYS:
            k = re.search(r"\(%s\+0([0-9a-f]{2})h\)" % r, i)
            if t0 <= a < t1 and k:
                x = nombre(base + int(k.group(1), 16))
                if x:
                    c = x.replace(viejo, nuevo) if viejo else x
        k4 = [x for _, x in todo[ind[a]:ind[a] + 4]]
        if len(k4) == 4 and re.match(r"ld a,0[0-9a-f]{2}h$", k4[0]) and re.match(r"ld a,0[0-9a-f]{2}h$", k4[2]) and k4[1] == k4[3] == "out (099h),a":
            d = int(k4[0][6:8], 16) | int(k4[2][6:8], 16) << 8
            if not d & 0x8000:
                c = vram(d) + (", para escribir" if d & 0x4000 else ", para leer")
        o3 = re.match(r"ld hl,0([0-9a-f]{4})h$", i)
        if o3 and not c and ((0x517C <= a < 0x6200) or (0x1425 <= a < 0x1468) or (0x4384 <= a < 0x44B9)):
            d = int(o3.group(1), 16)
            if 0x100 <= d < 0x4000 and any("172c" in x or "5d45" in x or "6155" in x or "44b9" in x or "l" in x and "099h" in x or x == "exx" or x.startswith(("jp", "ld a,l")) for _, x in todo[ind[a]:ind[a] + 6]):
                c = vram(d)
        m6 = re.match(r"call (?:\w+,)?0([0-9a-f]{4})h$", i)
        if m6 and not c and int(m6.group(1), 16) in rutina:
            c = rutina[int(m6.group(1), 16)]
            c = c[0].lower() + c[1:]
        if not c:
            sig = todo[ind[a] + 1][1] if ind[a] + 1 < len(todo) else ""
            c = {("push hl", "pop hl"): "espera: el VDP necesita tiempo entre dos accesos", ("cp 080h", "ccf"): "el signo, al acarreo: entrara por arriba",
                 ("ld a,0dfh", "out (098h),a"): "linea 223: fuera de la pantalla"}.get((i, sig))
        if not c and a >= 0x1300:
            c = {"di": "sin interrupciones: la direccion del VDP va en dos mitades", "in a,(098h)": "de la VRAM", "or 040h": "el bit 6: para escribir", "rst 0": None}.get(i)
        # adonde apunta HL despues
        if o and o.group(1) == "hl":
            hl = int(o.group(2), 16)
        elif i in ("inc hl", "inc l"):
            hl = hl + 1 if hl is not None else None
        elif i == "dec hl":
            hl = hl - 1 if hl is not None else None
        elif re.match(r"(ld (hl|h|l),|pop hl|add hl|adc hl|sbc hl|ex |exx|ldi|ldd|call|jp |jr |ret|rst|djnz)", i) and not re.match(r"(jp|jr|call|ret) ?(n?[zc]|p|m)\b", i):
            hl = None
        if c and a not in con:
            auto.append("C 0x%04X %s" % (a, c))
    open("src/juego.notes", "w", encoding="utf-8", newline="\n").write(
        mano.rstrip("\n") + "\n\n# ------------------ de aqui abajo, de tools/anota.py: que variable toca cada instruccion\n" + "\n".join(auto) + "\n")
    if os.path.exists("work/_an.bin"):
        os.unlink("work/_an.bin")
    print("anota: %d comentarios a mano, %d de variables" % (len(con), len(auto)))


if __name__ == "__main__":
    main()
