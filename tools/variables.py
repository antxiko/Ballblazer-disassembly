#!/usr/bin/env python3
"""El mapa de la RAM del juego: que guarda cada direccion. De aqui salen los comentarios de las instrucciones que leen y escriben
variables (tools/anota.py) y la tabla del informe.   Uso: variables.py  -> la imprime"""

V = {}


def v(a, texto, n=1):
    for i in range(n):
        V[a + i] = texto if n == 1 else "%s (+%d)" % (texto, i)


def w(a, texto):
    V[a], V[a + 1] = texto + ", 1/256 de casilla", texto + ", casillas"


def tres(a, texto):
    V[a], V[a + 1], V[a + 2] = texto + ", 1/65536", texto + ", 1/256 de casilla", texto + ", casillas"


# ---------------------------------------------------------------- 0x0100-0x01FF
v(0x0103, "estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega")
v(0x0104, "opcion elegida: 0 mando de la nave 1, 1 minutos, 2 mando de la nave 2")
v(0x0105, "solo se escribe")
v(0x0106, "cuadros, un byte que da la vuelta")
v(0x010A, "cerrojo: 0, el paso anterior ha terminado")
v(0x010B, "el dibujo ha girado una nave; nadie decide nada con el")
v(0x010C, "demostracion: distinto de 0 si la partida la puso RETURN")
v(0x010D, "pausa: distinto de 0, parado")
v(0x010E, "solo se decrementa")
v(0x010F, "reloj: cincuentavos")
v(0x0110, "reloj: decimas")
v(0x0111, "reloj: segundos")
v(0x0112, "reloj: decenas de segundo")
v(0x0113, "reloj: minutos")
v(0x0114, "reloj: un bit por cifra que no es cero; todo a cero, tiempo cumplido")
v(0x0115, "cuenta de minutos gastados; solo se escribe")
v(0x0116, "tecla recien apretada, en ASCII; FF, ninguna")
v(0x0117, "0 mientras no se suelta la tecla")
v(0x011A, "cuenta atras hasta el RETURN automatico de la demostracion", 2)
v(0x011D, "cuenta atras de la pantalla de opciones", 2)
v(0x0120, "se permite la pausa (distinto de 0 en el partido)")
v(0x0121, "cuenta atras del final del partido")
v(0x0122, "cuadros hasta que un droide pueda volver a disparar; es de los dos")
v(0x0123, "lado de la nave 2 visto desde la 1, en el cuadro anterior")
v(0x0124, "lado de la bola visto desde la nave 1, en el cuadro anterior")
v(0x0125, "lado de la nave 2 visto desde la bola, en el cuadro anterior")
v(0x0126, "la bola ha entrado entre los postes de Y=0 en este cuadro")
v(0x0127, "la bola ha entrado entre los postes de Y=55 en este cuadro")
v(0x0128, "lo que dura la pantalla de opciones (C0)")
v(0x0129, "cifra ampliada al doble de ancho", 16)
v(0x0142, "cuadros entre dos pasos del fundido")
v(0x0143, "por que letra de MOYA va lo tecleado", 2)
v(0x0145, "lista de paginas del titulo que toca", 2)
v(0x014A, "se ha pintado un poste en la vista de la nave 1")
v(0x014B, "se ha pintado un poste en la vista de la nave 2")
v(0x014C, "la fila de cielo del bufer tiene postes: hay que volcarla")
w(0x014E, "porteria de Y=0: X del poste de mas X"); v(0x0150, "sin uso: se pone a 0")
w(0x0151, "porteria de Y=0: Y del poste de mas X")
w(0x0154, "porteria de Y=0: X del poste de menos X"); v(0x0156, "sin uso: se pone a 0")
w(0x0157, "porteria de Y=0: Y del poste de menos X")
w(0x015A, "porteria de Y=55: X del poste de mas X"); v(0x015C, "sin uso: se pone a 0")
w(0x015D, "porteria de Y=55: Y del poste de mas X")
w(0x0160, "porteria de Y=55: X del poste de menos X"); v(0x0162, "sin uso: se pone a 0")
w(0x0163, "porteria de Y=55: Y del poste de menos X")
v(0x0165, "puntos del gol")
v(0x0168, "paso del fundido del titulo")
v(0x0169, "pagina del titulo")
v(0x016A, "cuadros que se queda la pagina del titulo")
v(0x016B, "minutos del partido, de 1 a 9")
v(0x0171, "cuadros hasta el siguiente parpadeo del rotulo de prorroga")
v(0x0172, "parpadeos del rotulo de prorroga; el bit 0 dice si se ve")
v(0x0173, "cuadros hasta el siguiente giro de la nave que gana")
v(0x0174, "cuadros por giro de la nave que gana")
v(0x0175, "cuadros que le quedan al parpadeo del marcador")
v(0x0176, "tono del golpe", 2)
v(0x0178, "volumen del golpe")
v(0x0179, "siempre 1")
v(0x017A, "droide: bits del rumbo de lado")
v(0x017B, "droide: bit del rumbo de frente")
v(0x017C, "droide: dispara (FF) o no (0); en el partido, el ritmo del motor")
v(0x017D, "droide: su nivel, 1F a FF")
v(0x017E, "canal A: volumen (en el droide, columna de la bola)")
v(0x017F, "canal A: 8A, ruido; otra cosa, tono (en el droide, poste de la izquierda)")
v(0x0180, "canal A: periodo (en el droide, poste de la derecha)")
v(0x0181, "canal A: periodo, byte alto (en el droide, columna del rival)")
v(0x0182, "canal B: volumen (en el droide, casillas hasta la porteria)")
v(0x0183, "canal B: 8A, ruido (en el droide, bola menos nave en X, 1/256)")
v(0x0184, "canal B: periodo (en el droide, bola menos nave en X, casillas)")
v(0x0185, "canal B: periodo, byte alto (en el droide, bola menos nave en Y, 1/256)")
v(0x0186, "canal C: volumen (en el droide, bola menos nave en Y, casillas)")
v(0x0187, "canal C: 8A, ruido (en el droide, distancia a la bola en X)")
v(0x0188, "canal C: periodo (en el droide, distancia a la bola en Y)")
v(0x0189, "canal C: periodo, byte alto")
v(0x019A, "solo se escribe")
v(0x019C, "volumen del giro")
v(0x019D, "solo se escribe", 2)
v(0x019F, "volumen del saque, al doble")
v(0x01A0, "solo se escribe", 2)
v(0x01A2, "volumen de la captura")
v(0x01A3, "solo se escribe", 2)
v(0x01A5, "volumen de la bocina del final")
v(0x01A6, "volumen del pitido de las opciones")
v(0x03B5, "por donde va la lista de puntos del marcador", 2)
v(0x03B7, "cuantos puntos hay en la lista")
v(0x03B8, "color del parpadeo, de 0E a 8")
v(0x0840, "numero al azar")
v(0x0842, "por que byte de la pagina 0 va la mezcla del azar", 2)
# ---------------------------------------------------------------- sonido
v(0x18DD, "FF, sin musica: manda el motor de efectos; 1, suena una partitura")
v(0x18DE, "cuadros que le quedan a la nota")
v(0x18DF, "rutina para cuando se acaba la partitura", 2)
v(0x18E1, "por donde va la partitura", 2)
v(0x18E3, "nota del canal A: periodo", 2)
v(0x18E5, "nota del canal A: cuanto resbala el periodo cada cuadro")
v(0x18E6, "nota del canal A: volumen")
v(0x18E7, "nota del canal B: periodo", 2)
v(0x18E9, "nota del canal B: volumen")
v(0x18EA, "nota del canal C: periodo", 2)
v(0x18EC, "nota del canal C: volumen")
v(0x18ED, "solo se escribe")
v(0x18EE, "solo se escribe")
v(0x18EF, "solo se escribe")
v(0x18F0, "volumen del ruido, que se apaga solo")
v(0x1CC4, "solo se escribe")
v(0x1CC6, "solo se escribe")
v(0x1CC7, "solo se escribe")
v(0x1CCC, "motor: periodo del ruido", 2)
v(0x1CCE, "motor: cuadros hasta el siguiente golpe")
v(0x1CCF, "motor: por que golpe va, de 0 a 15")
v(0x1CD0, "cuenta de las tres primeras frases; no decide nada")
v(0x1CD1, "ultima direccion de la nave 1 que oyo el motor")
v(0x1CD2, "ultima direccion de la nave 2 que oyo el motor")
v(0x1CD3, "volumen del cambio de rumbo")
v(0x1CD4, "motor: volumen, que baja cada cuadro")
v(0x1CD5, "motor: 8A, ruido")
v(0x1CD6, "volumen del disparo")
v(0x1CD7, "que canales estan abiertos: registro 7 del PSG")
v(0x1CD8, "solo se escribe")
v(0x1CD9, "tirada de frases sueltas: sube desde FB o FD hasta 0")
for i, a in enumerate((0x2641, 0x2644, 0x2647, 0x264A, 0x264D)):
    for k in range(3):
        V[a + k] = "borrador %s, byte %d" % ("ABCDE"[i], k)
for i, t in enumerate(("tope de la bola en Y=55", "el doble de ese tope, para reflejarla", "tope de la bola en X=0 y en Y=0", "el doble de ese tope, para reflejarla",
                       "tope de la bola en X=21", "el doble de ese tope, para reflejarla", "tope de la nave en X=0 y en Y=0", "tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego")):
    for k in range(3):
        V[0x29A5 + 3 * i + k] = t
# ---------------------------------------------------------------- dibujo
v(0x4377, "luces del gol en la vista 1"); v(0x4378, "luces del gol en la vista 2")
v(0x4379, "cuadros hasta el siguiente cambio de luces, vista 1"); v(0x437A, "cuadros hasta el siguiente cambio de luces, vista 2")
v(0x437B, "fila de pantalla de cada raya del suelo, de la mas cercana a la mas lejana", 8)
v(0x4383, "color de la bola: D nave 1, 9 nave 2, A suelta")
v(0x44F7, "casilla de la nave en el eje de lado"); v(0x44F8, "casilla de la nave en el eje de frente")
v(0x44F9, "casillas de suelo que quedan antes de la pared"); v(0x44FA, "fraccion de casilla en el eje de lado")
v(0x516F, "00 (nop) o 2F (cpl): si la tira se copia al derecho o en negativo")
v(0x5170, "poste: por que lado se ve"); w(0x5171, "poste: distancia"); w(0x5173, "poste: desvio de lado"); w(0x5175, "poste: otro eje")
v(0x5177, "FF si esta detras del horizonte (8 a 15 casillas)"); v(0x5178, "FF para la nave rival: se hunde tras el horizonte")
v(0x5179, "distancia al horizonte", 2); v(0x517B, "la bola tapa a la nave rival")
# ---------------------------------------------------------------- 0xC000 en adelante
for b, n, quien in ((0xC700, "la nave 1", "1"), (0xC77E, "la nave 2", "2")):
    tres(b, "X de " + n); tres(b + 3, "Y de " + n)
    tres(b + 6, "velocidad X de " + n); tres(b + 9, "velocidad Y de " + n)
    v(b + 0x0C, "hacia donde mira %s en pantalla: 0 a 3, cuartos de vuelta" % n)
    v(b + 0x0D, "la bola y %s: 1 nada, 0 la lleva, FF la acaba de empujar" % n)
    v(b + 0x0E, "palanca de %s: 0 a 7, FF quieta" % n)
    v(b + 0x11, "hacia donde tiene que mirar " + n)
    v(b + 0x13, "fila de la tabla de aceleraciones para " + n)
    v(b + 0x14, "solo se escribe"); v(b + 0x15, "contador del original que aqui no pinta nada"); v(b + 0x16, "contador del original que aqui no pinta nada")
    v(b + 0x17, "%s ha marcado o ha ganado: luces en su vista" % n)
    v(b + 0x18, "FF si gana " + n)
    v(b + 0x19, "puntos de " + n)
    v(b + 0x1A, "goles de %s, hasta 7: estrechan la porteria que ataca" % n)
    v(b + 0x1B, "quien lleva %s: 0 teclado, 1 mando, 2 a 10 droide 1 a 9" % n)
    v(b + 0x1C, "bit 0: sentido en que se mueve la porteria de Y=%d" % (0 if quien == "1" else 55))
    v(b + 0x1E, "boton de %s: FF apretado" % n)
    for i in range(40):
        V[b + 0x1F + 39 - i] = "fase de las casillas en la fila %d de la vista %s" % (i, quien)
    v(b + 0x47, "vista %s: columna de la bola menos 80; 80, no se ve" % quien)
    v(b + 0x48, "vista %s: columna del rival menos 80; 80, no se ve" % quien)
    v(b + 0x49, "vista %s: columna del poste de la izquierda menos 80" % quien)
    v(b + 0x4A, "vista %s: columna del poste de la derecha menos 80" % quien)
    v(b + 0x4B, "sentido en que gira " + n)
tres(0xC7FC, "X de la bola"); tres(0xC7FF, "Y de la bola"); tres(0xC802, "velocidad X de la bola"); tres(0xC805, "velocidad Y de la bola")
for b, t in ((0xC808, "de la nave 1 a la 2"), (0xC80F, "de la nave 1 a la bola"), (0xC816, "de la bola a la nave 2")):
    v(b, t + ": por que lado cae, 0 a 3"); w(b + 1, t + ": distancia por el eje mas largo"); w(b + 3, t + ": desvio por el otro eje"); w(b + 5, t + ": desvio con el signo del campo")
for b, p, q in ((0xC81D, "nave 2", "nave 1"), (0xC825, "bola", "nave 1"), (0xC82D, "nave 2", "bola"),
                (0xC835, "poste de mas X de Y=0", "nave 1"), (0xC83D, "poste de menos X de Y=0", "nave 1"),
                (0xC845, "poste de mas X de Y=55", "nave 1"), (0xC84D, "poste de menos X de Y=55", "nave 1"),
                (0xC855, "nave 2", "poste de mas X de Y=0"), (0xC85D, "nave 2", "poste de menos X de Y=0"),
                (0xC865, "nave 2", "poste de mas X de Y=55"), (0xC86D, "nave 2", "poste de menos X de Y=55")):
    w(b, "%s menos %s, en Y" % (p, q)); w(b + 2, "%s menos %s, en Y" % (q, p)); w(b + 4, "%s menos %s, en X" % (p, q)); w(b + 6, "%s menos %s, en X" % (q, p))
for b, t in ((0xC875, "rival en la vista 1"), (0xC883, "rival en la vista 2"), (0xC891, "bola en la vista 1"), (0xC89F, "bola en la vista 2")):
    v(b, t + ": filas de sprites"); v(b + 1, t + ": columnas de sprites"); v(b + 2, t + ": medio ancho"); v(b + 3, t + ": x del brillo"); v(b + 4, t + ": y del brillo")
    v(b + 5, t + ": 1 si se ve"); v(b + 6, t + ": de que lado estaba dibujado"); v(b + 7, t + ": que dibujo tiene cargado"); v(b + 8, t + ": donde estaba", 2)
    v(b + 0xA, t + ": cuadro par o impar, para parpadear"); v(b + 0xB, t + ": cual de los dos juegos de patrones toca"); v(b + 0xC, t + ": color puesto"); v(b + 0xD, t + ": ancho para el espejo")


def nombre(a):
    if a in V:
        return V[a]
    if 0xC000 <= a < 0xC600:
        return "bufer de la vista: patrones que iran a la VRAM"
    return None


if __name__ == "__main__":
    for a in sorted(V):
        print("0x%04X  %s" % (a, V[a]))
