; ==========================================================================
; Ballblazer - el juego, montado en la RAM
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l08ach:	equ 0x008ac
l0dc0h:	equ 0x00dc0
l36bfh:	equ 0x036bf

; ----------------------------------------------------------------------
; DATOS pagina_cero: Ceros. Al arrancar, 0x1886 pone aqui, en 0x0038, el salto
;   de la interrupcion
;   0x0000..0x0100  (256 bytes)
DATA_pagina_cero:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0000  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0010  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0020  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0030  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0040  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0050  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0060  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0070  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0080  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0090  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 00a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 00b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 00c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 00d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 00e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 00f0  ................

; ======================================================================
; CODIGO 0x0100..0x0103  (3 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ENTRADA =====
; El montador (0xF8ED) y el cargador de la cinta (0xBC25) saltan aqui con los 64 KB de RAM puestos. Ya no hay BIOS: el juego
; habla con el VDP, el PSG y el teclado por los puertos.
; ----------------------------------------------------------------------
entrada:
	jp arranca		;0100

; ----------------------------------------------------------------------
; DATOS variables: Variables del partido, el reloj y los menus
;   (tools/variables.py dice cual es cada una)
;   0x0103..0x0143  (64 bytes)
DATA_variables:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0103  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0113  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0123  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0133  ................

; ----------------------------------------------------------------------
; DATOS punteros_del_titulo: Por que letra de MOYA va lo tecleado (0x034C) y
;   que lista de paginas toca (0x23D7)
;   0x0143..0x0147  (4 bytes)
DATA_punteros_del_titulo:
	defw 0034ch,023d7h	; 0143  -> DATA_moya DATA_paginas_normales

; ----------------------------------------------------------------------
; DATOS variables_2: Mas variables: porterias, puntos del gol, titulo y
;   volumenes de los efectos
;   0x0147..0x01a7  (96 bytes)
DATA_variables_2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0147  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0157  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0167  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0177  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0187  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0197  ................

; ----------------------------------------------------------------------
; DATOS menu_opciones: Los tres rotulos de las opciones (mando de la nave 1,
;   minutos, mando de la nave 2): direccion de sus colores en la VRAM, por que
;   color va, color fijo, filas y bytes
;   0x01a7..0x01b9  (18 bytes)
DATA_menu_opciones:
	defw 02b08h	; 01a7
	defb 000h,0d0h,001h,040h	; 01a9
	defw 02b58h	; 01ad
	defb 000h,070h,002h,050h	; 01af
	defw 02cb8h	; 01b3
	defb 000h,0a0h,001h,040h	; 01b5

; ----------------------------------------------------------------------
; DATOS rueda_de_colores: Los quince colores por los que pasa el rotulo
;   elegido
;   0x01b9..0x01c8  (15 bytes)
DATA_rueda_de_colores:
	defb 010h,040h,060h,0c0h,080h,050h,0d0h,020h,090h,070h,0e0h,030h,0a0h,0b0h,0f0h	; 01b9  .@`..P. .p.0...

; ----------------------------------------------------------------------
; DATOS teclas_ascii: Que letra es cada tecla: nueve filas de la matriz del
;   MSX, ocho teclas por fila (disposicion internacional)
;   0x01c8..0x0210  (72 bytes)
DATA_teclas_ascii:
	defb 030h,031h,032h,033h,034h,035h,036h,037h	; 01c8  01234567
	defb 038h,039h,02dh,03dh,05ch,05bh,05dh,03bh	; 01d0  89-=\[];
	defb 027h,060h,02ch,02eh,02fh,000h,041h,042h	; 01d8  '`,./.AB
	defb 043h,044h,045h,046h,047h,048h,049h,04ah	; 01e0  CDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h	; 01e8  KLMNOPQR
	defb 053h,054h,055h,056h,057h,058h,059h,05ah	; 01f0  STUVWXYZ
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 01f8  ........
	defb 000h,000h,01bh,009h,000h,07fh,000h,00dh	; 0200  ........
	defb 020h,00bh,000h,000h,083h,082h,081h,080h	; 0208   .......

; ----------------------------------------------------------------------
; DATOS palanca_a_rumbo: De las cuatro patillas de direccion del mando (a 0,
;   apretada) a un rumbo: 0 adelante, 1 adelante y a la izquierda, 2
;   izquierda... 7; FF, quieto
;   0x0210..0x0220  (16 bytes)
DATA_palanca_a_rumbo:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,005h,007h,006h,0ffh,003h,001h,002h,0ffh,004h,000h,0ffh	; 0210  ................

; ----------------------------------------------------------------------
; DATOS teclas_nave1: Fila y bit de las teclas de la nave 1: C dispara, X
;   derecha, Z izquierda, A atras, Q adelante
;   0x0220..0x022a  (10 bytes)
DATA_teclas_nave1:
	defb 003h,001h	; 0220
	defb 005h,020h	; 0222
	defb 005h,080h	; 0224
	defb 002h,040h	; 0226
	defb 004h,040h	; 0228

; ----------------------------------------------------------------------
; DATOS teclas_nave2: Fila y bit de las teclas de la nave 2: coma dispara, M
;   derecha, N izquierda, L atras, P adelante
;   0x022a..0x0234  (10 bytes)
DATA_teclas_nave2:
	defb 002h,004h	; 022a
	defb 004h,004h	; 022c
	defb 004h,008h	; 022e
	defb 004h,002h	; 0230
	defb 004h,020h	; 0232

; ----------------------------------------------------------------------
; DATOS mascaras_sin_uso: Ocho mascaras de borde; ninguna instruccion las
;   nombra
;   0x0234..0x023c  (8 bytes)
DATA_mascaras_sin_uso:
	defb 0ffh,080h,0c0h,0e0h,0f0h,0f8h,0fch,0feh	; 0234  ........

; ----------------------------------------------------------------------
; DATOS rampa_sin_uso: De 71 a 0 en 256 pasos; ninguna instruccion la nombra
;   0x023c..0x033c  (256 bytes)
DATA_rampa_sin_uso:
	defb 047h,047h,047h,047h,046h,046h,046h,046h,045h,045h,045h,044h,044h,044h,044h,043h	; 023c  GGGGFFFFEEEDDDDC
	defb 043h,043h,042h,042h,042h,042h,041h,041h,041h,040h,040h,040h,040h,03fh,03fh,03fh	; 024c  CCBBBBAAA@@@@???
	defb 03eh,03eh,03eh,03eh,03dh,03dh,03dh,03ch,03ch,03ch,03ch,03bh,03bh,03bh,03bh,03ah	; 025c  >>>>===<<<<;;;;:
	defb 03ah,03ah,039h,039h,039h,039h,038h,038h,038h,037h,037h,037h,037h,036h,036h,036h	; 026c  ::99998887777666
	defb 035h,035h,035h,035h,034h,034h,034h,033h,033h,033h,033h,032h,032h,032h,031h,031h	; 027c  5555444333322211
	defb 031h,031h,030h,030h,030h,02fh,02fh,02fh,02fh,02eh,02eh,02eh,02eh,02dh,02dh,02dh	; 028c  11000////....---
	defb 02ch,02ch,02ch,02ch,02bh,02bh,02bh,02ah,02ah,02ah,02ah,029h,029h,029h,028h,028h	; 029c  ,,,,+++****)))((
	defb 028h,028h,027h,027h,027h,026h,026h,026h,026h,025h,025h,025h,024h,024h,024h,024h	; 02ac  (('''&&&&%%%$$$$
	defb 023h,023h,023h,023h,022h,022h,022h,021h,021h,021h,021h,020h,020h,020h,01fh,01fh	; 02bc  ####"""!!!!   ..
	defb 01fh,01fh,01eh,01eh,01eh,01dh,01dh,01dh,01dh,01ch,01ch,01ch,01bh,01bh,01bh,01bh	; 02cc  ................
	defb 01ah,01ah,01ah,019h,019h,019h,019h,018h,018h,018h,017h,017h,017h,017h,016h,016h	; 02dc  ................
	defb 016h,016h,015h,015h,015h,014h,014h,014h,014h,013h,013h,013h,012h,012h,012h,012h	; 02ec  ................
	defb 011h,011h,011h,010h,010h,010h,010h,00fh,00fh,00fh,00eh,00eh,00eh,00eh,00dh,00dh	; 02fc  ................
	defb 00dh,00ch,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00ah,00ah,00ah,009h,009h,009h,009h	; 030c  ................
	defb 008h,008h,008h,007h,007h,007h,007h,006h,006h,006h,005h,005h,005h,005h,004h,004h	; 031c  ................
	defb 004h,003h,003h,003h,003h,002h,002h,002h,001h,001h,001h,001h,000h,000h,000h,000h	; 032c  ................

; ----------------------------------------------------------------------
; DATOS por_72_sin_uso: 0, 72, 144... 504; ninguna instruccion la nombra
;   0x033c..0x034c  (16 bytes)
DATA_por_72_sin_uso:
	defw 00000h,00048h,00090h,000d8h,00120h,00168h,001b0h,001f8h	; 033c

; ----------------------------------------------------------------------
; DATOS moya: "MOYA" y un 0: la palabra que, tecleada en el titulo, cambia las
;   paginas de creditos (0x632C)
;   0x034c..0x0351  (5 bytes)
DATA_moya:
	defb 04dh,04fh,059h,041h,000h	; 034c

; ----------------------------------------------------------------------
; DATOS sprites_iniciales: Patron y color de los 30 sprites (0x5D75). Los doce
;   primeros son las tapaderas: patron 0, vacio
;   0x0351..0x038d  (60 bytes)
DATA_sprites_iniciales:
	defb 000h,00eh	; 0351
	defb 000h,00eh	; 0353
	defb 000h,00eh	; 0355
	defb 000h,00eh	; 0357
	defb 000h,00eh	; 0359
	defb 000h,00eh	; 035b
	defb 000h,00eh	; 035d
	defb 000h,00eh	; 035f
	defb 000h,00eh	; 0361
	defb 000h,00eh	; 0363
	defb 000h,00eh	; 0365
	defb 000h,00eh	; 0367
	defb 030h,00ah	; 0369
	defb 034h,00ah	; 036b
	defb 038h,001h	; 036d
	defb 03ch,009h	; 036f
	defb 040h,009h	; 0371
	defb 044h,009h	; 0373
	defb 048h,009h	; 0375
	defb 04ch,009h	; 0377
	defb 050h,009h	; 0379
	defb 054h,001h	; 037b
	defb 058h,00dh	; 037d
	defb 05ch,00dh	; 037f
	defb 060h,00dh	; 0381
	defb 064h,00dh	; 0383
	defb 068h,00dh	; 0385
	defb 06ch,00dh	; 0387
	defb 030h,00ah	; 0389
	defb 034h,00ah	; 038b

; ----------------------------------------------------------------------
; DATOS lista_de_puntos: Los puntos del marcador que hay que hacer parpadear,
;   direccion de cada uno, y sus variables
;   0x038d..0x03b9  (44 bytes)
DATA_lista_de_puntos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 038d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 039d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 03ad  ............

; ----------------------------------------------------------------------
; DATOS cifras: Trece dibujos de 5 filas y 2 columnas para el reloj: 0 a 9,
;   los dos puntos, el punto y el hueco. 130 bytes
;   0x03b9..0x043b  (130 bytes)
DATA_cifras:
	defb 00ch,0cch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,0cch	; 03b9  ..........
	defb 000h,0c0h,00ch,0c0h,000h,0c0h,000h,0c0h,00ch,0cch	; 03c3  ..........
	defb 00ch,0cch,000h,00ch,00ch,0cch,00ch,000h,00ch,0cch	; 03cd  ..........
	defb 00ch,0cch,000h,00ch,00ch,0cch,000h,00ch,00ch,0cch	; 03d7  ..........
	defb 00ch,00ch,00ch,00ch,00ch,0cch,000h,00ch,000h,00ch	; 03e1  ..........
	defb 00ch,0cch,00ch,000h,00ch,0cch,000h,00ch,00ch,0cch	; 03eb  ..........
	defb 00ch,000h,00ch,000h,00ch,0cch,00ch,00ch,00ch,0cch	; 03f5  ..........
	defb 00ch,0cch,000h,00ch,000h,00ch,000h,00ch,000h,00ch	; 03ff  ..........
	defb 00ch,0cch,00ch,00ch,00ch,0cch,00ch,00ch,00ch,0cch	; 0409  ..........
	defb 00ch,0cch,00ch,00ch,00ch,0cch,000h,00ch,000h,00ch	; 0413  ..........
	defb 000h,000h,000h,018h,000h,000h,000h,018h,000h,000h	; 041d  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,018h,000h	; 0427  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0431  ..........

; ----------------------------------------------------------------------
; DATOS puntos_del_marcador: El punto del marcador, 16 x 16: vacio, con la
;   marca de la nave 1 y con la de la nave 2
;   0x043b..0x049b  (96 bytes)
DATA_puntos_del_marcador:
	defb 000h,000h	; 043b
	defb 000h,000h	; 043d
	defb 003h,0f0h	; 043f
	defb 00eh,01ch	; 0441
	defb 008h,004h	; 0443
	defb 018h,006h	; 0445
	defb 010h,002h	; 0447
	defb 010h,002h	; 0449
	defb 010h,002h	; 044b
	defb 010h,002h	; 044d
	defb 018h,006h	; 044f
	defb 008h,004h	; 0451
	defb 00eh,01ch	; 0453
	defb 003h,0f0h	; 0455
	defb 000h,000h	; 0457
	defb 000h,000h	; 0459
	defb 000h,000h	; 045b
	defb 000h,000h	; 045d
	defb 003h,0f0h	; 045f
	defb 00fh,0fch	; 0461
	defb 00fh,03ch	; 0463
	defb 01eh,01eh	; 0465
	defb 01ch,00eh	; 0467
	defb 01fh,03eh	; 0469
	defb 01fh,03eh	; 046b
	defb 01fh,03eh	; 046d
	defb 01fh,03eh	; 046f
	defb 00fh,03ch	; 0471
	defb 00fh,0fch	; 0473
	defb 003h,0f0h	; 0475
	defb 000h,000h	; 0477
	defb 000h,000h	; 0479
	defb 000h,000h	; 047b
	defb 000h,000h	; 047d
	defb 003h,0f0h	; 047f
	defb 00fh,0fch	; 0481
	defb 00fh,03ch	; 0483
	defb 01fh,03eh	; 0485
	defb 01fh,03eh	; 0487
	defb 01fh,03eh	; 0489
	defb 01fh,03eh	; 048b
	defb 01ch,00eh	; 048d
	defb 01eh,01eh	; 048f
	defb 00fh,03ch	; 0491
	defb 00fh,0fch	; 0493
	defb 003h,0f0h	; 0495
	defb 000h,000h	; 0497
	defb 000h,000h	; 0499

; ----------------------------------------------------------------------
; DATOS punto_lleno_sin_uso: Un cuarto punto, macizo; ninguna instruccion lo
;   nombra
;   0x049b..0x04bb  (32 bytes)
DATA_punto_lleno_sin_uso:
	defb 000h,000h	; 049b
	defb 000h,000h	; 049d
	defb 003h,0f0h	; 049f
	defb 00fh,0fch	; 04a1
	defb 00fh,0fch	; 04a3
	defb 01fh,0feh	; 04a5
	defb 01fh,0feh	; 04a7
	defb 01fh,0feh	; 04a9
	defb 01fh,0feh	; 04ab
	defb 01fh,0feh	; 04ad
	defb 01fh,0feh	; 04af
	defb 00fh,0fch	; 04b1
	defb 00fh,0fch	; 04b3
	defb 003h,0f0h	; 04b5
	defb 000h,000h	; 04b7
	defb 000h,000h	; 04b9

; ----------------------------------------------------------------------
; DATOS rotulo_prorroga: El rotulo que se alterna con el hueco del reloj en la
;   prorroga: 48 x 16
;   0x04bb..0x051b  (96 bytes)
DATA_rotulo_prorroga:
	defb 000h,000h,000h,000h,000h,000h	; 04bb
	defb 000h,000h,000h,000h,000h,000h	; 04c1
	defb 03fh,0f3h,0cfh,03fh,0f3h,0ffh	; 04c7
	defb 03ch,0f3h,0cfh,03fh,003h,0cfh	; 04cd
	defb 03ch,0f3h,0ffh,03fh,0c3h,0ffh	; 04d3
	defb 03ch,0f0h,0fch,03fh,003h,0fch	; 04d9
	defb 03fh,0f0h,030h,03fh,0f3h,0cfh	; 04df
	defb 000h,000h,000h,000h,000h,000h	; 04e5
	defb 000h,000h,000h,000h,000h,000h	; 04eb
	defb 03fh,0fch,0f3h,0c0h,0f3h,0ffh	; 04f1
	defb 003h,0c0h,0f3h,0f3h,0f3h,0c0h	; 04f7
	defb 003h,0c0h,0f3h,0ffh,0f3h,0fch	; 04fd
	defb 003h,0c0h,0f3h,0cch,0f3h,0c0h	; 0503
	defb 003h,0c0h,0f3h,0c0h,0f3h,0ffh	; 0509
	defb 000h,000h,000h,000h,000h,000h	; 050f
	defb 000h,000h,000h,000h,000h,000h	; 0515

; ----------------------------------------------------------------------
; DATOS letras: 96 letras de 8 x 8, del espacio (0x20) al 0x7F
;   0x051b..0x081b  (768 bytes)
DATA_letras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 051b  ........
	defb 000h,018h,018h,018h,018h,000h,018h,000h	; 0523  ........
	defb 000h,066h,066h,066h,000h,000h,000h,000h	; 052b  .fff....
	defb 000h,066h,0ffh,066h,066h,0ffh,066h,000h	; 0533  .f.ff.f.
	defb 018h,03eh,060h,03ch,006h,07ch,018h,000h	; 053b  .>`<.|..
	defb 000h,066h,06ch,018h,030h,066h,046h,000h	; 0543  .fl.0fF.
	defb 01ch,036h,01ch,038h,06fh,066h,03bh,000h	; 054b  .6.8of;.
	defb 000h,018h,018h,018h,000h,000h,000h,000h	; 0553  ........
	defb 000h,00eh,01ch,018h,018h,01ch,00eh,000h	; 055b  ........
	defb 000h,070h,038h,018h,018h,038h,070h,000h	; 0563  .p8..8p.
	defb 000h,066h,03ch,0ffh,03ch,066h,000h,000h	; 056b  .f<.<f..
	defb 000h,018h,018h,07eh,018h,018h,000h,000h	; 0573  ...~....
	defb 000h,000h,000h,000h,000h,018h,018h,030h	; 057b  .......0
	defb 000h,000h,000h,07eh,000h,000h,000h,000h	; 0583  ...~....
	defb 000h,000h,000h,000h,000h,018h,018h,000h	; 058b  ........
	defb 000h,006h,00ch,018h,030h,060h,040h,000h	; 0593  ....0`@.
	defb 000h,03ch,066h,06eh,076h,066h,03ch,000h	; 059b  .<fnvf<.
	defb 000h,018h,038h,018h,018h,018h,07eh,000h	; 05a3  ..8...~.
	defb 000h,03ch,066h,00ch,018h,030h,07eh,000h	; 05ab  .<f..0~.
	defb 000h,07eh,00ch,018h,00ch,066h,03ch,000h	; 05b3  .~...f<.
	defb 000h,00ch,01ch,03ch,06ch,07eh,00ch,000h	; 05bb  ...<l~..
	defb 000h,07eh,060h,07ch,006h,066h,03ch,000h	; 05c3  .~`|.f<.
	defb 000h,03ch,060h,07ch,066h,066h,03ch,000h	; 05cb  .<`|ff<.
	defb 000h,07eh,006h,00ch,018h,030h,030h,000h	; 05d3  .~...00.
	defb 000h,03ch,066h,03ch,066h,066h,03ch,000h	; 05db  .<f<ff<.
	defb 000h,03ch,066h,03eh,006h,00ch,038h,000h	; 05e3  .<f>..8.
	defb 000h,000h,018h,018h,000h,018h,018h,000h	; 05eb  ........
	defb 000h,000h,018h,018h,000h,018h,018h,030h	; 05f3  .......0
	defb 006h,00ch,018h,030h,018h,00ch,006h,000h	; 05fb  ...0....
	defb 000h,000h,07eh,000h,000h,07eh,000h,000h	; 0603  ..~..~..
	defb 060h,030h,018h,00ch,018h,030h,060h,000h	; 060b  `0...0`.
	defb 000h,03ch,066h,00ch,018h,000h,018h,000h	; 0613  .<f.....
	defb 000h,03ch,066h,06eh,06eh,060h,03eh,000h	; 061b  .<fnn`>.
	defb 000h,018h,03ch,066h,066h,07eh,066h,000h	; 0623  ..<ff~f.
	defb 000h,07ch,066h,07ch,066h,066h,07ch,000h	; 062b  .|f|ff|.
	defb 000h,03ch,066h,060h,060h,066h,03ch,000h	; 0633  .<f``f<.
	defb 000h,078h,06ch,066h,066h,06ch,078h,000h	; 063b  .xlfflx.
	defb 000h,07eh,060h,07ch,060h,060h,07eh,000h	; 0643  .~`|``~.
	defb 000h,07eh,060h,07ch,060h,060h,060h,000h	; 064b  .~`|```.
	defb 000h,03eh,060h,060h,06eh,066h,03eh,000h	; 0653  .>``nf>.
	defb 000h,066h,066h,07eh,066h,066h,066h,000h	; 065b  .ff~fff.
	defb 000h,07eh,018h,018h,018h,018h,07eh,000h	; 0663  .~....~.
	defb 000h,006h,006h,006h,006h,066h,03ch,000h	; 066b  .....f<.
	defb 000h,066h,06ch,078h,078h,06ch,066h,000h	; 0673  .flxxlf.
	defb 000h,060h,060h,060h,060h,060h,07eh,000h	; 067b  .`````~.
	defb 000h,063h,077h,07fh,06bh,063h,063h,000h	; 0683  .cw.kcc.
	defb 000h,066h,076h,07eh,07eh,06eh,066h,000h	; 068b  .fv~~nf.
	defb 000h,03ch,066h,066h,066h,066h,03ch,000h	; 0693  .<ffff<.
	defb 000h,07ch,066h,066h,07ch,060h,060h,000h	; 069b  .|ff|``.
	defb 000h,03ch,066h,066h,066h,06ch,036h,000h	; 06a3  .<fffl6.
	defb 000h,07ch,066h,066h,07ch,06ch,066h,000h	; 06ab  .|ff|lf.
	defb 000h,03ch,060h,03ch,006h,006h,03ch,000h	; 06b3  .<`<..<.
	defb 000h,07eh,018h,018h,018h,018h,018h,000h	; 06bb  .~......
	defb 000h,066h,066h,066h,066h,066h,07eh,000h	; 06c3  .fffff~.
	defb 000h,066h,066h,066h,066h,03ch,018h,000h	; 06cb  .ffff<..
	defb 000h,063h,063h,06bh,07fh,077h,063h,000h	; 06d3  .cck.wc.
	defb 000h,066h,066h,03ch,03ch,066h,066h,000h	; 06db  .ff<<ff.
	defb 000h,066h,066h,03ch,018h,018h,018h,000h	; 06e3  .ff<....
	defb 000h,07eh,00ch,018h,030h,060h,07eh,000h	; 06eb  .~..0`~.
	defb 000h,01eh,018h,018h,018h,018h,01eh,000h	; 06f3  ........
	defb 000h,040h,060h,030h,018h,00ch,006h,000h	; 06fb  .@`0....
	defb 000h,078h,018h,018h,018h,018h,078h,000h	; 0703  .x....x.
	defb 000h,008h,01ch,036h,063h,000h,000h,000h	; 070b  ...6c...
	defb 000h,000h,000h,000h,000h,000h,0ffh,000h	; 0713  ........
	defb 000h,018h,03ch,07eh,07eh,03ch,018h,000h	; 071b  ..<~~<..
	defb 000h,000h,03ch,006h,03eh,066h,03eh,000h	; 0723  ..<.>f>.
	defb 000h,060h,060h,07ch,066h,066h,07ch,000h	; 072b  .``|ff|.
	defb 000h,000h,03ch,060h,060h,060h,03ch,000h	; 0733  ..<```<.
	defb 000h,006h,006h,03eh,066h,066h,03eh,000h	; 073b  ...>ff>.
	defb 000h,000h,03ch,066h,07eh,060h,03ch,000h	; 0743  ..<f~`<.
	defb 000h,00eh,018h,03eh,018h,018h,018h,000h	; 074b  ...>....
	defb 000h,000h,03eh,066h,066h,03eh,006h,07ch	; 0753  ..>ff>.|
	defb 000h,060h,060h,07ch,066h,066h,066h,000h	; 075b  .``|fff.
	defb 000h,018h,000h,038h,018h,018h,03ch,000h	; 0763  ...8..<.
	defb 000h,006h,000h,006h,006h,006h,006h,03ch	; 076b  .......<
	defb 000h,060h,060h,06ch,078h,06ch,066h,000h	; 0773  .``lxlf.
	defb 000h,038h,018h,018h,018h,018h,03ch,000h	; 077b  .8....<.
	defb 000h,000h,066h,07fh,07fh,06bh,063h,000h	; 0783  ..f..kc.
	defb 000h,000h,07ch,066h,066h,066h,066h,000h	; 078b  ..|ffff.
	defb 000h,000h,03ch,066h,066h,066h,03ch,000h	; 0793  ..<fff<.
	defb 000h,000h,07ch,066h,066h,07ch,060h,060h	; 079b  ..|ff|``
	defb 000h,000h,03eh,066h,066h,03eh,006h,006h	; 07a3  ..>ff>..
	defb 000h,000h,07ch,066h,060h,060h,060h,000h	; 07ab  ..|f```.
	defb 000h,000h,03eh,060h,03ch,006h,07ch,000h	; 07b3  ..>`<.|.
	defb 000h,018h,07eh,018h,018h,018h,00eh,000h	; 07bb  ..~.....
	defb 000h,000h,066h,066h,066h,066h,03eh,000h	; 07c3  ..ffff>.
	defb 000h,000h,066h,066h,066h,03ch,018h,000h	; 07cb  ..fff<..
	defb 000h,000h,063h,06bh,07fh,03eh,036h,000h	; 07d3  ..ck.>6.
	defb 000h,000h,066h,03ch,018h,03ch,066h,000h	; 07db  ..f<.<f.
	defb 000h,000h,066h,066h,066h,03eh,00ch,078h	; 07e3  ..fff>.x
	defb 000h,000h,07eh,00ch,018h,030h,07eh,000h	; 07eb  ..~..0~.
	defb 000h,018h,03ch,07eh,07eh,018h,03ch,000h	; 07f3  ..<~~.<.
	defb 018h,018h,018h,018h,018h,018h,018h,018h	; 07fb  ........
	defb 000h,07eh,078h,07ch,06eh,066h,006h,000h	; 0803  .~x|nf..
	defb 008h,018h,038h,078h,038h,018h,008h,000h	; 080b  ..8x8...
	defb 010h,018h,01ch,01eh,01ch,018h,010h,000h	; 0813  ........

; ======================================================================
; CODIGO 0x081b..0x0840  (37 bytes)
; ======================================================================


azar:		; Numero al azar en A y en 0x0840: mezcla el registro R con los bytes de la pagina 0, uno detras de otro
	push hl			;081b
	ld hl,00840h		;081c   ; HL -> numero al azar
	and (hl)			;081f   ; parte de lo que quede de los numeros anteriores
	ld (00840h),a		;0820   ; guarda: numero al azar
	ld a,r		;0823   ; el contador de refresco del Z80: cambia con cada instruccion
	and 07fh		;0825
	add a,(hl)			;0827   ; mas: numero al azar
	ld (00840h),a		;0828   ; guarda: numero al azar
	ld hl,(00842h)		;082b   ; lee: por que byte de la pagina 0 va la mezcla del azar (+0)
	inc hl			;082e   ; el siguiente byte de los 1.024 primeros de la RAM
	ld a,h			;082f
	and 003h		;0830   ; al pasar de 0x03FF vuelve a 0
	ld h,a			;0832
	ld (00842h),hl		;0833   ; guarda: por que byte de la pagina 0 va la mezcla del azar (+0)
	ld a,(hl)			;0836
	ld hl,00840h		;0837   ; HL -> numero al azar
	add a,(hl)			;083a   ; y ese byte tambien entra en la suma
	ld (00840h),a		;083b   ; guarda: numero al azar
	pop hl			;083e
	ret			;083f

; ----------------------------------------------------------------------
; DATOS azar_vars: El numero al azar, uno sin uso y el puntero que recorre la
;   pagina 0
;   0x0840..0x0844  (4 bytes)
DATA_azar_vars:
	defb 000h,000h,000h,000h	; 0840

; ======================================================================
; CODIGO 0x0844..0x0afb  (695 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ARRANQUE Y BUCLE DE DIBUJO =====
; El programa va en dos mitades. Este bucle solo dibuja, tan deprisa como puede. Las reglas, el reloj, los droides y el sonido van en
; la interrupcion (0x18B2), una vez por cuadro. Por eso el partido no se frena cuando el dibujo va lento.
; ----------------------------------------------------------------------
arranca:
	ld sp,0f000h		;0844
	ld a,063h		;0847   ; registro 1 del VDP: pantalla encendida, interrupcion, sprites de 16 x 16 ampliados al doble
	out (099h),a		;0849
	ld a,081h		;084b
	out (099h),a		;084d
	ld hl,00000h		;084f   ; los 6 KB de patrones, a cero
	ld bc,01800h		;0852
	ld e,000h		;0855
	call rellena_vram		;0857   ; bC bytes E desde la direccion HL de la VRAM
	ld hl,0c000h		;085a   ; variables y buferes, de 0xC000 a 0xC8AC
	ld (hl),000h		;085d   ; guarda: bufer de la vista: patrones que iran a la VRAM
	ld de,0c001h		;085f   ; DE -> bufer de la vista: patrones que iran a la VRAM
	ld bc,l08ach		;0862
	ldir		;0865
	call colores_de_la_pantalla		;0867   ; los colores de toda la pantalla
	call prepara_los_sprites		;086a   ; los sprites, fuera
	xor a			;086d
	ld (0010ch),a		;086e   ; guarda: demostracion: distinto de 0 si la partida la puso RETURN
	call al_saque		;0871   ; las naves y la bola en su sitio
	ld a,002h		;0874
	ld (00105h),a		;0876   ; guarda: solo se escribe
	ld a,0c0h		;0879
	ld (00128h),a		;087b   ; guarda: lo que dura la pantalla de opciones (C0)
	ld a,001h		;087e   ; se empieza en el titulo
	ld (00103h),a		;0880   ; guarda: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	ld a,003h		;0883   ; tres minutos de partido
	ld (0016bh),a		;0885   ; guarda: minutos del partido, de 1 a 9
	xor a			;0888
	ld (00168h),a		;0889   ; guarda: paso del fundido del titulo
	ld (0016ah),a		;088c   ; guarda: cuadros que se queda la pagina del titulo
	ld hl,00000h		;088f
	ld (0011ah),hl		;0892   ; guarda: cuenta atras hasta el RETURN automatico de la demostracion (+0)
	call instala_la_interrupcion		;0895   ; la interrupcion es nuestra
bucle_dibujo:		; Una vuelta: mira si hay que girar alguna nave y dibuja las dos vistas
	ld a,(0c70ch)		;0898   ; lee: hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	ld c,a			;089b
	ld a,(0c711h)		;089c   ; lee: hacia donde tiene que mirar la nave 1
	cp c			;089f   ; compara hacia donde mira y hacia donde tendria que mirar la nave 1
	jr z,contadores_sin_uso_1		;08a0
	ld (0c70ch),a		;08a2   ; un cuarto de vuelta, de golpe, entre dos dibujos
	call son_giro		;08a5
	ld a,(0010bh)		;08a8   ; lee: el dibujo ha girado una nave; nadie decide nada con el
	dec a			;08ab
L_08AC:
	ld (0010bh),a		;08ac   ; guarda: el dibujo ha girado una nave; nadie decide nada con el
	ld a,(0010dh)		;08af   ; lee: pausa: distinto de 0, parado
	ld c,a			;08b2
contadores_sin_uso_1:
	ld a,(0c717h)		;08b3   ; lee: la nave 1 ha marcado o ha ganado: luces en su vista
	and a			;08b6   ; de aqui a 0x08D5 se llevan dos contadores que ninguna otra rutina mira
	jp p,L_08C1		;08b7
	xor c			;08ba
	jp p,L_08C1		;08bb
	ld (0c715h),a		;08be   ; guarda: contador del original que aqui no pinta nada
L_08C1:
	ld a,(0c715h)		;08c1   ; lee: contador del original que aqui no pinta nada
	and a			;08c4
	jp p,L_08CD		;08c5
	sub 008h		;08c8
	ld (0c715h),a		;08ca   ; guarda: contador del original que aqui no pinta nada
L_08CD:
	ld a,(0c716h)		;08cd   ; lee: contador del original que aqui no pinta nada
	and a			;08d0
	jp p,L_08D8		;08d1
	dec a			;08d4
	ld (0c716h),a		;08d5   ; guarda: contador del original que aqui no pinta nada
L_08D8:
	ld a,(0c78ah)		;08d8   ; lee: hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	ld c,a			;08db
	ld a,(0c78fh)		;08dc   ; lee: hacia donde tiene que mirar la nave 2
	cp c			;08df   ; lo mismo con la nave 2
	jr z,contadores_sin_uso_2		;08e0
	ld (0c78ah),a		;08e2   ; guarda: hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	call son_giro		;08e5
	ld a,(0010bh)		;08e8   ; lee: el dibujo ha girado una nave; nadie decide nada con el
	dec a			;08eb
	ld (0010bh),a		;08ec   ; guarda: el dibujo ha girado una nave; nadie decide nada con el
	ld a,(0010dh)		;08ef   ; lee: pausa: distinto de 0, parado
	ld c,a			;08f2
contadores_sin_uso_2:
	ld a,(0c795h)		;08f3   ; lee: la nave 2 ha marcado o ha ganado: luces en su vista
	and a			;08f6
	jp p,L_0901		;08f7
	xor c			;08fa
	jp p,L_0901		;08fb
	ld (0c793h),a		;08fe   ; guarda: contador del original que aqui no pinta nada
L_0901:
	ld a,(0c793h)		;0901   ; lee: contador del original que aqui no pinta nada
	and a			;0904
	jp p,L_090D		;0905
	sub 008h		;0908
	ld (0c793h),a		;090a   ; guarda: contador del original que aqui no pinta nada
L_090D:
	ld a,(0c794h)		;090d   ; lee: contador del original que aqui no pinta nada
	and a			;0910
	jp p,a_dibujar		;0911
	dec a			;0914
	ld (0c794h),a		;0915   ; guarda: contador del original que aqui no pinta nada
a_dibujar:
	call dibuja_todo		;0918   ; las dos vistas
	jp bucle_dibujo		;091b   ; y otra vez, sin esperar a nada

; ----------------------------------------------------------------------
; ===== UN PASO DEL JUEGO, POR INTERRUPCION =====
; ----------------------------------------------------------------------
cada_interrupcion:		; Con cerrojo: si el paso anterior no ha terminado, este cuadro se pierde
	ld a,(0010ah)		;091e   ; lee: cerrojo: 0, el paso anterior ha terminado
	or a			;0921
	jp nz,cerrojo_negativo		;0922
	ld hl,0010ah		;0925   ; HL -> cerrojo: 0, el paso anterior ha terminado
	dec (hl)			;0928   ; echa el cerrojo; 0x0A10 lo quita
	call un_paso		;0929   ; mandos, demostracion, pausa, estado del partido, reloj, movimiento y sonido
	jp fin_del_paso		;092c
cerrojo_negativo:
	jp m,fin_del_paso		;092f
	ld hl,0010ah		;0932   ; HL -> cerrojo: 0, el paso anterior ha terminado
	dec (hl)			;0935   ; uno menos: cerrojo: 0, el paso anterior ha terminado
fin_del_paso:
	ret			;0936
un_paso:		; Mandos, demostracion, pausa, estado del partido, reloj, movimiento y sonido
	call lee_los_mandos		;0937   ; los dos mandos y el teclado
	ld a,(0010ch)		;093a   ; lee: demostracion: distinto de 0 si la partida la puso RETURN
	and a			;093d
	jr z,mira_la_pausa		;093e   ; sin demostracion no hay nada que cortar
	ld a,(00116h)		;0940   ; lee: tecla recien apretada, en ASCII; FF, ninguna
	cp 0ffh		;0943   ; en la demostracion, cualquier tecla...
	jr z,mira_la_pausa		;0945
	ld a,(00103h)		;0947   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 002h		;094a   ; salvo en la pantalla de opciones
	jr nz,mira_la_pausa		;094c
	ld a,053h		;094e   ; vale por una S con la pausa puesta: 0x0976 la lleva al titulo
	ld (00116h),a		;0950   ; guarda: tecla recien apretada, en ASCII; FF, ninguna
	xor a			;0953
	ld (0010ch),a		;0954   ; guarda: demostracion: distinto de 0 si la partida la puso RETURN
	ld a,(00120h)		;0957   ; lo que valga el permiso de pausa
	ld (0010dh),a		;095a   ; guarda: pausa: distinto de 0, parado
	ld a,003h		;095d   ; tres minutos y las dos naves al teclado
	ld (0016bh),a		;095f   ; guarda: minutos del partido, de 1 a 9
	xor a			;0962
	ld (0c71bh),a		;0963   ; guarda: quien lleva la nave 1: 0 teclado, 1 mando, 2 a 10 droide 1 a 9
	ld (0c799h),a		;0966   ; guarda: quien lleva la nave 2: 0 teclado, 1 mando, 2 a 10 droide 1 a 9
mira_la_pausa:
	ld a,(0010dh)		;0969   ; lee: pausa: distinto de 0, parado
	and a			;096c
	jr z,empieza_la_pausa		;096d   ; sin pausa
	ld a,(00116h)		;096f   ; lee: tecla recien apretada, en ASCII; FF, ninguna
	cp 053h		;0972   ; en pausa, la S...
	jr nz,sigue_en_pausa		;0974
	ld a,001h		;0976   ; vuelve al titulo
	ld (00103h),a		;0978   ; guarda: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	xor a			;097b
	ld (00120h),a		;097c   ; guarda: se permite la pausa (distinto de 0 en el partido)
	ld (00116h),a		;097f   ; guarda: tecla recien apretada, en ASCII; FF, ninguna
	call instala_la_interrupcion		;0982
	call limpia_el_marcador		;0985   ; las dos filas de letras del centro, en blanco y con sus colores
	ld hl,0ffffh		;0988   ; y la bola se queda fuera de la vista
	ld (0c7fdh),hl		;098b   ; guarda: X de la bola, 1/256 de casilla
	jr quita_la_pausa		;098e
sigue_en_pausa:
	ld a,(00116h)		;0990   ; lee: tecla recien apretada, en ASCII; FF, ninguna
	cp 0ffh		;0993   ; sigue parado mientras no se pulse nada
	jp z,suelta_el_cerrojo		;0995
	xor a			;0998   ; cualquier otra tecla quita la pausa
	ld (0010dh),a		;0999   ; guarda: pausa: distinto de 0, parado
	jp suelta_el_cerrojo		;099c
quita_la_pausa:
	xor a			;099f
	ld (0010dh),a		;09a0   ; guarda: pausa: distinto de 0, parado
	jr segun_se_juegue		;09a3
empieza_la_pausa:
	ld a,(00116h)		;09a5   ; lee: tecla recien apretada, en ASCII; FF, ninguna
	cp 048h		;09a8   ; la H
	jr nz,segun_se_juegue		;09aa
	ld a,(00120h)		;09ac   ; lee: se permite la pausa (distinto de 0 en el partido)
	and a			;09af   ; solo dentro del partido
	jr z,segun_se_juegue		;09b0
	ld (0010dh),a		;09b2   ; todo parado desde el siguiente cuadro
	call sonido		;09b5
	jp suelta_el_cerrojo		;09b8
segun_se_juegue:
	ld a,(00103h)		;09bb   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 080h		;09be   ; no se esta jugando: titulo, saque, gol o final
	jr nz,L_09C7		;09c0
	call segun_el_estado		;09c2
	jr L_09E6		;09c5
L_09C7:
	ld a,(00103h)		;09c7   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 040h		;09ca   ; en la prorroga no hay reloj
	jr nz,L_09E6		;09cc
	call baja_el_reloj		;09ce   ; un cincuentavo de segundo menos
	ld a,(00114h)		;09d1   ; lee: reloj: un bit por cifra que no es cero; todo a cero, tiempo cumplido
	and 013h		;09d4   ; quedan minutos, decimas o cincuentavos
	jr nz,L_09E6		;09d6
	ld hl,00112h		;09d8   ; HL -> reloj: decenas de segundo
	ld b,a			;09db
	ld a,(00111h)		;09dc   ; lee: reloj: segundos
	and a			;09df
	ld a,b			;09e0
	jr nz,L_09E5		;09e1
	ld a,001h		;09e3
L_09E5:
	cp (hl)			;09e5
L_09E6:
	ld a,(00114h)		;09e6   ; lee: reloj: un bit por cifra que no es cero; todo a cero, tiempo cumplido
	ld c,a			;09e9
	ld a,(00103h)		;09ea   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 049h		;09ed
	or c			;09ef   ; las cinco cifras a cero, y ni titulo ni final ni prorroga
	call z,se_acaba_el_tiempo		;09f0   ; se acabo el tiempo
	ld a,(00103h)		;09f3   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 040h		;09f6
	call nz,parpadea_prorroga		;09f8   ; parpadea el rotulo de la prorroga
	ld a,(0010bh)		;09fb   ; lee: el dibujo ha girado una nave; nadie decide nada con el
	and a			;09fe
	jr z,L_0A05		;09ff
	xor a			;0a01
	ld (0010bh),a		;0a02   ; guarda: el dibujo ha girado una nave; nadie decide nada con el
L_0A05:
	ld a,001h		;0a05
	ld (00179h),a		;0a07   ; el movimiento
	call mueve		;0a0a   ; giros, palancas, captura, disparo, rozamiento, paredes, choques y goles
	call sonido		;0a0d   ; el sonido
suelta_el_cerrojo:
	ld hl,0010ah		;0a10   ; HL -> cerrojo: 0, el paso anterior ha terminado
	inc (hl)			;0a13   ; uno mas: cerrojo: 0, el paso anterior ha terminado
	ret			;0a14
baja_el_reloj:		; Cinco cifras en cadena: cincuentavos, decimas, segundos, decenas y minutos. Cada una que se agota pide prestado a la siguiente
	ld a,(00114h)		;0a15   ; se trabaja con los cinco avisos en A'
	ex af,af'			;0a18
	ld a,(0010fh)		;0a19   ; lee: reloj: cincuentavos
	dec a			;0a1c
	and a			;0a1d
	jr nz,cincuentavos		;0a1e
	ex af,af'			;0a20
	and 0feh		;0a21
	ex af,af'			;0a23
	jr no_se_agota		;0a24
cincuentavos:
	cp 0ffh		;0a26
	jr nz,no_se_agota		;0a28
	ex af,af'			;0a2a
	or 001h		;0a2b
	ex af,af'			;0a2d
	ld a,004h		;0a2e   ; de 4 a 0: cinco interrupciones por decima. El reloj cuenta 50 por segundo aunque el MSX vaya a 60
	scf			;0a30
	jr guarda_los_cincuentavos		;0a31
no_se_agota:
	and a			;0a33
guarda_los_cincuentavos:
	ld (0010fh),a		;0a34   ; guarda: reloj: cincuentavos
	push af			;0a37
	ex af,af'			;0a38
	ld b,a			;0a39
	pop af			;0a3a
	ld a,b			;0a3b
	jr c,decimas		;0a3c   ; no ha pasado por cero: acabado
	ld (00114h),a		;0a3e   ; guarda: reloj: un bit por cifra que no es cero; todo a cero, tiempo cumplido
	ret			;0a41
decimas:
	ex af,af'			;0a42
	ld a,(00110h)		;0a43   ; lee: reloj: decimas
	dec a			;0a46
	and a			;0a47
	jr nz,decimas_2		;0a48
	ex af,af'			;0a4a
	and 0fdh		;0a4b
	ex af,af'			;0a4d
	jr decimas_3		;0a4e
decimas_2:
	cp 0ffh		;0a50
	jr nz,decimas_3		;0a52
	ex af,af'			;0a54
	or 002h		;0a55
	ex af,af'			;0a57
	ld a,009h		;0a58   ; de 9 a 0, las decimas
	scf			;0a5a
	jr guarda_las_decimas		;0a5b
decimas_3:
	and a			;0a5d
guarda_las_decimas:
	ld (00110h),a		;0a5e   ; guarda: reloj: decimas
	push af			;0a61
	ex af,af'			;0a62
	ld b,a			;0a63
	pop af			;0a64
	ld a,b			;0a65
	jr c,segundos		;0a66
	ld (00114h),a		;0a68   ; guarda: reloj: un bit por cifra que no es cero; todo a cero, tiempo cumplido
	and 0feh		;0a6b
	jr nz,a_pintar_decimas		;0a6d
	ld (00114h),a		;0a6f   ; guarda: reloj: un bit por cifra que no es cero; todo a cero, tiempo cumplido
a_pintar_decimas:
	jp pinta_decimas		;0a72
segundos:
	ex af,af'			;0a75
	ld a,(00111h)		;0a76   ; lee: reloj: segundos
	dec a			;0a79
	and a			;0a7a
	jr nz,segundos_2		;0a7b
	ex af,af'			;0a7d
	and 0fbh		;0a7e
	ex af,af'			;0a80
	jr segundos_3		;0a81
segundos_2:
	cp 0ffh		;0a83
	jr nz,segundos_3		;0a85
	ex af,af'			;0a87
	or 004h		;0a88
	ex af,af'			;0a8a
	ld a,009h		;0a8b   ; de 9 a 0, los segundos
	scf			;0a8d
	jr guarda_los_segundos		;0a8e
segundos_3:
	and a			;0a90
guarda_los_segundos:
	ld (00111h),a		;0a91   ; guarda: reloj: segundos
	push af			;0a94
	ex af,af'			;0a95
	ld b,a			;0a96
	pop af			;0a97
	ld a,b			;0a98
	jr c,decenas		;0a99
	ld (00114h),a		;0a9b   ; guarda: reloj: un bit por cifra que no es cero; todo a cero, tiempo cumplido
	jp pinta_segundos		;0a9e
decenas:
	ex af,af'			;0aa1
	ld a,(00112h)		;0aa2   ; lee: reloj: decenas de segundo
	dec a			;0aa5
	and a			;0aa6
	jr nz,decenas_2		;0aa7
	ex af,af'			;0aa9
	and 0f7h		;0aaa
	ex af,af'			;0aac
	jr decenas_3		;0aad
decenas_2:
	cp 0ffh		;0aaf
	jr nz,decenas_3		;0ab1
	ex af,af'			;0ab3
	or 008h		;0ab4
	ex af,af'			;0ab6
	ld a,005h		;0ab7   ; de 5 a 0, las decenas
	scf			;0ab9
	jr guarda_las_decenas		;0aba
decenas_3:
	and a			;0abc
guarda_las_decenas:
	ld (00112h),a		;0abd   ; guarda: reloj: decenas de segundo
	push af			;0ac0
	ex af,af'			;0ac1
	ld b,a			;0ac2
	pop af			;0ac3
	ld a,b			;0ac4
	jr c,minutos		;0ac5
	ld (00114h),a		;0ac7   ; guarda: reloj: un bit por cifra que no es cero; todo a cero, tiempo cumplido
	jp pinta_decenas		;0aca
minutos:
	ex af,af'			;0acd
	ld a,(00113h)		;0ace   ; lee: reloj: minutos
	dec a			;0ad1
	and a			;0ad2
	jr nz,minutos_2		;0ad3
	ex af,af'			;0ad5
	and 0efh		;0ad6
	ex af,af'			;0ad8
	jr minutos_3		;0ad9
minutos_2:
	cp 0ffh		;0adb
	jr nz,minutos_3		;0add
	ex af,af'			;0adf
	or 010h		;0ae0
	ex af,af'			;0ae2
	ld a,009h		;0ae3   ; los minutos
	scf			;0ae5
	jr guarda_los_minutos		;0ae6
minutos_3:
	and a			;0ae8
guarda_los_minutos:
	ld (00113h),a		;0ae9   ; guarda: reloj: minutos
	push af			;0aec
	ex af,af'			;0aed
	ld b,a			;0aee
	pop af			;0aef
	ld a,b			;0af0
	ld (00114h),a		;0af1   ; guarda: reloj: un bit por cifra que no es cero; todo a cero, tiempo cumplido
	ld hl,00115h		;0af4   ; HL -> cuenta de minutos gastados; solo se escribe
	inc (hl)			;0af7   ; uno mas: cuenta de minutos gastados; solo se escribe
	jp pinta_minutos		;0af8

; ----------------------------------------------------------------------
; DATOS media_porteria: Medio ancho de la porteria segun los goles que lleva
;   el que la ataca, de 0 a 7, en 1/256 de casilla: 1,25; 0,75; 0,5; 0,375;
;   0,3125; 0,28; 0,27 y 0,25 casillas
;   0x0afb..0x0b0b  (16 bytes)
DATA_media_porteria:
	defw 00140h,000c0h,00080h,00060h,00050h,00048h,00044h,00040h	; 0afb

; ======================================================================
; CODIGO 0x0b0b..0x10f6  (1515 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== SAQUE =====
; El campo mide 21 casillas de ancho (X) y 55 de largo (Y). Las posiciones son de 24 bits: casilla, 1/256 y 1/65536.
; ----------------------------------------------------------------------
partido_nuevo:		; Marcador, goles y reloj
	call pon_el_reloj		;0b0b   ; los minutos elegidos y lo demas a cero
	ld a,0ffh		;0b0e
	ld (00115h),a		;0b10   ; guarda: cuenta de minutos gastados; solo se escribe
	xor a			;0b13
	ld (0c719h),a		;0b14   ; guarda: puntos de la nave 1
	ld (0c797h),a		;0b17   ; guarda: puntos de la nave 2
	ld (0c71ah),a		;0b1a   ; guarda: goles de la nave 1, hasta 7: estrechan la porteria que ataca
	ld (0c798h),a		;0b1d   ; guarda: goles de la nave 2, hasta 7: estrechan la porteria que ataca
	ld (00175h),a		;0b20   ; guarda: cuadros que le quedan al parpadeo del marcador
al_saque:		; Las naves y las porterias en su sitio, y la bola en un lateral
	xor a			;0b23
	ld (0c717h),a		;0b24   ; guarda: la nave 1 ha marcado o ha ganado: luces en su vista
	ld (0c795h),a		;0b27   ; guarda: la nave 2 ha marcado o ha ganado: luces en su vista
	ld (0c718h),a		;0b2a   ; guarda: FF si gana la nave 1
	ld (0c796h),a		;0b2d   ; guarda: FF si gana la nave 2
	ld (0c716h),a		;0b30   ; guarda: contador del original que aqui no pinta nada
	ld (0c794h),a		;0b33   ; guarda: contador del original que aqui no pinta nada
	ld (0c715h),a		;0b36   ; guarda: contador del original que aqui no pinta nada
	ld (0c793h),a		;0b39   ; guarda: contador del original que aqui no pinta nada
	ld (00175h),a		;0b3c   ; guarda: cuadros que le quedan al parpadeo del marcador
	ld (00121h),a		;0b3f   ; guarda: cuenta atras del final del partido
	ld hl,00a80h		;0b42   ; X = 10,5: el centro
	ld (0c701h),hl		;0b45   ; guarda: X de la nave 1, 1/256 de casilla
	ld (0c700h),a		;0b48   ; guarda: X de la nave 1, 1/65536
	ld (0c77fh),hl		;0b4b   ; guarda: X de la nave 2, 1/256 de casilla
	ld (0c77eh),a		;0b4e   ; guarda: X de la nave 2, 1/65536
	ld hl,l0dc0h		;0b51   ; Y = 13,75 la nave 1 y 41,25 la nave 2
	ld (0c704h),hl		;0b54   ; guarda: Y de la nave 1, 1/256 de casilla
	ld (0c703h),a		;0b57   ; guarda: Y de la nave 1, 1/65536
	ld hl,02940h		;0b5a
	ld (0c782h),hl		;0b5d   ; guarda: Y de la nave 2, 1/256 de casilla
	ld (0c781h),a		;0b60   ; guarda: Y de la nave 2, 1/65536
	ld a,(0c798h)		;0b63   ; lee: goles de la nave 2, hasta 7: estrechan la porteria que ataca
	add a,a			;0b66   ; cada gol de la nave 2 estrecha la porteria que ella ataca, la de Y=0
	ld e,a			;0b67
	ld d,000h		;0b68
	ld hl,00afbh		;0b6a   ; medio ancho
	add hl,de			;0b6d
	ld e,(hl)			;0b6e
	inc hl			;0b6f
	ld d,(hl)			;0b70
	ld hl,00a80h		;0b71   ; el centro mas el medio ancho
	add hl,de			;0b74
	ld (0014eh),hl		;0b75   ; guarda: porteria de Y=0: X del poste de mas X, 1/256 de casilla
	ld hl,00a80h		;0b78   ; el centro menos el medio ancho
	and a			;0b7b
	sbc hl,de		;0b7c
	ld (00154h),hl		;0b7e   ; guarda: porteria de Y=0: X del poste de menos X, 1/256 de casilla
	ld hl,00010h		;0b81   ; las dos, en Y = 0,06
	ld (00151h),hl		;0b84   ; guarda: porteria de Y=0: Y del poste de mas X, 1/256 de casilla
	ld (00157h),hl		;0b87   ; guarda: porteria de Y=0: Y del poste de menos X, 1/256 de casilla
	ld (00150h),a		;0b8a   ; guarda: sin uso: se pone a 0
	ld (00156h),a		;0b8d   ; guarda: sin uso: se pone a 0
	ld a,(0c71ah)		;0b90   ; lee: goles de la nave 1, hasta 7: estrechan la porteria que ataca
	add a,a			;0b93   ; y los de la nave 1, la de Y=55
	ld e,a			;0b94
	ld d,000h		;0b95
	ld hl,00afbh		;0b97
	add hl,de			;0b9a
	ld e,(hl)			;0b9b
	inc hl			;0b9c
	ld d,(hl)			;0b9d
	ld hl,00a80h		;0b9e
	add hl,de			;0ba1
	ld (0015ah),hl		;0ba2   ; guarda: porteria de Y=55: X del poste de mas X, 1/256 de casilla
	ld hl,00a80h		;0ba5
	and a			;0ba8
	sbc hl,de		;0ba9
	ld (00160h),hl		;0bab   ; guarda: porteria de Y=55: X del poste de menos X, 1/256 de casilla
	ld hl,036f0h		;0bae   ; en Y = 54,94
	ld (0015dh),hl		;0bb1   ; guarda: porteria de Y=55: Y del poste de mas X, 1/256 de casilla
	ld (00163h),hl		;0bb4   ; guarda: porteria de Y=55: Y del poste de menos X, 1/256 de casilla
	ld (0015ch),a		;0bb7   ; guarda: sin uso: se pone a 0
	ld (00162h),a		;0bba   ; guarda: sin uso: se pone a 0
	ld a,001h		;0bbd   ; nadie lleva la bola
	ld (0c70dh),a		;0bbf   ; guarda: la bola y la nave 1: 1 nada, 0 la lleva, FF la acaba de empujar
	ld (0c78bh),a		;0bc2   ; guarda: la bola y la nave 2: 1 nada, 0 la lleva, FF la acaba de empujar
	xor a			;0bc5   ; la nave 1 mira hacia Y=55
	ld (0c711h),a		;0bc6   ; guarda: hacia donde tiene que mirar la nave 1
	ld (0c70ch),a		;0bc9   ; guarda: hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	ld a,002h		;0bcc   ; la nave 2, hacia Y=0
	ld (0c78fh),a		;0bce   ; guarda: hacia donde tiene que mirar la nave 2
	ld (0c78ah),a		;0bd1   ; guarda: hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	ld a,(00840h)		;0bd4   ; lee: numero al azar
	cp 080h		;0bd7   ; a cara o cruz: por que lateral entra la bola
	ld a,0ffh		;0bd9
	jr nc,por_el_otro_lateral		;0bdb
	ld hl,00000h		;0bdd   ; desde X = 0
	ld (0c7fdh),hl		;0be0   ; guarda: X de la bola, 1/256 de casilla
	ld (0c7fch),a		;0be3   ; guarda: X de la bola, 1/65536
	ld c,001h		;0be6
	jr bola_en_medio_campo		;0be8
por_el_otro_lateral:
	ld hl,015ffh		;0bea   ; o desde X = 21
	ld (0c7fdh),hl		;0bed   ; guarda: X de la bola, 1/256 de casilla
	ld (0c7fch),a		;0bf0   ; guarda: X de la bola, 1/65536
	ld c,000h		;0bf3
bola_en_medio_campo:
	ld hl,01b80h		;0bf5   ; en Y = 27,5, la linea de medio campo
	xor a			;0bf8
	ld (0c800h),hl		;0bf9   ; guarda: Y de la bola, 1/256 de casilla
	ld (0c7ffh),a		;0bfc   ; guarda: Y de la bola, 1/65536
	ld a,c			;0bff
	ld (0c71ch),a		;0c00   ; guarda: bit 0: sentido en que se mueve la porteria de Y=0
	ld (0c79ah),a		;0c03   ; guarda: bit 0: sentido en que se mueve la porteria de Y=55
	xor a			;0c06
	ld b,006h		;0c07   ; las tres velocidades, a cero
	ld hl,0c706h		;0c09   ; HL -> velocidad X de la nave 1, 1/65536
	ld de,0c784h		;0c0c   ; DE -> velocidad X de la nave 2, 1/65536
	ld ix,0c802h		;0c0f   ; IX -> velocidad X de la bola, 1/65536
velocidades_a_cero:
	ld (hl),a			;0c13
	ld (de),a			;0c14
	ld (ix+000h),a		;0c15
	inc hl			;0c18
	inc de			;0c19
	inc ix		;0c1a
	djnz velocidades_a_cero		;0c1c
	ld (0c70eh),a		;0c1e   ; guarda: palanca de la nave 1: 0 a 7, FF quieta
	ld (0c78ch),a		;0c21   ; guarda: palanca de la nave 2: 0 a 7, FF quieta
	call nave1_a_nave2		;0c24   ; y las distancias entre las tres cosas
	call nave1_a_bola		;0c27
	call bola_a_nave2		;0c2a
distancias_a_los_postes:		; A cada nave, los dos postes de la porteria que tiene delante
	ld a,(0c70ch)		;0c2d   ; lee: hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	rra			;0c30
	jr nc,mira_al_frente		;0c31   ; si mira de costado no hay porteria al frente: elige la que pille mas cerca
	ld a,(0c705h)		;0c33   ; lee: Y de la nave 1, casillas
	cp 01bh		;0c36   ; 27 casillas: medio campo
	jr que_porteria_mira		;0c38
mira_al_frente:
	xor 001h		;0c3a
	rra			;0c3c
	ccf			;0c3d
que_porteria_mira:
	jp nc,postes_de_y55_nave1		;0c3e
	ld hl,0014eh		;0c41   ; los de Y=0
	and a			;0c44
	ld a,(0c701h)		;0c45   ; lee: X de la nave 1, 1/256 de casilla
	sbc a,(hl)			;0c48   ; menos, con el prestamo: porteria de Y=0: X del poste de mas X, 1/256 de casilla
	ld (0c83bh),a		;0c49   ; guarda: nave 1 menos poste de mas X de Y=0, en X, 1/256 de casilla
	inc hl			;0c4c
	ld a,(0c702h)		;0c4d   ; lee: X de la nave 1, casillas
	sbc a,(hl)			;0c50   ; menos, con el prestamo: porteria de Y=0: X del poste de mas X, casillas
	ld (0c83ch),a		;0c51   ; guarda: nave 1 menos poste de mas X de Y=0, en X, casillas
	inc hl			;0c54
	ld hl,0c701h		;0c55   ; HL -> X de la nave 1, 1/256 de casilla
	and a			;0c58
	ld a,(0014eh)		;0c59   ; lee: porteria de Y=0: X del poste de mas X, 1/256 de casilla
	sbc a,(hl)			;0c5c   ; menos, con el prestamo: X de la nave 1, 1/256 de casilla
	ld (0c839h),a		;0c5d   ; guarda: poste de mas X de Y=0 menos nave 1, en X, 1/256 de casilla
	inc hl			;0c60
	ld a,(0014fh)		;0c61   ; lee: porteria de Y=0: X del poste de mas X, casillas
	sbc a,(hl)			;0c64   ; menos, con el prestamo: X de la nave 1, casillas
	ld (0c83ah),a		;0c65   ; guarda: poste de mas X de Y=0 menos nave 1, en X, casillas
	inc hl			;0c68
	ld hl,00151h		;0c69   ; HL -> porteria de Y=0: Y del poste de mas X, 1/256 de casilla
	and a			;0c6c
	ld a,(0c704h)		;0c6d   ; lee: Y de la nave 1, 1/256 de casilla
	sbc a,(hl)			;0c70   ; menos, con el prestamo: porteria de Y=0: Y del poste de mas X, 1/256 de casilla
	ld (0c837h),a		;0c71   ; guarda: nave 1 menos poste de mas X de Y=0, en Y, 1/256 de casilla
	inc hl			;0c74
	ld a,(0c705h)		;0c75   ; lee: Y de la nave 1, casillas
	sbc a,(hl)			;0c78   ; menos, con el prestamo: porteria de Y=0: Y del poste de mas X, casillas
	ld (0c838h),a		;0c79   ; guarda: nave 1 menos poste de mas X de Y=0, en Y, casillas
	inc hl			;0c7c
	ld hl,0c704h		;0c7d   ; HL -> Y de la nave 1, 1/256 de casilla
	and a			;0c80
	ld a,(00151h)		;0c81   ; lee: porteria de Y=0: Y del poste de mas X, 1/256 de casilla
	sbc a,(hl)			;0c84   ; menos, con el prestamo: Y de la nave 1, 1/256 de casilla
	ld (0c835h),a		;0c85   ; guarda: poste de mas X de Y=0 menos nave 1, en Y, 1/256 de casilla
	inc hl			;0c88
	ld a,(00152h)		;0c89   ; lee: porteria de Y=0: Y del poste de mas X, casillas
	sbc a,(hl)			;0c8c   ; menos, con el prestamo: Y de la nave 1, casillas
	ld (0c836h),a		;0c8d   ; guarda: poste de mas X de Y=0 menos nave 1, en Y, casillas
	inc hl			;0c90
	ld hl,00154h		;0c91   ; HL -> porteria de Y=0: X del poste de menos X, 1/256 de casilla
	and a			;0c94
	ld a,(0c701h)		;0c95   ; lee: X de la nave 1, 1/256 de casilla
	sbc a,(hl)			;0c98   ; menos, con el prestamo: porteria de Y=0: X del poste de menos X, 1/256 de casilla
	ld (0c843h),a		;0c99   ; guarda: nave 1 menos poste de menos X de Y=0, en X, 1/256 de casilla
	inc hl			;0c9c
	ld a,(0c702h)		;0c9d   ; lee: X de la nave 1, casillas
	sbc a,(hl)			;0ca0   ; menos, con el prestamo: porteria de Y=0: X del poste de menos X, casillas
	ld (0c844h),a		;0ca1   ; guarda: nave 1 menos poste de menos X de Y=0, en X, casillas
	inc hl			;0ca4
	ld hl,0c701h		;0ca5   ; HL -> X de la nave 1, 1/256 de casilla
	and a			;0ca8
	ld a,(00154h)		;0ca9   ; lee: porteria de Y=0: X del poste de menos X, 1/256 de casilla
	sbc a,(hl)			;0cac   ; menos, con el prestamo: X de la nave 1, 1/256 de casilla
	ld (0c841h),a		;0cad   ; guarda: poste de menos X de Y=0 menos nave 1, en X, 1/256 de casilla
	inc hl			;0cb0
	ld a,(00155h)		;0cb1   ; lee: porteria de Y=0: X del poste de menos X, casillas
	sbc a,(hl)			;0cb4   ; menos, con el prestamo: X de la nave 1, casillas
	ld (0c842h),a		;0cb5   ; guarda: poste de menos X de Y=0 menos nave 1, en X, casillas
	inc hl			;0cb8
	ld hl,00157h		;0cb9   ; HL -> porteria de Y=0: Y del poste de menos X, 1/256 de casilla
	and a			;0cbc
	ld a,(0c704h)		;0cbd   ; lee: Y de la nave 1, 1/256 de casilla
	sbc a,(hl)			;0cc0   ; menos, con el prestamo: porteria de Y=0: Y del poste de menos X, 1/256 de casilla
	ld (0c83fh),a		;0cc1   ; guarda: nave 1 menos poste de menos X de Y=0, en Y, 1/256 de casilla
	inc hl			;0cc4
	ld a,(0c705h)		;0cc5   ; lee: Y de la nave 1, casillas
	sbc a,(hl)			;0cc8   ; menos, con el prestamo: porteria de Y=0: Y del poste de menos X, casillas
	ld (0c840h),a		;0cc9   ; guarda: nave 1 menos poste de menos X de Y=0, en Y, casillas
	inc hl			;0ccc
	ld hl,0c704h		;0ccd   ; HL -> Y de la nave 1, 1/256 de casilla
	and a			;0cd0
	ld a,(00157h)		;0cd1   ; lee: porteria de Y=0: Y del poste de menos X, 1/256 de casilla
	sbc a,(hl)			;0cd4   ; menos, con el prestamo: Y de la nave 1, 1/256 de casilla
	ld (0c83dh),a		;0cd5   ; guarda: poste de menos X de Y=0 menos nave 1, en Y, 1/256 de casilla
	inc hl			;0cd8
	ld a,(00158h)		;0cd9   ; lee: porteria de Y=0: Y del poste de menos X, casillas
	sbc a,(hl)			;0cdc   ; menos, con el prestamo: Y de la nave 1, casillas
	ld (0c83eh),a		;0cdd   ; guarda: poste de menos X de Y=0 menos nave 1, en Y, casillas
	inc hl			;0ce0
	jp postes_nave2		;0ce1
postes_de_y55_nave1:		; Lo mismo con los de Y=55
	ld hl,0015ah		;0ce4   ; HL -> porteria de Y=55: X del poste de mas X, 1/256 de casilla
	and a			;0ce7
	ld a,(0c701h)		;0ce8   ; lee: X de la nave 1, 1/256 de casilla
	sbc a,(hl)			;0ceb   ; menos, con el prestamo: porteria de Y=55: X del poste de mas X, 1/256 de casilla
	ld (0c84bh),a		;0cec   ; guarda: nave 1 menos poste de mas X de Y=55, en X, 1/256 de casilla
	inc hl			;0cef
	ld a,(0c702h)		;0cf0   ; lee: X de la nave 1, casillas
	sbc a,(hl)			;0cf3   ; menos, con el prestamo: porteria de Y=55: X del poste de mas X, casillas
	ld (0c84ch),a		;0cf4   ; guarda: nave 1 menos poste de mas X de Y=55, en X, casillas
	inc hl			;0cf7
	ld hl,0c701h		;0cf8   ; HL -> X de la nave 1, 1/256 de casilla
	and a			;0cfb
	ld a,(0015ah)		;0cfc   ; lee: porteria de Y=55: X del poste de mas X, 1/256 de casilla
	sbc a,(hl)			;0cff   ; menos, con el prestamo: X de la nave 1, 1/256 de casilla
	ld (0c849h),a		;0d00   ; guarda: poste de mas X de Y=55 menos nave 1, en X, 1/256 de casilla
	inc hl			;0d03
	ld a,(0015bh)		;0d04   ; lee: porteria de Y=55: X del poste de mas X, casillas
	sbc a,(hl)			;0d07   ; menos, con el prestamo: X de la nave 1, casillas
	ld (0c84ah),a		;0d08   ; guarda: poste de mas X de Y=55 menos nave 1, en X, casillas
	inc hl			;0d0b
	ld hl,0015dh		;0d0c   ; HL -> porteria de Y=55: Y del poste de mas X, 1/256 de casilla
	and a			;0d0f
	ld a,(0c704h)		;0d10   ; lee: Y de la nave 1, 1/256 de casilla
	sbc a,(hl)			;0d13   ; menos, con el prestamo: porteria de Y=55: Y del poste de mas X, 1/256 de casilla
	ld (0c847h),a		;0d14   ; guarda: nave 1 menos poste de mas X de Y=55, en Y, 1/256 de casilla
	inc hl			;0d17
	ld a,(0c705h)		;0d18   ; lee: Y de la nave 1, casillas
	sbc a,(hl)			;0d1b   ; menos, con el prestamo: porteria de Y=55: Y del poste de mas X, casillas
	ld (0c848h),a		;0d1c   ; guarda: nave 1 menos poste de mas X de Y=55, en Y, casillas
	inc hl			;0d1f
	ld hl,0c704h		;0d20   ; HL -> Y de la nave 1, 1/256 de casilla
	and a			;0d23
	ld a,(0015dh)		;0d24   ; lee: porteria de Y=55: Y del poste de mas X, 1/256 de casilla
	sbc a,(hl)			;0d27   ; menos, con el prestamo: Y de la nave 1, 1/256 de casilla
	ld (0c845h),a		;0d28   ; guarda: poste de mas X de Y=55 menos nave 1, en Y, 1/256 de casilla
	inc hl			;0d2b
	ld a,(0015eh)		;0d2c   ; lee: porteria de Y=55: Y del poste de mas X, casillas
	sbc a,(hl)			;0d2f   ; menos, con el prestamo: Y de la nave 1, casillas
	ld (0c846h),a		;0d30   ; guarda: poste de mas X de Y=55 menos nave 1, en Y, casillas
	inc hl			;0d33
	ld hl,00160h		;0d34   ; HL -> porteria de Y=55: X del poste de menos X, 1/256 de casilla
	and a			;0d37
	ld a,(0c701h)		;0d38   ; lee: X de la nave 1, 1/256 de casilla
	sbc a,(hl)			;0d3b   ; menos, con el prestamo: porteria de Y=55: X del poste de menos X, 1/256 de casilla
	ld (0c853h),a		;0d3c   ; guarda: nave 1 menos poste de menos X de Y=55, en X, 1/256 de casilla
	inc hl			;0d3f
	ld a,(0c702h)		;0d40   ; lee: X de la nave 1, casillas
	sbc a,(hl)			;0d43   ; menos, con el prestamo: porteria de Y=55: X del poste de menos X, casillas
	ld (0c854h),a		;0d44   ; guarda: nave 1 menos poste de menos X de Y=55, en X, casillas
	inc hl			;0d47
	ld hl,0c701h		;0d48   ; HL -> X de la nave 1, 1/256 de casilla
	and a			;0d4b
	ld a,(00160h)		;0d4c   ; lee: porteria de Y=55: X del poste de menos X, 1/256 de casilla
	sbc a,(hl)			;0d4f   ; menos, con el prestamo: X de la nave 1, 1/256 de casilla
	ld (0c851h),a		;0d50   ; guarda: poste de menos X de Y=55 menos nave 1, en X, 1/256 de casilla
	inc hl			;0d53
	ld a,(00161h)		;0d54   ; lee: porteria de Y=55: X del poste de menos X, casillas
	sbc a,(hl)			;0d57   ; menos, con el prestamo: X de la nave 1, casillas
	ld (0c852h),a		;0d58   ; guarda: poste de menos X de Y=55 menos nave 1, en X, casillas
	inc hl			;0d5b
	ld hl,00163h		;0d5c   ; HL -> porteria de Y=55: Y del poste de menos X, 1/256 de casilla
	and a			;0d5f
	ld a,(0c704h)		;0d60   ; lee: Y de la nave 1, 1/256 de casilla
	sbc a,(hl)			;0d63   ; menos, con el prestamo: porteria de Y=55: Y del poste de menos X, 1/256 de casilla
	ld (0c84fh),a		;0d64   ; guarda: nave 1 menos poste de menos X de Y=55, en Y, 1/256 de casilla
	inc hl			;0d67
	ld a,(0c705h)		;0d68   ; lee: Y de la nave 1, casillas
	sbc a,(hl)			;0d6b   ; menos, con el prestamo: porteria de Y=55: Y del poste de menos X, casillas
	ld (0c850h),a		;0d6c   ; guarda: nave 1 menos poste de menos X de Y=55, en Y, casillas
	inc hl			;0d6f
	ld hl,0c704h		;0d70   ; HL -> Y de la nave 1, 1/256 de casilla
	and a			;0d73
	ld a,(00163h)		;0d74   ; lee: porteria de Y=55: Y del poste de menos X, 1/256 de casilla
	sbc a,(hl)			;0d77   ; menos, con el prestamo: Y de la nave 1, 1/256 de casilla
	ld (0c84dh),a		;0d78   ; guarda: poste de menos X de Y=55 menos nave 1, en Y, 1/256 de casilla
	inc hl			;0d7b
	ld a,(00164h)		;0d7c   ; lee: porteria de Y=55: Y del poste de menos X, casillas
	sbc a,(hl)			;0d7f   ; menos, con el prestamo: Y de la nave 1, casillas
	ld (0c84eh),a		;0d80   ; guarda: poste de menos X de Y=55 menos nave 1, en Y, casillas
	inc hl			;0d83
postes_nave2:		; Lo mismo para la nave 2
	ld a,(0c78ah)		;0d84   ; lee: hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	rra			;0d87
	jr nc,mira_al_frente_2		;0d88
	ld a,(0c783h)		;0d8a   ; lee: Y de la nave 2, casillas
	cp 01bh		;0d8d
	jr que_porteria_mira_2		;0d8f
mira_al_frente_2:
	xor 001h		;0d91
	rra			;0d93
	ccf			;0d94
que_porteria_mira_2:
	jp nc,postes_de_y55_nave2		;0d95
	ld hl,0c77fh		;0d98   ; HL -> X de la nave 2, 1/256 de casilla
	and a			;0d9b
	ld a,(0014eh)		;0d9c   ; lee: porteria de Y=0: X del poste de mas X, 1/256 de casilla
	sbc a,(hl)			;0d9f   ; menos, con el prestamo: X de la nave 2, 1/256 de casilla
	ld (0c85bh),a		;0da0   ; guarda: poste de mas X de Y=0 menos nave 2, en X, 1/256 de casilla
	inc hl			;0da3
	ld a,(0014fh)		;0da4   ; lee: porteria de Y=0: X del poste de mas X, casillas
	sbc a,(hl)			;0da7   ; menos, con el prestamo: X de la nave 2, casillas
	ld (0c85ch),a		;0da8   ; guarda: poste de mas X de Y=0 menos nave 2, en X, casillas
	inc hl			;0dab
	ld hl,0014eh		;0dac   ; HL -> porteria de Y=0: X del poste de mas X, 1/256 de casilla
	and a			;0daf
	ld a,(0c77fh)		;0db0   ; lee: X de la nave 2, 1/256 de casilla
	sbc a,(hl)			;0db3   ; menos, con el prestamo: porteria de Y=0: X del poste de mas X, 1/256 de casilla
	ld (0c859h),a		;0db4   ; guarda: nave 2 menos poste de mas X de Y=0, en X, 1/256 de casilla
	inc hl			;0db7
	ld a,(0c780h)		;0db8   ; lee: X de la nave 2, casillas
	sbc a,(hl)			;0dbb   ; menos, con el prestamo: porteria de Y=0: X del poste de mas X, casillas
	ld (0c85ah),a		;0dbc   ; guarda: nave 2 menos poste de mas X de Y=0, en X, casillas
	inc hl			;0dbf
L_0DC0:
	ld hl,0c782h		;0dc0   ; HL -> Y de la nave 2, 1/256 de casilla
	and a			;0dc3
	ld a,(00151h)		;0dc4   ; lee: porteria de Y=0: Y del poste de mas X, 1/256 de casilla
	sbc a,(hl)			;0dc7   ; menos, con el prestamo: Y de la nave 2, 1/256 de casilla
	ld (0c857h),a		;0dc8   ; guarda: poste de mas X de Y=0 menos nave 2, en Y, 1/256 de casilla
	inc hl			;0dcb
	ld a,(00152h)		;0dcc   ; lee: porteria de Y=0: Y del poste de mas X, casillas
	sbc a,(hl)			;0dcf   ; menos, con el prestamo: Y de la nave 2, casillas
	ld (0c858h),a		;0dd0   ; guarda: poste de mas X de Y=0 menos nave 2, en Y, casillas
	inc hl			;0dd3
	ld hl,00151h		;0dd4   ; HL -> porteria de Y=0: Y del poste de mas X, 1/256 de casilla
	and a			;0dd7
	ld a,(0c782h)		;0dd8   ; lee: Y de la nave 2, 1/256 de casilla
	sbc a,(hl)			;0ddb   ; menos, con el prestamo: porteria de Y=0: Y del poste de mas X, 1/256 de casilla
	ld (0c855h),a		;0ddc   ; guarda: nave 2 menos poste de mas X de Y=0, en Y, 1/256 de casilla
	inc hl			;0ddf
	ld a,(0c783h)		;0de0   ; lee: Y de la nave 2, casillas
	sbc a,(hl)			;0de3   ; menos, con el prestamo: porteria de Y=0: Y del poste de mas X, casillas
	ld (0c856h),a		;0de4   ; guarda: nave 2 menos poste de mas X de Y=0, en Y, casillas
	inc hl			;0de7
	ld hl,0c77fh		;0de8   ; HL -> X de la nave 2, 1/256 de casilla
	and a			;0deb
	ld a,(00154h)		;0dec   ; lee: porteria de Y=0: X del poste de menos X, 1/256 de casilla
	sbc a,(hl)			;0def   ; menos, con el prestamo: X de la nave 2, 1/256 de casilla
	ld (0c863h),a		;0df0   ; guarda: poste de menos X de Y=0 menos nave 2, en X, 1/256 de casilla
	inc hl			;0df3
	ld a,(00155h)		;0df4   ; lee: porteria de Y=0: X del poste de menos X, casillas
	sbc a,(hl)			;0df7   ; menos, con el prestamo: X de la nave 2, casillas
	ld (0c864h),a		;0df8   ; guarda: poste de menos X de Y=0 menos nave 2, en X, casillas
	inc hl			;0dfb
	ld hl,00154h		;0dfc   ; HL -> porteria de Y=0: X del poste de menos X, 1/256 de casilla
	and a			;0dff
	ld a,(0c77fh)		;0e00   ; lee: X de la nave 2, 1/256 de casilla
	sbc a,(hl)			;0e03   ; menos, con el prestamo: porteria de Y=0: X del poste de menos X, 1/256 de casilla
	ld (0c861h),a		;0e04   ; guarda: nave 2 menos poste de menos X de Y=0, en X, 1/256 de casilla
	inc hl			;0e07
	ld a,(0c780h)		;0e08   ; lee: X de la nave 2, casillas
	sbc a,(hl)			;0e0b   ; menos, con el prestamo: porteria de Y=0: X del poste de menos X, casillas
	ld (0c862h),a		;0e0c   ; guarda: nave 2 menos poste de menos X de Y=0, en X, casillas
	inc hl			;0e0f
	ld hl,0c782h		;0e10   ; HL -> Y de la nave 2, 1/256 de casilla
	and a			;0e13
	ld a,(00157h)		;0e14   ; lee: porteria de Y=0: Y del poste de menos X, 1/256 de casilla
	sbc a,(hl)			;0e17   ; menos, con el prestamo: Y de la nave 2, 1/256 de casilla
	ld (0c85fh),a		;0e18   ; guarda: poste de menos X de Y=0 menos nave 2, en Y, 1/256 de casilla
	inc hl			;0e1b
	ld a,(00158h)		;0e1c   ; lee: porteria de Y=0: Y del poste de menos X, casillas
	sbc a,(hl)			;0e1f   ; menos, con el prestamo: Y de la nave 2, casillas
	ld (0c860h),a		;0e20   ; guarda: poste de menos X de Y=0 menos nave 2, en Y, casillas
	inc hl			;0e23
	ld hl,00157h		;0e24   ; HL -> porteria de Y=0: Y del poste de menos X, 1/256 de casilla
	and a			;0e27
	ld a,(0c782h)		;0e28   ; lee: Y de la nave 2, 1/256 de casilla
	sbc a,(hl)			;0e2b   ; menos, con el prestamo: porteria de Y=0: Y del poste de menos X, 1/256 de casilla
	ld (0c85dh),a		;0e2c   ; guarda: nave 2 menos poste de menos X de Y=0, en Y, 1/256 de casilla
	inc hl			;0e2f
	ld a,(0c783h)		;0e30   ; lee: Y de la nave 2, casillas
	sbc a,(hl)			;0e33   ; menos, con el prestamo: porteria de Y=0: Y del poste de menos X, casillas
	ld (0c85eh),a		;0e34   ; guarda: nave 2 menos poste de menos X de Y=0, en Y, casillas
	inc hl			;0e37
	ret			;0e38
postes_de_y55_nave2:
	ld hl,0c77fh		;0e39   ; HL -> X de la nave 2, 1/256 de casilla
	and a			;0e3c
	ld a,(0015ah)		;0e3d   ; lee: porteria de Y=55: X del poste de mas X, 1/256 de casilla
	sbc a,(hl)			;0e40   ; menos, con el prestamo: X de la nave 2, 1/256 de casilla
	ld (0c86bh),a		;0e41   ; guarda: poste de mas X de Y=55 menos nave 2, en X, 1/256 de casilla
	inc hl			;0e44
	ld a,(0015bh)		;0e45   ; lee: porteria de Y=55: X del poste de mas X, casillas
	sbc a,(hl)			;0e48   ; menos, con el prestamo: X de la nave 2, casillas
	ld (0c86ch),a		;0e49   ; guarda: poste de mas X de Y=55 menos nave 2, en X, casillas
	inc hl			;0e4c
	ld hl,0015ah		;0e4d   ; HL -> porteria de Y=55: X del poste de mas X, 1/256 de casilla
	and a			;0e50
	ld a,(0c77fh)		;0e51   ; lee: X de la nave 2, 1/256 de casilla
	sbc a,(hl)			;0e54   ; menos, con el prestamo: porteria de Y=55: X del poste de mas X, 1/256 de casilla
	ld (0c869h),a		;0e55   ; guarda: nave 2 menos poste de mas X de Y=55, en X, 1/256 de casilla
	inc hl			;0e58
	ld a,(0c780h)		;0e59   ; lee: X de la nave 2, casillas
	sbc a,(hl)			;0e5c   ; menos, con el prestamo: porteria de Y=55: X del poste de mas X, casillas
	ld (0c86ah),a		;0e5d   ; guarda: nave 2 menos poste de mas X de Y=55, en X, casillas
	inc hl			;0e60
	ld hl,0c782h		;0e61   ; HL -> Y de la nave 2, 1/256 de casilla
	and a			;0e64
	ld a,(0015dh)		;0e65   ; lee: porteria de Y=55: Y del poste de mas X, 1/256 de casilla
	sbc a,(hl)			;0e68   ; menos, con el prestamo: Y de la nave 2, 1/256 de casilla
	ld (0c867h),a		;0e69   ; guarda: poste de mas X de Y=55 menos nave 2, en Y, 1/256 de casilla
	inc hl			;0e6c
	ld a,(0015eh)		;0e6d   ; lee: porteria de Y=55: Y del poste de mas X, casillas
	sbc a,(hl)			;0e70   ; menos, con el prestamo: Y de la nave 2, casillas
	ld (0c868h),a		;0e71   ; guarda: poste de mas X de Y=55 menos nave 2, en Y, casillas
	inc hl			;0e74
	ld hl,0015dh		;0e75   ; HL -> porteria de Y=55: Y del poste de mas X, 1/256 de casilla
	and a			;0e78
	ld a,(0c782h)		;0e79   ; lee: Y de la nave 2, 1/256 de casilla
	sbc a,(hl)			;0e7c   ; menos, con el prestamo: porteria de Y=55: Y del poste de mas X, 1/256 de casilla
	ld (0c865h),a		;0e7d   ; guarda: nave 2 menos poste de mas X de Y=55, en Y, 1/256 de casilla
	inc hl			;0e80
	ld a,(0c783h)		;0e81   ; lee: Y de la nave 2, casillas
	sbc a,(hl)			;0e84   ; menos, con el prestamo: porteria de Y=55: Y del poste de mas X, casillas
	ld (0c866h),a		;0e85   ; guarda: nave 2 menos poste de mas X de Y=55, en Y, casillas
	inc hl			;0e88
	ld hl,0c77fh		;0e89   ; HL -> X de la nave 2, 1/256 de casilla
	and a			;0e8c
	ld a,(00160h)		;0e8d   ; lee: porteria de Y=55: X del poste de menos X, 1/256 de casilla
	sbc a,(hl)			;0e90   ; menos, con el prestamo: X de la nave 2, 1/256 de casilla
	ld (0c873h),a		;0e91   ; guarda: poste de menos X de Y=55 menos nave 2, en X, 1/256 de casilla
	inc hl			;0e94
	ld a,(00161h)		;0e95   ; lee: porteria de Y=55: X del poste de menos X, casillas
	sbc a,(hl)			;0e98   ; menos, con el prestamo: X de la nave 2, casillas
	ld (0c874h),a		;0e99   ; guarda: poste de menos X de Y=55 menos nave 2, en X, casillas
	inc hl			;0e9c
	ld hl,00160h		;0e9d   ; HL -> porteria de Y=55: X del poste de menos X, 1/256 de casilla
	and a			;0ea0
	ld a,(0c77fh)		;0ea1   ; lee: X de la nave 2, 1/256 de casilla
	sbc a,(hl)			;0ea4   ; menos, con el prestamo: porteria de Y=55: X del poste de menos X, 1/256 de casilla
	ld (0c871h),a		;0ea5   ; guarda: nave 2 menos poste de menos X de Y=55, en X, 1/256 de casilla
	inc hl			;0ea8
	ld a,(0c780h)		;0ea9   ; lee: X de la nave 2, casillas
	sbc a,(hl)			;0eac   ; menos, con el prestamo: porteria de Y=55: X del poste de menos X, casillas
	ld (0c872h),a		;0ead   ; guarda: nave 2 menos poste de menos X de Y=55, en X, casillas
	inc hl			;0eb0
	ld hl,0c782h		;0eb1   ; HL -> Y de la nave 2, 1/256 de casilla
	and a			;0eb4
	ld a,(00163h)		;0eb5   ; lee: porteria de Y=55: Y del poste de menos X, 1/256 de casilla
	sbc a,(hl)			;0eb8   ; menos, con el prestamo: Y de la nave 2, 1/256 de casilla
	ld (0c86fh),a		;0eb9   ; guarda: poste de menos X de Y=55 menos nave 2, en Y, 1/256 de casilla
	inc hl			;0ebc
	ld a,(00164h)		;0ebd   ; lee: porteria de Y=55: Y del poste de menos X, casillas
	sbc a,(hl)			;0ec0   ; menos, con el prestamo: Y de la nave 2, casillas
	ld (0c870h),a		;0ec1   ; guarda: poste de menos X de Y=55 menos nave 2, en Y, casillas
	inc hl			;0ec4
	ld hl,00163h		;0ec5   ; HL -> porteria de Y=55: Y del poste de menos X, 1/256 de casilla
	and a			;0ec8
	ld a,(0c782h)		;0ec9   ; lee: Y de la nave 2, 1/256 de casilla
	sbc a,(hl)			;0ecc   ; menos, con el prestamo: porteria de Y=55: Y del poste de menos X, 1/256 de casilla
	ld (0c86dh),a		;0ecd   ; guarda: nave 2 menos poste de menos X de Y=55, en Y, 1/256 de casilla
	inc hl			;0ed0
	ld a,(0c783h)		;0ed1   ; lee: Y de la nave 2, casillas
	sbc a,(hl)			;0ed4   ; menos, con el prestamo: porteria de Y=55: Y del poste de menos X, casillas
	ld (0c86eh),a		;0ed5   ; guarda: nave 2 menos poste de menos X de Y=55, en Y, casillas
	inc hl			;0ed8
	ret			;0ed9

; ----------------------------------------------------------------------
; ===== QUIEN ESTA A QUE LADO DE QUIEN =====
; Tres rutinas iguales. De dos cosas A y B sacan por que lado cae B, la distancia por el eje mas largo -que es la que usa todo el juego:
; distancia de tablero, no en linea recta- y el desvio por el otro eje.
; ----------------------------------------------------------------------
nave1_a_nave2:
	ld hl,0c77fh		;0eda   ; HL -> X de la nave 2, 1/256 de casilla
	and a			;0edd
	ld a,(0c701h)		;0ede   ; lee: X de la nave 1, 1/256 de casilla
	sbc a,(hl)			;0ee1   ; menos, con el prestamo: X de la nave 2, 1/256 de casilla
	ld (0c823h),a		;0ee2   ; guarda: nave 1 menos nave 2, en X, 1/256 de casilla
	inc hl			;0ee5
	ld a,(0c702h)		;0ee6   ; lee: X de la nave 1, casillas
	sbc a,(hl)			;0ee9   ; menos, con el prestamo: X de la nave 2, casillas
	ld (0c824h),a		;0eea   ; guarda: nave 1 menos nave 2, en X, casillas
	inc hl			;0eed
	ld hl,0c701h		;0eee   ; HL -> X de la nave 1, 1/256 de casilla
	and a			;0ef1
	ld a,(0c77fh)		;0ef2   ; lee: X de la nave 2, 1/256 de casilla
	sbc a,(hl)			;0ef5   ; menos, con el prestamo: X de la nave 1, 1/256 de casilla
	ld (0c821h),a		;0ef6   ; guarda: nave 2 menos nave 1, en X, 1/256 de casilla
	inc hl			;0ef9
	ld a,(0c780h)		;0efa   ; lee: X de la nave 2, casillas
	sbc a,(hl)			;0efd   ; menos, con el prestamo: X de la nave 1, casillas
	ld (0c822h),a		;0efe   ; guarda: nave 2 menos nave 1, en X, casillas
	inc hl			;0f01
	ld hl,0c782h		;0f02   ; HL -> Y de la nave 2, 1/256 de casilla
	and a			;0f05
	ld a,(0c704h)		;0f06   ; lee: Y de la nave 1, 1/256 de casilla
	sbc a,(hl)			;0f09   ; menos, con el prestamo: Y de la nave 2, 1/256 de casilla
	ld (0c81fh),a		;0f0a   ; guarda: nave 1 menos nave 2, en Y, 1/256 de casilla
	inc hl			;0f0d
	ld a,(0c705h)		;0f0e   ; lee: Y de la nave 1, casillas
	sbc a,(hl)			;0f11   ; menos, con el prestamo: Y de la nave 2, casillas
	ld (0c820h),a		;0f12   ; guarda: nave 1 menos nave 2, en Y, casillas
	inc hl			;0f15
	ld hl,0c704h		;0f16   ; HL -> Y de la nave 1, 1/256 de casilla
	and a			;0f19
	ld a,(0c782h)		;0f1a   ; lee: Y de la nave 2, 1/256 de casilla
	sbc a,(hl)			;0f1d   ; menos, con el prestamo: Y de la nave 1, 1/256 de casilla
	ld (0c81dh),a		;0f1e   ; guarda: nave 2 menos nave 1, en Y, 1/256 de casilla
	inc hl			;0f21
	ld a,(0c783h)		;0f22   ; lee: Y de la nave 2, casillas
	sbc a,(hl)			;0f25   ; menos, con el prestamo: Y de la nave 1, casillas
	ld (0c81eh),a		;0f26   ; guarda: nave 2 menos nave 1, en Y, casillas
	inc hl			;0f29
	ld de,(0c821h)		;0f2a   ; la diferencia en X, sin signo
	ld b,000h		;0f2e
	ld a,d			;0f30
	cp 080h		;0f31   ; negativa: la otra resta, que ya esta hecha
	jr c,y_sin_signo		;0f33
	ld de,(0c823h)		;0f35   ; lee: nave 1 menos nave 2, en X, 1/256 de casilla
	ld b,002h		;0f39
y_sin_signo:
	ld hl,(0c81dh)		;0f3b   ; la diferencia en Y, sin signo
	ld c,000h		;0f3e
	ld a,h			;0f40
	cp 080h		;0f41
	jr c,cual_es_mayor		;0f43
	ld hl,(0c81fh)		;0f45   ; lee: nave 1 menos nave 2, en Y, 1/256 de casilla
	ld c,002h		;0f48
cual_es_mayor:
	push hl			;0f4a
	push de			;0f4b
	sbc hl,de		;0f4c   ; la mayor de las dos manda
	pop de			;0f4e
	pop hl			;0f4f
	jr c,manda_la_x		;0f50
	ld (0c809h),hl		;0f52   ; guarda: de la nave 1 a la 2: distancia por el eje mas largo, 1/256 de casilla
	ld a,c			;0f55
	xor 002h		;0f56
	ld e,a			;0f58
	ld d,000h		;0f59
	ld hl,0c821h		;0f5b   ; HL -> nave 2 menos nave 1, en X, 1/256 de casilla
	add hl,de			;0f5e
	ld e,(hl)			;0f5f
	inc hl			;0f60
	ld d,(hl)			;0f61
	ld (0c80bh),de		;0f62   ; guarda: de la nave 1 a la 2: desvio por el otro eje, 1/256 de casilla
	ld hl,(0c821h)		;0f66   ; lee: nave 2 menos nave 1, en X, 1/256 de casilla
	ld (0c80dh),hl		;0f69   ; guarda: de la nave 1 a la 2: desvio con el signo del campo, 1/256 de casilla
	ld a,c			;0f6c
	jr guarda_el_lado		;0f6d
manda_la_x:
	ld (0c809h),de		;0f6f   ; guarda: de la nave 1 a la 2: distancia por el eje mas largo, 1/256 de casilla
	ld e,b			;0f73
	ld d,000h		;0f74
	ld hl,0c81dh		;0f76   ; HL -> nave 2 menos nave 1, en Y, 1/256 de casilla
	add hl,de			;0f79
	ld e,(hl)			;0f7a
	inc hl			;0f7b
	ld d,(hl)			;0f7c
	ld (0c80bh),de		;0f7d   ; guarda: de la nave 1 a la 2: desvio por el otro eje, 1/256 de casilla
	ld hl,(0c81dh)		;0f81   ; lee: nave 2 menos nave 1, en Y, 1/256 de casilla
	ld (0c80dh),hl		;0f84   ; guarda: de la nave 1 a la 2: desvio con el signo del campo, 1/256 de casilla
	ld a,b			;0f87
	or 001h		;0f88
guarda_el_lado:
	ld (0c808h),a		;0f8a   ; guarda: de la nave 1 a la 2: por que lado cae, 0 a 3
	ret			;0f8d
nave1_a_bola:
	ld hl,0c7fdh		;0f8e   ; HL -> X de la bola, 1/256 de casilla
	and a			;0f91
	ld a,(0c701h)		;0f92   ; lee: X de la nave 1, 1/256 de casilla
	sbc a,(hl)			;0f95   ; menos, con el prestamo: X de la bola, 1/256 de casilla
	ld (0c82bh),a		;0f96   ; guarda: nave 1 menos bola, en X, 1/256 de casilla
	inc hl			;0f99
	ld a,(0c702h)		;0f9a   ; lee: X de la nave 1, casillas
	sbc a,(hl)			;0f9d   ; menos, con el prestamo: X de la bola, casillas
	ld (0c82ch),a		;0f9e   ; guarda: nave 1 menos bola, en X, casillas
	inc hl			;0fa1
	ld hl,0c701h		;0fa2   ; HL -> X de la nave 1, 1/256 de casilla
	and a			;0fa5
	ld a,(0c7fdh)		;0fa6   ; lee: X de la bola, 1/256 de casilla
	sbc a,(hl)			;0fa9   ; menos, con el prestamo: X de la nave 1, 1/256 de casilla
	ld (0c829h),a		;0faa   ; guarda: bola menos nave 1, en X, 1/256 de casilla
	inc hl			;0fad
	ld a,(0c7feh)		;0fae   ; lee: X de la bola, casillas
	sbc a,(hl)			;0fb1   ; menos, con el prestamo: X de la nave 1, casillas
	ld (0c82ah),a		;0fb2   ; guarda: bola menos nave 1, en X, casillas
	inc hl			;0fb5
	ld hl,0c800h		;0fb6   ; HL -> Y de la bola, 1/256 de casilla
	and a			;0fb9
	ld a,(0c704h)		;0fba   ; lee: Y de la nave 1, 1/256 de casilla
	sbc a,(hl)			;0fbd   ; menos, con el prestamo: Y de la bola, 1/256 de casilla
	ld (0c827h),a		;0fbe   ; guarda: nave 1 menos bola, en Y, 1/256 de casilla
	inc hl			;0fc1
	ld a,(0c705h)		;0fc2   ; lee: Y de la nave 1, casillas
	sbc a,(hl)			;0fc5   ; menos, con el prestamo: Y de la bola, casillas
	ld (0c828h),a		;0fc6   ; guarda: nave 1 menos bola, en Y, casillas
	inc hl			;0fc9
	ld hl,0c704h		;0fca   ; HL -> Y de la nave 1, 1/256 de casilla
	and a			;0fcd
	ld a,(0c800h)		;0fce   ; lee: Y de la bola, 1/256 de casilla
	sbc a,(hl)			;0fd1   ; menos, con el prestamo: Y de la nave 1, 1/256 de casilla
	ld (0c825h),a		;0fd2   ; guarda: bola menos nave 1, en Y, 1/256 de casilla
	inc hl			;0fd5
	ld a,(0c801h)		;0fd6   ; lee: Y de la bola, casillas
	sbc a,(hl)			;0fd9   ; menos, con el prestamo: Y de la nave 1, casillas
	ld (0c826h),a		;0fda   ; guarda: bola menos nave 1, en Y, casillas
	inc hl			;0fdd
	ld de,(0c829h)		;0fde   ; lee: bola menos nave 1, en X, 1/256 de casilla
	ld b,000h		;0fe2
	ld a,d			;0fe4
	cp 080h		;0fe5
	jr c,L_0FEF		;0fe7
	ld de,(0c82bh)		;0fe9   ; lee: nave 1 menos bola, en X, 1/256 de casilla
	ld b,002h		;0fed
L_0FEF:
	ld hl,(0c825h)		;0fef   ; lee: bola menos nave 1, en Y, 1/256 de casilla
	ld c,000h		;0ff2
	ld a,h			;0ff4
	cp 080h		;0ff5
	jr c,L_0FFE		;0ff7
	ld hl,(0c827h)		;0ff9   ; lee: nave 1 menos bola, en Y, 1/256 de casilla
	ld c,002h		;0ffc
L_0FFE:
	push hl			;0ffe
	push de			;0fff
	sbc hl,de		;1000
	pop de			;1002
	pop hl			;1003
	jr c,manda_la_x_2		;1004
	ld (0c810h),hl		;1006   ; guarda: de la nave 1 a la bola: distancia por el eje mas largo, 1/256 de casilla
	ld a,c			;1009
	xor 002h		;100a
	ld e,a			;100c
	ld d,000h		;100d
	ld hl,0c829h		;100f   ; HL -> bola menos nave 1, en X, 1/256 de casilla
	add hl,de			;1012
	ld e,(hl)			;1013
	inc hl			;1014
	ld d,(hl)			;1015
	ld (0c812h),de		;1016   ; guarda: de la nave 1 a la bola: desvio por el otro eje, 1/256 de casilla
	ld hl,(0c829h)		;101a   ; lee: bola menos nave 1, en X, 1/256 de casilla
	ld (0c814h),hl		;101d   ; guarda: de la nave 1 a la bola: desvio con el signo del campo, 1/256 de casilla
	ld a,c			;1020
	jr guarda_el_lado_2		;1021
manda_la_x_2:
	ld (0c810h),de		;1023   ; guarda: de la nave 1 a la bola: distancia por el eje mas largo, 1/256 de casilla
	ld e,b			;1027
	ld d,000h		;1028
	ld hl,0c825h		;102a   ; HL -> bola menos nave 1, en Y, 1/256 de casilla
	add hl,de			;102d
	ld e,(hl)			;102e
	inc hl			;102f
	ld d,(hl)			;1030
	ld (0c812h),de		;1031   ; guarda: de la nave 1 a la bola: desvio por el otro eje, 1/256 de casilla
	ld hl,(0c825h)		;1035   ; lee: bola menos nave 1, en Y, 1/256 de casilla
	ld (0c814h),hl		;1038   ; guarda: de la nave 1 a la bola: desvio con el signo del campo, 1/256 de casilla
	ld a,b			;103b
	or 001h		;103c
guarda_el_lado_2:
	ld (0c80fh),a		;103e   ; guarda: de la nave 1 a la bola: por que lado cae, 0 a 3
	ret			;1041
bola_a_nave2:
	ld hl,0c77fh		;1042   ; HL -> X de la nave 2, 1/256 de casilla
	and a			;1045
	ld a,(0c7fdh)		;1046   ; lee: X de la bola, 1/256 de casilla
	sbc a,(hl)			;1049   ; menos, con el prestamo: X de la nave 2, 1/256 de casilla
	ld (0c833h),a		;104a   ; guarda: bola menos nave 2, en X, 1/256 de casilla
	inc hl			;104d
	ld a,(0c7feh)		;104e   ; lee: X de la bola, casillas
	sbc a,(hl)			;1051   ; menos, con el prestamo: X de la nave 2, casillas
	ld (0c834h),a		;1052   ; guarda: bola menos nave 2, en X, casillas
	inc hl			;1055
	ld hl,0c7fdh		;1056   ; HL -> X de la bola, 1/256 de casilla
	and a			;1059
	ld a,(0c77fh)		;105a   ; lee: X de la nave 2, 1/256 de casilla
	sbc a,(hl)			;105d   ; menos, con el prestamo: X de la bola, 1/256 de casilla
	ld (0c831h),a		;105e   ; guarda: nave 2 menos bola, en X, 1/256 de casilla
	inc hl			;1061
	ld a,(0c780h)		;1062   ; lee: X de la nave 2, casillas
	sbc a,(hl)			;1065   ; menos, con el prestamo: X de la bola, casillas
	ld (0c832h),a		;1066   ; guarda: nave 2 menos bola, en X, casillas
	inc hl			;1069
	ld hl,0c782h		;106a   ; HL -> Y de la nave 2, 1/256 de casilla
	and a			;106d
	ld a,(0c800h)		;106e   ; lee: Y de la bola, 1/256 de casilla
	sbc a,(hl)			;1071   ; menos, con el prestamo: Y de la nave 2, 1/256 de casilla
	ld (0c82fh),a		;1072   ; guarda: bola menos nave 2, en Y, 1/256 de casilla
	inc hl			;1075
	ld a,(0c801h)		;1076   ; lee: Y de la bola, casillas
	sbc a,(hl)			;1079   ; menos, con el prestamo: Y de la nave 2, casillas
	ld (0c830h),a		;107a   ; guarda: bola menos nave 2, en Y, casillas
	inc hl			;107d
	ld hl,0c800h		;107e   ; HL -> Y de la bola, 1/256 de casilla
	and a			;1081
	ld a,(0c782h)		;1082   ; lee: Y de la nave 2, 1/256 de casilla
	sbc a,(hl)			;1085   ; menos, con el prestamo: Y de la bola, 1/256 de casilla
	ld (0c82dh),a		;1086   ; guarda: nave 2 menos bola, en Y, 1/256 de casilla
	inc hl			;1089
	ld a,(0c783h)		;108a   ; lee: Y de la nave 2, casillas
	sbc a,(hl)			;108d   ; menos, con el prestamo: Y de la bola, casillas
	ld (0c82eh),a		;108e   ; guarda: nave 2 menos bola, en Y, casillas
	inc hl			;1091
	ld de,(0c831h)		;1092   ; lee: nave 2 menos bola, en X, 1/256 de casilla
	ld b,000h		;1096
	ld a,d			;1098
	cp 080h		;1099
	jr c,L_10A3		;109b
	ld de,(0c833h)		;109d   ; lee: bola menos nave 2, en X, 1/256 de casilla
	ld b,002h		;10a1
L_10A3:
	ld hl,(0c82dh)		;10a3   ; lee: nave 2 menos bola, en Y, 1/256 de casilla
	ld c,000h		;10a6
	ld a,h			;10a8
	cp 080h		;10a9
	jr c,L_10B2		;10ab
	ld hl,(0c82fh)		;10ad   ; lee: bola menos nave 2, en Y, 1/256 de casilla
	ld c,002h		;10b0
L_10B2:
	push hl			;10b2
	push de			;10b3
	sbc hl,de		;10b4
	pop de			;10b6
	pop hl			;10b7
	jr c,manda_la_x_3		;10b8
	ld (0c817h),hl		;10ba   ; guarda: de la bola a la nave 2: distancia por el eje mas largo, 1/256 de casilla
	ld a,c			;10bd
	xor 002h		;10be
	ld e,a			;10c0
	ld d,000h		;10c1
	ld hl,0c831h		;10c3   ; HL -> nave 2 menos bola, en X, 1/256 de casilla
	add hl,de			;10c6
	ld e,(hl)			;10c7
	inc hl			;10c8
	ld d,(hl)			;10c9
	ld (0c819h),de		;10ca   ; guarda: de la bola a la nave 2: desvio por el otro eje, 1/256 de casilla
	ld hl,(0c831h)		;10ce   ; lee: nave 2 menos bola, en X, 1/256 de casilla
	ld (0c81bh),hl		;10d1   ; guarda: de la bola a la nave 2: desvio con el signo del campo, 1/256 de casilla
	ld a,c			;10d4
	jr guarda_el_lado_3		;10d5
manda_la_x_3:
	ld (0c817h),de		;10d7   ; guarda: de la bola a la nave 2: distancia por el eje mas largo, 1/256 de casilla
	ld e,b			;10db
	ld d,000h		;10dc
	ld hl,0c82dh		;10de   ; HL -> nave 2 menos bola, en Y, 1/256 de casilla
	add hl,de			;10e1
	ld e,(hl)			;10e2
	inc hl			;10e3
	ld d,(hl)			;10e4
	ld (0c819h),de		;10e5   ; guarda: de la bola a la nave 2: desvio por el otro eje, 1/256 de casilla
	ld hl,(0c82dh)		;10e9   ; lee: nave 2 menos bola, en Y, 1/256 de casilla
	ld (0c81bh),hl		;10ec   ; guarda: de la bola a la nave 2: desvio con el signo del campo, 1/256 de casilla
	ld a,b			;10ef
	or 001h		;10f0
guarda_el_lado_3:
	ld (0c816h),a		;10f2   ; guarda: de la bola a la nave 2: por que lado cae, 0 a 3
	ret			;10f5

; ----------------------------------------------------------------------
; DATOS dos_bytes_sueltos: 01 05: ninguna instruccion los nombra
;   0x10f6..0x10f8  (2 bytes)
DATA_dos_bytes_sueltos:
	defb 001h,005h	; 10f6

; ======================================================================
; CODIGO 0x10f8..0x15fd  (1285 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== TITULO, OPCIONES, GOL Y FINAL: LO QUE NO ES JUGAR =====
; ----------------------------------------------------------------------
segun_el_estado:
	ld a,(0c717h)		;10f8   ; lee: la nave 1 ha marcado o ha ganado: luces en su vista
	cp 080h		;10fb
	jr c,L_1102		;10fd
	ld (0c794h),a		;10ff   ; guarda: contador del original que aqui no pinta nada
L_1102:
	ld a,(0c795h)		;1102   ; lee: la nave 2 ha marcado o ha ganado: luces en su vista
	cp 080h		;1105
	jr c,L_110C		;1107
	ld (0c716h),a		;1109   ; guarda: contador del original que aqui no pinta nada
L_110C:
	ld a,(00175h)		;110c   ; lee: cuadros que le quedan al parpadeo del marcador
	or a			;110f
	jp z,mira_el_estado		;1110   ; el marcador, si acaba de cambiar
	dec a			;1113
	ld (00175h),a		;1114   ; guarda: cuadros que le quedan al parpadeo del marcador
	jp z,marcador_ya_esta		;1117
	call parpadea_los_puntos		;111a   ; los puntos recien puestos cambian de color cada dos cuadros
	jp mira_el_estado		;111d
marcador_ya_esta:
	call colores_de_los_puntos		;1120   ; se acaba el parpadeo
mira_el_estado:
	ld a,(00103h)		;1123   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 00bh		;1126
	jp z,espera_a_la_musica		;1128   ; saque, gol: a esperar a que acabe la musica
	ld hl,(0011ah)		;112b   ; lee: cuenta atras hasta el RETURN automatico de la demostracion (+0)
	ld a,h			;112e
	or l			;112f   ; titulo, opciones o final. La demostracion lleva una cuenta atras...
	jr z,mira_la_tecla		;1130
	dec hl			;1132
	ld (0011ah),hl		;1133   ; guarda: cuenta atras hasta el RETURN automatico de la demostracion (+0)
	ld a,h			;1136
	or l			;1137
	jr nz,mira_la_tecla		;1138
	ld a,(0010ch)		;113a   ; lee: demostracion: distinto de 0 si la partida la puso RETURN
	and a			;113d
	jr z,mira_la_tecla		;113e
	ld a,00dh		;1140   ; y cuando se agota pulsa RETURN ella sola
	ld (00116h),a		;1142   ; guarda: tecla recien apretada, en ASCII; FF, ninguna
mira_la_tecla:
	ld a,(00116h)		;1145   ; lee: tecla recien apretada, en ASCII; FF, ninguna
	cp 053h		;1148   ; S: a jugar
	jr nz,no_es_la_s		;114a
	ld a,0ffh		;114c
	ld (00120h),a		;114e   ; guarda: se permite la pausa (distinto de 0 en el partido)
	ld a,004h		;1151   ; estado de saque
	ld (00103h),a		;1153   ; guarda: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	call partido_nuevo		;1156   ; marcador a cero, naves en su sitio
	call pinta_el_marcador		;1159   ; diez puntos vacios y el reloj
	call son_opcion		;115c
	jp fanfarria		;115f   ; y la fanfarria; al acabar, 0x1468 lanza la bola
no_es_la_s:
	ld a,(00103h)		;1162   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 002h		;1165
	jr nz,sigue_en_opciones		;1167
	ld a,(00116h)		;1169   ; lee: tecla recien apretada, en ASCII; FF, ninguna
	cp 046h		;116c   ; F, la que cambia la opcion
	jr z,abre_las_opciones		;116e
	cp 044h		;1170   ; D, la que pasa a la siguiente
	jr z,abre_las_opciones		;1172
	cp 00dh		;1174   ; RETURN: demostracion
	jr nz,sigue_en_opciones		;1176
	ld (0010ch),a		;1178   ; guarda: demostracion: distinto de 0 si la partida la puso RETURN
	ld a,(00840h)		;117b   ; lee: numero al azar
sorteo_droide1:
	sub 009h		;117e
	cp 009h		;1180   ; un numero al azar, modulo 9
	jr nc,sorteo_droide1		;1182
	add a,002h		;1184   ; de 2 a 10: un droide del 1 al 9
	ld (0c71bh),a		;1186   ; guarda: quien lleva la nave 1: 0 teclado, 1 mando, 2 a 10 droide 1 a 9
	call azar		;1189   ; otro para la nave 2
	ld a,(00840h)		;118c   ; lee: numero al azar
sorteo_droide2:
	sub 009h		;118f
	cp 009h		;1191
	jr nc,sorteo_droide2		;1193
	add a,002h		;1195
	ld (0c799h),a		;1197   ; guarda: quien lleva la nave 2: 0 teclado, 1 mando, 2 a 10 droide 1 a 9
	ld a,(0016bh)		;119a   ; lee: minutos del partido, de 1 a 9
	ld a,001h		;119d   ; un minuto
	ld (0016bh),a		;119f   ; guarda: minutos del partido, de 1 a 9
	call pon_el_reloj		;11a2   ; los minutos elegidos y lo demas a cero
	ld a,044h		;11a5   ; y a la pantalla de opciones, para que se vea quien juega
	ld (00116h),a		;11a7   ; guarda: tecla recien apretada, en ASCII; FF, ninguna
abre_las_opciones:
	ld a,001h		;11aa   ; 0x0100 mas C0: 448 cuadros
	ld (0011eh),a		;11ac   ; guarda: cuenta atras de la pantalla de opciones (+1)
	ld a,(00128h)		;11af   ; lee: lo que dura la pantalla de opciones (C0)
	ld (0011dh),a		;11b2   ; guarda: cuenta atras de la pantalla de opciones (+0)
	ld a,(0010ch)		;11b5   ; lee: demostracion: distinto de 0 si la partida la puso RETURN
	and a			;11b8
	jr nz,L_11CB		;11b9
	ld hl,(0011dh)		;11bb   ; lee: cuenta atras de la pantalla de opciones (+0)
	ld de,000a0h		;11be   ; y 160 mas si no es una demostracion
	add hl,de			;11c1
	ld (0011dh),hl		;11c2   ; guarda: cuenta atras de la pantalla de opciones (+0)
	ld hl,00000h		;11c5
	ld (0011ah),hl		;11c8   ; guarda: cuenta atras hasta el RETURN automatico de la demostracion (+0)
L_11CB:
	ld a,002h		;11cb   ; estado de opciones
	ld (00103h),a		;11cd   ; guarda: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	call limpia_el_marcador		;11d0   ; las dos filas de letras del centro, en blanco y con sus colores
	call partido_nuevo		;11d3   ; marcador, goles y reloj
sigue_en_opciones:
	ld a,(00103h)		;11d6   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 002h		;11d9
	jr z,en_el_titulo		;11db
	call opciones		;11dd   ; d pasa de una opcion a otra; F la cambia
	ld hl,(0011dh)		;11e0   ; lee: cuenta atras de la pantalla de opciones (+0)
	ld a,h			;11e3
	or l			;11e4
	ret nz			;11e5   ; se acaba la espera
	ld a,(0010ch)		;11e6   ; lee: demostracion: distinto de 0 si la partida la puso RETURN
	and a			;11e9
	jr z,de_vuelta_al_titulo		;11ea
	ld a,053h		;11ec   ; en la demostracion, a jugar
	ld (00116h),a		;11ee   ; guarda: tecla recien apretada, en ASCII; FF, ninguna
	jp segun_el_estado		;11f1
de_vuelta_al_titulo:
	ld a,001h		;11f4
	ld (00103h),a		;11f6   ; guarda: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
en_el_titulo:
	ld a,(00103h)		;11f9   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 001h		;11fc
	jp nz,titulo		;11fe   ; el titulo y sus paginas
	ld a,(00121h)		;1201   ; lee: cuenta atras del final del partido
	and a			;1204
	ret z			;1205
	dec a			;1206   ; la cuenta atras del final
	ld (00121h),a		;1207   ; guarda: cuenta atras del final del partido
	and a			;120a
	ret nz			;120b
	ld (00105h),a		;120c   ; todo a cero y el sonido, al principio
	ld (0016ah),a		;120f   ; guarda: cuadros que se queda la pagina del titulo
	ld (0c718h),a		;1212   ; guarda: FF si gana la nave 1
	ld (0c796h),a		;1215   ; guarda: FF si gana la nave 2
	ld (0c715h),a		;1218   ; guarda: contador del original que aqui no pinta nada
	ld (0c793h),a		;121b   ; guarda: contador del original que aqui no pinta nada
	ld (0c717h),a		;121e   ; guarda: la nave 1 ha marcado o ha ganado: luces en su vista
	ld (0c795h),a		;1221   ; guarda: la nave 2 ha marcado o ha ganado: luces en su vista
	ld (0c716h),a		;1224   ; guarda: contador del original que aqui no pinta nada
	ld (0c794h),a		;1227   ; guarda: contador del original que aqui no pinta nada
	jp instala_la_interrupcion		;122a
opciones:		; D pasa de una opcion a otra; F la cambia
	ld hl,(0011dh)		;122d   ; lee: cuenta atras de la pantalla de opciones (+0)
	dec hl			;1230
	ld (0011dh),hl		;1231   ; guarda: cuenta atras de la pantalla de opciones (+0)
	ld a,(0010ch)		;1234   ; lee: demostracion: distinto de 0 si la partida la puso RETURN
	and a			;1237
	call z,parpadea_la_elegida		;1238   ; el parpadeo de la elegida, si no es una demostracion
	ld a,(00116h)		;123b   ; lee: tecla recien apretada, en ASCII; FF, ninguna
	cp 044h		;123e   ; D
	jp nz,no_es_la_d		;1240
	ld a,(00104h)		;1243   ; lee: opcion elegida: 0 mando de la nave 1, 1 minutos, 2 mando de la nave 2
	inc a			;1246
	cp 003h		;1247   ; tres opciones, en rueda
	jp nz,L_124D		;1249
	xor a			;124c
L_124D:
	ld (00104h),a		;124d   ; guarda: opcion elegida: 0 mando de la nave 1, 1 minutos, 2 mando de la nave 2
	call cambia_y_avisa		;1250   ; si quedaba poca espera la alarga, repinta los rotulos y pita
	jp L_12A9		;1253
no_es_la_d:
	cp 046h		;1256   ; F
	jp nz,L_12A9		;1258
	ld a,(00104h)		;125b   ; lee: opcion elegida: 0 mando de la nave 1, 1 minutos, 2 mando de la nave 2
	cp 001h		;125e
	jp nz,mandos		;1260
	ld a,(0016bh)		;1263   ; lee: minutos del partido, de 1 a 9
	inc a			;1266
	cp 00ah		;1267   ; de 1 a 9 minutos, en rueda
	jp nz,L_126E		;1269
	ld a,001h		;126c
L_126E:
	ld (0016bh),a		;126e   ; guarda: minutos del partido, de 1 a 9
	call pon_el_reloj		;1271   ; los minutos elegidos y lo demas a cero
	jp L_12A6		;1274
mandos:
	or a			;1277
	jp nz,L_1292		;1278
	ld a,(0010ch)		;127b   ; lee: demostracion: distinto de 0 si la partida la puso RETURN
	or a			;127e
	jp nz,L_128F		;127f
	ld a,(0c71bh)		;1282   ; lee: quien lleva la nave 1: 0 teclado, 1 mando, 2 a 10 droide 1 a 9
	inc a			;1285
	cp 00bh		;1286   ; once: teclado, mando y nueve droides
	jp nz,L_128C		;1288
	xor a			;128b
L_128C:
	ld (0c71bh),a		;128c   ; guarda: quien lleva la nave 1: 0 teclado, 1 mando, 2 a 10 droide 1 a 9
L_128F:
	jp L_12A6		;128f
L_1292:
	ld a,(0010ch)		;1292   ; lee: demostracion: distinto de 0 si la partida la puso RETURN
	or a			;1295
	jp nz,L_12A6		;1296
	ld a,(0c799h)		;1299   ; lee: quien lleva la nave 2: 0 teclado, 1 mando, 2 a 10 droide 1 a 9
	inc a			;129c
	cp 00bh		;129d
	jp nz,L_12A3		;129f
	xor a			;12a2
L_12A3:
	ld (0c799h),a		;12a3   ; guarda: quien lleva la nave 2: 0 teclado, 1 mando, 2 a 10 droide 1 a 9
L_12A6:
	call cambia_y_avisa		;12a6   ; si quedaba poca espera la alarga, repinta los rotulos y pita
L_12A9:
	ret			;12a9
cambia_y_avisa:		; Si quedaba poca espera la alarga, repinta los rotulos y pita
	ld hl,(0011dh)		;12aa   ; lee: cuenta atras de la pantalla de opciones (+0)
	ld de,000c0h		;12ad
	sbc hl,de		;12b0
	jp nc,L_12BA		;12b2
	add hl,de			;12b5
	add hl,de			;12b6
	ld (0011dh),hl		;12b7   ; guarda: cuenta atras de la pantalla de opciones (+0)
L_12BA:
	call pinta_las_opciones		;12ba   ; quien lleva cada nave y el reloj con los minutos
	call son_opcion		;12bd
	ret			;12c0
pon_el_reloj:		; Los minutos elegidos y lo demas a cero
	ld a,004h		;12c1
	ld (0010fh),a		;12c3   ; guarda: reloj: cincuentavos
	xor a			;12c6
	ld (00110h),a		;12c7   ; guarda: reloj: decimas
	ld (00111h),a		;12ca   ; guarda: reloj: segundos
	ld (00112h),a		;12cd   ; guarda: reloj: decenas de segundo
	ld a,(0016bh)		;12d0   ; lee: minutos del partido, de 1 a 9
	ld (00113h),a		;12d3   ; guarda: reloj: minutos
	ld a,011h		;12d6   ; cuentan los minutos y los cincuentavos
	ld (00114h),a		;12d8   ; guarda: reloj: un bit por cifra que no es cero; todo a cero, tiempo cumplido
	ret			;12db
pinta_el_reloj:
	ld c,00ch		;12dc
	ld a,00ah		;12de   ; dos puntos
	call pinta_cifra		;12e0   ; cifra A en la columna C del marcador
	ld c,012h		;12e3
	ld a,00bh		;12e5   ; punto
	call pinta_cifra		;12e7   ; cifra A en la columna C del marcador
pinta_minutos:		; Pinta desde la cifra que ha cambiado hacia la derecha
	ld c,00bh		;12ea
	ld a,(00113h)		;12ec   ; lee: reloj: minutos
	call pinta_cifra		;12ef   ; cifra A en la columna C del marcador
pinta_decenas:
	ld c,00eh		;12f2
	ld a,(00112h)		;12f4   ; lee: reloj: decenas de segundo
	call pinta_cifra		;12f7   ; cifra A en la columna C del marcador
pinta_segundos:
	ld c,010h		;12fa
	ld a,(00111h)		;12fc   ; lee: reloj: segundos
	call pinta_cifra		;12ff   ; cifra A en la columna C del marcador
pinta_decimas:
	ld c,013h		;1302   ; las decimas van detras del punto
	ld a,(00110h)		;1304   ; lee: reloj: decimas
	call pinta_cifra		;1307   ; cifra A en la columna C del marcador
	ret			;130a
pinta_cifra:		; Cifra A en la columna C del marcador: cada fila del dibujo sale doble de alta
	ld hl,003b9h		;130b
	or a			;130e
	jp z,cifra_encontrada		;130f
	ld de,0000ah		;1312   ; diez bytes por cifra
	ld b,a			;1315
busca_la_cifra:
	add hl,de			;1316
	djnz busca_la_cifra		;1317
cifra_encontrada:
	ex de,hl			;1319
	ld l,c			;131a
	ld h,000h		;131b
	add hl,hl			;131d
	add hl,hl			;131e
	add hl,hl			;131f
	ld bc,00b00h		;1320   ; la fila 11 de la pantalla, el marcador
	add hl,bc			;1323
	ld b,002h		;1324
columna_de_la_cifra:
	push bc			;1326
	push de			;1327
	push hl			;1328
	ld hl,00129h		;1329   ; HL -> cifra ampliada al doble de ancho (+0)
	ld b,005h		;132c
L_132E:
	ld a,(de)			;132e
	inc de			;132f
	inc de			;1330
	ld (hl),a			;1331
	inc hl			;1332
	ld (hl),a			;1333   ; cada byte, dos lineas
	inc hl			;1334
	ld (hl),000h		;1335   ; y una en blanco
	inc hl			;1337
	djnz L_132E		;1338
	ld (hl),000h		;133a
	pop hl			;133c
	push hl			;133d
	ld de,00129h		;133e   ; DE -> cifra ampliada al doble de ancho (+0)
	ld c,002h		;1341
fila_de_la_cifra:
	push hl			;1343
	ld a,l			;1344
	out (099h),a		;1345
	ld a,h			;1347
	or 040h		;1348   ; el bit 6: para escribir
	out (099h),a		;134a
	ld b,008h		;134c
linea_de_la_cifra:
	ld a,(de)			;134e
	out (098h),a		;134f
	inc de			;1351
	djnz linea_de_la_cifra		;1352
	pop hl			;1354
	inc h			;1355   ; la fila de letras de debajo
	dec c			;1356
	jr nz,fila_de_la_cifra		;1357
	pop hl			;1359
	ld de,00008h		;135a
	add hl,de			;135d
	pop de			;135e
	inc de			;135f
	pop bc			;1360
	djnz columna_de_la_cifra		;1361
	ret			;1363
borra_el_reloj:		; Cinco huecos (el dibujo 12)
	ld b,005h		;1364
	ld c,00bh		;1366
un_hueco_del_reloj:
	push bc			;1368   ; el dibujo 12, en blanco
	ld a,00ch		;1369
	call pinta_cifra		;136b   ; cifra A en la columna C del marcador
	pop bc			;136e
	inc c			;136f   ; cada cifra ocupa dos letras
	inc c			;1370
	djnz un_hueco_del_reloj		;1371
	ret			;1373
pinta_las_opciones:		; Quien lleva cada nave y el reloj con los minutos
	ld a,(0c71bh)		;1374   ; lee: quien lleva la nave 1: 0 teclado, 1 mando, 2 a 10 droide 1 a 9
	ld hl,015fdh		;1377
	and a			;137a
	jr z,nombre_encontrado		;137b
	ld b,a			;137d
	ld de,00008h		;137e   ; ocho letras por nombre
busca_el_nombre:
	add hl,de			;1381
	djnz busca_el_nombre		;1382
nombre_encontrado:
	ex de,hl			;1384
	ld hl,00b08h		;1385   ; a la izquierda, la nave 1
	call pinta_ocho_letras		;1388
	ld a,(0c799h)		;138b   ; lee: quien lleva la nave 2: 0 teclado, 1 mando, 2 a 10 droide 1 a 9
	ld hl,015fdh		;138e
	and a			;1391
	jr z,nombre_encontrado_2		;1392
	ld b,a			;1394
	ld de,00008h		;1395
busca_el_nombre_2:
	add hl,de			;1398
	djnz busca_el_nombre_2		;1399
nombre_encontrado_2:
	ex de,hl			;139b
	ld hl,00cb8h		;139c   ; a la derecha, la nave 2
	call pinta_ocho_letras		;139f
	jp pinta_el_reloj		;13a2
pinta_ocho_letras:
	ld a,l			;13a5
	out (099h),a		;13a6
	ld a,h			;13a8
	or 040h		;13a9   ; el bit 6: para escribir
	out (099h),a		;13ab
	ld b,008h		;13ad
L_13AF:
	ld a,(de)			;13af
	inc de			;13b0
	call pinta_letra		;13b1   ; la letra A, donde este apuntando la VRAM
	djnz L_13AF		;13b4
	ret			;13b6
parpadea_la_elegida:		; El rotulo elegido cambia de color cada ocho cuadros; los otros dos vuelven al suyo
	ld a,(00106h)		;13b7   ; lee: cuadros, un byte que da la vuelta
	and 007h		;13ba   ; uno de cada ocho cuadros
	jp nz,parpadeo_hecho		;13bc
	ld ix,001a7h		;13bf
	ld iy,001b9h		;13c3
	ld b,003h		;13c7
mira_el_rotulo:
	ld a,003h		;13c9
	sub b			;13cb
	ld hl,00104h		;13cc   ; HL -> opcion elegida: 0 mando de la nave 1, 1 minutos, 2 mando de la nave 2
	cp (hl)			;13cf   ; contra: opcion elegida: 0 mando de la nave 1, 1 minutos, 2 mando de la nave 2
	jp nz,vuelve_a_su_color		;13d0
	call siguiente_color		;13d3
	jp siguiente_rotulo		;13d6
vuelve_a_su_color:
	ld a,(ix+002h)		;13d9
	ld (013e1h),a		;13dc   ; corrige la instruccion siguiente: la rueda de colores se lee con (iy+n) y el n se escribe aqui
	ld a,(iy+000h)		;13df
	cp (ix+003h)		;13e2
	jp z,siguiente_rotulo		;13e5
	call siguiente_color		;13e8
	jp vuelve_a_su_color		;13eb
siguiente_rotulo:
	ld de,00006h		;13ee
	add ix,de		;13f1
	djnz mira_el_rotulo		;13f3
parpadeo_hecho:
	ret			;13f5
siguiente_color:
	push bc			;13f6
	ld a,(ix+002h)		;13f7
	inc a			;13fa
	cp 00fh		;13fb
	jp nz,color_en_rueda		;13fd
	xor a			;1400
color_en_rueda:
	ld (ix+002h),a		;1401
	ld (01409h),a		;1404   ; lo mismo: el n de (iy+n) se escribe en la propia instruccion
	ld a,(iy+000h)		;1407
	ld e,a			;140a
	ld l,(ix+000h)		;140b
	ld h,(ix+001h)		;140e
	ld b,(ix+004h)		;1411
fila_de_color:
	push bc			;1414
	push hl			;1415
	ld c,(ix+005h)		;1416
	ld b,000h		;1419
	call rellena_vram		;141b   ; bC bytes E desde la direccion HL de la VRAM
	pop hl			;141e
	inc h			;141f
	pop bc			;1420
	djnz fila_de_color		;1421
	pop bc			;1423
	ret			;1424
limpia_el_marcador:		; Las dos filas de letras del centro, en blanco y con sus colores
	ld hl,00b00h		;1425   ; VRAM 0x0B00: patrones, fila 11, columna 0
	ld bc,00200h		;1428
	ld e,000h		;142b
	call rellena_vram		;142d   ; bC bytes E desde la direccion HL de la VRAM
	ld hl,02b00h		;1430   ; VRAM 0x2B00: colores, fila 11, columna 0
	ld bc,00200h		;1433
	ld e,0a1h		;1436
	call rellena_vram		;1438   ; bC bytes E desde la direccion HL de la VRAM
	ld hl,02b00h		;143b   ; a la izquierda, magenta sobre negro: la nave 1
	ld bc,00058h		;143e
	ld e,0d1h		;1441
	call rellena_vram		;1443   ; bC bytes E desde la direccion HL de la VRAM
	ld hl,02c00h		;1446   ; VRAM 0x2C00: colores, fila 12, columna 0
	ld bc,00058h		;1449
	ld e,0d1h		;144c
	call rellena_vram		;144e   ; bC bytes E desde la direccion HL de la VRAM
	ld hl,02ba8h		;1451   ; a la derecha, rojo claro sobre negro: la nave 2
	ld bc,00058h		;1454
	ld e,091h		;1457
	call rellena_vram		;1459   ; bC bytes E desde la direccion HL de la VRAM
	ld hl,02ca8h		;145c   ; VRAM 0x2CA8: colores, fila 12, columna 21
	ld bc,00058h		;145f
	ld e,091h		;1462
	call rellena_vram		;1464   ; bC bytes E desde la direccion HL de la VRAM
	ret			;1467
espera_a_la_musica:		; Saque y goles: hasta que no acaba la musica no se sigue
	ld a,(00103h)		;1468   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 004h		;146b   ; es el saque
	jr z,gol		;146d
	ld a,(018ddh)		;146f   ; lee: FF, sin musica: manda el motor de efectos; 1, suena una partitura
	and a			;1472
	ret p			;1473   ; la fanfarria sigue
	ld a,080h		;1474   ; se juega
	ld (00103h),a		;1476   ; guarda: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	call lanza_la_bola		;1479   ; la bola echa a andar
	jp son_silbato		;147c   ; y el silbato
gol:
	ld a,(00103h)		;147f   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 020h		;1482
	jp z,gol_de_la_nave_2		;1484   ; gol de la nave 2
	ld a,(0c717h)		;1487   ; luces en la vista de quien marca
	dec a			;148a
	ld (0c717h),a		;148b   ; guarda: la nave 1 ha marcado o ha ganado: luces en su vista
	ld a,(0c71ah)		;148e   ; lee: goles de la nave 1, hasta 7: estrechan la porteria que ataca
	cp 007h		;1491   ; siete goles es lo mas que estrecha
	jr nc,L_1499		;1493
	inc a			;1495
	ld (0c71ah),a		;1496   ; guarda: goles de la nave 1, hasta 7: estrechan la porteria que ataca
L_1499:
	ld a,(00103h)		;1499   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 0dfh		;149c
	ld (00103h),a		;149e   ; guarda: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	ld a,(00165h)		;14a1   ; puntos del gol
	ld c,a			;14a4
	ld a,(0c719h)		;14a5   ; lee: puntos de la nave 1
	add a,c			;14a8
	sub 00bh		;14a9   ; suma y resta 11: si no pasa de 10 no hay nada que recortar
	jr c,quita_puntos_al_otro		;14ab
	xor 0ffh		;14ad   ; si pasa, solo los que falten hasta 10
	add a,c			;14af
	ld (00165h),a		;14b0   ; guarda: puntos del gol
	ld a,0ffh		;14b3   ; FF: alguien ha llegado a 10
quita_puntos_al_otro:
	ld hl,0c797h		;14b5   ; HL -> puntos de la nave 2
	ld c,a			;14b8
	add a,(hl)			;14b9   ; mas: puntos de la nave 2
	jp m,mira_si_gana		;14ba   ; entre los dos no puede haber mas de diez puntos
	xor 0ffh		;14bd   ; lo que sobra se le quita al rival
	add a,(hl)			;14bf   ; mas: puntos de la nave 2
	ld (hl),a			;14c0   ; guarda: puntos de la nave 2
mira_si_gana:
	ld a,(00103h)		;14c1   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 040h		;14c4   ; en la prorroga, el primer gol gana
	xor 040h		;14c6
	jr z,L_14CD		;14c8
	inc c			;14ca   ; y si no, gana quien llega a diez
	ld a,c			;14cb
	and a			;14cc
L_14CD:
	jr nz,L_14D6		;14cd
	ld hl,0c718h		;14cf   ; HL -> FF si gana la nave 1
	dec (hl)			;14d2   ; uno menos: FF si gana la nave 1
	call final_del_partido		;14d3
L_14D6:
	ld hl,0038dh		;14d6
	ld (003b5h),hl		;14d9   ; guarda: por donde va la lista de puntos del marcador (+0)
	xor a			;14dc
	ld (003b7h),a		;14dd   ; guarda: cuantos puntos hay en la lista
	ld a,00eh		;14e0
	ld (003b8h),a		;14e2   ; guarda: color del parpadeo, de 0E a 8
pon_un_punto:
	ld a,(0c719h)		;14e5   ; lee: puntos de la nave 1
	inc a			;14e8
	ld (0c719h),a		;14e9   ; guarda: puntos de la nave 1
	call punto_de_la_nave_1		;14ec   ; de uno en uno, sus marcas en el marcador
	ld hl,00165h		;14ef   ; HL -> puntos del gol
	dec (hl)			;14f2   ; uno menos: puntos del gol
	jp nz,pon_un_punto		;14f3
	ld a,078h		;14f6   ; 120 cuadros de parpadeo
	ld (00175h),a		;14f8   ; guarda: cuadros que le quedan al parpadeo del marcador
gol_de_la_nave_2:		; Lo mismo, con los papeles cambiados
	ld a,(00103h)		;14fb   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 010h		;14fe
	jp z,otra_vez_al_saque		;1500
	ld a,(0c795h)		;1503   ; lee: la nave 2 ha marcado o ha ganado: luces en su vista
	dec a			;1506
	ld (0c795h),a		;1507   ; guarda: la nave 2 ha marcado o ha ganado: luces en su vista
	ld a,(0c798h)		;150a   ; lee: goles de la nave 2, hasta 7: estrechan la porteria que ataca
	cp 007h		;150d
	jr nc,L_1515		;150f
	inc a			;1511
	ld (0c798h),a		;1512   ; guarda: goles de la nave 2, hasta 7: estrechan la porteria que ataca
L_1515:
	ld a,(00103h)		;1515   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 0efh		;1518
	ld (00103h),a		;151a   ; guarda: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	ld a,(00165h)		;151d   ; lee: puntos del gol
	ld c,a			;1520
	ld a,(0c797h)		;1521   ; lee: puntos de la nave 2
	add a,c			;1524
	sub 00bh		;1525
	jr c,L_1531		;1527
	xor 0ffh		;1529
	add a,c			;152b
	ld (00165h),a		;152c   ; guarda: puntos del gol
	ld a,0ffh		;152f
L_1531:
	ld hl,0c719h		;1531   ; HL -> puntos de la nave 1
	ld c,a			;1534
	add a,(hl)			;1535   ; mas: puntos de la nave 1
	jp m,L_153D		;1536
	xor 0ffh		;1539
	add a,(hl)			;153b   ; mas: puntos de la nave 1
	ld (hl),a			;153c   ; guarda: puntos de la nave 1
L_153D:
	ld a,(00103h)		;153d   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 040h		;1540
	xor 040h		;1542
	jr z,L_1549		;1544
	inc c			;1546
	ld a,c			;1547
	and a			;1548
L_1549:
	jr nz,L_1552		;1549
	ld hl,0c796h		;154b   ; HL -> FF si gana la nave 2
	dec (hl)			;154e   ; uno menos: FF si gana la nave 2
	call final_del_partido		;154f
L_1552:
	ld hl,0038dh		;1552
	ld (003b5h),hl		;1555   ; guarda: por donde va la lista de puntos del marcador (+0)
	xor a			;1558
	ld (003b7h),a		;1559   ; guarda: cuantos puntos hay en la lista
	ld a,00eh		;155c
	ld (003b8h),a		;155e   ; guarda: color del parpadeo, de 0E a 8
pon_un_punto_2:
	ld a,(0c797h)		;1561   ; lee: puntos de la nave 2
	inc a			;1564
	ld (0c797h),a		;1565   ; guarda: puntos de la nave 2
	call punto_de_la_nave_2		;1568   ; los suyos entran por la derecha
	ld hl,00165h		;156b   ; HL -> puntos del gol
	dec (hl)			;156e   ; uno menos: puntos del gol
	jp nz,pon_un_punto_2		;156f
	ld a,078h		;1572
	ld (00175h),a		;1574   ; guarda: cuadros que le quedan al parpadeo del marcador
otra_vez_al_saque:
	ld a,(018ddh)		;1577   ; lee: FF, sin musica: manda el motor de efectos; 1, suena una partitura
	and a			;157a
	ret p			;157b   ; hasta que calle la musica del gol
	ld a,004h		;157c
	ld (00103h),a		;157e   ; guarda: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	call al_saque		;1581   ; las naves y las porterias en su sitio, y la bola en un lateral
	jp fanfarria		;1584
se_acaba_el_tiempo:
	ld a,(0c719h)		;1587   ; lee: puntos de la nave 1
	ld c,a			;158a
	ld a,(0c797h)		;158b   ; lee: puntos de la nave 2
	cp c			;158e
	jr nz,gana_alguien		;158f   ; no hay empate
	ld a,(00103h)		;1591   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	or 040h		;1594   ; empate: prorroga, sin reloj; el primer gol gana
	ld (00103h),a		;1596   ; guarda: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	call borra_el_reloj		;1599   ; borra el reloj
	ld a,001h		;159c
	ld (00171h),a		;159e   ; guarda: cuadros hasta el siguiente parpadeo del rotulo de prorroga
	ld (00172h),a		;15a1   ; guarda: parpadeos del rotulo de prorroga; el bit 0 dice si se ve
	jp musica_prorroga		;15a4
gana_alguien:
	jr c,gana_la_nave_1		;15a7
	ld hl,0c795h		;15a9   ; gana la nave 2
	dec (hl)			;15ac   ; uno menos: la nave 2 ha marcado o ha ganado: luces en su vista
	ld hl,0c796h		;15ad   ; HL -> FF si gana la nave 2
	dec (hl)			;15b0   ; uno menos: FF si gana la nave 2
	jr con_bocina		;15b1
gana_la_nave_1:
	ld hl,0c717h		;15b3   ; HL -> la nave 1 ha marcado o ha ganado: luces en su vista
	dec (hl)			;15b6   ; uno menos: la nave 1 ha marcado o ha ganado: luces en su vista
	ld hl,0c718h		;15b7   ; HL -> FF si gana la nave 1
	dec (hl)			;15ba   ; uno menos: FF si gana la nave 1
con_bocina:
	ld hl,01864h		;15bb   ; mete en la pila la rutina de la bocina: el ret de la siguiente ira a ella
	push hl			;15be
final_del_partido:
	ld hl,0ffffh		;15bf   ; la bola, fuera de la vista
	ld (0c7fdh),hl		;15c2   ; guarda: X de la bola, 1/256 de casilla
	ld b,0b4h		;15c5   ; 180 cuadros de espera si se acabo el tiempo, 240 si se llego a diez
	ld a,(00114h)		;15c7   ; lee: reloj: un bit por cifra que no es cero; todo a cero, tiempo cumplido
	or a			;15ca
	jp z,L_15D0		;15cb
	ld b,0f0h		;15ce
L_15D0:
	ld hl,00121h		;15d0   ; HL -> cuenta atras del final del partido
	ld (hl),b			;15d3   ; guarda: cuenta atras del final del partido
	ld a,003h		;15d4
	ld (00174h),a		;15d6   ; guarda: cuadros por giro de la nave que gana
	ld a,001h		;15d9
	ld (00173h),a		;15db   ; guarda: cuadros hasta el siguiente giro de la nave que gana
	ld (0c70dh),a		;15de   ; guarda: la bola y la nave 1: 1 nada, 0 la lleva, FF la acaba de empujar
	ld (0c78bh),a		;15e1   ; guarda: la bola y la nave 2: 1 nada, 0 la lleva, FF la acaba de empujar
	ld a,(00103h)		;15e4   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 040h		;15e7
	call nz,pinta_el_reloj		;15e9
	ld a,008h		;15ec   ; estado de final
	ld (00103h),a		;15ee   ; guarda: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	ld a,(0010ch)		;15f1   ; lee: demostracion: distinto de 0 si la partida la puso RETURN
	or a			;15f4
	ret z			;15f5
	ld hl,000c0h		;15f6   ; en la demostracion, otra partida sola dentro de 192 cuadros
	ld (0011ah),hl		;15f9   ; guarda: cuenta atras hasta el RETURN automatico de la demostracion (+0)
	ret			;15fc

; ----------------------------------------------------------------------
; DATOS nombres_de_mandos: "Keyboard", "Joystick" y "Droid 1" a "Droid 9",
;   ocho letras cada uno
;   0x15fd..0x1655  (88 bytes)
DATA_nombres_de_mandos:
	defb 04bh,065h,079h,062h,06fh,061h,072h,064h	; 15fd  Keyboard
	defb 04ah,06fh,079h,073h,074h,069h,063h,06bh	; 1605  Joystick
	defb 044h,072h,06fh,069h,064h,020h,020h,031h	; 160d  Droid  1
	defb 044h,072h,06fh,069h,064h,020h,020h,032h	; 1615  Droid  2
	defb 044h,072h,06fh,069h,064h,020h,020h,033h	; 161d  Droid  3
	defb 044h,072h,06fh,069h,064h,020h,020h,034h	; 1625  Droid  4
	defb 044h,072h,06fh,069h,064h,020h,020h,035h	; 162d  Droid  5
	defb 044h,072h,06fh,069h,064h,020h,020h,036h	; 1635  Droid  6
	defb 044h,072h,06fh,069h,064h,020h,020h,037h	; 163d  Droid  7
	defb 044h,072h,06fh,069h,064h,020h,020h,038h	; 1645  Droid  8
	defb 044h,072h,06fh,069h,064h,020h,020h,039h	; 164d  Droid  9

; ----------------------------------------------------------------------
; DATOS ret_suelto: Un C9 (ret) detras de los textos
;   0x1655..0x1656  (1 bytes)
DATA_ret_suelto:
	defb 0c9h	; 1655

; ----------------------------------------------------------------------
; DATOS columnas_de_los_puntos: En que columna va cada uno de los diez puntos
;   del marcador: cinco a cada lado del reloj
;   0x1656..0x1660  (10 bytes)
DATA_columnas_de_los_puntos:
	defb 001h,003h,005h,007h,009h,015h,017h,019h,01bh,01dh	; 1656  ..........

; ======================================================================
; CODIGO 0x1660..0x18dd  (637 bytes)
; ======================================================================


pinta_el_marcador:		; Diez puntos vacios y el reloj
	call limpia_el_marcador		;1660   ; las dos filas de letras del centro, en blanco y con sus colores
	call pinta_el_reloj		;1663
	ld b,00ah		;1666
un_punto_vacio:
	push bc			;1668
	ld a,b			;1669
	dec a			;166a
	ld de,0043bh		;166b
	call pinta_un_punto		;166e   ; el dibujo DE en el punto A del marcador, y lo apunta en la lista del parpadeo
	pop bc			;1671
	djnz un_punto_vacio		;1672
	ld hl,0038dh		;1674
	ld (003b5h),hl		;1677   ; guarda: por donde va la lista de puntos del marcador (+0)
	ret			;167a
pinta_un_punto:		; El dibujo DE en el punto A del marcador, y lo apunta en la lista del parpadeo
	ld c,a			;167b
	ld b,000h		;167c
	ld hl,01656h		;167e
	add hl,bc			;1681
	ld l,(hl)			;1682
	ld h,b			;1683
	add hl,hl			;1684
	add hl,hl			;1685
	add hl,hl			;1686
	ld bc,00b00h		;1687   ; la fila 11
	add hl,bc			;168a
	push de			;168b
	push hl			;168c
	ex de,hl			;168d
	ld hl,(003b5h)		;168e   ; lee: por donde va la lista de puntos del marcador (+0)
	ld (hl),e			;1691
	inc hl			;1692
	ld (hl),d			;1693
	inc hl			;1694
	ld (003b5h),hl		;1695   ; guarda: por donde va la lista de puntos del marcador (+0)
	ld hl,003b7h		;1698   ; HL -> cuantos puntos hay en la lista
	inc (hl)			;169b   ; uno mas en la lista
	pop hl			;169c
	pop de			;169d
	ld b,002h		;169e
fila_del_punto:
	push bc			;16a0
	push hl			;16a1
	push de			;16a2
	ld a,l			;16a3
	out (099h),a		;16a4
	ld a,h			;16a6
	or 040h		;16a7   ; el bit 6: para escribir
	out (099h),a		;16a9
	ld c,002h		;16ab
columna_del_punto:
	ld b,008h		;16ad
	push de			;16af
linea_del_punto:
	ld a,(de)			;16b0
	out (098h),a		;16b1
	inc de			;16b3   ; el dibujo va por parejas: un byte si y otro no
	inc de			;16b4
	djnz linea_del_punto		;16b5
	pop de			;16b7
	inc de			;16b8
	dec c			;16b9
	jr nz,columna_del_punto		;16ba
	pop de			;16bc
	ld hl,00010h		;16bd
	add hl,de			;16c0
	ex de,hl			;16c1
	pop hl			;16c2
	inc h			;16c3
	pop bc			;16c4
	djnz fila_del_punto		;16c5
	ret			;16c7
punto_de_la_nave_1:		; Los suyos entran por la izquierda
	ld a,(0c719h)		;16c8   ; lee: puntos de la nave 1
	sub 001h		;16cb
	ld de,0045bh		;16cd
	jp pinta_un_punto		;16d0
punto_de_la_nave_2:		; Los suyos entran por la derecha
	ld a,(0c797h)		;16d3   ; lee: puntos de la nave 2
	ld c,a			;16d6
	ld a,00ah		;16d7
	sub c			;16d9
	ld de,0047bh		;16da
	jp pinta_un_punto		;16dd
parpadea_prorroga:
	ld a,(00171h)		;16e0   ; lee: cuadros hasta el siguiente parpadeo del rotulo de prorroga
	dec a			;16e3
	ld (00171h),a		;16e4   ; guarda: cuadros hasta el siguiente parpadeo del rotulo de prorroga
	and a			;16e7
	ret nz			;16e8
	ld a,018h		;16e9   ; 24 cuadros con el rotulo y 24 sin el
	ld (00171h),a		;16eb   ; guarda: cuadros hasta el siguiente parpadeo del rotulo de prorroga
	ld a,(00172h)		;16ee   ; lee: parpadeos del rotulo de prorroga; el bit 0 dice si se ve
	inc a			;16f1
	ld (00172h),a		;16f2   ; guarda: parpadeos del rotulo de prorroga; el bit 0 dice si se ve
	and 001h		;16f5
	jp nz,borra_el_reloj		;16f7
	ld hl,00b68h		;16fa   ; columna 13 de la fila 11
	ld de,004bbh		;16fd
	ld b,002h		;1700
fila_del_rotulo:
	push bc			;1702
	push hl			;1703
	push de			;1704
	ld a,l			;1705
	out (099h),a		;1706
	ld a,h			;1708
	or 040h		;1709   ; el bit 6: para escribir
	out (099h),a		;170b
	ex de,hl			;170d
	ld de,00006h		;170e
	ld c,e			;1711
columna_del_rotulo:
	push hl			;1712
	ld b,008h		;1713
linea_del_rotulo:
	ld a,(hl)			;1715
	out (098h),a		;1716
	add hl,de			;1718
	djnz linea_del_rotulo		;1719
	pop hl			;171b
	inc hl			;171c
	dec c			;171d
	jr nz,columna_del_rotulo		;171e
	pop hl			;1720
	ld de,00030h		;1721
	add hl,de			;1724
	ex de,hl			;1725
	pop hl			;1726
	inc h			;1727
	pop bc			;1728
	djnz fila_del_rotulo		;1729
	ret			;172b
rellena_vram:		; BC bytes E desde la direccion HL de la VRAM
	ld a,l			;172c
	out (099h),a		;172d
	ld a,h			;172f
	or 040h		;1730   ; el bit 6: para escribir
	out (099h),a		;1732
otro_byte:
	ld a,e			;1734
	out (098h),a		;1735
	dec bc			;1737
	ld a,b			;1738
	or c			;1739
	jr nz,otro_byte		;173a
	ret			;173c
pinta_letra:		; La letra A, donde este apuntando la VRAM
	push bc			;173d
	push hl			;173e   ; letra por ocho
	sub 020h		;173f   ; la primera es el espacio
	ld l,a			;1741
	ld h,000h		;1742
	add hl,hl			;1744
	add hl,hl			;1745
	add hl,hl			;1746
	ld bc,0051bh		;1747
	add hl,bc			;174a
	ld b,008h		;174b
linea_de_la_letra:
	ld a,(hl)			;174d
	out (098h),a		;174e   ; ocho lineas
	inc hl			;1750
	djnz linea_de_la_letra		;1751
	pop hl			;1753
	pop bc			;1754
	ret			;1755
toca_tono:		; Canal A: periodo HL, volumen E, y D al registro 7 del PSG
	push af			;1756
	add a,a			;1757   ; el registro del periodo es el doble del canal
	push af			;1758
	out (0a0h),a		;1759
	ld a,l			;175b
	out (0a1h),a		;175c
	pop af			;175e
	inc a			;175f
	out (0a0h),a		;1760
	ld a,h			;1762
	out (0a1h),a		;1763
	pop af			;1765
	add a,008h		;1766   ; 8 a 10, los volumenes
	out (0a0h),a		;1768
	ld a,e			;176a
	out (0a1h),a		;176b
	ld a,007h		;176d   ; el registro 7: que canales estan abiertos
	out (0a0h),a		;176f
	ld a,d			;1771
	and 03fh		;1772
	or 080h		;1774
	out (0a1h),a		;1776
	ret			;1778
toca_ruido:		; Canal A: periodo de ruido E y C al registro 7
	push af			;1779
	ld a,(00103h)		;177a   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 080h		;177d   ; fuera del partido, a todo volumen
	jp nz,ruido_del_partido		;177f
	ld a,00fh		;1782
	jp manda_el_ruido		;1784
ruido_del_partido:
	ld a,(018f0h)		;1787   ; lee: volumen del ruido, que se apaga solo
	or a			;178a
	dec a			;178b   ; en el partido el volumen baja uno cada vez
	ld (018f0h),a		;178c   ; guarda: volumen del ruido, que se apaga solo
	and 00fh		;178f
manda_el_ruido:
	ld d,a			;1791
	ld a,e			;1792
	push af			;1793
	ld e,c			;1794
	ld a,006h		;1795   ; registro 6, el periodo del ruido
	out (0a0h),a		;1797
	pop af			;1799
	out (0a1h),a		;179a
	pop af			;179c
	add a,008h		;179d
	out (0a0h),a		;179f
	ld a,d			;17a1
	out (0a1h),a		;17a2
	ld a,007h		;17a4
	out (0a0h),a		;17a6
	ld a,e			;17a8
	and 03fh		;17a9
	or 080h		;17ab
	out (0a1h),a		;17ad
	ret			;17af

; ----------------------------------------------------------------------
; ===== QUE SUENA =====
; ----------------------------------------------------------------------
musica_gol_1:
	ld hl,01fc8h		;17b0
	ld (018e1h),hl		;17b3   ; guarda: por donde va la partitura (+0)
	jp arranca_la_partitura		;17b6
musica_gol_2:
	ld hl,01fe5h		;17b9
	ld (018e1h),hl		;17bc   ; guarda: por donde va la partitura (+0)
	jp arranca_la_partitura		;17bf
musica_prorroga:
	ld hl,01dc7h		;17c2
	ld (018e1h),hl		;17c5   ; guarda: por donde va la partitura (+0)
	jp arranca_la_partitura		;17c8
fanfarria:
	ld a,001h		;17cb
	ld (01cd8h),a		;17cd   ; guarda: solo se escribe
	ld hl,01f67h		;17d0
	ld (018e1h),hl		;17d3   ; guarda: por donde va la partitura (+0)
arranca_la_partitura:
	ld hl,019e9h		;17d6   ; al acabarla, manda el sonido del partido
	ld (018dfh),hl		;17d9   ; guarda: rutina para cuando se acaba la partitura (+0)
	ld a,001h		;17dc
	ld (018deh),a		;17de   ; guarda: cuadros que le quedan a la nota
	ld (018ddh),a		;17e1   ; guarda: FF, sin musica: manda el motor de efectos; 1, suena una partitura
	ret			;17e4
son_bola_en_pared:
	ld hl,001f9h		;17e5
	jp golpe		;17e8
son_nave_en_pared:
	ld hl,002f6h		;17eb
	jp golpe		;17ee
son_choque_de_naves:
	ld hl,00259h		;17f1
golpe:		; Volumen segun la fuerza (A), al menos 10
	push hl			;17f4
golpe_con_tono:
	or 00ah		;17f5
	cp 00fh		;17f7
	jp c,golpe_mas_fuerte		;17f9
	ld a,00fh		;17fc
golpe_mas_fuerte:
	ld hl,00178h		;17fe   ; HL -> volumen del golpe
	cp (hl)			;1801   ; contra: volumen del golpe
	pop hl			;1802
	jp c,golpe_fin		;1803   ; si ya suena uno mas fuerte, nada
	ld (00178h),a		;1806   ; guarda: volumen del golpe
	ld (00176h),hl		;1809   ; guarda: tono del golpe (+0)
golpe_fin:
	ret			;180c
son_forcejeo:		; Mientras los dos estan encima de la bola: el volumen sube segun se acercan
	ld hl,000ffh		;180d
	push hl			;1810
	srl a		;1811
	srl a		;1813
	srl a		;1815
	srl a		;1817
	xor 015h		;1819
	or 001h		;181b
	jp golpe_con_tono		;181d
son_captura:
	ld a,00fh		;1820
	ld (001a2h),a		;1822   ; guarda: volumen de la captura
	ret			;1825
son_disparo:		; Mas fuerte cuanto mas cerca estaba la bola
	push af			;1826
	ld a,000h		;1827
	ld (0019ah),a		;1829   ; guarda: solo se escribe
	pop af			;182c
	srl a		;182d
	srl a		;182f
	srl a		;1831
	srl a		;1833
	xor 00fh		;1835
	and 00ch		;1837
	or 004h		;1839
	ld hl,01cd6h		;183b   ; HL -> volumen del disparo
	cp (hl)			;183e   ; contra: volumen del disparo
	jp c,disparo_fin		;183f
	ld (01cd6h),a		;1842   ; guarda: volumen del disparo
disparo_fin:
	ret			;1845
son_giro:
	ld hl,00774h		;1846
	ld (0019dh),hl		;1849   ; guarda: solo se escribe (+0)
	ld a,00fh		;184c
	ld (0019ch),a		;184e   ; guarda: volumen del giro
	ret			;1851
son_silbato:		; Empieza la jugada
	ld hl,00000h		;1852
	ld (001a0h),hl		;1855   ; guarda: solo se escribe (+0)
	ld a,01fh		;1858
	ld (0019fh),a		;185a   ; guarda: volumen del saque, al doble
	ld hl,00086h		;185d
	ld (001a3h),hl		;1860   ; guarda: solo se escribe (+0)
	ret			;1863
son_bocina:		; Se acabo el tiempo
	ld a,03bh		;1864
	ld (001a5h),a		;1866   ; guarda: volumen de la bocina del final
	ret			;1869

; ----------------------------------------------------------------------
; CODIGO SIN USO: un sexto efecto, entero y con su ret, al que no apunta ningun call, jp ni palabra de la ROM.
; ----------------------------------------------------------------------
son_sin_uso:
	ld a,00fh		;186a
	ld (001a6h),a		;186c   ; guarda: volumen del pitido de las opciones
	ld de,00000h		;186f
	ld hl,(001a3h)		;1872   ; lee: solo se escribe (+0)
	add hl,de			;1875
	ld (001a3h),hl		;1876   ; guarda: solo se escribe (+0)
	ret			;1879
son_opcion:
	ld a,00fh		;187a
	ld (001a6h),a		;187c   ; guarda: volumen del pitido de las opciones
	ld hl,00042h		;187f
	ld (001a3h),hl		;1882   ; guarda: solo se escribe (+0)
	ret			;1885

; ----------------------------------------------------------------------
; ===== LA INTERRUPCION =====
; ----------------------------------------------------------------------
instala_la_interrupcion:
	di			;1886   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,0c3h		;1887   ; un jp en 0x0038
	ld (00038h),a		;1889
	ld hl,interrupcion		;188c
	ld (00039h),hl		;188f
	ld a,0ffh		;1892   ; el motor, por el golpe 0
	ld (01ccfh),a		;1894   ; guarda: motor: por que golpe va, de 0 a 15
	ld (01cc6h),a		;1897   ; guarda: solo se escribe
	inc a			;189a
	ld (01cd9h),a		;189b   ; guarda: tirada de frases sueltas: sube desde FB o FD hasta 0
	inc a			;189e
	ld (01cceh),a		;189f   ; guarda: motor: cuadros hasta el siguiente golpe
	ld hl,019e9h		;18a2   ; al acabar la musica del titulo mandaran los efectos
	ld (018dfh),hl		;18a5   ; guarda: rutina para cuando se acaba la partitura (+0)
	ld a,003h		;18a8   ; una cuenta de tres frases que acaba en dos variables que no lee nadie
	ld (01cd0h),a		;18aa   ; guarda: cuenta de las tres primeras frases; no decide nada
	call frase_principal		;18ad   ; y suena la frase principal
	ei			;18b0
	ret			;18b1
interrupcion:		; Una por cuadro: azar, un paso del juego y a seguir dibujando
	di			;18b2   ; sin interrupciones: la direccion del VDP va en dos mitades
	push af			;18b3
	push bc			;18b4
	push de			;18b5
	push hl			;18b6
	push ix		;18b7
	push iy		;18b9
	exx			;18bb
	ex af,af'			;18bc
	push af			;18bd
	push bc			;18be
	push de			;18bf
	push hl			;18c0
	in a,(099h)		;18c1   ; lee el estado del VDP: con eso queda atendida
	ld hl,00106h		;18c3   ; HL -> cuadros, un byte que da la vuelta
	inc (hl)			;18c6   ; uno mas: cuadros, un byte que da la vuelta
	call azar		;18c7   ; un numero al azar por cuadro
	call cada_interrupcion		;18ca   ; con cerrojo
	pop hl			;18cd
	pop de			;18ce
	pop bc			;18cf
	pop af			;18d0
	ex af,af'			;18d1
	exx			;18d2
	pop iy		;18d3
	pop ix		;18d5
	pop hl			;18d7
	pop de			;18d8
	pop bc			;18d9
	pop af			;18da
	ei			;18db
	ret			;18dc

; ----------------------------------------------------------------------
; DATOS partitura_vars: Por donde va la musica
;   0x18dd..0x18f1  (20 bytes)
DATA_partitura_vars:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 18dd  ................
	defb 000h,000h,000h,000h	; 18ed

; ======================================================================
; CODIGO 0x18f1..0x1cc4  (979 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== SONIDO =====
; Una partitura es una lista de filas: [cuadros] [nota A] [nota B] [nota C], y un 0 al final. Una nota FF calla ese canal y los siguientes,
; y la fila acaba ahi. Cada nota es el desplazamiento dentro de la tabla de 0x2016.
; ----------------------------------------------------------------------
sonido:
	ld hl,00000h		;18f1
	ld (0017eh),hl		;18f4   ; guarda: canal A: volumen (en el droide, columna de la bola)
	ld (00182h),hl		;18f7   ; guarda: canal B: volumen (en el droide, casillas hasta la porteria)
	ld (00186h),hl		;18fa   ; guarda: canal C: volumen (en el droide, bola menos nave en Y, casillas)
	ld a,(0010dh)		;18fd   ; lee: pausa: distinto de 0, parado
	or a			;1900
	jp nz,manda_al_psg		;1901   ; en pausa, silencio
	ld a,(018ddh)		;1904   ; lee: FF, sin musica: manda el motor de efectos; 1, suena una partitura
	or a			;1907
	jp m,efectos		;1908   ; sin partitura: los efectos
	ld a,(018deh)		;190b   ; lee: cuadros que le quedan a la nota
	dec a			;190e
	ld (018deh),a		;190f   ; guarda: cuadros que le quedan a la nota
	and a			;1912
	jp nz,sigue_la_nota		;1913   ; la nota sigue
	ld hl,(018e1h)		;1916   ; lee: por donde va la partitura (+0)
	ld a,(hl)			;1919
	and a			;191a
	jp nz,fila_nueva		;191b   ; un 0: fin
	ld a,0ffh		;191e
	ld (018ddh),a		;1920   ; guarda: FF, sin musica: manda el motor de efectos; 1, suena una partitura
	ld hl,(018dfh)		;1923   ; lee: rutina para cuando se acaba la partitura (+0)
	jp (hl)			;1926   ; la rutina de turno: otra frase en el titulo, los efectos en el partido
fila_nueva:
	ld (018deh),a		;1927   ; guarda: cuadros que le quedan a la nota
	inc hl			;192a
	ld a,(hl)			;192b
	cp 0ffh		;192c   ; FF, callado
	ex de,hl			;192e
	jp nz,nota_a		;192f
	xor a			;1932
	ld (018e6h),a		;1933   ; guarda: nota del canal A: volumen
	ld (018edh),a		;1936   ; guarda: solo se escribe
	jr calla_b_y_c		;1939
nota_a:
	ld b,000h		;193b
	ld c,a			;193d
	ld hl,02016h		;193e   ; la tabla de notas: periodo, resbalon y volumen
	add hl,bc			;1941
	ld c,(hl)			;1942
	inc hl			;1943
	ld b,(hl)			;1944
	inc hl			;1945
	ld (018e3h),bc		;1946   ; guarda: nota del canal A: periodo (+0)
	ld a,(hl)			;194a
	inc hl			;194b
	ld (018e5h),a		;194c   ; guarda: nota del canal A: cuanto resbala el periodo cada cuadro
	ld a,(hl)			;194f
	ld (018e6h),a		;1950   ; guarda: nota del canal A: volumen
	inc de			;1953
	ld a,(de)			;1954
	cp 0ffh		;1955
	jp nz,nota_b		;1957
calla_b_y_c:
	xor a			;195a
	ld (018e9h),a		;195b   ; guarda: nota del canal B: volumen
	ld (018eeh),a		;195e   ; guarda: solo se escribe
	jr calla_c		;1961
nota_b:
	ld b,000h		;1963
	ld c,a			;1965
	ld hl,02016h		;1966
	add hl,bc			;1969
	ld c,(hl)			;196a
	inc hl			;196b
	ld b,(hl)			;196c
	inc hl			;196d
	ld (018e7h),bc		;196e   ; guarda: nota del canal B: periodo (+0)
	inc hl			;1972
	ld a,(hl)			;1973
	ld (018e9h),a		;1974   ; guarda: nota del canal B: volumen
	inc de			;1977
	ld a,(de)			;1978
	cp 0ffh		;1979
	jp nz,nota_c		;197b
calla_c:
	xor a			;197e
	ld (018ech),a		;197f   ; guarda: nota del canal C: volumen
	ld (018efh),a		;1982   ; guarda: solo se escribe
	jr fila_leida		;1985
nota_c:
	ld b,000h		;1987
	ld c,a			;1989
	ld hl,02016h		;198a
	add hl,bc			;198d
	ld c,(hl)			;198e
	inc hl			;198f
	ld b,(hl)			;1990
	inc hl			;1991
	ld (018eah),bc		;1992   ; guarda: nota del canal C: periodo (+0)
	inc hl			;1996
	ld a,(hl)			;1997
	ld (018ech),a		;1998   ; guarda: nota del canal C: volumen
fila_leida:
	inc de			;199b
	ld (018e1h),de		;199c   ; guarda: por donde va la partitura (+0)
sigue_la_nota:
	ld hl,(018e3h)		;19a0   ; lee: nota del canal A: periodo (+0)
	ld (00180h),hl		;19a3   ; guarda: canal A: periodo (en el droide, poste de la derecha)
	ld a,(018e5h)		;19a6   ; lee: nota del canal A: cuanto resbala el periodo cada cuadro
	or a			;19a9
	jp p,resbala_hacia_el_grave		;19aa   ; el resbalon tiene signo
	ld d,0ffh		;19ad
	jp suma_el_resbalon		;19af
resbala_hacia_el_grave:
	ld d,000h		;19b2
suma_el_resbalon:
	ld e,a			;19b4
	add hl,de			;19b5   ; solo el canal A resbala
	ld (018e3h),hl		;19b6   ; guarda: nota del canal A: periodo (+0)
	ld a,(018e6h)		;19b9   ; lee: nota del canal A: volumen
	ld (0017fh),a		;19bc   ; guarda: canal A: 8A, ruido; otra cosa, tono (en el droide, poste de la izquierda)
	and 00fh		;19bf   ; el volumen son los cuatro bits de abajo
	ld (0017eh),a		;19c1   ; guarda: canal A: volumen (en el droide, columna de la bola)
	ld hl,(018e7h)		;19c4   ; lee: nota del canal B: periodo (+0)
	ld (00184h),hl		;19c7   ; guarda: canal B: periodo (en el droide, bola menos nave en X, casillas)
	ld a,(018e9h)		;19ca   ; lee: nota del canal B: volumen
	ld (00183h),a		;19cd   ; guarda: canal B: 8A, ruido (en el droide, bola menos nave en X, 1/256)
	and 00fh		;19d0
	ld (00182h),a		;19d2   ; guarda: canal B: volumen (en el droide, casillas hasta la porteria)
	ld hl,(018eah)		;19d5   ; lee: nota del canal C: periodo (+0)
	ld (00188h),hl		;19d8   ; guarda: canal C: periodo (en el droide, distancia a la bola en Y)
	ld a,(018ech)		;19db   ; lee: nota del canal C: volumen
	ld (00187h),a		;19de   ; guarda: canal C: 8A, ruido (en el droide, distancia a la bola en X)
	and 00fh		;19e1
	ld (00186h),a		;19e3   ; guarda: canal C: volumen (en el droide, bola menos nave en Y, casillas)
	jp manda_al_psg		;19e6
efectos:		; Los sonidos del partido, de menos a mas urgentes: cada uno pisa el canal si suena mas fuerte
	ld a,(0c71bh)		;19e9   ; lee: quien lleva la nave 1: 0 teclado, 1 mando, 2 a 10 droide 1 a 9
	or a			;19ec
	jp nz,rumbo_de_la_nave_2		;19ed   ; los droides no hacen ruido al cambiar de rumbo
	ld a,(0c70eh)		;19f0   ; lee: palanca de la nave 1: 0 a 7, FF quieta
	ld hl,01cd1h		;19f3   ; HL -> ultima direccion de la nave 1 que oyo el motor
	cp (hl)			;19f6   ; contra: ultima direccion de la nave 1 que oyo el motor
	jp z,rumbo_de_la_nave_2		;19f7   ; la nave 1 sigue igual
	ld (01cd1h),a		;19fa   ; guarda: ultima direccion de la nave 1 que oyo el motor
	inc a			;19fd
	jp z,volumen_del_rumbo		;19fe
	ld a,00fh		;1a01   ; a todo volumen; si la ha soltado, callado
volumen_del_rumbo:
	ld (01cd3h),a		;1a03   ; guarda: volumen del cambio de rumbo
rumbo_de_la_nave_2:
	ld a,(0c799h)		;1a06   ; lee: quien lleva la nave 2: 0 teclado, 1 mando, 2 a 10 droide 1 a 9
	or a			;1a09
	jp nz,motor		;1a0a
	ld a,(0c78ch)		;1a0d   ; lee: palanca de la nave 2: 0 a 7, FF quieta
	ld hl,01cd2h		;1a10   ; HL -> ultima direccion de la nave 2 que oyo el motor
	cp (hl)			;1a13   ; contra: ultima direccion de la nave 2 que oyo el motor
	jp z,motor		;1a14
	ld (01cd2h),a		;1a17   ; guarda: ultima direccion de la nave 2 que oyo el motor
	inc a			;1a1a
	jp z,volumen_del_rumbo_2		;1a1b
	ld a,00fh		;1a1e
volumen_del_rumbo_2:
	ld (01cd3h),a		;1a20   ; guarda: volumen del cambio de rumbo
motor:
	ld a,(01cceh)		;1a23   ; lee: motor: cuadros hasta el siguiente golpe
	dec a			;1a26
	ld (01cceh),a		;1a27   ; guarda: motor: cuadros hasta el siguiente golpe
	jp nz,motor_suena		;1a2a
	ld a,006h		;1a2d   ; un golpe cada seis cuadros
	ld (01cceh),a		;1a2f   ; guarda: motor: cuadros hasta el siguiente golpe
	ld a,(01ccfh)		;1a32   ; lee: motor: por que golpe va, de 0 a 15
	inc a			;1a35
	and 00fh		;1a36   ; dieciseis golpes y vuelta a empezar
	ld (01ccfh),a		;1a38   ; guarda: motor: por que golpe va, de 0 a 15
	ld e,a			;1a3b
	ld d,000h		;1a3c
	ld hl,01d86h		;1a3e   ; tres ritmos: sin bola...
	ld a,(0c70dh)		;1a41   ; lee: la bola y la nave 1: 1 nada, 0 la lleva, FF la acaba de empujar
	or a			;1a44
	jp nz,y_si_la_lleva_la_2		;1a45
	ld hl,01d96h		;1a48   ; con la bola la nave 1...
y_si_la_lleva_la_2:
	ld a,(0c78bh)		;1a4b   ; lee: la bola y la nave 2: 1 nada, 0 la lleva, FF la acaba de empujar
	or a			;1a4e
	jp nz,golpe_del_ritmo		;1a4f
	ld hl,01da6h		;1a52   ; y con la bola la nave 2
golpe_del_ritmo:
	add hl,de			;1a55
	ld c,(hl)			;1a56
	ld hl,0017ch		;1a57   ; HL -> droide: dispara (FF) o no (0); en el partido, el ritmo del motor
	ld (hl),c			;1a5a   ; guarda: droide: dispara (FF) o no (0); en el partido, el ritmo del motor
	ld a,(00840h)		;1a5b   ; lee: numero al azar
	and 01fh		;1a5e   ; uno de cada 32, el golpe al azar
	jp nz,volumen_del_golpe		;1a60
	ld a,(00840h)		;1a63   ; lee: numero al azar
	and 00fh		;1a66
	ld c,a			;1a68
	and a			;1a69
volumen_del_golpe:
	ld b,000h		;1a6a
	ld hl,01d6ah		;1a6c
	add hl,bc			;1a6f
	ld a,c			;1a70
	cp 007h		;1a71   ; el azar puede dar de 0 a 15, y golpes solo hay siete
	ld a,(hl)			;1a73
	jp c,periodo_del_golpe		;1a74
	ld a,(0017ch)		;1a77   ; lee: droide: dispara (FF) o no (0); en el partido, el ritmo del motor
	ld c,a			;1a7a
	ld hl,01d6ah		;1a7b
	add hl,bc			;1a7e
	ld a,(hl)			;1a7f
periodo_del_golpe:
	ld (01cd4h),a		;1a80   ; guarda: motor: volumen, que baja cada cuadro
	ld (018f0h),a		;1a83   ; guarda: volumen del ruido, que se apaga solo
	ld hl,01d71h		;1a86
	add hl,bc			;1a89
	add hl,bc			;1a8a
	ld e,(hl)			;1a8b
	inc hl			;1a8c
	ld d,(hl)			;1a8d
	ld (01ccch),de		;1a8e   ; guarda: motor: periodo del ruido (+0)
	ld hl,01d7fh		;1a92
	add hl,bc			;1a95
	ld a,(hl)			;1a96
	ld (01cd5h),a		;1a97   ; guarda: motor: 8A, ruido
motor_suena:
	ld a,(00103h)		;1a9a   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 080h		;1a9d   ; solo mientras se juega
	jp z,motor_se_apaga		;1a9f
	ld a,(018ddh)		;1aa2   ; lee: FF, sin musica: manda el motor de efectos; 1, suena una partitura
	or a			;1aa5
	jp p,motor_se_apaga		;1aa6
	ld (00186h),a		;1aa9   ; guarda: canal C: volumen (en el droide, bola menos nave en Y, casillas)
	ld a,(01cd5h)		;1aac   ; lee: motor: 8A, ruido
	ld (00187h),a		;1aaf   ; guarda: canal C: 8A, ruido (en el droide, distancia a la bola en X)
	ld hl,(01ccch)		;1ab2   ; lee: motor: periodo del ruido (+0)
	ld (00188h),hl		;1ab5   ; guarda: canal C: periodo (en el droide, distancia a la bola en Y)
motor_se_apaga:
	ld a,(01cd4h)		;1ab8   ; lee: motor: volumen, que baja cada cuadro
	or a			;1abb
	jp z,efecto_disparo		;1abc
	ld hl,01cd4h		;1abf   ; HL -> motor: volumen, que baja cada cuadro
	dec (hl)			;1ac2   ; uno menos: motor: volumen, que baja cada cuadro
efecto_disparo:
	ld a,(01cd6h)		;1ac3   ; lee: volumen del disparo
	or a			;1ac6
	jp z,efecto_giro		;1ac7
	ld hl,00186h		;1aca   ; HL -> canal C: volumen (en el droide, bola menos nave en Y, casillas)
	cp (hl)			;1acd   ; contra: canal C: volumen (en el droide, bola menos nave en Y, casillas)
	jp c,disparo_baja		;1ace
	ld (018f0h),a		;1ad1   ; guarda: volumen del ruido, que se apaga solo
	ld a,08ah		;1ad4   ; ruido en el canal C
	ld (00187h),a		;1ad6   ; guarda: canal C: 8A, ruido (en el droide, distancia a la bola en X)
	ld a,014h		;1ad9
	ld (00188h),a		;1adb   ; guarda: canal C: periodo (en el droide, distancia a la bola en Y)
disparo_baja:
	ld hl,01cd6h		;1ade   ; HL -> volumen del disparo
	dec (hl)			;1ae1   ; uno menos: volumen del disparo
efecto_giro:
	ld a,(0019ch)		;1ae2   ; lee: volumen del giro
	or a			;1ae5
	jp z,efecto_silbato		;1ae6
	ld hl,00182h		;1ae9   ; HL -> canal B: volumen (en el droide, casillas hasta la porteria)
	cp (hl)			;1aec   ; contra: canal B: volumen (en el droide, casillas hasta la porteria)
	jp c,giro_baja		;1aed
	ld (018f0h),a		;1af0   ; guarda: volumen del ruido, que se apaga solo
	ld a,08ah		;1af3
	ld (00183h),a		;1af5   ; guarda: canal B: 8A, ruido (en el droide, bola menos nave en X, 1/256)
	ld a,(00840h)		;1af8   ; lee: numero al azar
	and 01fh		;1afb   ; ruido de periodo al azar
	ld (00184h),a		;1afd   ; guarda: canal B: periodo (en el droide, bola menos nave en X, casillas)
giro_baja:
	ld hl,0019ch		;1b00   ; HL -> volumen del giro
	dec (hl)			;1b03   ; uno menos: volumen del giro
efecto_silbato:
	ld a,(0019fh)		;1b04   ; lee: volumen del saque, al doble
	or a			;1b07
	jp z,efecto_rumbo		;1b08
	srl a		;1b0b
	ld hl,00186h		;1b0d   ; HL -> canal C: volumen (en el droide, bola menos nave en Y, casillas)
	cp (hl)			;1b10   ; contra: canal C: volumen (en el droide, bola menos nave en Y, casillas)
	jp c,silbato_baja		;1b11
	ld (018f0h),a		;1b14   ; guarda: volumen del ruido, que se apaga solo
	ld a,08ah		;1b17
	ld (00187h),a		;1b19   ; guarda: canal C: 8A, ruido (en el droide, distancia a la bola en X)
	ld a,01fh		;1b1c
	ld (00188h),a		;1b1e   ; guarda: canal C: periodo (en el droide, distancia a la bola en Y)
silbato_baja:
	ld hl,0019fh		;1b21   ; HL -> volumen del saque, al doble
	dec (hl)			;1b24   ; uno menos: volumen del saque, al doble
efecto_rumbo:
	ld a,(01cd3h)		;1b25   ; lee: volumen del cambio de rumbo
	or a			;1b28
	jp z,efecto_golpe		;1b29
	ld hl,0017eh		;1b2c   ; HL -> canal A: volumen (en el droide, columna de la bola)
	cp (hl)			;1b2f   ; contra: canal A: volumen (en el droide, columna de la bola)
	jp c,rumbo_baja		;1b30
	ld (018f0h),a		;1b33   ; guarda: volumen del ruido, que se apaga solo
	ld a,08ah		;1b36
	ld (0017fh),a		;1b38   ; guarda: canal A: 8A, ruido; otra cosa, tono (en el droide, poste de la izquierda)
	ld a,00ch		;1b3b
	ld (00180h),a		;1b3d   ; guarda: canal A: periodo (en el droide, poste de la derecha)
rumbo_baja:
	ld hl,01cd3h		;1b40   ; HL -> volumen del cambio de rumbo
	dec (hl)			;1b43   ; uno menos: volumen del cambio de rumbo
efecto_golpe:
	ld a,(00178h)		;1b44   ; lee: volumen del golpe
	or a			;1b47
	jp z,efecto_captura		;1b48
	ld hl,00182h		;1b4b   ; HL -> canal B: volumen (en el droide, casillas hasta la porteria)
	cp (hl)			;1b4e   ; contra: canal B: volumen (en el droide, casillas hasta la porteria)
	jp c,golpe_baja		;1b4f
	ld (00182h),a		;1b52   ; guarda: canal B: volumen (en el droide, casillas hasta la porteria)
	xor a			;1b55
	ld (00183h),a		;1b56   ; guarda: canal B: 8A, ruido (en el droide, bola menos nave en X, 1/256)
	ld hl,00176h		;1b59   ; HL -> tono del golpe (+0)
	ld (00184h),hl		;1b5c   ; guarda: canal B: periodo (en el droide, bola menos nave en X, casillas)
golpe_baja:
	ld a,(00178h)		;1b5f   ; lee: volumen del golpe
	srl a		;1b62   ; se apaga a tres cuartos cada cuadro
	ld c,a			;1b64
	srl a		;1b65
	add a,c			;1b67
	ld (00178h),a		;1b68   ; guarda: volumen del golpe
efecto_captura:
	ld a,(001a2h)		;1b6b   ; lee: volumen de la captura
	or a			;1b6e
	jp z,efecto_bocina		;1b6f
	ld hl,001a2h		;1b72   ; HL -> volumen de la captura
	dec (hl)			;1b75   ; uno menos: volumen de la captura
	ld hl,00182h		;1b76   ; HL -> canal B: volumen (en el droide, casillas hasta la porteria)
	cp (hl)			;1b79   ; contra: canal B: volumen (en el droide, casillas hasta la porteria)
	jp c,captura_canal_c		;1b7a
	ld (00182h),a		;1b7d   ; guarda: canal B: volumen (en el droide, casillas hasta la porteria)
	ld hl,002f5h		;1b80   ; dos tonos que rozan, 0x2F5 y 0x2FF, en dos canales
	ld (00184h),hl		;1b83   ; guarda: canal B: periodo (en el droide, bola menos nave en X, casillas)
	ld (00183h),a		;1b86   ; guarda: canal B: 8A, ruido (en el droide, bola menos nave en X, 1/256)
captura_canal_c:
	ld hl,00186h		;1b89   ; HL -> canal C: volumen (en el droide, bola menos nave en Y, casillas)
	cp (hl)			;1b8c   ; contra: canal C: volumen (en el droide, bola menos nave en Y, casillas)
	jp c,efecto_bocina		;1b8d
	ld (00186h),a		;1b90   ; guarda: canal C: volumen (en el droide, bola menos nave en Y, casillas)
	ld hl,002ffh		;1b93
	ld (00188h),hl		;1b96   ; guarda: canal C: periodo (en el droide, distancia a la bola en Y)
	ld (00187h),a		;1b99   ; guarda: canal C: 8A, ruido (en el droide, distancia a la bola en X)
efecto_bocina:
	ld a,(001a5h)		;1b9c   ; lee: volumen de la bocina del final
	or a			;1b9f
	jp z,efecto_opcion		;1ba0
	and 001h		;1ba3   ; un cuadro si y otro no
	cpl			;1ba5   ; cpl da FE o FF: suma 254 o 255 a 0x1DD y sale 0x2DB o 0x2DC
	ld e,a			;1ba6
	ld d,000h		;1ba7
	ld hl,001ddh		;1ba9
	add hl,de			;1bac
	ld (00180h),hl		;1bad   ; guarda: canal A: periodo (en el droide, poste de la derecha)
	ld (00184h),hl		;1bb0   ; guarda: canal B: periodo (en el droide, bola menos nave en X, casillas)
	and 00fh		;1bb3
	ld (0017eh),a		;1bb5   ; guarda: canal A: volumen (en el droide, columna de la bola)
	ld (00182h),a		;1bb8   ; guarda: canal B: volumen (en el droide, casillas hasta la porteria)
	ld (0017fh),a		;1bbb   ; guarda: canal A: 8A, ruido; otra cosa, tono (en el droide, poste de la izquierda)
	ld (00183h),a		;1bbe   ; guarda: canal B: 8A, ruido (en el droide, bola menos nave en X, 1/256)
	ld hl,001a5h		;1bc1   ; HL -> volumen de la bocina del final
	dec (hl)			;1bc4   ; uno menos: volumen de la bocina del final
efecto_opcion:
	ld a,(001a6h)		;1bc5   ; lee: volumen del pitido de las opciones
	or a			;1bc8
	jp z,manda_al_psg		;1bc9
	ld hl,00186h		;1bcc   ; HL -> canal C: volumen (en el droide, bola menos nave en Y, casillas)
	cp (hl)			;1bcf   ; contra: canal C: volumen (en el droide, bola menos nave en Y, casillas)
	jp c,opcion_tono		;1bd0
	ld (00186h),a		;1bd3   ; guarda: canal C: volumen (en el droide, bola menos nave en Y, casillas)
opcion_tono:
	ld (00187h),a		;1bd6   ; guarda: canal C: 8A, ruido (en el droide, distancia a la bola en X)
	ld hl,002a2h		;1bd9
	ld (00188h),a		;1bdc   ; guarda A y no HL: el periodo 0x2A2 que acaba de cargar no se usa, y el tono es el volumen
	ld a,(001a6h)		;1bdf   ; lee: volumen del pitido de las opciones
	dec a			;1be2
	ld (001a6h),a		;1be3   ; guarda: volumen del pitido de las opciones
manda_al_psg:		; Los tres canales, cada uno como tono o como ruido
	ld a,(0017eh)		;1be6   ; lee: canal A: volumen (en el droide, columna de la bola)
	or a			;1be9
	jp nz,canal_a		;1bea
	ld a,0feh		;1bed   ; 1111 1110: abierto el tono del canal A
	ld (01cd7h),a		;1bef   ; guarda: que canales estan abiertos: registro 7 del PSG
	ld d,a			;1bf2
	ld hl,00000h		;1bf3
	xor a			;1bf6
	ld e,000h		;1bf7
	call toca_tono		;1bf9   ; canal A
	jp canal_b		;1bfc
canal_a:
	ld a,(0017fh)		;1bff   ; lee: canal A: 8A, ruido; otra cosa, tono (en el droide, poste de la izquierda)
	cp 08ah		;1c02
	jp nz,canal_a_tono		;1c04
	ld de,(00180h)		;1c07   ; lee: canal A: periodo (en el droide, poste de la derecha)
	ld a,0f7h		;1c0b   ; 1111 0111: abierto el ruido del canal A
	ld (01cd7h),a		;1c0d   ; guarda: que canales estan abiertos: registro 7 del PSG
	ld c,a			;1c10
	xor a			;1c11
	call toca_ruido		;1c12   ; canal A
	jp canal_b		;1c15
canal_a_tono:
	ld e,00fh		;1c18
	ld a,0feh		;1c1a
	ld (01cd7h),a		;1c1c   ; guarda: que canales estan abiertos: registro 7 del PSG
	ld d,a			;1c1f
	ld hl,(00180h)		;1c20   ; lee: canal A: periodo (en el droide, poste de la derecha)
	xor a			;1c23
	call toca_tono		;1c24   ; canal A
canal_b:
	ld a,(00182h)		;1c27   ; lee: canal B: volumen (en el droide, casillas hasta la porteria)
	or a			;1c2a
	jp nz,canal_b_ruido		;1c2b
	ld a,(01cd7h)		;1c2e   ; lee: que canales estan abiertos: registro 7 del PSG
	and 0fdh		;1c31
	ld (01cd7h),a		;1c33   ; guarda: que canales estan abiertos: registro 7 del PSG
	ld d,a			;1c36
	ld hl,00000h		;1c37
	ld a,001h		;1c3a
	ld e,000h		;1c3c
	call toca_tono		;1c3e   ; canal A
	jp canal_c		;1c41
canal_b_ruido:
	ld a,(00183h)		;1c44   ; lee: canal B: 8A, ruido (en el droide, bola menos nave en X, 1/256)
	cp 08ah		;1c47
	jp nz,canal_b_tono		;1c49
	ld de,(00184h)		;1c4c   ; lee: canal B: periodo (en el droide, bola menos nave en X, casillas)
	ld a,(01cd7h)		;1c50   ; lee: que canales estan abiertos: registro 7 del PSG
	and 0efh		;1c53
	ld (01cd7h),a		;1c55   ; guarda: que canales estan abiertos: registro 7 del PSG
	ld c,a			;1c58
	ld a,001h		;1c59
	call toca_ruido		;1c5b   ; canal A
	jp canal_c		;1c5e
canal_b_tono:
	ld e,00fh		;1c61
	ld a,(01cd7h)		;1c63   ; lee: que canales estan abiertos: registro 7 del PSG
	and 0fdh		;1c66
	ld (01cd7h),a		;1c68   ; guarda: que canales estan abiertos: registro 7 del PSG
	ld d,a			;1c6b
	ld hl,(00184h)		;1c6c   ; lee: canal B: periodo (en el droide, bola menos nave en X, casillas)
	ld a,001h		;1c6f
	call toca_tono		;1c71   ; canal A
canal_c:
	ld a,(00186h)		;1c74   ; lee: canal C: volumen (en el droide, bola menos nave en Y, casillas)
	or a			;1c77
	jp nz,canal_c_ruido		;1c78
	ld a,(01cd7h)		;1c7b   ; lee: que canales estan abiertos: registro 7 del PSG
	and 0fbh		;1c7e
	ld (01cd7h),a		;1c80   ; guarda: que canales estan abiertos: registro 7 del PSG
	ld d,a			;1c83
	ld hl,00000h		;1c84
	ld a,002h		;1c87
	ld e,000h		;1c89
	call toca_tono		;1c8b   ; canal A
	jp psg_hecho		;1c8e
canal_c_ruido:
	ld a,(00187h)		;1c91   ; lee: canal C: 8A, ruido (en el droide, distancia a la bola en X)
	cp 08ah		;1c94
	jp nz,canal_c_tono		;1c96
	ld de,(00188h)		;1c99   ; lee: canal C: periodo (en el droide, distancia a la bola en Y)
	ld a,(01cd7h)		;1c9d   ; lee: que canales estan abiertos: registro 7 del PSG
	and 0dfh		;1ca0
	ld (01cd7h),a		;1ca2   ; guarda: que canales estan abiertos: registro 7 del PSG
	ld c,a			;1ca5
	ld a,002h		;1ca6
	call toca_ruido		;1ca8   ; canal A
	jp psg_hecho		;1cab
canal_c_tono:
	ld e,00fh		;1cae
	ld a,(01cd7h)		;1cb0   ; lee: que canales estan abiertos: registro 7 del PSG
	and 0fbh		;1cb3
	ld (01cd7h),a		;1cb5   ; guarda: que canales estan abiertos: registro 7 del PSG
	ld d,a			;1cb8
	ld e,00fh		;1cb9
	ld hl,(00188h)		;1cbb   ; lee: canal C: periodo (en el droide, distancia a la bola en Y)
	ld a,002h		;1cbe
	call toca_tono		;1cc0   ; canal A
psg_hecho:
	ret			;1cc3

; ----------------------------------------------------------------------
; DATOS motor_vars: Variables del motor y de los efectos. En 0x1CC9 hay un
;   puntero a 0x1DB6 que ninguna instruccion lee
;   0x1cc4..0x1cda  (22 bytes)
DATA_motor_vars:
	defb 000h,000h,000h,000h,000h,0b6h,01dh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1cc4  ................
	defb 000h,000h,000h,000h,000h,000h	; 1cd4

; ======================================================================
; CODIGO 0x1cda..0x1d6a  (144 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA MUSICA DEL TITULO SE COMPONE SOBRE LA MARCHA =====
; Cada vez que se acaba una frase se decide aqui cual es la siguiente. Hay cinco escritas: una principal (0x1EAE) y cuatro sueltas
; (0x1DE3, 0x1E07, 0x1E35 y 0x1E64). Con el numero al azar por debajo de 63 (63 de 256 veces) empieza una tirada de dos o cuatro frases sueltas;
; si no, se repite la principal.
; FALLO: el `jr nc` de 0x1D26 esta al reves. Con el azar de 0 a 5 va a comparar con 9 (siempre menor: 0x1E64) y con 6 o mas a comparar
; con 3 (siempre mayor: 0x1DE3). Las frases 0x1E07 y 0x1E35 no suenan nunca. Con `jr c` saldrian las cuatro.
; ----------------------------------------------------------------------
frase_siguiente:
	ld a,(01cd9h)		;1cda   ; lee: tirada de frases sueltas: sube desde FB o FD hasta 0
	and a			;1cdd
	jr nz,frase_suelta		;1cde   ; a mitad de una tirada
	ld a,(01cd0h)		;1ce0   ; lee: cuenta de las tres primeras frases; no decide nada
	and a			;1ce3
	jr z,empieza_tirada_o_no		;1ce4   ; al acabar la tercera frase escribe en 0x1CC4, 0x1CC7 y 0x1CD8, que no lee nadie
	dec a			;1ce6
	ld (01cd0h),a		;1ce7   ; guarda: cuenta de las tres primeras frases; no decide nada
	and a			;1cea
	jr nz,empieza_tirada_o_no		;1ceb
	dec a			;1ced
	ld (01cc7h),a		;1cee   ; guarda: solo se escribe
	ld a,0ffh		;1cf1
	ld (01cd8h),a		;1cf3   ; guarda: solo se escribe
	xor a			;1cf6
	ld (01cc4h),a		;1cf7   ; guarda: solo se escribe
empieza_tirada_o_no:
	ld a,(00840h)		;1cfa   ; lee: numero al azar
	cp 03fh		;1cfd
	jp nc,frase_principal		;1cff   ; 193 de 256 veces: la principal
	and 001h		;1d02
	ld a,0fbh		;1d04   ; FB: cuatro frases sueltas y la principal
	jr nz,apunta_la_tirada		;1d06
	ld a,0fdh		;1d08   ; FD: dos y la principal
apunta_la_tirada:
	ld (01cd9h),a		;1d0a   ; guarda: tirada de frases sueltas: sube desde FB o FD hasta 0
frase_suelta:
	inc a			;1d0d
	ld (01cd9h),a		;1d0e   ; guarda: tirada de frases sueltas: sube desde FB o FD hasta 0
	and a			;1d11
	jr z,frase_principal		;1d12   ; acabada la tirada, la principal
	ld c,a			;1d14
	ld a,(00840h)		;1d15   ; lee: numero al azar
	and 007h		;1d18   ; de 0 a 7
	push af			;1d1a
	ld a,c			;1d1b
	cp 0ffh		;1d1c
	pop bc			;1d1e
	ld a,b			;1d1f
	jr nz,cual_de_las_cuatro		;1d20
	add a,004h		;1d22   ; en la ultima de la tirada, cuatro mas: de 4 a 11
cual_de_las_cuatro:
	cp 006h		;1d24
	jr nc,mayor_que_cinco		;1d26   ; al reves: tenia que ser jr c
	cp 009h		;1d28   ; aqui solo llega de 0 a 5, asi que nunca es 9 o mas
	jr nc,frase_que_no_suena_1		;1d2a
	ld hl,01e64h		;1d2c
	ld (018e1h),hl		;1d2f   ; guarda: por donde va la partitura (+0)
	jr y_que_suene		;1d32
frase_que_no_suena_1:
	ld hl,01e35h		;1d34
	ld (018e1h),hl		;1d37   ; guarda: por donde va la partitura (+0)
	jr y_que_suene		;1d3a
mayor_que_cinco:
	cp 003h		;1d3c   ; aqui solo llega de 6 en adelante, asi que nunca es menor que 3
	jr nc,frase_suelta_a		;1d3e
	ld hl,01e07h		;1d40
	ld (018e1h),hl		;1d43   ; guarda: por donde va la partitura (+0)
	jr y_que_suene		;1d46
frase_suelta_a:
	ld hl,01de3h		;1d48
	ld (018e1h),hl		;1d4b   ; guarda: por donde va la partitura (+0)
	jr y_que_suene		;1d4e
frase_principal:
	ld hl,01eaeh		;1d50
	ld (018e1h),hl		;1d53   ; guarda: por donde va la partitura (+0)
y_que_suene:
	ld a,000h		;1d56
	ld (01cc6h),a		;1d58   ; guarda: solo se escribe
	ld hl,frase_siguiente		;1d5b   ; y al acabar, otra vez aqui
	ld (018dfh),hl		;1d5e   ; guarda: rutina para cuando se acaba la partitura (+0)
	ld a,001h		;1d61
	ld (018deh),a		;1d63   ; guarda: cuadros que le quedan a la nota
	ld (018ddh),a		;1d66   ; guarda: FF, sin musica: manda el motor de efectos; 1, suena una partitura
	ret			;1d69

; ----------------------------------------------------------------------
; DATOS motor_volumenes: Los siete golpes del motor: volumen
;   0x1d6a..0x1d71  (7 bytes)
DATA_motor_volumenes:
	defb 00ah,00eh,00dh,010h,00fh,00dh,00dh	; 1d6a

; ----------------------------------------------------------------------
; DATOS motor_periodos: Y periodo del ruido
;   0x1d71..0x1d7f  (14 bytes)
DATA_motor_periodos:
	defw 00000h,0001fh,00017h,00001h,00003h,00005h,00007h	; 1d71

; ----------------------------------------------------------------------
; DATOS motor_que_son: 8A: todos son ruido
;   0x1d7f..0x1d86  (7 bytes)
DATA_motor_que_son:
	defb 08ah,08ah,08ah,08ah,08ah,08ah,08ah	; 1d7f

; ----------------------------------------------------------------------
; DATOS motor_ritmos: Tres ritmos de 16 golpes: sin bola, con la bola la nave
;   1 y con la bola la nave 2
;   0x1d86..0x1db6  (48 bytes)
DATA_motor_ritmos:
	defb 003h,005h,004h,005h,004h,004h,005h,005h,000h,005h,004h,005h,004h,004h,005h,005h	; 1d86  ................
	defb 001h,005h,002h,006h,005h,004h,004h,005h,002h,004h,005h,002h,004h,005h,006h,004h	; 1d96  ................
	defb 001h,005h,006h,005h,006h,004h,006h,005h,004h,005h,006h,005h,006h,004h,006h,006h	; 1da6  ................

; ----------------------------------------------------------------------
; DATOS motor_resto_sin_uso: Nueve bytes detras de los ritmos: solo los nombra
;   el puntero de 0x1CC9, que no lee nadie
;   0x1db6..0x1dbf  (9 bytes)
DATA_motor_resto_sin_uso:
	defb 006h,004h,006h,009h,006h,003h,006h,00ch,000h	; 1db6  .........

; ----------------------------------------------------------------------
; DATOS notas_sueltas_sin_uso: Dos partituras de una sola nota (59 y 5
;   cuadros) a las que no apunta nada
;   0x1dbf..0x1dc7  (8 bytes)
DATA_notas_sueltas_sin_uso:
	defb 03bh,040h,0ffh,000h	; 1dbf
	defb 005h,040h,0ffh,000h	; 1dc3

; ----------------------------------------------------------------------
; DATOS partitura_prorroga: Prorroga: ocho notas, solo el canal A
;   0x1dc7..0x1de3  (28 bytes)
DATA_partitura_prorroga:
	defb 00ah,06ch,0ffh,00ah,060h,0ffh,00ah,054h,0ffh,007h,040h,04ch,0ffh,003h,0ffh,00ah	; 1dc7  .l..`..T..@L....
	defb 040h,0ffh,00ah,034h,0ffh,00ah,028h,0ffh,00ah,020h,0ffh,000h	; 1dd7  @..4..(.. ..

; ----------------------------------------------------------------------
; DATOS frase_a: Titulo, frase suelta
;   0x1de3..0x1e07  (36 bytes)
DATA_frase_a:
	defb 009h,00ch,0ffh,00fh,0ffh,003h,008h,0ffh,02dh,0ffh,003h,000h,0ffh,015h,0ffh,009h	; 1de3  ........-.......
	defb 00ch,0ffh,00fh,0ffh,003h,008h,0ffh,02dh,0ffh,003h,0bch,0ech,000h,003h,0ffh,012h	; 1df3  .......-........
	defb 0b4h,0ech,048h,000h	; 1e03

; ----------------------------------------------------------------------
; DATOS frase_b_no_suena: Titulo, frase suelta que no suena nunca por el salto
;   de 0x1D26
;   0x1e07..0x1e35  (46 bytes)
DATA_frase_b_no_suena:
	defb 009h,00ch,0ffh,00fh,0ffh,003h,008h,0ffh,02dh,0ffh,003h,000h,0ffh,003h,0ffh,012h	; 1e07  ........-.......
	defb 07ch,0ech,0c4h,009h,00ch,0c0h,094h,00fh,0ffh,003h,008h,0ffh,009h,0ffh,003h,008h	; 1e17  |...............
	defb 0ffh,021h,0ffh,003h,0bch,06ch,000h,00fh,0bch,0ech,060h,006h,0ffh,000h	; 1e27  .!...l....`...

; ----------------------------------------------------------------------
; DATOS frase_c_no_suena: Titulo, frase suelta que no suena nunca por el salto
;   de 0x1D26
;   0x1e35..0x1e64  (47 bytes)
DATA_frase_c_no_suena:
	defb 009h,00ch,0ffh,00fh,0ffh,003h,008h,0ffh,02dh,0ffh,003h,000h,0ffh,015h,0ffh,009h	; 1e35  ........-.......
	defb 00ch,0ffh,00fh,0ffh,003h,008h,0ffh,009h,0ffh,003h,008h,0ffh,021h,0ffh,003h,0e8h	; 1e45  ............!...
	defb 000h,0ffh,003h,0e8h,0ffh,006h,0d8h,0ffh,006h,0b4h,0ffh,006h,044h,0ffh,000h	; 1e55  ............D..

; ----------------------------------------------------------------------
; DATOS frase_d: Titulo, frase suelta
;   0x1e64..0x1eae  (74 bytes)
DATA_frase_d:
	defb 009h,00ch,0ffh,00fh,0ffh,003h,008h,0ffh,009h,0ffh,009h,00ch,0ffh,00fh,0ffh,006h	; 1e64  ................
	defb 00ch,0ffh,006h,070h,0ffh,003h,044h,000h,0ffh,003h,044h,0ffh,006h,07ch,0ffh,006h	; 1e74  ...p..D...D..|..
	defb 044h,0ffh,006h,070h,0ffh,00ch,00ch,0ffh,00ch,0b8h,0ffh,003h,0f4h,008h,0ffh,009h	; 1e84  D..p............
	defb 0f4h,0ffh,003h,0f8h,008h,0ffh,009h,0f8h,0ffh,00ch,0e4h,0ffh,00ch,0e8h,0ffh,003h	; 1e94  ................
	defb 044h,000h,0ffh,009h,044h,0ffh,00ch,01ch,0ffh,000h	; 1ea4  D...D.....

; ----------------------------------------------------------------------
; DATOS frase_principal_datos: Titulo, la frase principal
;   0x1eae..0x1f67  (185 bytes)
DATA_frase_principal_datos:
	defb 009h,00ch,0ffh,003h,0ffh,009h,0bch,0ffh,003h,0ffh,003h,0ech,09ch,008h,006h,0ech	; 1eae  ................
	defb 09ch,0ffh,003h,0ffh,009h,00ch,0ffh,00fh,0ffh,009h,0bch,0ffh,003h,0ffh,003h,0d8h	; 1ebe  ................
	defb 000h,0ffh,006h,0d8h,0ffh,003h,0ffh,009h,080h,010h,0ffh,003h,0ffh,009h,00ch,0ffh	; 1ece  ................
	defb 003h,0ffh,009h,0bch,0ffh,003h,0ffh,003h,0ech,09ch,008h,006h,0ech,09ch,0ffh,003h	; 1ede  ................
	defb 0ffh,009h,00ch,0ffh,00fh,0ffh,009h,0bch,0ffh,003h,0ffh,003h,0b4h,000h,0ffh,006h	; 1eee  ................
	defb 0b4h,0ffh,003h,0ffh,009h,07ch,0ffh,003h,0ffh,009h,00ch,0ffh,003h,0ffh,009h,0bch	; 1efe  .....|..........
	defb 0ffh,003h,0ffh,003h,0ech,09ch,008h,006h,0ech,09ch,0ffh,003h,0ffh,009h,00ch,0ffh	; 1f0e  ................
	defb 00fh,0ffh,009h,0bch,0ffh,003h,0ffh,003h,0d8h,000h,0ffh,006h,0d8h,0ffh,003h,0ffh	; 1f1e  ................
	defb 009h,080h,010h,0ffh,003h,0ffh,012h,0b4h,018h,0fch,006h,0ffh,003h,07ch,0ech,008h	; 1f2e  .............|..
	defb 00fh,07ch,0ech,0c4h,006h,0ffh,004h,0d4h,084h,0dch,002h,0ffh,004h,0d4h,084h,0dch	; 1f3e  .|..............
	defb 002h,0ffh,004h,0d4h,018h,09ch,008h,0ffh,003h,0d4h,018h,000h,003h,0d4h,018h,09ch	; 1f4e  ................
	defb 006h,0d0h,014h,094h,00ch,0cch,010h,08ch,000h	; 1f5e  .........

; ----------------------------------------------------------------------
; DATOS partitura_saque: La fanfarria del saque
;   0x1f67..0x1fc8  (97 bytes)
DATA_partitura_saque:
	defb 009h,00ch,0ffh,003h,0ffh,009h,0bch,0ffh,003h,0ffh,003h,0ech,09ch,008h,006h,0ech	; 1f67  ................
	defb 09ch,0ffh,003h,0ffh,009h,00ch,0ffh,00fh,0ffh,009h,0bch,0ffh,003h,0ffh,003h,0d8h	; 1f77  ................
	defb 000h,0ffh,006h,0d8h,0ffh,003h,0ffh,009h,080h,010h,0ffh,003h,0ffh,012h,0b4h,018h	; 1f87  ................
	defb 0fch,006h,0ffh,003h,07ch,0ech,008h,00fh,07ch,0ech,0c4h,006h,0ffh,004h,0d4h,084h	; 1f97  ....|...|.......
	defb 0dch,002h,0ffh,004h,0d4h,084h,0c8h,00eh,0ffh,003h,0d4h,018h,000h,003h,0d4h,018h	; 1fa7  ................
	defb 09ch,003h,0d4h,018h,09ch,006h,0d0h,014h,094h,003h,0cch,010h,08ch,009h,004h,0ffh	; 1fb7  ................
	defb 000h	; 1fc7

; ----------------------------------------------------------------------
; DATOS partitura_gol_1: Gol de la nave 1
;   0x1fc8..0x1fe5  (29 bytes)
DATA_partitura_gol_1:
	defb 008h,074h,0e0h,078h,010h,0a8h,0f0h,0ach,008h,074h,0e0h,078h,010h,0ach,0a8h,0f0h	; 1fc8  .t.x.....t.x....
	defb 018h,0b0h,0a8h,0f0h,008h,0a0h,0c4h,0f0h,028h,084h,0c4h,0f0h,000h	; 1fd8  ........(....

; ----------------------------------------------------------------------
; DATOS partitura_gol_2: Gol de la nave 2
;   0x1fe5..0x2016  (49 bytes)
DATA_partitura_gol_2:
	defb 008h,0c4h,0ffh,014h,08ch,020h,04ch,004h,0ffh,008h,0c4h,0ffh,018h,08ch,020h,04ch	; 1fe5  ..... L....... L
	defb 010h,090h,024h,050h,008h,094h,028h,054h,008h,098h,02ch,058h,008h,09ch,030h,05ch	; 1ff5  ..$P..(T..,X..0\
	defb 004h,0a4h,034h,060h,004h,0a8h,038h,064h,004h,0a8h,03ch,068h,004h,0a8h,040h,06ch	; 2005  ..4`..8d..<h..@l
	defb 000h	; 2015

; ----------------------------------------------------------------------
; DATOS notas: 64 notas: periodo, lo que resbala cada cuadro (con signo) y
;   volumen en los cuatro bits de abajo
;   0x2016..0x2116  (256 bytes)
DATA_notas:
	defb 003h,000h,000h,08ah	; 2016
	defb 004h,000h,0fdh,08ah	; 201a
	defb 005h,000h,000h,08ah	; 201e
	defb 05ah,002h,000h,0c8h	; 2022
	defb 06fh,004h,000h,0a2h	; 2026
	defb 06fh,004h,000h,0a4h	; 202a
	defb 06fh,004h,000h,0a6h	; 202e
	defb 0bbh,003h,000h,0c8h	; 2032
	defb 059h,002h,000h,0a2h	; 2036
	defb 059h,002h,000h,0a3h	; 203a
	defb 059h,002h,000h,0a4h	; 203e
	defb 059h,002h,000h,0a5h	; 2042
	defb 059h,002h,000h,0a6h	; 2046
	defb 059h,002h,000h,0a7h	; 204a
	defb 059h,002h,000h,0a8h	; 204e
	defb 059h,002h,000h,0a9h	; 2052
	defb 059h,002h,000h,0aah	; 2056
	defb 045h,006h,000h,0c8h	; 205a
	defb 0f3h,003h,000h,0a8h	; 205e
	defb 0f9h,001h,000h,0a3h	; 2062
	defb 0f9h,001h,000h,0a4h	; 2066
	defb 0f9h,001h,000h,0a5h	; 206a
	defb 0f9h,001h,000h,0a6h	; 206e
	defb 0f9h,001h,000h,0a7h	; 2072
	defb 0f9h,001h,000h,0a8h	; 2076
	defb 0f9h,001h,000h,0a9h	; 207a
	defb 0f9h,001h,000h,0aah	; 207e
	defb 0f9h,001h,000h,0ach	; 2082
	defb 0a7h,006h,000h,0c8h	; 2086
	defb 017h,002h,000h,0a6h	; 208a
	defb 00ch,001h,000h,0a6h	; 208e
	defb 0f9h,001h,000h,0c8h	; 2092
	defb 0f5h,002h,000h,0c8h	; 2096
	defb 074h,007h,000h,0a6h	; 209a
	defb 0bah,003h,000h,0a1h	; 209e
	defb 0bah,003h,000h,0a2h	; 20a2
	defb 0bah,003h,000h,0a3h	; 20a6
	defb 0bah,003h,000h,0a4h	; 20aa
	defb 0bah,003h,000h,0a5h	; 20ae
	defb 0bah,003h,000h,0a6h	; 20b2
	defb 0bah,003h,06ah,0a6h	; 20b6
	defb 0bah,003h,000h,0a7h	; 20ba
	defb 0ddh,001h,000h,0a6h	; 20be
	defb 0efh,000h,000h,0a6h	; 20c2
	defb 0efh,000h,01ah,0a6h	; 20c6
	defb 0c3h,001h,000h,0c8h	; 20ca
	defb 0b3h,004h,000h,0c4h	; 20ce
	defb 0b3h,004h,000h,0cch	; 20d2
	defb 0eah,005h,000h,0a6h	; 20d6
	defb 0f5h,002h,000h,0a6h	; 20da
	defb 022h,003h,000h,0a8h	; 20de
	defb 0f6h,002h,000h,0c4h	; 20e2
	defb 0f6h,002h,000h,0c6h	; 20e6
	defb 0f6h,002h,000h,0c8h	; 20ea
	defb 0b3h,004h,000h,0c8h	; 20ee
	defb 0cbh,002h,000h,0a8h	; 20f2
	defb 065h,001h,000h,0a6h	; 20f6
	defb 0a3h,002h,000h,0c8h	; 20fa
	defb 052h,001h,000h,0c8h	; 20fe
	defb 0f9h,004h,000h,0a8h	; 2102
	defb 03eh,001h,000h,0a6h	; 2106
	defb 0cch,002h,000h,0c8h	; 210a
	defb 02fh,004h,000h,0c8h	; 210e
	defb 0a3h,002h,000h,0a6h	; 2112

; ======================================================================
; CODIGO 0x2116..0x2247  (305 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL TITULO =====
; ----------------------------------------------------------------------
titulo:		; Pasa las paginas: el logotipo, los creditos y, tras un partido, el marcador
	ld a,(00103h)		;2116   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 008h		;2119
	jp nz,titulo_sigue		;211b   ; tras un partido el marcador se queda hasta que se acabe la frase
	ld a,(00168h)		;211e   ; lee: paso del fundido del titulo
	and a			;2121
	jp nz,fundido		;2122   ; a mitad de un fundido
titulo_sigue:
	ld a,(0016ah)		;2125   ; lee: cuadros que se queda la pagina del titulo
	and a			;2128
	jp nz,pagina_quieta		;2129   ; pagina quieta
	ld hl,(018e1h)		;212c   ; lee: por donde va la partitura (+0)
	inc hl			;212f
	ld a,(hl)			;2130
	cp 0ffh		;2131   ; cambia de pagina solo al acabar una frase de la musica
	ret nz			;2133
	ld a,(00116h)		;2134   ; lee: tecla recien apretada, en ASCII; FF, ninguna
	cp 0ffh		;2137
	jr nz,pasa_la_pagina		;2139
	inc a			;213b
	ld (00116h),a		;213c   ; guarda: tecla recien apretada, en ASCII; FF, ninguna
pasa_la_pagina:
	ld a,(00169h)		;213f   ; lee: pagina del titulo
	inc a			;2142
	ld (00169h),a		;2143   ; guarda: pagina del titulo
	add a,a			;2146   ; dos bytes por pagina; la 0 de la lista se salta
	ld e,a			;2147
	ld d,000h		;2148
	ld a,(00103h)		;214a   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 008h		;214d   ; despues de un partido
	jp nz,lista_tras_el_partido		;214f
	ld hl,(00145h)		;2152   ; lee: lista de paginas del titulo que toca (+0)
	jp lee_la_pagina		;2155
lista_tras_el_partido:
	ld hl,023e1h		;2158
lee_la_pagina:
	add hl,de			;215b
	ld e,(hl)			;215c
	inc hl			;215d
	ld d,(hl)			;215e
	ld a,d			;215f
	or e			;2160
	jr z,pagina_del_logotipo		;2161   ; 0: el logotipo
	ld a,d			;2163
	cp 0ffh		;2164   ; FFFF: fin de la lista
	jr z,vuelta_a_la_primera		;2166
	jp pagina_de_texto		;2168   ; una direccion: 64 letras
vuelta_a_la_primera:
	xor a			;216b
	ld (00169h),a		;216c   ; guarda: pagina del titulo
pagina_del_logotipo:
	ld hl,00b00h		;216f   ; borra las dos filas
	ld bc,00200h		;2172
	ld e,000h		;2175
	call rellena_vram		;2177   ; bC bytes E desde la direccion HL de la VRAM
	ld a,030h		;217a   ; la fila 11, columna 6
	out (099h),a		;217c
	ld a,04bh		;217e
	out (099h),a		;2180
	ld hl,02247h		;2182
	call media_fila_del_logotipo		;2185   ; diez letras; cada una son 16 x 8 puntos en cuatro bytes
	ld a,030h		;2188   ; VRAM 0x0C30: patrones, fila 12, columna 6, para escribir
	out (099h),a		;218a
	ld a,04ch		;218c
	out (099h),a		;218e
	ld hl,0224bh		;2190
media_fila_del_logotipo:		; Diez letras; cada una son 16 x 8 puntos en cuatro bytes
	ld b,00ah		;2193
letra_del_logotipo:
	push bc			;2195
	push hl			;2196
	ld c,004h		;2197
linea_del_logotipo:
	ld b,004h		;2199
	ld e,(hl)			;219b
ensancha:
	rl e		;219c   ; cada bit, dos: el dibujo se ensancha al doble
	push af			;219e
	rl d		;219f
	pop af			;21a1
	rl d		;21a2
	djnz ensancha		;21a4
	ld a,d			;21a6
	out (098h),a		;21a7   ; y cada linea sale dos veces
	push hl			;21a9   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;21aa
	out (098h),a		;21ab
	inc hl			;21ad
	dec c			;21ae
	jr nz,linea_del_logotipo		;21af
	pop hl			;21b1   ; y ahora la mitad derecha: los cuatro bits de abajo
	ld c,004h		;21b2
linea_de_la_derecha:
	ld b,004h		;21b4   ; cuatro bits, ocho puntos
	ld e,(hl)			;21b6
ensancha_la_derecha:
	rr e		;21b7   ; lo mismo, metiendo los bits por arriba
	push af			;21b9
	rr d		;21ba
	pop af			;21bc
	rr d		;21bd
	djnz ensancha_la_derecha		;21bf
	ld a,d			;21c1
	out (098h),a		;21c2
	push hl			;21c4   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;21c5
	out (098h),a		;21c6
	inc hl			;21c8
	dec c			;21c9
	jr nz,linea_de_la_derecha		;21ca
	inc hl			;21cc
	inc hl			;21cd
	inc hl			;21ce
	inc hl			;21cf
	pop bc			;21d0
	djnz letra_del_logotipo		;21d1
	jp empieza_el_fundido		;21d3
pagina_de_texto:
	and a			;21d6
	jp nz,dos_filas_de_letras		;21d7   ; 0x00FF: el marcador
	call pinta_el_marcador		;21da   ; diez puntos vacios y el reloj
	jp empieza_el_fundido		;21dd
dos_filas_de_letras:
	ld a,000h		;21e0   ; VRAM 0x0B00: patrones, fila 11, columna 0, para escribir
	out (099h),a		;21e2
	ld a,04bh		;21e4
	out (099h),a		;21e6
	ld b,040h		;21e8   ; 64 letras: dos filas enteras
una_letra:
	ld a,(de)			;21ea
	inc de			;21eb
	call pinta_letra		;21ec   ; la letra A, donde este apuntando la VRAM
	djnz una_letra		;21ef
empieza_el_fundido:
	ld a,00fh		;21f1   ; quince pasos de color
	ld (00168h),a		;21f3   ; guarda: paso del fundido del titulo
	ld a,0c8h		;21f6   ; 200 cuadros quieta
	ld (0016ah),a		;21f8   ; guarda: cuadros que se queda la pagina del titulo
	ld a,002h		;21fb
	ld (00142h),a		;21fd   ; guarda: cuadros entre dos pasos del fundido
	ret			;2200
fundido:		; Cambia el color de las dos filas cada dos cuadros, por la rueda de quince colores
	ld hl,00142h		;2201   ; HL -> cuadros entre dos pasos del fundido
	dec (hl)			;2204   ; uno menos: cuadros entre dos pasos del fundido
	ret nz			;2205
	push af			;2206
	or a			;2207
	jp p,rueda_al_derecho		;2208
	neg		;220b   ; para irse, la rueda al reves
	dec a			;220d
	jp pinta_el_color		;220e
rueda_al_derecho:
	ld b,a			;2211
	ld a,00fh		;2212
	sub b			;2214
pinta_el_color:
	ld ix,001b9h		;2215   ; la rueda de colores
	ld (0221eh),a		;2219   ; escribe el n del (ix+n) que viene ahora
	ld a,(ix+000h)		;221c
	ld e,a			;221f   ; todo el rotulo, de un color
	ld hl,02b00h		;2220
	ld bc,00200h		;2223
	call rellena_vram		;2226   ; bC bytes E desde la direccion HL de la VRAM
	pop af			;2229
	or a			;222a
	jp m,sube_el_paso		;222b
	dec a			;222e
	jp guarda_el_paso		;222f
sube_el_paso:
	inc a			;2232
guarda_el_paso:
	ld (00168h),a		;2233   ; guarda: paso del fundido del titulo
	ld a,002h		;2236
	ld (00142h),a		;2238   ; guarda: cuadros entre dos pasos del fundido
	ret			;223b
pagina_quieta:
	dec a			;223c
	ld (0016ah),a		;223d   ; guarda: cuadros que se queda la pagina del titulo
	ret nz			;2240
	ld a,0f1h		;2241   ; F1: quince pasos para irse
	ld (00168h),a		;2243   ; guarda: paso del fundido del titulo
	ret			;2246

; ----------------------------------------------------------------------
; DATOS logotipo: El rotulo BALLBLAZER del titulo: diez letras de 8 x 8, que
;   se pintan al doble (16 x 16)
;   0x2247..0x2297  (80 bytes)
DATA_logotipo:
	defb 003h,003h,007h,00fh,01ch,039h,07fh,0feh	; 2247  .....9..
	defb 0c0h,080h,000h,0e7h,0c1h,09fh,033h,07fh	; 224f  ......3.
	defb 000h,000h,001h,0f3h,0e7h,0ceh,09ch,0bdh	; 2257  ........
	defb 0f7h,0e7h,0ceh,09ch,039h,073h,0e7h,0efh	; 225f  ....9s..
	defb 0bch,038h,070h,0feh,0cch,099h,0f3h,0e7h	; 2267  .8p.....
	defb 01eh,01ch,038h,073h,0e0h,0cfh,099h,0bfh	; 226f  ..8s....
	defb 000h,000h,000h,0fbh,0f0h,0e3h,0cfh,0dfh	; 2277  ........
	defb 000h,000h,000h,0fch,079h,0e3h,007h,0efh	; 227f  ....y...
	defb 000h,000h,000h,0feh,0cch,0f9h,083h,0f7h	; 2287  ........
	defb 000h,000h,000h,0ffh,0e0h,0c0h,080h,080h	; 228f  ........

; ----------------------------------------------------------------------
; DATOS texto_copyright: "A LUCASFILM PRODUCTION / Copyright 1987 Lucasfilm
;   Ltd."
;   0x2297..0x22d7  (64 bytes)
DATA_texto_copyright:
	defb 020h,020h,020h,020h,020h,041h,020h,04ch,055h,043h,041h,053h,046h,049h,04ch,04dh,020h,050h,052h,04fh,044h,055h,043h,054h,049h,04fh,04eh,020h,020h,020h,020h,020h	; 2297       A LUCASFILM PRODUCTION     
	defb 020h,020h,043h,06fh,070h,079h,072h,069h,067h,068h,074h,020h,031h,039h,038h,037h,020h,04ch,075h,063h,061h,073h,066h,069h,06ch,06dh,020h,04ch,074h,064h,02eh,020h	; 22b7    Copyright 1987 Lucasfilm Ltd. 

; ----------------------------------------------------------------------
; DATOS texto_adaptado: "Adapated for MSX by / Mr. Micro Ltd. 1987" (asi, con
;   la errata)
;   0x22d7..0x2317  (64 bytes)
DATA_texto_adaptado:
	defb 020h,020h,020h,020h,020h,020h,020h,041h,064h,061h,070h,061h,074h,065h,064h,020h,066h,06fh,072h,020h,04dh,053h,058h,020h,062h,079h,020h,020h,020h,020h,020h,020h	; 22d7         Adapated for MSX by      
	defb 020h,020h,020h,020h,020h,020h,020h,04dh,072h,02eh,020h,04dh,069h,063h,072h,06fh,020h,04ch,074h,064h,02eh,020h,031h,039h,038h,037h,020h,020h,020h,020h,020h,020h	; 22f7         Mr. Micro Ltd. 1987      

; ----------------------------------------------------------------------
; DATOS texto_original: "Original Game Design (Atari): / David Levine -
;   LucasFilm Ltd."; solo tras teclear MOYA
;   0x2317..0x2357  (64 bytes)
DATA_texto_original:
	defb 020h,020h,04fh,072h,069h,067h,069h,06eh,061h,06ch,020h,047h,061h,06dh,065h,020h,044h,065h,073h,069h,067h,06eh,020h,028h,041h,074h,061h,072h,069h,029h,03ah,020h	; 2317    Original Game Design (Atari): 
	defb 020h,020h,044h,061h,076h,069h,064h,020h,04ch,065h,076h,069h,06eh,065h,020h,02dh,020h,04ch,075h,063h,061h,073h,046h,069h,06ch,06dh,020h,04ch,074h,064h,02eh,020h	; 2337    David Levine - LucasFilm Ltd. 

; ----------------------------------------------------------------------
; DATOS texto_conversion: "Converted to MSX-1 and MSX-2: / Rob Nicholson - Mr.
;   Micro Ltd."; solo tras teclear MOYA
;   0x2357..0x2397  (64 bytes)
DATA_texto_conversion:
	defb 020h,043h,06fh,06eh,076h,065h,072h,074h,065h,064h,020h,074h,06fh,020h,04dh,053h,058h,02dh,031h,020h,061h,06eh,064h,020h,04dh,053h,058h,02dh,032h,03ah,020h,020h	; 2357   Converted to MSX-1 and MSX-2:  
	defb 020h,052h,06fh,062h,020h,04eh,069h,063h,068h,06fh,06ch,073h,06fh,06eh,020h,02dh,020h,04dh,072h,02eh,020h,04dh,069h,063h,072h,06fh,020h,04ch,074h,064h,02eh,020h	; 2377   Rob Nicholson - Mr. Micro Ltd. 

; ----------------------------------------------------------------------
; DATOS texto_rotofoils: "Rotofoils Handcrafted / By Jim and Moya"; solo tras
;   teclear MOYA
;   0x2397..0x23d7  (64 bytes)
DATA_texto_rotofoils:
	defb 020h,020h,020h,020h,020h,052h,06fh,074h,06fh,066h,06fh,069h,06ch,073h,020h,048h,061h,06eh,064h,063h,072h,061h,066h,074h,065h,064h,020h,020h,020h,020h,020h,020h	; 2397       Rotofoils Handcrafted      
	defb 020h,020h,020h,020h,020h,020h,020h,042h,079h,020h,04ah,069h,06dh,020h,061h,06eh,064h,020h,04dh,06fh,079h,061h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 23b7         By Jim and Moya          

; ----------------------------------------------------------------------
; DATOS paginas_normales: Logotipo, copyright, logotipo, adaptacion y vuelta
;   (FFFF)
;   0x23d7..0x23e1  (10 bytes)
DATA_paginas_normales:
	defw 00000h,02297h,00000h,022d7h,0ffffh	; 23d7

; ----------------------------------------------------------------------
; DATOS paginas_tras_el_partido: Marcador (00FF), logotipo y copyright
;   0x23e1..0x23eb  (10 bytes)
DATA_paginas_tras_el_partido:
	defw 00000h,000ffh,00000h,02297h,0ffffh	; 23e1

; ----------------------------------------------------------------------
; DATOS paginas_moya: Las cuatro de creditos, con el logotipo entre medias
;   0x23eb..0x23fd  (18 bytes)
DATA_paginas_moya:
	defw 00000h,02297h,00000h,02317h,00000h,02357h,00000h,02397h,0ffffh	; 23eb

; ======================================================================
; CODIGO 0x23fd..0x2627  (554 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL DROIDE =====
; Los nueve droides son el mismo programa. De uno a otro cambia un solo numero (0x2627): 1F, 3B, 57, 73, 8F, AB, C7, E3 y FF. Sirve para dos
; cosas.
; - Atencion: en cada cuadro se saca un numero al azar y solo si es menor que el suyo el droide piensa. Si no, repite el rumbo que llevaba
; (3 de cada 4 veces) o suelta la palanca (1 de cada 4), y no dispara. El 1 piensa 31 de cada 256 cuadros; el 9, 255.
; - Alcance: desde cuantas casillas de la porteria se atreve a tirar: 6, 8, 9, 11, 13, 15, 16, 18 y 20.
; Para apuntar mira lo mismo que un jugador: en que columna de SU pantalla estan la bola, los dos postes y el rival.
; ----------------------------------------------------------------------
droide:		; A, nivel (1 a 9); IY, su nave. Devuelve en A el rumbo y en C el boton
	ld hl,a_por_ella+2		;23fd   ; la tabla de los nueve numeros (empieza en 0x2627; se entra con 1 a 9)
	ld e,a			;2400
	ld d,000h		;2401
	add hl,de			;2403
	ld a,(hl)			;2404
	ld (0017dh),a		;2405   ; guarda: droide: su nivel, 1F a FF
	ld a,(00103h)		;2408   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 080h		;240b
	jp nz,piensa_o_no		;240d
	ld a,0ffh		;2410   ; no se juega: quieto y sin boton
	ld c,000h		;2412
	ret			;2414
piensa_o_no:
	ld a,(00840h)		;2415   ; lee: numero al azar
	ld hl,0017dh		;2418   ; HL -> droide: su nivel, 1F a FF
	cp (hl)			;241b   ; contra: droide: su nivel, 1F a FF
	jp c,piensa		;241c   ; menor que su numero: piensa
	ld a,(iy+00eh)		;241f   ; no piensa: el rumbo que llevaba
	ld c,a			;2422
	call azar		;2423   ; numero al azar en A y en 0x0840
	ld a,(00840h)		;2426   ; lee: numero al azar
	cp 040h		;2429
	ld a,c			;242b
	jp nc,sin_boton_y_vuelve		;242c   ; tres de cada cuatro veces lo repite
	ld a,0ffh		;242f   ; una de cada cuatro suelta la palanca
sin_boton_y_vuelve:
	ld c,000h		;2431
	ret			;2433
piensa:
	xor a			;2434
	ld (0017ch),a		;2435   ; guarda: droide: dispara (FF) o no (0); en el partido, el ritmo del motor
	push iy		;2438   ; que nave es
	pop hl			;243a
	ld de,0c700h		;243b   ; DE -> X de la nave 1, 1/65536
	sbc hl,de		;243e
	ld a,h			;2440
	or l			;2441
	jp nz,es_la_nave_2		;2442
	xor a			;2445
	jp donde_esta_la_bola		;2446
es_la_nave_2:
	ld a,002h		;2449
donde_esta_la_bola:
	ld b,a			;244b
	and a			;244c
	ld a,b			;244d
	and a			;244e
	jp nz,donde_esta_la_bola_nave2		;244f
	ld a,(0c829h)		;2452   ; la bola menos la nave, en X
	ld (00183h),a		;2455   ; guarda: canal B: 8A, ruido (en el droide, bola menos nave en X, 1/256)
	ld a,(0c82ah)		;2458   ; lee: bola menos nave 1, en X, casillas
	ld (00184h),a		;245b   ; guarda: canal B: periodo (en el droide, bola menos nave en X, casillas)
	and a			;245e
	jp p,distancia_x		;245f   ; y sin signo
	ld a,(0c82ch)		;2462   ; lee: nave 1 menos bola, en X, casillas
distancia_x:
	ld (00187h),a		;2465   ; guarda: canal C: 8A, ruido (en el droide, distancia a la bola en X)
	ld a,(0c825h)		;2468   ; y en Y
	ld (00185h),a		;246b   ; guarda: canal B: periodo, byte alto (en el droide, bola menos nave en Y, 1/256)
	ld a,(0c826h)		;246e   ; lee: bola menos nave 1, en Y, casillas
	ld (00186h),a		;2471   ; guarda: canal C: volumen (en el droide, bola menos nave en Y, casillas)
	and a			;2474
	jp p,distancia_y		;2475
	ld a,(0c828h)		;2478   ; lee: nave 1 menos bola, en Y, casillas
distancia_y:
	ld (00188h),a		;247b   ; guarda: canal C: periodo (en el droide, distancia a la bola en Y)
	jp esta_cerca		;247e
donde_esta_la_bola_nave2:
	ld a,(0c833h)		;2481   ; lee: bola menos nave 2, en X, 1/256 de casilla
	ld (00183h),a		;2484   ; guarda: canal B: 8A, ruido (en el droide, bola menos nave en X, 1/256)
	ld a,(0c834h)		;2487   ; lee: bola menos nave 2, en X, casillas
	ld (00184h),a		;248a   ; guarda: canal B: periodo (en el droide, bola menos nave en X, casillas)
	and a			;248d
	jp p,distancia_x_2		;248e
	ld a,(0c832h)		;2491   ; lee: nave 2 menos bola, en X, casillas
distancia_x_2:
	ld (00187h),a		;2494   ; guarda: canal C: 8A, ruido (en el droide, distancia a la bola en X)
	ld a,(0c82fh)		;2497   ; lee: bola menos nave 2, en Y, 1/256 de casilla
	ld (00185h),a		;249a   ; guarda: canal B: periodo, byte alto (en el droide, bola menos nave en Y, 1/256)
	ld a,(0c830h)		;249d   ; lee: bola menos nave 2, en Y, casillas
	ld (00186h),a		;24a0   ; guarda: canal C: volumen (en el droide, bola menos nave en Y, casillas)
	and a			;24a3
	jp p,distancia_y_2		;24a4
	ld a,(0c82eh)		;24a7   ; lee: nave 2 menos bola, en Y, casillas
distancia_y_2:
	ld (00188h),a		;24aa   ; guarda: canal C: periodo (en el droide, distancia a la bola en Y)
esta_cerca:
	ld a,002h		;24ad   ; a menos de tres casillas en X
	ld hl,00187h		;24af   ; HL -> canal C: 8A, ruido (en el droide, distancia a la bola en X)
	cp (hl)			;24b2   ; contra: canal C: 8A, ruido (en el droide, distancia a la bola en X)
	jp nc,tambien_en_y		;24b3
	ld a,004h		;24b6   ; a menos de cinco
	cp (hl)			;24b8   ; contra: canal C: 8A, ruido (en el droide, distancia a la bola en X)
	jp nc,a_defender		;24b9
	jp a_por_la_bola		;24bc   ; mas lejos: a por ella
tambien_en_y:
	ld hl,00188h		;24bf   ; HL -> canal C: periodo (en el droide, distancia a la bola en Y)
	cp (hl)			;24c2   ; contra: canal C: periodo (en el droide, distancia a la bola en Y)
	jp nc,la_tiene_a_mano		;24c3   ; y a menos de tres en Y
a_defender:
	jp defiende		;24c6
la_tiene_a_mano:		; A menos de tres casillas de la bola en los dos ejes
	ld a,b			;24c9
	and a			;24ca
	jp nz,la_tiene_a_mano_nave2		;24cb
	ld a,(0c846h)		;24ce   ; cuantas casillas le faltan para la porteria
	ld (00182h),a		;24d1   ; guarda: canal B: volumen (en el droide, casillas hasta la porteria)
	ld hl,(0c851h)		;24d4   ; los dos postes sumados: a que lado queda el centro
	ld de,(0c849h)		;24d7   ; lee: poste de mas X de Y=55 menos nave 1, en X, 1/256 de casilla
	add hl,de			;24db
	sla h		;24dc
	ld a,004h		;24de   ; rumbo de frente a la porteria de Y=55
	jp rumbo_a_la_porteria		;24e0
la_tiene_a_mano_nave2:
	ld a,(0c85eh)		;24e3   ; lee: nave 2 menos poste de menos X de Y=0, en Y, casillas
	ld (00182h),a		;24e6   ; guarda: canal B: volumen (en el droide, casillas hasta la porteria)
	ld hl,(0c85bh)		;24e9   ; lee: poste de mas X de Y=0 menos nave 2, en X, 1/256 de casilla
	ld de,(0c863h)		;24ec   ; lee: poste de menos X de Y=0 menos nave 2, en X, 1/256 de casilla
	add hl,de			;24f0
	sla h		;24f1
	ld a,008h		;24f3   ; rumbo de frente a la porteria de Y=0
rumbo_a_la_porteria:
	ld (0017bh),a		;24f5   ; guarda: droide: bit del rumbo de frente
	ld a,002h		;24f8
	jp nc,la_lleva_o_no		;24fa
	xor 003h		;24fd   ; el centro queda al otro lado
la_lleva_o_no:
	ld (0017ah),a		;24ff   ; guarda: droide: bits del rumbo de lado
	ld a,(iy+00dh)		;2502   ; la bola y la nave que piensa: 1 nada, 0 la lleva, FF la acaba de empujar
	or a			;2505
	jp z,con_la_bola		;2506   ; la lleva
	ld a,(00176h)		;2509   ; lee: tono del golpe (+0)
	cp 0ffh		;250c   ; suena el forcejeo: el rival tambien esta encima
	jp nz,a_por_la_bola		;250e
	ld a,(00178h)		;2511   ; lee: volumen del golpe
	cp 008h		;2514   ; y suena fuerte
	jp c,a_por_la_bola		;2516
dispara:
	ld a,0ffh		;2519
	ld (0017ch),a		;251b   ; guarda: droide: dispara (FF) o no (0); en el partido, el ritmo del motor
a_por_la_bola:		; Rumbo en diagonal hacia donde va a estar: le suma la velocidad de la bola
	ld hl,(00183h)		;251e   ; lee: canal B: 8A, ruido (en el droide, bola menos nave en X, 1/256)
	ld de,(0c803h)		;2521   ; lee: velocidad X de la bola, 1/256 de casilla
	add hl,de			;2525
	ld (00183h),hl		;2526   ; guarda: canal B: 8A, ruido (en el droide, bola menos nave en X, 1/256)
	ld hl,(00185h)		;2529   ; lee: canal B: periodo, byte alto (en el droide, bola menos nave en Y, 1/256)
	ld de,(0c806h)		;252c   ; lee: velocidad Y de la bola, 1/256 de casilla
	add hl,de			;2530
	ld (00185h),hl		;2531   ; guarda: canal B: periodo, byte alto (en el droide, bola menos nave en Y, 1/256)
	ld a,006h		;2534   ; hacia mas X y mas Y
	push af			;2536
	ld a,(00184h)		;2537   ; lee: canal B: periodo (en el droide, bola menos nave en X, casillas)
	or a			;253a
	jp p,mira_la_y		;253b
	pop af			;253e
	xor 003h		;253f   ; hacia menos X
	push af			;2541
mira_la_y:
	ld a,(00186h)		;2542   ; lee: canal C: volumen (en el droide, bola menos nave en Y, casillas)
	or a			;2545
	jp p,rumbo_decidido		;2546
	pop af			;2549
	xor 00ch		;254a   ; hacia menos Y
	push af			;254c
rumbo_decidido:
	pop af			;254d
	jp rumbo_en_c		;254e
con_la_bola:
	ld a,(0017dh)		;2551   ; lee: droide: su nivel, 1F a FF
	srl a		;2554
	srl a		;2556
	srl a		;2558
	srl a		;255a
	adc a,004h		;255c   ; alcance: nivel / 16 + 4, y uno mas si el nivel tiene el bit 3
	ld hl,00182h		;255e   ; HL -> canal B: volumen (en el droide, casillas hasta la porteria)
	cp (hl)			;2561   ; contra: canal B: volumen (en el droide, casillas hasta la porteria)
	jp c,acercate		;2562   ; aun esta lejos: a seguir acercandose
	ld a,b			;2565
	and a			;2566
	jp nz,columnas_de_la_vista_2		;2567
	ld a,(0c747h)		;256a   ; lee: vista 1: columna de la bola menos 80; 80, no se ve
	ld (0017eh),a		;256d   ; guarda: canal A: volumen (en el droide, columna de la bola)
	ld a,(0c749h)		;2570   ; lee: vista 1: columna del poste de la izquierda menos 80
	ld (0017fh),a		;2573   ; guarda: canal A: 8A, ruido; otra cosa, tono (en el droide, poste de la izquierda)
	ld a,(0c74ah)		;2576   ; lee: vista 1: columna del poste de la derecha menos 80
	ld (00180h),a		;2579   ; guarda: canal A: periodo (en el droide, poste de la derecha)
	ld a,(0c748h)		;257c   ; lee: vista 1: columna del rival menos 80; 80, no se ve
	ld (00181h),a		;257f   ; guarda: canal A: periodo, byte alto (en el droide, columna del rival)
	jp apunta		;2582
columnas_de_la_vista_2:
	ld a,(0c7c5h)		;2585   ; lee: vista 2: columna de la bola menos 80; 80, no se ve
	ld (0017eh),a		;2588   ; guarda: canal A: volumen (en el droide, columna de la bola)
	ld a,(0c7c7h)		;258b   ; lee: vista 2: columna del poste de la izquierda menos 80
	ld (0017fh),a		;258e   ; guarda: canal A: 8A, ruido; otra cosa, tono (en el droide, poste de la izquierda)
	ld a,(0c7c8h)		;2591   ; lee: vista 2: columna del poste de la derecha menos 80
	ld (00180h),a		;2594   ; guarda: canal A: periodo (en el droide, poste de la derecha)
	ld a,(0c7c6h)		;2597   ; lee: vista 2: columna del rival menos 80; 80, no se ve
	ld (00181h),a		;259a   ; guarda: canal A: periodo, byte alto (en el droide, columna del rival)
apunta:
	ld a,(0017eh)		;259d   ; lee: canal A: volumen (en el droide, columna de la bola)
	ld hl,0017fh		;25a0   ; HL -> canal A: 8A, ruido; otra cosa, tono (en el droide, poste de la izquierda)
	cp (hl)			;25a3   ; contra: canal A: 8A, ruido; otra cosa, tono (en el droide, poste de la izquierda)
	jp z,acercate		;25a4   ; la bola, a la izquierda del poste izquierdo: no
	jp m,acercate		;25a7
	ld hl,00180h		;25aa   ; HL -> canal A: periodo (en el droide, poste de la derecha)
	cp (hl)			;25ad   ; contra: canal A: periodo (en el droide, poste de la derecha)
	jp p,acercate		;25ae   ; o a la derecha del derecho: no
	ld hl,00181h		;25b1   ; HL -> canal A: periodo, byte alto (en el droide, columna del rival)
	sub (hl)			;25b4   ; menos: canal A: periodo, byte alto (en el droide, columna del rival)
	cp 0e8h		;25b5
	jp m,dispara		;25b7   ; el rival, a mas de 24 puntos a un lado
	cp 019h		;25ba
	jp p,dispara		;25bc   ; o a mas de 24 al otro: hay hueco
acercate:
	ld a,(00182h)		;25bf   ; lee: canal B: volumen (en el droide, casillas hasta la porteria)
	cp 003h		;25c2
	ld a,(0017ah)		;25c4   ; lee: droide: bits del rumbo de lado
	jp c,rumbo_en_c		;25c7   ; a menos de tres casillas de la porteria solo se mueve de lado
	ld hl,0017bh		;25ca   ; HL -> droide: bit del rumbo de frente
	or (hl)			;25cd   ; junto con: droide: bit del rumbo de frente
rumbo_en_c:
	ld c,a			;25ce
rumbo_para_la_palanca:
	ld e,c			;25cf
	ld d,000h		;25d0
	ld hl,02630h		;25d2   ; de rumbo del campo a rumbo de su pantalla: menos dos por cada cuarto de vuelta
	add hl,de			;25d5
	ld a,(hl)			;25d6
	sub (iy+00ch)		;25d7   ; hacia donde mira la nave que piensa en pantalla: 0 a 3, cuartos de vuelta
	sub (iy+00ch)		;25da   ; hacia donde mira la nave que piensa en pantalla: 0 a 3, cuartos de vuelta
	and 007h		;25dd
	push af			;25df
	ld a,(00122h)		;25e0   ; lee: cuadros hasta que un droide pueda volver a disparar; es de los dos
	or a			;25e3
	jp nz,espera_para_disparar		;25e4   ; aun esta contando la espera
	ld a,(0017ch)		;25e7   ; lee: droide: dispara (FF) o no (0); en el partido, el ritmo del motor
	or a			;25ea
	ld c,a			;25eb
	jp z,devuelve_el_rumbo		;25ec
	ld a,00fh		;25ef   ; quince cuadros antes de otro disparo; la cuenta es comun a los dos droides
	ld (00122h),a		;25f1   ; guarda: cuadros hasta que un droide pueda volver a disparar; es de los dos
devuelve_el_rumbo:
	jp fin_del_droide		;25f4
espera_para_disparar:
	dec a			;25f7
	ld (00122h),a		;25f8   ; guarda: cuadros hasta que un droide pueda volver a disparar; es de los dos
	ld c,000h		;25fb
fin_del_droide:
	pop af			;25fd
	ret			;25fe
defiende:		; A tres o cuatro casillas de la bola en X, o cerca en X y lejos en Y: si la lleva el rival y le ha adelantado, vuelve recto hacia su porteria
	ld a,b			;25ff
	and a			;2600
	ld a,(00186h)		;2601   ; lee: canal C: volumen (en el droide, bola menos nave en Y, casillas)
	jp nz,defiende_la_nave_2		;2604
	dec a			;2607
	jp p,no_hace_falta_defender		;2608
	ld c,008h		;260b
	ld a,(0c78bh)		;260d   ; lee: la bola y la nave 2: 1 nada, 0 la lleva, FF la acaba de empujar
	and a			;2610
	jp z,rumbo_para_la_palanca		;2611   ; la lleva la nave 2: hacia Y=0
no_hace_falta_defender:
	jp a_por_ella		;2614
defiende_la_nave_2:
	and a			;2617
	jp m,a_por_ella		;2618
	ld c,004h		;261b
	ld a,(0c70dh)		;261d   ; lee: la bola y la nave 1: 1 nada, 0 la lleva, FF la acaba de empujar
	and a			;2620
	jp z,rumbo_para_la_palanca		;2621   ; la lleva la nave 1: hacia Y=55
a_por_ella:
	jp a_por_la_bola		;2624

; ----------------------------------------------------------------------
; DATOS niveles_de_los_droides: Droide 1 a Droide 9
;   0x2627..0x2630  (9 bytes)
DATA_niveles_de_los_droides:
	defb 01fh,03bh,057h,073h,08fh,0abh,0c7h,0e3h,0ffh	; 2627  .;Ws.....

; ----------------------------------------------------------------------
; DATOS rumbos_del_droide: De bits (1 menos X, 2 mas X, 4 mas Y, 8 menos Y) a
;   rumbo de palanca
;   0x2630..0x2641  (17 bytes)
DATA_rumbos_del_droide:
	defb 0ffh,006h,002h,0ffh,000h,007h,001h,0ffh,004h,005h,003h,0ffh,0ffh,0ffh,0ffh,0ffh	; 2630  ................
	defb 0ffh	; 2640

; ----------------------------------------------------------------------
; DATOS borradores: Cinco numeros de 24 bits para hacer cuentas
;   0x2641..0x2651  (16 bytes)
DATA_borradores:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2641  ................

; ======================================================================
; CODIGO 0x2651..0x26ef  (158 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== MOVIMIENTO =====
; ----------------------------------------------------------------------
lanza_la_bola:		; Empieza la jugada: la bola cruza el campo desde su lateral
	ld hl,00180h		;2651   ; velocidad 0x018000: casilla y media por cuadro, y unos bits al azar
	ld (0c803h),hl		;2654   ; guarda: velocidad X de la bola, 1/256 de casilla
	xor a			;2657
	ld (0c802h),a		;2658   ; guarda: velocidad X de la bola, 1/65536
	ld a,(00840h)		;265b   ; lee: numero al azar
	ld hl,0c803h		;265e   ; HL -> velocidad X de la bola, 1/256 de casilla
	or (hl)			;2661   ; junto con: velocidad X de la bola, 1/256 de casilla
	ld (hl),a			;2662   ; guarda: velocidad X de la bola, 1/256 de casilla
	ld hl,0c7feh		;2663   ; HL -> X de la bola, casillas
	and (hl)			;2666   ; y con: X de la bola, casillas
	jp p,bola_lanzada		;2667   ; si entro por el otro lateral, al reves
	ld hl,0c802h		;266a   ; HL -> velocidad X de la bola, 1/65536
	and a			;266d   ; cambia el signo de los 24 bits
	ld a,000h		;266e
	sbc a,(hl)			;2670   ; menos, con el prestamo: velocidad X de la bola, 1/65536
	ld (hl),a			;2671   ; guarda: velocidad X de la bola, 1/65536
	inc hl			;2672
	ld a,000h		;2673
	sbc a,(hl)			;2675   ; menos, con el prestamo: velocidad X de la bola, 1/256 de casilla
	ld (hl),a			;2676   ; guarda: velocidad X de la bola, 1/256 de casilla
	inc hl			;2677
	ld a,000h		;2678
	sbc a,(hl)			;267a   ; menos, con el prestamo: velocidad X de la bola, casillas
	ld (hl),a			;267b   ; guarda: velocidad X de la bola, casillas
	inc hl			;267c
bola_lanzada:
	ret			;267d
baile_final:		; Acabado el partido, la nave que gana gira cada vez mas despacio y la que pierde la mira
	ld a,(00173h)		;267e   ; lee: cuadros hasta el siguiente giro de la nave que gana
	ld b,a			;2681
	and a			;2682
	dec a			;2683
	ld (00173h),a		;2684   ; guarda: cuadros hasta el siguiente giro de la nave que gana
	jp nz,gira_la_nave_1		;2687
	ld a,(00121h)		;268a   ; lee: cuenta atras del final del partido
	cp 079h		;268d
	ld a,(00174h)		;268f   ; lee: cuadros por giro de la nave que gana
	jp nc,cuenta_del_giro		;2692   ; desde 121 cuadros antes del final ya no se frena mas
	xor 080h		;2695
	jp p,frena_el_giro		;2697
	adc a,003h		;269a   ; cada giro dura tres cuadros mas (y uno por el acarreo)
frena_el_giro:
	ld (00174h),a		;269c   ; guarda: cuadros por giro de la nave que gana
	and 07fh		;269f
cuenta_del_giro:
	ld (00173h),a		;26a1   ; guarda: cuadros hasta el siguiente giro de la nave que gana
gira_la_nave_1:
	ld a,(0c718h)		;26a4   ; lee: FF si gana la nave 1
	or a			;26a7
	jp nz,mira_al_rival		;26a8   ; esta ha ganado o perdido
	ld a,b			;26ab
	and a			;26ac
	cp 001h		;26ad
	ld a,(0c711h)		;26af   ; lee: hacia donde tiene que mirar la nave 1
	jp nz,rumbo_del_baile		;26b2
	ld a,(0c70ch)		;26b5   ; lee: hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	ld hl,0c74bh		;26b8   ; un cuarto de vuelta, en el sentido del ultimo giro
	add a,(hl)			;26bb   ; mas: sentido en que gira la nave 1
	and 003h		;26bc
rumbo_del_baile:
	jp gira_la_nave_2		;26be
mira_al_rival:
	ld a,(0c808h)		;26c1   ; lee: de la nave 1 a la 2: por que lado cae, 0 a 3
	xor 000h		;26c4
gira_la_nave_2:
	ld (0c711h),a		;26c6   ; guarda: hacia donde tiene que mirar la nave 1
	ld a,(0c796h)		;26c9   ; lee: FF si gana la nave 2
	or a			;26cc
	jp nz,mira_al_rival_2		;26cd
	ld a,b			;26d0
	and a			;26d1
	cp 001h		;26d2
	ld a,(0c78fh)		;26d4   ; lee: hacia donde tiene que mirar la nave 2
	jp nz,rumbo_del_baile_2		;26d7
	ld a,(0c78ah)		;26da   ; lee: hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	ld hl,0c7c9h		;26dd   ; HL -> sentido en que gira la nave 2
	add a,(hl)			;26e0   ; mas: sentido en que gira la nave 2
	and 003h		;26e1
rumbo_del_baile_2:
	jp guarda_el_giro_2		;26e3
mira_al_rival_2:
	ld a,(0c808h)		;26e6   ; lee: de la nave 1 a la 2: por que lado cae, 0 a 3
	xor 002h		;26e9
guarda_el_giro_2:
	ld (0c78fh),a		;26eb   ; guarda: hacia donde tiene que mirar la nave 2
	ret			;26ee

; ----------------------------------------------------------------------
; DATOS giro_por_octante: Segun en que octavo de vuelta queda la bola: 0 no
;   gira, 1 un cuarto a un lado, FF al otro
;   0x26ef..0x26f7  (8 bytes)
DATA_giro_por_octante:
	defb 000h,000h,001h,001h,000h,0ffh,0ffh,000h	; 26ef  ........

; ----------------------------------------------------------------------
; DATOS aceleracion_x: Lo que suma cada cuadro la palanca a la velocidad en X,
;   en 1/65536 de casilla. Nueve filas sin bola (quieto y ocho rumbos: 0160) y
;   nueve con ella (0108, tres cuartos)
;   0x26f7..0x271b  (36 bytes)
DATA_aceleracion_x:
	defw 00000h,00000h,00160h,00160h,00160h,00000h,0fea0h,0fea0h,0fea0h	; 26f7
	defw 00000h,00000h,00108h,00108h,00108h,00000h,0fef8h,0fef8h,0fef8h	; 2709

; ----------------------------------------------------------------------
; DATOS aceleracion_y: Lo mismo en Y
;   0x271b..0x273f  (36 bytes)
DATA_aceleracion_y:
	defw 00000h,00160h,00160h,00000h,0fea0h,0fea0h,0fea0h,00000h,00160h	; 271b
	defw 00000h,00108h,00108h,00000h,0fef8h,0fef8h,0fef8h,00000h,00108h	; 272d

; ======================================================================
; CODIGO 0x273f..0x29a5  (614 bytes)
; ======================================================================


engancha_la_bola_1:		; La nave 1 captura la bola: se reparten la velocidad como si la nave pesara el triple
	ld hl,00000h		;273f
	ld (02641h),hl		;2742   ; guarda: borrador A, byte 0
	ld (02642h),hl		;2745   ; guarda: borrador A, byte 1
	ld hl,0c802h		;2748   ; HL -> velocidad X de la bola, 1/65536
	and a			;274b   ; D = velocidad de la nave - velocidad de la bola
	ld a,(0c706h)		;274c   ; lee: velocidad X de la nave 1, 1/65536
	sbc a,(hl)			;274f   ; menos, con el prestamo: velocidad X de la bola, 1/65536
	ld (02641h),a		;2750   ; guarda: borrador A, byte 0
	inc hl			;2753
	ld a,(0c707h)		;2754   ; lee: velocidad X de la nave 1, 1/256 de casilla
	sbc a,(hl)			;2757   ; menos, con el prestamo: velocidad X de la bola, 1/256 de casilla
	ld (02642h),a		;2758   ; guarda: borrador A, byte 1
	inc hl			;275b
	ld a,(0c708h)		;275c   ; lee: velocidad X de la nave 1, casillas
	sbc a,(hl)			;275f   ; menos, con el prestamo: velocidad X de la bola, casillas
	ld (02643h),a		;2760   ; guarda: borrador A, byte 2
	inc hl			;2763
	ld hl,02643h		;2764   ; HL -> borrador A, byte 2
	ld a,(hl)			;2767   ; lee: borrador A, byte 2
	cp 080h		;2768   ; el signo, para que entre por arriba al dividir
	ccf			;276a
	rr (hl)		;276b   ; entre dos, con signo: borrador A, byte 2
	dec hl			;276d
	rr (hl)		;276e   ; entre dos, con signo: borrador A, byte 1
	dec hl			;2770
	rr (hl)		;2771   ; entre dos, con signo: borrador A, byte 0
	dec hl			;2773
	ld hl,02641h		;2774   ; HL -> borrador A, byte 0
	and a			;2777   ; la bola gana D/2
	ld a,(0c802h)		;2778   ; lee: velocidad X de la bola, 1/65536
	adc a,(hl)			;277b   ; mas, con el acarreo: borrador A, byte 0
	inc hl			;277c
	ld (0c802h),a		;277d   ; guarda: velocidad X de la bola, 1/65536
	ld a,(0c803h)		;2780   ; lee: velocidad X de la bola, 1/256 de casilla
	adc a,(hl)			;2783   ; mas, con el acarreo: borrador A, byte 1
	inc hl			;2784
	ld (0c803h),a		;2785   ; guarda: velocidad X de la bola, 1/256 de casilla
	ld a,(0c804h)		;2788   ; lee: velocidad X de la bola, casillas
	adc a,(hl)			;278b   ; mas, con el acarreo: borrador A, byte 2
	inc hl			;278c
	ld (0c804h),a		;278d   ; guarda: velocidad X de la bola, casillas
	ld hl,02643h		;2790   ; HL -> borrador A, byte 2
	ld a,(hl)			;2793   ; lee: borrador A, byte 2
	cp 080h		;2794   ; el signo, al acarreo: entrara por arriba
	ccf			;2796
	rr (hl)		;2797   ; entre dos, con signo: borrador A, byte 2
	dec hl			;2799
	rr (hl)		;279a   ; entre dos, con signo: borrador A, byte 1
	dec hl			;279c
	rr (hl)		;279d   ; entre dos, con signo: borrador A, byte 0
	dec hl			;279f
	ld hl,02641h		;27a0   ; HL -> borrador A, byte 0
	and a			;27a3   ; y D/4 mas: tres cuartos en total
	ld a,(0c802h)		;27a4   ; lee: velocidad X de la bola, 1/65536
	adc a,(hl)			;27a7   ; mas, con el acarreo: borrador A, byte 0
	inc hl			;27a8
	ld (0c802h),a		;27a9   ; guarda: velocidad X de la bola, 1/65536
	ld a,(0c803h)		;27ac   ; lee: velocidad X de la bola, 1/256 de casilla
	adc a,(hl)			;27af   ; mas, con el acarreo: borrador A, byte 1
	inc hl			;27b0
	ld (0c803h),a		;27b1   ; guarda: velocidad X de la bola, 1/256 de casilla
	ld a,(0c804h)		;27b4   ; lee: velocidad X de la bola, casillas
	adc a,(hl)			;27b7   ; mas, con el acarreo: borrador A, byte 2
	inc hl			;27b8
	ld (0c804h),a		;27b9   ; guarda: velocidad X de la bola, casillas
	ld hl,02641h		;27bc   ; HL -> borrador A, byte 0
	and a			;27bf   ; y la nave pierde un cuarto
	ld a,(0c706h)		;27c0   ; lee: velocidad X de la nave 1, 1/65536
	sbc a,(hl)			;27c3   ; menos, con el prestamo: borrador A, byte 0
	ld (0c706h),a		;27c4   ; guarda: velocidad X de la nave 1, 1/65536
	inc hl			;27c7
	ld a,(0c707h)		;27c8   ; lee: velocidad X de la nave 1, 1/256 de casilla
	sbc a,(hl)			;27cb   ; menos, con el prestamo: borrador A, byte 1
	ld (0c707h),a		;27cc   ; guarda: velocidad X de la nave 1, 1/256 de casilla
	inc hl			;27cf
	ld a,(0c708h)		;27d0   ; lee: velocidad X de la nave 1, casillas
	sbc a,(hl)			;27d3   ; menos, con el prestamo: borrador A, byte 2
	ld (0c708h),a		;27d4   ; guarda: velocidad X de la nave 1, casillas
	inc hl			;27d7
	ld hl,00000h		;27d8
	ld (02641h),hl		;27db   ; guarda: borrador A, byte 0
	ld (02642h),hl		;27de   ; guarda: borrador A, byte 1
	ld hl,0c805h		;27e1   ; HL -> velocidad Y de la bola, 1/65536
	and a			;27e4   ; lo mismo en Y
	ld a,(0c709h)		;27e5   ; lee: velocidad Y de la nave 1, 1/65536
	sbc a,(hl)			;27e8   ; menos, con el prestamo: velocidad Y de la bola, 1/65536
	ld (02641h),a		;27e9   ; guarda: borrador A, byte 0
	inc hl			;27ec
	ld a,(0c70ah)		;27ed   ; lee: velocidad Y de la nave 1, 1/256 de casilla
	sbc a,(hl)			;27f0   ; menos, con el prestamo: velocidad Y de la bola, 1/256 de casilla
	ld (02642h),a		;27f1   ; guarda: borrador A, byte 1
	inc hl			;27f4
	ld a,(0c70bh)		;27f5   ; lee: velocidad Y de la nave 1, casillas
	sbc a,(hl)			;27f8   ; menos, con el prestamo: velocidad Y de la bola, casillas
	ld (02643h),a		;27f9   ; guarda: borrador A, byte 2
	inc hl			;27fc
	ld hl,02643h		;27fd   ; HL -> borrador A, byte 2
	ld a,(hl)			;2800   ; lee: borrador A, byte 2
	cp 080h		;2801   ; el signo, al acarreo: entrara por arriba
	ccf			;2803
	rr (hl)		;2804   ; entre dos, con signo: borrador A, byte 2
	dec hl			;2806
	rr (hl)		;2807   ; entre dos, con signo: borrador A, byte 1
	dec hl			;2809
	rr (hl)		;280a   ; entre dos, con signo: borrador A, byte 0
	dec hl			;280c
	ld hl,02641h		;280d   ; HL -> borrador A, byte 0
	and a			;2810
	ld a,(0c805h)		;2811   ; lee: velocidad Y de la bola, 1/65536
	adc a,(hl)			;2814   ; mas, con el acarreo: borrador A, byte 0
	inc hl			;2815
	ld (0c805h),a		;2816   ; guarda: velocidad Y de la bola, 1/65536
	ld a,(0c806h)		;2819   ; lee: velocidad Y de la bola, 1/256 de casilla
	adc a,(hl)			;281c   ; mas, con el acarreo: borrador A, byte 1
	inc hl			;281d
	ld (0c806h),a		;281e   ; guarda: velocidad Y de la bola, 1/256 de casilla
	ld a,(0c807h)		;2821   ; lee: velocidad Y de la bola, casillas
	adc a,(hl)			;2824   ; mas, con el acarreo: borrador A, byte 2
	inc hl			;2825
	ld (0c807h),a		;2826   ; guarda: velocidad Y de la bola, casillas
	ld hl,02643h		;2829   ; HL -> borrador A, byte 2
	ld a,(hl)			;282c   ; lee: borrador A, byte 2
	cp 080h		;282d   ; el signo, al acarreo: entrara por arriba
	ccf			;282f
	rr (hl)		;2830   ; entre dos, con signo: borrador A, byte 2
	dec hl			;2832
	rr (hl)		;2833   ; entre dos, con signo: borrador A, byte 1
	dec hl			;2835
	rr (hl)		;2836   ; entre dos, con signo: borrador A, byte 0
	dec hl			;2838
	ld hl,02641h		;2839   ; HL -> borrador A, byte 0
	and a			;283c
	ld a,(0c805h)		;283d   ; lee: velocidad Y de la bola, 1/65536
	adc a,(hl)			;2840   ; mas, con el acarreo: borrador A, byte 0
	inc hl			;2841
	ld (0c805h),a		;2842   ; guarda: velocidad Y de la bola, 1/65536
	ld a,(0c806h)		;2845   ; lee: velocidad Y de la bola, 1/256 de casilla
	adc a,(hl)			;2848   ; mas, con el acarreo: borrador A, byte 1
	inc hl			;2849
	ld (0c806h),a		;284a   ; guarda: velocidad Y de la bola, 1/256 de casilla
	ld a,(0c807h)		;284d   ; lee: velocidad Y de la bola, casillas
	adc a,(hl)			;2850   ; mas, con el acarreo: borrador A, byte 2
	inc hl			;2851
	ld (0c807h),a		;2852   ; guarda: velocidad Y de la bola, casillas
	ld hl,02641h		;2855   ; HL -> borrador A, byte 0
	and a			;2858
	ld a,(0c709h)		;2859   ; lee: velocidad Y de la nave 1, 1/65536
	sbc a,(hl)			;285c   ; menos, con el prestamo: borrador A, byte 0
	ld (0c709h),a		;285d   ; guarda: velocidad Y de la nave 1, 1/65536
	inc hl			;2860
	ld a,(0c70ah)		;2861   ; lee: velocidad Y de la nave 1, 1/256 de casilla
	sbc a,(hl)			;2864   ; menos, con el prestamo: borrador A, byte 1
	ld (0c70ah),a		;2865   ; guarda: velocidad Y de la nave 1, 1/256 de casilla
	inc hl			;2868
	ld a,(0c70bh)		;2869   ; lee: velocidad Y de la nave 1, casillas
	sbc a,(hl)			;286c   ; menos, con el prestamo: borrador A, byte 2
	ld (0c70bh),a		;286d   ; guarda: velocidad Y de la nave 1, casillas
	inc hl			;2870
	ret			;2871
engancha_la_bola_2:		; Lo mismo con la nave 2
	ld hl,00000h		;2872
	ld (02641h),hl		;2875   ; guarda: borrador A, byte 0
	ld (02642h),hl		;2878   ; guarda: borrador A, byte 1
	ld hl,0c802h		;287b   ; HL -> velocidad X de la bola, 1/65536
	and a			;287e
	ld a,(0c784h)		;287f   ; lee: velocidad X de la nave 2, 1/65536
	sbc a,(hl)			;2882   ; menos, con el prestamo: velocidad X de la bola, 1/65536
	ld (02641h),a		;2883   ; guarda: borrador A, byte 0
	inc hl			;2886
	ld a,(0c785h)		;2887   ; lee: velocidad X de la nave 2, 1/256 de casilla
	sbc a,(hl)			;288a   ; menos, con el prestamo: velocidad X de la bola, 1/256 de casilla
	ld (02642h),a		;288b   ; guarda: borrador A, byte 1
	inc hl			;288e
	ld a,(0c786h)		;288f   ; lee: velocidad X de la nave 2, casillas
	sbc a,(hl)			;2892   ; menos, con el prestamo: velocidad X de la bola, casillas
	ld (02643h),a		;2893   ; guarda: borrador A, byte 2
	inc hl			;2896
	ld hl,02643h		;2897   ; HL -> borrador A, byte 2
	ld a,(hl)			;289a   ; lee: borrador A, byte 2
	cp 080h		;289b   ; el signo, al acarreo: entrara por arriba
	ccf			;289d
	rr (hl)		;289e   ; entre dos, con signo: borrador A, byte 2
	dec hl			;28a0
	rr (hl)		;28a1   ; entre dos, con signo: borrador A, byte 1
	dec hl			;28a3
	rr (hl)		;28a4   ; entre dos, con signo: borrador A, byte 0
	dec hl			;28a6
	ld hl,02641h		;28a7   ; HL -> borrador A, byte 0
	and a			;28aa
	ld a,(0c802h)		;28ab   ; lee: velocidad X de la bola, 1/65536
	adc a,(hl)			;28ae   ; mas, con el acarreo: borrador A, byte 0
	inc hl			;28af
	ld (0c802h),a		;28b0   ; guarda: velocidad X de la bola, 1/65536
	ld a,(0c803h)		;28b3   ; lee: velocidad X de la bola, 1/256 de casilla
	adc a,(hl)			;28b6   ; mas, con el acarreo: borrador A, byte 1
	inc hl			;28b7
	ld (0c803h),a		;28b8   ; guarda: velocidad X de la bola, 1/256 de casilla
	ld a,(0c804h)		;28bb   ; lee: velocidad X de la bola, casillas
	adc a,(hl)			;28be   ; mas, con el acarreo: borrador A, byte 2
	inc hl			;28bf
	ld (0c804h),a		;28c0   ; guarda: velocidad X de la bola, casillas
	ld hl,02643h		;28c3   ; HL -> borrador A, byte 2
	ld a,(hl)			;28c6   ; lee: borrador A, byte 2
	cp 080h		;28c7   ; el signo, al acarreo: entrara por arriba
	ccf			;28c9
	rr (hl)		;28ca   ; entre dos, con signo: borrador A, byte 2
	dec hl			;28cc
	rr (hl)		;28cd   ; entre dos, con signo: borrador A, byte 1
	dec hl			;28cf
	rr (hl)		;28d0   ; entre dos, con signo: borrador A, byte 0
	dec hl			;28d2
	ld hl,02641h		;28d3   ; HL -> borrador A, byte 0
	and a			;28d6
	ld a,(0c802h)		;28d7   ; lee: velocidad X de la bola, 1/65536
	adc a,(hl)			;28da   ; mas, con el acarreo: borrador A, byte 0
	inc hl			;28db
	ld (0c802h),a		;28dc   ; guarda: velocidad X de la bola, 1/65536
	ld a,(0c803h)		;28df   ; lee: velocidad X de la bola, 1/256 de casilla
	adc a,(hl)			;28e2   ; mas, con el acarreo: borrador A, byte 1
	inc hl			;28e3
	ld (0c803h),a		;28e4   ; guarda: velocidad X de la bola, 1/256 de casilla
	ld a,(0c804h)		;28e7   ; lee: velocidad X de la bola, casillas
	adc a,(hl)			;28ea   ; mas, con el acarreo: borrador A, byte 2
	inc hl			;28eb
	ld (0c804h),a		;28ec   ; guarda: velocidad X de la bola, casillas
	ld hl,02641h		;28ef   ; HL -> borrador A, byte 0
	and a			;28f2
	ld a,(0c784h)		;28f3   ; lee: velocidad X de la nave 2, 1/65536
	sbc a,(hl)			;28f6   ; menos, con el prestamo: borrador A, byte 0
	ld (0c784h),a		;28f7   ; guarda: velocidad X de la nave 2, 1/65536
	inc hl			;28fa
	ld a,(0c785h)		;28fb   ; lee: velocidad X de la nave 2, 1/256 de casilla
	sbc a,(hl)			;28fe   ; menos, con el prestamo: borrador A, byte 1
	ld (0c785h),a		;28ff   ; guarda: velocidad X de la nave 2, 1/256 de casilla
	inc hl			;2902
	ld a,(0c786h)		;2903   ; lee: velocidad X de la nave 2, casillas
	sbc a,(hl)			;2906   ; menos, con el prestamo: borrador A, byte 2
	ld (0c786h),a		;2907   ; guarda: velocidad X de la nave 2, casillas
	inc hl			;290a
	ld hl,00000h		;290b
	ld (02641h),hl		;290e   ; guarda: borrador A, byte 0
	ld (02642h),hl		;2911   ; guarda: borrador A, byte 1
	ld hl,0c805h		;2914   ; HL -> velocidad Y de la bola, 1/65536
	and a			;2917
	ld a,(0c787h)		;2918   ; lee: velocidad Y de la nave 2, 1/65536
	sbc a,(hl)			;291b   ; menos, con el prestamo: velocidad Y de la bola, 1/65536
	ld (02641h),a		;291c   ; guarda: borrador A, byte 0
	inc hl			;291f
	ld a,(0c788h)		;2920   ; lee: velocidad Y de la nave 2, 1/256 de casilla
	sbc a,(hl)			;2923   ; menos, con el prestamo: velocidad Y de la bola, 1/256 de casilla
	ld (02642h),a		;2924   ; guarda: borrador A, byte 1
	inc hl			;2927
	ld a,(0c789h)		;2928   ; lee: velocidad Y de la nave 2, casillas
	sbc a,(hl)			;292b   ; menos, con el prestamo: velocidad Y de la bola, casillas
	ld (02643h),a		;292c   ; guarda: borrador A, byte 2
	inc hl			;292f
	ld hl,02643h		;2930   ; HL -> borrador A, byte 2
	ld a,(hl)			;2933   ; lee: borrador A, byte 2
	cp 080h		;2934   ; el signo, al acarreo: entrara por arriba
	ccf			;2936
	rr (hl)		;2937   ; entre dos, con signo: borrador A, byte 2
	dec hl			;2939
	rr (hl)		;293a   ; entre dos, con signo: borrador A, byte 1
	dec hl			;293c
	rr (hl)		;293d   ; entre dos, con signo: borrador A, byte 0
	dec hl			;293f
	ld hl,02641h		;2940   ; HL -> borrador A, byte 0
	and a			;2943
	ld a,(0c805h)		;2944   ; lee: velocidad Y de la bola, 1/65536
	adc a,(hl)			;2947   ; mas, con el acarreo: borrador A, byte 0
	inc hl			;2948
	ld (0c805h),a		;2949   ; guarda: velocidad Y de la bola, 1/65536
	ld a,(0c806h)		;294c   ; lee: velocidad Y de la bola, 1/256 de casilla
	adc a,(hl)			;294f   ; mas, con el acarreo: borrador A, byte 1
	inc hl			;2950
	ld (0c806h),a		;2951   ; guarda: velocidad Y de la bola, 1/256 de casilla
	ld a,(0c807h)		;2954   ; lee: velocidad Y de la bola, casillas
	adc a,(hl)			;2957   ; mas, con el acarreo: borrador A, byte 2
	inc hl			;2958
	ld (0c807h),a		;2959   ; guarda: velocidad Y de la bola, casillas
	ld hl,02643h		;295c   ; HL -> borrador A, byte 2
	ld a,(hl)			;295f   ; lee: borrador A, byte 2
	cp 080h		;2960   ; el signo, al acarreo: entrara por arriba
	ccf			;2962
	rr (hl)		;2963   ; entre dos, con signo: borrador A, byte 2
	dec hl			;2965
	rr (hl)		;2966   ; entre dos, con signo: borrador A, byte 1
	dec hl			;2968
	rr (hl)		;2969   ; entre dos, con signo: borrador A, byte 0
	dec hl			;296b
	ld hl,02641h		;296c   ; HL -> borrador A, byte 0
	and a			;296f
	ld a,(0c805h)		;2970   ; lee: velocidad Y de la bola, 1/65536
	adc a,(hl)			;2973   ; mas, con el acarreo: borrador A, byte 0
	inc hl			;2974
	ld (0c805h),a		;2975   ; guarda: velocidad Y de la bola, 1/65536
	ld a,(0c806h)		;2978   ; lee: velocidad Y de la bola, 1/256 de casilla
	adc a,(hl)			;297b   ; mas, con el acarreo: borrador A, byte 1
	inc hl			;297c
	ld (0c806h),a		;297d   ; guarda: velocidad Y de la bola, 1/256 de casilla
	ld a,(0c807h)		;2980   ; lee: velocidad Y de la bola, casillas
	adc a,(hl)			;2983   ; mas, con el acarreo: borrador A, byte 2
	inc hl			;2984
	ld (0c807h),a		;2985   ; guarda: velocidad Y de la bola, casillas
	ld hl,02641h		;2988   ; HL -> borrador A, byte 0
	and a			;298b
	ld a,(0c787h)		;298c   ; lee: velocidad Y de la nave 2, 1/65536
	sbc a,(hl)			;298f   ; menos, con el prestamo: borrador A, byte 0
	ld (0c787h),a		;2990   ; guarda: velocidad Y de la nave 2, 1/65536
	inc hl			;2993
	ld a,(0c788h)		;2994   ; lee: velocidad Y de la nave 2, 1/256 de casilla
	sbc a,(hl)			;2997   ; menos, con el prestamo: borrador A, byte 1
	ld (0c788h),a		;2998   ; guarda: velocidad Y de la nave 2, 1/256 de casilla
	inc hl			;299b
	ld a,(0c789h)		;299c   ; lee: velocidad Y de la nave 2, casillas
	sbc a,(hl)			;299f   ; menos, con el prestamo: borrador A, byte 2
	ld (0c789h),a		;29a0   ; guarda: velocidad Y de la nave 2, casillas
	inc hl			;29a3
	ret			;29a4

; ----------------------------------------------------------------------
; DATOS topes: Topes del campo para la bola y para las naves, y el doble de
;   cada uno de los de la bola (para reflejarla: X = doble - X)
;   0x29a5..0x29bd  (24 bytes)
DATA_topes:
	defb 0ffh,0efh,036h	; 29a5
	defb 0feh,0dfh,06dh	; 29a8
	defb 000h,010h,000h	; 29ab
	defb 000h,020h,000h	; 29ae
	defb 0ffh,0efh,014h	; 29b1
	defb 0feh,0dfh,029h	; 29b4
	defb 000h,040h,000h	; 29b7
	defb 0ffh,0bfh,036h	; 29ba

; ======================================================================
; CODIGO 0x29bd..0x29f2  (53 bytes)
; ======================================================================


rebota_la_nave:		; Contra una pared: la velocidad cambia de signo y se le suma la aceleracion de ese rumbo. A = 0, en X; 24, en Y
	ld hl,02641h		;29bd   ; HL -> borrador A, byte 0
	ld (hl),a			;29c0   ; guarda: borrador A, byte 0
	ld a,e			;29c1
	add a,(hl)			;29c2   ; mas: borrador A, byte 0
	ld e,a			;29c3
	ld d,000h		;29c4
	xor a			;29c6
	ld (02641h),a		;29c7   ; guarda: borrador A, byte 0
	scf			;29ca
	ld hl,026f7h		;29cb   ; tabla de aceleraciones
	add hl,de			;29ce
	ld a,(hl)			;29cf
	sbc a,(ix+000h)		;29d0
	ld (ix+000h),a		;29d3
	inc hl			;29d6
	ld a,(hl)			;29d7
	ld e,a			;29d8
	push af			;29d9
	ld hl,02641h		;29da   ; HL -> borrador A, byte 0
	cp 080h		;29dd
	jr c,rebote_byte_alto		;29df
	dec (hl)			;29e1   ; la aceleracion es negativa: el signo, al byte alto
rebote_byte_alto:
	pop af			;29e2
	ld a,e			;29e3
	sbc a,(ix+001h)		;29e4
	ld (ix+001h),a		;29e7
	ld a,(hl)			;29ea
	sbc a,(ix+002h)		;29eb
	ld (ix+002h),a		;29ee
	ret			;29f1

; ----------------------------------------------------------------------
; DATOS choque_vars: Dos constantes (0,25 y 0,75 casillas) y las doce
;   variables del choque de la bola con una nave. Solo las usa el codigo sin
;   uso de 0x2A04 a 0x3001
;   0x29f2..0x2a04  (18 bytes)
DATA_choque_vars:
	defb 000h,040h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 29f2  .@..............
	defb 000h,000h	; 2a02

; ======================================================================
; CODIGO 0x2a04..0x4377  (6515 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== CODIGO SIN USO: LA BOLA REBOTABA EN LAS NAVES =====
; De 0x2A04 a 0x2F7F, 0x2F86 a 0x2FC0 y 0x2FC7 a 0x3001: el choque de la bola con una nave cuando estan a menos de una casilla, en el eje en
; que se tocan. No se ejecuta: hay un ret (C9) en 0x2F85 y otro en 0x2FC6, justo delante, y nada mas entra aqui. Igual en los seis volcados
; comparados. En esta version la bola atraviesa las naves si no se la engancha.
; ----------------------------------------------------------------------
choque_bola_x:
	ld hl,029f8h		;2a04
	and a			;2a07
	ld a,(0c7fch)		;2a08   ; donde esta la bola respecto a la nave
	sbc a,(hl)			;2a0b
	ld (02647h),a		;2a0c   ; guarda: borrador C, byte 0
	inc hl			;2a0f
	ld a,(0c7fdh)		;2a10   ; lee: X de la bola, 1/256 de casilla
	sbc a,(hl)			;2a13
	ld (02648h),a		;2a14   ; guarda: borrador C, byte 1
	inc hl			;2a17
	ld a,(0c7feh)		;2a18   ; lee: X de la bola, casillas
	sbc a,(hl)			;2a1b
	ld (02649h),a		;2a1c   ; guarda: borrador C, byte 2
	inc hl			;2a1f
	ld hl,02649h		;2a20   ; HL -> borrador C, byte 2
	ld a,(hl)			;2a23   ; lee: borrador C, byte 2
	cp 080h		;2a24   ; el signo, al acarreo: entrara por arriba
	ccf			;2a26
	rr (hl)		;2a27   ; entre dos, con signo: borrador C, byte 2
	dec hl			;2a29
	rr (hl)		;2a2a   ; entre dos, con signo: borrador C, byte 1
	dec hl			;2a2c
	rr (hl)		;2a2d   ; entre dos, con signo: borrador C, byte 0
	dec hl			;2a2f
	ld hl,02649h		;2a30   ; HL -> borrador C, byte 2
	ld a,(hl)			;2a33   ; lee: borrador C, byte 2
	cp 080h		;2a34   ; el signo, al acarreo: entrara por arriba
	ccf			;2a36
	rr (hl)		;2a37   ; entre dos, con signo: borrador C, byte 2
	dec hl			;2a39
	rr (hl)		;2a3a   ; entre dos, con signo: borrador C, byte 1
	dec hl			;2a3c
	rr (hl)		;2a3d   ; entre dos, con signo: borrador C, byte 0
	dec hl			;2a3f
	ld hl,029f8h		;2a40
	and a			;2a43
	ld a,(02647h)		;2a44   ; lee: borrador C, byte 0
	adc a,(hl)			;2a47
	inc hl			;2a48
	ld (02647h),a		;2a49   ; guarda: borrador C, byte 0
	ld a,(02648h)		;2a4c   ; lee: borrador C, byte 1
	adc a,(hl)			;2a4f
	inc hl			;2a50
	ld (02648h),a		;2a51   ; guarda: borrador C, byte 1
	ld a,(02649h)		;2a54   ; lee: borrador C, byte 2
	adc a,(hl)			;2a57
	inc hl			;2a58
	ld (02649h),a		;2a59   ; guarda: borrador C, byte 2
	ld hl,029feh		;2a5c
	and a			;2a5f
	ld a,(0c802h)		;2a60   ; y a que velocidad
	sbc a,(hl)			;2a63
	ld (0264ah),a		;2a64   ; guarda: borrador D, byte 0
	inc hl			;2a67
	ld a,(0c803h)		;2a68   ; lee: velocidad X de la bola, 1/256 de casilla
	sbc a,(hl)			;2a6b
	ld (0264bh),a		;2a6c   ; guarda: borrador D, byte 1
	inc hl			;2a6f
	ld a,(0c804h)		;2a70   ; lee: velocidad X de la bola, casillas
	sbc a,(hl)			;2a73
	ld (0264ch),a		;2a74   ; guarda: borrador D, byte 2
	inc hl			;2a77
	ld hl,0264ch		;2a78   ; HL -> borrador D, byte 2
	ld a,(hl)			;2a7b   ; lee: borrador D, byte 2
	cp 080h		;2a7c   ; el signo, al acarreo: entrara por arriba
	ccf			;2a7e
	rr (hl)		;2a7f   ; entre dos, con signo: borrador D, byte 2
	dec hl			;2a81
	rr (hl)		;2a82   ; entre dos, con signo: borrador D, byte 1
	dec hl			;2a84
	rr (hl)		;2a85   ; entre dos, con signo: borrador D, byte 0
	dec hl			;2a87
	ld hl,0264ch		;2a88   ; HL -> borrador D, byte 2
	ld a,(hl)			;2a8b   ; lee: borrador D, byte 2
	cp 080h		;2a8c   ; el signo, al acarreo: entrara por arriba
	ccf			;2a8e
	rr (hl)		;2a8f   ; entre dos, con signo: borrador D, byte 2
	dec hl			;2a91
	rr (hl)		;2a92   ; entre dos, con signo: borrador D, byte 1
	dec hl			;2a94
	rr (hl)		;2a95   ; entre dos, con signo: borrador D, byte 0
	dec hl			;2a97
	ld hl,029feh		;2a98
	and a			;2a9b
	ld a,(0264ah)		;2a9c   ; lee: borrador D, byte 0
	adc a,(hl)			;2a9f
	inc hl			;2aa0
	ld (0264ah),a		;2aa1   ; guarda: borrador D, byte 0
	ld a,(0264bh)		;2aa4   ; lee: borrador D, byte 1
	adc a,(hl)			;2aa7
	inc hl			;2aa8
	ld (0264bh),a		;2aa9   ; guarda: borrador D, byte 1
	ld a,(0264ch)		;2aac   ; lee: borrador D, byte 2
	adc a,(hl)			;2aaf
	inc hl			;2ab0
	ld (0264ch),a		;2ab1   ; guarda: borrador D, byte 2
	ld hl,0264ch		;2ab4   ; HL -> borrador D, byte 2
	ld a,(hl)			;2ab7   ; lee: borrador D, byte 2
	cp 080h		;2ab8   ; el signo, al acarreo: entrara por arriba
	ccf			;2aba
	rr (hl)		;2abb   ; entre dos, con signo: borrador D, byte 2
	dec hl			;2abd
	rr (hl)		;2abe   ; entre dos, con signo: borrador D, byte 1
	dec hl			;2ac0
	rr (hl)		;2ac1   ; entre dos, con signo: borrador D, byte 0
	dec hl			;2ac3
	ld hl,0264ah		;2ac4   ; HL -> borrador D, byte 0
	and a			;2ac7
	ld a,(02647h)		;2ac8   ; tres cuartos de cada: el centro de masas de una nave que pesa el triple
	sbc a,(hl)			;2acb   ; menos, con el prestamo: borrador D, byte 0
	ld (02647h),a		;2acc   ; guarda: borrador C, byte 0
	inc hl			;2acf
	ld a,(02648h)		;2ad0   ; lee: borrador C, byte 1
	sbc a,(hl)			;2ad3   ; menos, con el prestamo: borrador D, byte 1
	ld (02648h),a		;2ad4   ; guarda: borrador C, byte 1
	inc hl			;2ad7
	ld a,(02649h)		;2ad8   ; lee: borrador C, byte 2
	sbc a,(hl)			;2adb   ; menos, con el prestamo: borrador D, byte 2
	ld (02649h),a		;2adc   ; guarda: borrador C, byte 2
	inc hl			;2adf
	ld a,c			;2ae0   ; por que lado venia
	and a			;2ae1
	and a			;2ae2
	jp z,choque_x_por_el_otro_lado		;2ae3
	ld hl,029f2h		;2ae6   ; la separa a 0,25 casillas para un lado y 0,75 para el otro
	and a			;2ae9
	ld a,(02647h)		;2aea   ; lee: borrador C, byte 0
	adc a,(hl)			;2aed
	inc hl			;2aee
	ld (02641h),a		;2aef   ; guarda: borrador A, byte 0
	ld a,(02648h)		;2af2   ; lee: borrador C, byte 1
	adc a,(hl)			;2af5
	inc hl			;2af6
	ld (02642h),a		;2af7   ; guarda: borrador A, byte 1
	ld a,(02649h)		;2afa   ; lee: borrador C, byte 2
	adc a,(hl)			;2afd
	inc hl			;2afe
	ld (02643h),a		;2aff   ; guarda: borrador A, byte 2
	ld hl,029f5h		;2b02
	and a			;2b05
	ld a,(02647h)		;2b06   ; lee: borrador C, byte 0
	sbc a,(hl)			;2b09
	ld (02644h),a		;2b0a   ; guarda: borrador B, byte 0
	inc hl			;2b0d
	ld a,(02648h)		;2b0e   ; lee: borrador C, byte 1
	sbc a,(hl)			;2b11
	ld (02645h),a		;2b12   ; guarda: borrador B, byte 1
	inc hl			;2b15
	ld a,(02649h)		;2b16   ; lee: borrador C, byte 2
	sbc a,(hl)			;2b19
	ld (02646h),a		;2b1a   ; guarda: borrador B, byte 2
	inc hl			;2b1d
	jp choque_x_reparte		;2b1e
choque_x_por_el_otro_lado:
	ld hl,029f2h		;2b21
	and a			;2b24
	ld a,(02647h)		;2b25   ; lee: borrador C, byte 0
	sbc a,(hl)			;2b28
	ld (02641h),a		;2b29   ; guarda: borrador A, byte 0
	inc hl			;2b2c
	ld a,(02648h)		;2b2d   ; lee: borrador C, byte 1
	sbc a,(hl)			;2b30
	ld (02642h),a		;2b31   ; guarda: borrador A, byte 1
	inc hl			;2b34
	ld a,(02649h)		;2b35   ; lee: borrador C, byte 2
	sbc a,(hl)			;2b38
	ld (02643h),a		;2b39   ; guarda: borrador A, byte 2
	inc hl			;2b3c
	ld hl,029f5h		;2b3d
	and a			;2b40
	ld a,(02647h)		;2b41   ; lee: borrador C, byte 0
	adc a,(hl)			;2b44
	inc hl			;2b45
	ld (02644h),a		;2b46   ; guarda: borrador B, byte 0
	ld a,(02648h)		;2b49   ; lee: borrador C, byte 1
	adc a,(hl)			;2b4c
	inc hl			;2b4d
	ld (02645h),a		;2b4e   ; guarda: borrador B, byte 1
	ld a,(02649h)		;2b51   ; lee: borrador C, byte 2
	adc a,(hl)			;2b54
	inc hl			;2b55
	ld (02646h),a		;2b56   ; guarda: borrador B, byte 2
choque_x_reparte:
	ld hl,02644h		;2b59   ; HL -> borrador B, byte 0
	and a			;2b5c
	ld a,(0c7fch)		;2b5d   ; lee: X de la bola, 1/65536
	sbc a,(hl)			;2b60   ; menos, con el prestamo: borrador B, byte 0
	ld (0264ah),a		;2b61   ; guarda: borrador D, byte 0
	inc hl			;2b64
	ld a,(0c7fdh)		;2b65   ; lee: X de la bola, 1/256 de casilla
	sbc a,(hl)			;2b68   ; menos, con el prestamo: borrador B, byte 1
	ld (0264bh),a		;2b69   ; guarda: borrador D, byte 1
	inc hl			;2b6c
	ld a,(0c7feh)		;2b6d   ; lee: X de la bola, casillas
	sbc a,(hl)			;2b70   ; menos, con el prestamo: borrador B, byte 2
	ld (0264ch),a		;2b71   ; guarda: borrador D, byte 2
	inc hl			;2b74
	ld hl,02641h		;2b75   ; HL -> borrador A, byte 0
	and a			;2b78
	ld a,(029f8h)		;2b79
	sbc a,(hl)			;2b7c   ; menos, con el prestamo: borrador A, byte 0
	ld (02647h),a		;2b7d   ; guarda: borrador C, byte 0
	inc hl			;2b80
	ld a,(029f9h)		;2b81
	sbc a,(hl)			;2b84   ; menos, con el prestamo: borrador A, byte 1
	ld (02648h),a		;2b85   ; guarda: borrador C, byte 1
	inc hl			;2b88
	ld a,(029fah)		;2b89
	sbc a,(hl)			;2b8c   ; menos, con el prestamo: borrador A, byte 2
	ld (02649h),a		;2b8d   ; guarda: borrador C, byte 2
	inc hl			;2b90
	ld hl,0264ch		;2b91   ; HL -> borrador D, byte 2
	ld a,(hl)			;2b94   ; lee: borrador D, byte 2
	cp 080h		;2b95   ; el signo, al acarreo: entrara por arriba
	ccf			;2b97
	rr (hl)		;2b98   ; entre dos, con signo: borrador D, byte 2
	dec hl			;2b9a
	rr (hl)		;2b9b   ; entre dos, con signo: borrador D, byte 1
	dec hl			;2b9d
	rr (hl)		;2b9e   ; entre dos, con signo: borrador D, byte 0
	dec hl			;2ba0
	push bc			;2ba1
	ld hl,02647h		;2ba2   ; HL -> borrador C, byte 0
	ld de,0264dh		;2ba5   ; DE -> borrador E, byte 0
	ld bc,00003h		;2ba8
	ldir		;2bab
	pop bc			;2bad
	ld hl,02649h		;2bae   ; HL -> borrador C, byte 2
	ld a,(hl)			;2bb1   ; lee: borrador C, byte 2
	cp 080h		;2bb2   ; el signo, al acarreo: entrara por arriba
	ccf			;2bb4
	rr (hl)		;2bb5   ; entre dos, con signo: borrador C, byte 2
	dec hl			;2bb7
	rr (hl)		;2bb8   ; entre dos, con signo: borrador C, byte 1
	dec hl			;2bba
	rr (hl)		;2bbb   ; entre dos, con signo: borrador C, byte 0
	dec hl			;2bbd
	ld hl,02647h		;2bbe   ; HL -> borrador C, byte 0
	and a			;2bc1
	ld a,(0264dh)		;2bc2   ; lee: borrador E, byte 0
	adc a,(hl)			;2bc5   ; mas, con el acarreo: borrador C, byte 0
	inc hl			;2bc6
	ld (0264dh),a		;2bc7   ; guarda: borrador E, byte 0
	ld a,(0264eh)		;2bca   ; lee: borrador E, byte 1
	adc a,(hl)			;2bcd   ; mas, con el acarreo: borrador C, byte 1
	inc hl			;2bce
	ld (0264eh),a		;2bcf   ; guarda: borrador E, byte 1
	ld a,(0264fh)		;2bd2   ; lee: borrador E, byte 2
	adc a,(hl)			;2bd5   ; mas, con el acarreo: borrador C, byte 2
	inc hl			;2bd6
	ld (0264fh),a		;2bd7   ; guarda: borrador E, byte 2
	ld hl,02649h		;2bda   ; HL -> borrador C, byte 2
	ld a,(hl)			;2bdd   ; lee: borrador C, byte 2
	cp 080h		;2bde   ; el signo, al acarreo: entrara por arriba
	ccf			;2be0
	rr (hl)		;2be1   ; entre dos, con signo: borrador C, byte 2
	dec hl			;2be3
	rr (hl)		;2be4   ; entre dos, con signo: borrador C, byte 1
	dec hl			;2be6
	rr (hl)		;2be7   ; entre dos, con signo: borrador C, byte 0
	dec hl			;2be9
	ld hl,0264ah		;2bea   ; HL -> borrador D, byte 0
	and a			;2bed
	ld a,(0264dh)		;2bee   ; lee: borrador E, byte 0
	sbc a,(hl)			;2bf1   ; menos, con el prestamo: borrador D, byte 0
	ld (0264ah),a		;2bf2   ; guarda: borrador D, byte 0
	inc hl			;2bf5
	ld a,(0264eh)		;2bf6   ; lee: borrador E, byte 1
	sbc a,(hl)			;2bf9   ; menos, con el prestamo: borrador D, byte 1
	ld (0264bh),a		;2bfa   ; guarda: borrador D, byte 1
	inc hl			;2bfd
	ld a,(0264fh)		;2bfe   ; lee: borrador E, byte 2
	sbc a,(hl)			;2c01   ; menos, con el prestamo: borrador D, byte 2
	ld (0264ch),a		;2c02   ; guarda: borrador D, byte 2
	inc hl			;2c05
	ld hl,02641h		;2c06   ; HL -> borrador A, byte 0
	and a			;2c09
	ld a,(02647h)		;2c0a   ; lee: borrador C, byte 0
	adc a,(hl)			;2c0d   ; mas, con el acarreo: borrador A, byte 0
	inc hl			;2c0e
	ld (029f8h),a		;2c0f
	ld a,(02648h)		;2c12   ; lee: borrador C, byte 1
	adc a,(hl)			;2c15   ; mas, con el acarreo: borrador A, byte 1
	inc hl			;2c16
	ld (029f9h),a		;2c17
	ld a,(02649h)		;2c1a   ; lee: borrador C, byte 2
	adc a,(hl)			;2c1d   ; mas, con el acarreo: borrador A, byte 2
	inc hl			;2c1e
	ld (029fah),a		;2c1f
	ld hl,02644h		;2c22   ; HL -> borrador B, byte 0
	and a			;2c25
	ld a,(0264ah)		;2c26   ; lee: borrador D, byte 0
	adc a,(hl)			;2c29   ; mas, con el acarreo: borrador B, byte 0
	inc hl			;2c2a
	ld (0c7fch),a		;2c2b   ; guarda: X de la bola, 1/65536
	ld a,(0264bh)		;2c2e   ; lee: borrador D, byte 1
	adc a,(hl)			;2c31   ; mas, con el acarreo: borrador B, byte 1
	inc hl			;2c32
	ld (0c7fdh),a		;2c33   ; guarda: X de la bola, 1/256 de casilla
	ld a,(0264ch)		;2c36   ; lee: borrador D, byte 2
	adc a,(hl)			;2c39   ; mas, con el acarreo: borrador B, byte 2
	inc hl			;2c3a
	ld (0c7feh),a		;2c3b   ; guarda: X de la bola, casillas
	ld hl,0c804h		;2c3e   ; y ahora la velocidad
	ld a,(hl)			;2c41   ; lee: velocidad X de la bola, casillas
	cp 080h		;2c42   ; el signo, al acarreo: entrara por arriba
	ccf			;2c44
	rr (hl)		;2c45   ; entre dos, con signo: velocidad X de la bola, casillas
	dec hl			;2c47
	rr (hl)		;2c48   ; entre dos, con signo: velocidad X de la bola, 1/256 de casilla
	dec hl			;2c4a
	rr (hl)		;2c4b   ; entre dos, con signo: velocidad X de la bola, 1/65536
	dec hl			;2c4d
	push bc			;2c4e
	ld hl,029feh		;2c4f
	ld de,0264dh		;2c52   ; DE -> borrador E, byte 0
	ld bc,00003h		;2c55
	ldir		;2c58
	pop bc			;2c5a
	ld hl,02a00h		;2c5b
	ld a,(hl)			;2c5e
	cp 080h		;2c5f   ; el signo, al acarreo: entrara por arriba
	ccf			;2c61
	rr (hl)		;2c62
	dec hl			;2c64
	rr (hl)		;2c65
	dec hl			;2c67
	rr (hl)		;2c68
	dec hl			;2c6a
	ld hl,029feh		;2c6b
	and a			;2c6e
	ld a,(0264dh)		;2c6f   ; lee: borrador E, byte 0
	adc a,(hl)			;2c72
	inc hl			;2c73
	ld (0264dh),a		;2c74   ; guarda: borrador E, byte 0
	ld a,(0264eh)		;2c77   ; lee: borrador E, byte 1
	adc a,(hl)			;2c7a
	inc hl			;2c7b
	ld (0264eh),a		;2c7c   ; guarda: borrador E, byte 1
	ld a,(0264fh)		;2c7f   ; lee: borrador E, byte 2
	adc a,(hl)			;2c82
	inc hl			;2c83
	ld (0264fh),a		;2c84   ; guarda: borrador E, byte 2
	ld hl,0c802h		;2c87   ; HL -> velocidad X de la bola, 1/65536
	and a			;2c8a
	ld a,(029feh)		;2c8b
	adc a,(hl)			;2c8e   ; mas, con el acarreo: velocidad X de la bola, 1/65536
	inc hl			;2c8f
	ld (029feh),a		;2c90
	ld a,(029ffh)		;2c93
	adc a,(hl)			;2c96   ; mas, con el acarreo: velocidad X de la bola, 1/256 de casilla
	inc hl			;2c97
	ld (029ffh),a		;2c98
	ld a,(02a00h)		;2c9b
	adc a,(hl)			;2c9e   ; mas, con el acarreo: velocidad X de la bola, casillas
	inc hl			;2c9f
	ld (02a00h),a		;2ca0
	ld hl,0c802h		;2ca3   ; HL -> velocidad X de la bola, 1/65536
	and a			;2ca6
	ld a,(0264dh)		;2ca7   ; lee: borrador E, byte 0
	sbc a,(hl)			;2caa   ; menos, con el prestamo: velocidad X de la bola, 1/65536
	ld (0c802h),a		;2cab   ; guarda: velocidad X de la bola, 1/65536
	inc hl			;2cae
	ld a,(0264eh)		;2caf   ; lee: borrador E, byte 1
	sbc a,(hl)			;2cb2   ; menos, con el prestamo: velocidad X de la bola, 1/256 de casilla
	ld (0c803h),a		;2cb3   ; guarda: velocidad X de la bola, 1/256 de casilla
	inc hl			;2cb6
	ld a,(0264fh)		;2cb7   ; lee: borrador E, byte 2
	sbc a,(hl)			;2cba   ; menos, con el prestamo: velocidad X de la bola, casillas
	ld (0c804h),a		;2cbb   ; guarda: velocidad X de la bola, casillas
	inc hl			;2cbe
	ld c,0ffh		;2cbf
	ret			;2cc1
choque_bola_y:		; Lo mismo en Y
	ld hl,029fbh		;2cc2
	and a			;2cc5
	ld a,(0c7ffh)		;2cc6   ; lee: Y de la bola, 1/65536
	sbc a,(hl)			;2cc9
	ld (02647h),a		;2cca   ; guarda: borrador C, byte 0
	inc hl			;2ccd
	ld a,(0c800h)		;2cce   ; lee: Y de la bola, 1/256 de casilla
	sbc a,(hl)			;2cd1
	ld (02648h),a		;2cd2   ; guarda: borrador C, byte 1
	inc hl			;2cd5
	ld a,(0c801h)		;2cd6   ; lee: Y de la bola, casillas
	sbc a,(hl)			;2cd9
	ld (02649h),a		;2cda   ; guarda: borrador C, byte 2
	inc hl			;2cdd
	ld hl,02649h		;2cde   ; HL -> borrador C, byte 2
	ld a,(hl)			;2ce1   ; lee: borrador C, byte 2
	cp 080h		;2ce2   ; el signo, al acarreo: entrara por arriba
	ccf			;2ce4
	rr (hl)		;2ce5   ; entre dos, con signo: borrador C, byte 2
	dec hl			;2ce7
	rr (hl)		;2ce8   ; entre dos, con signo: borrador C, byte 1
	dec hl			;2cea
	rr (hl)		;2ceb   ; entre dos, con signo: borrador C, byte 0
	dec hl			;2ced
	ld hl,02649h		;2cee   ; HL -> borrador C, byte 2
	ld a,(hl)			;2cf1   ; lee: borrador C, byte 2
	cp 080h		;2cf2   ; el signo, al acarreo: entrara por arriba
	ccf			;2cf4
	rr (hl)		;2cf5   ; entre dos, con signo: borrador C, byte 2
	dec hl			;2cf7
	rr (hl)		;2cf8   ; entre dos, con signo: borrador C, byte 1
	dec hl			;2cfa
	rr (hl)		;2cfb   ; entre dos, con signo: borrador C, byte 0
	dec hl			;2cfd
	ld hl,029fbh		;2cfe
	and a			;2d01
	ld a,(02647h)		;2d02   ; lee: borrador C, byte 0
	adc a,(hl)			;2d05
	inc hl			;2d06
	ld (02647h),a		;2d07   ; guarda: borrador C, byte 0
	ld a,(02648h)		;2d0a   ; lee: borrador C, byte 1
	adc a,(hl)			;2d0d
	inc hl			;2d0e
	ld (02648h),a		;2d0f   ; guarda: borrador C, byte 1
	ld a,(02649h)		;2d12   ; lee: borrador C, byte 2
	adc a,(hl)			;2d15
	inc hl			;2d16
	ld (02649h),a		;2d17   ; guarda: borrador C, byte 2
	ld hl,02a01h		;2d1a
	and a			;2d1d
	ld a,(0c805h)		;2d1e   ; lee: velocidad Y de la bola, 1/65536
	sbc a,(hl)			;2d21
	ld (0264ah),a		;2d22   ; guarda: borrador D, byte 0
	inc hl			;2d25
	ld a,(0c806h)		;2d26   ; lee: velocidad Y de la bola, 1/256 de casilla
	sbc a,(hl)			;2d29
	ld (0264bh),a		;2d2a   ; guarda: borrador D, byte 1
	inc hl			;2d2d
	ld a,(0c807h)		;2d2e   ; lee: velocidad Y de la bola, casillas
	sbc a,(hl)			;2d31
	ld (0264ch),a		;2d32   ; guarda: borrador D, byte 2
	inc hl			;2d35
	ld hl,0264ch		;2d36   ; HL -> borrador D, byte 2
	ld a,(hl)			;2d39   ; lee: borrador D, byte 2
	cp 080h		;2d3a   ; el signo, al acarreo: entrara por arriba
	ccf			;2d3c
	rr (hl)		;2d3d   ; entre dos, con signo: borrador D, byte 2
	dec hl			;2d3f
	rr (hl)		;2d40   ; entre dos, con signo: borrador D, byte 1
	dec hl			;2d42
	rr (hl)		;2d43   ; entre dos, con signo: borrador D, byte 0
	dec hl			;2d45
	ld hl,0264ch		;2d46   ; HL -> borrador D, byte 2
	ld a,(hl)			;2d49   ; lee: borrador D, byte 2
	cp 080h		;2d4a   ; el signo, al acarreo: entrara por arriba
	ccf			;2d4c
	rr (hl)		;2d4d   ; entre dos, con signo: borrador D, byte 2
	dec hl			;2d4f
	rr (hl)		;2d50   ; entre dos, con signo: borrador D, byte 1
	dec hl			;2d52
	rr (hl)		;2d53   ; entre dos, con signo: borrador D, byte 0
	dec hl			;2d55
	ld hl,02a01h		;2d56
	and a			;2d59
	ld a,(0264ah)		;2d5a   ; lee: borrador D, byte 0
	adc a,(hl)			;2d5d
	inc hl			;2d5e
	ld (0264ah),a		;2d5f   ; guarda: borrador D, byte 0
	ld a,(0264bh)		;2d62   ; lee: borrador D, byte 1
	adc a,(hl)			;2d65
	inc hl			;2d66
	ld (0264bh),a		;2d67   ; guarda: borrador D, byte 1
	ld a,(0264ch)		;2d6a   ; lee: borrador D, byte 2
	adc a,(hl)			;2d6d
	inc hl			;2d6e
	ld (0264ch),a		;2d6f   ; guarda: borrador D, byte 2
	ld hl,0264ch		;2d72   ; HL -> borrador D, byte 2
	ld a,(hl)			;2d75   ; lee: borrador D, byte 2
	cp 080h		;2d76   ; el signo, al acarreo: entrara por arriba
	ccf			;2d78
	rr (hl)		;2d79   ; entre dos, con signo: borrador D, byte 2
	dec hl			;2d7b
	rr (hl)		;2d7c   ; entre dos, con signo: borrador D, byte 1
	dec hl			;2d7e
	rr (hl)		;2d7f   ; entre dos, con signo: borrador D, byte 0
	dec hl			;2d81
	ld hl,0264ah		;2d82   ; HL -> borrador D, byte 0
	and a			;2d85
	ld a,(02647h)		;2d86   ; lee: borrador C, byte 0
	sbc a,(hl)			;2d89   ; menos, con el prestamo: borrador D, byte 0
	ld (02647h),a		;2d8a   ; guarda: borrador C, byte 0
	inc hl			;2d8d
	ld a,(02648h)		;2d8e   ; lee: borrador C, byte 1
	sbc a,(hl)			;2d91   ; menos, con el prestamo: borrador D, byte 1
	ld (02648h),a		;2d92   ; guarda: borrador C, byte 1
	inc hl			;2d95
	ld a,(02649h)		;2d96   ; lee: borrador C, byte 2
	sbc a,(hl)			;2d99   ; menos, con el prestamo: borrador D, byte 2
	ld (02649h),a		;2d9a   ; guarda: borrador C, byte 2
	inc hl			;2d9d
	ld a,c			;2d9e
	and a			;2d9f
	and a			;2da0
	jp z,choque_y_por_el_otro_lado		;2da1
	ld hl,029f2h		;2da4
	and a			;2da7
	ld a,(02647h)		;2da8   ; lee: borrador C, byte 0
	adc a,(hl)			;2dab
	inc hl			;2dac
	ld (02641h),a		;2dad   ; guarda: borrador A, byte 0
	ld a,(02648h)		;2db0   ; lee: borrador C, byte 1
	adc a,(hl)			;2db3
	inc hl			;2db4
	ld (02642h),a		;2db5   ; guarda: borrador A, byte 1
	ld a,(02649h)		;2db8   ; lee: borrador C, byte 2
	adc a,(hl)			;2dbb
	inc hl			;2dbc
	ld (02643h),a		;2dbd   ; guarda: borrador A, byte 2
	ld hl,029f5h		;2dc0
	and a			;2dc3
	ld a,(02647h)		;2dc4   ; lee: borrador C, byte 0
	sbc a,(hl)			;2dc7
	ld (02644h),a		;2dc8   ; guarda: borrador B, byte 0
	inc hl			;2dcb
	ld a,(02648h)		;2dcc   ; lee: borrador C, byte 1
	sbc a,(hl)			;2dcf
	ld (02645h),a		;2dd0   ; guarda: borrador B, byte 1
	inc hl			;2dd3
	ld a,(02649h)		;2dd4   ; lee: borrador C, byte 2
	sbc a,(hl)			;2dd7
	ld (02646h),a		;2dd8   ; guarda: borrador B, byte 2
	inc hl			;2ddb
	jp choque_y_reparte		;2ddc
choque_y_por_el_otro_lado:
	ld hl,029f2h		;2ddf
	and a			;2de2
	ld a,(02647h)		;2de3   ; lee: borrador C, byte 0
	sbc a,(hl)			;2de6
	ld (02641h),a		;2de7   ; guarda: borrador A, byte 0
	inc hl			;2dea
	ld a,(02648h)		;2deb   ; lee: borrador C, byte 1
	sbc a,(hl)			;2dee
	ld (02642h),a		;2def   ; guarda: borrador A, byte 1
	inc hl			;2df2
	ld a,(02649h)		;2df3   ; lee: borrador C, byte 2
	sbc a,(hl)			;2df6
	ld (02643h),a		;2df7   ; guarda: borrador A, byte 2
	inc hl			;2dfa
	ld hl,029f5h		;2dfb
	and a			;2dfe
	ld a,(02647h)		;2dff   ; lee: borrador C, byte 0
	adc a,(hl)			;2e02
	inc hl			;2e03
	ld (02644h),a		;2e04   ; guarda: borrador B, byte 0
	ld a,(02648h)		;2e07   ; lee: borrador C, byte 1
	adc a,(hl)			;2e0a
	inc hl			;2e0b
	ld (02645h),a		;2e0c   ; guarda: borrador B, byte 1
	ld a,(02649h)		;2e0f   ; lee: borrador C, byte 2
	adc a,(hl)			;2e12
	inc hl			;2e13
	ld (02646h),a		;2e14   ; guarda: borrador B, byte 2
choque_y_reparte:
	ld hl,02644h		;2e17   ; HL -> borrador B, byte 0
	and a			;2e1a
	ld a,(0c7ffh)		;2e1b   ; lee: Y de la bola, 1/65536
	sbc a,(hl)			;2e1e   ; menos, con el prestamo: borrador B, byte 0
	ld (0264ah),a		;2e1f   ; guarda: borrador D, byte 0
	inc hl			;2e22
	ld a,(0c800h)		;2e23   ; lee: Y de la bola, 1/256 de casilla
	sbc a,(hl)			;2e26   ; menos, con el prestamo: borrador B, byte 1
	ld (0264bh),a		;2e27   ; guarda: borrador D, byte 1
	inc hl			;2e2a
	ld a,(0c801h)		;2e2b   ; lee: Y de la bola, casillas
	sbc a,(hl)			;2e2e   ; menos, con el prestamo: borrador B, byte 2
	ld (0264ch),a		;2e2f   ; guarda: borrador D, byte 2
	inc hl			;2e32
	ld hl,02641h		;2e33   ; HL -> borrador A, byte 0
	and a			;2e36
	ld a,(029fbh)		;2e37
	sbc a,(hl)			;2e3a   ; menos, con el prestamo: borrador A, byte 0
	ld (02647h),a		;2e3b   ; guarda: borrador C, byte 0
	inc hl			;2e3e
	ld a,(029fch)		;2e3f
	sbc a,(hl)			;2e42   ; menos, con el prestamo: borrador A, byte 1
	ld (02648h),a		;2e43   ; guarda: borrador C, byte 1
	inc hl			;2e46
	ld a,(029fdh)		;2e47
	sbc a,(hl)			;2e4a   ; menos, con el prestamo: borrador A, byte 2
	ld (02649h),a		;2e4b   ; guarda: borrador C, byte 2
	inc hl			;2e4e
	ld hl,0264ch		;2e4f   ; HL -> borrador D, byte 2
	ld a,(hl)			;2e52   ; lee: borrador D, byte 2
	cp 080h		;2e53   ; el signo, al acarreo: entrara por arriba
	ccf			;2e55
	rr (hl)		;2e56   ; entre dos, con signo: borrador D, byte 2
	dec hl			;2e58
	rr (hl)		;2e59   ; entre dos, con signo: borrador D, byte 1
	dec hl			;2e5b
	rr (hl)		;2e5c   ; entre dos, con signo: borrador D, byte 0
	dec hl			;2e5e
	push bc			;2e5f
	ld hl,02647h		;2e60   ; HL -> borrador C, byte 0
	ld de,0264dh		;2e63   ; DE -> borrador E, byte 0
	ld bc,00003h		;2e66
	ldir		;2e69
	pop bc			;2e6b
	ld hl,02649h		;2e6c   ; HL -> borrador C, byte 2
	ld a,(hl)			;2e6f   ; lee: borrador C, byte 2
	cp 080h		;2e70   ; el signo, al acarreo: entrara por arriba
	ccf			;2e72
	rr (hl)		;2e73   ; entre dos, con signo: borrador C, byte 2
	dec hl			;2e75
	rr (hl)		;2e76   ; entre dos, con signo: borrador C, byte 1
	dec hl			;2e78
	rr (hl)		;2e79   ; entre dos, con signo: borrador C, byte 0
	dec hl			;2e7b
	ld hl,02647h		;2e7c   ; HL -> borrador C, byte 0
	and a			;2e7f
	ld a,(0264dh)		;2e80   ; lee: borrador E, byte 0
	adc a,(hl)			;2e83   ; mas, con el acarreo: borrador C, byte 0
	inc hl			;2e84
	ld (0264dh),a		;2e85   ; guarda: borrador E, byte 0
	ld a,(0264eh)		;2e88   ; lee: borrador E, byte 1
	adc a,(hl)			;2e8b   ; mas, con el acarreo: borrador C, byte 1
	inc hl			;2e8c
	ld (0264eh),a		;2e8d   ; guarda: borrador E, byte 1
	ld a,(0264fh)		;2e90   ; lee: borrador E, byte 2
	adc a,(hl)			;2e93   ; mas, con el acarreo: borrador C, byte 2
	inc hl			;2e94
	ld (0264fh),a		;2e95   ; guarda: borrador E, byte 2
	ld hl,02649h		;2e98   ; HL -> borrador C, byte 2
	ld a,(hl)			;2e9b   ; lee: borrador C, byte 2
	cp 080h		;2e9c   ; el signo, al acarreo: entrara por arriba
	ccf			;2e9e
	rr (hl)		;2e9f   ; entre dos, con signo: borrador C, byte 2
	dec hl			;2ea1
	rr (hl)		;2ea2   ; entre dos, con signo: borrador C, byte 1
	dec hl			;2ea4
	rr (hl)		;2ea5   ; entre dos, con signo: borrador C, byte 0
	dec hl			;2ea7
	ld hl,0264ah		;2ea8   ; HL -> borrador D, byte 0
	and a			;2eab
	ld a,(0264dh)		;2eac   ; lee: borrador E, byte 0
	sbc a,(hl)			;2eaf   ; menos, con el prestamo: borrador D, byte 0
	ld (0264ah),a		;2eb0   ; guarda: borrador D, byte 0
	inc hl			;2eb3
	ld a,(0264eh)		;2eb4   ; lee: borrador E, byte 1
	sbc a,(hl)			;2eb7   ; menos, con el prestamo: borrador D, byte 1
	ld (0264bh),a		;2eb8   ; guarda: borrador D, byte 1
	inc hl			;2ebb
	ld a,(0264fh)		;2ebc   ; lee: borrador E, byte 2
	sbc a,(hl)			;2ebf   ; menos, con el prestamo: borrador D, byte 2
	ld (0264ch),a		;2ec0   ; guarda: borrador D, byte 2
	inc hl			;2ec3
	ld hl,02641h		;2ec4   ; HL -> borrador A, byte 0
	and a			;2ec7
	ld a,(02647h)		;2ec8   ; lee: borrador C, byte 0
	adc a,(hl)			;2ecb   ; mas, con el acarreo: borrador A, byte 0
	inc hl			;2ecc
	ld (029fbh),a		;2ecd
	ld a,(02648h)		;2ed0   ; lee: borrador C, byte 1
	adc a,(hl)			;2ed3   ; mas, con el acarreo: borrador A, byte 1
	inc hl			;2ed4
	ld (029fch),a		;2ed5
	ld a,(02649h)		;2ed8   ; lee: borrador C, byte 2
	adc a,(hl)			;2edb   ; mas, con el acarreo: borrador A, byte 2
	inc hl			;2edc
	ld (029fdh),a		;2edd
	ld hl,02644h		;2ee0   ; HL -> borrador B, byte 0
	and a			;2ee3
	ld a,(0264ah)		;2ee4   ; lee: borrador D, byte 0
	adc a,(hl)			;2ee7   ; mas, con el acarreo: borrador B, byte 0
	inc hl			;2ee8
	ld (0c7ffh),a		;2ee9   ; guarda: Y de la bola, 1/65536
	ld a,(0264bh)		;2eec   ; lee: borrador D, byte 1
	adc a,(hl)			;2eef   ; mas, con el acarreo: borrador B, byte 1
	inc hl			;2ef0
	ld (0c800h),a		;2ef1   ; guarda: Y de la bola, 1/256 de casilla
	ld a,(0264ch)		;2ef4   ; lee: borrador D, byte 2
	adc a,(hl)			;2ef7   ; mas, con el acarreo: borrador B, byte 2
	inc hl			;2ef8
	ld (0c801h),a		;2ef9   ; guarda: Y de la bola, casillas
	ld hl,0c807h		;2efc   ; HL -> velocidad Y de la bola, casillas
	ld a,(hl)			;2eff   ; lee: velocidad Y de la bola, casillas
	cp 080h		;2f00   ; el signo, al acarreo: entrara por arriba
	ccf			;2f02
	rr (hl)		;2f03   ; entre dos, con signo: velocidad Y de la bola, casillas
	dec hl			;2f05
	rr (hl)		;2f06   ; entre dos, con signo: velocidad Y de la bola, 1/256 de casilla
	dec hl			;2f08
	rr (hl)		;2f09   ; entre dos, con signo: velocidad Y de la bola, 1/65536
	dec hl			;2f0b
	push bc			;2f0c
	ld hl,02a01h		;2f0d
	ld de,0264dh		;2f10   ; DE -> borrador E, byte 0
	ld bc,00003h		;2f13
	ldir		;2f16
	pop bc			;2f18
	ld hl,02a03h		;2f19
	ld a,(hl)			;2f1c
	cp 080h		;2f1d   ; el signo, al acarreo: entrara por arriba
	ccf			;2f1f
	rr (hl)		;2f20
	dec hl			;2f22
	rr (hl)		;2f23
	dec hl			;2f25
	rr (hl)		;2f26
	dec hl			;2f28
	ld hl,02a01h		;2f29
	and a			;2f2c
	ld a,(0264dh)		;2f2d   ; lee: borrador E, byte 0
	adc a,(hl)			;2f30
	inc hl			;2f31
	ld (0264dh),a		;2f32   ; guarda: borrador E, byte 0
	ld a,(0264eh)		;2f35   ; lee: borrador E, byte 1
	adc a,(hl)			;2f38
	inc hl			;2f39
	ld (0264eh),a		;2f3a   ; guarda: borrador E, byte 1
	ld a,(0264fh)		;2f3d   ; lee: borrador E, byte 2
	adc a,(hl)			;2f40
	inc hl			;2f41
	ld (0264fh),a		;2f42   ; guarda: borrador E, byte 2
	ld hl,0c805h		;2f45   ; HL -> velocidad Y de la bola, 1/65536
	and a			;2f48
	ld a,(02a01h)		;2f49
	adc a,(hl)			;2f4c   ; mas, con el acarreo: velocidad Y de la bola, 1/65536
	inc hl			;2f4d
	ld (02a01h),a		;2f4e
	ld a,(02a02h)		;2f51
	adc a,(hl)			;2f54   ; mas, con el acarreo: velocidad Y de la bola, 1/256 de casilla
	inc hl			;2f55
	ld (02a02h),a		;2f56
	ld a,(02a03h)		;2f59
	adc a,(hl)			;2f5c   ; mas, con el acarreo: velocidad Y de la bola, casillas
	inc hl			;2f5d
	ld (02a03h),a		;2f5e
	ld hl,0c805h		;2f61   ; HL -> velocidad Y de la bola, 1/65536
	and a			;2f64
	ld a,(0264dh)		;2f65   ; lee: borrador E, byte 0
	sbc a,(hl)			;2f68   ; menos, con el prestamo: velocidad Y de la bola, 1/65536
	ld (0c805h),a		;2f69   ; guarda: velocidad Y de la bola, 1/65536
	inc hl			;2f6c
	ld a,(0264eh)		;2f6d   ; lee: borrador E, byte 1
	sbc a,(hl)			;2f70   ; menos, con el prestamo: velocidad Y de la bola, 1/256 de casilla
	ld (0c806h),a		;2f71   ; guarda: velocidad Y de la bola, 1/256 de casilla
	inc hl			;2f74
	ld a,(0264fh)		;2f75   ; lee: borrador E, byte 2
	sbc a,(hl)			;2f78   ; menos, con el prestamo: velocidad Y de la bola, casillas
	ld (0c807h),a		;2f79   ; guarda: velocidad Y de la bola, casillas
	inc hl			;2f7c
	ld c,0ffh		;2f7d
	ret			;2f7f
mide_nave1_bola:
	push bc			;2f80
	call nave1_a_bola		;2f81
	pop bc			;2f84
	ret			;2f85   ; aqui se corta: lo que sigue era el choque
choque_nave1_sin_uso:
	ld a,(0c811h)		;2f86   ; lee: de la nave 1 a la bola: distancia por el eje mas largo, casillas
	or a			;2f89
	jp nz,choque_nave1_fin		;2f8a   ; a mas de una casilla, nada
	ld a,(00124h)		;2f8d   ; lee: lado de la bola visto desde la nave 1, en el cuadro anterior
	ld b,a			;2f90
	ld a,(0c80fh)		;2f91   ; lee: de la nave 1 a la bola: por que lado cae, 0 a 3
	xor b			;2f94
	rra			;2f95
	ld a,(00124h)		;2f96   ; lee: lado de la bola visto desde la nave 1, en el cuadro anterior
	jp nc,choque_nave1_eje		;2f99
	ld a,(0c80fh)		;2f9c   ; lee: de la nave 1 a la bola: por que lado cae, 0 a 3
choque_nave1_eje:
	xor 000h		;2f9f
	ld de,029f8h		;2fa1
	ld hl,0c700h		;2fa4   ; HL -> X de la nave 1, 1/65536
	ld bc,0000ch		;2fa7
	ldir		;2faa   ; la ficha de la nave, a las variables del choque
	srl a		;2fac
	ld c,a			;2fae
	call c,choque_bola_x		;2faf   ; si se tocan de lado, en X
	call choque_bola_y		;2fb2   ; lo mismo en Y
	ld hl,029f8h		;2fb5
	ld de,0c700h		;2fb8   ; DE -> X de la nave 1, 1/65536
	ld bc,0000ch		;2fbb
	ldir		;2fbe
choque_nave1_fin:
	ret			;2fc0
mide_bola_nave2:
	push bc			;2fc1
	call bola_a_nave2		;2fc2
	pop bc			;2fc5
	ret			;2fc6   ; y aqui tambien se corta
choque_nave2_sin_uso:
	ld a,(0c818h)		;2fc7   ; lee: de la bola a la nave 2: distancia por el eje mas largo, casillas
	or a			;2fca
	jp nz,choque_nave2_fin		;2fcb
	ld a,(00125h)		;2fce   ; lee: lado de la nave 2 visto desde la bola, en el cuadro anterior
	ld b,a			;2fd1
	ld a,(0c816h)		;2fd2   ; lee: de la bola a la nave 2: por que lado cae, 0 a 3
	xor b			;2fd5
	rra			;2fd6
	ld a,(00125h)		;2fd7   ; lee: lado de la nave 2 visto desde la bola, en el cuadro anterior
	jp nc,choque_nave2_eje		;2fda
	ld a,(0c816h)		;2fdd   ; lee: de la bola a la nave 2: por que lado cae, 0 a 3
choque_nave2_eje:
	xor 002h		;2fe0
	ld de,029f8h		;2fe2
	ld hl,0c77eh		;2fe5   ; HL -> X de la nave 2, 1/65536
	ld bc,0000ch		;2fe8
	ldir		;2feb
	srl a		;2fed
	ld c,a			;2fef
	call c,choque_bola_x		;2ff0
	call choque_bola_y		;2ff3   ; lo mismo en Y
	ld hl,029f8h		;2ff6
	ld de,0c77eh		;2ff9   ; DE -> X de la nave 2, 1/65536
	ld bc,0000ch		;2ffc
	ldir		;2fff
choque_nave2_fin:
	ret			;3001
mueve:		; Giros, palancas, captura, disparo, rozamiento, paredes, choques y goles
	ld a,(00121h)		;3002   ; lee: cuenta atras del final del partido
	or a			;3005
	jp z,gira_hacia_la_bola		;3006
	call baile_final		;3009   ; el partido se ha acabado: solo el baile
	jp palancas		;300c
gira_hacia_la_bola:		; La nave se vuelve sola: se saca en que octavo de vuelta queda la bola y, si se sale de su frente, gira un cuarto
	ld a,(00103h)		;300f   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 007h		;3012
	jp nz,gira_hacia_la_bola_2		;3014   ; solo mientras se juega
	ld a,(0c80fh)		;3017   ; lee: de la nave 1 a la bola: por que lado cae, 0 a 3
	xor 000h		;301a
	sla a		;301c   ; el lado de la bola, por dos: 0, 2, 4, 6
	ld c,a			;301e
	ld a,(0c810h)		;301f   ; lee: de la nave 1 a la bola: distancia por el eje mas largo, 1/256 de casilla
	sla a		;3022
	ld (02643h),a		;3024   ; guarda: borrador A, byte 2
	ld a,(0c811h)		;3027   ; lee: de la nave 1 a la bola: distancia por el eje mas largo, casillas
	rla			;302a
	ld (02644h),a		;302b   ; guarda: borrador B, byte 0
	ld hl,(02643h)		;302e   ; lee: borrador A, byte 2
	ld de,(0c810h)		;3031   ; lee: de la nave 1 a la bola: distancia por el eje mas largo, 1/256 de casilla
	add hl,de			;3035   ; la distancia por tres
	ld (02643h),hl		;3036   ; guarda: borrador A, byte 2
	ld a,(0c812h)		;3039   ; lee: de la nave 1 a la bola: desvio por el otro eje, 1/256 de casilla
	sla a		;303c
	ld (02641h),a		;303e   ; guarda: borrador A, byte 0
	ld a,(0c813h)		;3041   ; lee: de la nave 1 a la bola: desvio por el otro eje, casillas
	rla			;3044
	ld (02642h),a		;3045   ; guarda: borrador A, byte 1
	ld hl,02641h		;3048   ; HL -> borrador A, byte 0
	sla (hl)		;304b   ; y el desvio por cuatro: el limite esta en 3/4
	inc hl			;304d
	rl (hl)		;304e   ; por dos, con el acarreo: borrador A, byte 1
	inc hl			;3050
	cp 080h		;3051
	jr c,desvio_positivo		;3053
	ld a,(02641h)		;3055   ; lee: borrador A, byte 0
	ld hl,02643h		;3058   ; HL -> borrador A, byte 2
	adc a,(hl)			;305b   ; mas, con el acarreo: borrador A, byte 2
	ld a,(02642h)		;305c   ; lee: borrador A, byte 1
	inc hl			;305f
	adc a,(hl)			;3060   ; mas, con el acarreo: borrador B, byte 0
	cp 080h		;3061
	jr c,octavo_calculado		;3063
	inc c			;3065   ; se sale por un lado: octavo siguiente
	jr octavo_calculado		;3066
desvio_positivo:
	and a			;3068
	ld a,(02641h)		;3069   ; lee: borrador A, byte 0
	ld hl,02643h		;306c   ; HL -> borrador A, byte 2
	sbc a,(hl)			;306f   ; menos, con el prestamo: borrador A, byte 2
	ld a,(02642h)		;3070   ; lee: borrador A, byte 1
	inc hl			;3073
	sbc a,(hl)			;3074   ; menos, con el prestamo: borrador B, byte 0
	cp 080h		;3075
	jr nc,octavo_calculado		;3077
	dec c			;3079   ; o por el otro: el anterior
octavo_calculado:
	ld a,(0c70ch)		;307a   ; lee: hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	sla a		;307d
	ld (02645h),a		;307f   ; guarda: borrador B, byte 1
	ld b,a			;3082
	ld a,c			;3083
	sub b			;3084   ; menos hacia donde mira la nave
	and 007h		;3085
	ld c,a			;3087
	cp 004h		;3088   ; justo a la espalda: gira hacia donde este mas cerca
	jr nz,cuanto_gira		;308a
	dec c			;308c
	ld a,(02642h)		;308d   ; lee: borrador A, byte 1
	cp 080h		;3090
	jr c,cuanto_gira		;3092
	ld c,005h		;3094
cuanto_gira:
	ld e,c			;3096
	ld d,000h		;3097
	ld hl,026efh		;3099
	add hl,de			;309c
	ld a,(hl)			;309d
	and a			;309e
	jr z,mira_hacia		;309f
	ld (0c74bh),a		;30a1   ; recuerda el sentido, para el baile final
mira_hacia:
	ld hl,0c70ch		;30a4   ; HL -> hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	add a,(hl)			;30a7   ; mas: hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	and 003h		;30a8
	ld (0c711h),a		;30aa   ; guarda: hacia donde tiene que mirar la nave 1
gira_hacia_la_bola_2:		; Lo mismo con la nave 2
	ld a,(00103h)		;30ad   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 007h		;30b0
	jp nz,palancas		;30b2
	ld a,(0c816h)		;30b5   ; lee: de la bola a la nave 2: por que lado cae, 0 a 3
	xor 002h		;30b8
	sla a		;30ba
	ld c,a			;30bc
	ld a,(0c817h)		;30bd   ; lee: de la bola a la nave 2: distancia por el eje mas largo, 1/256 de casilla
	sla a		;30c0
	ld (02643h),a		;30c2   ; guarda: borrador A, byte 2
	ld a,(0c818h)		;30c5   ; lee: de la bola a la nave 2: distancia por el eje mas largo, casillas
	rla			;30c8
	ld (02644h),a		;30c9   ; guarda: borrador B, byte 0
	ld hl,(02643h)		;30cc   ; lee: borrador A, byte 2
	ld de,(0c817h)		;30cf   ; lee: de la bola a la nave 2: distancia por el eje mas largo, 1/256 de casilla
	add hl,de			;30d3
	ld (02643h),hl		;30d4   ; guarda: borrador A, byte 2
	ld a,(0c819h)		;30d7   ; lee: de la bola a la nave 2: desvio por el otro eje, 1/256 de casilla
	sla a		;30da
	ld (02641h),a		;30dc   ; guarda: borrador A, byte 0
	ld a,(0c81ah)		;30df   ; lee: de la bola a la nave 2: desvio por el otro eje, casillas
	rla			;30e2
	ld (02642h),a		;30e3   ; guarda: borrador A, byte 1
	ld hl,02641h		;30e6   ; HL -> borrador A, byte 0
	sla (hl)		;30e9   ; por dos: borrador A, byte 0
	inc hl			;30eb
	rl (hl)		;30ec   ; por dos, con el acarreo: borrador A, byte 1
	inc hl			;30ee
	cp 080h		;30ef
	jr c,desvio_positivo_2		;30f1
	ld a,(02641h)		;30f3   ; lee: borrador A, byte 0
	ld hl,02643h		;30f6   ; HL -> borrador A, byte 2
	adc a,(hl)			;30f9   ; mas, con el acarreo: borrador A, byte 2
	ld a,(02642h)		;30fa   ; lee: borrador A, byte 1
	inc hl			;30fd
	adc a,(hl)			;30fe   ; mas, con el acarreo: borrador B, byte 0
	cp 080h		;30ff
	jr c,octavo_calculado_2		;3101
	inc c			;3103
	jr octavo_calculado_2		;3104
desvio_positivo_2:
	and a			;3106
	ld a,(02641h)		;3107   ; lee: borrador A, byte 0
	ld hl,02643h		;310a   ; HL -> borrador A, byte 2
	sbc a,(hl)			;310d   ; menos, con el prestamo: borrador A, byte 2
	ld a,(02642h)		;310e   ; lee: borrador A, byte 1
	inc hl			;3111
	sbc a,(hl)			;3112   ; menos, con el prestamo: borrador B, byte 0
	cp 080h		;3113
	jr nc,octavo_calculado_2		;3115
	dec c			;3117
octavo_calculado_2:
	ld a,(0c78ah)		;3118   ; lee: hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	sla a		;311b
	ld (02645h),a		;311d   ; guarda: borrador B, byte 1
	ld b,a			;3120
	ld a,c			;3121
	sub b			;3122
	and 007h		;3123
	ld c,a			;3125
	cp 004h		;3126
	jr nz,cuanto_gira_2		;3128
	dec c			;312a
	ld a,(02642h)		;312b   ; lee: borrador A, byte 1
	cp 080h		;312e
	jr c,cuanto_gira_2		;3130
	ld c,005h		;3132
cuanto_gira_2:
	ld e,c			;3134
	ld d,000h		;3135
	ld hl,026efh		;3137
	add hl,de			;313a
	ld a,(hl)			;313b
	and a			;313c
	jr z,mira_hacia_2		;313d
	ld (0c7c9h),a		;313f   ; guarda: sentido en que gira la nave 2
mira_hacia_2:
	ld hl,0c78ah		;3142   ; HL -> hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	add a,(hl)			;3145   ; mas: hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	and 003h		;3146
	ld (0c78fh),a		;3148   ; guarda: hacia donde tiene que mirar la nave 2
palancas:
	ld a,(00103h)		;314b   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 00bh		;314e
	jp z,acelera_la_nave_1		;3150   ; se juega o hay saque
	ld a,(00179h)		;3153   ; lee: siempre 1
	and 001h		;3156
	ret z			;3158   ; en el titulo, si la marca de 0x0179 es par, no se mueve nada; siempre vale 1
acelera_la_nave_1:
	and a			;3159
	ld ix,0c700h		;315a   ; IX -> X de la nave 1, 1/65536
	ld a,(ix+00eh)		;315e   ; palanca de la nave 1: 0 a 7, FF quieta
	cp 0ffh		;3161
	jr z,fila_de_aceleracion		;3163   ; palanca quieta: fila 0
	add a,(ix+00ch)		;3165   ; el rumbo es el de su pantalla: se le suma hacia donde mira
	add a,(ix+00ch)		;3168   ; hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	and 007h		;316b
	add a,a			;316d
	inc a			;316e
fila_de_aceleracion:
	ld c,(ix+00dh)		;316f   ; la bola y la nave 1: 1 nada, 0 la lleva, FF la acaba de empujar
	bit 0,c		;3172   ; el bit 0: la lleva o no
	jr nz,suma_la_aceleracion		;3174
	add a,012h		;3176   ; con la bola, la tabla que acelera menos
suma_la_aceleracion:
	inc a			;3178
	ld (ix+013h),a		;3179   ; fila de la tabla de aceleraciones para la nave 1
	ld d,000h		;317c
	ld e,a			;317e
	push de			;317f
	and a			;3180
	ld c,000h		;3181
	ld hl,026f7h		;3183
	add hl,de			;3186
	ld a,(hl)			;3187
	adc a,(ix+006h)		;3188   ; velocidad X de la nave 1, 1/65536
	ld (ix+006h),a		;318b   ; velocidad X de la nave 1, 1/65536
	inc hl			;318e
	ld a,(hl)			;318f
	push af			;3190
	cp 080h		;3191   ; el signo, al byte alto
	jr c,al_byte_alto_vx		;3193
	dec c			;3195
al_byte_alto_vx:
	pop af			;3196
	adc a,(ix+007h)		;3197   ; velocidad X de la nave 1, 1/256 de casilla
	ld (ix+007h),a		;319a   ; velocidad X de la nave 1, 1/256 de casilla
	ld a,c			;319d
	adc a,(ix+008h)		;319e   ; velocidad X de la nave 1, casillas
	ld (ix+008h),a		;31a1   ; velocidad X de la nave 1, casillas
	pop de			;31a4
	ld a,(00103h)		;31a5   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 004h		;31a8   ; en el saque solo se puede ir de lado
	jr nz,acelera_la_nave_2		;31aa
	and a			;31ac
	ld c,000h		;31ad
	ld hl,0271bh		;31af
	add hl,de			;31b2
	ld a,(hl)			;31b3
	adc a,(ix+009h)		;31b4   ; velocidad Y de la nave 1, 1/65536
	ld (ix+009h),a		;31b7   ; velocidad Y de la nave 1, 1/65536
	inc hl			;31ba
	ld a,(hl)			;31bb
	push af			;31bc
	cp 080h		;31bd
	jr c,al_byte_alto_vy		;31bf
	dec c			;31c1
al_byte_alto_vy:
	pop af			;31c2
	adc a,(ix+00ah)		;31c3   ; velocidad Y de la nave 1, 1/256 de casilla
	ld (ix+00ah),a		;31c6   ; velocidad Y de la nave 1, 1/256 de casilla
	ld a,c			;31c9
	adc a,(ix+00bh)		;31ca   ; velocidad Y de la nave 1, casillas
	ld (ix+00bh),a		;31cd   ; velocidad Y de la nave 1, casillas
acelera_la_nave_2:
	and a			;31d0
	ld ix,0c77eh		;31d1   ; IX -> X de la nave 2, 1/65536
	ld a,(ix+00eh)		;31d5   ; palanca de la nave 2: 0 a 7, FF quieta
	cp 0ffh		;31d8
	jr z,fila_de_aceleracion_2		;31da
	add a,(ix+00ch)		;31dc   ; hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	add a,(ix+00ch)		;31df   ; hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	and 007h		;31e2
	add a,a			;31e4
	inc a			;31e5
fila_de_aceleracion_2:
	ld c,(ix+00dh)		;31e6   ; la bola y la nave 2: 1 nada, 0 la lleva, FF la acaba de empujar
	bit 0,c		;31e9
	jr nz,suma_la_aceleracion_2		;31eb
	add a,012h		;31ed
suma_la_aceleracion_2:
	inc a			;31ef
	ld (ix+013h),a		;31f0   ; fila de la tabla de aceleraciones para la nave 2
	ld d,000h		;31f3
	ld e,a			;31f5
	push de			;31f6
	and a			;31f7
	ld c,000h		;31f8
	ld hl,026f7h		;31fa
	add hl,de			;31fd
	ld a,(hl)			;31fe
	adc a,(ix+006h)		;31ff   ; velocidad X de la nave 2, 1/65536
	ld (ix+006h),a		;3202   ; velocidad X de la nave 2, 1/65536
	inc hl			;3205
	ld a,(hl)			;3206
	push af			;3207
	cp 080h		;3208
	jr c,al_byte_alto_vx_2		;320a
	dec c			;320c
al_byte_alto_vx_2:
	pop af			;320d
	adc a,(ix+007h)		;320e   ; velocidad X de la nave 2, 1/256 de casilla
	ld (ix+007h),a		;3211   ; velocidad X de la nave 2, 1/256 de casilla
	ld a,c			;3214
	adc a,(ix+008h)		;3215   ; velocidad X de la nave 2, casillas
	ld (ix+008h),a		;3218   ; velocidad X de la nave 2, casillas
	pop de			;321b
	ld a,(00103h)		;321c   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 004h		;321f
	jr nz,la_bola_y_la_nave_1		;3221
	and a			;3223
	ld c,000h		;3224
	ld hl,0271bh		;3226
	add hl,de			;3229
	ld a,(hl)			;322a
	adc a,(ix+009h)		;322b   ; velocidad Y de la nave 2, 1/65536
	ld (ix+009h),a		;322e   ; velocidad Y de la nave 2, 1/65536
	inc hl			;3231
	ld a,(hl)			;3232
	push af			;3233
	cp 080h		;3234
	jr c,al_byte_alto_vy_2		;3236
	dec c			;3238
al_byte_alto_vy_2:
	pop af			;3239
	adc a,(ix+00ah)		;323a   ; velocidad Y de la nave 2, 1/256 de casilla
	ld (ix+00ah),a		;323d   ; velocidad Y de la nave 2, 1/256 de casilla
	ld a,c			;3240
	adc a,(ix+00bh)		;3241   ; velocidad Y de la nave 2, casillas
	ld (ix+00bh),a		;3244   ; velocidad Y de la nave 2, casillas

; ----------------------------------------------------------------------
; ===== CAPTURAR Y DISPARAR =====
; Cada nave tiene la bola en uno de tres estados. 1: no la lleva. 0: la lleva delante, sujeta como por un muelle. FF: la acaba de empujar, y le
; dura hasta que se aleja dos casillas. Para capturarla hay que estar a menos de media casilla (o entre 1 y 1,5) y que el rival este a dos o mas.
; El boton la empuja siempre que este a menos de dos casillas, se lleve o no: asi se le quita al rival.
; ----------------------------------------------------------------------
la_bola_y_la_nave_1:
	ld a,(0c811h)		;3247   ; lee: de la nave 1 a la bola: distancia por el eje mas largo, casillas
	cp 002h		;324a   ; a dos casillas o mas
	jp p,lejos_o_no		;324c
	ld a,(00103h)		;324f   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	or a			;3252
lejos_o_no:
	jp m,cerca_de_la_bola		;3253
	ld a,001h		;3256   ; lejos: ni la lleva ni la empuja
	ld c,a			;3258
	and a			;3259
	and a			;325a
	ld hl,0c70dh		;325b   ; HL -> la bola y la nave 1: 1 nada, 0 la lleva, FF la acaba de empujar
	ld (hl),c			;325e   ; guarda: la bola y la nave 1: 1 nada, 0 la lleva, FF la acaba de empujar
	jp la_bola_y_la_nave_2		;325f
cerca_de_la_bola:
	ld a,(0c70dh)		;3262   ; lee: la bola y la nave 1: 1 nada, 0 la lleva, FF la acaba de empujar
	or a			;3265
	ld c,a			;3266
	and a			;3267
	jp m,empuja_o_sujeta		;3268   ; aun la esta empujando
	ld a,(0c71eh)		;326b   ; lee: boton de la nave 1: FF apretado
	cp 0ffh		;326e   ; el boton
	jp nz,sin_boton		;3270
	and a			;3273
	ld c,a			;3274   ; A vale FF: la empuja
	and a			;3275
	ld hl,0c70dh		;3276   ; HL -> la bola y la nave 1: 1 nada, 0 la lleva, FF la acaba de empujar
	ld (hl),c			;3279   ; guarda: la bola y la nave 1: 1 nada, 0 la lleva, FF la acaba de empujar
	jp empuja_o_sujeta		;327a
sin_boton:
	ld a,c			;327d
	and a			;327e
	and a			;327f
	jp z,empuja_o_sujeta		;3280   ; ya la lleva
	ld a,(0c810h)		;3283   ; lee: de la nave 1 a la bola: distancia por el eje mas largo, 1/256 de casilla
	or a			;3286
	ld b,a			;3287
	and a			;3288
	jp m,puede_o_no		;3289   ; mira solo el byte bajo de la distancia: vale de 0 a 0,5 y de 1 a 1,5 casillas
	ld a,(0c818h)		;328c   ; lee: de la bola a la nave 2: distancia por el eje mas largo, casillas
	cp 002h		;328f   ; el rival, a dos casillas o mas
puede_o_no:
	jp p,la_captura		;3291
	call son_forcejeo		;3294   ; no puede: suena el forcejeo
	ld a,001h		;3297
	and a			;3299
	ld c,a			;329a
	and a			;329b
	jp empuja_o_sujeta		;329c
la_captura:
	call engancha_la_bola_1		;329f   ; se reparten la velocidad
	call son_captura		;32a2
	ld a,000h		;32a5
	and a			;32a7
	ld c,a			;32a8
	and a			;32a9
	ld hl,0c70dh		;32aa   ; HL -> la bola y la nave 1: 1 nada, 0 la lleva, FF la acaba de empujar
	ld (hl),c			;32ad   ; guarda: la bola y la nave 1: 1 nada, 0 la lleva, FF la acaba de empujar
empuja_o_sujeta:
	jp p,la_bola_y_la_nave_2		;32ae
	ld hl,0c715h		;32b1   ; HL -> contador del original que aqui no pinta nada
	ld (hl),c			;32b4   ; guarda: contador del original que aqui no pinta nada
	ld hl,0c794h		;32b5   ; HL -> contador del original que aqui no pinta nada
	ld (hl),c			;32b8   ; guarda: contador del original que aqui no pinta nada
	ld a,(0c810h)		;32b9   ; lee: de la nave 1 a la bola: distancia por el eje mas largo, 1/256 de casilla
	call son_disparo		;32bc   ; el disparo suena mas fuerte de cerca
la_bola_y_la_nave_2:		; Lo mismo con la nave 2
	ld a,(0c818h)		;32bf   ; lee: de la bola a la nave 2: distancia por el eje mas largo, casillas
	cp 002h		;32c2
	jp p,lejos_o_no_2		;32c4
	ld a,(00103h)		;32c7   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	or a			;32ca
lejos_o_no_2:
	jp m,cerca_de_la_bola_2		;32cb
	ld a,001h		;32ce
	ld c,a			;32d0
	and a			;32d1
	and a			;32d2
	ld hl,0c78bh		;32d3   ; HL -> la bola y la nave 2: 1 nada, 0 la lleva, FF la acaba de empujar
	ld (hl),c			;32d6   ; guarda: la bola y la nave 2: 1 nada, 0 la lleva, FF la acaba de empujar
	jp fuerza_sobre_la_bola		;32d7
cerca_de_la_bola_2:
	ld a,(0c78bh)		;32da   ; lee: la bola y la nave 2: 1 nada, 0 la lleva, FF la acaba de empujar
	or a			;32dd
	ld c,a			;32de
	and a			;32df
	jp m,empuja_o_sujeta_2		;32e0
	ld a,(0c79ch)		;32e3   ; lee: boton de la nave 2: FF apretado
	cp 0ffh		;32e6
	jp nz,sin_boton_2		;32e8
	and a			;32eb
	ld c,a			;32ec
	and a			;32ed
	ld hl,0c78bh		;32ee   ; HL -> la bola y la nave 2: 1 nada, 0 la lleva, FF la acaba de empujar
	ld (hl),c			;32f1   ; guarda: la bola y la nave 2: 1 nada, 0 la lleva, FF la acaba de empujar
	jp empuja_o_sujeta_2		;32f2
sin_boton_2:
	ld a,c			;32f5
	and a			;32f6
	and a			;32f7
	jp z,empuja_o_sujeta_2		;32f8
	ld a,(0c817h)		;32fb   ; lee: de la bola a la nave 2: distancia por el eje mas largo, 1/256 de casilla
	or a			;32fe
	ld b,a			;32ff
	and a			;3300
	jp m,puede_o_no_2		;3301
	ld a,(0c811h)		;3304   ; lee: de la nave 1 a la bola: distancia por el eje mas largo, casillas
	cp 002h		;3307
puede_o_no_2:
	jp p,la_captura_2		;3309   ; lo mismo que en 0x3291
	call son_forcejeo		;330c   ; mientras los dos estan encima de la bola
	ld a,001h		;330f
	and a			;3311
	ld c,a			;3312
	and a			;3313
	jp empuja_o_sujeta_2		;3314
la_captura_2:
	call engancha_la_bola_2		;3317   ; lo mismo con la nave 2
	call son_captura		;331a
	ld a,000h		;331d
	and a			;331f
	ld c,a			;3320
	and a			;3321
	ld hl,0c78bh		;3322   ; HL -> la bola y la nave 2: 1 nada, 0 la lleva, FF la acaba de empujar
	ld (hl),c			;3325   ; guarda: la bola y la nave 2: 1 nada, 0 la lleva, FF la acaba de empujar
empuja_o_sujeta_2:
	jp p,fuerza_sobre_la_bola		;3326
	ld hl,0c793h		;3329   ; HL -> contador del original que aqui no pinta nada
	ld (hl),c			;332c   ; guarda: contador del original que aqui no pinta nada
	ld hl,0c716h		;332d   ; HL -> contador del original que aqui no pinta nada
	ld (hl),c			;3330   ; guarda: contador del original que aqui no pinta nada
	ld a,(0c817h)		;3331   ; lee: de la bola a la nave 2: distancia por el eje mas largo, 1/256 de casilla
	call son_disparo		;3334   ; mas fuerte cuanto mas cerca estaba la bola
fuerza_sobre_la_bola:		; Lo que la nave 1 le hace a la bola: nada (1), sujetarla (0) o empujarla (FF)
	ld a,(0c70dh)		;3337   ; lee: la bola y la nave 1: 1 nada, 0 la lleva, FF la acaba de empujar
	dec a			;333a
	jp p,fuerza_sobre_la_bola_2		;333b   ; no la lleva ni la empuja
	xor a			;333e
	ld (02641h),a		;333f   ; guarda: borrador A, byte 0
	ld (02646h),a		;3342   ; guarda: borrador B, byte 2
	ld a,(0c70dh)		;3345   ; lee: la bola y la nave 1: 1 nada, 0 la lleva, FF la acaba de empujar
	cp 0ffh		;3348
	jp nz,si_la_lleva		;334a   ; solo si la empuja
	xor a			;334d
	ld (02644h),a		;334e   ; guarda: borrador B, byte 0
	ld (02645h),a		;3351   ; guarda: borrador B, byte 1
	ld (02643h),a		;3354   ; guarda: borrador A, byte 2
	ld (02647h),a		;3357   ; guarda: borrador C, byte 0
	ld (02649h),a		;335a   ; guarda: borrador C, byte 2
	ld a,(0c810h)		;335d   ; lee: de la nave 1 a la bola: distancia por el eje mas largo, 1/256 de casilla
	ld e,a			;3360
	ld d,000h		;3361
	ld hl,06352h		;3363   ; tabla de inversos: cuanto mas cerca, mas fuerte
	add hl,de			;3366
	ld a,(hl)			;3367
	ld (0264ah),a		;3368   ; guarda: borrador D, byte 0
	dec e			;336b
	ld a,e			;336c
	xor 0ffh		;336d   ; complemento de la distancia
	ld (02642h),a		;336f   ; guarda: borrador A, byte 1
	ld (02648h),a		;3372   ; guarda: borrador C, byte 1
	jp nz,alcance_del_empuje		;3375
	ld hl,02643h		;3378   ; HL -> borrador A, byte 2
	inc (hl)			;337b   ; uno mas: borrador A, byte 2
	ld hl,02649h		;337c   ; HL -> borrador C, byte 2
	inc (hl)			;337f   ; uno mas: borrador C, byte 2
alcance_del_empuje:
	ld hl,02642h		;3380   ; HL -> borrador A, byte 1
	sla (hl)		;3383   ; por dos: borrador A, byte 1
	inc hl			;3385
	rl (hl)		;3386   ; por dos, con el acarreo: borrador A, byte 2
	inc hl			;3388
	ld hl,(02642h)		;3389   ; lee: borrador A, byte 1
	ld de,(02648h)		;338c   ; lee: borrador C, byte 1
	add hl,de			;3390   ; por tres
	ld (02642h),hl		;3391   ; guarda: borrador A, byte 1
	ld hl,02643h		;3394   ; HL -> borrador A, byte 2
	ld a,(hl)			;3397   ; lee: borrador A, byte 2
	cp 080h		;3398   ; el signo, al acarreo: entrara por arriba
	ccf			;339a
	rr (hl)		;339b   ; entre dos, con signo: borrador A, byte 2
	dec hl			;339d
	rr (hl)		;339e   ; entre dos, con signo: borrador A, byte 1
	dec hl			;33a0
	rr (hl)		;33a1   ; entre dos, con signo: borrador A, byte 0
	dec hl			;33a3
	ld hl,(0c814h)		;33a4   ; el desvio de lado
	ld (02648h),hl		;33a7   ; guarda: borrador C, byte 1
	ld hl,02649h		;33aa   ; HL -> borrador C, byte 2
	ld a,(hl)			;33ad   ; lee: borrador C, byte 2
	cp 080h		;33ae   ; el signo, al acarreo: entrara por arriba
	ccf			;33b0
	rr (hl)		;33b1   ; entre dos, con signo: borrador C, byte 2
	dec hl			;33b3
	rr (hl)		;33b4   ; entre dos, con signo: borrador C, byte 1
	dec hl			;33b6
	rr (hl)		;33b7   ; entre dos, con signo: borrador C, byte 0
	dec hl			;33b9
	ld hl,(02648h)		;33ba   ; lee: borrador C, byte 1
	ld de,(0c814h)		;33bd   ; lee: de la nave 1 a la bola: desvio con el signo del campo, 1/256 de casilla
	add hl,de			;33c1   ; tambien por tres
	ld (02648h),hl		;33c2   ; guarda: borrador C, byte 1
	ld hl,02649h		;33c5   ; HL -> borrador C, byte 2
	ld a,(hl)			;33c8   ; lee: borrador C, byte 2
	cp 080h		;33c9   ; el signo, al acarreo: entrara por arriba
	ccf			;33cb
	rr (hl)		;33cc   ; entre dos, con signo: borrador C, byte 2
	dec hl			;33ce
	rr (hl)		;33cf   ; entre dos, con signo: borrador C, byte 1
	dec hl			;33d1
	rr (hl)		;33d2   ; entre dos, con signo: borrador C, byte 0
	dec hl			;33d4
	ld b,008h		;33d5   ; nueve vueltas: multiplica el desvio por el inverso, bit a bit
	and a			;33d7
	ld a,(0264ah)		;33d8   ; lee: borrador D, byte 0
	inc a			;33db
	ld (0264ah),a		;33dc   ; guarda: borrador D, byte 0
	jp nz,multiplica_un_bit		;33df
	scf			;33e2
multiplica_un_bit:
	jp nc,siguiente_bit		;33e3   ; el bit vale cero: no suma
	ld hl,02647h		;33e6   ; HL -> borrador C, byte 0
	and a			;33e9
	ld a,(02644h)		;33ea   ; lee: borrador B, byte 0
	adc a,(hl)			;33ed   ; mas, con el acarreo: borrador C, byte 0
	inc hl			;33ee
	ld (02644h),a		;33ef   ; guarda: borrador B, byte 0
	ld a,(02645h)		;33f2   ; lee: borrador B, byte 1
	adc a,(hl)			;33f5   ; mas, con el acarreo: borrador C, byte 1
	inc hl			;33f6
	ld (02645h),a		;33f7   ; guarda: borrador B, byte 1
	ld a,(02646h)		;33fa   ; lee: borrador B, byte 2
	adc a,(hl)			;33fd   ; mas, con el acarreo: borrador C, byte 2
	inc hl			;33fe
	ld (02646h),a		;33ff   ; guarda: borrador B, byte 2
siguiente_bit:
	ld hl,02649h		;3402   ; HL -> borrador C, byte 2
	ld a,(hl)			;3405   ; el desvio, a la mitad
	cp 080h		;3406   ; el signo, al acarreo: entrara por arriba
	ccf			;3408
	rr (hl)		;3409   ; entre dos, con signo: borrador C, byte 2
	dec hl			;340b
	rr (hl)		;340c   ; entre dos, con signo: borrador C, byte 1
	dec hl			;340e
	rr (hl)		;340f   ; entre dos, con signo: borrador C, byte 0
	dec hl			;3411
	ld a,(0264ah)		;3412   ; lee: borrador D, byte 0
	add a,a			;3415   ; el siguiente bit del inverso
	ld (0264ah),a		;3416   ; guarda: borrador D, byte 0
	dec b			;3419
	jp p,multiplica_un_bit		;341a
si_la_lleva:
	ld a,(0c70dh)		;341d   ; lee: la bola y la nave 1: 1 nada, 0 la lleva, FF la acaba de empujar
	or a			;3420
	jp nz,aplica_la_fuerza		;3421   ; no la lleva
	ld hl,00120h		;3424   ; el muelle: 1,125 casillas menos la distancia
	ld de,(0c810h)		;3427   ; lee: de la nave 1 a la bola: distancia por el eje mas largo, 1/256 de casilla
	sbc hl,de		;342b
	ld (02642h),hl		;342d   ; guarda: borrador A, byte 1
	ld hl,02643h		;3430   ; HL -> borrador A, byte 2
	ld a,(hl)			;3433   ; entre cuatro
	cp 080h		;3434   ; el signo, al acarreo: entrara por arriba
	ccf			;3436
	rr (hl)		;3437   ; entre dos, con signo: borrador A, byte 2
	dec hl			;3439
	rr (hl)		;343a   ; entre dos, con signo: borrador A, byte 1
	dec hl			;343c
	rr (hl)		;343d   ; entre dos, con signo: borrador A, byte 0
	dec hl			;343f
	ld hl,02643h		;3440   ; HL -> borrador A, byte 2
	ld a,(hl)			;3443   ; lee: borrador A, byte 2
	cp 080h		;3444   ; el signo, al acarreo: entrara por arriba
	ccf			;3446
	rr (hl)		;3447   ; entre dos, con signo: borrador A, byte 2
	dec hl			;3449
	rr (hl)		;344a   ; entre dos, con signo: borrador A, byte 1
	dec hl			;344c
	rr (hl)		;344d   ; entre dos, con signo: borrador A, byte 0
	dec hl			;344f
	ld a,(0c80fh)		;3450   ; lee: de la nave 1 a la bola: por que lado cae, 0 a 3
	ld b,a			;3453
	and a			;3454
	jp nz,muelle_de_costado		;3455   ; la bola no queda por el lado de Y=55
	ld hl,00000h		;3458   ; en ese lado, el muelle la centra delante
	ld de,(0c814h)		;345b   ; lee: de la nave 1 a la bola: desvio con el signo del campo, 1/256 de casilla
	sbc hl,de		;345f
	ld (02644h),hl		;3461   ; guarda: borrador B, byte 0
	ld hl,02644h		;3464   ; HL -> borrador B, byte 0
	sla (hl)		;3467   ; por dos: borrador B, byte 0
	inc hl			;3469
	rl (hl)		;346a   ; por dos, con el acarreo: borrador B, byte 1
	inc hl			;346c
	jp p,muelle_listo		;346d
	ld a,(02646h)		;3470   ; lee: borrador B, byte 2
	dec a			;3473
	ld (02646h),a		;3474   ; guarda: borrador B, byte 2
muelle_listo:
	jp aplica_la_fuerza		;3477
muelle_de_costado:
	ld hl,00180h		;347a   ; en los otros tres, tira de ella 1,5 casillas hacia un lado...
	ld de,(0c814h)		;347d   ; lee: de la nave 1 a la bola: desvio con el signo del campo, 1/256 de casilla
	sbc hl,de		;3481
	ld (02644h),hl		;3483   ; guarda: borrador B, byte 0
	ld hl,02644h		;3486   ; HL -> borrador B, byte 0
	sla (hl)		;3489   ; por dos: borrador B, byte 0
	inc hl			;348b
	rl (hl)		;348c   ; por dos, con el acarreo: borrador B, byte 1
	inc hl			;348e
	ld hl,02644h		;348f   ; HL -> borrador B, byte 0
	sla (hl)		;3492   ; por dos: borrador B, byte 0
	inc hl			;3494
	rl (hl)		;3495   ; por dos, con el acarreo: borrador B, byte 1
	inc hl			;3497
	ld hl,02644h		;3498   ; HL -> borrador B, byte 0
	sla (hl)		;349b   ; por dos: borrador B, byte 0
	inc hl			;349d
	rl (hl)		;349e   ; por dos, con el acarreo: borrador B, byte 1
	inc hl			;34a0
	ld hl,02644h		;34a1   ; HL -> borrador B, byte 0
	sla (hl)		;34a4   ; por dos: borrador B, byte 0
	inc hl			;34a6
	rl (hl)		;34a7   ; por dos, con el acarreo: borrador B, byte 1
	inc hl			;34a9
	ld hl,02644h		;34aa   ; HL -> borrador B, byte 0
	sla (hl)		;34ad   ; por 32, para que la lleve alrededor hasta quedar de cara a la porteria que ataca
	inc hl			;34af
	rl (hl)		;34b0   ; por dos, con el acarreo: borrador B, byte 1
	inc hl			;34b2
	ld a,b			;34b3
	and a			;34b4
	rra			;34b5
	jp nc,muelle_eje_y		;34b6
	ld hl,0c805h		;34b9   ; y descuenta lo que ya se mueven uno respecto al otro
	and a			;34bc
	ld a,(02644h)		;34bd   ; lee: borrador B, byte 0
	sbc a,(hl)			;34c0   ; menos, con el prestamo: velocidad Y de la bola, 1/65536
	ld (02644h),a		;34c1   ; guarda: borrador B, byte 0
	inc hl			;34c4
	ld a,(02645h)		;34c5   ; lee: borrador B, byte 1
	sbc a,(hl)			;34c8   ; menos, con el prestamo: velocidad Y de la bola, 1/256 de casilla
	ld (02645h),a		;34c9   ; guarda: borrador B, byte 1
	inc hl			;34cc
	ld a,(02646h)		;34cd   ; lee: borrador B, byte 2
	sbc a,(hl)			;34d0   ; menos, con el prestamo: velocidad Y de la bola, casillas
	ld (02646h),a		;34d1   ; guarda: borrador B, byte 2
	inc hl			;34d4
	ld hl,02644h		;34d5   ; HL -> borrador B, byte 0
	and a			;34d8
	ld a,(0c709h)		;34d9   ; lee: velocidad Y de la nave 1, 1/65536
	adc a,(hl)			;34dc   ; mas, con el acarreo: borrador B, byte 0
	inc hl			;34dd
	ld (02644h),a		;34de   ; guarda: borrador B, byte 0
	ld a,(0c70ah)		;34e1   ; lee: velocidad Y de la nave 1, 1/256 de casilla
	adc a,(hl)			;34e4   ; mas, con el acarreo: borrador B, byte 1
	inc hl			;34e5
	ld (02645h),a		;34e6   ; guarda: borrador B, byte 1
	ld a,(0c70bh)		;34e9   ; lee: velocidad Y de la nave 1, casillas
	adc a,(hl)			;34ec   ; mas, con el acarreo: borrador B, byte 2
	inc hl			;34ed
	ld (02646h),a		;34ee   ; guarda: borrador B, byte 2
	jp aplica_la_fuerza		;34f1
muelle_eje_y:
	ld a,(0c815h)		;34f4   ; lee: de la nave 1 a la bola: desvio con el signo del campo, casillas
	or a			;34f7
	jp p,muelle_eje_y_2		;34f8
	ld hl,(02645h)		;34fb   ; lee: borrador B, byte 1
	ld de,00060h		;34fe
	sbc hl,de		;3501
	ld (02645h),hl		;3503   ; guarda: borrador B, byte 1
muelle_eje_y_2:
	ld hl,0c802h		;3506   ; HL -> velocidad X de la bola, 1/65536
	and a			;3509
	ld a,(02644h)		;350a   ; lee: borrador B, byte 0
	sbc a,(hl)			;350d   ; menos, con el prestamo: velocidad X de la bola, 1/65536
	ld (02644h),a		;350e   ; guarda: borrador B, byte 0
	inc hl			;3511
	ld a,(02645h)		;3512   ; lee: borrador B, byte 1
	sbc a,(hl)			;3515   ; menos, con el prestamo: velocidad X de la bola, 1/256 de casilla
	ld (02645h),a		;3516   ; guarda: borrador B, byte 1
	inc hl			;3519
	ld a,(02646h)		;351a   ; lee: borrador B, byte 2
	sbc a,(hl)			;351d   ; menos, con el prestamo: velocidad X de la bola, casillas
	ld (02646h),a		;351e   ; guarda: borrador B, byte 2
	inc hl			;3521
	ld hl,02644h		;3522   ; HL -> borrador B, byte 0
	and a			;3525
	ld a,(0c706h)		;3526   ; lee: velocidad X de la nave 1, 1/65536
	adc a,(hl)			;3529   ; mas, con el acarreo: borrador B, byte 0
	inc hl			;352a
	ld (02644h),a		;352b   ; guarda: borrador B, byte 0
	ld a,(0c707h)		;352e   ; lee: velocidad X de la nave 1, 1/256 de casilla
	adc a,(hl)			;3531   ; mas, con el acarreo: borrador B, byte 1
	inc hl			;3532
	ld (02645h),a		;3533   ; guarda: borrador B, byte 1
	ld a,(0c708h)		;3536   ; lee: velocidad X de la nave 1, casillas
	adc a,(hl)			;3539   ; mas, con el acarreo: borrador B, byte 2
	inc hl			;353a
	ld (02646h),a		;353b   ; guarda: borrador B, byte 2
aplica_la_fuerza:
	ld a,(0c80fh)		;353e   ; lee: de la nave 1 a la bola: por que lado cae, 0 a 3
	rra			;3541
	rra			;3542
	ld b,a			;3543
	jp nc,fuerza_a_la_mitad		;3544
	ld hl,02641h		;3547   ; por este lado, al reves
	and a			;354a
	ld a,000h		;354b
	sbc a,(hl)			;354d   ; menos, con el prestamo: borrador A, byte 0
	ld (hl),a			;354e   ; guarda: borrador A, byte 0
	inc hl			;354f
	ld a,000h		;3550
	sbc a,(hl)			;3552   ; menos, con el prestamo: borrador A, byte 1
	ld (hl),a			;3553   ; guarda: borrador A, byte 1
	inc hl			;3554
	ld a,000h		;3555
	sbc a,(hl)			;3557   ; menos, con el prestamo: borrador A, byte 2
	ld (hl),a			;3558   ; guarda: borrador A, byte 2
	inc hl			;3559
fuerza_a_la_mitad:
	ld hl,02643h		;355a   ; HL -> borrador A, byte 2
	ld a,(hl)			;355d   ; lee: borrador A, byte 2
	cp 080h		;355e   ; el signo, al acarreo: entrara por arriba
	ccf			;3560
	rr (hl)		;3561   ; entre dos, con signo: borrador A, byte 2
	dec hl			;3563
	rr (hl)		;3564   ; entre dos, con signo: borrador A, byte 1
	dec hl			;3566
	rr (hl)		;3567   ; entre dos, con signo: borrador A, byte 0
	dec hl			;3569
	ld hl,02646h		;356a   ; HL -> borrador B, byte 2
	ld a,(hl)			;356d   ; lee: borrador B, byte 2
	cp 080h		;356e   ; el signo, al acarreo: entrara por arriba
	ccf			;3570
	rr (hl)		;3571   ; entre dos, con signo: borrador B, byte 2
	dec hl			;3573
	rr (hl)		;3574   ; entre dos, con signo: borrador B, byte 1
	dec hl			;3576
	rr (hl)		;3577   ; entre dos, con signo: borrador B, byte 0
	dec hl			;3579
	ld a,b			;357a
	and a			;357b
	jp p,fuerza_por_el_eje_y		;357c   ; en que eje va cada cosa
	ld hl,02641h		;357f   ; HL -> borrador A, byte 0
	and a			;3582
	ld a,(0c802h)		;3583   ; lee: velocidad X de la bola, 1/65536
	adc a,(hl)			;3586   ; mas, con el acarreo: borrador A, byte 0
	inc hl			;3587
	ld (0c802h),a		;3588   ; guarda: velocidad X de la bola, 1/65536
	ld a,(0c803h)		;358b   ; lee: velocidad X de la bola, 1/256 de casilla
	adc a,(hl)			;358e   ; mas, con el acarreo: borrador A, byte 1
	inc hl			;358f
	ld (0c803h),a		;3590   ; guarda: velocidad X de la bola, 1/256 de casilla
	ld a,(0c804h)		;3593   ; lee: velocidad X de la bola, casillas
	adc a,(hl)			;3596   ; mas, con el acarreo: borrador A, byte 2
	inc hl			;3597
	ld (0c804h),a		;3598   ; guarda: velocidad X de la bola, casillas
	ld hl,02644h		;359b   ; HL -> borrador B, byte 0
	and a			;359e
	ld a,(0c805h)		;359f   ; lee: velocidad Y de la bola, 1/65536
	adc a,(hl)			;35a2   ; mas, con el acarreo: borrador B, byte 0
	inc hl			;35a3
	ld (0c805h),a		;35a4   ; guarda: velocidad Y de la bola, 1/65536
	ld a,(0c806h)		;35a7   ; lee: velocidad Y de la bola, 1/256 de casilla
	adc a,(hl)			;35aa   ; mas, con el acarreo: borrador B, byte 1
	inc hl			;35ab
	ld (0c806h),a		;35ac   ; guarda: velocidad Y de la bola, 1/256 de casilla
	ld a,(0c807h)		;35af   ; lee: velocidad Y de la bola, casillas
	adc a,(hl)			;35b2   ; mas, con el acarreo: borrador B, byte 2
	inc hl			;35b3
	ld (0c807h),a		;35b4   ; guarda: velocidad Y de la bola, casillas
	jp y_un_cuarto_mas		;35b7
fuerza_por_el_eje_y:
	ld hl,02641h		;35ba   ; HL -> borrador A, byte 0
	and a			;35bd
	ld a,(0c805h)		;35be   ; lee: velocidad Y de la bola, 1/65536
	adc a,(hl)			;35c1   ; mas, con el acarreo: borrador A, byte 0
	inc hl			;35c2
	ld (0c805h),a		;35c3   ; guarda: velocidad Y de la bola, 1/65536
	ld a,(0c806h)		;35c6   ; lee: velocidad Y de la bola, 1/256 de casilla
	adc a,(hl)			;35c9   ; mas, con el acarreo: borrador A, byte 1
	inc hl			;35ca
	ld (0c806h),a		;35cb   ; guarda: velocidad Y de la bola, 1/256 de casilla
	ld a,(0c807h)		;35ce   ; lee: velocidad Y de la bola, casillas
	adc a,(hl)			;35d1   ; mas, con el acarreo: borrador A, byte 2
	inc hl			;35d2
	ld (0c807h),a		;35d3   ; guarda: velocidad Y de la bola, casillas
	ld hl,02644h		;35d6   ; HL -> borrador B, byte 0
	and a			;35d9
	ld a,(0c802h)		;35da   ; lee: velocidad X de la bola, 1/65536
	adc a,(hl)			;35dd   ; mas, con el acarreo: borrador B, byte 0
	inc hl			;35de
	ld (0c802h),a		;35df   ; guarda: velocidad X de la bola, 1/65536
	ld a,(0c803h)		;35e2   ; lee: velocidad X de la bola, 1/256 de casilla
	adc a,(hl)			;35e5   ; mas, con el acarreo: borrador B, byte 1
	inc hl			;35e6
	ld (0c803h),a		;35e7   ; guarda: velocidad X de la bola, 1/256 de casilla
	ld a,(0c804h)		;35ea   ; lee: velocidad X de la bola, casillas
	adc a,(hl)			;35ed   ; mas, con el acarreo: borrador B, byte 2
	inc hl			;35ee
	ld (0c804h),a		;35ef   ; guarda: velocidad X de la bola, casillas
y_un_cuarto_mas:
	ld hl,02643h		;35f2   ; HL -> borrador A, byte 2
	ld a,(hl)			;35f5   ; lee: borrador A, byte 2
	cp 080h		;35f6   ; el signo, al acarreo: entrara por arriba
	ccf			;35f8
	rr (hl)		;35f9   ; entre dos, con signo: borrador A, byte 2
	dec hl			;35fb
	rr (hl)		;35fc   ; entre dos, con signo: borrador A, byte 1
	dec hl			;35fe
	rr (hl)		;35ff   ; entre dos, con signo: borrador A, byte 0
	dec hl			;3601
	ld hl,02646h		;3602   ; HL -> borrador B, byte 2
	ld a,(hl)			;3605   ; lee: borrador B, byte 2
	cp 080h		;3606   ; el signo, al acarreo: entrara por arriba
	ccf			;3608
	rr (hl)		;3609   ; entre dos, con signo: borrador B, byte 2
	dec hl			;360b
	rr (hl)		;360c   ; entre dos, con signo: borrador B, byte 1
	dec hl			;360e
	rr (hl)		;360f   ; entre dos, con signo: borrador B, byte 0
	dec hl			;3611
	ld a,b			;3612
	and a			;3613
	jp p,reculada_por_el_eje_y		;3614
	ld hl,02641h		;3617   ; HL -> borrador A, byte 0
	and a			;361a
	ld a,(0c802h)		;361b   ; lee: velocidad X de la bola, 1/65536
	adc a,(hl)			;361e   ; mas, con el acarreo: borrador A, byte 0
	inc hl			;361f
	ld (0c802h),a		;3620   ; guarda: velocidad X de la bola, 1/65536
	ld a,(0c803h)		;3623   ; lee: velocidad X de la bola, 1/256 de casilla
	adc a,(hl)			;3626   ; mas, con el acarreo: borrador A, byte 1
	inc hl			;3627
	ld (0c803h),a		;3628   ; guarda: velocidad X de la bola, 1/256 de casilla
	ld a,(0c804h)		;362b   ; lee: velocidad X de la bola, casillas
	adc a,(hl)			;362e   ; mas, con el acarreo: borrador A, byte 2
	inc hl			;362f
	ld (0c804h),a		;3630   ; guarda: velocidad X de la bola, casillas
	ld hl,02644h		;3633   ; HL -> borrador B, byte 0
	and a			;3636
	ld a,(0c805h)		;3637   ; lee: velocidad Y de la bola, 1/65536
	adc a,(hl)			;363a   ; mas, con el acarreo: borrador B, byte 0
	inc hl			;363b
	ld (0c805h),a		;363c   ; guarda: velocidad Y de la bola, 1/65536
	ld a,(0c806h)		;363f   ; lee: velocidad Y de la bola, 1/256 de casilla
	adc a,(hl)			;3642   ; mas, con el acarreo: borrador B, byte 1
	inc hl			;3643
	ld (0c806h),a		;3644   ; guarda: velocidad Y de la bola, 1/256 de casilla
	ld a,(0c807h)		;3647   ; lee: velocidad Y de la bola, casillas
	adc a,(hl)			;364a   ; mas, con el acarreo: borrador B, byte 2
	inc hl			;364b
	ld (0c807h),a		;364c   ; guarda: velocidad Y de la bola, casillas
	ld hl,02641h		;364f   ; HL -> borrador A, byte 0
	and a			;3652   ; la nave recula con un tercio de lo que se lleva la bola
	ld a,(0c706h)		;3653   ; lee: velocidad X de la nave 1, 1/65536
	sbc a,(hl)			;3656   ; menos, con el prestamo: borrador A, byte 0
	ld (0c706h),a		;3657   ; guarda: velocidad X de la nave 1, 1/65536
	inc hl			;365a
	ld a,(0c707h)		;365b   ; lee: velocidad X de la nave 1, 1/256 de casilla
	sbc a,(hl)			;365e   ; menos, con el prestamo: borrador A, byte 1
	ld (0c707h),a		;365f   ; guarda: velocidad X de la nave 1, 1/256 de casilla
	inc hl			;3662
	ld a,(0c708h)		;3663   ; lee: velocidad X de la nave 1, casillas
	sbc a,(hl)			;3666   ; menos, con el prestamo: borrador A, byte 2
	ld (0c708h),a		;3667   ; guarda: velocidad X de la nave 1, casillas
	inc hl			;366a
	ld hl,02644h		;366b   ; HL -> borrador B, byte 0
	and a			;366e
	ld a,(0c709h)		;366f   ; lee: velocidad Y de la nave 1, 1/65536
	sbc a,(hl)			;3672   ; menos, con el prestamo: borrador B, byte 0
	ld (0c709h),a		;3673   ; guarda: velocidad Y de la nave 1, 1/65536
	inc hl			;3676
	ld a,(0c70ah)		;3677   ; lee: velocidad Y de la nave 1, 1/256 de casilla
	sbc a,(hl)			;367a   ; menos, con el prestamo: borrador B, byte 1
	ld (0c70ah),a		;367b   ; guarda: velocidad Y de la nave 1, 1/256 de casilla
	inc hl			;367e
	ld a,(0c70bh)		;367f   ; lee: velocidad Y de la nave 1, casillas
	sbc a,(hl)			;3682   ; menos, con el prestamo: borrador B, byte 2
	ld (0c70bh),a		;3683   ; guarda: velocidad Y de la nave 1, casillas
	inc hl			;3686
	jp fuerza_sobre_la_bola_2		;3687
reculada_por_el_eje_y:
	ld hl,02641h		;368a   ; HL -> borrador A, byte 0
	and a			;368d
	ld a,(0c805h)		;368e   ; lee: velocidad Y de la bola, 1/65536
	adc a,(hl)			;3691   ; mas, con el acarreo: borrador A, byte 0
	inc hl			;3692
	ld (0c805h),a		;3693   ; guarda: velocidad Y de la bola, 1/65536
	ld a,(0c806h)		;3696   ; lee: velocidad Y de la bola, 1/256 de casilla
	adc a,(hl)			;3699   ; mas, con el acarreo: borrador A, byte 1
	inc hl			;369a
	ld (0c806h),a		;369b   ; guarda: velocidad Y de la bola, 1/256 de casilla
	ld a,(0c807h)		;369e   ; lee: velocidad Y de la bola, casillas
	adc a,(hl)			;36a1   ; mas, con el acarreo: borrador A, byte 2
	inc hl			;36a2
	ld (0c807h),a		;36a3   ; guarda: velocidad Y de la bola, casillas
	ld hl,02644h		;36a6   ; HL -> borrador B, byte 0
	and a			;36a9
	ld a,(0c802h)		;36aa   ; lee: velocidad X de la bola, 1/65536
	adc a,(hl)			;36ad   ; mas, con el acarreo: borrador B, byte 0
	inc hl			;36ae
	ld (0c802h),a		;36af   ; guarda: velocidad X de la bola, 1/65536
	ld a,(0c803h)		;36b2   ; lee: velocidad X de la bola, 1/256 de casilla
	adc a,(hl)			;36b5   ; mas, con el acarreo: borrador B, byte 1
	inc hl			;36b6
	ld (0c803h),a		;36b7   ; guarda: velocidad X de la bola, 1/256 de casilla
	ld a,(0c804h)		;36ba   ; lee: velocidad X de la bola, casillas
	adc a,(hl)			;36bd   ; mas, con el acarreo: borrador B, byte 2
	inc hl			;36be
L_36BF:
	ld (0c804h),a		;36bf   ; guarda: velocidad X de la bola, casillas
	ld hl,02641h		;36c2   ; HL -> borrador A, byte 0
	and a			;36c5
	ld a,(0c709h)		;36c6   ; lee: velocidad Y de la nave 1, 1/65536
	sbc a,(hl)			;36c9   ; menos, con el prestamo: borrador A, byte 0
	ld (0c709h),a		;36ca   ; guarda: velocidad Y de la nave 1, 1/65536
	inc hl			;36cd
	ld a,(0c70ah)		;36ce   ; lee: velocidad Y de la nave 1, 1/256 de casilla
	sbc a,(hl)			;36d1   ; menos, con el prestamo: borrador A, byte 1
	ld (0c70ah),a		;36d2   ; guarda: velocidad Y de la nave 1, 1/256 de casilla
	inc hl			;36d5
	ld a,(0c70bh)		;36d6   ; lee: velocidad Y de la nave 1, casillas
	sbc a,(hl)			;36d9   ; menos, con el prestamo: borrador A, byte 2
	ld (0c70bh),a		;36da   ; guarda: velocidad Y de la nave 1, casillas
	inc hl			;36dd
	ld hl,02644h		;36de   ; HL -> borrador B, byte 0
	and a			;36e1
	ld a,(0c706h)		;36e2   ; lee: velocidad X de la nave 1, 1/65536
	sbc a,(hl)			;36e5   ; menos, con el prestamo: borrador B, byte 0
	ld (0c706h),a		;36e6   ; guarda: velocidad X de la nave 1, 1/65536
	inc hl			;36e9
	ld a,(0c707h)		;36ea   ; lee: velocidad X de la nave 1, 1/256 de casilla
	sbc a,(hl)			;36ed   ; menos, con el prestamo: borrador B, byte 1
	ld (0c707h),a		;36ee   ; guarda: velocidad X de la nave 1, 1/256 de casilla
	inc hl			;36f1
	ld a,(0c708h)		;36f2   ; lee: velocidad X de la nave 1, casillas
	sbc a,(hl)			;36f5   ; menos, con el prestamo: borrador B, byte 2
	ld (0c708h),a		;36f6   ; guarda: velocidad X de la nave 1, casillas
	inc hl			;36f9
fuerza_sobre_la_bola_2:		; Lo mismo con la nave 2. El muelle de costado la lleva a encarar la porteria de Y=0
	ld a,(0c78bh)		;36fa   ; lee: la bola y la nave 2: 1 nada, 0 la lleva, FF la acaba de empujar
	dec a			;36fd
	jp p,rozamiento		;36fe
	xor a			;3701
	ld (02641h),a		;3702   ; guarda: borrador A, byte 0
	ld (02646h),a		;3705   ; guarda: borrador B, byte 2
	ld a,(0c78bh)		;3708   ; lee: la bola y la nave 2: 1 nada, 0 la lleva, FF la acaba de empujar
	cp 0ffh		;370b
	jp nz,si_la_lleva_2		;370d
	xor a			;3710
	ld (02644h),a		;3711   ; guarda: borrador B, byte 0
	ld (02645h),a		;3714   ; guarda: borrador B, byte 1
	ld (02643h),a		;3717   ; guarda: borrador A, byte 2
	ld (02647h),a		;371a   ; guarda: borrador C, byte 0
	ld (02649h),a		;371d   ; guarda: borrador C, byte 2
	ld a,(0c817h)		;3720   ; lee: de la bola a la nave 2: distancia por el eje mas largo, 1/256 de casilla
	ld e,a			;3723
	ld d,000h		;3724
	ld hl,06352h		;3726
	add hl,de			;3729
	ld a,(hl)			;372a
	ld (0264ah),a		;372b   ; guarda: borrador D, byte 0
	dec e			;372e
	ld a,e			;372f
	xor 0ffh		;3730
	ld (02642h),a		;3732   ; guarda: borrador A, byte 1
	ld (02648h),a		;3735   ; guarda: borrador C, byte 1
	jp nz,alcance_del_empuje_2		;3738
	ld hl,02643h		;373b   ; HL -> borrador A, byte 2
	inc (hl)			;373e   ; uno mas: borrador A, byte 2
	ld hl,02649h		;373f   ; HL -> borrador C, byte 2
	inc (hl)			;3742   ; uno mas: borrador C, byte 2
alcance_del_empuje_2:
	ld hl,02642h		;3743   ; HL -> borrador A, byte 1
	sla (hl)		;3746   ; por dos: borrador A, byte 1
	inc hl			;3748
	rl (hl)		;3749   ; por dos, con el acarreo: borrador A, byte 2
	inc hl			;374b
	ld hl,(02642h)		;374c   ; lee: borrador A, byte 1
	ld de,(02648h)		;374f   ; lee: borrador C, byte 1
	add hl,de			;3753
	ld (02642h),hl		;3754   ; guarda: borrador A, byte 1
	ld hl,02643h		;3757   ; HL -> borrador A, byte 2
	ld a,(hl)			;375a   ; lee: borrador A, byte 2
	cp 080h		;375b   ; el signo, al acarreo: entrara por arriba
	ccf			;375d
	rr (hl)		;375e   ; entre dos, con signo: borrador A, byte 2
	dec hl			;3760
	rr (hl)		;3761   ; entre dos, con signo: borrador A, byte 1
	dec hl			;3763
	rr (hl)		;3764   ; entre dos, con signo: borrador A, byte 0
	dec hl			;3766
	ld hl,(0c81bh)		;3767   ; lee: de la bola a la nave 2: desvio con el signo del campo, 1/256 de casilla
	ld (02648h),hl		;376a   ; guarda: borrador C, byte 1
	ld hl,02649h		;376d   ; HL -> borrador C, byte 2
	ld a,(hl)			;3770   ; lee: borrador C, byte 2
	cp 080h		;3771   ; el signo, al acarreo: entrara por arriba
	ccf			;3773
	rr (hl)		;3774   ; entre dos, con signo: borrador C, byte 2
	dec hl			;3776
	rr (hl)		;3777   ; entre dos, con signo: borrador C, byte 1
	dec hl			;3779
	rr (hl)		;377a   ; entre dos, con signo: borrador C, byte 0
	dec hl			;377c
	ld hl,(02648h)		;377d   ; lee: borrador C, byte 1
	ld de,(0c81bh)		;3780   ; lee: de la bola a la nave 2: desvio con el signo del campo, 1/256 de casilla
	add hl,de			;3784
	ld (02648h),hl		;3785   ; guarda: borrador C, byte 1
	ld hl,02649h		;3788   ; HL -> borrador C, byte 2
	ld a,(hl)			;378b   ; lee: borrador C, byte 2
	cp 080h		;378c   ; el signo, al acarreo: entrara por arriba
	ccf			;378e
	rr (hl)		;378f   ; entre dos, con signo: borrador C, byte 2
	dec hl			;3791
	rr (hl)		;3792   ; entre dos, con signo: borrador C, byte 1
	dec hl			;3794
	rr (hl)		;3795   ; entre dos, con signo: borrador C, byte 0
	dec hl			;3797
	ld b,008h		;3798
	and a			;379a
	ld a,(0264ah)		;379b   ; lee: borrador D, byte 0
	inc a			;379e
	ld (0264ah),a		;379f   ; guarda: borrador D, byte 0
	jp nz,multiplica_un_bit_2		;37a2
	scf			;37a5
multiplica_un_bit_2:
	jp nc,siguiente_bit_2		;37a6
	ld hl,02647h		;37a9   ; HL -> borrador C, byte 0
	and a			;37ac
	ld a,(02644h)		;37ad   ; lee: borrador B, byte 0
	adc a,(hl)			;37b0   ; mas, con el acarreo: borrador C, byte 0
	inc hl			;37b1
	ld (02644h),a		;37b2   ; guarda: borrador B, byte 0
	ld a,(02645h)		;37b5   ; lee: borrador B, byte 1
	adc a,(hl)			;37b8   ; mas, con el acarreo: borrador C, byte 1
	inc hl			;37b9
	ld (02645h),a		;37ba   ; guarda: borrador B, byte 1
	ld a,(02646h)		;37bd   ; lee: borrador B, byte 2
	adc a,(hl)			;37c0   ; mas, con el acarreo: borrador C, byte 2
	inc hl			;37c1
	ld (02646h),a		;37c2   ; guarda: borrador B, byte 2
siguiente_bit_2:
	ld hl,02649h		;37c5   ; HL -> borrador C, byte 2
	ld a,(hl)			;37c8   ; lee: borrador C, byte 2
	cp 080h		;37c9   ; el signo, al acarreo: entrara por arriba
	ccf			;37cb
	rr (hl)		;37cc   ; entre dos, con signo: borrador C, byte 2
	dec hl			;37ce
	rr (hl)		;37cf   ; entre dos, con signo: borrador C, byte 1
	dec hl			;37d1
	rr (hl)		;37d2   ; entre dos, con signo: borrador C, byte 0
	dec hl			;37d4
	ld a,(0264ah)		;37d5   ; lee: borrador D, byte 0
	add a,a			;37d8
	ld (0264ah),a		;37d9   ; guarda: borrador D, byte 0
	dec b			;37dc
	jp p,multiplica_un_bit_2		;37dd
si_la_lleva_2:
	ld a,(0c78bh)		;37e0   ; lee: la bola y la nave 2: 1 nada, 0 la lleva, FF la acaba de empujar
	or a			;37e3
	jp nz,aplica_la_fuerza_2		;37e4
	ld hl,00120h		;37e7   ; HL -> se permite la pausa (distinto de 0 en el partido)
	ld de,(0c817h)		;37ea   ; lee: de la bola a la nave 2: distancia por el eje mas largo, 1/256 de casilla
	sbc hl,de		;37ee
	ld (02642h),hl		;37f0   ; guarda: borrador A, byte 1
	ld hl,02643h		;37f3   ; HL -> borrador A, byte 2
	ld a,(hl)			;37f6   ; lee: borrador A, byte 2
	cp 080h		;37f7   ; el signo, al acarreo: entrara por arriba
	ccf			;37f9
	rr (hl)		;37fa   ; entre dos, con signo: borrador A, byte 2
	dec hl			;37fc
	rr (hl)		;37fd   ; entre dos, con signo: borrador A, byte 1
	dec hl			;37ff
	rr (hl)		;3800   ; entre dos, con signo: borrador A, byte 0
	dec hl			;3802
	ld hl,02643h		;3803   ; HL -> borrador A, byte 2
	ld a,(hl)			;3806   ; lee: borrador A, byte 2
	cp 080h		;3807   ; el signo, al acarreo: entrara por arriba
	ccf			;3809
	rr (hl)		;380a   ; entre dos, con signo: borrador A, byte 2
	dec hl			;380c
	rr (hl)		;380d   ; entre dos, con signo: borrador A, byte 1
	dec hl			;380f
	rr (hl)		;3810   ; entre dos, con signo: borrador A, byte 0
	dec hl			;3812
	ld a,(0c816h)		;3813   ; lee: de la bola a la nave 2: por que lado cae, 0 a 3
	ld b,a			;3816
	and a			;3817
	jp nz,muelle_de_costado_2		;3818
	ld hl,00000h		;381b
	ld de,(0c81bh)		;381e   ; lee: de la bola a la nave 2: desvio con el signo del campo, 1/256 de casilla
	sbc hl,de		;3822
	ld (02644h),hl		;3824   ; guarda: borrador B, byte 0
	ld hl,02644h		;3827   ; HL -> borrador B, byte 0
	sla (hl)		;382a   ; por dos: borrador B, byte 0
	inc hl			;382c
	rl (hl)		;382d   ; por dos, con el acarreo: borrador B, byte 1
	inc hl			;382f
	jp p,muelle_listo_2		;3830
	ld a,(02646h)		;3833   ; lee: borrador B, byte 2
	dec a			;3836
	ld (02646h),a		;3837   ; guarda: borrador B, byte 2
muelle_listo_2:
	jp aplica_la_fuerza_2		;383a
muelle_de_costado_2:
	ld hl,00180h		;383d   ; HL -> canal A: periodo (en el droide, poste de la derecha)
	ld de,(0c81bh)		;3840   ; lee: de la bola a la nave 2: desvio con el signo del campo, 1/256 de casilla
	sbc hl,de		;3844
	ld (02644h),hl		;3846   ; guarda: borrador B, byte 0
	ld hl,02644h		;3849   ; HL -> borrador B, byte 0
	sla (hl)		;384c   ; por dos: borrador B, byte 0
	inc hl			;384e
	rl (hl)		;384f   ; por dos, con el acarreo: borrador B, byte 1
	inc hl			;3851
	ld hl,02644h		;3852   ; HL -> borrador B, byte 0
	sla (hl)		;3855   ; por dos: borrador B, byte 0
	inc hl			;3857
	rl (hl)		;3858   ; por dos, con el acarreo: borrador B, byte 1
	inc hl			;385a
	ld hl,02644h		;385b   ; HL -> borrador B, byte 0
	sla (hl)		;385e   ; por dos: borrador B, byte 0
	inc hl			;3860
	rl (hl)		;3861   ; por dos, con el acarreo: borrador B, byte 1
	inc hl			;3863
	ld hl,02644h		;3864   ; HL -> borrador B, byte 0
	sla (hl)		;3867   ; por dos: borrador B, byte 0
	inc hl			;3869
	rl (hl)		;386a   ; por dos, con el acarreo: borrador B, byte 1
	inc hl			;386c
	ld hl,02644h		;386d   ; HL -> borrador B, byte 0
	sla (hl)		;3870   ; por dos: borrador B, byte 0
	inc hl			;3872
	rl (hl)		;3873   ; por dos, con el acarreo: borrador B, byte 1
	inc hl			;3875
	ld a,b			;3876
	and a			;3877
	rra			;3878
	jp nc,muelle_eje_y_3		;3879
	ld hl,0c787h		;387c   ; HL -> velocidad Y de la nave 2, 1/65536
	and a			;387f
	ld a,(02644h)		;3880   ; lee: borrador B, byte 0
	sbc a,(hl)			;3883   ; menos, con el prestamo: velocidad Y de la nave 2, 1/65536
	ld (02644h),a		;3884   ; guarda: borrador B, byte 0
	inc hl			;3887
	ld a,(02645h)		;3888   ; lee: borrador B, byte 1
	sbc a,(hl)			;388b   ; menos, con el prestamo: velocidad Y de la nave 2, 1/256 de casilla
	ld (02645h),a		;388c   ; guarda: borrador B, byte 1
	inc hl			;388f
	ld a,(02646h)		;3890   ; lee: borrador B, byte 2
	sbc a,(hl)			;3893   ; menos, con el prestamo: velocidad Y de la nave 2, casillas
	ld (02646h),a		;3894   ; guarda: borrador B, byte 2
	inc hl			;3897
	ld hl,02644h		;3898   ; HL -> borrador B, byte 0
	and a			;389b
	ld a,(0c805h)		;389c   ; lee: velocidad Y de la bola, 1/65536
	adc a,(hl)			;389f   ; mas, con el acarreo: borrador B, byte 0
	inc hl			;38a0
	ld (02644h),a		;38a1   ; guarda: borrador B, byte 0
	ld a,(0c806h)		;38a4   ; lee: velocidad Y de la bola, 1/256 de casilla
	adc a,(hl)			;38a7   ; mas, con el acarreo: borrador B, byte 1
	inc hl			;38a8
	ld (02645h),a		;38a9   ; guarda: borrador B, byte 1
	ld a,(0c807h)		;38ac   ; lee: velocidad Y de la bola, casillas
	adc a,(hl)			;38af   ; mas, con el acarreo: borrador B, byte 2
	inc hl			;38b0
	ld (02646h),a		;38b1   ; guarda: borrador B, byte 2
	jp aplica_la_fuerza_2		;38b4
muelle_eje_y_3:
	ld a,(0c81ch)		;38b7   ; lee: de la bola a la nave 2: desvio con el signo del campo, casillas
	or a			;38ba
	jp p,muelle_eje_y_4		;38bb
	ld hl,(02645h)		;38be   ; lee: borrador B, byte 1
	ld de,00060h		;38c1
	sbc hl,de		;38c4
	ld (02645h),hl		;38c6   ; guarda: borrador B, byte 1
muelle_eje_y_4:
	ld hl,0c784h		;38c9   ; HL -> velocidad X de la nave 2, 1/65536
	and a			;38cc
	ld a,(02644h)		;38cd   ; lee: borrador B, byte 0
	sbc a,(hl)			;38d0   ; menos, con el prestamo: velocidad X de la nave 2, 1/65536
	ld (02644h),a		;38d1   ; guarda: borrador B, byte 0
	inc hl			;38d4
	ld a,(02645h)		;38d5   ; lee: borrador B, byte 1
	sbc a,(hl)			;38d8   ; menos, con el prestamo: velocidad X de la nave 2, 1/256 de casilla
	ld (02645h),a		;38d9   ; guarda: borrador B, byte 1
	inc hl			;38dc
	ld a,(02646h)		;38dd   ; lee: borrador B, byte 2
	sbc a,(hl)			;38e0   ; menos, con el prestamo: velocidad X de la nave 2, casillas
	ld (02646h),a		;38e1   ; guarda: borrador B, byte 2
	inc hl			;38e4
	ld hl,02644h		;38e5   ; HL -> borrador B, byte 0
	and a			;38e8
	ld a,(0c802h)		;38e9   ; lee: velocidad X de la bola, 1/65536
	adc a,(hl)			;38ec   ; mas, con el acarreo: borrador B, byte 0
	inc hl			;38ed
	ld (02644h),a		;38ee   ; guarda: borrador B, byte 0
	ld a,(0c803h)		;38f1   ; lee: velocidad X de la bola, 1/256 de casilla
	adc a,(hl)			;38f4   ; mas, con el acarreo: borrador B, byte 1
	inc hl			;38f5
	ld (02645h),a		;38f6   ; guarda: borrador B, byte 1
	ld a,(0c804h)		;38f9   ; lee: velocidad X de la bola, casillas
	adc a,(hl)			;38fc   ; mas, con el acarreo: borrador B, byte 2
	inc hl			;38fd
	ld (02646h),a		;38fe   ; guarda: borrador B, byte 2
aplica_la_fuerza_2:
	ld a,(0c816h)		;3901   ; lee: de la bola a la nave 2: por que lado cae, 0 a 3
	rra			;3904
	rra			;3905
	ld b,a			;3906
	jp nc,fuerza_a_la_mitad_2		;3907
	ld hl,02641h		;390a   ; HL -> borrador A, byte 0
	and a			;390d
	ld a,000h		;390e
	sbc a,(hl)			;3910   ; menos, con el prestamo: borrador A, byte 0
	ld (hl),a			;3911   ; guarda: borrador A, byte 0
	inc hl			;3912
	ld a,000h		;3913
	sbc a,(hl)			;3915   ; menos, con el prestamo: borrador A, byte 1
	ld (hl),a			;3916   ; guarda: borrador A, byte 1
	inc hl			;3917
	ld a,000h		;3918
	sbc a,(hl)			;391a   ; menos, con el prestamo: borrador A, byte 2
	ld (hl),a			;391b   ; guarda: borrador A, byte 2
	inc hl			;391c
fuerza_a_la_mitad_2:
	ld hl,02643h		;391d   ; HL -> borrador A, byte 2
	ld a,(hl)			;3920   ; lee: borrador A, byte 2
	cp 080h		;3921   ; el signo, al acarreo: entrara por arriba
	ccf			;3923
	rr (hl)		;3924   ; entre dos, con signo: borrador A, byte 2
	dec hl			;3926
	rr (hl)		;3927   ; entre dos, con signo: borrador A, byte 1
	dec hl			;3929
	rr (hl)		;392a   ; entre dos, con signo: borrador A, byte 0
	dec hl			;392c
	ld hl,02646h		;392d   ; HL -> borrador B, byte 2
	ld a,(hl)			;3930   ; lee: borrador B, byte 2
	cp 080h		;3931   ; el signo, al acarreo: entrara por arriba
	ccf			;3933
	rr (hl)		;3934   ; entre dos, con signo: borrador B, byte 2
	dec hl			;3936
	rr (hl)		;3937   ; entre dos, con signo: borrador B, byte 1
	dec hl			;3939
	rr (hl)		;393a   ; entre dos, con signo: borrador B, byte 0
	dec hl			;393c
	ld a,b			;393d
	and a			;393e
	jp p,fuerza_por_el_eje_y_2		;393f
	ld hl,02641h		;3942   ; HL -> borrador A, byte 0
	and a			;3945
	ld a,(0c802h)		;3946   ; lee: velocidad X de la bola, 1/65536
	sbc a,(hl)			;3949   ; menos, con el prestamo: borrador A, byte 0
	ld (0c802h),a		;394a   ; guarda: velocidad X de la bola, 1/65536
	inc hl			;394d
	ld a,(0c803h)		;394e   ; lee: velocidad X de la bola, 1/256 de casilla
	sbc a,(hl)			;3951   ; menos, con el prestamo: borrador A, byte 1
	ld (0c803h),a		;3952   ; guarda: velocidad X de la bola, 1/256 de casilla
	inc hl			;3955
	ld a,(0c804h)		;3956   ; lee: velocidad X de la bola, casillas
	sbc a,(hl)			;3959   ; menos, con el prestamo: borrador A, byte 2
	ld (0c804h),a		;395a   ; guarda: velocidad X de la bola, casillas
	inc hl			;395d
	ld hl,02644h		;395e   ; HL -> borrador B, byte 0
	and a			;3961
	ld a,(0c805h)		;3962   ; lee: velocidad Y de la bola, 1/65536
	sbc a,(hl)			;3965   ; menos, con el prestamo: borrador B, byte 0
	ld (0c805h),a		;3966   ; guarda: velocidad Y de la bola, 1/65536
	inc hl			;3969
	ld a,(0c806h)		;396a   ; lee: velocidad Y de la bola, 1/256 de casilla
	sbc a,(hl)			;396d   ; menos, con el prestamo: borrador B, byte 1
	ld (0c806h),a		;396e   ; guarda: velocidad Y de la bola, 1/256 de casilla
	inc hl			;3971
	ld a,(0c807h)		;3972   ; lee: velocidad Y de la bola, casillas
	sbc a,(hl)			;3975   ; menos, con el prestamo: borrador B, byte 2
	ld (0c807h),a		;3976   ; guarda: velocidad Y de la bola, casillas
	inc hl			;3979
	jp y_un_cuarto_mas_2		;397a
fuerza_por_el_eje_y_2:
	ld hl,02641h		;397d   ; HL -> borrador A, byte 0
	and a			;3980
	ld a,(0c805h)		;3981   ; lee: velocidad Y de la bola, 1/65536
	sbc a,(hl)			;3984   ; menos, con el prestamo: borrador A, byte 0
	ld (0c805h),a		;3985   ; guarda: velocidad Y de la bola, 1/65536
	inc hl			;3988
	ld a,(0c806h)		;3989   ; lee: velocidad Y de la bola, 1/256 de casilla
	sbc a,(hl)			;398c   ; menos, con el prestamo: borrador A, byte 1
	ld (0c806h),a		;398d   ; guarda: velocidad Y de la bola, 1/256 de casilla
	inc hl			;3990
	ld a,(0c807h)		;3991   ; lee: velocidad Y de la bola, casillas
	sbc a,(hl)			;3994   ; menos, con el prestamo: borrador A, byte 2
	ld (0c807h),a		;3995   ; guarda: velocidad Y de la bola, casillas
	inc hl			;3998
	ld hl,02644h		;3999   ; HL -> borrador B, byte 0
	and a			;399c
	ld a,(0c802h)		;399d   ; lee: velocidad X de la bola, 1/65536
	sbc a,(hl)			;39a0   ; menos, con el prestamo: borrador B, byte 0
	ld (0c802h),a		;39a1   ; guarda: velocidad X de la bola, 1/65536
	inc hl			;39a4
	ld a,(0c803h)		;39a5   ; lee: velocidad X de la bola, 1/256 de casilla
	sbc a,(hl)			;39a8   ; menos, con el prestamo: borrador B, byte 1
	ld (0c803h),a		;39a9   ; guarda: velocidad X de la bola, 1/256 de casilla
	inc hl			;39ac
	ld a,(0c804h)		;39ad   ; lee: velocidad X de la bola, casillas
	sbc a,(hl)			;39b0   ; menos, con el prestamo: borrador B, byte 2
	ld (0c804h),a		;39b1   ; guarda: velocidad X de la bola, casillas
	inc hl			;39b4
y_un_cuarto_mas_2:
	ld hl,02643h		;39b5   ; HL -> borrador A, byte 2
	ld a,(hl)			;39b8   ; lee: borrador A, byte 2
	cp 080h		;39b9   ; el signo, al acarreo: entrara por arriba
	ccf			;39bb
	rr (hl)		;39bc   ; entre dos, con signo: borrador A, byte 2
	dec hl			;39be
	rr (hl)		;39bf   ; entre dos, con signo: borrador A, byte 1
	dec hl			;39c1
	rr (hl)		;39c2   ; entre dos, con signo: borrador A, byte 0
	dec hl			;39c4
	ld hl,02646h		;39c5   ; HL -> borrador B, byte 2
	ld a,(hl)			;39c8   ; lee: borrador B, byte 2
	cp 080h		;39c9   ; el signo, al acarreo: entrara por arriba
	ccf			;39cb
	rr (hl)		;39cc   ; entre dos, con signo: borrador B, byte 2
	dec hl			;39ce
	rr (hl)		;39cf   ; entre dos, con signo: borrador B, byte 1
	dec hl			;39d1
	rr (hl)		;39d2   ; entre dos, con signo: borrador B, byte 0
	dec hl			;39d4
	ld a,b			;39d5
	and a			;39d6
	jp p,reculada_por_el_eje_y_2		;39d7
	ld hl,02641h		;39da   ; HL -> borrador A, byte 0
	and a			;39dd
	ld a,(0c802h)		;39de   ; lee: velocidad X de la bola, 1/65536
	sbc a,(hl)			;39e1   ; menos, con el prestamo: borrador A, byte 0
	ld (0c802h),a		;39e2   ; guarda: velocidad X de la bola, 1/65536
	inc hl			;39e5
	ld a,(0c803h)		;39e6   ; lee: velocidad X de la bola, 1/256 de casilla
	sbc a,(hl)			;39e9   ; menos, con el prestamo: borrador A, byte 1
	ld (0c803h),a		;39ea   ; guarda: velocidad X de la bola, 1/256 de casilla
	inc hl			;39ed
	ld a,(0c804h)		;39ee   ; lee: velocidad X de la bola, casillas
	sbc a,(hl)			;39f1   ; menos, con el prestamo: borrador A, byte 2
	ld (0c804h),a		;39f2   ; guarda: velocidad X de la bola, casillas
	inc hl			;39f5
	ld hl,02644h		;39f6   ; HL -> borrador B, byte 0
	and a			;39f9
	ld a,(0c805h)		;39fa   ; lee: velocidad Y de la bola, 1/65536
	sbc a,(hl)			;39fd   ; menos, con el prestamo: borrador B, byte 0
	ld (0c805h),a		;39fe   ; guarda: velocidad Y de la bola, 1/65536
	inc hl			;3a01
	ld a,(0c806h)		;3a02   ; lee: velocidad Y de la bola, 1/256 de casilla
	sbc a,(hl)			;3a05   ; menos, con el prestamo: borrador B, byte 1
	ld (0c806h),a		;3a06   ; guarda: velocidad Y de la bola, 1/256 de casilla
	inc hl			;3a09
	ld a,(0c807h)		;3a0a   ; lee: velocidad Y de la bola, casillas
	sbc a,(hl)			;3a0d   ; menos, con el prestamo: borrador B, byte 2
	ld (0c807h),a		;3a0e   ; guarda: velocidad Y de la bola, casillas
	inc hl			;3a11
	ld hl,02641h		;3a12   ; HL -> borrador A, byte 0
	and a			;3a15
	ld a,(0c784h)		;3a16   ; lee: velocidad X de la nave 2, 1/65536
	adc a,(hl)			;3a19   ; mas, con el acarreo: borrador A, byte 0
	inc hl			;3a1a
	ld (0c784h),a		;3a1b   ; guarda: velocidad X de la nave 2, 1/65536
	ld a,(0c785h)		;3a1e   ; lee: velocidad X de la nave 2, 1/256 de casilla
	adc a,(hl)			;3a21   ; mas, con el acarreo: borrador A, byte 1
	inc hl			;3a22
	ld (0c785h),a		;3a23   ; guarda: velocidad X de la nave 2, 1/256 de casilla
	ld a,(0c786h)		;3a26   ; lee: velocidad X de la nave 2, casillas
	adc a,(hl)			;3a29   ; mas, con el acarreo: borrador A, byte 2
	inc hl			;3a2a
	ld (0c786h),a		;3a2b   ; guarda: velocidad X de la nave 2, casillas
	ld hl,02644h		;3a2e   ; HL -> borrador B, byte 0
	and a			;3a31
	ld a,(0c787h)		;3a32   ; lee: velocidad Y de la nave 2, 1/65536
	adc a,(hl)			;3a35   ; mas, con el acarreo: borrador B, byte 0
	inc hl			;3a36
	ld (0c787h),a		;3a37   ; guarda: velocidad Y de la nave 2, 1/65536
	ld a,(0c788h)		;3a3a   ; lee: velocidad Y de la nave 2, 1/256 de casilla
	adc a,(hl)			;3a3d   ; mas, con el acarreo: borrador B, byte 1
	inc hl			;3a3e
	ld (0c788h),a		;3a3f   ; guarda: velocidad Y de la nave 2, 1/256 de casilla
	ld a,(0c789h)		;3a42   ; lee: velocidad Y de la nave 2, casillas
	adc a,(hl)			;3a45   ; mas, con el acarreo: borrador B, byte 2
	inc hl			;3a46
	ld (0c789h),a		;3a47   ; guarda: velocidad Y de la nave 2, casillas
	jp rozamiento		;3a4a
reculada_por_el_eje_y_2:
	ld hl,02641h		;3a4d   ; HL -> borrador A, byte 0
	and a			;3a50
	ld a,(0c805h)		;3a51   ; lee: velocidad Y de la bola, 1/65536
	sbc a,(hl)			;3a54   ; menos, con el prestamo: borrador A, byte 0
	ld (0c805h),a		;3a55   ; guarda: velocidad Y de la bola, 1/65536
	inc hl			;3a58
	ld a,(0c806h)		;3a59   ; lee: velocidad Y de la bola, 1/256 de casilla
	sbc a,(hl)			;3a5c   ; menos, con el prestamo: borrador A, byte 1
	ld (0c806h),a		;3a5d   ; guarda: velocidad Y de la bola, 1/256 de casilla
	inc hl			;3a60
	ld a,(0c807h)		;3a61   ; lee: velocidad Y de la bola, casillas
	sbc a,(hl)			;3a64   ; menos, con el prestamo: borrador A, byte 2
	ld (0c807h),a		;3a65   ; guarda: velocidad Y de la bola, casillas
	inc hl			;3a68
	ld hl,02644h		;3a69   ; HL -> borrador B, byte 0
	and a			;3a6c
	ld a,(0c802h)		;3a6d   ; lee: velocidad X de la bola, 1/65536
	sbc a,(hl)			;3a70   ; menos, con el prestamo: borrador B, byte 0
	ld (0c802h),a		;3a71   ; guarda: velocidad X de la bola, 1/65536
	inc hl			;3a74
	ld a,(0c803h)		;3a75   ; lee: velocidad X de la bola, 1/256 de casilla
	sbc a,(hl)			;3a78   ; menos, con el prestamo: borrador B, byte 1
	ld (0c803h),a		;3a79   ; guarda: velocidad X de la bola, 1/256 de casilla
	inc hl			;3a7c
	ld a,(0c804h)		;3a7d   ; lee: velocidad X de la bola, casillas
	sbc a,(hl)			;3a80   ; menos, con el prestamo: borrador B, byte 2
	ld (0c804h),a		;3a81   ; guarda: velocidad X de la bola, casillas
	inc hl			;3a84
	ld hl,02641h		;3a85   ; HL -> borrador A, byte 0
	and a			;3a88
	ld a,(0c787h)		;3a89   ; lee: velocidad Y de la nave 2, 1/65536
	adc a,(hl)			;3a8c   ; mas, con el acarreo: borrador A, byte 0
	inc hl			;3a8d
	ld (0c787h),a		;3a8e   ; guarda: velocidad Y de la nave 2, 1/65536
	ld a,(0c788h)		;3a91   ; lee: velocidad Y de la nave 2, 1/256 de casilla
	adc a,(hl)			;3a94   ; mas, con el acarreo: borrador A, byte 1
	inc hl			;3a95
	ld (0c788h),a		;3a96   ; guarda: velocidad Y de la nave 2, 1/256 de casilla
	ld a,(0c789h)		;3a99   ; lee: velocidad Y de la nave 2, casillas
	adc a,(hl)			;3a9c   ; mas, con el acarreo: borrador A, byte 2
	inc hl			;3a9d
	ld (0c789h),a		;3a9e   ; guarda: velocidad Y de la nave 2, casillas
	ld hl,02644h		;3aa1   ; HL -> borrador B, byte 0
	and a			;3aa4
	ld a,(0c784h)		;3aa5   ; lee: velocidad X de la nave 2, 1/65536
	adc a,(hl)			;3aa8   ; mas, con el acarreo: borrador B, byte 0
	inc hl			;3aa9
	ld (0c784h),a		;3aaa   ; guarda: velocidad X de la nave 2, 1/65536
	ld a,(0c785h)		;3aad   ; lee: velocidad X de la nave 2, 1/256 de casilla
	adc a,(hl)			;3ab0   ; mas, con el acarreo: borrador B, byte 1
	inc hl			;3ab1
	ld (0c785h),a		;3ab2   ; guarda: velocidad X de la nave 2, 1/256 de casilla
	ld a,(0c786h)		;3ab5   ; lee: velocidad X de la nave 2, casillas
	adc a,(hl)			;3ab8   ; mas, con el acarreo: borrador B, byte 2
	inc hl			;3ab9
	ld (0c786h),a		;3aba   ; guarda: velocidad X de la nave 2, casillas

; ----------------------------------------------------------------------
; ===== ROZAMIENTO =====
; Las naves y la bola pierden 1/32 de su velocidad cada cuadro. Por eso hay velocidad maxima: 32 veces la aceleracion, 0,172 casillas por cuadro
; (8,6 por segundo a 50 Hz) sin la bola y 0,129 (6,4) con ella.
; ----------------------------------------------------------------------
rozamiento:
	ld a,(00121h)		;3abd   ; lee: cuenta atras del final del partido
	or a			;3ac0
	jp z,frena_la_nave_1		;3ac1
	ld a,(0c796h)		;3ac4   ; lee: FF si gana la nave 2
	or a			;3ac7
frena_la_nave_1:
	jp nz,frena_la_nave_2		;3ac8   ; acabado el partido, quien pierde no se frena
	ld a,(0c706h)		;3acb   ; lee: velocidad X de la nave 1, 1/65536
	sla a		;3ace   ; por ocho, en 32 bits: leido un byte mas arriba es V/32
	ld (02644h),a		;3ad0   ; guarda: borrador B, byte 0
	ld a,(0c707h)		;3ad3   ; lee: velocidad X de la nave 1, 1/256 de casilla
	rla			;3ad6
	ld (02643h),a		;3ad7   ; guarda: borrador A, byte 2
	ld a,(0c708h)		;3ada   ; lee: velocidad X de la nave 1, casillas
	rla			;3add
	ld (02642h),a		;3ade   ; guarda: borrador A, byte 1
	ld a,000h		;3ae1   ; el signo
	push af			;3ae3
	ld a,(0c708h)		;3ae4   ; lee: velocidad X de la nave 1, casillas
	and a			;3ae7
	jp p,signo_positivo		;3ae8
	pop af			;3aeb
	dec a			;3aec
	jr al_byte_alto		;3aed
signo_positivo:
	pop af			;3aef
al_byte_alto:
	rla			;3af0
	ld (02641h),a		;3af1   ; guarda: borrador A, byte 0
	ld b,002h		;3af4
por_dos:
	push bc			;3af6
	ld hl,02644h		;3af7   ; HL -> borrador B, byte 0
	sla (hl)		;3afa   ; por dos: borrador B, byte 0
	dec hl			;3afc
	ld b,003h		;3afd
byte_a_byte:
	rl (hl)		;3aff
	dec hl			;3b01
	djnz byte_a_byte		;3b02
	pop bc			;3b04
	djnz por_dos		;3b05
	ld a,(0c708h)		;3b07   ; lee: velocidad X de la nave 1, casillas
	and a			;3b0a
	jp m,resta_el_rozamiento		;3b0b
	ld a,(02644h)		;3b0e   ; redondea
	and a			;3b11
	jr z,resta_el_rozamiento		;3b12
	scf			;3b14
resta_el_rozamiento:
	ld hl,02643h		;3b15   ; HL -> borrador A, byte 2
	ld a,(0c706h)		;3b18   ; lee: velocidad X de la nave 1, 1/65536
	sbc a,(hl)			;3b1b   ; menos, con el prestamo: borrador A, byte 2
	ld (0c706h),a		;3b1c   ; guarda: velocidad X de la nave 1, 1/65536
	dec hl			;3b1f
	ld a,(0c707h)		;3b20   ; lee: velocidad X de la nave 1, 1/256 de casilla
	sbc a,(hl)			;3b23   ; menos, con el prestamo: borrador A, byte 1
	ld (0c707h),a		;3b24   ; guarda: velocidad X de la nave 1, 1/256 de casilla
	dec hl			;3b27
	ld a,(0c708h)		;3b28   ; lee: velocidad X de la nave 1, casillas
	sbc a,(hl)			;3b2b   ; menos, con el prestamo: borrador A, byte 0
	ld (0c708h),a		;3b2c   ; guarda: velocidad X de la nave 1, casillas
	ld a,(0c709h)		;3b2f   ; lo mismo en Y
	sla a		;3b32
	ld (02644h),a		;3b34   ; guarda: borrador B, byte 0
	ld a,(0c70ah)		;3b37   ; lee: velocidad Y de la nave 1, 1/256 de casilla
	rla			;3b3a
	ld (02643h),a		;3b3b   ; guarda: borrador A, byte 2
	ld a,(0c70bh)		;3b3e   ; lee: velocidad Y de la nave 1, casillas
	rla			;3b41
	ld (02642h),a		;3b42   ; guarda: borrador A, byte 1
	ld a,000h		;3b45
	push af			;3b47
	ld a,(0c70bh)		;3b48   ; lee: velocidad Y de la nave 1, casillas
	and a			;3b4b
	jp p,signo_positivo_2		;3b4c
	pop af			;3b4f
	dec a			;3b50
	jr al_byte_alto_2		;3b51
signo_positivo_2:
	pop af			;3b53
al_byte_alto_2:
	rla			;3b54
	ld (02641h),a		;3b55   ; guarda: borrador A, byte 0
	ld b,002h		;3b58
por_dos_2:
	push bc			;3b5a
	ld hl,02644h		;3b5b   ; HL -> borrador B, byte 0
	sla (hl)		;3b5e   ; por dos: borrador B, byte 0
	dec hl			;3b60
	ld b,003h		;3b61
byte_a_byte_2:
	rl (hl)		;3b63
	dec hl			;3b65
	djnz byte_a_byte_2		;3b66
	pop bc			;3b68
	djnz por_dos_2		;3b69
	ld a,(0c70bh)		;3b6b   ; lee: velocidad Y de la nave 1, casillas
	and a			;3b6e
	jp m,resta_el_rozamiento_2		;3b6f
	ld a,(02644h)		;3b72   ; lee: borrador B, byte 0
	and a			;3b75
	jr z,resta_el_rozamiento_2		;3b76
	scf			;3b78
resta_el_rozamiento_2:
	ld hl,02643h		;3b79   ; HL -> borrador A, byte 2
	ld a,(0c709h)		;3b7c   ; lee: velocidad Y de la nave 1, 1/65536
	sbc a,(hl)			;3b7f   ; menos, con el prestamo: borrador A, byte 2
	ld (0c709h),a		;3b80   ; guarda: velocidad Y de la nave 1, 1/65536
	dec hl			;3b83
	ld a,(0c70ah)		;3b84   ; lee: velocidad Y de la nave 1, 1/256 de casilla
	sbc a,(hl)			;3b87   ; menos, con el prestamo: borrador A, byte 1
	ld (0c70ah),a		;3b88   ; guarda: velocidad Y de la nave 1, 1/256 de casilla
	dec hl			;3b8b
	ld a,(0c70bh)		;3b8c   ; lee: velocidad Y de la nave 1, casillas
	sbc a,(hl)			;3b8f   ; menos, con el prestamo: borrador A, byte 0
	ld (0c70bh),a		;3b90   ; guarda: velocidad Y de la nave 1, casillas
frena_la_nave_2:
	ld a,(00121h)		;3b93   ; lee: cuenta atras del final del partido
	or a			;3b96
	jp z,frena_o_no_2		;3b97
	ld a,(0c718h)		;3b9a   ; lee: FF si gana la nave 1
	or a			;3b9d
frena_o_no_2:
	jp nz,frena_la_bola		;3b9e
	ld a,(0c784h)		;3ba1   ; lee: velocidad X de la nave 2, 1/65536
	sla a		;3ba4
	ld (02644h),a		;3ba6   ; guarda: borrador B, byte 0
	ld a,(0c785h)		;3ba9   ; lee: velocidad X de la nave 2, 1/256 de casilla
	rla			;3bac
	ld (02643h),a		;3bad   ; guarda: borrador A, byte 2
	ld a,(0c786h)		;3bb0   ; lee: velocidad X de la nave 2, casillas
	rla			;3bb3
	ld (02642h),a		;3bb4   ; guarda: borrador A, byte 1
	ld a,000h		;3bb7
	push af			;3bb9
	ld a,(0c786h)		;3bba   ; lee: velocidad X de la nave 2, casillas
	and a			;3bbd
	jp p,signo_positivo_3		;3bbe
	pop af			;3bc1
	dec a			;3bc2
	jr al_byte_alto_3		;3bc3
signo_positivo_3:
	pop af			;3bc5
al_byte_alto_3:
	rla			;3bc6
	ld (02641h),a		;3bc7   ; guarda: borrador A, byte 0
	ld b,002h		;3bca
por_dos_3:
	push bc			;3bcc
	ld hl,02644h		;3bcd   ; HL -> borrador B, byte 0
	sla (hl)		;3bd0   ; por dos: borrador B, byte 0
	dec hl			;3bd2
	ld b,003h		;3bd3
byte_a_byte_3:
	rl (hl)		;3bd5
	dec hl			;3bd7
	djnz byte_a_byte_3		;3bd8
	pop bc			;3bda
	djnz por_dos_3		;3bdb
	ld a,(0c786h)		;3bdd   ; lee: velocidad X de la nave 2, casillas
	and a			;3be0
	jp m,resta_el_rozamiento_3		;3be1
	ld a,(02644h)		;3be4   ; lee: borrador B, byte 0
	and a			;3be7
	jr z,resta_el_rozamiento_3		;3be8
	scf			;3bea
resta_el_rozamiento_3:
	ld hl,02643h		;3beb   ; HL -> borrador A, byte 2
	ld a,(0c784h)		;3bee   ; lee: velocidad X de la nave 2, 1/65536
	sbc a,(hl)			;3bf1   ; menos, con el prestamo: borrador A, byte 2
	ld (0c784h),a		;3bf2   ; guarda: velocidad X de la nave 2, 1/65536
	dec hl			;3bf5
	ld a,(0c785h)		;3bf6   ; lee: velocidad X de la nave 2, 1/256 de casilla
	sbc a,(hl)			;3bf9   ; menos, con el prestamo: borrador A, byte 1
	ld (0c785h),a		;3bfa   ; guarda: velocidad X de la nave 2, 1/256 de casilla
	dec hl			;3bfd
	ld a,(0c786h)		;3bfe   ; lee: velocidad X de la nave 2, casillas
	sbc a,(hl)			;3c01   ; menos, con el prestamo: borrador A, byte 0
	ld (0c786h),a		;3c02   ; guarda: velocidad X de la nave 2, casillas
	ld a,(0c787h)		;3c05   ; lee: velocidad Y de la nave 2, 1/65536
	sla a		;3c08
	ld (02644h),a		;3c0a   ; guarda: borrador B, byte 0
	ld a,(0c788h)		;3c0d   ; lee: velocidad Y de la nave 2, 1/256 de casilla
	rla			;3c10
	ld (02643h),a		;3c11   ; guarda: borrador A, byte 2
	ld a,(0c789h)		;3c14   ; lee: velocidad Y de la nave 2, casillas
	rla			;3c17
	ld (02642h),a		;3c18   ; guarda: borrador A, byte 1
	ld a,000h		;3c1b
	push af			;3c1d
	ld a,(0c789h)		;3c1e   ; lee: velocidad Y de la nave 2, casillas
	and a			;3c21
	jp p,signo_positivo_4		;3c22
	pop af			;3c25
	dec a			;3c26
	jr al_byte_alto_4		;3c27
signo_positivo_4:
	pop af			;3c29
al_byte_alto_4:
	rla			;3c2a
	ld (02641h),a		;3c2b   ; guarda: borrador A, byte 0
	ld b,002h		;3c2e
por_dos_4:
	push bc			;3c30
	ld hl,02644h		;3c31   ; HL -> borrador B, byte 0
	sla (hl)		;3c34   ; por dos: borrador B, byte 0
	dec hl			;3c36
	ld b,003h		;3c37
byte_a_byte_4:
	rl (hl)		;3c39
	dec hl			;3c3b
	djnz byte_a_byte_4		;3c3c
	pop bc			;3c3e
	djnz por_dos_4		;3c3f
	ld a,(0c789h)		;3c41   ; lee: velocidad Y de la nave 2, casillas
	and a			;3c44
	jp m,resta_el_rozamiento_4		;3c45
	ld a,(02644h)		;3c48   ; lee: borrador B, byte 0
	and a			;3c4b
	jr z,resta_el_rozamiento_4		;3c4c
	scf			;3c4e
resta_el_rozamiento_4:
	ld hl,02643h		;3c4f   ; HL -> borrador A, byte 2
	ld a,(0c787h)		;3c52   ; lee: velocidad Y de la nave 2, 1/65536
	sbc a,(hl)			;3c55   ; menos, con el prestamo: borrador A, byte 2
	ld (0c787h),a		;3c56   ; guarda: velocidad Y de la nave 2, 1/65536
	dec hl			;3c59
	ld a,(0c788h)		;3c5a   ; lee: velocidad Y de la nave 2, 1/256 de casilla
	sbc a,(hl)			;3c5d   ; menos, con el prestamo: borrador A, byte 1
	ld (0c788h),a		;3c5e   ; guarda: velocidad Y de la nave 2, 1/256 de casilla
	dec hl			;3c61
	ld a,(0c789h)		;3c62   ; lee: velocidad Y de la nave 2, casillas
	sbc a,(hl)			;3c65   ; menos, con el prestamo: borrador A, byte 0
	ld (0c789h),a		;3c66   ; guarda: velocidad Y de la nave 2, casillas
frena_la_bola:
	ld a,(0c802h)		;3c69   ; lee: velocidad X de la bola, 1/65536
	sla a		;3c6c
	ld (02644h),a		;3c6e   ; guarda: borrador B, byte 0
	ld a,(0c803h)		;3c71   ; lee: velocidad X de la bola, 1/256 de casilla
	rla			;3c74
	ld (02643h),a		;3c75   ; guarda: borrador A, byte 2
	ld a,(0c804h)		;3c78   ; lee: velocidad X de la bola, casillas
	rla			;3c7b
	ld (02642h),a		;3c7c   ; guarda: borrador A, byte 1
	ld a,000h		;3c7f
	push af			;3c81
	ld a,(0c804h)		;3c82   ; lee: velocidad X de la bola, casillas
	and a			;3c85
	jp p,signo_positivo_5		;3c86
	pop af			;3c89
	dec a			;3c8a
	jr al_byte_alto_5		;3c8b
signo_positivo_5:
	pop af			;3c8d
al_byte_alto_5:
	rla			;3c8e
	ld (02641h),a		;3c8f   ; guarda: borrador A, byte 0
	ld b,002h		;3c92
por_dos_5:
	push bc			;3c94
	ld hl,02644h		;3c95   ; HL -> borrador B, byte 0
	sla (hl)		;3c98   ; por dos: borrador B, byte 0
	dec hl			;3c9a
	ld b,003h		;3c9b
byte_a_byte_5:
	rl (hl)		;3c9d
	dec hl			;3c9f
	djnz byte_a_byte_5		;3ca0
	pop bc			;3ca2
	djnz por_dos_5		;3ca3
	ld a,(0c804h)		;3ca5   ; lee: velocidad X de la bola, casillas
	and a			;3ca8
	jp m,resta_el_rozamiento_5		;3ca9
	ld a,(02644h)		;3cac   ; lee: borrador B, byte 0
	and a			;3caf
	jr z,resta_el_rozamiento_5		;3cb0
	scf			;3cb2
resta_el_rozamiento_5:
	ld hl,02643h		;3cb3   ; HL -> borrador A, byte 2
	ld a,(0c802h)		;3cb6   ; lee: velocidad X de la bola, 1/65536
	sbc a,(hl)			;3cb9   ; menos, con el prestamo: borrador A, byte 2
	ld (0c802h),a		;3cba   ; guarda: velocidad X de la bola, 1/65536
	dec hl			;3cbd
	ld a,(0c803h)		;3cbe   ; lee: velocidad X de la bola, 1/256 de casilla
	sbc a,(hl)			;3cc1   ; menos, con el prestamo: borrador A, byte 1
	ld (0c803h),a		;3cc2   ; guarda: velocidad X de la bola, 1/256 de casilla
	dec hl			;3cc5
	ld a,(0c804h)		;3cc6   ; lee: velocidad X de la bola, casillas
	sbc a,(hl)			;3cc9   ; menos, con el prestamo: borrador A, byte 0
	ld (0c804h),a		;3cca   ; guarda: velocidad X de la bola, casillas
	ld a,(0c805h)		;3ccd   ; lee: velocidad Y de la bola, 1/65536
	sla a		;3cd0
	ld (02644h),a		;3cd2   ; guarda: borrador B, byte 0
	ld a,(0c806h)		;3cd5   ; lee: velocidad Y de la bola, 1/256 de casilla
	rla			;3cd8
	ld (02643h),a		;3cd9   ; guarda: borrador A, byte 2
	ld a,(0c807h)		;3cdc   ; lee: velocidad Y de la bola, casillas
	rla			;3cdf
	ld (02642h),a		;3ce0   ; guarda: borrador A, byte 1
	ld a,000h		;3ce3
	push af			;3ce5
	ld a,(0c807h)		;3ce6   ; lee: velocidad Y de la bola, casillas
	and a			;3ce9
	jp p,signo_positivo_6		;3cea
	pop af			;3ced
	dec a			;3cee
	jr al_byte_alto_6		;3cef
signo_positivo_6:
	pop af			;3cf1
al_byte_alto_6:
	rla			;3cf2
	ld (02641h),a		;3cf3   ; guarda: borrador A, byte 0
	ld b,002h		;3cf6
por_dos_6:
	push bc			;3cf8
	ld hl,02644h		;3cf9   ; HL -> borrador B, byte 0
	sla (hl)		;3cfc   ; por dos: borrador B, byte 0
	dec hl			;3cfe
	ld b,003h		;3cff
byte_a_byte_6:
	rl (hl)		;3d01
	dec hl			;3d03
	djnz byte_a_byte_6		;3d04
	pop bc			;3d06
	djnz por_dos_6		;3d07
	ld a,(0c807h)		;3d09   ; lee: velocidad Y de la bola, casillas
	and a			;3d0c
	jp m,resta_el_rozamiento_6		;3d0d
	ld a,(02644h)		;3d10   ; lee: borrador B, byte 0
	and a			;3d13
	jr z,resta_el_rozamiento_6		;3d14
	scf			;3d16
resta_el_rozamiento_6:
	ld hl,02643h		;3d17   ; HL -> borrador A, byte 2
	ld a,(0c805h)		;3d1a   ; lee: velocidad Y de la bola, 1/65536
	sbc a,(hl)			;3d1d   ; menos, con el prestamo: borrador A, byte 2
	ld (0c805h),a		;3d1e   ; guarda: velocidad Y de la bola, 1/65536
	dec hl			;3d21
	ld a,(0c806h)		;3d22   ; lee: velocidad Y de la bola, 1/256 de casilla
	sbc a,(hl)			;3d25   ; menos, con el prestamo: borrador A, byte 1
	ld (0c806h),a		;3d26   ; guarda: velocidad Y de la bola, 1/256 de casilla
	dec hl			;3d29
	ld a,(0c807h)		;3d2a   ; lee: velocidad Y de la bola, casillas
	sbc a,(hl)			;3d2d   ; menos, con el prestamo: borrador A, byte 0
	ld (0c807h),a		;3d2e   ; guarda: velocidad Y de la bola, casillas

; ----------------------------------------------------------------------
; ===== LAS PORTERIAS SE MUEVEN =====
; ----------------------------------------------------------------------
	ld a,(00103h)		;3d31   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 008h		;3d34
	jp nz,mueve_la_nave_1		;3d36   ; en el final del partido se quedan quietas
	ld a,(0c71ch)		;3d39   ; lee: bit 0: sentido en que se mueve la porteria de Y=0
	and 001h		;3d3c   ; el bit 0: hacia que lado va
	jr z,hacia_mas_x		;3d3e
	ld hl,(0014eh)		;3d40   ; lee: porteria de Y=0: X del poste de mas X, 1/256 de casilla
	ld de,00004h		;3d43   ; cuatro 1/256 de casilla por cuadro: 0,78 casillas por segundo a 50 Hz
	and a			;3d46
	sbc hl,de		;3d47
	ld (0014eh),hl		;3d49   ; guarda: porteria de Y=0: X del poste de mas X, 1/256 de casilla
	ld hl,(00154h)		;3d4c   ; lee: porteria de Y=0: X del poste de menos X, 1/256 de casilla
	and a			;3d4f
	sbc hl,de		;3d50
	ld (00154h),hl		;3d52   ; guarda: porteria de Y=0: X del poste de menos X, 1/256 de casilla
	ld de,00010h		;3d55   ; hasta 0,06 casillas de la pared
	sbc hl,de		;3d58
	jr da_la_vuelta		;3d5a
hacia_mas_x:
	ld hl,(00154h)		;3d5c   ; lee: porteria de Y=0: X del poste de menos X, 1/256 de casilla
	ld de,00004h		;3d5f
	add hl,de			;3d62
	ld (00154h),hl		;3d63   ; guarda: porteria de Y=0: X del poste de menos X, 1/256 de casilla
	ld hl,(0014eh)		;3d66   ; lee: porteria de Y=0: X del poste de mas X, 1/256 de casilla
	add hl,de			;3d69
	ld (0014eh),hl		;3d6a   ; guarda: porteria de Y=0: X del poste de mas X, 1/256 de casilla
	ld de,014f0h		;3d6d   ; o hasta 20,94
	sbc hl,de		;3d70
	ccf			;3d72
da_la_vuelta:
	jp nc,mueve_la_porteria_y55		;3d73
	ld hl,0c71ch		;3d76   ; HL -> bit 0: sentido en que se mueve la porteria de Y=0
	inc (hl)			;3d79   ; y vuelta
mueve_la_porteria_y55:
	ld a,(0c79ah)		;3d7a   ; lee: bit 0: sentido en que se mueve la porteria de Y=55
	and 001h		;3d7d
	jr z,hacia_mas_x_2		;3d7f
	ld hl,(0015ah)		;3d81   ; lee: porteria de Y=55: X del poste de mas X, 1/256 de casilla
	ld de,00004h		;3d84
	and a			;3d87
	sbc hl,de		;3d88
	ld (0015ah),hl		;3d8a   ; guarda: porteria de Y=55: X del poste de mas X, 1/256 de casilla
	ld hl,(00160h)		;3d8d   ; lee: porteria de Y=55: X del poste de menos X, 1/256 de casilla
	and a			;3d90
	sbc hl,de		;3d91
	ld (00160h),hl		;3d93   ; guarda: porteria de Y=55: X del poste de menos X, 1/256 de casilla
	ld de,00010h		;3d96
	sbc hl,de		;3d99
	jr da_la_vuelta_2		;3d9b
hacia_mas_x_2:
	ld hl,(00160h)		;3d9d   ; lee: porteria de Y=55: X del poste de menos X, 1/256 de casilla
	ld de,00004h		;3da0
	add hl,de			;3da3
	ld (00160h),hl		;3da4   ; guarda: porteria de Y=55: X del poste de menos X, 1/256 de casilla
	ld hl,(0015ah)		;3da7   ; lee: porteria de Y=55: X del poste de mas X, 1/256 de casilla
	add hl,de			;3daa
	ld (0015ah),hl		;3dab   ; guarda: porteria de Y=55: X del poste de mas X, 1/256 de casilla
	ld de,014f0h		;3dae
	sbc hl,de		;3db1
	ccf			;3db3
da_la_vuelta_2:
	jp nc,mueve_la_nave_1		;3db4
	ld hl,0c79ah		;3db7   ; HL -> bit 0: sentido en que se mueve la porteria de Y=55
	inc (hl)			;3dba   ; uno mas: bit 0: sentido en que se mueve la porteria de Y=55

; ----------------------------------------------------------------------
; ===== PAREDES =====
; ----------------------------------------------------------------------
mueve_la_nave_1:		; Suma la velocidad a la posicion; si se sale, al tope y rebote
	ld hl,014bfh		;3dbb   ; el tope de X
	ld (029bbh),hl		;3dbe   ; guarda: tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego
	ld b,003h		;3dc1
	ld hl,0c706h		;3dc3   ; HL -> velocidad X de la nave 1, 1/65536
	ld de,0c700h		;3dc6   ; DE -> X de la nave 1, 1/65536
	and a			;3dc9
suma_x:
	ld a,(de)			;3dca
	adc a,(hl)			;3dcb
	ld (de),a			;3dcc
	inc de			;3dcd
	inc hl			;3dce
	djnz suma_x		;3dcf
	ld hl,029b7h		;3dd1   ; HL -> tope de la nave en X=0 y en Y=0
	and a			;3dd4
	ld a,(0c700h)		;3dd5   ; lee: X de la nave 1, 1/65536
	sbc a,(hl)			;3dd8   ; menos, con el prestamo: tope de la nave en X=0 y en Y=0
	inc hl			;3dd9
	ld a,(0c701h)		;3dda   ; lee: X de la nave 1, 1/256 de casilla
	sbc a,(hl)			;3ddd   ; menos, con el prestamo: tope de la nave en X=0 y en Y=0
	inc hl			;3dde
	ld a,(0c702h)		;3ddf   ; lee: X de la nave 1, casillas
	sbc a,(hl)			;3de2   ; menos, con el prestamo: tope de la nave en X=0 y en Y=0
	inc hl			;3de3
	jr nc,mira_x21		;3de4   ; no llega a la pared de X=0
	ld hl,0c700h		;3de6   ; HL -> X de la nave 1, 1/65536
	ld de,029b7h		;3de9   ; DE -> tope de la nave en X=0 y en Y=0
	ld b,003h		;3dec
al_tope:
	ld a,(de)			;3dee
	ld (hl),a			;3def
	inc de			;3df0
	inc hl			;3df1
	djnz al_tope		;3df2
	ld a,(0c713h)		;3df4   ; lee: fila de la tabla de aceleraciones para la nave 1
	ld e,a			;3df7
	ld a,000h		;3df8
	ld ix,0c706h		;3dfa   ; IX -> velocidad X de la nave 1, 1/65536
	call rebota_la_nave		;3dfe   ; la nave rebota
	ld a,(0c706h)		;3e01   ; lee: velocidad X de la nave 1, 1/65536
	call son_nave_en_pared		;3e04
	jr mueve_en_y		;3e07
mira_x21:
	ld hl,0c700h		;3e09   ; HL -> X de la nave 1, 1/65536
	and a			;3e0c
	ld a,(029bah)		;3e0d   ; lee: tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego
	sbc a,(hl)			;3e10   ; menos, con el prestamo: X de la nave 1, 1/65536
	inc hl			;3e11
	ld a,(029bbh)		;3e12   ; lee: tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego
	sbc a,(hl)			;3e15   ; menos, con el prestamo: X de la nave 1, 1/256 de casilla
	inc hl			;3e16
	ld a,(029bch)		;3e17   ; lee: tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego
	sbc a,(hl)			;3e1a   ; menos, con el prestamo: X de la nave 1, casillas
	inc hl			;3e1b
	jr nc,mueve_en_y		;3e1c
	ld hl,0c700h		;3e1e   ; HL -> X de la nave 1, 1/65536
	ld de,029bah		;3e21   ; DE -> tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego
	ld b,003h		;3e24
al_tope_2:
	ld a,(de)			;3e26
	ld (hl),a			;3e27
	inc de			;3e28
	inc hl			;3e29
	djnz al_tope_2		;3e2a
	ld a,(0c713h)		;3e2c   ; lee: fila de la tabla de aceleraciones para la nave 1
	ld e,a			;3e2f
	ld a,000h		;3e30
	ld ix,0c706h		;3e32   ; IX -> velocidad X de la nave 1, 1/65536
	call rebota_la_nave		;3e36   ; contra una pared
	ld a,(0c706h)		;3e39   ; lee: velocidad X de la nave 1, 1/65536
	call son_nave_en_pared		;3e3c
mueve_en_y:
	ld hl,l36bfh		;3e3f   ; el tope de Y
	ld (029bbh),hl		;3e42   ; guarda: tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego
	ld b,003h		;3e45
	ld hl,0c709h		;3e47   ; HL -> velocidad Y de la nave 1, 1/65536
	ld de,0c703h		;3e4a   ; DE -> Y de la nave 1, 1/65536
	and a			;3e4d
suma_y:
	ld a,(de)			;3e4e
	adc a,(hl)			;3e4f
	ld (de),a			;3e50
	inc de			;3e51
	inc hl			;3e52
	djnz suma_y		;3e53
	ld hl,029b7h		;3e55   ; HL -> tope de la nave en X=0 y en Y=0
	and a			;3e58
	ld a,(0c703h)		;3e59   ; lee: Y de la nave 1, 1/65536
	sbc a,(hl)			;3e5c   ; menos, con el prestamo: tope de la nave en X=0 y en Y=0
	inc hl			;3e5d
	ld a,(0c704h)		;3e5e   ; lee: Y de la nave 1, 1/256 de casilla
	sbc a,(hl)			;3e61   ; menos, con el prestamo: tope de la nave en X=0 y en Y=0
	inc hl			;3e62
	ld a,(0c705h)		;3e63   ; lee: Y de la nave 1, casillas
	sbc a,(hl)			;3e66   ; menos, con el prestamo: tope de la nave en X=0 y en Y=0
	inc hl			;3e67
	jr nc,mira_y55		;3e68
	ld hl,0c703h		;3e6a   ; HL -> Y de la nave 1, 1/65536
	ld de,029b7h		;3e6d   ; DE -> tope de la nave en X=0 y en Y=0
	ld b,003h		;3e70
al_tope_3:
	ld a,(de)			;3e72
	ld (hl),a			;3e73
	inc de			;3e74
	inc hl			;3e75
	djnz al_tope_3		;3e76
	ld a,(0c713h)		;3e78   ; lee: fila de la tabla de aceleraciones para la nave 1
	ld e,a			;3e7b
	ld a,024h		;3e7c
	ld ix,0c709h		;3e7e   ; IX -> velocidad Y de la nave 1, 1/65536
	call rebota_la_nave		;3e82   ; contra una pared
	ld a,(0c709h)		;3e85   ; lee: velocidad Y de la nave 1, 1/65536
	call son_nave_en_pared		;3e88
	jr mueve_la_nave_2		;3e8b
mira_y55:
	ld hl,0c703h		;3e8d   ; HL -> Y de la nave 1, 1/65536
	and a			;3e90
	ld a,(029bah)		;3e91   ; lee: tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego
	sbc a,(hl)			;3e94   ; menos, con el prestamo: Y de la nave 1, 1/65536
	inc hl			;3e95
	ld a,(029bbh)		;3e96   ; lee: tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego
	sbc a,(hl)			;3e99   ; menos, con el prestamo: Y de la nave 1, 1/256 de casilla
	inc hl			;3e9a
	ld a,(029bch)		;3e9b   ; lee: tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego
	sbc a,(hl)			;3e9e   ; menos, con el prestamo: Y de la nave 1, casillas
	inc hl			;3e9f
	jr nc,mueve_la_nave_2		;3ea0
	ld hl,0c703h		;3ea2   ; HL -> Y de la nave 1, 1/65536
	ld de,029bah		;3ea5   ; DE -> tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego
	ld b,003h		;3ea8
al_tope_4:
	ld a,(de)			;3eaa
	ld (hl),a			;3eab
	inc de			;3eac
	inc hl			;3ead
	djnz al_tope_4		;3eae
	ld a,(0c713h)		;3eb0   ; lee: fila de la tabla de aceleraciones para la nave 1
	ld e,a			;3eb3
	ld a,024h		;3eb4
	ld ix,0c709h		;3eb6   ; IX -> velocidad Y de la nave 1, 1/65536
	call rebota_la_nave		;3eba   ; contra una pared
	ld a,(0c709h)		;3ebd   ; lee: velocidad Y de la nave 1, 1/65536
	call son_nave_en_pared		;3ec0
mueve_la_nave_2:
	ld hl,014bfh		;3ec3
	ld (029bbh),hl		;3ec6   ; guarda: tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego
	ld b,003h		;3ec9
	ld hl,0c784h		;3ecb   ; HL -> velocidad X de la nave 2, 1/65536
	ld de,0c77eh		;3ece   ; DE -> X de la nave 2, 1/65536
	and a			;3ed1
suma_x_2:
	ld a,(de)			;3ed2
	adc a,(hl)			;3ed3
	ld (de),a			;3ed4
	inc de			;3ed5
	inc hl			;3ed6
	djnz suma_x_2		;3ed7
	ld hl,029b7h		;3ed9   ; HL -> tope de la nave en X=0 y en Y=0
	and a			;3edc
	ld a,(0c77eh)		;3edd   ; lee: X de la nave 2, 1/65536
	sbc a,(hl)			;3ee0   ; menos, con el prestamo: tope de la nave en X=0 y en Y=0
	inc hl			;3ee1
	ld a,(0c77fh)		;3ee2   ; lee: X de la nave 2, 1/256 de casilla
	sbc a,(hl)			;3ee5   ; menos, con el prestamo: tope de la nave en X=0 y en Y=0
	inc hl			;3ee6
	ld a,(0c780h)		;3ee7   ; lee: X de la nave 2, casillas
	sbc a,(hl)			;3eea   ; menos, con el prestamo: tope de la nave en X=0 y en Y=0
	inc hl			;3eeb
	jr nc,mira_x21_2		;3eec
	ld hl,0c77eh		;3eee   ; HL -> X de la nave 2, 1/65536
	ld de,029b7h		;3ef1   ; DE -> tope de la nave en X=0 y en Y=0
	ld b,003h		;3ef4
al_tope_5:
	ld a,(de)			;3ef6
	ld (hl),a			;3ef7
	inc de			;3ef8
	inc hl			;3ef9
	djnz al_tope_5		;3efa
	ld a,(0c791h)		;3efc   ; lee: fila de la tabla de aceleraciones para la nave 2
	ld e,a			;3eff
	ld a,000h		;3f00
	ld ix,0c784h		;3f02   ; IX -> velocidad X de la nave 2, 1/65536
	call rebota_la_nave		;3f06   ; contra una pared
	ld a,(0c784h)		;3f09   ; lee: velocidad X de la nave 2, 1/65536
	call son_nave_en_pared		;3f0c
	jr mueve_en_y_2		;3f0f
mira_x21_2:
	ld hl,0c77eh		;3f11   ; HL -> X de la nave 2, 1/65536
	and a			;3f14
	ld a,(029bah)		;3f15   ; lee: tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego
	sbc a,(hl)			;3f18   ; menos, con el prestamo: X de la nave 2, 1/65536
	inc hl			;3f19
	ld a,(029bbh)		;3f1a   ; lee: tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego
	sbc a,(hl)			;3f1d   ; menos, con el prestamo: X de la nave 2, 1/256 de casilla
	inc hl			;3f1e
	ld a,(029bch)		;3f1f   ; lee: tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego
	sbc a,(hl)			;3f22   ; menos, con el prestamo: X de la nave 2, casillas
	inc hl			;3f23
	jr nc,mueve_en_y_2		;3f24
	ld hl,0c77eh		;3f26   ; HL -> X de la nave 2, 1/65536
	ld de,029bah		;3f29   ; DE -> tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego
	ld b,003h		;3f2c
al_tope_6:
	ld a,(de)			;3f2e
	ld (hl),a			;3f2f
	inc de			;3f30
	inc hl			;3f31
	djnz al_tope_6		;3f32
	ld a,(0c791h)		;3f34   ; lee: fila de la tabla de aceleraciones para la nave 2
	ld e,a			;3f37
	ld a,000h		;3f38
	ld ix,0c784h		;3f3a   ; IX -> velocidad X de la nave 2, 1/65536
	call rebota_la_nave		;3f3e   ; contra una pared
	ld a,(0c784h)		;3f41   ; lee: velocidad X de la nave 2, 1/65536
	call son_nave_en_pared		;3f44
mueve_en_y_2:
	ld hl,l36bfh		;3f47
	ld (029bbh),hl		;3f4a   ; guarda: tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego
	ld b,003h		;3f4d
	ld hl,0c787h		;3f4f   ; HL -> velocidad Y de la nave 2, 1/65536
	ld de,0c781h		;3f52   ; DE -> Y de la nave 2, 1/65536
	and a			;3f55
suma_y_2:
	ld a,(de)			;3f56
	adc a,(hl)			;3f57
	ld (de),a			;3f58
	inc de			;3f59
	inc hl			;3f5a
	djnz suma_y_2		;3f5b
	ld hl,029b7h		;3f5d   ; HL -> tope de la nave en X=0 y en Y=0
	and a			;3f60
	ld a,(0c781h)		;3f61   ; lee: Y de la nave 2, 1/65536
	sbc a,(hl)			;3f64   ; menos, con el prestamo: tope de la nave en X=0 y en Y=0
	inc hl			;3f65
	ld a,(0c782h)		;3f66   ; lee: Y de la nave 2, 1/256 de casilla
	sbc a,(hl)			;3f69   ; menos, con el prestamo: tope de la nave en X=0 y en Y=0
	inc hl			;3f6a
	ld a,(0c783h)		;3f6b   ; lee: Y de la nave 2, casillas
	sbc a,(hl)			;3f6e   ; menos, con el prestamo: tope de la nave en X=0 y en Y=0
	inc hl			;3f6f
	jr nc,mira_y55_2		;3f70
	ld hl,0c781h		;3f72   ; HL -> Y de la nave 2, 1/65536
	ld de,029b7h		;3f75   ; DE -> tope de la nave en X=0 y en Y=0
	ld b,003h		;3f78
al_tope_7:
	ld a,(de)			;3f7a
	ld (hl),a			;3f7b
	inc de			;3f7c
	inc hl			;3f7d
	djnz al_tope_7		;3f7e
	ld a,(0c791h)		;3f80   ; lee: fila de la tabla de aceleraciones para la nave 2
	ld e,a			;3f83
	ld a,024h		;3f84
	ld ix,0c787h		;3f86   ; IX -> velocidad Y de la nave 2, 1/65536
	call rebota_la_nave		;3f8a   ; contra una pared
	ld a,(0c787h)		;3f8d   ; lee: velocidad Y de la nave 2, 1/65536
	call son_nave_en_pared		;3f90
	jr mueve_la_bola		;3f93
mira_y55_2:
	ld hl,0c781h		;3f95   ; HL -> Y de la nave 2, 1/65536
	and a			;3f98
	ld a,(029bah)		;3f99   ; lee: tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego
	sbc a,(hl)			;3f9c   ; menos, con el prestamo: Y de la nave 2, 1/65536
	inc hl			;3f9d
	ld a,(029bbh)		;3f9e   ; lee: tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego
	sbc a,(hl)			;3fa1   ; menos, con el prestamo: Y de la nave 2, 1/256 de casilla
	inc hl			;3fa2
	ld a,(029bch)		;3fa3   ; lee: tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego
	sbc a,(hl)			;3fa6   ; menos, con el prestamo: Y de la nave 2, casillas
	inc hl			;3fa7
	jr nc,mueve_la_bola		;3fa8
	ld hl,0c781h		;3faa   ; HL -> Y de la nave 2, 1/65536
	ld de,029bah		;3fad   ; DE -> tope de la nave en X=21 o en Y=55; el byte alto lo pone el juego
	ld b,003h		;3fb0
al_tope_8:
	ld a,(de)			;3fb2
	ld (hl),a			;3fb3
	inc de			;3fb4
	inc hl			;3fb5
	djnz al_tope_8		;3fb6
	ld a,(0c791h)		;3fb8   ; lee: fila de la tabla de aceleraciones para la nave 2
	ld e,a			;3fbb
	ld a,024h		;3fbc
	ld ix,0c787h		;3fbe   ; IX -> velocidad Y de la nave 2, 1/65536
	call rebota_la_nave		;3fc2   ; contra una pared
	ld a,(0c787h)		;3fc5   ; lee: velocidad Y de la nave 2, 1/65536
	call son_nave_en_pared		;3fc8
mueve_la_bola:
	ld hl,0c802h		;3fcb   ; HL -> velocidad X de la bola, 1/65536
	and a			;3fce
	ld a,(0c7fch)		;3fcf   ; lee: X de la bola, 1/65536
	adc a,(hl)			;3fd2   ; mas, con el acarreo: velocidad X de la bola, 1/65536
	inc hl			;3fd3
	ld (0c7fch),a		;3fd4   ; guarda: X de la bola, 1/65536
	ld a,(0c7fdh)		;3fd7   ; lee: X de la bola, 1/256 de casilla
	adc a,(hl)			;3fda   ; mas, con el acarreo: velocidad X de la bola, 1/256 de casilla
	inc hl			;3fdb
	ld (0c7fdh),a		;3fdc   ; guarda: X de la bola, 1/256 de casilla
	ld a,(0c7feh)		;3fdf   ; lee: X de la bola, casillas
	adc a,(hl)			;3fe2   ; mas, con el acarreo: velocidad X de la bola, casillas
	inc hl			;3fe3
	ld (0c7feh),a		;3fe4   ; guarda: X de la bola, casillas
	ld hl,0c805h		;3fe7   ; HL -> velocidad Y de la bola, 1/65536
	and a			;3fea
	ld a,(0c7ffh)		;3feb   ; lee: Y de la bola, 1/65536
	adc a,(hl)			;3fee   ; mas, con el acarreo: velocidad Y de la bola, 1/65536
	inc hl			;3fef
	ld (0c7ffh),a		;3ff0   ; guarda: Y de la bola, 1/65536
	ld a,(0c800h)		;3ff3   ; lee: Y de la bola, 1/256 de casilla
	adc a,(hl)			;3ff6   ; mas, con el acarreo: velocidad Y de la bola, 1/256 de casilla
	inc hl			;3ff7
	ld (0c800h),a		;3ff8   ; guarda: Y de la bola, 1/256 de casilla
	ld a,(0c801h)		;3ffb   ; lee: Y de la bola, casillas
	adc a,(hl)			;3ffe   ; mas, con el acarreo: velocidad Y de la bola, casillas
	inc hl			;3fff
	ld (0c801h),a		;4000   ; guarda: Y de la bola, casillas
	ld a,(00103h)		;4003   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	or a			;4006
	jp p,choque_de_naves		;4007   ; en el saque y tras el gol no rebota ni marca
	ld hl,029abh		;400a   ; HL -> tope de la bola en X=0 y en Y=0
	and a			;400d
	ld a,(0c7fch)		;400e   ; lee: X de la bola, 1/65536
	sbc a,(hl)			;4011   ; menos, con el prestamo: tope de la bola en X=0 y en Y=0
	inc hl			;4012
	ld a,(0c7fdh)		;4013   ; lee: X de la bola, 1/256 de casilla
	sbc a,(hl)			;4016   ; menos, con el prestamo: tope de la bola en X=0 y en Y=0
	inc hl			;4017
	ld a,(0c7feh)		;4018   ; lee: X de la bola, casillas
	sbc a,(hl)			;401b   ; menos, con el prestamo: tope de la bola en X=0 y en Y=0
	inc hl			;401c
	jp p,bola_en_x21		;401d   ; no llega a la pared
	ld hl,0c7fch		;4020   ; la refleja: X = doble del tope - X
	and a			;4023
	ld a,(029aeh)		;4024   ; lee: el doble de ese tope, para reflejarla
	sbc a,(hl)			;4027   ; menos, con el prestamo: X de la bola, 1/65536
	ld (0c7fch),a		;4028   ; guarda: X de la bola, 1/65536
	inc hl			;402b
	ld a,(029afh)		;402c   ; lee: el doble de ese tope, para reflejarla
	sbc a,(hl)			;402f   ; menos, con el prestamo: X de la bola, 1/256 de casilla
	ld (0c7fdh),a		;4030   ; guarda: X de la bola, 1/256 de casilla
	inc hl			;4033
	ld a,(029b0h)		;4034   ; lee: el doble de ese tope, para reflejarla
	sbc a,(hl)			;4037   ; menos, con el prestamo: X de la bola, casillas
	ld (0c7feh),a		;4038   ; guarda: X de la bola, casillas
	inc hl			;403b
	ld hl,0c802h		;403c   ; HL -> velocidad X de la bola, 1/65536
	and a			;403f
	ld a,000h		;4040   ; y la velocidad en X, al reves
	sbc a,(hl)			;4042   ; menos, con el prestamo: velocidad X de la bola, 1/65536
	ld (hl),a			;4043   ; guarda: velocidad X de la bola, 1/65536
	inc hl			;4044
	ld a,000h		;4045
	sbc a,(hl)			;4047   ; menos, con el prestamo: velocidad X de la bola, 1/256 de casilla
	ld (hl),a			;4048   ; guarda: velocidad X de la bola, 1/256 de casilla
	inc hl			;4049
	ld a,000h		;404a
	sbc a,(hl)			;404c   ; menos, con el prestamo: velocidad X de la bola, casillas
	ld (hl),a			;404d   ; guarda: velocidad X de la bola, casillas
	inc hl			;404e
	ld a,(0c802h)		;404f   ; lee: velocidad X de la bola, 1/65536
	call son_bola_en_pared		;4052
	jp bola_en_y0		;4055
bola_en_x21:
	ld hl,0c7fch		;4058   ; HL -> X de la bola, 1/65536
	and a			;405b
	ld a,(029b1h)		;405c   ; lee: tope de la bola en X=21
	sbc a,(hl)			;405f   ; menos, con el prestamo: X de la bola, 1/65536
	inc hl			;4060
	ld a,(029b2h)		;4061   ; lee: tope de la bola en X=21
	sbc a,(hl)			;4064   ; menos, con el prestamo: X de la bola, 1/256 de casilla
	inc hl			;4065
	ld a,(029b3h)		;4066   ; lee: tope de la bola en X=21
	sbc a,(hl)			;4069   ; menos, con el prestamo: X de la bola, casillas
	inc hl			;406a
	jp p,bola_en_y0		;406b
	ld hl,0c7fch		;406e   ; HL -> X de la bola, 1/65536
	and a			;4071
	ld a,(029b4h)		;4072   ; lee: el doble de ese tope, para reflejarla
	sbc a,(hl)			;4075   ; menos, con el prestamo: X de la bola, 1/65536
	ld (0c7fch),a		;4076   ; guarda: X de la bola, 1/65536
	inc hl			;4079
	ld a,(029b5h)		;407a   ; lee: el doble de ese tope, para reflejarla
	sbc a,(hl)			;407d   ; menos, con el prestamo: X de la bola, 1/256 de casilla
	ld (0c7fdh),a		;407e   ; guarda: X de la bola, 1/256 de casilla
	inc hl			;4081
	ld a,(029b6h)		;4082   ; lee: el doble de ese tope, para reflejarla
	sbc a,(hl)			;4085   ; menos, con el prestamo: X de la bola, casillas
	ld (0c7feh),a		;4086   ; guarda: X de la bola, casillas
	inc hl			;4089
	ld hl,0c802h		;408a   ; HL -> velocidad X de la bola, 1/65536
	and a			;408d
	ld a,000h		;408e
	sbc a,(hl)			;4090   ; menos, con el prestamo: velocidad X de la bola, 1/65536
	ld (hl),a			;4091   ; guarda: velocidad X de la bola, 1/65536
	inc hl			;4092
	ld a,000h		;4093
	sbc a,(hl)			;4095   ; menos, con el prestamo: velocidad X de la bola, 1/256 de casilla
	ld (hl),a			;4096   ; guarda: velocidad X de la bola, 1/256 de casilla
	inc hl			;4097
	ld a,000h		;4098
	sbc a,(hl)			;409a   ; menos, con el prestamo: velocidad X de la bola, casillas
	ld (hl),a			;409b   ; guarda: velocidad X de la bola, casillas
	inc hl			;409c
	ld a,(0c802h)		;409d   ; lee: velocidad X de la bola, 1/65536
	call son_bola_en_pared		;40a0
bola_en_y0:
	ld b,0ffh		;40a3
	ld hl,029abh		;40a5   ; HL -> tope de la bola en X=0 y en Y=0
	and a			;40a8
	ld a,(0c7ffh)		;40a9   ; lee: Y de la bola, 1/65536
	sbc a,(hl)			;40ac   ; menos, con el prestamo: tope de la bola en X=0 y en Y=0
	inc hl			;40ad
	ld a,(0c800h)		;40ae   ; lee: Y de la bola, 1/256 de casilla
	sbc a,(hl)			;40b1   ; menos, con el prestamo: tope de la bola en X=0 y en Y=0
	inc hl			;40b2
	ld a,(0c801h)		;40b3   ; lee: Y de la bola, casillas
	sbc a,(hl)			;40b6   ; menos, con el prestamo: tope de la bola en X=0 y en Y=0
	inc hl			;40b7
	jp p,bola_en_y55		;40b8
	ld hl,0c7fdh		;40bb   ; entre los dos postes?
	and a			;40be
	ld a,(0014eh)		;40bf   ; lee: porteria de Y=0: X del poste de mas X, 1/256 de casilla
	sbc a,(hl)			;40c2   ; menos, con el prestamo: X de la bola, 1/256 de casilla
	inc hl			;40c3
	ld a,(0014fh)		;40c4   ; lee: porteria de Y=0: X del poste de mas X, casillas
	sbc a,(hl)			;40c7   ; menos, con el prestamo: X de la bola, casillas
	inc hl			;40c8
	jp m,ni_gol_ni_nada		;40c9
	ld hl,00154h		;40cc   ; HL -> porteria de Y=0: X del poste de menos X, 1/256 de casilla
	and a			;40cf
	ld a,(0c7fdh)		;40d0   ; lee: X de la bola, 1/256 de casilla
	sbc a,(hl)			;40d3   ; menos, con el prestamo: porteria de Y=0: X del poste de menos X, 1/256 de casilla
	inc hl			;40d4
	ld a,(0c7feh)		;40d5   ; lee: X de la bola, casillas
	sbc a,(hl)			;40d8   ; menos, con el prestamo: porteria de Y=0: X del poste de menos X, casillas
	inc hl			;40d9
	jp m,ni_gol_ni_nada		;40da
	ld hl,00126h		;40dd   ; gol en la porteria de Y=0
	ld (hl),b			;40e0   ; guarda: la bola ha entrado entre los postes de Y=0 en este cuadro
ni_gol_ni_nada:
	jp p,sigue_1		;40e1
	ld hl,0c7ffh		;40e4   ; no hay gol: rebota en el fondo
	and a			;40e7
	ld a,(029aeh)		;40e8   ; lee: el doble de ese tope, para reflejarla
	sbc a,(hl)			;40eb   ; menos, con el prestamo: Y de la bola, 1/65536
	ld (0c7ffh),a		;40ec   ; guarda: Y de la bola, 1/65536
	inc hl			;40ef
	ld a,(029afh)		;40f0   ; lee: el doble de ese tope, para reflejarla
	sbc a,(hl)			;40f3   ; menos, con el prestamo: Y de la bola, 1/256 de casilla
	ld (0c800h),a		;40f4   ; guarda: Y de la bola, 1/256 de casilla
	inc hl			;40f7
	ld a,(029b0h)		;40f8   ; lee: el doble de ese tope, para reflejarla
	sbc a,(hl)			;40fb   ; menos, con el prestamo: Y de la bola, casillas
	ld (0c801h),a		;40fc   ; guarda: Y de la bola, casillas
	inc hl			;40ff
	ld hl,0c805h		;4100   ; HL -> velocidad Y de la bola, 1/65536
	and a			;4103
	ld a,000h		;4104
	sbc a,(hl)			;4106   ; menos, con el prestamo: velocidad Y de la bola, 1/65536
	ld (hl),a			;4107   ; guarda: velocidad Y de la bola, 1/65536
	inc hl			;4108
	ld a,000h		;4109
	sbc a,(hl)			;410b   ; menos, con el prestamo: velocidad Y de la bola, 1/256 de casilla
	ld (hl),a			;410c   ; guarda: velocidad Y de la bola, 1/256 de casilla
	inc hl			;410d
	ld a,000h		;410e
	sbc a,(hl)			;4110   ; menos, con el prestamo: velocidad Y de la bola, casillas
	ld (hl),a			;4111   ; guarda: velocidad Y de la bola, casillas
	inc hl			;4112
	ld a,(0c805h)		;4113   ; lee: velocidad Y de la bola, 1/65536
	call son_bola_en_pared		;4116
sigue_1:
	jp choque_de_naves		;4119
bola_en_y55:
	ld hl,0c7ffh		;411c   ; HL -> Y de la bola, 1/65536
	and a			;411f
	ld a,(029a5h)		;4120   ; lee: tope de la bola en Y=55
	sbc a,(hl)			;4123   ; menos, con el prestamo: Y de la bola, 1/65536
	inc hl			;4124
	ld a,(029a6h)		;4125   ; lee: tope de la bola en Y=55
	sbc a,(hl)			;4128   ; menos, con el prestamo: Y de la bola, 1/256 de casilla
	inc hl			;4129
	ld a,(029a7h)		;412a   ; lee: tope de la bola en Y=55
	sbc a,(hl)			;412d   ; menos, con el prestamo: Y de la bola, casillas
	inc hl			;412e
	jp p,choque_de_naves		;412f
	ld hl,0c7fdh		;4132   ; HL -> X de la bola, 1/256 de casilla
	and a			;4135
	ld a,(0015ah)		;4136   ; lee: porteria de Y=55: X del poste de mas X, 1/256 de casilla
	sbc a,(hl)			;4139   ; menos, con el prestamo: X de la bola, 1/256 de casilla
	inc hl			;413a
	ld a,(0015bh)		;413b   ; lee: porteria de Y=55: X del poste de mas X, casillas
	sbc a,(hl)			;413e   ; menos, con el prestamo: X de la bola, casillas
	inc hl			;413f
	jp m,ni_gol_ni_nada_2		;4140
	ld hl,00160h		;4143   ; HL -> porteria de Y=55: X del poste de menos X, 1/256 de casilla
	and a			;4146
	ld a,(0c7fdh)		;4147   ; lee: X de la bola, 1/256 de casilla
	sbc a,(hl)			;414a   ; menos, con el prestamo: porteria de Y=55: X del poste de menos X, 1/256 de casilla
	inc hl			;414b
	ld a,(0c7feh)		;414c   ; lee: X de la bola, casillas
	sbc a,(hl)			;414f   ; menos, con el prestamo: porteria de Y=55: X del poste de menos X, casillas
	inc hl			;4150
	jp m,ni_gol_ni_nada_2		;4151
	ld hl,00127h		;4154   ; gol en la porteria de Y=55
	ld (hl),b			;4157   ; guarda: la bola ha entrado entre los postes de Y=55 en este cuadro
ni_gol_ni_nada_2:
	jp p,choque_de_naves		;4158
	ld hl,0c7ffh		;415b   ; no hay gol: rebota
	and a			;415e
	ld a,(029a8h)		;415f   ; lee: el doble de ese tope, para reflejarla
	sbc a,(hl)			;4162   ; menos, con el prestamo: Y de la bola, 1/65536
	ld (0c7ffh),a		;4163   ; guarda: Y de la bola, 1/65536
	inc hl			;4166
	ld a,(029a9h)		;4167   ; lee: el doble de ese tope, para reflejarla
	sbc a,(hl)			;416a   ; menos, con el prestamo: Y de la bola, 1/256 de casilla
	ld (0c800h),a		;416b   ; guarda: Y de la bola, 1/256 de casilla
	inc hl			;416e
	ld a,(029aah)		;416f   ; lee: el doble de ese tope, para reflejarla
	sbc a,(hl)			;4172   ; menos, con el prestamo: Y de la bola, casillas
	ld (0c801h),a		;4173   ; guarda: Y de la bola, casillas
	inc hl			;4176
	ld hl,0c805h		;4177   ; HL -> velocidad Y de la bola, 1/65536
	and a			;417a
	ld a,000h		;417b
	sbc a,(hl)			;417d   ; menos, con el prestamo: velocidad Y de la bola, 1/65536
	ld (hl),a			;417e   ; guarda: velocidad Y de la bola, 1/65536
	inc hl			;417f
	ld a,000h		;4180
	sbc a,(hl)			;4182   ; menos, con el prestamo: velocidad Y de la bola, 1/256 de casilla
	ld (hl),a			;4183   ; guarda: velocidad Y de la bola, 1/256 de casilla
	inc hl			;4184
	ld a,000h		;4185
	sbc a,(hl)			;4187   ; menos, con el prestamo: velocidad Y de la bola, casillas
	ld (hl),a			;4188   ; guarda: velocidad Y de la bola, casillas
	inc hl			;4189
	ld a,(0c805h)		;418a   ; lee: velocidad Y de la bola, 1/65536
	call son_bola_en_pared		;418d

; ----------------------------------------------------------------------
; ===== CHOQUE DE NAVES =====
; ----------------------------------------------------------------------
choque_de_naves:		; A menos de una casilla la una de la otra se cambian posicion y velocidad, separadas una casilla
	ld a,(0c808h)		;4190   ; lee: de la nave 1 a la 2: por que lado cae, 0 a 3
	ld (00123h),a		;4193   ; guarda: lado de la nave 2 visto desde la 1, en el cuadro anterior
	ld a,(0c80fh)		;4196   ; lee: de la nave 1 a la bola: por que lado cae, 0 a 3
	ld (00124h),a		;4199   ; guarda: lado de la bola visto desde la nave 1, en el cuadro anterior
	ld a,(0c816h)		;419c   ; lee: de la bola a la nave 2: por que lado cae, 0 a 3
	ld (00125h),a		;419f   ; guarda: lado de la nave 2 visto desde la bola, en el cuadro anterior
	ld c,000h		;41a2
	ld a,(00106h)		;41a4   ; lee: cuadros, un byte que da la vuelta
	rra			;41a7
	jr nc,en_el_otro_orden		;41a8   ; las dos distancias a la bola, un cuadro en un orden y otro en el otro
	call mide_bola_nave2		;41aa
	call mide_nave1_bola		;41ad
	jr naves_encima		;41b0
en_el_otro_orden:
	call mide_nave1_bola		;41b2
	call mide_bola_nave2		;41b5
naves_encima:
	push bc			;41b8
	call nave1_a_nave2		;41b9
	pop bc			;41bc
	ld a,(0c80ah)		;41bd   ; lee: de la nave 1 a la 2: distancia por el eje mas largo, casillas
	and a			;41c0
	jp nz,mira_si_hay_gol		;41c1   ; no se tocan
	ld a,(00123h)		;41c4   ; lee: lado de la nave 2 visto desde la 1, en el cuadro anterior
	ld b,a			;41c7
	ld a,(0c808h)		;41c8   ; lee: de la nave 1 a la 2: por que lado cae, 0 a 3
	xor b			;41cb   ; si el lado ha cambiado entre medias se usa el nuevo
	srl a		;41cc
	ld a,(00123h)		;41ce   ; lee: lado de la nave 2 visto desde la 1, en el cuadro anterior
	jr nc,en_que_eje		;41d1
	ld a,(0c808h)		;41d3   ; lee: de la nave 1 a la 2: por que lado cae, 0 a 3
en_que_eje:
	srl a		;41d6
	ld c,a			;41d8
	jp nc,choque_de_frente		;41d9   ; se tocan de frente
	push bc			;41dc
	ld hl,0c700h		;41dd   ; se tocan de lado: las X, cambiadas
	ld de,02641h		;41e0   ; DE -> borrador A, byte 0
	ld bc,00003h		;41e3
	ldir		;41e6
	pop bc			;41e8
	push bc			;41e9
	ld hl,0c77eh		;41ea   ; HL -> X de la nave 2, 1/65536
	ld de,0c700h		;41ed   ; DE -> X de la nave 1, 1/65536
	ld bc,00003h		;41f0
	ldir		;41f3
	pop bc			;41f5
	push bc			;41f6
	ld hl,02641h		;41f7   ; HL -> borrador A, byte 0
	ld de,0c77eh		;41fa   ; DE -> X de la nave 2, 1/65536
	ld bc,00003h		;41fd
	ldir		;4200
	pop bc			;4202
	ld a,c			;4203
	and a			;4204
	jr nz,separalas_al_reves		;4205
	ld a,(0c702h)		;4207   ; lee: X de la nave 1, casillas
	dec a			;420a
	ld (0c702h),a		;420b   ; guarda: X de la nave 1, casillas
	ld a,(0c780h)		;420e   ; lee: X de la nave 2, casillas
	inc a			;4211
	ld (0c780h),a		;4212   ; guarda: X de la nave 2, casillas
	jr cambia_las_velocidades_x		;4215
separalas_al_reves:
	ld a,(0c702h)		;4217   ; lee: X de la nave 1, casillas
	inc a			;421a
	ld (0c702h),a		;421b   ; guarda: X de la nave 1, casillas
	ld a,(0c780h)		;421e   ; lee: X de la nave 2, casillas
	dec a			;4221
	ld (0c780h),a		;4222   ; guarda: X de la nave 2, casillas
cambia_las_velocidades_x:
	push bc			;4225
	ld hl,0c706h		;4226   ; HL -> velocidad X de la nave 1, 1/65536
	ld de,02641h		;4229   ; DE -> borrador A, byte 0
	ld bc,00003h		;422c
	ldir		;422f
	pop bc			;4231
	push bc			;4232
	ld hl,0c784h		;4233   ; HL -> velocidad X de la nave 2, 1/65536
	ld de,0c706h		;4236   ; DE -> velocidad X de la nave 1, 1/65536
	ld bc,00003h		;4239
	ldir		;423c
	pop bc			;423e
	push bc			;423f
	ld hl,02641h		;4240   ; HL -> borrador A, byte 0
	ld de,0c784h		;4243   ; DE -> velocidad X de la nave 2, 1/65536
	ld bc,00003h		;4246
	ldir		;4249
	pop bc			;424b
	ld hl,0c784h		;424c   ; HL -> velocidad X de la nave 2, 1/65536
	and a			;424f   ; con que fuerza ha sido
	ld a,(0c706h)		;4250   ; lee: velocidad X de la nave 1, 1/65536
	sbc a,(hl)			;4253   ; menos, con el prestamo: velocidad X de la nave 2, 1/65536
	ld (02641h),a		;4254   ; guarda: borrador A, byte 0
	inc hl			;4257
	ld a,(0c707h)		;4258   ; lee: velocidad X de la nave 1, 1/256 de casilla
	sbc a,(hl)			;425b   ; menos, con el prestamo: velocidad X de la nave 2, 1/256 de casilla
	ld (02642h),a		;425c   ; guarda: borrador A, byte 1
	inc hl			;425f
	ld a,(0c708h)		;4260   ; lee: velocidad X de la nave 1, casillas
	sbc a,(hl)			;4263   ; menos, con el prestamo: velocidad X de la nave 2, casillas
	ld (02643h),a		;4264   ; guarda: borrador A, byte 2
	inc hl			;4267
	jp suena_el_choque		;4268
choque_de_frente:		; Lo mismo en Y
	push bc			;426b
	ld hl,0c703h		;426c   ; HL -> Y de la nave 1, 1/65536
	ld de,02641h		;426f   ; DE -> borrador A, byte 0
	ld bc,00003h		;4272
	ldir		;4275
	pop bc			;4277
	push bc			;4278
	ld hl,0c781h		;4279   ; HL -> Y de la nave 2, 1/65536
	ld de,0c703h		;427c   ; DE -> Y de la nave 1, 1/65536
	ld bc,00003h		;427f
	ldir		;4282
	pop bc			;4284
	push bc			;4285
	ld hl,02641h		;4286   ; HL -> borrador A, byte 0
	ld de,0c781h		;4289   ; DE -> Y de la nave 2, 1/65536
	ld bc,00003h		;428c
	ldir		;428f
	pop bc			;4291
	ld a,c			;4292
	and a			;4293
	jr nz,separalas_al_reves_y		;4294
	ld a,(0c705h)		;4296   ; lee: Y de la nave 1, casillas
	dec a			;4299
	ld (0c705h),a		;429a   ; guarda: Y de la nave 1, casillas
	ld a,(0c783h)		;429d   ; lee: Y de la nave 2, casillas
	inc a			;42a0
	ld (0c783h),a		;42a1   ; guarda: Y de la nave 2, casillas
	jr cambia_las_velocidades_y		;42a4
separalas_al_reves_y:
	ld a,(0c705h)		;42a6   ; lee: Y de la nave 1, casillas
	inc a			;42a9
	ld (0c705h),a		;42aa   ; guarda: Y de la nave 1, casillas
	ld a,(0c783h)		;42ad   ; lee: Y de la nave 2, casillas
	dec a			;42b0
	ld (0c783h),a		;42b1   ; guarda: Y de la nave 2, casillas
cambia_las_velocidades_y:
	push bc			;42b4
	ld hl,0c709h		;42b5   ; HL -> velocidad Y de la nave 1, 1/65536
	ld de,02641h		;42b8   ; DE -> borrador A, byte 0
	ld bc,00003h		;42bb
	ldir		;42be
	pop bc			;42c0
	push bc			;42c1
	ld hl,0c787h		;42c2   ; HL -> velocidad Y de la nave 2, 1/65536
	ld de,0c709h		;42c5   ; DE -> velocidad Y de la nave 1, 1/65536
	ld bc,00003h		;42c8
	ldir		;42cb
	pop bc			;42cd
	push bc			;42ce
	ld hl,02641h		;42cf   ; HL -> borrador A, byte 0
	ld de,0c787h		;42d2   ; DE -> velocidad Y de la nave 2, 1/65536
	ld bc,00003h		;42d5
	ldir		;42d8
	pop bc			;42da
	ld hl,0c787h		;42db   ; HL -> velocidad Y de la nave 2, 1/65536
	and a			;42de
	ld a,(0c709h)		;42df   ; lee: velocidad Y de la nave 1, 1/65536
	sbc a,(hl)			;42e2   ; menos, con el prestamo: velocidad Y de la nave 2, 1/65536
	ld (02641h),a		;42e3   ; guarda: borrador A, byte 0
	inc hl			;42e6
	ld a,(0c70ah)		;42e7   ; lee: velocidad Y de la nave 1, 1/256 de casilla
	sbc a,(hl)			;42ea   ; menos, con el prestamo: velocidad Y de la nave 2, 1/256 de casilla
	ld (02642h),a		;42eb   ; guarda: borrador A, byte 1
	inc hl			;42ee
	ld a,(0c70bh)		;42ef   ; lee: velocidad Y de la nave 1, casillas
	sbc a,(hl)			;42f2   ; menos, con el prestamo: velocidad Y de la nave 2, casillas
	ld (02643h),a		;42f3   ; guarda: borrador A, byte 2
	inc hl			;42f6
suena_el_choque:
	ld a,(02641h)		;42f7   ; lee: borrador A, byte 0
	call son_choque_de_naves		;42fa
	ld c,0ffh		;42fd   ; y otra vuelta, por si siguen encima

; ----------------------------------------------------------------------
; ===== GOL: UNO, DOS O TRES PUNTOS =====
; Cuentan las casillas que hay de la nave que marca a la porteria en el momento en que la bola entra. Da igual quien la tocara el ultimo y
; desde donde: por la porteria de Y=55 siempre marca la nave 1 y por la de Y=0 siempre la 2.
; ----------------------------------------------------------------------
mira_si_hay_gol:
	ld a,c			;42ff
	and a			;4300
	jp nz,choque_de_naves		;4301   ; han chocado: a medirlo todo otra vez
	ld a,(00103h)		;4304   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	and 080h		;4307   ; solo mientras se juega
	jp z,y_las_distancias		;4309
	ld a,(0c801h)		;430c   ; lee: Y de la bola, casillas
	or a			;430f
	jp p,fondo_de_y55		;4310   ; la bola aun no ha pasado de Y=0
	ld a,(00126h)		;4313   ; lee: la bola ha entrado entre los postes de Y=0 en este cuadro
	or a			;4316
	jp z,no_hay_gol		;4317
	ld b,001h		;431a
	ld a,(0c783h)		;431c   ; lee: Y de la nave 2, casillas
	cp 003h		;431f   ; a menos de 3 casillas del fondo, un punto
	jp c,gol_de_la_2		;4321
	inc b			;4324
	cp 010h		;4325   ; a menos de 16, dos
	jp c,gol_de_la_2		;4327
	inc b			;432a   ; y desde mas lejos, tres
gol_de_la_2:
	ld hl,00165h		;432b   ; HL -> puntos del gol
	ld (hl),b			;432e   ; guarda: puntos del gol
	ld a,(00103h)		;432f   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	or 010h		;4332   ; estado: gol de la 2; ya no se juega
	and 07fh		;4334
	ld (00103h),a		;4336   ; guarda: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	call musica_gol_2		;4339
no_hay_gol:
	jp y_las_distancias		;433c
fondo_de_y55:
	cp 037h		;433f   ; 55 casillas
	jp c,y_las_distancias		;4341
	ld a,(00127h)		;4344   ; lee: la bola ha entrado entre los postes de Y=55 en este cuadro
	or a			;4347
	jp z,y_las_distancias		;4348
	ld b,003h		;434b
	ld a,(0c705h)		;434d   ; lee: Y de la nave 1, casillas
	cp 027h		;4350   ; a mas de 16 del fondo (Y menor que 39), tres
	jp c,gol_de_la_1		;4352
	dec b			;4355
	cp 034h		;4356   ; a mas de 3 (Y menor que 52), dos
	jp c,gol_de_la_1		;4358
	dec b			;435b
gol_de_la_1:
	ld hl,00165h		;435c   ; HL -> puntos del gol
	ld (hl),b			;435f   ; guarda: puntos del gol
	ld a,(00103h)		;4360   ; lee: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	or 020h		;4363   ; estado: gol de la 1
	and 07fh		;4365
	ld (00103h),a		;4367   ; guarda: estado del programa: 01 titulo, 02 opciones, 04 saque, 08 final, 10 gol de la 2, 20 gol de la 1, 40 prorroga, 80 se juega
	call musica_gol_1		;436a
y_las_distancias:
	xor a			;436d
	ld (00126h),a		;436e   ; guarda: la bola ha entrado entre los postes de Y=0 en este cuadro
	ld (00127h),a		;4371   ; guarda: la bola ha entrado entre los postes de Y=55 en este cuadro
	jp distancias_a_los_postes		;4374

; ----------------------------------------------------------------------
; DATOS dibujo_vars: Variables del dibujo
;   0x4377..0x4384  (13 bytes)
DATA_dibujo_vars:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4377  .............

; ======================================================================
; CODIGO 0x4384..0x44eb  (359 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL DIBUJO: DOS VISTAS EN PERSPECTIVA =====
; Cada vista son 40 lineas de suelo (5 filas de letras) y 8 de cielo por si asoma un poste. Se monta en un bufer de 0xC000 a 0xC5FF y se
; vuelca entera a los patrones de la VRAM: 0x0400 la vista 1, 0x1100 la 2. Las naves y la bola son sprites.
; El suelo no se calcula: esta dibujado. Hay 20 bandas de 2 lineas; de cada una, un trozo de tablero de ajedrez en cuatro desplazamientos
; (0x82A6 a 0xBBB9, 14,2 KB). Dibujar la vista es elegir en cada banda por donde empezar a copiar 32 bytes y si van al derecho o en negativo.
; ----------------------------------------------------------------------
dibuja_todo:
	ld a,(0c70dh)		;4384   ; lee: la bola y la nave 1: 1 nada, 0 la lleva, FF la acaba de empujar
	or a			;4387
	jp nz,la_lleva_la_2		;4388   ; la bola lleva el color de quien la tiene
	ld e,00dh		;438b   ; magenta: la nave 1
	jp vista_1		;438d
la_lleva_la_2:
	ld a,(0c78bh)		;4390   ; lee: la bola y la nave 2: 1 nada, 0 la lleva, FF la acaba de empujar
	or a			;4393
	jp nz,no_la_lleva_nadie		;4394
	ld e,009h		;4397   ; rojo claro: la nave 2
	jp vista_1		;4399
no_la_lleva_nadie:
	ld e,00ah		;439c   ; amarillo
vista_1:
	ld a,e			;439e
	ld (04383h),a		;439f   ; guarda: color de la bola: D nave 1, 9 nave 2, A suelta
	call suelo_1		;43a2   ; el suelo, en el bufer
	call cosas_1		;43a5   ; los postes en el bufer, y los sprites
	ld hl,00500h		;43a8   ; VRAM 0x0500: patrones, fila 5, columna 0
	call vuelca_la_vista		;43ab   ; y a la pantalla
	ld a,(0c717h)		;43ae   ; lee: la nave 1 ha marcado o ha ganado: luces en su vista
	or a			;43b1
	jp z,apaga_las_luces		;43b2   ; no hay luces
	ld a,(04377h)		;43b5   ; lee: luces del gol en la vista 1
	and 003h		;43b8
	cp 002h		;43ba
	jp nc,luces_del_cielo		;43bc
	ld a,002h		;43bf
	ld (04377h),a		;43c1   ; guarda: luces del gol en la vista 1
	ld a,001h		;43c4
	ld (04379h),a		;43c6   ; guarda: cuadros hasta el siguiente cambio de luces, vista 1
	ld hl,02500h		;43c9   ; VRAM 0x2500: colores, fila 5, columna 0
	ld bc,00500h		;43cc
	ld e,0d6h		;43cf   ; empieza el gol: el suelo, magenta
	di			;43d1   ; sin interrupciones: la direccion del VDP va en dos mitades
	call rellena_vram		;43d2   ; bC bytes E desde la direccion HL de la VRAM
	ei			;43d5
luces_del_cielo:
	ld hl,04379h		;43d6   ; HL -> cuadros hasta el siguiente cambio de luces, vista 1
	dec (hl)			;43d9   ; uno menos: cuadros hasta el siguiente cambio de luces, vista 1
	jp nz,luces_1_hechas		;43da
	ld a,003h		;43dd   ; cambia cada tres vueltas del dibujo
	ld (04379h),a		;43df   ; guarda: cuadros hasta el siguiente cambio de luces, vista 1
	ld a,004h		;43e2
	ld hl,04377h		;43e4   ; HL -> luces del gol en la vista 1
	xor (hl)			;43e7   ; comparado con: luces del gol en la vista 1
	ld (hl),a			;43e8   ; guarda: luces del gol en la vista 1
	and 004h		;43e9
	jp nz,cielo_magenta		;43eb
	ld e,0ddh		;43ee
	jp pinta_el_cielo		;43f0
cielo_magenta:
	ld e,0d6h		;43f3
pinta_el_cielo:
	ld hl,02100h		;43f5   ; VRAM 0x2100: colores, fila 1, columna 0
	ld bc,00400h		;43f8
	di			;43fb   ; sin interrupciones: la direccion del VDP va en dos mitades
	call rellena_vram		;43fc   ; bC bytes E desde la direccion HL de la VRAM
	ei			;43ff
luces_1_hechas:
	jp vista_2		;4400
apaga_las_luces:
	ld a,(04377h)		;4403   ; lee: luces del gol en la vista 1
	and 003h		;4406
	jp z,vista_2		;4408
	ld hl,02100h		;440b   ; VRAM 0x2100: colores, fila 1, columna 0
	ld e,0f4h		;440e
	ld bc,00300h		;4410   ; cielo: tres filas de azul
	di			;4413   ; sin interrupciones: la direccion del VDP va en dos mitades
	call rellena_vram		;4414   ; bC bytes E desde la direccion HL de la VRAM
	ld hl,02400h		;4417   ; el horizonte
	call horizonte		;441a   ; una fila de letras
	ld hl,02500h		;441d   ; y el suelo, verde
	ld e,0f2h		;4420
	ld bc,00500h		;4422
	call rellena_vram		;4425   ; bC bytes E desde la direccion HL de la VRAM
	ei			;4428
	xor a			;4429
	ld (04377h),a		;442a   ; guarda: luces del gol en la vista 1
vista_2:		; Todo otra vez para la nave 2
	call suelo_2		;442d   ; lo mismo para la nave 2
	call cosas_2		;4430   ; lo que ve la nave 2
	ld hl,01200h		;4433   ; VRAM 0x1200: patrones, fila 18, columna 0
	call vuelca_la_vista		;4436   ; del bufer a la VRAM (HL)
	ld a,(0c795h)		;4439   ; lee: la nave 2 ha marcado o ha ganado: luces en su vista
	or a			;443c
	jp z,apaga_las_luces_2		;443d
	ld a,(04378h)		;4440   ; lee: luces del gol en la vista 2
	and 003h		;4443
	cp 002h		;4445
	jp nc,luces_del_cielo_2		;4447
	ld a,002h		;444a
	ld (04378h),a		;444c   ; guarda: luces del gol en la vista 2
	ld a,001h		;444f
	ld (0437ah),a		;4451   ; guarda: cuadros hasta el siguiente cambio de luces, vista 2
	ld hl,03200h		;4454   ; VRAM 0x3200: colores, fila 18, columna 0
	ld bc,00500h		;4457   ; empieza el gol: el suelo, rojo
	ld e,089h		;445a
	di			;445c   ; sin interrupciones: la direccion del VDP va en dos mitades
	call rellena_vram		;445d   ; bC bytes E desde la direccion HL de la VRAM
	ei			;4460
luces_del_cielo_2:
	ld hl,0437ah		;4461   ; HL -> cuadros hasta el siguiente cambio de luces, vista 2
	dec (hl)			;4464   ; uno menos: cuadros hasta el siguiente cambio de luces, vista 2
	jp nz,luces_2_hechas		;4465
	ld a,003h		;4468
	ld (0437ah),a		;446a   ; guarda: cuadros hasta el siguiente cambio de luces, vista 2
	ld a,004h		;446d
	ld hl,04378h		;446f   ; HL -> luces del gol en la vista 2
	xor (hl)			;4472   ; comparado con: luces del gol en la vista 2
	ld (hl),a			;4473   ; guarda: luces del gol en la vista 2
	and 004h		;4474
	jp nz,cielo_rojo		;4476
	ld e,088h		;4479
	jp pinta_el_cielo_2		;447b
cielo_rojo:
	ld e,089h		;447e
pinta_el_cielo_2:
	ld hl,02e00h		;4480   ; VRAM 0x2E00: colores, fila 14, columna 0
	ld bc,00400h		;4483
	di			;4486   ; sin interrupciones: la direccion del VDP va en dos mitades
	call rellena_vram		;4487   ; bC bytes E desde la direccion HL de la VRAM
	ei			;448a
luces_2_hechas:
	jp dibujado		;448b
apaga_las_luces_2:
	ld a,(04378h)		;448e   ; lee: luces del gol en la vista 2
	and 003h		;4491
	jp z,dibujado		;4493
	ld hl,02e00h		;4496   ; VRAM 0x2E00: colores, fila 14, columna 0
	ld e,0f4h		;4499
	ld bc,00300h		;449b
	di			;449e   ; sin interrupciones: la direccion del VDP va en dos mitades
	call rellena_vram		;449f   ; bC bytes E desde la direccion HL de la VRAM
	ld hl,03100h		;44a2   ; VRAM 0x3100: colores, fila 17, columna 0
	call horizonte		;44a5   ; una fila de letras
	ld hl,03200h		;44a8   ; VRAM 0x3200: colores, fila 18, columna 0
	ld e,0f2h		;44ab
	ld bc,00500h		;44ad
	call rellena_vram		;44b0   ; bC bytes E desde la direccion HL de la VRAM
	ei			;44b3
	xor a			;44b4
	ld (04378h),a		;44b5   ; guarda: luces del gol en la vista 2
dibujado:
	ret			;44b8
vuelca_la_vista:		; Del bufer a la VRAM (HL): 5 filas, o 6 si hay postes que asoman por el cielo
	di			;44b9   ; con la interrupcion cortada: nadie toca la direccion del VDP a medias
	ld a,(0014ch)		;44ba   ; lee: la fila de cielo del bufer tiene postes: hay que volcarla
	or a			;44bd
	jp z,sin_cielo		;44be
	ld de,0c000h		;44c1   ; DE -> bufer de la vista: patrones que iran a la VRAM
	ld c,006h		;44c4
	dec h			;44c6   ; una fila mas arriba
	jp pon_la_direccion		;44c7
sin_cielo:
	ld de,0c100h		;44ca   ; DE -> bufer de la vista: patrones que iran a la VRAM
	ld c,005h		;44cd
pon_la_direccion:
	ld a,l			;44cf
	out (099h),a		;44d0
	ld a,h			;44d2
	or 040h		;44d3   ; el bit 6: para escribir
	out (099h),a		;44d5
	ex de,hl			;44d7
	ld e,c			;44d8
	ld bc,00098h		;44d9   ; 256 bytes por el puerto 0x98
una_fila:
	outi		;44dc
	jp nz,una_fila		;44de
	dec e			;44e1
	jp nz,una_fila		;44e2
	xor a			;44e5
	ld (0014ch),a		;44e6   ; el siguiente dibujo empieza sin postes
	ei			;44e9
	ret			;44ea

; ----------------------------------------------------------------------
; DATOS suelo_segun_el_giro: Segun hacia donde mira la nave: si la fraccion de
;   cada eje va del reves (00 o FF) y a cuantas casillas queda cada pared
;   0x44eb..0x44f7  (12 bytes)
DATA_suelo_segun_el_giro:
	defb 000h,0ffh,0ffh,000h	; 44eb
	defb 0ffh,0ffh,000h,000h	; 44ef
	defb 02fh,00dh	; 44f3
	defb 00ch,02eh	; 44f5

; ----------------------------------------------------------------------
; DATOS suelo_vars: Casilla de la nave en cada eje, casillas hasta la pared y
;   fraccion
;   0x44f7..0x44fb  (4 bytes)
DATA_suelo_vars:
	defb 000h,000h,000h,000h	; 44f7

; ======================================================================
; CODIGO 0x44fb..0x516f  (3188 bytes)
; ======================================================================


suelo_1:		; Prepara y copia el suelo que ve la nave 1
	ld d,000h		;44fb
	ld a,(0c70ch)		;44fd   ; lee: hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	and 003h		;4500
	ld c,a			;4502
	rra			;4503
	jp nc,mira_de_frente		;4504   ; impar: mira de costado, y el eje de lado es Y
	ld a,(0c704h)		;4507   ; lee: Y de la nave 1, 1/256 de casilla
	ld e,c			;450a
	ld hl,044ebh		;450b
	add hl,de			;450e
	xor (hl)			;450f   ; si mira al reves, la fraccion tambien
	ld (044fah),a		;4510   ; guarda: fraccion de casilla en el eje de lado
	ld a,(0c705h)		;4513   ; lee: Y de la nave 1, casillas
	ld (044f7h),a		;4516   ; guarda: casilla de la nave en el eje de lado
	ld a,(0c702h)		;4519   ; lee: X de la nave 1, casillas
	ld (044f8h),a		;451c   ; guarda: casilla de la nave en el eje de frente
	ld a,(0c701h)		;451f   ; lee: X de la nave 1, 1/256 de casilla
	jp filas_de_las_rayas		;4522
mira_de_frente:
	ld a,(0c701h)		;4525   ; lee: X de la nave 1, 1/256 de casilla
	ld e,c			;4528
	ld hl,044ebh		;4529
	add hl,de			;452c
	xor (hl)			;452d
	ld (044fah),a		;452e   ; guarda: fraccion de casilla en el eje de lado
	ld a,(0c702h)		;4531   ; lee: X de la nave 1, casillas
	ld (044f7h),a		;4534   ; guarda: casilla de la nave en el eje de lado
	ld a,(0c705h)		;4537   ; lee: Y de la nave 1, casillas
	ld (044f8h),a		;453a   ; guarda: casilla de la nave en el eje de frente
	ld a,(0c704h)		;453d   ; lee: Y de la nave 1, 1/256 de casilla
filas_de_las_rayas:
	ld e,c			;4540
	ld hl,044efh		;4541
	add hl,de			;4544
	xor (hl)			;4545
	ld hl,07656h		;4546   ; tabla de distancia a fila de pantalla
	ld e,a			;4549
	add hl,de			;454a
	ld de,0437bh		;454b   ; DE -> fila de pantalla de cada raya del suelo, de la mas cercana a la mas lejana (+0)
	ld b,007h		;454e   ; las siete casillas que se ven
una_raya:
	ld a,(hl)			;4550
	srl a		;4551   ; la tabla va en cuartos de linea
	srl a		;4553
	ld (de),a			;4555
	inc de			;4556
	inc h			;4557   ; una casilla mas lejos: 256 mas adelante en la tabla
	djnz una_raya		;4558
	ld d,000h		;455a
	ld a,(0c70ch)		;455c   ; lee: hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	ld b,a			;455f
	and 002h		;4560
	jp nz,mira_al_reves		;4562   ; mira hacia menos X o menos Y
	ld e,b			;4565
	ld hl,044f3h		;4566
	add hl,de			;4569
	ld a,(044f8h)		;456a   ; lee: casilla de la nave en el eje de frente
	sub (hl)			;456d   ; casillas hasta la pared del fondo
	jp cuanto_suelo_queda		;456e
mira_al_reves:
	ld a,007h		;4571
	ld hl,044f8h		;4573   ; HL -> casilla de la nave en el eje de frente
	sub (hl)			;4576   ; menos: casilla de la nave en el eje de frente
cuanto_suelo_queda:
	dec a			;4577
	ld (044f9h),a		;4578   ; guarda: casillas de suelo que quedan antes de la pared
	ld a,(044fah)		;457b   ; lee: fraccion de casilla en el eje de lado
	cpl			;457e
	ld l,a			;457f
	ld h,000h		;4580
	ld c,a			;4582
	ld b,000h		;4583
	sla c		;4585
	rl b		;4587
	add hl,bc			;4589
	ld b,h			;458a
	ld c,l			;458b
	ld hl,00080h		;458c   ; fases de cada linea: parten de la fraccion y crecen con la cercania
	call fases_vista_1		;458f   ; el suelo se abre en abanico
	ld a,(044f8h)		;4592   ; lee: casilla de la nave en el eje de frente
	and 001h		;4595
	jp nz,casilla_clara		;4597   ; el color de la casilla que se pisa: par o impar
	ld a,02fh		;459a   ; cpl
	jp pared_de_los_lados		;459c
casilla_clara:
	xor a			;459f   ; nop
pared_de_los_lados:
	ld (0516fh),a		;45a0   ; guarda: 00 (nop) o 2F (cpl): si la tira se copia al derecho o en negativo
	ld a,(0c70ch)		;45a3   ; lee: hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	and 001h		;45a6
	ld b,a			;45a8
	ld a,(0c70ch)		;45a9   ; lee: hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	rra			;45ac
	adc a,000h		;45ad
	and 001h		;45af
	jp z,lado_al_reves		;45b1   ; por que lado hay que contar las casillas
	ld a,(044f7h)		;45b4   ; lee: casilla de la nave en el eje de lado
	cp 008h		;45b7
	jp m,pared_cerca		;45b9   ; a menos de ocho casillas de la pared
	ld e,b			;45bc
	ld hl,044f5h		;45bd
	add hl,de			;45c0
	sub (hl)			;45c1
	jp p,lado_bajo		;45c2
	xor a			;45c5
lado_bajo:
	jp lado_bajo_listo		;45c6
pared_cerca:
	sub 008h		;45c9
lado_bajo_listo:
	jp que_trozo		;45cb
lado_al_reves:
	ld a,008h		;45ce
	ld hl,044f7h		;45d0   ; HL -> casilla de la nave en el eje de lado
	cp (hl)			;45d3   ; contra: casilla de la nave en el eje de lado
	jp p,pared_cerca_2		;45d4
	ld e,b			;45d7
	ld hl,044f5h		;45d8
	add hl,de			;45db
	ld a,(hl)			;45dc
	ld hl,044f7h		;45dd   ; HL -> casilla de la nave en el eje de lado
	sub (hl)			;45e0   ; menos: casilla de la nave en el eje de lado
	jp m,lado_al_reves_2		;45e1
	xor a			;45e4
lado_al_reves_2:
	jp que_trozo		;45e5
pared_cerca_2:
	ld hl,044f7h		;45e8   ; HL -> casilla de la nave en el eje de lado
	sub (hl)			;45eb   ; menos: casilla de la nave en el eje de lado
que_trozo:
	add a,007h		;45ec
	cp 007h		;45ee
	jp nz,junto_a_la_pared		;45f0   ; lejos de las paredes: solo importa si es par o impar
	ld a,(044f7h)		;45f3   ; lee: casilla de la nave en el eje de lado
	and 001h		;45f6
	jp nz,trozo_impar		;45f8
	ld a,007h		;45fb
	jp trozo_elegido		;45fd
trozo_impar:
	ld a,008h		;4600
trozo_elegido:
	jp y_a_copiar		;4602
junto_a_la_pared:
	jp c,cambia_el_color		;4605
	and a			;4608
	jp m,cambia_el_color		;4609
	jp y_a_copiar		;460c
cambia_el_color:
	inc a			;460f
	ld b,a			;4610
	ld a,(0516fh)		;4611   ; lee: 00 (nop) o 2F (cpl): si la tira se copia al derecho o en negativo
	xor 02fh		;4614
	ld (0516fh),a		;4616   ; guarda: 00 (nop) o 2F (cpl): si la tira se copia al derecho o en negativo
	ld a,b			;4619
y_a_copiar:
	ld b,a			;461a   ; B: que trozo de cada tira, de 0 a 15
	call bandas_1		;461b
	ret			;461e
suelo_2:		; Lo mismo para la nave 2
	ld d,000h		;461f
	ld a,(0c78ah)		;4621   ; lee: hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	and 003h		;4624
	ld c,a			;4626
	rra			;4627
	jp nc,mira_de_frente_2		;4628
	ld a,(0c782h)		;462b   ; lee: Y de la nave 2, 1/256 de casilla
	ld e,c			;462e
	ld hl,044ebh		;462f
	add hl,de			;4632
	xor (hl)			;4633
	ld (044fah),a		;4634   ; guarda: fraccion de casilla en el eje de lado
	ld a,(0c783h)		;4637   ; lee: Y de la nave 2, casillas
	ld (044f7h),a		;463a   ; guarda: casilla de la nave en el eje de lado
	ld a,(0c780h)		;463d   ; lee: X de la nave 2, casillas
	ld (044f8h),a		;4640   ; guarda: casilla de la nave en el eje de frente
	ld a,(0c77fh)		;4643   ; lee: X de la nave 2, 1/256 de casilla
	jp filas_de_las_rayas_2		;4646
mira_de_frente_2:
	ld a,(0c77fh)		;4649   ; lee: X de la nave 2, 1/256 de casilla
	ld e,c			;464c
	ld hl,044ebh		;464d
	add hl,de			;4650
	xor (hl)			;4651
	ld (044fah),a		;4652   ; guarda: fraccion de casilla en el eje de lado
	ld a,(0c780h)		;4655   ; lee: X de la nave 2, casillas
	ld (044f7h),a		;4658   ; guarda: casilla de la nave en el eje de lado
	ld a,(0c783h)		;465b   ; lee: Y de la nave 2, casillas
	ld (044f8h),a		;465e   ; guarda: casilla de la nave en el eje de frente
	ld a,(0c782h)		;4661   ; lee: Y de la nave 2, 1/256 de casilla
filas_de_las_rayas_2:
	ld e,c			;4664
	ld hl,044efh		;4665
	add hl,de			;4668
	xor (hl)			;4669
	ld hl,07656h		;466a
	ld e,a			;466d
	add hl,de			;466e
	ld de,0437bh		;466f   ; DE -> fila de pantalla de cada raya del suelo, de la mas cercana a la mas lejana (+0)
	ld b,007h		;4672
una_raya_2:
	ld a,(hl)			;4674
	srl a		;4675
	srl a		;4677
	ld (de),a			;4679
	inc de			;467a
	inc h			;467b
	djnz una_raya_2		;467c
	ld d,000h		;467e
	ld a,(0c78ah)		;4680   ; lee: hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	ld b,a			;4683
	and 002h		;4684
	jp nz,mira_al_reves_2		;4686
	ld e,b			;4689
	ld hl,044f3h		;468a
	add hl,de			;468d
	ld a,(044f8h)		;468e   ; lee: casilla de la nave en el eje de frente
	sub (hl)			;4691
	jp cuanto_suelo_queda_2		;4692
mira_al_reves_2:
	ld a,007h		;4695
	ld hl,044f8h		;4697   ; HL -> casilla de la nave en el eje de frente
	sub (hl)			;469a   ; menos: casilla de la nave en el eje de frente
cuanto_suelo_queda_2:
	dec a			;469b
	ld (044f9h),a		;469c   ; guarda: casillas de suelo que quedan antes de la pared
	ld a,(044fah)		;469f   ; lee: fraccion de casilla en el eje de lado
	cpl			;46a2
	ld l,a			;46a3
	ld h,000h		;46a4
	ld c,a			;46a6
	ld b,000h		;46a7
	sla c		;46a9
	rl b		;46ab
	add hl,bc			;46ad
	ld b,h			;46ae
	ld c,l			;46af
	ld hl,00080h		;46b0
	call fases_vista_2		;46b3
	ld a,(044f8h)		;46b6   ; lee: casilla de la nave en el eje de frente
	and 001h		;46b9
	jp nz,casilla_clara_2		;46bb
	ld a,02fh		;46be
	jp pared_de_los_lados_2		;46c0
casilla_clara_2:
	xor a			;46c3
pared_de_los_lados_2:
	ld (0516fh),a		;46c4   ; guarda: 00 (nop) o 2F (cpl): si la tira se copia al derecho o en negativo
	ld a,(0c78ah)		;46c7   ; lee: hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	and 001h		;46ca
	ld b,a			;46cc
	ld a,(0c78ah)		;46cd   ; lee: hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	rra			;46d0
	adc a,000h		;46d1
	and 001h		;46d3
	jp z,lado_al_reves_3		;46d5
	ld a,(044f7h)		;46d8   ; lee: casilla de la nave en el eje de lado
	cp 008h		;46db
	jp m,pared_cerca_3		;46dd
	ld e,b			;46e0
	ld hl,044f5h		;46e1
	add hl,de			;46e4
	sub (hl)			;46e5
	jp p,lado_bajo_2		;46e6
	xor a			;46e9
lado_bajo_2:
	jp lado_bajo_3		;46ea
pared_cerca_3:
	sub 008h		;46ed
lado_bajo_3:
	jp que_trozo_2		;46ef
lado_al_reves_3:
	ld a,008h		;46f2
	ld hl,044f7h		;46f4   ; HL -> casilla de la nave en el eje de lado
	cp (hl)			;46f7   ; contra: casilla de la nave en el eje de lado
	jp p,pared_cerca_4		;46f8
	ld e,b			;46fb
	ld hl,044f5h		;46fc
	add hl,de			;46ff
	ld a,(hl)			;4700
	ld hl,044f7h		;4701   ; HL -> casilla de la nave en el eje de lado
	sub (hl)			;4704   ; menos: casilla de la nave en el eje de lado
	jp m,lado_al_reves_4		;4705
	xor a			;4708
lado_al_reves_4:
	jp que_trozo_2		;4709
pared_cerca_4:
	ld hl,044f7h		;470c   ; HL -> casilla de la nave en el eje de lado
	sub (hl)			;470f   ; menos: casilla de la nave en el eje de lado
que_trozo_2:
	add a,007h		;4710
	cp 007h		;4712
	jp nz,junto_a_la_pared_2		;4714
	ld a,(044f7h)		;4717   ; lee: casilla de la nave en el eje de lado
	and 001h		;471a
	jp nz,trozo_impar_2		;471c
	ld a,007h		;471f
	jp trozo_elegido_2		;4721
trozo_impar_2:
	ld a,008h		;4724
trozo_elegido_2:
	jp y_a_copiar_2		;4726
junto_a_la_pared_2:
	jp c,cambia_el_color_2		;4729
	and a			;472c
	jp m,cambia_el_color_2		;472d
	jp y_a_copiar_2		;4730
cambia_el_color_2:
	inc a			;4733
	ld b,a			;4734
	ld a,(0516fh)		;4735   ; lee: 00 (nop) o 2F (cpl): si la tira se copia al derecho o en negativo
	xor 02fh		;4738
	ld (0516fh),a		;473a   ; guarda: 00 (nop) o 2F (cpl): si la tira se copia al derecho o en negativo
	ld a,b			;473d
y_a_copiar_2:
	ld b,a			;473e
	call bandas_2		;473f   ; lo mismo para la vista 2
	ret			;4742
fases_vista_1:		; El suelo se abre en abanico: en cada linea, la fase crece en la misma cantidad (BC, el triple de la fraccion)
	ld de,0c746h		;4743   ; de la linea de abajo hacia arriba
fases:
	add hl,bc			;4746   ; la primera linea lleva cinco pasos de ventaja
	add hl,bc			;4747
	add hl,bc			;4748
	add hl,bc			;4749
	add hl,bc			;474a
	ld a,h			;474b   ; solo se guarda la parte entera
	ld (de),a			;474c
	dec de			;474d
	add hl,bc			;474e
	ld a,h			;474f
	ld (de),a			;4750
	dec de			;4751
	add hl,bc			;4752
	ld a,h			;4753
	ld (de),a			;4754
	dec de			;4755
	add hl,bc			;4756
	ld a,h			;4757
	ld (de),a			;4758
	dec de			;4759
	add hl,bc			;475a
	ld a,h			;475b
	ld (de),a			;475c
	dec de			;475d
	add hl,bc			;475e
	ld a,h			;475f
	ld (de),a			;4760
	dec de			;4761
	add hl,bc			;4762
	ld a,h			;4763
	ld (de),a			;4764
	dec de			;4765
	add hl,bc			;4766
	ld a,h			;4767
	ld (de),a			;4768
	dec de			;4769
	add hl,bc			;476a
	ld a,h			;476b
	ld (de),a			;476c
	dec de			;476d
	add hl,bc			;476e
	ld a,h			;476f
	ld (de),a			;4770
	dec de			;4771
	add hl,bc			;4772
	ld a,h			;4773
	ld (de),a			;4774
	dec de			;4775
	add hl,bc			;4776
	ld a,h			;4777
	ld (de),a			;4778
	dec de			;4779
	add hl,bc			;477a
	ld a,h			;477b
	ld (de),a			;477c
	dec de			;477d
	add hl,bc			;477e
	ld a,h			;477f
	ld (de),a			;4780
	dec de			;4781
	add hl,bc			;4782
	ld a,h			;4783
	ld (de),a			;4784
	dec de			;4785
	add hl,bc			;4786
	ld a,h			;4787
	ld (de),a			;4788
	dec de			;4789
	add hl,bc			;478a
	ld a,h			;478b
	ld (de),a			;478c
	dec de			;478d
	add hl,bc			;478e
	ld a,h			;478f
	ld (de),a			;4790
	dec de			;4791
	add hl,bc			;4792
	ld a,h			;4793
	ld (de),a			;4794
	dec de			;4795
	add hl,bc			;4796
	ld a,h			;4797
	ld (de),a			;4798
	dec de			;4799
	add hl,bc			;479a
	ld a,h			;479b
	ld (de),a			;479c
	dec de			;479d
	add hl,bc			;479e
	ld a,h			;479f
	ld (de),a			;47a0
	dec de			;47a1
	add hl,bc			;47a2
	ld a,h			;47a3
	ld (de),a			;47a4
	dec de			;47a5
	add hl,bc			;47a6
	ld a,h			;47a7
	ld (de),a			;47a8
	dec de			;47a9
	add hl,bc			;47aa
	ld a,h			;47ab
	ld (de),a			;47ac
	dec de			;47ad
	add hl,bc			;47ae
	ld a,h			;47af
	ld (de),a			;47b0
	dec de			;47b1
	add hl,bc			;47b2
	ld a,h			;47b3
	ld (de),a			;47b4
	dec de			;47b5
	add hl,bc			;47b6
	ld a,h			;47b7
	ld (de),a			;47b8
	dec de			;47b9
	add hl,bc			;47ba
	ld a,h			;47bb
	ld (de),a			;47bc
	dec de			;47bd
	add hl,bc			;47be
	ld a,h			;47bf
	ld (de),a			;47c0
	dec de			;47c1
	add hl,bc			;47c2
	ld a,h			;47c3
	ld (de),a			;47c4
	dec de			;47c5
	add hl,bc			;47c6
	ld a,h			;47c7
	ld (de),a			;47c8
	dec de			;47c9
	add hl,bc			;47ca
	ld a,h			;47cb
	ld (de),a			;47cc
	dec de			;47cd
	add hl,bc			;47ce
	ld a,h			;47cf
	ld (de),a			;47d0
	dec de			;47d1
	add hl,bc			;47d2
	ld a,h			;47d3
	ld (de),a			;47d4
	dec de			;47d5
	add hl,bc			;47d6
	ld a,h			;47d7
	ld (de),a			;47d8
	dec de			;47d9
	add hl,bc			;47da
	ld a,h			;47db
	ld (de),a			;47dc
	dec de			;47dd
	add hl,bc			;47de
	ld a,h			;47df
	ld (de),a			;47e0
	dec de			;47e1
	add hl,bc			;47e2
	ld a,h			;47e3
	ld (de),a			;47e4
	dec de			;47e5
	add hl,bc			;47e6
	ld a,h			;47e7
	ld (de),a			;47e8
	dec de			;47e9
	ld de,00000h		;47ea
	ret			;47ed
fases_vista_2:
	ld de,0c7c4h		;47ee   ; DE -> fase de las casillas en la fila 0 de la vista 2
	jp fases		;47f1
cruza_una_raya:		; A, linea; IX, la siguiente raya. Si es la misma, cambia el color de las casillas y descuenta una de suelo
	cp (ix+000h)		;47f4
	jp nz,queda_suelo		;47f7
	dec ix		;47fa
	ld hl,0516fh		;47fc   ; HL -> 00 (nop) o 2F (cpl): si la tira se copia al derecho o en negativo
	ld a,(hl)			;47ff   ; nop por cpl, cpl por nop
	xor 02fh		;4800
	ld (hl),a			;4802   ; guarda: 00 (nop) o 2F (cpl): si la tira se copia al derecho o en negativo
	ld hl,044f9h		;4803   ; HL -> casillas de suelo que quedan antes de la pared
	dec (hl)			;4806   ; uno menos: casillas de suelo que quedan antes de la pared
queda_suelo:
	ld a,(044f9h)		;4807   ; lee: casillas de suelo que quedan antes de la pared
	and a			;480a   ; con signo menos: aun queda suelo
	ret			;480b
busca_el_trozo:		; Con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld d,000h		;480c
	ld e,b			;480e
	add hl,de			;480f
	add hl,de			;4810
	ld e,(hl)			;4811   ; el arranque de ese trozo, en puntos
	inc hl			;4812
	ld d,(hl)			;4813
	ld l,a			;4814
	ld h,000h		;4815
	add hl,de			;4817   ; mas la fase
	ex de,hl			;4818
	ld a,e			;4819
	sra d		;481a   ; entre ocho: el byte
	rr e		;481c
	sra d		;481e
	rr e		;4820
	sra d		;4822
	rr e		;4824
	exx			;4826
	and 007h		;4827   ; y el resto: los puntos que hay que correrlo
	ret			;4829
copia_la_tira:
	srl a		;482a   ; de dos en dos puntos: cuatro desplazamientos
	and 003h		;482c
	jp z,pon_el_color		;482e
	ld b,a			;4831
busca_el_desplazamiento:
	add hl,de			;4832
	djnz busca_el_desplazamiento		;4833
pon_el_color:
	push hl			;4835
	exx			;4836
	pop hl			;4837
	add hl,de			;4838
	ld a,(0516fh)		;4839   ; lee: 00 (nop) o 2F (cpl): si la tira se copia al derecho o en negativo
	ld (nop_o_cpl),a		;483c   ; escribe la instruccion de 0x4845: nada, o darle la vuelta a los bits
	pop bc			;483f
	pop de			;4840
	push bc			;4841
	ld b,020h		;4842   ; 32 bytes: la pantalla de lado a lado
copia_un_byte:
	ld a,(hl)			;4844
nop_o_cpl:
	nop			;4845
	ld (de),a			;4846   ; dos lineas iguales
	inc e			;4847
	ld (de),a			;4848
	ld a,e			;4849
	add a,007h		;484a   ; y a la letra de al lado
	ld e,a			;484c
	inc hl			;484d
	djnz copia_un_byte		;484e
	ret			;4850

; ----------------------------------------------------------------------
; Las 20 bandas de la vista 1, una detras de otra y sin bucle: por cada una, dos lineas en las que mirar si se cruza una raya y una tira que
; copiar. Si ya no queda suelo (la pared del fondo) la banda se llena de gris, 55 o AA.
; ----------------------------------------------------------------------
bandas_1:
	ld ix,04380h		;4851   ; IX -> fila de pantalla de cada raya del suelo, de la mas cercana a la mas lejana (+5)
	push bc			;4855
	ld a,000h		;4856   ; banda 0: linea 0 de la vista, pegada al horizonte
	call cruza_una_raya		;4858   ; a, linea; IX, la siguiente raya
	jp m,tira_1_00		;485b   ; queda suelo: a copiar la tira
	ld a,055h		;485e   ; detras de la pared: gris liso
	ld hl,0c100h		;4860   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4863
	ld b,020h		;4866
gris_1_00:
	ld (hl),a			;4868   ; detras de la pared: 32 letras de gris
	inc l			;4869
	ld (hl),a			;486a
	add hl,de			;486b
	djnz gris_1_00		;486c
	jp banda_1_00_fin		;486e
tira_1_00:
	ld a,(0c746h)		;4871   ; lee: fase de las casillas en la fila 0 de la vista 1
	ld hl,07d56h		;4874   ; los arranques de la banda 0
	call busca_el_trozo		;4877   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c100h		;487a   ; donde va en el bufer
	push hl			;487d
	ld hl,082a6h		;487e   ; la tira ya dibujada
	ld de,00038h		;4881   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4884
banda_1_00_fin:
	pop bc			;4887
	push bc			;4888
	ld a,001h		;4889   ; y la linea 1, por si la raya cae en ella
	call cruza_una_raya		;488b   ; a, linea; IX, la siguiente raya
	pop bc			;488e
	push bc			;488f
	ld a,002h		;4890   ; banda 1: linea 2 de la vista, casillas de 22 puntos
	call cruza_una_raya		;4892   ; a, linea; IX, la siguiente raya
	jp m,tira_1_01		;4895   ; queda suelo: a copiar la tira
	ld a,0aah		;4898   ; detras de la pared: gris liso
	ld hl,0c102h		;489a   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;489d
	ld b,020h		;48a0
gris_1_01:
	ld (hl),a			;48a2
	inc l			;48a3
	ld (hl),a			;48a4
	add hl,de			;48a5
	djnz gris_1_01		;48a6
	jp banda_1_01_fin		;48a8
tira_1_01:
	ld a,(0c744h)		;48ab   ; lee: fase de las casillas en la fila 2 de la vista 1
	ld hl,07d9ah		;48ae   ; los arranques de la banda 1
	call busca_el_trozo		;48b1   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c102h		;48b4   ; donde va en el bufer
	push hl			;48b7
	ld hl,08472h		;48b8   ; la tira ya dibujada
	ld de,0003ch		;48bb   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;48be
banda_1_01_fin:
	pop bc			;48c1
	push bc			;48c2
	ld a,003h		;48c3   ; y la linea 3, por si la raya cae en ella
	call cruza_una_raya		;48c5   ; a, linea; IX, la siguiente raya
	pop bc			;48c8
	push bc			;48c9
	ld a,004h		;48ca   ; banda 2: linea 4 de la vista, casillas de 28 puntos
	call cruza_una_raya		;48cc   ; a, linea; IX, la siguiente raya
	jp m,tira_1_02		;48cf   ; queda suelo: a copiar la tira
	ld a,055h		;48d2   ; detras de la pared: gris liso
	ld hl,0c104h		;48d4   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;48d7
	ld b,020h		;48da
gris_1_02:
	ld (hl),a			;48dc
	inc l			;48dd
	ld (hl),a			;48de
	add hl,de			;48df
	djnz gris_1_02		;48e0
	jp banda_1_02_fin		;48e2
tira_1_02:
	ld a,(0c742h)		;48e5   ; lee: fase de las casillas en la fila 4 de la vista 1
	ld hl,07ddeh		;48e8   ; los arranques de la banda 2
	call busca_el_trozo		;48eb   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c104h		;48ee   ; donde va en el bufer
	push hl			;48f1
	ld hl,0866ah		;48f2   ; la tira ya dibujada
	ld de,00041h		;48f5   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;48f8
banda_1_02_fin:
	pop bc			;48fb
	push bc			;48fc
	ld a,005h		;48fd   ; y la linea 5, por si la raya cae en ella
	call cruza_una_raya		;48ff   ; a, linea; IX, la siguiente raya
	pop bc			;4902
	push bc			;4903
	ld a,006h		;4904   ; banda 3: linea 6 de la vista, casillas de 34 puntos
	call cruza_una_raya		;4906   ; a, linea; IX, la siguiente raya
	jp m,tira_1_03		;4909   ; queda suelo: a copiar la tira
	ld a,0aah		;490c   ; detras de la pared: gris liso
	ld hl,0c106h		;490e   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4911
	ld b,020h		;4914
gris_1_03:
	ld (hl),a			;4916
	inc l			;4917
	ld (hl),a			;4918
	add hl,de			;4919
	djnz gris_1_03		;491a
	jp banda_1_03_fin		;491c
tira_1_03:
	ld a,(0c740h)		;491f   ; lee: fase de las casillas en la fila 6 de la vista 1
	ld hl,07e22h		;4922   ; los arranques de la banda 3
	call busca_el_trozo		;4925   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c106h		;4928   ; donde va en el bufer
	push hl			;492b
	ld hl,0888ah		;492c   ; la tira ya dibujada
	ld de,00043h		;492f   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4932
banda_1_03_fin:
	pop bc			;4935
	push bc			;4936
	ld a,007h		;4937   ; y la linea 7, por si la raya cae en ella
	call cruza_una_raya		;4939   ; a, linea; IX, la siguiente raya
	pop bc			;493c
	push bc			;493d
	ld a,008h		;493e   ; banda 4: linea 8 de la vista, casillas de 40 puntos
	call cruza_una_raya		;4940   ; a, linea; IX, la siguiente raya
	jp m,tira_1_04		;4943   ; queda suelo: a copiar la tira
	ld a,055h		;4946   ; detras de la pared: gris liso
	ld hl,0c200h		;4948   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;494b
	ld b,020h		;494e
gris_1_04:
	ld (hl),a			;4950
	inc l			;4951
	ld (hl),a			;4952
	add hl,de			;4953
	djnz gris_1_04		;4954
	jp banda_1_04_fin		;4956
tira_1_04:
	ld a,(0c73eh)		;4959   ; lee: fase de las casillas en la fila 8 de la vista 1
	ld hl,07e66h		;495c   ; los arranques de la banda 4
	call busca_el_trozo		;495f   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c200h		;4962   ; donde va en el bufer
	push hl			;4965
	ld hl,08ab6h		;4966   ; la tira ya dibujada
	ld de,0004ch		;4969   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;496c
banda_1_04_fin:
	pop bc			;496f
	push bc			;4970
	ld a,009h		;4971   ; y la linea 9, por si la raya cae en ella
	call cruza_una_raya		;4973   ; a, linea; IX, la siguiente raya
	pop bc			;4976
	push bc			;4977
	ld a,00ah		;4978   ; banda 5: linea 10 de la vista, casillas de 46 puntos
	call cruza_una_raya		;497a   ; a, linea; IX, la siguiente raya
	jp m,tira_1_05		;497d   ; queda suelo: a copiar la tira
	ld a,0aah		;4980   ; detras de la pared: gris liso
	ld hl,0c202h		;4982   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4985
	ld b,020h		;4988
gris_1_05:
	ld (hl),a			;498a
	inc l			;498b
	ld (hl),a			;498c
	add hl,de			;498d
	djnz gris_1_05		;498e
	jp banda_1_05_fin		;4990
tira_1_05:
	ld a,(0c73ch)		;4993   ; lee: fase de las casillas en la fila 10 de la vista 1
	ld hl,07eaah		;4996   ; los arranques de la banda 5
	call busca_el_trozo		;4999   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c202h		;499c   ; donde va en el bufer
	push hl			;499f
	ld hl,08cfeh		;49a0   ; la tira ya dibujada
	ld de,0004ah		;49a3   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;49a6
banda_1_05_fin:
	pop bc			;49a9
	push bc			;49aa
	ld a,00bh		;49ab   ; y la linea 11, por si la raya cae en ella
	call cruza_una_raya		;49ad   ; a, linea; IX, la siguiente raya
	pop bc			;49b0
	push bc			;49b1
	ld a,00ch		;49b2   ; banda 6: linea 12 de la vista, casillas de 52 puntos
	call cruza_una_raya		;49b4   ; a, linea; IX, la siguiente raya
	jp m,tira_1_06		;49b7   ; queda suelo: a copiar la tira
	ld a,055h		;49ba   ; detras de la pared: gris liso
	ld hl,0c204h		;49bc   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;49bf
	ld b,020h		;49c2
gris_1_06:
	ld (hl),a			;49c4
	inc l			;49c5
	ld (hl),a			;49c6
	add hl,de			;49c7
	djnz gris_1_06		;49c8
	jp banda_1_06_fin		;49ca
tira_1_06:
	ld a,(0c73ah)		;49cd   ; lee: fase de las casillas en la fila 12 de la vista 1
	ld hl,07eeeh		;49d0   ; los arranques de la banda 6
	call busca_el_trozo		;49d3   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c204h		;49d6   ; donde va en el bufer
	push hl			;49d9
	ld hl,08f5eh		;49da   ; la tira ya dibujada
	ld de,00051h		;49dd   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;49e0
banda_1_06_fin:
	pop bc			;49e3
	push bc			;49e4
	ld a,00dh		;49e5   ; y la linea 13, por si la raya cae en ella
	call cruza_una_raya		;49e7   ; a, linea; IX, la siguiente raya
	pop bc			;49ea
	push bc			;49eb
	ld a,00eh		;49ec   ; banda 7: linea 14 de la vista, casillas de 58 puntos
	call cruza_una_raya		;49ee   ; a, linea; IX, la siguiente raya
	jp m,tira_1_07		;49f1   ; queda suelo: a copiar la tira
	ld a,0aah		;49f4   ; detras de la pared: gris liso
	ld hl,0c206h		;49f6   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;49f9
	ld b,020h		;49fc
gris_1_07:
	ld (hl),a			;49fe
	inc l			;49ff
	ld (hl),a			;4a00
	add hl,de			;4a01
	djnz gris_1_07		;4a02
	jp banda_1_07_fin		;4a04
tira_1_07:
	ld a,(0c738h)		;4a07   ; lee: fase de las casillas en la fila 14 de la vista 1
	ld hl,07f32h		;4a0a   ; los arranques de la banda 7
	call busca_el_trozo		;4a0d   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c206h		;4a10   ; donde va en el bufer
	push hl			;4a13
	ld hl,091f6h		;4a14   ; la tira ya dibujada
	ld de,00059h		;4a17   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4a1a
banda_1_07_fin:
	pop bc			;4a1d
	push bc			;4a1e
	ld a,00fh		;4a1f   ; y la linea 15, por si la raya cae en ella
	call cruza_una_raya		;4a21   ; a, linea; IX, la siguiente raya
	pop bc			;4a24
	push bc			;4a25
	ld a,010h		;4a26   ; banda 8: linea 16 de la vista, casillas de 64 puntos
	call cruza_una_raya		;4a28   ; a, linea; IX, la siguiente raya
	jp m,tira_1_08		;4a2b   ; queda suelo: a copiar la tira
	ld a,055h		;4a2e   ; detras de la pared: gris liso
	ld hl,0c300h		;4a30   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4a33
	ld b,020h		;4a36
gris_1_08:
	ld (hl),a			;4a38
	inc l			;4a39
	ld (hl),a			;4a3a
	add hl,de			;4a3b
	djnz gris_1_08		;4a3c
	jp banda_1_08_fin		;4a3e
tira_1_08:
	ld a,(0c736h)		;4a41   ; lee: fase de las casillas en la fila 16 de la vista 1
	ld hl,07f76h		;4a44   ; los arranques de la banda 8
	call busca_el_trozo		;4a47   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c300h		;4a4a   ; donde va en el bufer
	push hl			;4a4d
	ld hl,094ceh		;4a4e   ; la tira ya dibujada
	ld de,00050h		;4a51   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4a54
banda_1_08_fin:
	pop bc			;4a57
	push bc			;4a58
	ld a,011h		;4a59   ; y la linea 17, por si la raya cae en ella
	call cruza_una_raya		;4a5b   ; a, linea; IX, la siguiente raya
	pop bc			;4a5e
	push bc			;4a5f
	ld a,012h		;4a60   ; banda 9: linea 18 de la vista, casillas de 70 puntos
	call cruza_una_raya		;4a62   ; a, linea; IX, la siguiente raya
	jp m,tira_1_09		;4a65   ; queda suelo: a copiar la tira
	ld a,0aah		;4a68   ; detras de la pared: gris liso
	ld hl,0c302h		;4a6a   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4a6d
	ld b,020h		;4a70
gris_1_09:
	ld (hl),a			;4a72
	inc l			;4a73
	ld (hl),a			;4a74
	add hl,de			;4a75
	djnz gris_1_09		;4a76
	jp banda_1_09_fin		;4a78
tira_1_09:
	ld a,(0c734h)		;4a7b   ; lee: fase de las casillas en la fila 18 de la vista 1
	ld hl,07fbah		;4a7e   ; los arranques de la banda 9
	call busca_el_trozo		;4a81   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c302h		;4a84   ; donde va en el bufer
	push hl			;4a87
	ld hl,0975ah		;4a88   ; la tira ya dibujada
	ld de,00056h		;4a8b   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4a8e
banda_1_09_fin:
	pop bc			;4a91
	push bc			;4a92
	ld a,013h		;4a93   ; y la linea 19, por si la raya cae en ella
	call cruza_una_raya		;4a95   ; a, linea; IX, la siguiente raya
	pop bc			;4a98
	push bc			;4a99
	ld a,014h		;4a9a   ; banda 10: linea 20 de la vista, casillas de 76 puntos
	call cruza_una_raya		;4a9c   ; a, linea; IX, la siguiente raya
	jp m,tira_1_10		;4a9f   ; queda suelo: a copiar la tira
	ld a,055h		;4aa2   ; detras de la pared: gris liso
	ld hl,0c304h		;4aa4   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4aa7
	ld b,020h		;4aaa
gris_1_10:
	ld (hl),a			;4aac
	inc l			;4aad
	ld (hl),a			;4aae
	add hl,de			;4aaf
	djnz gris_1_10		;4ab0
	jp banda_1_10_fin		;4ab2
tira_1_10:
	ld a,(0c732h)		;4ab5   ; lee: fase de las casillas en la fila 20 de la vista 1
	ld hl,07ffeh		;4ab8   ; los arranques de la banda 10
	call busca_el_trozo		;4abb   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c304h		;4abe   ; donde va en el bufer
	push hl			;4ac1
	ld hl,09a16h		;4ac2   ; la tira ya dibujada
	ld de,0005ch		;4ac5   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4ac8
banda_1_10_fin:
	pop bc			;4acb
	push bc			;4acc
	ld a,015h		;4acd   ; y la linea 21, por si la raya cae en ella
	call cruza_una_raya		;4acf   ; a, linea; IX, la siguiente raya
	pop bc			;4ad2
	push bc			;4ad3
	ld a,016h		;4ad4   ; banda 11: linea 22 de la vista, casillas de 82 puntos
	call cruza_una_raya		;4ad6   ; a, linea; IX, la siguiente raya
	jp m,tira_1_11		;4ad9   ; queda suelo: a copiar la tira
	ld a,0aah		;4adc   ; detras de la pared: gris liso
	ld hl,0c306h		;4ade   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4ae1
	ld b,020h		;4ae4
gris_1_11:
	ld (hl),a			;4ae6
	inc l			;4ae7
	ld (hl),a			;4ae8
	add hl,de			;4ae9
	djnz gris_1_11		;4aea
	jp banda_1_11_fin		;4aec
tira_1_11:
	ld a,(0c730h)		;4aef   ; lee: fase de las casillas en la fila 22 de la vista 1
	ld hl,08042h		;4af2   ; los arranques de la banda 11
	call busca_el_trozo		;4af5   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c306h		;4af8   ; donde va en el bufer
	push hl			;4afb
	ld hl,09d02h		;4afc   ; la tira ya dibujada
	ld de,00062h		;4aff   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4b02
banda_1_11_fin:
	pop bc			;4b05
	push bc			;4b06
	ld a,017h		;4b07   ; y la linea 23, por si la raya cae en ella
	call cruza_una_raya		;4b09   ; a, linea; IX, la siguiente raya
	pop bc			;4b0c
	push bc			;4b0d
	ld a,018h		;4b0e   ; banda 12: linea 24 de la vista, casillas de 88 puntos
	call cruza_una_raya		;4b10   ; a, linea; IX, la siguiente raya
	jp m,tira_1_12		;4b13   ; queda suelo: a copiar la tira
	ld a,055h		;4b16   ; detras de la pared: gris liso
	ld hl,0c400h		;4b18   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4b1b
	ld b,020h		;4b1e
gris_1_12:
	ld (hl),a			;4b20
	inc l			;4b21
	ld (hl),a			;4b22
	add hl,de			;4b23
	djnz gris_1_12		;4b24
	jp banda_1_12_fin		;4b26
tira_1_12:
	ld a,(0c72eh)		;4b29   ; lee: fase de las casillas en la fila 24 de la vista 1
	ld hl,08086h		;4b2c   ; los arranques de la banda 12
	call busca_el_trozo		;4b2f   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c400h		;4b32   ; donde va en el bufer
	push hl			;4b35
	ld hl,0a01eh		;4b36   ; la tira ya dibujada
	ld de,00068h		;4b39   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4b3c
banda_1_12_fin:
	pop bc			;4b3f
	push bc			;4b40
	ld a,019h		;4b41   ; y la linea 25, por si la raya cae en ella
	call cruza_una_raya		;4b43   ; a, linea; IX, la siguiente raya
	pop bc			;4b46
	push bc			;4b47
	ld a,01ah		;4b48   ; banda 13: linea 26 de la vista, casillas de 94 puntos
	call cruza_una_raya		;4b4a   ; a, linea; IX, la siguiente raya
	jp m,tira_1_13		;4b4d   ; queda suelo: a copiar la tira
	ld a,0aah		;4b50   ; detras de la pared: gris liso
	ld hl,0c402h		;4b52   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4b55
	ld b,020h		;4b58
gris_1_13:
	ld (hl),a			;4b5a
	inc l			;4b5b
	ld (hl),a			;4b5c
	add hl,de			;4b5d
	djnz gris_1_13		;4b5e
	jp banda_1_13_fin		;4b60
tira_1_13:
	ld a,(0c72ch)		;4b63   ; lee: fase de las casillas en la fila 26 de la vista 1
	ld hl,080cah		;4b66   ; los arranques de la banda 13
	call busca_el_trozo		;4b69   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c402h		;4b6c   ; donde va en el bufer
	push hl			;4b6f
	ld hl,0a36ah		;4b70   ; la tira ya dibujada
	ld de,0006eh		;4b73   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4b76
banda_1_13_fin:
	pop bc			;4b79
	push bc			;4b7a
	ld a,01bh		;4b7b   ; y la linea 27, por si la raya cae en ella
	call cruza_una_raya		;4b7d   ; a, linea; IX, la siguiente raya
	pop bc			;4b80
	push bc			;4b81
	ld a,01ch		;4b82   ; banda 14: linea 28 de la vista, casillas de 100 puntos
	call cruza_una_raya		;4b84   ; a, linea; IX, la siguiente raya
	jp m,tira_1_14		;4b87   ; queda suelo: a copiar la tira
	ld a,055h		;4b8a   ; detras de la pared: gris liso
	ld hl,0c404h		;4b8c   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4b8f
	ld b,020h		;4b92
gris_1_14:
	ld (hl),a			;4b94
	inc l			;4b95
	ld (hl),a			;4b96
	add hl,de			;4b97
	djnz gris_1_14		;4b98
	jp banda_1_14_fin		;4b9a
tira_1_14:
	ld a,(0c72ah)		;4b9d   ; lee: fase de las casillas en la fila 28 de la vista 1
	ld hl,0810eh		;4ba0   ; los arranques de la banda 14
	call busca_el_trozo		;4ba3   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c404h		;4ba6   ; donde va en el bufer
	push hl			;4ba9
	ld hl,0a6e6h		;4baa   ; la tira ya dibujada
	ld de,00074h		;4bad   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4bb0
banda_1_14_fin:
	pop bc			;4bb3
	push bc			;4bb4
	ld a,01dh		;4bb5   ; y la linea 29, por si la raya cae en ella
	call cruza_una_raya		;4bb7   ; a, linea; IX, la siguiente raya
	pop bc			;4bba
	push bc			;4bbb
	ld a,01eh		;4bbc   ; banda 15: linea 30 de la vista, casillas de 106 puntos
	call cruza_una_raya		;4bbe   ; a, linea; IX, la siguiente raya
	jp m,tira_1_15		;4bc1   ; queda suelo: a copiar la tira
	ld a,0aah		;4bc4   ; detras de la pared: gris liso
	ld hl,0c406h		;4bc6   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4bc9
	ld b,020h		;4bcc
gris_1_15:
	ld (hl),a			;4bce
	inc l			;4bcf
	ld (hl),a			;4bd0
	add hl,de			;4bd1
	djnz gris_1_15		;4bd2
	jp banda_1_15_fin		;4bd4
tira_1_15:
	ld a,(0c728h)		;4bd7   ; lee: fase de las casillas en la fila 30 de la vista 1
	ld hl,08152h		;4bda   ; los arranques de la banda 15
	call busca_el_trozo		;4bdd   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c406h		;4be0   ; donde va en el bufer
	push hl			;4be3
	ld hl,0aa92h		;4be4   ; la tira ya dibujada
	ld de,0007ah		;4be7   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4bea
banda_1_15_fin:
	pop bc			;4bed
	push bc			;4bee
	ld a,01fh		;4bef   ; y la linea 31, por si la raya cae en ella
	call cruza_una_raya		;4bf1   ; a, linea; IX, la siguiente raya
	pop bc			;4bf4
	push bc			;4bf5
	ld a,020h		;4bf6   ; banda 16: linea 32 de la vista, casillas de 112 puntos
	call cruza_una_raya		;4bf8   ; a, linea; IX, la siguiente raya
	jp m,tira_1_16		;4bfb   ; queda suelo: a copiar la tira
	ld a,055h		;4bfe   ; detras de la pared: gris liso
	ld hl,0c500h		;4c00   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4c03
	ld b,020h		;4c06
gris_1_16:
	ld (hl),a			;4c08
	inc l			;4c09
	ld (hl),a			;4c0a
	add hl,de			;4c0b
	djnz gris_1_16		;4c0c
	jp banda_1_16_fin		;4c0e
tira_1_16:
	ld a,(0c726h)		;4c11   ; lee: fase de las casillas en la fila 32 de la vista 1
	ld hl,08196h		;4c14   ; los arranques de la banda 16
	call busca_el_trozo		;4c17   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c500h		;4c1a   ; donde va en el bufer
	push hl			;4c1d
	ld hl,0ae02h		;4c1e   ; la tira ya dibujada
	ld de,00064h		;4c21   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4c24
banda_1_16_fin:
	pop bc			;4c27
	push bc			;4c28
	ld a,021h		;4c29   ; y la linea 33, por si la raya cae en ella
	call cruza_una_raya		;4c2b   ; a, linea; IX, la siguiente raya
	pop bc			;4c2e
	push bc			;4c2f
	ld a,022h		;4c30   ; banda 17: linea 34 de la vista, casillas de 118 puntos
	call cruza_una_raya		;4c32   ; a, linea; IX, la siguiente raya
	jp m,tira_1_17		;4c35   ; queda suelo: a copiar la tira
	ld a,0aah		;4c38   ; detras de la pared: gris liso
	ld hl,0c502h		;4c3a   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4c3d
	ld b,020h		;4c40
gris_1_17:
	ld (hl),a			;4c42
	inc l			;4c43
	ld (hl),a			;4c44
	add hl,de			;4c45
	djnz gris_1_17		;4c46
	jp banda_1_17_fin		;4c48
tira_1_17:
	ld a,(0c724h)		;4c4b   ; lee: fase de las casillas en la fila 34 de la vista 1
	ld hl,081dah		;4c4e   ; los arranques de la banda 17
	call busca_el_trozo		;4c51   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c502h		;4c54   ; donde va en el bufer
	push hl			;4c57
	ld hl,0b12eh		;4c58   ; la tira ya dibujada
	ld de,00069h		;4c5b   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4c5e
banda_1_17_fin:
	pop bc			;4c61
	push bc			;4c62
	ld a,023h		;4c63   ; y la linea 35, por si la raya cae en ella
	call cruza_una_raya		;4c65   ; a, linea; IX, la siguiente raya
	pop bc			;4c68
	push bc			;4c69
	ld a,024h		;4c6a   ; banda 18: linea 36 de la vista, casillas de 124 puntos
	call cruza_una_raya		;4c6c   ; a, linea; IX, la siguiente raya
	jp m,tira_1_18		;4c6f   ; queda suelo: a copiar la tira
	ld a,055h		;4c72   ; detras de la pared: gris liso
	ld hl,0c504h		;4c74   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4c77
	ld b,020h		;4c7a
gris_1_18:
	ld (hl),a			;4c7c
	inc l			;4c7d
	ld (hl),a			;4c7e
	add hl,de			;4c7f
	djnz gris_1_18		;4c80
	jp banda_1_18_fin		;4c82
tira_1_18:
	ld a,(0c722h)		;4c85   ; lee: fase de las casillas en la fila 36 de la vista 1
	ld hl,0821eh		;4c88   ; los arranques de la banda 18
	call busca_el_trozo		;4c8b   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c504h		;4c8e   ; donde va en el bufer
	push hl			;4c91
	ld hl,0b47eh		;4c92   ; la tira ya dibujada
	ld de,0006dh		;4c95   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4c98
banda_1_18_fin:
	pop bc			;4c9b
	push bc			;4c9c
	ld a,025h		;4c9d   ; y la linea 37, por si la raya cae en ella
	call cruza_una_raya		;4c9f   ; a, linea; IX, la siguiente raya
	pop bc			;4ca2
	push bc			;4ca3
	ld a,026h		;4ca4   ; banda 19: linea 38 de la vista, casillas de 130 puntos
	call cruza_una_raya		;4ca6   ; a, linea; IX, la siguiente raya
	jp m,tira_1_19		;4ca9   ; queda suelo: a copiar la tira
	ld a,0aah		;4cac   ; detras de la pared: gris liso
	ld hl,0c506h		;4cae   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4cb1
	ld b,020h		;4cb4
gris_1_19:
	ld (hl),a			;4cb6
	inc l			;4cb7
	ld (hl),a			;4cb8
	add hl,de			;4cb9
	djnz gris_1_19		;4cba
	jp banda_1_19_fin		;4cbc
tira_1_19:
	ld a,(0c720h)		;4cbf   ; lee: fase de las casillas en la fila 38 de la vista 1
	ld hl,08262h		;4cc2   ; los arranques de la banda 19
	call busca_el_trozo		;4cc5   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c506h		;4cc8   ; donde va en el bufer
	push hl			;4ccb
	ld hl,0b7f2h		;4ccc   ; la tira ya dibujada
	ld de,00072h		;4ccf   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4cd2
banda_1_19_fin:
	pop bc			;4cd5
	push bc			;4cd6
	ld a,027h		;4cd7   ; y la linea 39, por si la raya cae en ella
	call cruza_una_raya		;4cd9   ; a, linea; IX, la siguiente raya
	pop bc			;4cdc
	ld d,000h		;4cdd
	ret			;4cdf
bandas_2:		; Lo mismo para la vista 2: es el mismo bufer, con otras fases
	ld ix,04380h		;4ce0   ; IX -> fila de pantalla de cada raya del suelo, de la mas cercana a la mas lejana (+5)
	push bc			;4ce4
	ld a,000h		;4ce5   ; banda 0: linea 0 de la vista, pegada al horizonte
	call cruza_una_raya		;4ce7   ; a, linea; IX, la siguiente raya
	jp m,tira_2_00		;4cea   ; queda suelo: a copiar la tira
	ld a,055h		;4ced   ; detras de la pared: gris liso
	ld hl,0c100h		;4cef   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4cf2
	ld b,020h		;4cf5
gris_2_00:
	ld (hl),a			;4cf7
	inc l			;4cf8
	ld (hl),a			;4cf9
	add hl,de			;4cfa
	djnz gris_2_00		;4cfb
	jp banda_2_00_fin		;4cfd
tira_2_00:
	ld a,(0c7c4h)		;4d00   ; lee: fase de las casillas en la fila 0 de la vista 2
	ld hl,07d56h		;4d03   ; los arranques de la banda 0
	call busca_el_trozo		;4d06   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c100h		;4d09   ; donde va en el bufer
	push hl			;4d0c
	ld hl,082a6h		;4d0d   ; la tira ya dibujada
	ld de,00038h		;4d10   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4d13
banda_2_00_fin:
	pop bc			;4d16
	push bc			;4d17
	ld a,001h		;4d18   ; y la linea 1, por si la raya cae en ella
	call cruza_una_raya		;4d1a   ; a, linea; IX, la siguiente raya
	pop bc			;4d1d
	push bc			;4d1e
	ld a,002h		;4d1f   ; banda 1: linea 2 de la vista, casillas de 22 puntos
	call cruza_una_raya		;4d21   ; a, linea; IX, la siguiente raya
	jp m,tira_2_01		;4d24   ; queda suelo: a copiar la tira
	ld a,0aah		;4d27   ; detras de la pared: gris liso
	ld hl,0c102h		;4d29   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4d2c
	ld b,020h		;4d2f
gris_2_01:
	ld (hl),a			;4d31
	inc l			;4d32
	ld (hl),a			;4d33
	add hl,de			;4d34
	djnz gris_2_01		;4d35
	jp banda_2_01_fin		;4d37
tira_2_01:
	ld a,(0c7c2h)		;4d3a   ; lee: fase de las casillas en la fila 2 de la vista 2
	ld hl,07d9ah		;4d3d   ; los arranques de la banda 1
	call busca_el_trozo		;4d40   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c102h		;4d43   ; donde va en el bufer
	push hl			;4d46
	ld hl,08472h		;4d47   ; la tira ya dibujada
	ld de,0003ch		;4d4a   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4d4d
banda_2_01_fin:
	pop bc			;4d50
	push bc			;4d51
	ld a,003h		;4d52   ; y la linea 3, por si la raya cae en ella
	call cruza_una_raya		;4d54   ; a, linea; IX, la siguiente raya
	pop bc			;4d57
	push bc			;4d58
	ld a,004h		;4d59   ; banda 2: linea 4 de la vista, casillas de 28 puntos
	call cruza_una_raya		;4d5b   ; a, linea; IX, la siguiente raya
	jp m,tira_2_02		;4d5e   ; queda suelo: a copiar la tira
	ld a,055h		;4d61   ; detras de la pared: gris liso
	ld hl,0c104h		;4d63   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4d66
	ld b,020h		;4d69
gris_2_02:
	ld (hl),a			;4d6b
	inc l			;4d6c
	ld (hl),a			;4d6d
	add hl,de			;4d6e
	djnz gris_2_02		;4d6f
	jp banda_2_02_fin		;4d71
tira_2_02:
	ld a,(0c7c0h)		;4d74   ; lee: fase de las casillas en la fila 4 de la vista 2
	ld hl,07ddeh		;4d77   ; los arranques de la banda 2
	call busca_el_trozo		;4d7a   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c104h		;4d7d   ; donde va en el bufer
	push hl			;4d80
	ld hl,0866ah		;4d81   ; la tira ya dibujada
	ld de,00041h		;4d84   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4d87
banda_2_02_fin:
	pop bc			;4d8a
	push bc			;4d8b
	ld a,005h		;4d8c   ; y la linea 5, por si la raya cae en ella
	call cruza_una_raya		;4d8e   ; a, linea; IX, la siguiente raya
	pop bc			;4d91
	push bc			;4d92
	ld a,006h		;4d93   ; banda 3: linea 6 de la vista, casillas de 34 puntos
	call cruza_una_raya		;4d95   ; a, linea; IX, la siguiente raya
	jp m,tira_2_03		;4d98   ; queda suelo: a copiar la tira
	ld a,0aah		;4d9b   ; detras de la pared: gris liso
	ld hl,0c106h		;4d9d   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4da0
	ld b,020h		;4da3
gris_2_03:
	ld (hl),a			;4da5
	inc l			;4da6
	ld (hl),a			;4da7
	add hl,de			;4da8
	djnz gris_2_03		;4da9
	jp banda_2_03_fin		;4dab
tira_2_03:
	ld a,(0c7beh)		;4dae   ; lee: fase de las casillas en la fila 6 de la vista 2
	ld hl,07e22h		;4db1   ; los arranques de la banda 3
	call busca_el_trozo		;4db4   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c106h		;4db7   ; donde va en el bufer
	push hl			;4dba
	ld hl,0888ah		;4dbb   ; la tira ya dibujada
	ld de,00043h		;4dbe   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4dc1
banda_2_03_fin:
	pop bc			;4dc4
	push bc			;4dc5
	ld a,007h		;4dc6   ; y la linea 7, por si la raya cae en ella
	call cruza_una_raya		;4dc8   ; a, linea; IX, la siguiente raya
	pop bc			;4dcb
	push bc			;4dcc
	ld a,008h		;4dcd   ; banda 4: linea 8 de la vista, casillas de 40 puntos
	call cruza_una_raya		;4dcf   ; a, linea; IX, la siguiente raya
	jp m,tira_2_04		;4dd2   ; queda suelo: a copiar la tira
	ld a,055h		;4dd5   ; detras de la pared: gris liso
	ld hl,0c200h		;4dd7   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4dda
	ld b,020h		;4ddd
gris_2_04:
	ld (hl),a			;4ddf
	inc l			;4de0
	ld (hl),a			;4de1
	add hl,de			;4de2
	djnz gris_2_04		;4de3
	jp banda_2_04_fin		;4de5
tira_2_04:
	ld a,(0c7bch)		;4de8   ; lee: fase de las casillas en la fila 8 de la vista 2
	ld hl,07e66h		;4deb   ; los arranques de la banda 4
	call busca_el_trozo		;4dee   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c200h		;4df1   ; donde va en el bufer
	push hl			;4df4
	ld hl,08ab6h		;4df5   ; la tira ya dibujada
	ld de,0004ch		;4df8   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4dfb
banda_2_04_fin:
	pop bc			;4dfe
	push bc			;4dff
	ld a,009h		;4e00   ; y la linea 9, por si la raya cae en ella
	call cruza_una_raya		;4e02   ; a, linea; IX, la siguiente raya
	pop bc			;4e05
	push bc			;4e06
	ld a,00ah		;4e07   ; banda 5: linea 10 de la vista, casillas de 46 puntos
	call cruza_una_raya		;4e09   ; a, linea; IX, la siguiente raya
	jp m,tira_2_05		;4e0c   ; queda suelo: a copiar la tira
	ld a,0aah		;4e0f   ; detras de la pared: gris liso
	ld hl,0c202h		;4e11   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4e14
	ld b,020h		;4e17
gris_2_05:
	ld (hl),a			;4e19
	inc l			;4e1a
	ld (hl),a			;4e1b
	add hl,de			;4e1c
	djnz gris_2_05		;4e1d
	jp banda_2_05_fin		;4e1f
tira_2_05:
	ld a,(0c7bah)		;4e22   ; lee: fase de las casillas en la fila 10 de la vista 2
	ld hl,07eaah		;4e25   ; los arranques de la banda 5
	call busca_el_trozo		;4e28   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c202h		;4e2b   ; donde va en el bufer
	push hl			;4e2e
	ld hl,08cfeh		;4e2f   ; la tira ya dibujada
	ld de,0004ah		;4e32   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4e35
banda_2_05_fin:
	pop bc			;4e38
	push bc			;4e39
	ld a,00bh		;4e3a   ; y la linea 11, por si la raya cae en ella
	call cruza_una_raya		;4e3c   ; a, linea; IX, la siguiente raya
	pop bc			;4e3f
	push bc			;4e40
	ld a,00ch		;4e41   ; banda 6: linea 12 de la vista, casillas de 52 puntos
	call cruza_una_raya		;4e43   ; a, linea; IX, la siguiente raya
	jp m,tira_2_06		;4e46   ; queda suelo: a copiar la tira
	ld a,055h		;4e49   ; detras de la pared: gris liso
	ld hl,0c204h		;4e4b   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4e4e
	ld b,020h		;4e51
gris_2_06:
	ld (hl),a			;4e53
	inc l			;4e54
	ld (hl),a			;4e55
	add hl,de			;4e56
	djnz gris_2_06		;4e57
	jp banda_2_06_fin		;4e59
tira_2_06:
	ld a,(0c7b8h)		;4e5c   ; lee: fase de las casillas en la fila 12 de la vista 2
	ld hl,07eeeh		;4e5f   ; los arranques de la banda 6
	call busca_el_trozo		;4e62   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c204h		;4e65   ; donde va en el bufer
	push hl			;4e68
	ld hl,08f5eh		;4e69   ; la tira ya dibujada
	ld de,00051h		;4e6c   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4e6f
banda_2_06_fin:
	pop bc			;4e72
	push bc			;4e73
	ld a,00dh		;4e74   ; y la linea 13, por si la raya cae en ella
	call cruza_una_raya		;4e76   ; a, linea; IX, la siguiente raya
	pop bc			;4e79
	push bc			;4e7a
	ld a,00eh		;4e7b   ; banda 7: linea 14 de la vista, casillas de 58 puntos
	call cruza_una_raya		;4e7d   ; a, linea; IX, la siguiente raya
	jp m,tira_2_07		;4e80   ; queda suelo: a copiar la tira
	ld a,0aah		;4e83   ; detras de la pared: gris liso
	ld hl,0c206h		;4e85   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4e88
	ld b,020h		;4e8b
gris_2_07:
	ld (hl),a			;4e8d
	inc l			;4e8e
	ld (hl),a			;4e8f
	add hl,de			;4e90
	djnz gris_2_07		;4e91
	jp banda_2_07_fin		;4e93
tira_2_07:
	ld a,(0c7b6h)		;4e96   ; lee: fase de las casillas en la fila 14 de la vista 2
	ld hl,07f32h		;4e99   ; los arranques de la banda 7
	call busca_el_trozo		;4e9c   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c206h		;4e9f   ; donde va en el bufer
	push hl			;4ea2
	ld hl,091f6h		;4ea3   ; la tira ya dibujada
	ld de,00059h		;4ea6   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4ea9
banda_2_07_fin:
	pop bc			;4eac
	push bc			;4ead
	ld a,00fh		;4eae   ; y la linea 15, por si la raya cae en ella
	call cruza_una_raya		;4eb0   ; a, linea; IX, la siguiente raya
	pop bc			;4eb3
	push bc			;4eb4
	ld a,010h		;4eb5   ; banda 8: linea 16 de la vista, casillas de 64 puntos
	call cruza_una_raya		;4eb7   ; a, linea; IX, la siguiente raya
	jp m,tira_2_08		;4eba   ; queda suelo: a copiar la tira
	ld a,055h		;4ebd   ; detras de la pared: gris liso
	ld hl,0c300h		;4ebf   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4ec2
	ld b,020h		;4ec5
gris_2_08:
	ld (hl),a			;4ec7
	inc l			;4ec8
	ld (hl),a			;4ec9
	add hl,de			;4eca
	djnz gris_2_08		;4ecb
	jp banda_2_08_fin		;4ecd
tira_2_08:
	ld a,(0c7b4h)		;4ed0   ; lee: fase de las casillas en la fila 16 de la vista 2
	ld hl,07f76h		;4ed3   ; los arranques de la banda 8
	call busca_el_trozo		;4ed6   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c300h		;4ed9   ; donde va en el bufer
	push hl			;4edc
	ld hl,094ceh		;4edd   ; la tira ya dibujada
	ld de,00050h		;4ee0   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4ee3
banda_2_08_fin:
	pop bc			;4ee6
	push bc			;4ee7
	ld a,011h		;4ee8   ; y la linea 17, por si la raya cae en ella
	call cruza_una_raya		;4eea   ; a, linea; IX, la siguiente raya
	pop bc			;4eed
	push bc			;4eee
	ld a,012h		;4eef   ; banda 9: linea 18 de la vista, casillas de 70 puntos
	call cruza_una_raya		;4ef1   ; a, linea; IX, la siguiente raya
	jp m,tira_2_09		;4ef4   ; queda suelo: a copiar la tira
	ld a,0aah		;4ef7   ; detras de la pared: gris liso
	ld hl,0c302h		;4ef9   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4efc
	ld b,020h		;4eff
gris_2_09:
	ld (hl),a			;4f01
	inc l			;4f02
	ld (hl),a			;4f03
	add hl,de			;4f04
	djnz gris_2_09		;4f05
	jp banda_2_09_fin		;4f07
tira_2_09:
	ld a,(0c7b2h)		;4f0a   ; lee: fase de las casillas en la fila 18 de la vista 2
	ld hl,07fbah		;4f0d   ; los arranques de la banda 9
	call busca_el_trozo		;4f10   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c302h		;4f13   ; donde va en el bufer
	push hl			;4f16
	ld hl,0975ah		;4f17   ; la tira ya dibujada
	ld de,00056h		;4f1a   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4f1d
banda_2_09_fin:
	pop bc			;4f20
	push bc			;4f21
	ld a,013h		;4f22   ; y la linea 19, por si la raya cae en ella
	call cruza_una_raya		;4f24   ; a, linea; IX, la siguiente raya
	pop bc			;4f27
	push bc			;4f28
	ld a,014h		;4f29   ; banda 10: linea 20 de la vista, casillas de 76 puntos
	call cruza_una_raya		;4f2b   ; a, linea; IX, la siguiente raya
	jp m,tira_2_10		;4f2e   ; queda suelo: a copiar la tira
	ld a,055h		;4f31   ; detras de la pared: gris liso
	ld hl,0c304h		;4f33   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4f36
	ld b,020h		;4f39
gris_2_10:
	ld (hl),a			;4f3b
	inc l			;4f3c
	ld (hl),a			;4f3d
	add hl,de			;4f3e
	djnz gris_2_10		;4f3f
	jp banda_2_10_fin		;4f41
tira_2_10:
	ld a,(0c7b0h)		;4f44   ; lee: fase de las casillas en la fila 20 de la vista 2
	ld hl,07ffeh		;4f47   ; los arranques de la banda 10
	call busca_el_trozo		;4f4a   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c304h		;4f4d   ; donde va en el bufer
	push hl			;4f50
	ld hl,09a16h		;4f51   ; la tira ya dibujada
	ld de,0005ch		;4f54   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4f57
banda_2_10_fin:
	pop bc			;4f5a
	push bc			;4f5b
	ld a,015h		;4f5c   ; y la linea 21, por si la raya cae en ella
	call cruza_una_raya		;4f5e   ; a, linea; IX, la siguiente raya
	pop bc			;4f61
	push bc			;4f62
	ld a,016h		;4f63   ; banda 11: linea 22 de la vista, casillas de 82 puntos
	call cruza_una_raya		;4f65   ; a, linea; IX, la siguiente raya
	jp m,tira_2_11		;4f68   ; queda suelo: a copiar la tira
	ld a,0aah		;4f6b   ; detras de la pared: gris liso
	ld hl,0c306h		;4f6d   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4f70
	ld b,020h		;4f73
gris_2_11:
	ld (hl),a			;4f75
	inc l			;4f76
	ld (hl),a			;4f77
	add hl,de			;4f78
	djnz gris_2_11		;4f79
	jp banda_2_11_fin		;4f7b
tira_2_11:
	ld a,(0c7aeh)		;4f7e   ; lee: fase de las casillas en la fila 22 de la vista 2
	ld hl,08042h		;4f81   ; los arranques de la banda 11
	call busca_el_trozo		;4f84   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c306h		;4f87   ; donde va en el bufer
	push hl			;4f8a
	ld hl,09d02h		;4f8b   ; la tira ya dibujada
	ld de,00062h		;4f8e   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4f91
banda_2_11_fin:
	pop bc			;4f94
	push bc			;4f95
	ld a,017h		;4f96   ; y la linea 23, por si la raya cae en ella
	call cruza_una_raya		;4f98   ; a, linea; IX, la siguiente raya
	pop bc			;4f9b
	push bc			;4f9c
	ld a,018h		;4f9d   ; banda 12: linea 24 de la vista, casillas de 88 puntos
	call cruza_una_raya		;4f9f   ; a, linea; IX, la siguiente raya
	jp m,tira_2_12		;4fa2   ; queda suelo: a copiar la tira
	ld a,055h		;4fa5   ; detras de la pared: gris liso
	ld hl,0c400h		;4fa7   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4faa
	ld b,020h		;4fad
gris_2_12:
	ld (hl),a			;4faf
	inc l			;4fb0
	ld (hl),a			;4fb1
	add hl,de			;4fb2
	djnz gris_2_12		;4fb3
	jp banda_2_12_fin		;4fb5
tira_2_12:
	ld a,(0c7ach)		;4fb8   ; lee: fase de las casillas en la fila 24 de la vista 2
	ld hl,08086h		;4fbb   ; los arranques de la banda 12
	call busca_el_trozo		;4fbe   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c400h		;4fc1   ; donde va en el bufer
	push hl			;4fc4
	ld hl,0a01eh		;4fc5   ; la tira ya dibujada
	ld de,00068h		;4fc8   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;4fcb
banda_2_12_fin:
	pop bc			;4fce
	push bc			;4fcf
	ld a,019h		;4fd0   ; y la linea 25, por si la raya cae en ella
	call cruza_una_raya		;4fd2   ; a, linea; IX, la siguiente raya
	pop bc			;4fd5
	push bc			;4fd6
	ld a,01ah		;4fd7   ; banda 13: linea 26 de la vista, casillas de 94 puntos
	call cruza_una_raya		;4fd9   ; a, linea; IX, la siguiente raya
	jp m,tira_2_13		;4fdc   ; queda suelo: a copiar la tira
	ld a,0aah		;4fdf   ; detras de la pared: gris liso
	ld hl,0c402h		;4fe1   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;4fe4
	ld b,020h		;4fe7
gris_2_13:
	ld (hl),a			;4fe9
	inc l			;4fea
	ld (hl),a			;4feb
	add hl,de			;4fec
	djnz gris_2_13		;4fed
	jp banda_2_13_fin		;4fef
tira_2_13:
	ld a,(0c7aah)		;4ff2   ; lee: fase de las casillas en la fila 26 de la vista 2
	ld hl,080cah		;4ff5   ; los arranques de la banda 13
	call busca_el_trozo		;4ff8   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c402h		;4ffb   ; donde va en el bufer
	push hl			;4ffe
	ld hl,0a36ah		;4fff   ; la tira ya dibujada
	ld de,0006eh		;5002   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;5005
banda_2_13_fin:
	pop bc			;5008
	push bc			;5009
	ld a,01bh		;500a   ; y la linea 27, por si la raya cae en ella
	call cruza_una_raya		;500c   ; a, linea; IX, la siguiente raya
	pop bc			;500f
	push bc			;5010
	ld a,01ch		;5011   ; banda 14: linea 28 de la vista, casillas de 100 puntos
	call cruza_una_raya		;5013   ; a, linea; IX, la siguiente raya
	jp m,tira_2_14		;5016   ; queda suelo: a copiar la tira
	ld a,055h		;5019   ; detras de la pared: gris liso
	ld hl,0c404h		;501b   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;501e
	ld b,020h		;5021
gris_2_14:
	ld (hl),a			;5023
	inc l			;5024
	ld (hl),a			;5025
	add hl,de			;5026
	djnz gris_2_14		;5027
	jp banda_2_14_fin		;5029
tira_2_14:
	ld a,(0c7a8h)		;502c   ; lee: fase de las casillas en la fila 28 de la vista 2
	ld hl,0810eh		;502f   ; los arranques de la banda 14
	call busca_el_trozo		;5032   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c404h		;5035   ; donde va en el bufer
	push hl			;5038
	ld hl,0a6e6h		;5039   ; la tira ya dibujada
	ld de,00074h		;503c   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;503f
banda_2_14_fin:
	pop bc			;5042
	push bc			;5043
	ld a,01dh		;5044   ; y la linea 29, por si la raya cae en ella
	call cruza_una_raya		;5046   ; a, linea; IX, la siguiente raya
	pop bc			;5049
	push bc			;504a
	ld a,01eh		;504b   ; banda 15: linea 30 de la vista, casillas de 106 puntos
	call cruza_una_raya		;504d   ; a, linea; IX, la siguiente raya
	jp m,tira_2_15		;5050   ; queda suelo: a copiar la tira
	ld a,0aah		;5053   ; detras de la pared: gris liso
	ld hl,0c406h		;5055   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;5058
	ld b,020h		;505b
gris_2_15:
	ld (hl),a			;505d
	inc l			;505e
	ld (hl),a			;505f
	add hl,de			;5060
	djnz gris_2_15		;5061
	jp banda_2_15_fin		;5063
tira_2_15:
	ld a,(0c7a6h)		;5066   ; lee: fase de las casillas en la fila 30 de la vista 2
	ld hl,08152h		;5069   ; los arranques de la banda 15
	call busca_el_trozo		;506c   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c406h		;506f   ; donde va en el bufer
	push hl			;5072
	ld hl,0aa92h		;5073   ; la tira ya dibujada
	ld de,0007ah		;5076   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;5079
banda_2_15_fin:
	pop bc			;507c
	push bc			;507d
	ld a,01fh		;507e   ; y la linea 31, por si la raya cae en ella
	call cruza_una_raya		;5080   ; a, linea; IX, la siguiente raya
	pop bc			;5083
	push bc			;5084
	ld a,020h		;5085   ; banda 16: linea 32 de la vista, casillas de 112 puntos
	call cruza_una_raya		;5087   ; a, linea; IX, la siguiente raya
	jp m,tira_2_16		;508a   ; queda suelo: a copiar la tira
	ld a,055h		;508d   ; detras de la pared: gris liso
	ld hl,0c500h		;508f   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;5092
	ld b,020h		;5095
gris_2_16:
	ld (hl),a			;5097
	inc l			;5098
	ld (hl),a			;5099
	add hl,de			;509a
	djnz gris_2_16		;509b
	jp banda_2_16_fin		;509d
tira_2_16:
	ld a,(0c7a4h)		;50a0   ; lee: fase de las casillas en la fila 32 de la vista 2
	ld hl,08196h		;50a3   ; los arranques de la banda 16
	call busca_el_trozo		;50a6   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c500h		;50a9   ; donde va en el bufer
	push hl			;50ac
	ld hl,0ae02h		;50ad   ; la tira ya dibujada
	ld de,00064h		;50b0   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;50b3
banda_2_16_fin:
	pop bc			;50b6
	push bc			;50b7
	ld a,021h		;50b8   ; y la linea 33, por si la raya cae en ella
	call cruza_una_raya		;50ba   ; a, linea; IX, la siguiente raya
	pop bc			;50bd
	push bc			;50be
	ld a,022h		;50bf   ; banda 17: linea 34 de la vista, casillas de 118 puntos
	call cruza_una_raya		;50c1   ; a, linea; IX, la siguiente raya
	jp m,tira_2_17		;50c4   ; queda suelo: a copiar la tira
	ld a,0aah		;50c7   ; detras de la pared: gris liso
	ld hl,0c502h		;50c9   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;50cc
	ld b,020h		;50cf
gris_2_17:
	ld (hl),a			;50d1
	inc l			;50d2
	ld (hl),a			;50d3
	add hl,de			;50d4
	djnz gris_2_17		;50d5
	jp banda_2_17_fin		;50d7
tira_2_17:
	ld a,(0c7a2h)		;50da   ; lee: fase de las casillas en la fila 34 de la vista 2
	ld hl,081dah		;50dd   ; los arranques de la banda 17
	call busca_el_trozo		;50e0   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c502h		;50e3   ; donde va en el bufer
	push hl			;50e6
	ld hl,0b12eh		;50e7   ; la tira ya dibujada
	ld de,00069h		;50ea   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;50ed
banda_2_17_fin:
	pop bc			;50f0
	push bc			;50f1
	ld a,023h		;50f2   ; y la linea 35, por si la raya cae en ella
	call cruza_una_raya		;50f4   ; a, linea; IX, la siguiente raya
	pop bc			;50f7
	push bc			;50f8
	ld a,024h		;50f9   ; banda 18: linea 36 de la vista, casillas de 124 puntos
	call cruza_una_raya		;50fb   ; a, linea; IX, la siguiente raya
	jp m,tira_2_18		;50fe   ; queda suelo: a copiar la tira
	ld a,055h		;5101   ; detras de la pared: gris liso
	ld hl,0c504h		;5103   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;5106
	ld b,020h		;5109
gris_2_18:
	ld (hl),a			;510b
	inc l			;510c
	ld (hl),a			;510d
	add hl,de			;510e
	djnz gris_2_18		;510f
	jp banda_2_18_fin		;5111
tira_2_18:
	ld a,(0c7a0h)		;5114   ; lee: fase de las casillas en la fila 36 de la vista 2
	ld hl,0821eh		;5117   ; los arranques de la banda 18
	call busca_el_trozo		;511a   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c504h		;511d   ; donde va en el bufer
	push hl			;5120
	ld hl,0b47eh		;5121   ; la tira ya dibujada
	ld de,0006dh		;5124   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;5127
banda_2_18_fin:
	pop bc			;512a
	push bc			;512b
	ld a,025h		;512c   ; y la linea 37, por si la raya cae en ella
	call cruza_una_raya		;512e   ; a, linea; IX, la siguiente raya
	pop bc			;5131
	push bc			;5132
	ld a,026h		;5133   ; banda 19: linea 38 de la vista, casillas de 130 puntos
	call cruza_una_raya		;5135   ; a, linea; IX, la siguiente raya
	jp m,tira_2_19		;5138   ; queda suelo: a copiar la tira
	ld a,0aah		;513b   ; detras de la pared: gris liso
	ld hl,0c506h		;513d   ; HL -> bufer de la vista: patrones que iran a la VRAM
	ld de,00007h		;5140
	ld b,020h		;5143
gris_2_19:
	ld (hl),a			;5145
	inc l			;5146
	ld (hl),a			;5147
	add hl,de			;5148
	djnz gris_2_19		;5149
	jp banda_2_19_fin		;514b
tira_2_19:
	ld a,(0c79eh)		;514e   ; lee: fase de las casillas en la fila 38 de la vista 2
	ld hl,08262h		;5151   ; los arranques de la banda 19
	call busca_el_trozo		;5154   ; con la fase (A) y el trozo (B), por que byte de la tira hay que empezar
	ld hl,0c506h		;5157   ; donde va en el bufer
	push hl			;515a
	ld hl,0b7f2h		;515b   ; la tira ya dibujada
	ld de,00072h		;515e   ; lo que mide cada una de sus cuatro copias
	call copia_la_tira		;5161
banda_2_19_fin:
	pop bc			;5164
	push bc			;5165
	ld a,027h		;5166   ; y la linea 39, por si la raya cae en ella
	call cruza_una_raya		;5168   ; a, linea; IX, la siguiente raya
	pop bc			;516b
	ld d,000h		;516c
	ret			;516e

; ----------------------------------------------------------------------
; DATOS cosas_vars: Variables de los postes y los sprites
;   0x516f..0x517c  (13 bytes)
DATA_cosas_vars:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 516f  .............

; ======================================================================
; CODIGO 0x517c..0x6063  (3815 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LO QUE HAY ENCIMA DEL SUELO: BOLA, RIVAL Y POSTES =====
; Las naves y la bola llevan sprites ampliados al doble, y no hay recorte: para que el rival no se salga de su vista por arriba o por abajo se
; usan tapaderas, cuatro sprites transparentes en la misma linea. El VDP solo dibuja cuatro por linea, y los que vienen detras no salen.
; ----------------------------------------------------------------------
cosas_1:		; Lo que ve la nave 1
	xor a			;517c
	ld (0517bh),a		;517d   ; guarda: la bola tapa a la nave rival
	ld a,000h		;5180
	ld (05178h),a		;5182   ; guarda: FF para la nave rival: se hunde tras el horizonte
	ld a,(0c80fh)		;5185   ; lee: de la nave 1 a la bola: por que lado cae, 0 a 3
	ld hl,0c70ch		;5188   ; HL -> hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	xor (hl)			;518b   ; comparado con: hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	xor 000h		;518c   ; la bola no cae por el lado hacia el que mira
	jp z,bola_al_frente		;518e
	scf			;5191
	jp bola_se_ve_o_no		;5192   ; acarreo: no se ve
bola_al_frente:
	ld bc,(0c812h)		;5195   ; lee: de la nave 1 a la bola: desvio por el otro eje, 1/256 de casilla
	ld hl,(0c810h)		;5199   ; lee: de la nave 1 a la bola: distancia por el eje mas largo, 1/256 de casilla
	call proyecta		;519c   ; distancia (HL) y desvio (BC) a fila (C) y columna (B) de la vista; con acarreo, no se ve
bola_se_ve_o_no:
	jp nc,bola_visible		;519f
	ld a,(0c896h)		;51a2   ; lee: bola en la vista 1: 1 si se ve
	or a			;51a5
	jp z,sin_bola		;51a6   ; ya estaba quitada
	di			;51a9   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,030h		;51aa   ; los dos sprites de la bola, a la linea 223: fuera
	out (099h),a		;51ac
	ld a,05bh		;51ae
	out (099h),a		;51b0
	ld a,0dfh		;51b2   ; linea 223: fuera de la pantalla
	out (098h),a		;51b4
	push hl			;51b6   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;51b7
	ei			;51b8
	di			;51b9   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,070h		;51ba   ; VRAM 0x1B70: Y del sprite 28, para escribir
	out (099h),a		;51bc
	ld a,05bh		;51be
	out (099h),a		;51c0
	ld a,0dfh		;51c2   ; linea 223: fuera de la pantalla
	out (098h),a		;51c4
	push hl			;51c6   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;51c7
	ei			;51c8
	xor a			;51c9
	ld (0c896h),a		;51ca   ; guarda: bola en la vista 1: 1 si se ve
sin_bola:
	ld a,080h		;51cd   ; 80: no se ve. Lo mira el droide
	ld (0c747h),a		;51cf   ; guarda: vista 1: columna de la bola menos 80; 80, no se ve
	jp rival_1		;51d2
bola_visible:
	ld a,b			;51d5   ; columna, contada desde el centro
	sub 080h		;51d6
	ld (0c747h),a		;51d8   ; guarda: vista 1: columna de la bola menos 80; 80, no se ve
	ld hl,0c89bh		;51db   ; HL -> bola en la vista 1: cuadro par o impar, para parpadear
	ld a,(hl)			;51de   ; un cuadro si y otro no
	xor 001h		;51df
	ld (hl),a			;51e1   ; guarda: bola en la vista 1: cuadro par o impar, para parpadear
	push bc			;51e2
	ld b,000h		;51e3
	ld hl,060a3h		;51e5   ; cual de los 14 tamanos toca segun la fila
	add hl,bc			;51e8
	ld a,(hl)			;51e9
	cp 008h		;51ea   ; los seis mas grandes alternan un dibujo si y otro no con el de al lado: la bola late
	jp c,bola_dibujo		;51ec
	ld hl,0c89bh		;51ef   ; HL -> bola en la vista 1: cuadro par o impar, para parpadear
	xor (hl)			;51f2   ; comparado con: bola en la vista 1: cuadro par o impar, para parpadear
bola_dibujo:
	ld e,a			;51f3
	ld a,(0c898h)		;51f4   ; lee: bola en la vista 1: que dibujo tiene cargado
	cp e			;51f7
	jp z,bola_sitio		;51f8   ; ya esta cargado
	ld a,e			;51fb
	ld (0c898h),a		;51fc   ; guarda: bola en la vista 1: que dibujo tiene cargado
	di			;51ff   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,080h		;5200   ; sprite 48: patron 0x3980 de la VRAM
	out (099h),a		;5202
	ld a,079h		;5204
	out (099h),a		;5206
	ld l,e			;5208
	ld h,000h		;5209
	add hl,hl			;520b   ; 32 bytes por dibujo
	add hl,hl			;520c
	add hl,hl			;520d
	add hl,hl			;520e
	add hl,hl			;520f
	ld de,07496h		;5210
	add hl,de			;5213
	call copia_un_sprite		;5214   ; 32 bytes a la VRAM
	ei			;5217
bola_sitio:
	pop bc			;5218
	ld (0c899h),bc		;5219   ; guarda: bola en la vista 1: donde estaba (+0)
	ld a,001h		;521d
	ld (0c896h),a		;521f   ; guarda: bola en la vista 1: 1 si se ve
	ld a,(0c87dh)		;5222   ; lee: rival en la vista 1: donde estaba (+0)
	cp c			;5225   ; la bola esta mas lejos que el rival
	exx			;5226
	jp nc,bola_detras		;5227   ; mas cerca: su sprite va delante
	ld a,0ffh		;522a
	ld (0517bh),a		;522c   ; guarda: la bola tapa a la nave rival
	di			;522f   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,070h		;5230   ; VRAM 0x1B70: Y del sprite 28, para escribir
	out (099h),a		;5232
	ld a,05bh		;5234
	out (099h),a		;5236
	ld a,0dfh		;5238   ; linea 223: fuera de la pantalla
	out (098h),a		;523a
	push hl			;523c   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;523d
	ei			;523e
	ld hl,01b30h		;523f   ; VRAM 0x1B30: Y del sprite 12
	jp bola_sprite		;5242
bola_detras:
	di			;5245   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,030h		;5246   ; VRAM 0x1B30: Y del sprite 12, para escribir
	out (099h),a		;5248
	ld a,05bh		;524a
	out (099h),a		;524c
	ld a,0dfh		;524e   ; linea 223: fuera de la pantalla
	out (098h),a		;5250
	push hl			;5252   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;5253
	ei			;5254
	ld hl,01b70h		;5255   ; y si no, el que va detras
bola_sprite:
	di			;5258   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,(04383h)		;5259   ; color, sin tocar el bit que corre el sprite 32 puntos
	ld c,a			;525c
	ld a,l			;525d
	add a,003h		;525e
	out (099h),a		;5260
	ld a,h			;5262
	out (099h),a		;5263
	push hl			;5265   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;5266
	in a,(098h)		;5267   ; lo que ya habia
	and 080h		;5269
	or c			;526b
	ld c,a			;526c
	ld a,l			;526d
	add a,003h		;526e
	out (099h),a		;5270
	ld a,h			;5272
	or 040h		;5273   ; el bit 6: para escribir
	out (099h),a		;5275
	ld a,c			;5277
	out (098h),a		;5278
	ld a,l			;527a
	out (099h),a		;527b
	ld a,h			;527d
	or 040h		;527e   ; el bit 6: para escribir
	out (099h),a		;5280
	ld a,018h		;5282   ; Y = 24: linea 25
	out (098h),a		;5284
	exx			;5286
	ld a,b			;5287
	sub 010h		;5288   ; centrada: medio ancho
	ld l,a			;528a
	sbc a,a			;528b
	ld h,a			;528c
	ld d,030h		;528d
	call x_de_un_sprite		;528f   ; columna HL (con signo) y patron D del sprite HL'
	ei			;5292
rival_1:
	ld a,0ffh		;5293
	ld (05178h),a		;5295   ; guarda: FF para la nave rival: se hunde tras el horizonte
	ld a,(0c808h)		;5298   ; lee: de la nave 1 a la 2: por que lado cae, 0 a 3
	ld hl,0c70ch		;529b   ; HL -> hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	xor (hl)			;529e   ; comparado con: hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	xor 000h		;529f
	jp z,rival_al_frente		;52a1   ; el rival no cae por el lado hacia el que mira
	scf			;52a4
	jp rival_se_ve_o_no		;52a5
rival_al_frente:
	ld bc,(0c80bh)		;52a8   ; lee: de la nave 1 a la 2: desvio por el otro eje, 1/256 de casilla
	ld hl,(0c809h)		;52ac   ; lee: de la nave 1 a la 2: distancia por el eje mas largo, 1/256 de casilla
	call proyecta		;52af   ; distancia (HL) y desvio (BC) a fila (C) y columna (B) de la vista; con acarreo, no se ve
rival_se_ve_o_no:
	jp nc,rival_visible		;52b2
	ld a,(0c87ah)		;52b5   ; lee: rival en la vista 1: 1 si se ve
	or a			;52b8
	jp z,sin_rival		;52b9   ; ya estaba quitado
	di			;52bc   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,038h		;52bd   ; sus siete sprites, fuera
	out (099h),a		;52bf
	ld a,05bh		;52c1
	out (099h),a		;52c3
	ld a,0dfh		;52c5   ; linea 223: fuera de la pantalla
	out (098h),a		;52c7
	push hl			;52c9   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;52ca
	ld a,03ch		;52cb   ; VRAM 0x1B3C: Y del sprite 15, para escribir
	out (099h),a		;52cd
	ld a,05bh		;52cf
	out (099h),a		;52d1
	ld a,0dfh		;52d3   ; linea 223: fuera de la pantalla
	out (098h),a		;52d5
	push hl			;52d7   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;52d8
	ld a,040h		;52d9   ; VRAM 0x1B40: Y del sprite 16, para escribir
	out (099h),a		;52db
	ld a,05bh		;52dd
	out (099h),a		;52df
	ld a,0dfh		;52e1   ; linea 223: fuera de la pantalla
	out (098h),a		;52e3
	push hl			;52e5   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;52e6
	ld a,044h		;52e7   ; VRAM 0x1B44: Y del sprite 17, para escribir
	out (099h),a		;52e9
	ld a,05bh		;52eb
	out (099h),a		;52ed
	ld a,0dfh		;52ef   ; linea 223: fuera de la pantalla
	out (098h),a		;52f1
	push hl			;52f3   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;52f4
	ld a,048h		;52f5   ; VRAM 0x1B48: Y del sprite 18, para escribir
	out (099h),a		;52f7
	ld a,05bh		;52f9
	out (099h),a		;52fb
	ld a,0dfh		;52fd   ; linea 223: fuera de la pantalla
	out (098h),a		;52ff
	push hl			;5301   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;5302
	ld a,04ch		;5303   ; VRAM 0x1B4C: Y del sprite 19, para escribir
	out (099h),a		;5305
	ld a,05bh		;5307
	out (099h),a		;5309
	ld a,0dfh		;530b   ; linea 223: fuera de la pantalla
	out (098h),a		;530d
	push hl			;530f   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;5310
	ld a,050h		;5311   ; VRAM 0x1B50: Y del sprite 20, para escribir
	out (099h),a		;5313
	ld a,05bh		;5315
	out (099h),a		;5317
	ld a,0dfh		;5319   ; linea 223: fuera de la pantalla
	out (098h),a		;531b
	push hl			;531d   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;531e
	ei			;531f
	xor a			;5320
	ld (0c87ah),a		;5321   ; guarda: rival en la vista 1: 1 si se ve
	ld hl,01b10h		;5324   ; y las tapaderas, debajo de la vista
	ld e,04fh		;5327
	scf			;5329
	di			;532a   ; sin interrupciones: la direccion del VDP va en dos mitades
	call tapaderas		;532b   ; cuatro sprites transparentes en la linea E (o tres, sin acarreo), todos en la columna 0
	ei			;532e
sin_rival:
	ld a,080h		;532f
	ld (0c748h),a		;5331   ; guarda: vista 1: columna del rival menos 80; 80, no se ve
	jp postes_1		;5334
rival_visible:
	ld a,b			;5337
	sub 080h		;5338
	ld (0c748h),a		;533a   ; guarda: vista 1: columna del rival menos 80; 80, no se ve
	ld hl,01b10h		;533d   ; VRAM 0x1B10: Y del sprite 4
	ld a,(05177h)		;5340   ; lee: FF si esta detras del horizonte (8 a 15 casillas)
	or a			;5343
	jp z,tapaderas_al_pie		;5344   ; no se ha hundido tras el horizonte
	ld e,027h		;5347   ; hundido: tapaderas en la linea 40, justo bajo el horizonte
	ld a,(0517bh)		;5349   ; lee: la bola tapa a la nave rival
	or a			;534c
	jp nz,tapaderas_hundido		;534d
	scf			;5350
tapaderas_hundido:
	jp rival_tapaderas		;5351
tapaderas_al_pie:
	ld e,04fh		;5354   ; tapaderas en la linea 80, al pie de la vista
	scf			;5356
rival_tapaderas:
	di			;5357   ; sin interrupciones: la direccion del VDP va en dos mitades
	call tapaderas		;5358   ; cuatro sprites transparentes en la linea E (o tres, sin acarreo), todos en la columna 0
	ei			;535b
	ld hl,0c87fh		;535c   ; HL -> rival en la vista 1: cuadro par o impar, para parpadear
	ld a,(hl)			;535f   ; lee: rival en la vista 1: cuadro par o impar, para parpadear
	xor 001h		;5360
	ld (hl),a			;5362   ; guarda: rival en la vista 1: cuadro par o impar, para parpadear
	ld a,(0c78bh)		;5363   ; lee: la bola y la nave 2: 1 nada, 0 la lleva, FF la acaba de empujar
	or a			;5366
	jp nz,sin_brillo		;5367   ; no la lleva
	ld a,(0c87fh)		;536a   ; lee: rival en la vista 1: cuadro par o impar, para parpadear
	or a			;536d
	jp nz,brillo_claro		;536e
	ld e,006h		;5371   ; si la lleva, el brillo del centro parpadea entre rojo y rojo claro
	jp brillo_elegido		;5373
brillo_claro:
	ld e,008h		;5376
brillo_elegido:
	jp pon_el_brillo		;5378
sin_brillo:
	ld e,001h		;537b   ; negro
pon_el_brillo:
	ld a,(0c881h)		;537d   ; lee: rival en la vista 1: color puesto
	cp e			;5380
	jp z,rival_dibujo		;5381
	ld a,e			;5384
	ld (0c881h),a		;5385   ; guarda: rival en la vista 1: color puesto
	di			;5388   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,03bh		;5389   ; VRAM 0x1B3B: color del sprite 14, para leer
	out (099h),a		;538b
	ld a,01bh		;538d
	out (099h),a		;538f
	push hl			;5391   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;5392
	in a,(098h)		;5393   ; de la VRAM
	and 080h		;5395
	or e			;5397
	ld e,a			;5398
	ld a,03bh		;5399   ; VRAM 0x1B3B: color del sprite 14, para escribir
	out (099h),a		;539b
	ld a,05bh		;539d
	out (099h),a		;539f
	ld a,e			;53a1
	out (098h),a		;53a2
	ei			;53a4
rival_dibujo:
	ld a,(0c78ah)		;53a5   ; lee: hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	ld hl,0c70ch		;53a8   ; HL -> hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	sub (hl)			;53ab   ; menos: hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	and 003h		;53ac   ; cuantos cuartos de vuelta hay entre las dos naves
	ld hl,0c87bh		;53ae   ; HL -> rival en la vista 1: de que lado estaba dibujado
	cp (hl)			;53b1   ; contra: rival en la vista 1: de que lado estaba dibujado
	jp nz,rival_tamano		;53b2
	ld hl,(0c87dh)		;53b5   ; lee: rival en la vista 1: donde estaba (+0)
	or a			;53b8
	sbc hl,bc		;53b9
	jp z,postes_1		;53bb   ; ni se ha movido ni ha girado: no hay nada que hacer
rival_tamano:
	push bc			;53be
	ld e,a			;53bf
	ex af,af'			;53c0
	ld a,(05177h)		;53c1   ; lee: FF si esta detras del horizonte (8 a 15 casillas)
	or a			;53c4
	jp z,rival_tamano_2		;53c5
	ld c,000h		;53c8   ; tras el horizonte, el mas pequeno
rival_tamano_2:
	ex af,af'			;53ca
	ld hl,06073h		;53cb   ; cual de los 14 tamanos toca segun la fila
	ld b,000h		;53ce
	add hl,bc			;53d0
	ld d,(hl)			;53d1
	rra			;53d2
	jp nc,rival_patrones		;53d3
	ld a,00eh		;53d6   ; de costado, los otros catorce
	add a,d			;53d8
	ld d,a			;53d9
rival_patrones:
	di			;53da   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,(0c880h)		;53db   ; lee: rival en la vista 1: cual de los dos juegos de patrones toca
	or a			;53de
	jp nz,rival_segundo_juego		;53df
	ld hl,039c0h		;53e2   ; dos juegos de patrones: carga uno mientras se ve el otro
	jp rival_carga_o_no		;53e5
rival_segundo_juego:
	ld hl,03b80h		;53e8   ; VRAM 0x3B80: patron del sprite 28
rival_carga_o_no:
	ld ix,0c875h		;53eb   ; IX -> rival en la vista 1: filas de sprites
	ld a,(0c87ch)		;53ef   ; lee: rival en la vista 1: que dibujo tiene cargado
	cp d			;53f2
	jp z,rival_espejo		;53f3
	ld a,00fh		;53f6
	call carga_la_nave		;53f8   ; patrones de la nave rival del tamano D a la VRAM (HL)
	jp rival_sitio		;53fb
rival_espejo:
	ld a,(0c87bh)		;53fe   ; lee: rival en la vista 1: de que lado estaba dibujado
	cp e			;5401
	jp z,rival_sitio		;5402
	or e			;5405
	and 001h		;5406   ; de costado, a un lado o al otro: es el mismo dibujo en espejo
	jp z,rival_sitio		;5408
	ld a,00fh		;540b
	call carga_la_nave		;540d   ; patrones de la nave rival del tamano D a la VRAM (HL)
rival_sitio:
	ld (0c87bh),de		;5410   ; guarda: rival en la vista 1: de que lado estaba dibujado
	pop bc			;5414
	ld (0c87dh),bc		;5415   ; guarda: rival en la vista 1: donde estaba (+0)
	ld a,001h		;5419
	ld (0c87ah),a		;541b   ; guarda: rival en la vista 1: 1 si se ve
	ld a,c			;541e
	add a,027h		;541f
	ld c,a			;5421
	exx			;5422
	ld hl,01b38h		;5423   ; VRAM 0x1B38: Y del sprite 14
	ld a,l			;5426
	out (099h),a		;5427
	ld a,h			;5429
	or 040h		;542a   ; el bit 6: para escribir
	out (099h),a		;542c
	exx			;542e
	ld a,(0c880h)		;542f   ; lee: rival en la vista 1: cual de los dos juegos de patrones toca
	or a			;5432
	jp z,rival_primer_juego		;5433
	ld d,038h		;5436
	jp rival_sprites		;5438
rival_primer_juego:
	ld d,070h		;543b
rival_sprites:
	call coloca_la_nave		;543d   ; los sprites del rival, en su columna B y fila C
	ei			;5440
postes_1:		; Que postes se ven y donde
	ld a,(0c70ch)		;5441   ; lee: hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	rra			;5444
	jp nc,mira_de_frente_a_y55		;5445
	ld a,(0c705h)		;5448   ; lee: Y de la nave 1, casillas
	cp 01bh		;544b
	ccf			;544d   ; mira de costado: la porteria de la mitad en la que esta
	jp que_porteria		;544e
mira_de_frente_a_y55:
	xor 001h		;5451
	rra			;5453
que_porteria:
	jp c,postes_de_y55		;5454
	ld de,(0c839h)		;5457   ; poste de mas X de Y=0: lado, distancia y desvio, como en 0x0EDA
	ld b,000h		;545b
	ld a,d			;545d
	cp 080h		;545e
	jr c,poste_a_y		;5460
	ld de,(0c83bh)		;5462   ; lee: nave 1 menos poste de mas X de Y=0, en X, 1/256 de casilla
	ld b,002h		;5466
poste_a_y:
	ld hl,(0c835h)		;5468   ; lee: poste de mas X de Y=0 menos nave 1, en Y, 1/256 de casilla
	ld c,000h		;546b
	ld a,h			;546d
	cp 080h		;546e
	jr c,poste_a_mayor		;5470
	ld hl,(0c837h)		;5472   ; lee: nave 1 menos poste de mas X de Y=0, en Y, 1/256 de casilla
	ld c,002h		;5475
poste_a_mayor:
	push hl			;5477
	push de			;5478
	sbc hl,de		;5479
	pop de			;547b
	pop hl			;547c
	jr c,poste_a_x		;547d
	ld (05171h),hl		;547f   ; guarda: poste: distancia, 1/256 de casilla
	ld a,c			;5482
	xor 002h		;5483
	ld e,a			;5485
	ld d,000h		;5486
	ld hl,0c839h		;5488   ; HL -> poste de mas X de Y=0 menos nave 1, en X, 1/256 de casilla
	add hl,de			;548b
	ld e,(hl)			;548c
	inc hl			;548d
	ld d,(hl)			;548e
	ld (05173h),de		;548f   ; guarda: poste: desvio de lado, 1/256 de casilla
	ld hl,(0c839h)		;5493   ; lee: poste de mas X de Y=0 menos nave 1, en X, 1/256 de casilla
	ld (05175h),hl		;5496   ; guarda: poste: otro eje, 1/256 de casilla
	ld a,c			;5499
	jr poste_a_lado		;549a
poste_a_x:
	ld (05171h),de		;549c   ; guarda: poste: distancia, 1/256 de casilla
	ld e,b			;54a0
	ld d,000h		;54a1
	ld hl,0c835h		;54a3   ; HL -> poste de mas X de Y=0 menos nave 1, en Y, 1/256 de casilla
	add hl,de			;54a6
	ld e,(hl)			;54a7
	inc hl			;54a8
	ld d,(hl)			;54a9
	ld (05173h),de		;54aa   ; guarda: poste: desvio de lado, 1/256 de casilla
	ld hl,(0c835h)		;54ae   ; lee: poste de mas X de Y=0 menos nave 1, en Y, 1/256 de casilla
	ld (05175h),hl		;54b1   ; guarda: poste: otro eje, 1/256 de casilla
	ld a,b			;54b4
	or 001h		;54b5
poste_a_lado:
	ld (05170h),a		;54b7   ; guarda: poste: por que lado se ve
	ld a,000h		;54ba
	ld (05178h),a		;54bc   ; guarda: FF para la nave rival: se hunde tras el horizonte
	ld a,(05170h)		;54bf   ; lee: poste: por que lado se ve
	ld hl,0c70ch		;54c2   ; HL -> hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	xor (hl)			;54c5   ; comparado con: hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	xor 000h		;54c6
	jp z,poste_a_al_frente		;54c8
	scf			;54cb
	jp poste_a_pinta		;54cc
poste_a_al_frente:
	ld bc,(05173h)		;54cf   ; lee: poste: desvio de lado, 1/256 de casilla
	ld hl,(05171h)		;54d3   ; lee: poste: distancia, 1/256 de casilla
	call proyecta		;54d6   ; distancia (HL) y desvio (BC) a fila (C) y columna (B) de la vista; con acarreo, no se ve
poste_a_pinta:
	push af			;54d9
	push bc			;54da
	ld a,(0014ah)		;54db   ; lee: se ha pintado un poste en la vista de la nave 1
	or a			;54de
	call nz,limpia_el_cielo		;54df   ; el primero limpia la fila del cielo
	pop bc			;54e2
	pop af			;54e3
	jp c,poste_a_no		;54e4
	push bc			;54e7
	ld a,001h		;54e8
	ld (0014ah),a		;54ea   ; guarda: se ha pintado un poste en la vista de la nave 1
	call poste		;54ed   ; una barra vertical
	pop af			;54f0
	jp poste_b		;54f1
poste_a_no:
	xor a			;54f4
poste_b:
	push af			;54f5
	ld de,(0c841h)		;54f6   ; el de menos X
	ld b,000h		;54fa
	ld a,d			;54fc
	cp 080h		;54fd
	jr c,poste_b_y		;54ff
	ld de,(0c843h)		;5501   ; lee: nave 1 menos poste de menos X de Y=0, en X, 1/256 de casilla
	ld b,002h		;5505
poste_b_y:
	ld hl,(0c83dh)		;5507   ; lee: poste de menos X de Y=0 menos nave 1, en Y, 1/256 de casilla
	ld c,000h		;550a
	ld a,h			;550c
	cp 080h		;550d
	jr c,poste_b_mayor		;550f
	ld hl,(0c83fh)		;5511   ; lee: nave 1 menos poste de menos X de Y=0, en Y, 1/256 de casilla
	ld c,002h		;5514
poste_b_mayor:
	push hl			;5516
	push de			;5517
	sbc hl,de		;5518
	pop de			;551a
	pop hl			;551b
	jr c,poste_b_x		;551c
	ld (05171h),hl		;551e   ; guarda: poste: distancia, 1/256 de casilla
	ld a,c			;5521
	xor 002h		;5522
	ld e,a			;5524
	ld d,000h		;5525
	ld hl,0c841h		;5527   ; HL -> poste de menos X de Y=0 menos nave 1, en X, 1/256 de casilla
	add hl,de			;552a
	ld e,(hl)			;552b
	inc hl			;552c
	ld d,(hl)			;552d
	ld (05173h),de		;552e   ; guarda: poste: desvio de lado, 1/256 de casilla
	ld hl,(0c841h)		;5532   ; lee: poste de menos X de Y=0 menos nave 1, en X, 1/256 de casilla
	ld (05175h),hl		;5535   ; guarda: poste: otro eje, 1/256 de casilla
	ld a,c			;5538
	jr poste_b_lado		;5539
poste_b_x:
	ld (05171h),de		;553b   ; guarda: poste: distancia, 1/256 de casilla
	ld e,b			;553f
	ld d,000h		;5540
	ld hl,0c83dh		;5542   ; HL -> poste de menos X de Y=0 menos nave 1, en Y, 1/256 de casilla
	add hl,de			;5545
	ld e,(hl)			;5546
	inc hl			;5547
	ld d,(hl)			;5548
	ld (05173h),de		;5549   ; guarda: poste: desvio de lado, 1/256 de casilla
	ld hl,(0c83dh)		;554d   ; lee: poste de menos X de Y=0 menos nave 1, en Y, 1/256 de casilla
	ld (05175h),hl		;5550   ; guarda: poste: otro eje, 1/256 de casilla
	ld a,b			;5553
	or 001h		;5554
poste_b_lado:
	ld (05170h),a		;5556   ; guarda: poste: por que lado se ve
	ld a,000h		;5559
	ld (05178h),a		;555b   ; guarda: FF para la nave rival: se hunde tras el horizonte
	ld a,(05170h)		;555e   ; lee: poste: por que lado se ve
	ld hl,0c70ch		;5561   ; HL -> hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	xor (hl)			;5564   ; comparado con: hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	xor 000h		;5565
	jp z,poste_b_al_frente		;5567
	scf			;556a
	jp poste_b_pinta		;556b
poste_b_al_frente:
	ld bc,(05173h)		;556e   ; lee: poste: desvio de lado, 1/256 de casilla
	ld hl,(05171h)		;5572   ; lee: poste: distancia, 1/256 de casilla
	call proyecta		;5575   ; distancia (HL) y desvio (BC) a fila (C) y columna (B) de la vista; con acarreo, no se ve
poste_b_pinta:
	push af			;5578
	push bc			;5579
	ld a,(0014ah)		;557a   ; lee: se ha pintado un poste en la vista de la nave 1
	or a			;557d
	call nz,limpia_el_cielo		;557e   ; la primera vez en cada dibujo, la fila de encima del suelo a cero
	pop bc			;5581
	pop af			;5582
	jp c,poste_b_no		;5583
	push bc			;5586
	ld a,001h		;5587
	ld (0014ah),a		;5589   ; guarda: se ha pintado un poste en la vista de la nave 1
	call poste		;558c   ; barra vertical en la columna B
	pop af			;558f
	jp ordena_los_postes		;5590
poste_b_no:
	xor a			;5593
ordena_los_postes:
	pop bc			;5594
	cp b			;5595
	jp nc,guarda_los_postes		;5596   ; el de la izquierda y el de la derecha, para el droide
	ld c,a			;5599
	ld a,b			;559a
	ld b,c			;559b
guarda_los_postes:
	sub 080h		;559c
	ld (0c74ah),a		;559e   ; guarda: vista 1: columna del poste de la derecha menos 80
	ld a,b			;55a1
	sub 080h		;55a2
	ld (0c749h),a		;55a4   ; guarda: vista 1: columna del poste de la izquierda menos 80
	jp cosas_1_fin		;55a7
postes_de_y55:		; Lo mismo con la porteria de Y=55
	ld de,(0c849h)		;55aa   ; lee: poste de mas X de Y=55 menos nave 1, en X, 1/256 de casilla
	ld b,000h		;55ae
	ld a,d			;55b0
	cp 080h		;55b1
	jr c,poste_c_y		;55b3
	ld de,(0c84bh)		;55b5   ; lee: nave 1 menos poste de mas X de Y=55, en X, 1/256 de casilla
	ld b,002h		;55b9
poste_c_y:
	ld hl,(0c845h)		;55bb   ; lee: poste de mas X de Y=55 menos nave 1, en Y, 1/256 de casilla
	ld c,000h		;55be
	ld a,h			;55c0
	cp 080h		;55c1
	jr c,poste_c_mayor		;55c3
	ld hl,(0c847h)		;55c5   ; lee: nave 1 menos poste de mas X de Y=55, en Y, 1/256 de casilla
	ld c,002h		;55c8
poste_c_mayor:
	push hl			;55ca
	push de			;55cb
	sbc hl,de		;55cc
	pop de			;55ce
	pop hl			;55cf
	jr c,poste_c_x		;55d0
	ld (05171h),hl		;55d2   ; guarda: poste: distancia, 1/256 de casilla
	ld a,c			;55d5
	xor 002h		;55d6
	ld e,a			;55d8
	ld d,000h		;55d9
	ld hl,0c849h		;55db   ; HL -> poste de mas X de Y=55 menos nave 1, en X, 1/256 de casilla
	add hl,de			;55de
	ld e,(hl)			;55df
	inc hl			;55e0
	ld d,(hl)			;55e1
	ld (05173h),de		;55e2   ; guarda: poste: desvio de lado, 1/256 de casilla
	ld hl,(0c849h)		;55e6   ; lee: poste de mas X de Y=55 menos nave 1, en X, 1/256 de casilla
	ld (05175h),hl		;55e9   ; guarda: poste: otro eje, 1/256 de casilla
	ld a,c			;55ec
	jr poste_c_lado		;55ed
poste_c_x:
	ld (05171h),de		;55ef   ; guarda: poste: distancia, 1/256 de casilla
	ld e,b			;55f3
	ld d,000h		;55f4
	ld hl,0c845h		;55f6   ; HL -> poste de mas X de Y=55 menos nave 1, en Y, 1/256 de casilla
	add hl,de			;55f9
	ld e,(hl)			;55fa
	inc hl			;55fb
	ld d,(hl)			;55fc
	ld (05173h),de		;55fd   ; guarda: poste: desvio de lado, 1/256 de casilla
	ld hl,(0c845h)		;5601   ; lee: poste de mas X de Y=55 menos nave 1, en Y, 1/256 de casilla
	ld (05175h),hl		;5604   ; guarda: poste: otro eje, 1/256 de casilla
	ld a,b			;5607
	or 001h		;5608
poste_c_lado:
	ld (05170h),a		;560a   ; guarda: poste: por que lado se ve
	ld a,000h		;560d
	ld (05178h),a		;560f   ; guarda: FF para la nave rival: se hunde tras el horizonte
	ld a,(05170h)		;5612   ; lee: poste: por que lado se ve
	ld hl,0c70ch		;5615   ; HL -> hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	xor (hl)			;5618   ; comparado con: hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	xor 000h		;5619
	jp z,poste_c_al_frente		;561b
	scf			;561e
	jp poste_c_pinta		;561f
poste_c_al_frente:
	ld bc,(05173h)		;5622   ; lee: poste: desvio de lado, 1/256 de casilla
	ld hl,(05171h)		;5626   ; lee: poste: distancia, 1/256 de casilla
	call proyecta		;5629   ; distancia (HL) y desvio (BC) a fila (C) y columna (B) de la vista; con acarreo, no se ve
poste_c_pinta:
	push af			;562c
	push bc			;562d
	ld a,(0014ah)		;562e   ; lee: se ha pintado un poste en la vista de la nave 1
	or a			;5631
	call nz,limpia_el_cielo		;5632   ; la primera vez en cada dibujo, la fila de encima del suelo a cero
	pop bc			;5635
	pop af			;5636
	jp c,poste_c_no		;5637
	push bc			;563a
	ld a,001h		;563b
	ld (0014ah),a		;563d   ; guarda: se ha pintado un poste en la vista de la nave 1
	call poste		;5640   ; barra vertical en la columna B
	pop af			;5643
	jp poste_d		;5644
poste_c_no:
	xor a			;5647
poste_d:
	push af			;5648
	ld de,(0c851h)		;5649   ; lee: poste de menos X de Y=55 menos nave 1, en X, 1/256 de casilla
	ld b,000h		;564d
	ld a,d			;564f
	cp 080h		;5650
	jr c,poste_d_y		;5652
	ld de,(0c853h)		;5654   ; lee: nave 1 menos poste de menos X de Y=55, en X, 1/256 de casilla
	ld b,002h		;5658
poste_d_y:
	ld hl,(0c84dh)		;565a   ; lee: poste de menos X de Y=55 menos nave 1, en Y, 1/256 de casilla
	ld c,000h		;565d
	ld a,h			;565f
	cp 080h		;5660
	jr c,poste_d_mayor		;5662
	ld hl,(0c84fh)		;5664   ; lee: nave 1 menos poste de menos X de Y=55, en Y, 1/256 de casilla
	ld c,002h		;5667
poste_d_mayor:
	push hl			;5669
	push de			;566a
	sbc hl,de		;566b
	pop de			;566d
	pop hl			;566e
	jr c,poste_d_x		;566f
	ld (05171h),hl		;5671   ; guarda: poste: distancia, 1/256 de casilla
	ld a,c			;5674
	xor 002h		;5675
	ld e,a			;5677
	ld d,000h		;5678
	ld hl,0c851h		;567a   ; HL -> poste de menos X de Y=55 menos nave 1, en X, 1/256 de casilla
	add hl,de			;567d
	ld e,(hl)			;567e
	inc hl			;567f
	ld d,(hl)			;5680
	ld (05173h),de		;5681   ; guarda: poste: desvio de lado, 1/256 de casilla
	ld hl,(0c851h)		;5685   ; lee: poste de menos X de Y=55 menos nave 1, en X, 1/256 de casilla
	ld (05175h),hl		;5688   ; guarda: poste: otro eje, 1/256 de casilla
	ld a,c			;568b
	jr poste_d_lado		;568c
poste_d_x:
	ld (05171h),de		;568e   ; guarda: poste: distancia, 1/256 de casilla
	ld e,b			;5692
	ld d,000h		;5693
	ld hl,0c84dh		;5695   ; HL -> poste de menos X de Y=55 menos nave 1, en Y, 1/256 de casilla
	add hl,de			;5698
	ld e,(hl)			;5699
	inc hl			;569a
	ld d,(hl)			;569b
	ld (05173h),de		;569c   ; guarda: poste: desvio de lado, 1/256 de casilla
	ld hl,(0c84dh)		;56a0   ; lee: poste de menos X de Y=55 menos nave 1, en Y, 1/256 de casilla
	ld (05175h),hl		;56a3   ; guarda: poste: otro eje, 1/256 de casilla
	ld a,b			;56a6
	or 001h		;56a7
poste_d_lado:
	ld (05170h),a		;56a9   ; guarda: poste: por que lado se ve
	ld a,000h		;56ac
	ld (05178h),a		;56ae   ; guarda: FF para la nave rival: se hunde tras el horizonte
	ld a,(05170h)		;56b1   ; lee: poste: por que lado se ve
	ld hl,0c70ch		;56b4   ; HL -> hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	xor (hl)			;56b7   ; comparado con: hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	xor 000h		;56b8
	jp z,poste_d_al_frente		;56ba
	scf			;56bd
	jp poste_d_pinta		;56be
poste_d_al_frente:
	ld bc,(05173h)		;56c1   ; lee: poste: desvio de lado, 1/256 de casilla
	ld hl,(05171h)		;56c5   ; lee: poste: distancia, 1/256 de casilla
	call proyecta		;56c8   ; distancia (HL) y desvio (BC) a fila (C) y columna (B) de la vista; con acarreo, no se ve
poste_d_pinta:
	push af			;56cb
	push bc			;56cc
	ld a,(0014ah)		;56cd   ; lee: se ha pintado un poste en la vista de la nave 1
	or a			;56d0
	call nz,limpia_el_cielo		;56d1   ; la primera vez en cada dibujo, la fila de encima del suelo a cero
	pop bc			;56d4
	pop af			;56d5
	jp c,poste_d_no		;56d6
	push bc			;56d9
	ld a,001h		;56da
	ld (0014ah),a		;56dc   ; guarda: se ha pintado un poste en la vista de la nave 1
	call poste		;56df   ; barra vertical en la columna B
	pop af			;56e2
	jp ordena_los_postes_2		;56e3
poste_d_no:
	xor a			;56e6
ordena_los_postes_2:
	pop bc			;56e7
	cp b			;56e8
	jp nc,guarda_los_postes_2		;56e9
	ld c,a			;56ec
	ld a,b			;56ed
	ld b,c			;56ee
guarda_los_postes_2:
	sub 080h		;56ef
	ld (0c74ah),a		;56f1   ; guarda: vista 1: columna del poste de la derecha menos 80
	ld a,b			;56f4
	sub 080h		;56f5
	ld (0c749h),a		;56f7   ; guarda: vista 1: columna del poste de la izquierda menos 80
cosas_1_fin:
	ret			;56fa
cosas_2:		; Lo que ve la nave 2: igual, con el lado cambiado (xor 2) y los otros sprites
	xor a			;56fb
	ld (0517bh),a		;56fc   ; guarda: la bola tapa a la nave rival
	ld a,000h		;56ff
	ld (05178h),a		;5701   ; guarda: FF para la nave rival: se hunde tras el horizonte
	ld a,(0c816h)		;5704   ; lee: de la bola a la nave 2: por que lado cae, 0 a 3
	ld hl,0c78ah		;5707   ; HL -> hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	xor (hl)			;570a   ; comparado con: hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	xor 002h		;570b
	jp z,bola_al_frente_2		;570d
	scf			;5710
	jp bola_se_ve_o_no_2		;5711
bola_al_frente_2:
	ld bc,(0c819h)		;5714   ; lee: de la bola a la nave 2: desvio por el otro eje, 1/256 de casilla
	ld hl,(0c817h)		;5718   ; lee: de la bola a la nave 2: distancia por el eje mas largo, 1/256 de casilla
	call proyecta		;571b   ; distancia (HL) y desvio (BC) a fila (C) y columna (B) de la vista; con acarreo, no se ve
bola_se_ve_o_no_2:
	jp nc,bola_visible_2		;571e
	ld a,(0c8a4h)		;5721   ; lee: bola en la vista 2: 1 si se ve
	or a			;5724
	jp z,sin_bola_2		;5725
	di			;5728   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,034h		;5729   ; VRAM 0x1B34: Y del sprite 13, para escribir
	out (099h),a		;572b
	ld a,05bh		;572d
	out (099h),a		;572f
	ld a,0dfh		;5731   ; linea 223: fuera de la pantalla
	out (098h),a		;5733
	push hl			;5735   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;5736
	ei			;5737
	di			;5738   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,074h		;5739   ; VRAM 0x1B74: Y del sprite 29, para escribir
	out (099h),a		;573b
	ld a,05bh		;573d
	out (099h),a		;573f
	ld a,0dfh		;5741   ; linea 223: fuera de la pantalla
	out (098h),a		;5743
	push hl			;5745   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;5746
	ei			;5747
	xor a			;5748
	ld (0c8a4h),a		;5749   ; guarda: bola en la vista 2: 1 si se ve
sin_bola_2:
	ld a,080h		;574c
	ld (0c7c5h),a		;574e   ; guarda: vista 2: columna de la bola menos 80; 80, no se ve
	jp rival_2		;5751
bola_visible_2:
	ld a,b			;5754
	sub 080h		;5755
	ld (0c7c5h),a		;5757   ; guarda: vista 2: columna de la bola menos 80; 80, no se ve
	ld hl,0c8a9h		;575a   ; HL -> bola en la vista 2: cuadro par o impar, para parpadear
	ld a,(hl)			;575d   ; lee: bola en la vista 2: cuadro par o impar, para parpadear
	xor 001h		;575e
	ld (hl),a			;5760   ; guarda: bola en la vista 2: cuadro par o impar, para parpadear
	push bc			;5761
	ld b,000h		;5762
	ld hl,060a3h		;5764
	add hl,bc			;5767
	ld a,(hl)			;5768
	cp 008h		;5769
	jp c,bola_dibujo_2		;576b
	ld hl,0c8a9h		;576e   ; HL -> bola en la vista 2: cuadro par o impar, para parpadear
	xor (hl)			;5771   ; comparado con: bola en la vista 2: cuadro par o impar, para parpadear
bola_dibujo_2:
	ld e,a			;5772
	ld a,(0c8a6h)		;5773   ; lee: bola en la vista 2: que dibujo tiene cargado
	cp e			;5776
	jp z,bola_sitio_2		;5777
	ld a,e			;577a
	ld (0c8a6h),a		;577b   ; guarda: bola en la vista 2: que dibujo tiene cargado
	di			;577e   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,0a0h		;577f   ; sprite 52: patron 0x39A0
	out (099h),a		;5781
	ld a,079h		;5783
	out (099h),a		;5785
	ld l,e			;5787
	ld h,000h		;5788
	add hl,hl			;578a
	add hl,hl			;578b
	add hl,hl			;578c
	add hl,hl			;578d
	add hl,hl			;578e
	ld de,07496h		;578f
	add hl,de			;5792
	call copia_un_sprite		;5793   ; 32 bytes a la VRAM
	ei			;5796
bola_sitio_2:
	pop bc			;5797
	ld (0c8a7h),bc		;5798   ; guarda: bola en la vista 2: donde estaba (+0)
	ld a,001h		;579c
	ld (0c8a4h),a		;579e   ; guarda: bola en la vista 2: 1 si se ve
	ld a,(0c88bh)		;57a1   ; lee: rival en la vista 2: donde estaba (+0)
	cp c			;57a4
	exx			;57a5
	jp nc,bola_detras_2		;57a6
	ld a,0ffh		;57a9
	ld (0517bh),a		;57ab   ; guarda: la bola tapa a la nave rival
	di			;57ae   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,074h		;57af   ; VRAM 0x1B74: Y del sprite 29, para escribir
	out (099h),a		;57b1
	ld a,05bh		;57b3
	out (099h),a		;57b5
	ld a,0dfh		;57b7   ; linea 223: fuera de la pantalla
	out (098h),a		;57b9
	push hl			;57bb   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;57bc
	ei			;57bd
	ld hl,01b34h		;57be   ; VRAM 0x1B34: Y del sprite 13
	jp bola_sprite_2		;57c1
bola_detras_2:
	di			;57c4   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,034h		;57c5   ; VRAM 0x1B34: Y del sprite 13, para escribir
	out (099h),a		;57c7
	ld a,05bh		;57c9
	out (099h),a		;57cb
	ld a,0dfh		;57cd   ; linea 223: fuera de la pantalla
	out (098h),a		;57cf
	push hl			;57d1   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;57d2
	ei			;57d3
	ld hl,01b74h		;57d4   ; VRAM 0x1B74: Y del sprite 29
bola_sprite_2:
	di			;57d7   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,(04383h)		;57d8   ; lee: color de la bola: D nave 1, 9 nave 2, A suelta
	ld c,a			;57db
	ld a,l			;57dc   ; X, patron y color del sprite
	add a,003h		;57dd
	out (099h),a		;57df
	ld a,h			;57e1
	out (099h),a		;57e2
	push hl			;57e4   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;57e5
	in a,(098h)		;57e6   ; de la VRAM
	and 080h		;57e8
	or c			;57ea
	ld c,a			;57eb
	ld a,l			;57ec
	add a,003h		;57ed
	out (099h),a		;57ef
	ld a,h			;57f1
	or 040h		;57f2   ; el bit 6: para escribir
	out (099h),a		;57f4
	ld a,c			;57f6
	out (098h),a		;57f7
	ld a,l			;57f9
	out (099h),a		;57fa
	ld a,h			;57fc
	or 040h		;57fd   ; el bit 6: para escribir
	out (099h),a		;57ff
	ld a,080h		;5801   ; Y = 128: linea 129
	out (098h),a		;5803
	exx			;5805
	ld a,b			;5806
	sub 010h		;5807
	ld l,a			;5809
	sbc a,a			;580a
	ld h,a			;580b
	ld d,034h		;580c
	call x_de_un_sprite		;580e   ; columna HL (con signo) y patron D del sprite HL'
	ei			;5811
rival_2:
	ld a,0ffh		;5812
	ld (05178h),a		;5814   ; guarda: FF para la nave rival: se hunde tras el horizonte
	ld a,(0c808h)		;5817   ; lee: de la nave 1 a la 2: por que lado cae, 0 a 3
	ld hl,0c78ah		;581a   ; HL -> hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	xor (hl)			;581d   ; comparado con: hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	xor 002h		;581e
	jp z,rival_al_frente_2		;5820
	scf			;5823
	jp rival_se_ve_o_no_2		;5824
rival_al_frente_2:
	ld bc,(0c80bh)		;5827   ; lee: de la nave 1 a la 2: desvio por el otro eje, 1/256 de casilla
	ld hl,(0c809h)		;582b   ; lee: de la nave 1 a la 2: distancia por el eje mas largo, 1/256 de casilla
	call proyecta		;582e   ; distancia (HL) y desvio (BC) a fila (C) y columna (B) de la vista; con acarreo, no se ve
rival_se_ve_o_no_2:
	jp nc,rival_visible_2		;5831
	ld a,(0c888h)		;5834   ; lee: rival en la vista 2: 1 si se ve
	or a			;5837
	jp z,sin_rival_2		;5838
	di			;583b   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,054h		;583c   ; VRAM 0x1B54: Y del sprite 21, para escribir
	out (099h),a		;583e
	ld a,05bh		;5840
	out (099h),a		;5842
	ld a,0dfh		;5844   ; linea 223: fuera de la pantalla
	out (098h),a		;5846
	push hl			;5848   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;5849
	ld a,058h		;584a   ; VRAM 0x1B58: Y del sprite 22, para escribir
	out (099h),a		;584c
	ld a,05bh		;584e
	out (099h),a		;5850
	ld a,0dfh		;5852   ; linea 223: fuera de la pantalla
	out (098h),a		;5854
	push hl			;5856   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;5857
	ld a,05ch		;5858   ; VRAM 0x1B5C: Y del sprite 23, para escribir
	out (099h),a		;585a
	ld a,05bh		;585c
	out (099h),a		;585e
	ld a,0dfh		;5860   ; linea 223: fuera de la pantalla
	out (098h),a		;5862
	push hl			;5864   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;5865
	ld a,060h		;5866   ; VRAM 0x1B60: Y del sprite 24, para escribir
	out (099h),a		;5868
	ld a,05bh		;586a
	out (099h),a		;586c
	ld a,0dfh		;586e   ; linea 223: fuera de la pantalla
	out (098h),a		;5870
	push hl			;5872   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;5873
	ld a,064h		;5874   ; VRAM 0x1B64: Y del sprite 25, para escribir
	out (099h),a		;5876
	ld a,05bh		;5878
	out (099h),a		;587a
	ld a,0dfh		;587c   ; linea 223: fuera de la pantalla
	out (098h),a		;587e
	push hl			;5880   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;5881
	ld a,068h		;5882   ; VRAM 0x1B68: Y del sprite 26, para escribir
	out (099h),a		;5884
	ld a,05bh		;5886
	out (099h),a		;5888
	ld a,0dfh		;588a   ; linea 223: fuera de la pantalla
	out (098h),a		;588c
	push hl			;588e   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;588f
	ld a,06ch		;5890   ; VRAM 0x1B6C: Y del sprite 27, para escribir
	out (099h),a		;5892
	ld a,05bh		;5894
	out (099h),a		;5896
	ld a,0dfh		;5898   ; linea 223: fuera de la pantalla
	out (098h),a		;589a
	push hl			;589c   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;589d
	ei			;589e
	xor a			;589f
	ld (0c888h),a		;58a0   ; guarda: rival en la vista 2: 1 si se ve
	ld hl,01b20h		;58a3   ; VRAM 0x1B20: Y del sprite 8
	ld e,0b7h		;58a6
	scf			;58a8
	di			;58a9   ; sin interrupciones: la direccion del VDP va en dos mitades
	call tapaderas		;58aa   ; cuatro sprites transparentes en la linea E (o tres, sin acarreo), todos en la columna 0
	ei			;58ad
sin_rival_2:
	ld a,080h		;58ae
	ld (0c7c6h),a		;58b0   ; guarda: vista 2: columna del rival menos 80; 80, no se ve
	jp postes_2		;58b3
rival_visible_2:
	ld a,b			;58b6
	sub 080h		;58b7
	ld (0c7c6h),a		;58b9   ; guarda: vista 2: columna del rival menos 80; 80, no se ve
	ld hl,01b20h		;58bc   ; VRAM 0x1B20: Y del sprite 8
	ld a,(05177h)		;58bf   ; lee: FF si esta detras del horizonte (8 a 15 casillas)
	or a			;58c2
	jp z,tapaderas_al_pie_2		;58c3
	ld e,08fh		;58c6   ; linea 144, bajo el horizonte de la segunda vista
	ld a,(0517bh)		;58c8   ; lee: la bola tapa a la nave rival
	or a			;58cb
	jp nz,tapaderas_hundido_2		;58cc
	scf			;58cf
tapaderas_hundido_2:
	jp rival_tapaderas_2		;58d0
tapaderas_al_pie_2:
	ld e,0b7h		;58d3   ; linea 184
	scf			;58d5
rival_tapaderas_2:
	di			;58d6   ; sin interrupciones: la direccion del VDP va en dos mitades
	call tapaderas		;58d7   ; cuatro sprites transparentes en la linea E (o tres, sin acarreo), todos en la columna 0
	ei			;58da
	ld hl,0c88dh		;58db   ; HL -> rival en la vista 2: cuadro par o impar, para parpadear
	ld a,(hl)			;58de   ; lee: rival en la vista 2: cuadro par o impar, para parpadear
	xor 001h		;58df
	ld (hl),a			;58e1   ; guarda: rival en la vista 2: cuadro par o impar, para parpadear
	ld a,(0c70dh)		;58e2   ; lee: la bola y la nave 1: 1 nada, 0 la lleva, FF la acaba de empujar
	or a			;58e5
	jp nz,sin_brillo_2		;58e6
	ld a,(0c88dh)		;58e9   ; lee: rival en la vista 2: cuadro par o impar, para parpadear
	or a			;58ec
	jp nz,brillo_claro_2		;58ed
	ld e,00dh		;58f0
	jp brillo_elegido_2		;58f2
brillo_claro_2:
	ld e,006h		;58f5
brillo_elegido_2:
	jp pon_el_brillo_2		;58f7
sin_brillo_2:
	ld e,001h		;58fa
pon_el_brillo_2:
	ld a,(0c88fh)		;58fc   ; lee: rival en la vista 2: color puesto
	cp e			;58ff
	jp z,rival_dibujo_2		;5900
	ld a,e			;5903
	ld (0c88fh),a		;5904   ; guarda: rival en la vista 2: color puesto
	di			;5907   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,057h		;5908   ; VRAM 0x1B57: color del sprite 21, para leer
	out (099h),a		;590a
	ld a,01bh		;590c
	out (099h),a		;590e
	push hl			;5910   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;5911
	in a,(098h)		;5912   ; de la VRAM
	and 080h		;5914
	or e			;5916
	ld e,a			;5917
	ld a,057h		;5918   ; VRAM 0x1B57: color del sprite 21, para escribir
	out (099h),a		;591a
	ld a,05bh		;591c
	out (099h),a		;591e
	ld a,e			;5920
	out (098h),a		;5921
	ei			;5923
rival_dibujo_2:
	ld a,(0c70ch)		;5924   ; lee: hacia donde mira la nave 1 en pantalla: 0 a 3, cuartos de vuelta
	ld hl,0c78ah		;5927   ; HL -> hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	sub (hl)			;592a   ; menos: hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	and 003h		;592b
	ld hl,0c889h		;592d   ; HL -> rival en la vista 2: de que lado estaba dibujado
	cp (hl)			;5930   ; contra: rival en la vista 2: de que lado estaba dibujado
	jp nz,rival_tamano_3		;5931
	ld hl,(0c88bh)		;5934   ; lee: rival en la vista 2: donde estaba (+0)
	or a			;5937
	sbc hl,bc		;5938
	jp z,postes_2		;593a
rival_tamano_3:
	push bc			;593d
	ld e,a			;593e
	ex af,af'			;593f
	ld a,(05177h)		;5940   ; lee: FF si esta detras del horizonte (8 a 15 casillas)
	or a			;5943
	jp z,rival_tamano_4		;5944
	ld c,000h		;5947
rival_tamano_4:
	ex af,af'			;5949
	ld hl,06073h		;594a
	ld b,000h		;594d
	add hl,bc			;594f
	ld d,(hl)			;5950
	rra			;5951
	jp nc,rival_patrones_2		;5952
	ld a,00eh		;5955
	add a,d			;5957
	ld d,a			;5958
rival_patrones_2:
	di			;5959   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,(0c88eh)		;595a   ; lee: rival en la vista 2: cual de los dos juegos de patrones toca
	or a			;595d
	jp nz,rival_segundo_juego_2		;595e
	ld hl,03aa0h		;5961   ; VRAM 0x3AA0: patron del sprite 21
	jp rival_carga_o_no_2		;5964
rival_segundo_juego_2:
	ld hl,03c60h		;5967   ; VRAM 0x3C60: patron del sprite 35
rival_carga_o_no_2:
	ld ix,0c883h		;596a   ; IX -> rival en la vista 2: filas de sprites
	ld a,(0c88ah)		;596e   ; lee: rival en la vista 2: que dibujo tiene cargado
	cp d			;5971
	jp z,rival_espejo_2		;5972
	ld a,016h		;5975
	call carga_la_nave		;5977   ; patrones de la nave rival del tamano D a la VRAM (HL)
	jp rival_sitio_2		;597a
rival_espejo_2:
	ld a,(0c889h)		;597d   ; lee: rival en la vista 2: de que lado estaba dibujado
	cp e			;5980
	jp z,rival_sitio_2		;5981
	or e			;5984
	and 001h		;5985
	jp z,rival_sitio_2		;5987
	ld a,016h		;598a
	call carga_la_nave		;598c   ; patrones de la nave rival del tamano D a la VRAM (HL)
rival_sitio_2:
	ld (0c889h),de		;598f   ; guarda: rival en la vista 2: de que lado estaba dibujado
	pop bc			;5993
	ld (0c88bh),bc		;5994   ; guarda: rival en la vista 2: donde estaba (+0)
	ld a,001h		;5998
	ld (0c888h),a		;599a   ; guarda: rival en la vista 2: 1 si se ve
	ld a,c			;599d
	add a,08fh		;599e
	ld c,a			;59a0
	exx			;59a1
	ld hl,01b54h		;59a2   ; VRAM 0x1B54: Y del sprite 21
	ld a,l			;59a5
	out (099h),a		;59a6
	ld a,h			;59a8
	or 040h		;59a9   ; el bit 6: para escribir
	out (099h),a		;59ab
	exx			;59ad
	ld a,(0c88eh)		;59ae   ; lee: rival en la vista 2: cual de los dos juegos de patrones toca
	or a			;59b1
	jp z,rival_primer_juego_2		;59b2
	ld d,054h		;59b5
	jp rival_sprites_2		;59b7
rival_primer_juego_2:
	ld d,08ch		;59ba
rival_sprites_2:
	call coloca_la_nave		;59bc   ; los sprites del rival, en su columna B y fila C
	ei			;59bf
postes_2:
	ld a,(0c78ah)		;59c0   ; lee: hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	rra			;59c3
	jp nc,mira_de_frente_a_y55_2		;59c4
	ld a,(0c783h)		;59c7   ; lee: Y de la nave 2, casillas
	cp 01bh		;59ca
	ccf			;59cc
	jp que_porteria_2		;59cd
mira_de_frente_a_y55_2:
	xor 001h		;59d0
	rra			;59d2
que_porteria_2:
	jp c,postes_de_y55_2		;59d3
	ld de,(0c859h)		;59d6   ; lee: nave 2 menos poste de mas X de Y=0, en X, 1/256 de casilla
	ld b,000h		;59da
	ld a,d			;59dc
	cp 080h		;59dd
	jr c,poste_e_y		;59df
	ld de,(0c85bh)		;59e1   ; lee: poste de mas X de Y=0 menos nave 2, en X, 1/256 de casilla
	ld b,002h		;59e5
poste_e_y:
	ld hl,(0c855h)		;59e7   ; lee: nave 2 menos poste de mas X de Y=0, en Y, 1/256 de casilla
	ld c,000h		;59ea
	ld a,h			;59ec
	cp 080h		;59ed
	jr c,poste_e_mayor		;59ef
	ld hl,(0c857h)		;59f1   ; lee: poste de mas X de Y=0 menos nave 2, en Y, 1/256 de casilla
	ld c,002h		;59f4
poste_e_mayor:
	push hl			;59f6
	push de			;59f7
	sbc hl,de		;59f8
	pop de			;59fa
	pop hl			;59fb
	jr c,poste_e_x		;59fc
	ld (05171h),hl		;59fe   ; guarda: poste: distancia, 1/256 de casilla
	ld a,c			;5a01
	xor 002h		;5a02
	ld e,a			;5a04
	ld d,000h		;5a05
	ld hl,0c859h		;5a07   ; HL -> nave 2 menos poste de mas X de Y=0, en X, 1/256 de casilla
	add hl,de			;5a0a
	ld e,(hl)			;5a0b
	inc hl			;5a0c
	ld d,(hl)			;5a0d
	ld (05173h),de		;5a0e   ; guarda: poste: desvio de lado, 1/256 de casilla
	ld hl,(0c859h)		;5a12   ; lee: nave 2 menos poste de mas X de Y=0, en X, 1/256 de casilla
	ld (05175h),hl		;5a15   ; guarda: poste: otro eje, 1/256 de casilla
	ld a,c			;5a18
	jr poste_e_lado		;5a19
poste_e_x:
	ld (05171h),de		;5a1b   ; guarda: poste: distancia, 1/256 de casilla
	ld e,b			;5a1f
	ld d,000h		;5a20
	ld hl,0c855h		;5a22   ; HL -> nave 2 menos poste de mas X de Y=0, en Y, 1/256 de casilla
	add hl,de			;5a25
	ld e,(hl)			;5a26
	inc hl			;5a27
	ld d,(hl)			;5a28
	ld (05173h),de		;5a29   ; guarda: poste: desvio de lado, 1/256 de casilla
	ld hl,(0c855h)		;5a2d   ; lee: nave 2 menos poste de mas X de Y=0, en Y, 1/256 de casilla
	ld (05175h),hl		;5a30   ; guarda: poste: otro eje, 1/256 de casilla
	ld a,b			;5a33
	or 001h		;5a34
poste_e_lado:
	ld (05170h),a		;5a36   ; guarda: poste: por que lado se ve
	ld a,000h		;5a39
	ld (05178h),a		;5a3b   ; guarda: FF para la nave rival: se hunde tras el horizonte
	ld a,(05170h)		;5a3e   ; lee: poste: por que lado se ve
	ld hl,0c78ah		;5a41   ; HL -> hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	xor (hl)			;5a44   ; comparado con: hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	xor 002h		;5a45
	jp z,poste_e_al_frente		;5a47
	scf			;5a4a
	jp poste_e_pinta		;5a4b
poste_e_al_frente:
	ld bc,(05173h)		;5a4e   ; lee: poste: desvio de lado, 1/256 de casilla
	ld hl,(05171h)		;5a52   ; lee: poste: distancia, 1/256 de casilla
	call proyecta		;5a55   ; distancia (HL) y desvio (BC) a fila (C) y columna (B) de la vista; con acarreo, no se ve
poste_e_pinta:
	push af			;5a58
	push bc			;5a59
	ld a,(0014bh)		;5a5a   ; lee: se ha pintado un poste en la vista de la nave 2
	or a			;5a5d
	call nz,limpia_el_cielo		;5a5e   ; la primera vez en cada dibujo, la fila de encima del suelo a cero
	pop bc			;5a61
	pop af			;5a62
	jp c,poste_e_no		;5a63
	push bc			;5a66
	ld a,001h		;5a67
	ld (0014bh),a		;5a69   ; guarda: se ha pintado un poste en la vista de la nave 2
	call poste		;5a6c   ; barra vertical en la columna B
	pop af			;5a6f
	jp poste_f		;5a70
poste_e_no:
	xor a			;5a73
poste_f:
	push af			;5a74
	ld de,(0c861h)		;5a75   ; lee: nave 2 menos poste de menos X de Y=0, en X, 1/256 de casilla
	ld b,000h		;5a79
	ld a,d			;5a7b
	cp 080h		;5a7c
	jr c,poste_f_y		;5a7e
	ld de,(0c863h)		;5a80   ; lee: poste de menos X de Y=0 menos nave 2, en X, 1/256 de casilla
	ld b,002h		;5a84
poste_f_y:
	ld hl,(0c85dh)		;5a86   ; lee: nave 2 menos poste de menos X de Y=0, en Y, 1/256 de casilla
	ld c,000h		;5a89
	ld a,h			;5a8b
	cp 080h		;5a8c
	jr c,poste_f_mayor		;5a8e
	ld hl,(0c85fh)		;5a90   ; lee: poste de menos X de Y=0 menos nave 2, en Y, 1/256 de casilla
	ld c,002h		;5a93
poste_f_mayor:
	push hl			;5a95
	push de			;5a96
	sbc hl,de		;5a97
	pop de			;5a99
	pop hl			;5a9a
	jr c,poste_f_x		;5a9b
	ld (05171h),hl		;5a9d   ; guarda: poste: distancia, 1/256 de casilla
	ld a,c			;5aa0
	xor 002h		;5aa1
	ld e,a			;5aa3
	ld d,000h		;5aa4
	ld hl,0c861h		;5aa6   ; HL -> nave 2 menos poste de menos X de Y=0, en X, 1/256 de casilla
	add hl,de			;5aa9
	ld e,(hl)			;5aaa
	inc hl			;5aab
	ld d,(hl)			;5aac
	ld (05173h),de		;5aad   ; guarda: poste: desvio de lado, 1/256 de casilla
	ld hl,(0c861h)		;5ab1   ; lee: nave 2 menos poste de menos X de Y=0, en X, 1/256 de casilla
	ld (05175h),hl		;5ab4   ; guarda: poste: otro eje, 1/256 de casilla
	ld a,c			;5ab7
	jr poste_f_lado		;5ab8
poste_f_x:
	ld (05171h),de		;5aba   ; guarda: poste: distancia, 1/256 de casilla
	ld e,b			;5abe
	ld d,000h		;5abf
	ld hl,0c85dh		;5ac1   ; HL -> nave 2 menos poste de menos X de Y=0, en Y, 1/256 de casilla
	add hl,de			;5ac4
	ld e,(hl)			;5ac5
	inc hl			;5ac6
	ld d,(hl)			;5ac7
	ld (05173h),de		;5ac8   ; guarda: poste: desvio de lado, 1/256 de casilla
	ld hl,(0c85dh)		;5acc   ; lee: nave 2 menos poste de menos X de Y=0, en Y, 1/256 de casilla
	ld (05175h),hl		;5acf   ; guarda: poste: otro eje, 1/256 de casilla
	ld a,b			;5ad2
	or 001h		;5ad3
poste_f_lado:
	ld (05170h),a		;5ad5   ; guarda: poste: por que lado se ve
	ld a,000h		;5ad8
	ld (05178h),a		;5ada   ; guarda: FF para la nave rival: se hunde tras el horizonte
	ld a,(05170h)		;5add   ; lee: poste: por que lado se ve
	ld hl,0c78ah		;5ae0   ; HL -> hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	xor (hl)			;5ae3   ; comparado con: hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	xor 002h		;5ae4
	jp z,poste_f_al_frente		;5ae6
	scf			;5ae9
	jp poste_f_pinta		;5aea
poste_f_al_frente:
	ld bc,(05173h)		;5aed   ; lee: poste: desvio de lado, 1/256 de casilla
	ld hl,(05171h)		;5af1   ; lee: poste: distancia, 1/256 de casilla
	call proyecta		;5af4   ; distancia (HL) y desvio (BC) a fila (C) y columna (B) de la vista; con acarreo, no se ve
poste_f_pinta:
	push af			;5af7
	push bc			;5af8
	ld a,(0014bh)		;5af9   ; lee: se ha pintado un poste en la vista de la nave 2
	or a			;5afc
	call nz,limpia_el_cielo		;5afd   ; la primera vez en cada dibujo, la fila de encima del suelo a cero
	pop bc			;5b00
	pop af			;5b01
	jp c,poste_f_no		;5b02
	push bc			;5b05
	ld a,001h		;5b06
	ld (0014bh),a		;5b08   ; guarda: se ha pintado un poste en la vista de la nave 2
	call poste		;5b0b   ; barra vertical en la columna B
	pop af			;5b0e
	jp ordena_los_postes_3		;5b0f
poste_f_no:
	xor a			;5b12
ordena_los_postes_3:
	pop bc			;5b13
	cp b			;5b14
	jp nc,guarda_los_postes_3		;5b15
	ld c,a			;5b18
	ld a,b			;5b19
	ld b,c			;5b1a
guarda_los_postes_3:
	sub 080h		;5b1b
	ld (0c7c8h),a		;5b1d   ; guarda: vista 2: columna del poste de la derecha menos 80
	ld a,b			;5b20
	sub 080h		;5b21
	ld (0c7c7h),a		;5b23   ; guarda: vista 2: columna del poste de la izquierda menos 80
	jp cosas_2_fin		;5b26
postes_de_y55_2:
	ld de,(0c869h)		;5b29   ; lee: nave 2 menos poste de mas X de Y=55, en X, 1/256 de casilla
	ld b,000h		;5b2d
	ld a,d			;5b2f
	cp 080h		;5b30
	jr c,poste_g_y		;5b32
	ld de,(0c86bh)		;5b34   ; lee: poste de mas X de Y=55 menos nave 2, en X, 1/256 de casilla
	ld b,002h		;5b38
poste_g_y:
	ld hl,(0c865h)		;5b3a   ; lee: nave 2 menos poste de mas X de Y=55, en Y, 1/256 de casilla
	ld c,000h		;5b3d
	ld a,h			;5b3f
	cp 080h		;5b40
	jr c,poste_g_mayor		;5b42
	ld hl,(0c867h)		;5b44   ; lee: poste de mas X de Y=55 menos nave 2, en Y, 1/256 de casilla
	ld c,002h		;5b47
poste_g_mayor:
	push hl			;5b49
	push de			;5b4a
	sbc hl,de		;5b4b
	pop de			;5b4d
	pop hl			;5b4e
	jr c,poste_g_x		;5b4f
	ld (05171h),hl		;5b51   ; guarda: poste: distancia, 1/256 de casilla
	ld a,c			;5b54
	xor 002h		;5b55
	ld e,a			;5b57
	ld d,000h		;5b58
	ld hl,0c869h		;5b5a   ; HL -> nave 2 menos poste de mas X de Y=55, en X, 1/256 de casilla
	add hl,de			;5b5d
	ld e,(hl)			;5b5e
	inc hl			;5b5f
	ld d,(hl)			;5b60
	ld (05173h),de		;5b61   ; guarda: poste: desvio de lado, 1/256 de casilla
	ld hl,(0c869h)		;5b65   ; lee: nave 2 menos poste de mas X de Y=55, en X, 1/256 de casilla
	ld (05175h),hl		;5b68   ; guarda: poste: otro eje, 1/256 de casilla
	ld a,c			;5b6b
	jr poste_g_lado		;5b6c
poste_g_x:
	ld (05171h),de		;5b6e   ; guarda: poste: distancia, 1/256 de casilla
	ld e,b			;5b72
	ld d,000h		;5b73
	ld hl,0c865h		;5b75   ; HL -> nave 2 menos poste de mas X de Y=55, en Y, 1/256 de casilla
	add hl,de			;5b78
	ld e,(hl)			;5b79
	inc hl			;5b7a
	ld d,(hl)			;5b7b
	ld (05173h),de		;5b7c   ; guarda: poste: desvio de lado, 1/256 de casilla
	ld hl,(0c865h)		;5b80   ; lee: nave 2 menos poste de mas X de Y=55, en Y, 1/256 de casilla
	ld (05175h),hl		;5b83   ; guarda: poste: otro eje, 1/256 de casilla
	ld a,b			;5b86
	or 001h		;5b87
poste_g_lado:
	ld (05170h),a		;5b89   ; guarda: poste: por que lado se ve
	ld a,000h		;5b8c
	ld (05178h),a		;5b8e   ; guarda: FF para la nave rival: se hunde tras el horizonte
	ld a,(05170h)		;5b91   ; lee: poste: por que lado se ve
	ld hl,0c78ah		;5b94   ; HL -> hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	xor (hl)			;5b97   ; comparado con: hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	xor 002h		;5b98
	jp z,poste_g_al_frente		;5b9a
	scf			;5b9d
	jp poste_g_pinta		;5b9e
poste_g_al_frente:
	ld bc,(05173h)		;5ba1   ; lee: poste: desvio de lado, 1/256 de casilla
	ld hl,(05171h)		;5ba5   ; lee: poste: distancia, 1/256 de casilla
	call proyecta		;5ba8   ; distancia (HL) y desvio (BC) a fila (C) y columna (B) de la vista; con acarreo, no se ve
poste_g_pinta:
	push af			;5bab
	push bc			;5bac
	ld a,(0014bh)		;5bad   ; lee: se ha pintado un poste en la vista de la nave 2
	or a			;5bb0
	call nz,limpia_el_cielo		;5bb1   ; la primera vez en cada dibujo, la fila de encima del suelo a cero
	pop bc			;5bb4
	pop af			;5bb5
	jp c,poste_g_no		;5bb6
	push bc			;5bb9
	ld a,001h		;5bba
	ld (0014bh),a		;5bbc   ; guarda: se ha pintado un poste en la vista de la nave 2
	call poste		;5bbf   ; barra vertical en la columna B
	pop af			;5bc2
	jp poste_h		;5bc3
poste_g_no:
	xor a			;5bc6
poste_h:
	push af			;5bc7
	ld de,(0c871h)		;5bc8   ; lee: nave 2 menos poste de menos X de Y=55, en X, 1/256 de casilla
	ld b,000h		;5bcc
	ld a,d			;5bce
	cp 080h		;5bcf
	jr c,poste_h_y		;5bd1
	ld de,(0c873h)		;5bd3   ; lee: poste de menos X de Y=55 menos nave 2, en X, 1/256 de casilla
	ld b,002h		;5bd7
poste_h_y:
	ld hl,(0c86dh)		;5bd9   ; lee: nave 2 menos poste de menos X de Y=55, en Y, 1/256 de casilla
	ld c,000h		;5bdc
	ld a,h			;5bde
	cp 080h		;5bdf
	jr c,poste_h_mayor		;5be1
	ld hl,(0c86fh)		;5be3   ; lee: poste de menos X de Y=55 menos nave 2, en Y, 1/256 de casilla
	ld c,002h		;5be6
poste_h_mayor:
	push hl			;5be8
	push de			;5be9
	sbc hl,de		;5bea
	pop de			;5bec
	pop hl			;5bed
	jr c,poste_h_x		;5bee
	ld (05171h),hl		;5bf0   ; guarda: poste: distancia, 1/256 de casilla
	ld a,c			;5bf3
	xor 002h		;5bf4
	ld e,a			;5bf6
	ld d,000h		;5bf7
	ld hl,0c871h		;5bf9   ; HL -> nave 2 menos poste de menos X de Y=55, en X, 1/256 de casilla
	add hl,de			;5bfc
	ld e,(hl)			;5bfd
	inc hl			;5bfe
	ld d,(hl)			;5bff
	ld (05173h),de		;5c00   ; guarda: poste: desvio de lado, 1/256 de casilla
	ld hl,(0c871h)		;5c04   ; lee: nave 2 menos poste de menos X de Y=55, en X, 1/256 de casilla
	ld (05175h),hl		;5c07   ; guarda: poste: otro eje, 1/256 de casilla
	ld a,c			;5c0a
	jr poste_h_lado		;5c0b
poste_h_x:
	ld (05171h),de		;5c0d   ; guarda: poste: distancia, 1/256 de casilla
	ld e,b			;5c11
	ld d,000h		;5c12
	ld hl,0c86dh		;5c14   ; HL -> nave 2 menos poste de menos X de Y=55, en Y, 1/256 de casilla
	add hl,de			;5c17
	ld e,(hl)			;5c18
	inc hl			;5c19
	ld d,(hl)			;5c1a
	ld (05173h),de		;5c1b   ; guarda: poste: desvio de lado, 1/256 de casilla
	ld hl,(0c86dh)		;5c1f   ; lee: nave 2 menos poste de menos X de Y=55, en Y, 1/256 de casilla
	ld (05175h),hl		;5c22   ; guarda: poste: otro eje, 1/256 de casilla
	ld a,b			;5c25
	or 001h		;5c26
poste_h_lado:
	ld (05170h),a		;5c28   ; guarda: poste: por que lado se ve
	ld a,000h		;5c2b
	ld (05178h),a		;5c2d   ; guarda: FF para la nave rival: se hunde tras el horizonte
	ld a,(05170h)		;5c30   ; lee: poste: por que lado se ve
	ld hl,0c78ah		;5c33   ; HL -> hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	xor (hl)			;5c36   ; comparado con: hacia donde mira la nave 2 en pantalla: 0 a 3, cuartos de vuelta
	xor 002h		;5c37
	jp z,poste_h_al_frente		;5c39
	scf			;5c3c
	jp poste_h_pinta		;5c3d
poste_h_al_frente:
	ld bc,(05173h)		;5c40   ; lee: poste: desvio de lado, 1/256 de casilla
	ld hl,(05171h)		;5c44   ; lee: poste: distancia, 1/256 de casilla
	call proyecta		;5c47   ; distancia (HL) y desvio (BC) a fila (C) y columna (B) de la vista; con acarreo, no se ve
poste_h_pinta:
	push af			;5c4a
	push bc			;5c4b
	ld a,(0014bh)		;5c4c   ; lee: se ha pintado un poste en la vista de la nave 2
	or a			;5c4f
	call nz,limpia_el_cielo		;5c50   ; la primera vez en cada dibujo, la fila de encima del suelo a cero
	pop bc			;5c53
	pop af			;5c54
	jp c,poste_h_no		;5c55
	push bc			;5c58
	ld a,001h		;5c59
	ld (0014bh),a		;5c5b   ; guarda: se ha pintado un poste en la vista de la nave 2
	call poste		;5c5e   ; barra vertical en la columna B
	pop af			;5c61
	jp ordena_los_postes_4		;5c62
poste_h_no:
	xor a			;5c65
ordena_los_postes_4:
	pop bc			;5c66
	cp b			;5c67
	jp nc,guarda_los_postes_4		;5c68
	ld c,a			;5c6b
	ld a,b			;5c6c
	ld b,c			;5c6d
guarda_los_postes_4:
	sub 080h		;5c6e
	ld (0c7c8h),a		;5c70   ; guarda: vista 2: columna del poste de la derecha menos 80
	ld a,b			;5c73
	sub 080h		;5c74
	ld (0c7c7h),a		;5c76   ; guarda: vista 2: columna del poste de la izquierda menos 80
cosas_2_fin:
	ret			;5c79
x_de_un_sprite:		; Columna HL (con signo) y patron D del sprite HL'. Si se sale por la izquierda usa el bit que lo corre 32 puntos
	ld a,l			;5c7a
	rr h		;5c7b
	jp nc,x_y_patron		;5c7d
	add a,020h		;5c80   ; 32 mas, y el bit 7 del color lo devuelve a su sitio
	scf			;5c82
x_y_patron:
	push af			;5c83
	out (098h),a		;5c84
	ld a,d			;5c86   ; cuatro patrones de 8 x 8 por sprite
	inc d			;5c87
	inc d			;5c88
	inc d			;5c89
	inc d			;5c8a
	out (098h),a		;5c8b
	exx			;5c8d
	inc hl			;5c8e
	inc hl			;5c8f
	inc hl			;5c90
	ld a,l			;5c91
	out (099h),a		;5c92
	ld a,h			;5c94
	out (099h),a		;5c95
	push hl			;5c97   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;5c98
	in a,(098h)		;5c99   ; de la VRAM
	and 00fh		;5c9b   ; respeta el color
	ld d,a			;5c9d
	ld a,l			;5c9e
	out (099h),a		;5c9f
	ld a,h			;5ca1
	or 040h		;5ca2   ; el bit 6: para escribir
	out (099h),a		;5ca4
	pop af			;5ca6
	rra			;5ca7
	and 080h		;5ca8
	or d			;5caa
	out (098h),a		;5cab
	inc hl			;5cad
	exx			;5cae
	ret			;5caf
proyecta:		; Distancia (HL) y desvio (BC) a fila (C) y columna (B) de la vista; con acarreo, no se ve
	xor a			;5cb0
	ld (05177h),a		;5cb1   ; guarda: FF si esta detras del horizonte (8 a 15 casillas)
	ld a,h			;5cb4
	or a			;5cb5
	jp z,no_se_ve		;5cb6   ; a menos de una casilla no se ve
	cp 010h		;5cb9   ; ni a 16 o mas
	jp nc,no_se_ve		;5cbb
	cp 008h		;5cbe   ; de 8 a 15 casillas esta detras del horizonte
	jp c,fila_de_pantalla		;5cc0
	ld (05179h),hl		;5cc3   ; guarda: distancia al horizonte (+0)
	ld a,0ffh		;5cc6
	ld (05177h),a		;5cc8   ; guarda: FF si esta detras del horizonte (8 a 15 casillas)
	inc a			;5ccb
	jp columna_de_pantalla		;5ccc
fila_de_pantalla:
	ld de,07556h		;5ccf   ; tabla de distancia a cuartos de linea
	add hl,de			;5cd2
	ld a,(hl)			;5cd3
	srl a		;5cd4
	srl a		;5cd6
columna_de_pantalla:
	ld d,b			;5cd8
	ld e,c			;5cd9
	ld c,a			;5cda
	sla a		;5cdb   ; ancho de una casilla en esa fila: 3 por la fila mas 16 puntos
	add a,c			;5cdd
	add a,010h		;5cde
	ld hl,08080h		;5ce0   ; el centro de la pantalla
	bit 7,d		;5ce3   ; desvio negativo
	jp z,multiplica_2		;5ce5
multiplica:		; Desvio por ancho, sumando y doblando
	srl a		;5ce8
	jp nc,multiplica_dobla		;5cea
	add hl,de			;5ced
	jp nc,no_se_ve		;5cee   ; se sale por la izquierda
multiplica_dobla:
	or a			;5cf1
	jp z,multiplicado		;5cf2
	ex de,hl			;5cf5
	add hl,hl			;5cf6   ; el desvio, al doble
	jp nc,no_se_ve		;5cf7
	ex de,hl			;5cfa
	jp multiplica		;5cfb
multiplicado:
	jp tras_el_horizonte		;5cfe
multiplica_2:
	srl a		;5d01
	jp nc,multiplica_dobla_2		;5d03
	add hl,de			;5d06
	jp c,no_se_ve		;5d07   ; se sale por la derecha
multiplica_dobla_2:
	or a			;5d0a
	jp z,tras_el_horizonte		;5d0b
	ex de,hl			;5d0e
	add hl,hl			;5d0f   ; el desvio, al doble
	jp c,no_se_ve		;5d10
	ex de,hl			;5d13
	jp multiplica_2		;5d14
tras_el_horizonte:
	ld b,h			;5d17
	ld a,(05177h)		;5d18   ; lee: FF si esta detras del horizonte (8 a 15 casillas)
	or a			;5d1b
	ret z			;5d1c
	ld a,(05178h)		;5d1d   ; lee: FF para la nave rival: se hunde tras el horizonte
	or a			;5d20
	ret z			;5d21   ; los postes y la bola se quedan en el horizonte; solo el rival se hunde
	ld hl,(05179h)		;5d22   ; lee: distancia al horizonte (+0)
	ld a,h			;5d25   ; (distancia - 8) por 7 / 8: cuantas lineas baja
	sub 008h		;5d26
	ld h,a			;5d28
	push hl			;5d29
	add hl,hl			;5d2a
	push hl			;5d2b
	add hl,hl			;5d2c
	pop de			;5d2d
	add hl,de			;5d2e
	pop de			;5d2f
	add hl,de			;5d30
	srl h		;5d31
	srl h		;5d33
	srl h		;5d35
	ld c,h			;5d37
	or a			;5d38
	ret			;5d39
no_se_ve:
	scf			;5d3a
	ret			;5d3b
tapaderas_de_arriba:		; Cuatro tapaderas en la linea -24: lo que asome por encima de la pantalla no se ve
	ld hl,01b00h		;5d3c   ; VRAM 0x1B00: Y del sprite 0
	ld e,0e7h		;5d3f
	scf			;5d41
	jp tapaderas		;5d42
tapaderas:		; Cuatro sprites transparentes en la linea E (o tres, sin acarreo), todos en la columna 0
	push bc			;5d45
	push af			;5d46
	ld b,004h		;5d47
	jp c,una_tapadera		;5d49
	dec b			;5d4c
una_tapadera:
	ld a,l			;5d4d   ; cada sprite, en su linea
	out (099h),a		;5d4e
	ld a,h			;5d50
	or 040h		;5d51   ; el bit 6: para escribir
	out (099h),a		;5d53
	ld a,e			;5d55
	out (098h),a		;5d56
	push hl			;5d58   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;5d59
	xor a			;5d5a
	out (098h),a		;5d5b   ; columna 0
	inc hl			;5d5d   ; el siguiente sprite, cuatro bytes mas alla
	inc hl			;5d5e
	inc hl			;5d5f
	inc hl			;5d60
	djnz una_tapadera		;5d61
	pop af			;5d63
	jp c,tapaderas_puestas		;5d64
	ld a,l			;5d67
	out (099h),a		;5d68
	ld a,h			;5d6a
	or 040h		;5d6b   ; el bit 6: para escribir
	out (099h),a		;5d6d
	ld a,0dfh		;5d6f   ; la cuarta, fuera: deja sitio a la bola
	out (098h),a		;5d71
tapaderas_puestas:
	pop bc			;5d73
	ret			;5d74
prepara_los_sprites:
	ld a,000h		;5d75   ; VRAM 0x1B00: Y del sprite 0, para escribir
	out (099h),a		;5d77
	ld a,05bh		;5d79
	out (099h),a		;5d7b
	ld hl,00351h		;5d7d   ; patron y color de cada uno
	ld b,01eh		;5d80   ; 30 sprites
un_sprite:
	ld a,0dfh		;5d82   ; Y = 223: fuera
	out (098h),a		;5d84
	push hl			;5d86   ; espera: el VDP necesita tiempo entre dos accesos
	pop hl			;5d87
	out (098h),a		;5d88
	ld a,(hl)			;5d8a
	inc hl			;5d8b
	out (098h),a		;5d8c
	ld a,(hl)			;5d8e
	inc hl			;5d8f
	out (098h),a		;5d90
	djnz un_sprite		;5d92
	xor a			;5d94
	ld (0c875h),a		;5d95   ; guarda: rival en la vista 1: filas de sprites
	ld a,0ffh		;5d98   ; FF: ningun dibujo cargado
	ld (0c87ch),a		;5d9a   ; guarda: rival en la vista 1: que dibujo tiene cargado
	ld a,0ffh		;5d9d
	ld (0c87bh),a		;5d9f   ; guarda: rival en la vista 1: de que lado estaba dibujado
	ld a,001h		;5da2
	ld (0c87fh),a		;5da4   ; guarda: rival en la vista 1: cuadro par o impar, para parpadear
	xor a			;5da7
	ld (0c883h),a		;5da8   ; guarda: rival en la vista 2: filas de sprites
	ld a,0ffh		;5dab
	ld (0c88ah),a		;5dad   ; guarda: rival en la vista 2: que dibujo tiene cargado
	ld a,0ffh		;5db0
	ld (0c889h),a		;5db2   ; guarda: rival en la vista 2: de que lado estaba dibujado
	ld a,001h		;5db5
	ld (0c88dh),a		;5db7   ; guarda: rival en la vista 2: cuadro par o impar, para parpadear
	xor a			;5dba
	ld (0c891h),a		;5dbb   ; guarda: bola en la vista 1: filas de sprites
	ld a,0ffh		;5dbe
	ld (0c898h),a		;5dc0   ; guarda: bola en la vista 1: que dibujo tiene cargado
	ld a,0ffh		;5dc3
	ld (0c897h),a		;5dc5   ; guarda: bola en la vista 1: de que lado estaba dibujado
	ld a,001h		;5dc8
	ld (0c89bh),a		;5dca   ; guarda: bola en la vista 1: cuadro par o impar, para parpadear
	xor a			;5dcd
	ld (0c89fh),a		;5dce   ; guarda: bola en la vista 2: filas de sprites
	ld a,0ffh		;5dd1
	ld (0c8a6h),a		;5dd3   ; guarda: bola en la vista 2: que dibujo tiene cargado
	ld a,0ffh		;5dd6
	ld (0c8a5h),a		;5dd8   ; guarda: bola en la vista 2: de que lado estaba dibujado
	ld a,001h		;5ddb
	ld (0c8a9h),a		;5ddd   ; guarda: bola en la vista 2: cuadro par o impar, para parpadear
	call tapaderas_de_arriba		;5de0   ; cuatro tapaderas en la linea -24
	ret			;5de3
direccion_en_el_bufer:		; Columna D y linea E a direccion en 0xC000: ocho lineas por letra, 32 letras por fila
	ld a,e			;5de4   ; la linea entre ocho: la fila
	rra			;5de5
	rra			;5de6
	rra			;5de7
	and 01fh		;5de8
	add a,0c0h		;5dea   ; mas 0xC0: la pagina del bufer
	ld h,a			;5dec
	ld a,e			;5ded   ; la linea dentro de la letra
	and 007h		;5dee
	ld l,a			;5df0
	ld a,d			;5df1   ; la columna, de ocho en ocho
	and 0f8h		;5df2
	add a,l			;5df4
	ld l,a			;5df5
	ret			;5df6
raya_vertical:		; Pinta los bits C en B lineas seguidas
	ld de,000f8h		;5df7
linea_de_la_raya:
	ld a,(hl)			;5dfa   ; junta la barra con el suelo que ya hay
	or c			;5dfb
	ld (hl),a			;5dfc
	dec b			;5dfd
	jp z,raya_pintada		;5dfe
	inc hl			;5e01   ; la siguiente linea; al acabar la letra, 248 mas para bajar una fila
	ld a,l			;5e02
	and 007h		;5e03
	jp nz,linea_de_la_raya_2		;5e05
	add hl,de			;5e08
linea_de_la_raya_2:
	jp linea_de_la_raya		;5e09
raya_pintada:
	ret			;5e0c
barra:		; Rectangulo macizo: C puntos de ancho desde el punto D, B lineas de alto
	ld a,d			;5e0d
	and 007h		;5e0e
	ld d,a			;5e10
	ld ix,06063h		;5e11
	ld (05e1ah),a		;5e15   ; escribe el n del (ix+n) que viene ahora
	ld a,(ix+000h)		;5e18   ; mascara del borde izquierdo
	ld e,a			;5e1b
	ld a,d			;5e1c
	add a,c			;5e1d
	cp 008h		;5e1e
	jp nc,barra_sigue		;5e20   ; no cabe en la letra
	ld (05e28h),a		;5e23
	ld a,(ix+000h)		;5e26
	cpl			;5e29   ; cabe entera: tambien el borde derecho
	and e			;5e2a
	ld e,a			;5e2b
	xor a			;5e2c
	jp barra_primera		;5e2d
barra_sigue:
	sub 008h		;5e30
barra_primera:
	ld c,a			;5e32   ; lo que cuelga por la derecha
	push bc			;5e33
	push hl			;5e34
	ld c,e			;5e35
	call raya_vertical		;5e36   ; pinta los bits C en B lineas seguidas
	pop hl			;5e39
	pop bc			;5e3a
	ld a,c			;5e3b
	or a			;5e3c
	jp z,barra_pintada		;5e3d
	ld a,l			;5e40   ; la letra siguiente
	add a,008h		;5e41
	ld l,a			;5e43
	ld a,c			;5e44
	rra			;5e45   ; cuantas letras enteras
	rra			;5e46
	rra			;5e47
	and 01fh		;5e48
	jp z,barra_ultima		;5e4a
	push bc			;5e4d
	ld c,a			;5e4e
barra_del_medio:
	push bc			;5e4f
	push hl			;5e50
	ld c,0ffh		;5e51   ; letras enteras
	call raya_vertical		;5e53   ; pinta los bits C en B lineas seguidas
	pop hl			;5e56
	ld a,l			;5e57   ; una letra mas a la derecha
	add a,008h		;5e58
	ld l,a			;5e5a
	pop bc			;5e5b
	dec c			;5e5c
	jr nz,barra_del_medio		;5e5d
	pop bc			;5e5f
barra_ultima:
	ld a,c			;5e60   ; y los puntos que sobran
	and 007h		;5e61
	jp z,barra_pintada		;5e63
	ld ix,0606bh		;5e66
	ld (05e6fh),a		;5e6a
	ld a,(ix+000h)		;5e6d
	ld c,a			;5e70
	call raya_vertical		;5e71   ; pinta los bits C en B lineas seguidas
barra_pintada:
	ret			;5e74
limpia_el_cielo:		; La primera vez en cada dibujo, la fila de encima del suelo a cero
	ld a,(0014ch)		;5e75   ; lee: la fila de cielo del bufer tiene postes: hay que volcarla
	or a			;5e78
	ret nz			;5e79
	ld a,001h		;5e7a
	ld (0014ch),a		;5e7c   ; guarda: la fila de cielo del bufer tiene postes: hay que volcarla
	ld hl,0c000h		;5e7f   ; HL -> bufer de la vista: patrones que iran a la VRAM
	xor a			;5e82
	ld b,a			;5e83
limpia_un_byte:
	ld (hl),a			;5e84
	inc l			;5e85
	djnz limpia_un_byte		;5e86
	ret			;5e88
poste:		; Barra vertical en la columna B: cuanto mas cerca (C), mas ancha y mas alta
	ld d,b			;5e89
	ld e,c			;5e8a
	ld a,e			;5e8b
	add a,004h		;5e8c   ; alto: la fila mas 4
	ld b,a			;5e8e
	ld c,000h		;5e8f
entre_tres:
	inc c			;5e91
	sub 003h		;5e92   ; ancho: un tercio de eso
	jp p,entre_tres		;5e94
	dec c			;5e97
	ld a,c			;5e98
	srl a		;5e99   ; centrada
	ld h,a			;5e9b
	ld a,d			;5e9c
	sub h			;5e9d   ; columna menos medio ancho
	jp nc,poste_a_la_izquierda		;5e9e
	xor a			;5ea1   ; no puede ser negativa
poste_a_la_izquierda:
	ld l,a			;5ea2
	ld a,c			;5ea3
	sub h			;5ea4
	dec a			;5ea5
	add a,d			;5ea6
	jp nc,poste_a_la_derecha		;5ea7
	ld a,0ffh		;5eaa   ; ni pasar de 255
poste_a_la_derecha:
	sub l			;5eac
	inc a			;5ead
	ld c,a			;5eae
	ld d,l			;5eaf
	ld a,e			;5eb0
	sub b			;5eb1
	inc a			;5eb2
	add a,008h		;5eb3   ; el pie, en su linea del suelo
	ld e,a			;5eb5
	call direccion_en_el_bufer		;5eb6   ; columna D y linea E a direccion en 0xC000
	call barra		;5eb9   ; rectangulo macizo
	ld a,001h		;5ebc
	ld (0014ch),a		;5ebe   ; guarda: la fila de cielo del bufer tiene postes: hay que volcarla
	ret			;5ec1
carga_la_nave:		; Patrones de la nave rival del tamano D a la VRAM (HL). La nave se guarda por la mitad y se refleja al copiarla
	push de			;5ec2
	push af			;5ec3
	ld a,l			;5ec4   ; donde van en la VRAM
	out (099h),a		;5ec5
	ld a,h			;5ec7
	or 040h		;5ec8   ; el bit 6: para escribir
	out (099h),a		;5eca
	ld c,d			;5ecc
	sla c		;5ecd   ; la tabla de los 28 dibujos
	ld b,000h		;5ecf
	ld hl,06452h		;5ed1
	add hl,bc			;5ed4
	ld a,(hl)			;5ed5
	inc hl			;5ed6
	ld h,(hl)			;5ed7
	ld l,a			;5ed8
	push de			;5ed9
	push ix		;5eda
	pop de			;5edc
	ld bc,00005h		;5edd   ; ficha: filas y columnas de sprites, medio ancho, y x e y del brillo
	ldir		;5ee0
	pop de			;5ee2
	ld a,e			;5ee3
	cp 003h		;5ee4   ; girada tres cuartos: el dibujo de costado, en espejo
	jp nz,nave_al_derecho		;5ee6
	call copia_en_espejo		;5ee9   ; un sprite vuelto del reves
	jp nave_filas		;5eec
nave_al_derecho:
	call copia_un_sprite		;5eef   ; 32 bytes a la VRAM
nave_filas:
	ld b,(ix+000h)		;5ef2   ; ese dibujo: filas de sprites
fila_de_la_nave:
	push bc			;5ef5
	ld a,e			;5ef6
	cp 003h		;5ef7
	jp nz,fila_al_derecho		;5ef9   ; en espejo, de derecha a izquierda
	bit 0,(ix+001h)		;5efc   ; ese dibujo: columnas de sprites
	jp z,fila_doble_en_espejo		;5f00
	call copia_en_espejo		;5f03   ; un sprite vuelto del reves
	jp fila_en_espejo_lista		;5f06
fila_doble_en_espejo:
	call copia_dos_en_espejo		;5f09
fila_en_espejo_lista:
	jp siguiente_fila_de_la_nave		;5f0c
fila_al_derecho:
	ld b,(ix+001h)		;5f0f   ; ese dibujo: columnas de sprites
un_sprite_de_la_nave:
	push bc			;5f12
	call copia_un_sprite		;5f13   ; 32 bytes a la VRAM
	pop bc			;5f16
	djnz un_sprite_de_la_nave		;5f17
siguiente_fila_de_la_nave:
	pop bc			;5f19
	djnz fila_de_la_nave		;5f1a
	pop bc			;5f1c
	ld a,(ix+000h)		;5f1d   ; filas por columnas: sprites usados
	bit 0,(ix+001h)		;5f20   ; ancho total en puntos, para colocar el espejo
	jp z,dos_columnas		;5f24
	ld (ix+00dh),020h		;5f27   ; ese dibujo: ancho para el espejo
	jp esconde_los_que_sobran		;5f2b
dos_columnas:
	ld (ix+00dh),040h		;5f2e   ; ese dibujo: ancho para el espejo
	add a,a			;5f32
esconde_los_que_sobran:
	cp 006h		;5f33   ; seis sprites como mucho
	jp nc,cambia_de_juego		;5f35
	push af			;5f38
	add a,b			;5f39
	add a,a			;5f3a
	add a,a			;5f3b
	ld c,a			;5f3c
	ld b,000h		;5f3d
	ld hl,01b00h		;5f3f
	add hl,bc			;5f42
	pop af			;5f43
	sub 006h		;5f44   ; cuantos sobran
	neg		;5f46
	ld b,a			;5f48
esconde_un_sprite:
	ld a,l			;5f49
	out (099h),a		;5f4a
	ld a,h			;5f4c
	or 040h		;5f4d   ; el bit 6: para escribir
	out (099h),a		;5f4f
	ld a,0dfh		;5f51   ; linea 223: fuera de la pantalla
	out (098h),a		;5f53
	inc hl			;5f55
	inc hl			;5f56
	inc hl			;5f57
	inc hl			;5f58
	djnz esconde_un_sprite		;5f59
cambia_de_juego:
	ld a,(ix+00bh)		;5f5b   ; ese dibujo: cual de los dos juegos de patrones toca
	cpl			;5f5e   ; la siguiente vez, el otro juego de patrones
	ld (ix+00bh),a		;5f5f   ; ese dibujo: cual de los dos juegos de patrones toca
	pop de			;5f62
	ret			;5f63
copia_un_sprite:		; 32 bytes a la VRAM
	ld b,020h		;5f64
copia_un_byte_2:
	ld a,(hl)			;5f66
	inc hl			;5f67
	out (098h),a		;5f68
	djnz copia_un_byte_2		;5f6a
	ret			;5f6c
copia_en_espejo:		; Un sprite vuelto del reves: primero la mitad derecha, y cada byte al reves
	ld bc,00010h		;5f6d   ; empieza por la mitad derecha del sprite
	add hl,bc			;5f70
	ld b,002h		;5f71
media_columna:
	push bc			;5f73
	ld c,010h		;5f74
linea_en_espejo_2:
	ld d,(hl)			;5f76   ; un byte
	ld b,008h		;5f77
da_la_vuelta_al_byte:
	rl d		;5f79   ; sale por un lado y entra por el otro
	rra			;5f7b
	djnz da_la_vuelta_al_byte		;5f7c
	out (098h),a		;5f7e
	inc hl			;5f80
	dec c			;5f81
	jr nz,linea_en_espejo_2		;5f82
	ld bc,0ffe0h		;5f84   ; y despues la mitad izquierda
	add hl,bc			;5f87
	pop bc			;5f88
	djnz media_columna		;5f89
	ld bc,00030h		;5f8b
	add hl,bc			;5f8e
	ret			;5f8f
copia_dos_en_espejo:
	ld bc,00020h		;5f90   ; primero el sprite de la derecha
	add hl,bc			;5f93
	call copia_en_espejo		;5f94   ; un sprite vuelto del reves
	ld bc,0ffc0h		;5f97   ; y luego el de la izquierda
	add hl,bc			;5f9a
	call copia_en_espejo		;5f9b   ; un sprite vuelto del reves
	ld bc,00020h		;5f9e
	add hl,bc			;5fa1
	ret			;5fa2
coloca_la_nave:		; Los sprites del rival, en su columna B y fila C
	push de			;5fa3
	ld a,e			;5fa4
	cp 003h		;5fa5   ; en espejo se cuenta desde el otro lado
	jp nz,centro_al_derecho		;5fa7
	ld a,(ix+00dh)		;5faa   ; ese dibujo: ancho para el espejo
	sub (ix+002h)		;5fad   ; ese dibujo: medio ancho
	jp borde_izquierdo		;5fb0
centro_al_derecho:
	ld a,(ix+002h)		;5fb3   ; medio ancho
borde_izquierdo:
	ld d,a			;5fb6
	ld a,b			;5fb7   ; columna menos medio ancho: donde empieza
	sub d			;5fb8
	ld l,a			;5fb9
	sbc a,a			;5fba
	ld h,a			;5fbb
	pop de			;5fbc
	ld a,e			;5fbd
	or a			;5fbe
	jp nz,pon_el_brillo_en_su_sitio		;5fbf   ; vista por detras no lleva brillo
	ld a,0dfh		;5fc2   ; linea 223: fuera de la pantalla
	out (098h),a		;5fc4
	inc d			;5fc6
	inc d			;5fc7
	inc d			;5fc8
	inc d			;5fc9
	exx			;5fca
	inc hl			;5fcb
	inc hl			;5fcc
	inc hl			;5fcd
	inc hl			;5fce
	exx			;5fcf
	jp coloca_los_sprites		;5fd0
pon_el_brillo_en_su_sitio:
	push hl			;5fd3
	push bc			;5fd4
	ld a,c			;5fd5
	sub 020h		;5fd6
	sub (ix+004h)		;5fd8   ; a que altura
	out (098h),a		;5fdb
	ld a,e			;5fdd
	cp 003h		;5fde
	jp nz,brillo_al_derecho		;5fe0
	ld a,(ix+00dh)		;5fe3   ; ese dibujo: ancho para el espejo
	sub 020h		;5fe6
	sub (ix+003h)		;5fe8   ; ese dibujo: x del brillo
	jp suma_el_brillo		;5feb
brillo_al_derecho:
	ld a,(ix+003h)		;5fee   ; ese dibujo: x del brillo
	or a			;5ff1
suma_el_brillo:
	ld c,a			;5ff2
	sbc a,a			;5ff3
	ld b,a			;5ff4
	add hl,bc			;5ff5   ; el brillo, dentro de la nave
	call x_de_un_sprite		;5ff6   ; columna HL (con signo) y patron D del sprite HL'
	pop bc			;5ff9
	pop hl			;5ffa
coloca_los_sprites:
	exx			;5ffb
	ld a,l			;5ffc
	out (099h),a		;5ffd
	ld a,h			;5fff
	or 040h		;6000   ; el bit 6: para escribir
	out (099h),a		;6002
	exx			;6004
	ld a,c			;6005
	sub 020h		;6006   ; Y de la fila de abajo
	ld e,a			;6008
	ld b,(ix+000h)		;6009   ; ese dibujo: filas de sprites
una_fila_de_sprites:
	push bc			;600c
	push hl			;600d
	ld bc,0ffe0h		;600e
	or a			;6011
	push hl			;6012
	sbc hl,bc		;6013   ; se sale del todo por la izquierda
	pop hl			;6015
	jp p,sprite_izquierdo		;6016
	call sprite_fuera		;6019   ; el que no cabe, a la linea 223
	jp sprite_derecho		;601c
sprite_izquierdo:
	ld a,e			;601f
	out (098h),a		;6020
	call x_de_un_sprite		;6022   ; columna HL (con signo) y patron D del sprite HL'
sprite_derecho:
	bit 0,(ix+001h)		;6025   ; ese dibujo: columnas de sprites
	jp nz,siguiente_sprite		;6029
	pop hl			;602c
	push hl			;602d
	ld bc,00020h		;602e
	add hl,bc			;6031
	ld a,h			;6032
	dec a			;6033
	jp nz,sprite_derecho_2		;6034   ; se sale por la derecha
	call sprite_fuera		;6037   ; el que no cabe, a la linea 223
	jp siguiente_sprite		;603a
sprite_derecho_2:
	ld a,e			;603d
	out (098h),a		;603e
	call x_de_un_sprite		;6040   ; columna HL (con signo) y patron D del sprite HL'
siguiente_sprite:
	pop hl			;6043
	pop bc			;6044
	ld a,e			;6045
	sub 020h		;6046   ; la fila de encima, 32 puntos mas arriba
	ld e,a			;6048
	djnz una_fila_de_sprites		;6049
	ret			;604b
sprite_fuera:		; El que no cabe, a la linea 223
	ld a,0dfh		;604c   ; fuera de la pantalla
	out (098h),a		;604e
	inc d			;6050   ; pero gasta sus cuatro patrones
	inc d			;6051
	inc d			;6052
	inc d			;6053
	exx			;6054
	inc hl			;6055
	inc hl			;6056
	inc hl			;6057
	inc hl			;6058
	ld a,l			;6059
	out (099h),a		;605a
	ld a,h			;605c
	or 040h		;605d   ; el bit 6: para escribir
	out (099h),a		;605f
	exx			;6061
	ret			;6062

; ----------------------------------------------------------------------
; DATOS mascaras_de_borde: Bordes izquierdo y derecho de una barra dentro de
;   un byte
;   0x6063..0x6073  (16 bytes)
DATA_mascaras_de_borde:
	defb 0ffh,07fh,03fh,01fh,00fh,007h,003h,001h	; 6063  ..?.....
	defb 0ffh,080h,0c0h,0e0h,0f0h,0f8h,0fch,0feh	; 606b  ........

; ----------------------------------------------------------------------
; DATOS tamano_de_la_nave: Que dibujo de nave toca (0 cerca, 13 lejos)...
;   segun la fila
;   0x6073..0x60a3  (48 bytes)
DATA_tamano_de_la_nave:
	defb 00dh,00dh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00ah,00ah,00ah,009h,009h	; 6073  ................
	defb 009h,009h,008h,008h,008h,007h,007h,007h,006h,006h,006h,006h,005h,005h,005h,004h	; 6083  ................
	defb 004h,004h,004h,003h,003h,003h,002h,002h,002h,002h,001h,001h,001h,000h,000h,000h	; 6093  ................

; ----------------------------------------------------------------------
; DATOS tamano_de_la_bola: Que dibujo de bola toca segun la fila
;   0x60a3..0x60dd  (58 bytes)
DATA_tamano_de_la_bola:
	defb 000h,000h,000h,001h,001h,001h,001h,002h,002h,002h,002h,003h,003h,003h,003h,003h	; 60a3  ................
	defb 004h,004h,004h,004h,005h,005h,005h,005h,005h,006h,006h,006h,006h,007h,007h,007h	; 60b3  ................
	defb 007h,008h,008h,008h,008h,008h,009h,009h,009h,009h,00ah,00ah,00ah,00ah,00ah,00bh	; 60c3  ................
	defb 00bh,00bh,00bh,00ch,00ch,00ch,00ch,00dh,00dh,00dh	; 60d3  ..........

; ======================================================================
; CODIGO 0x60dd..0x6352  (629 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== COLORES =====
; ----------------------------------------------------------------------
colores_de_la_pantalla:
	ld hl,02000h		;60dd   ; todo blanco sobre negro
	ld bc,01800h		;60e0
	ld e,0f1h		;60e3
	call rellena_vram		;60e5   ; bC bytes E desde la direccion HL de la VRAM
	ld hl,02100h		;60e8   ; cielo de la vista 1: azul
	ld bc,00300h		;60eb
	ld e,0f4h		;60ee
	call rellena_vram		;60f0   ; bC bytes E desde la direccion HL de la VRAM
	ld hl,02500h		;60f3   ; suelo: verde y blanco
	ld bc,00500h		;60f6
	ld e,0f2h		;60f9
	call rellena_vram		;60fb   ; bC bytes E desde la direccion HL de la VRAM
	ld hl,02a00h		;60fe   ; el centro, amarillo
	ld bc,00400h		;6101
	ld e,0a1h		;6104
	call rellena_vram		;6106   ; bC bytes E desde la direccion HL de la VRAM
	ld hl,02b00h		;6109   ; los puntos de la nave 1, magenta
	ld bc,00058h		;610c
	ld e,0d1h		;610f
	call rellena_vram		;6111   ; bC bytes E desde la direccion HL de la VRAM
	ld hl,02c00h		;6114   ; VRAM 0x2C00: colores, fila 12, columna 0
	ld bc,00058h		;6117
	ld e,0d1h		;611a
	call rellena_vram		;611c   ; bC bytes E desde la direccion HL de la VRAM
	ld hl,02ba8h		;611f   ; los de la nave 2, rojo claro
	ld bc,00058h		;6122
	ld e,091h		;6125
	call rellena_vram		;6127   ; bC bytes E desde la direccion HL de la VRAM
	ld hl,02ca8h		;612a
	ld bc,00058h		;612d
	ld e,091h		;6130   ; falta el call: los colores de 0x2CA8 no se ponen aqui
	ld hl,02e00h		;6132   ; cielo de la vista 2
	ld bc,00300h		;6135
	ld e,0f4h		;6138
	call rellena_vram		;613a   ; bC bytes E desde la direccion HL de la VRAM
	ld hl,03200h		;613d   ; y su suelo
	ld bc,00500h		;6140
	ld e,0f2h		;6143
	call rellena_vram		;6145   ; bC bytes E desde la direccion HL de la VRAM
	ld hl,02400h		;6148   ; los dos horizontes
	call horizonte		;614b   ; una fila de letras
	ld hl,03100h		;614e   ; VRAM 0x3100: colores, fila 17, columna 0
	call horizonte		;6151   ; una fila de letras
	ret			;6154
horizonte:		; Una fila de letras: seis lineas azules y dos claras
	ld a,l			;6155
	out (099h),a		;6156
	ld a,h			;6158
	or 040h		;6159   ; el bit 6: para escribir
	out (099h),a		;615b
	ld c,020h		;615d   ; 32 letras
horizonte_letra:
	ld a,0f4h		;615f
	ld b,006h		;6161
horizonte_azul:
	out (098h),a		;6163
	djnz horizonte_azul		;6165
	ld a,0f5h		;6167
	ld b,002h		;6169
horizonte_claro:
	out (098h),a		;616b
	djnz horizonte_claro		;616d
	dec c			;616f
	jr nz,horizonte_letra		;6170
	ret			;6172
parpadea_los_puntos:		; Los puntos recien puestos cambian de color cada dos cuadros
	ld a,(00175h)		;6173   ; lee: cuadros que le quedan al parpadeo del marcador
	rra			;6176
	ret nc			;6177
	ld hl,0038dh		;6178
	ld ix,001b9h		;617b
	ld a,(003b7h)		;617f   ; lee: cuantos puntos hay en la lista
	ld c,a			;6182
parpadea_un_punto:
	ld e,(hl)			;6183
	inc hl			;6184
	ld d,(hl)			;6185
	inc hl			;6186
	push hl			;6187
	ld hl,02000h		;6188   ; sus colores estan 0x2000 mas alla que sus patrones
	add hl,de			;618b
	ld b,002h		;618c
parpadea_fila:
	push bc			;618e   ; dos filas de letras
	push hl			;618f
	di			;6190   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,l			;6191
	out (099h),a		;6192
	ld a,h			;6194
	or 040h		;6195   ; el bit 6: para escribir
	out (099h),a		;6197
	ld c,002h		;6199
parpadea_letra:
	ld a,(003b8h)		;619b   ; lee: color del parpadeo, de 0E a 8
	ld (061a3h),a		;619e   ; escribe el n del (ix+n)
	ld a,(ix+000h)		;61a1
	or 001h		;61a4
	ld b,008h		;61a6
parpadea_byte:
	out (098h),a		;61a8
	djnz parpadea_byte		;61aa
	dec c			;61ac
	jr nz,parpadea_letra		;61ad
	ei			;61af
	pop hl			;61b0
	inc h			;61b1
	pop bc			;61b2
	djnz parpadea_fila		;61b3
	pop hl			;61b5
	dec c			;61b6
	jr nz,parpadea_un_punto		;61b7
	ld hl,003b8h		;61b9   ; HL -> color del parpadeo, de 0E a 8
	ld a,(hl)			;61bc   ; lee: color del parpadeo, de 0E a 8
	dec a			;61bd
	cp 007h		;61be   ; de 14 a 8 y vuelta
	jp nz,guarda_el_color		;61c0
	ld a,00eh		;61c3
guarda_el_color:
	ld (hl),a			;61c5
	ret			;61c6
colores_de_los_puntos:		; Se acaba el parpadeo: cada punto, al color de su lado
	ld hl,0038dh		;61c7
	ld a,(003b7h)		;61ca   ; lee: cuantos puntos hay en la lista
	ld c,a			;61cd
color_de_un_punto:
	ld e,(hl)			;61ce   ; donde esta ese punto
	inc hl			;61cf
	ld d,(hl)			;61d0
	inc hl			;61d1
	push hl			;61d2
	ld hl,02000h		;61d3   ; sus colores, 0x2000 mas alla
	add hl,de			;61d6
	ld b,002h		;61d7
color_fila:
	push bc			;61d9
	push hl			;61da
	di			;61db   ; sin interrupciones: la direccion del VDP va en dos mitades
	ld a,l			;61dc
	out (099h),a		;61dd
	ld a,h			;61df
	or 040h		;61e0   ; el bit 6: para escribir
	out (099h),a		;61e2
	bit 7,l		;61e4   ; la mitad izquierda de la pantalla
	jp nz,color_derecha		;61e6
	ld a,0d1h		;61e9
	jp color_puesto		;61eb
color_derecha:
	ld a,091h		;61ee
color_puesto:
	ld b,010h		;61f0
color_byte:
	out (098h),a		;61f2
	djnz color_byte		;61f4
	ei			;61f6
	pop hl			;61f7
	inc h			;61f8
	pop bc			;61f9
	djnz color_fila		;61fa
	pop hl			;61fc
	dec c			;61fd
	jr nz,color_de_un_punto		;61fe
	ret			;6200

; ----------------------------------------------------------------------
; ===== LOS MANDOS =====
; ----------------------------------------------------------------------
lee_los_mandos:		; Para cada nave: droide, mando o teclado, segun las opciones. Y luego la tecla de los menus
	ld a,(0c71bh)		;6201   ; lee: quien lleva la nave 1: 0 teclado, 1 mando, 2 a 10 droide 1 a 9
	cp 002h		;6204
	jp c,teclado_o_mando		;6206   ; 2 o mas: un droide
	dec a			;6209
	ld ix,0c714h		;620a   ; IX -> solo se escribe
	ld iy,0c700h		;620e   ; IY -> X de la nave 1, 1/65536
	call droide		;6212   ; a, nivel (1 a 9); IY, su nave
	ld e,c			;6215
	ld c,a			;6216
	jp guarda_rumbo_1		;6217
teclado_o_mando:
	or a			;621a
	jp z,teclado_nave_1		;621b
	ld a,000h		;621e   ; el mando del puerto 1
	call lee_un_mando		;6220   ; a = 0, puerto 1; 1, puerto 2
	jp a_rumbo		;6223
teclado_nave_1:
	ld hl,00220h		;6226
	call lee_cinco_teclas		;6229   ; de una lista de fila y bit, a los mismos cinco bits que da un mando
a_rumbo:
	call palanca_y_boton		;622c   ; cinco bits a 0 si estan apretados
guarda_rumbo_1:
	ld a,(0c70eh)		;622f   ; lee: palanca de la nave 1: 0 a 7, FF quieta
	cp c			;6232
	jp nz,guarda_rumbo_1b		;6233   ; el rumbo no ha cambiado
	ld hl,0010eh		;6236   ; HL -> solo se decrementa
	dec (hl)			;6239   ; uno menos: solo se decrementa
guarda_rumbo_1b:
	ld a,c			;623a   ; el rumbo de la nave 1
	ld (0c70eh),a		;623b   ; guarda: palanca de la nave 1: 0 a 7, FF quieta
	ld a,e			;623e
	ld (0c71eh),a		;623f   ; guarda: boton de la nave 1: FF apretado
	ld a,(0c799h)		;6242   ; lee: quien lleva la nave 2: 0 teclado, 1 mando, 2 a 10 droide 1 a 9
	cp 002h		;6245
	jp c,teclado_o_mando_2		;6247
	dec a			;624a
	ld ix,0c792h		;624b   ; IX -> solo se escribe
	ld iy,0c77eh		;624f   ; IY -> X de la nave 2, 1/65536
	call droide		;6253   ; a, nivel (1 a 9); IY, su nave
	ld e,c			;6256
	ld c,a			;6257
	jp guarda_rumbo_2		;6258
teclado_o_mando_2:
	or a			;625b
	jp z,teclado_nave_2		;625c
	ld a,001h		;625f   ; el mando del puerto 2
	call lee_un_mando		;6261   ; a = 0, puerto 1; 1, puerto 2
	jp a_rumbo_2		;6264
teclado_nave_2:
	ld hl,0022ah		;6267
	call lee_cinco_teclas		;626a   ; de una lista de fila y bit, a los mismos cinco bits que da un mando
a_rumbo_2:
	call palanca_y_boton		;626d   ; cinco bits a 0 si estan apretados
guarda_rumbo_2:
	ld a,(0c78ch)		;6270   ; lee: palanca de la nave 2: 0 a 7, FF quieta
	cp c			;6273
	jp nz,guarda_rumbo_2b		;6274
	ld hl,0010eh		;6277   ; HL -> solo se decrementa
	dec (hl)			;627a   ; uno menos: solo se decrementa
guarda_rumbo_2b:
	ld a,c			;627b
	ld (0c78ch),a		;627c   ; guarda: palanca de la nave 2: 0 a 7, FF quieta
	ld a,e			;627f
	ld (0c79ch),a		;6280   ; guarda: boton de la nave 2: FF apretado
	call que_tecla		;6283   ; recorre nueve filas y devuelve el ASCII de la primera apretada, o FF
	cp 0ffh		;6286   ; no hay ninguna tecla
	jp nz,hay_tecla		;6288
	ld (00116h),a		;628b   ; guarda: tecla recien apretada, en ASCII; FF, ninguna
	xor a			;628e
	ld (00117h),a		;628f   ; guarda: 0 mientras no se suelta la tecla
	jp mandos_leidos		;6292
hay_tecla:
	ld c,a			;6295
	ld a,(00117h)		;6296   ; lee: 0 mientras no se suelta la tecla
	or a			;6299
	jp nz,tecla_repetida		;629a   ; ya estaba apretada: no cuenta
	dec a			;629d
	ld (00117h),a		;629e   ; guarda: 0 mientras no se suelta la tecla
	ld a,c			;62a1
	ld (00116h),a		;62a2   ; guarda: tecla recien apretada, en ASCII; FF, ninguna
	call mira_si_es_moya		;62a5   ; a ver si es la siguiente de MOYA
	jp mandos_leidos		;62a8
tecla_repetida:
	ld a,0ffh		;62ab
	ld (00116h),a		;62ad   ; guarda: tecla recien apretada, en ASCII; FF, ninguna
mandos_leidos:
	ret			;62b0
palanca_y_boton:		; Cinco bits a 0 si estan apretados: en C, el rumbo; en E, el boton (FF apretado)
	ld hl,00210h		;62b1   ; las cuatro direcciones
	push af			;62b4
	and 00fh		;62b5
	ld c,a			;62b7
	ld b,000h		;62b8
	add hl,bc			;62ba
	ld c,(hl)			;62bb
	pop af			;62bc
	bit 4,a		;62bd   ; el boton
	ld a,000h		;62bf
	jp nz,boton_listo		;62c1
	dec a			;62c4
boton_listo:
	ld e,a			;62c5
	ret			;62c6
lee_cinco_teclas:		; De una lista de fila y bit, a los mismos cinco bits que da un mando
	ld b,005h		;62c7
lee_una_tecla:
	in a,(0aah)		;62c9
	and 0f0h		;62cb
	or (hl)			;62cd
	inc hl			;62ce
	out (0aah),a		;62cf   ; la fila de la matriz
	in a,(0a9h)		;62d1
	and (hl)			;62d3   ; su bit
	jp z,guarda_la_tecla		;62d4
	scf			;62d7
guarda_la_tecla:
	rl e		;62d8
	inc hl			;62da
	djnz lee_una_tecla		;62db
	ld a,e			;62dd
	ret			;62de
que_tecla:		; Recorre nueve filas y devuelve el ASCII de la primera apretada, o FF
	ld c,000h		;62df
mira_una_fila:
	in a,(0aah)		;62e1
	and 0f0h		;62e3
	or c			;62e5
	out (0aah),a		;62e6
	in a,(0a9h)		;62e8
	ld b,a			;62ea
	inc b			;62eb   ; FF: nadie
	jr z,siguiente_fila		;62ec
	ld e,000h		;62ee
	ld d,001h		;62f0
busca_el_bit:
	rra			;62f2
	jr nc,tecla_encontrada		;62f3
	inc e			;62f5
	rlc d		;62f6
	jr busca_el_bit		;62f8
tecla_encontrada:
	ld a,c			;62fa
	rlca			;62fb   ; ocho por fila
	rlca			;62fc
	rlca			;62fd
	ld hl,001c8h		;62fe   ; la tabla de letras
	ld c,a			;6301
	ld b,000h		;6302
	add hl,bc			;6304
	ld d,000h		;6305
	add hl,de			;6307
	ld a,(hl)			;6308
	ret			;6309
siguiente_fila:
	inc c			;630a
	ld a,c			;630b
	cp 009h		;630c   ; nueve filas
	jr c,mira_una_fila		;630e
	ld a,0ffh		;6310
	ret			;6312
lee_un_mando:		; A = 0, puerto 1; 1, puerto 2
	rrca			;6313
	rrca			;6314
	ld c,a			;6315
	ld a,00fh		;6316
	out (0a0h),a		;6318
	in a,(0a2h)		;631a
	and 080h		;631c   ; respeta la luz de Kana
	or c			;631e
	or 00fh		;631f
	out (0a1h),a		;6321   ; registro 15: que puerto
	ld a,00eh		;6323
	out (0a0h),a		;6325   ; registro 14: lo que hay en el
	in a,(0a2h)		;6327
	and 01fh		;6329
	ret			;632b
mira_si_es_moya:		; Clave: M, O, Y y A seguidas en el titulo
	ld hl,(00143h)		;632c   ; lee: por que letra de MOYA va lo tecleado (+0)
	cp (hl)			;632f   ; es la letra que toca
	jp nz,moya_falla		;6330
	inc hl			;6333
	ld a,(hl)			;6334
	or a			;6335
	jp nz,moya_sigue		;6336   ; aun faltan
	ld hl,023ebh		;6339   ; la palabra entera: los creditos completos
	ld (00145h),hl		;633c   ; guarda: lista de paginas del titulo que toca (+0)
	ld hl,0034ch		;633f
moya_sigue:
	jp moya_apunta		;6342
moya_falla:
	ld hl,023d7h		;6345   ; cualquier otra tecla vuelve a los creditos normales
	ld (00145h),hl		;6348   ; guarda: lista de paginas del titulo que toca (+0)
	ld hl,0034ch		;634b
moya_apunta:
	ld (00143h),hl		;634e   ; guarda: por que letra de MOYA va lo tecleado (+0)
	ret			;6351

; ----------------------------------------------------------------------
; DATOS inversos: 256 inversos: de FF a 0. Con que fuerza empuja la nave segun
;   la distancia
;   0x6352..0x6452  (256 bytes)
DATA_inversos:
	defb 0ffh,0fdh,0fbh,0f9h,0f7h,0f5h,0f3h,0f1h,0efh,0eeh,0ech,0eah,0e8h,0e6h,0e4h,0e3h	; 6352  ................
	defb 0e1h,0dfh,0ddh,0dch,0dah,0d8h,0d6h,0d5h,0d3h,0d1h,0d0h,0ceh,0cdh,0cbh,0c9h,0c8h	; 6362  ................
	defb 0c6h,0c5h,0c3h,0c1h,0c0h,0beh,0bdh,0bbh,0bah,0b8h,0b7h,0b5h,0b4h,0b2h,0b1h,0b0h	; 6372  ................
	defb 0aeh,0adh,0abh,0aah,0a9h,0a7h,0a6h,0a4h,0a3h,0a2h,0a0h,09fh,09eh,09ch,09bh,09ah	; 6382  ................
	defb 099h,097h,096h,095h,094h,092h,091h,090h,08fh,08dh,08ch,08bh,08ah,089h,087h,086h	; 6392  ................
	defb 085h,084h,083h,082h,081h,07fh,07eh,07dh,07ch,07bh,07ah,079h,078h,077h,075h,074h	; 63a2  ......~}|{zyxwut
	defb 073h,072h,071h,070h,06fh,06eh,06dh,06ch,06bh,06ah,069h,068h,067h,066h,065h,064h	; 63b2  srqponmlkjihgfed
	defb 063h,062h,061h,060h,05fh,05eh,05dh,05dh,05ch,05bh,05ah,059h,058h,057h,056h,055h	; 63c2  cba`_^]]\[ZYXWVU
	defb 054h,053h,053h,052h,051h,050h,04fh,04eh,04dh,04dh,04ch,04bh,04ah,049h,048h,048h	; 63d2  TSSRQPONMMLKJIHH
	defb 047h,046h,045h,044h,043h,043h,042h,041h,040h,03fh,03fh,03eh,03dh,03ch,03ch,03bh	; 63e2  GFEDCCBA@??>=<<;
	defb 03ah,039h,039h,038h,037h,036h,036h,035h,034h,033h,033h,032h,031h,031h,030h,02fh	; 63f2  :99876654332110/
	defb 02eh,02eh,02dh,02ch,02ch,02bh,02ah,02ah,029h,028h,028h,027h,026h,026h,025h,024h	; 6402  ..-,,+**)(('&&%$
	defb 024h,023h,022h,022h,021h,020h,020h,01fh,01eh,01eh,01dh,01dh,01ch,01bh,01bh,01ah	; 6412  $#""!  .........
	defb 019h,019h,018h,018h,017h,016h,016h,015h,015h,014h,014h,013h,012h,012h,011h,011h	; 6422  ................
	defb 010h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00ah,00ah,009h,009h,008h,008h	; 6432  ................
	defb 007h,007h,006h,006h,005h,005h,004h,004h,003h,003h,002h,002h,001h,001h,000h,000h	; 6442  ................

; ----------------------------------------------------------------------
; DATOS indice_de_naves: Donde empieza cada uno de los 28 dibujos de la nave
;   rival: 14 tamanos de frente y 14 de costado
;   0x6452..0x648a  (56 bytes)
DATA_indice_de_naves:
	defw 0648ah,0656fh,06654h,06739h,0681eh,068c3h,06968h	; 6452
	defw 06a0dh,06ab2h,06b17h,06b7ch,06bc1h,06c06h,06c4bh	; 6460
	defw 06c90h,06d75h,06e5ah,06f3fh,07024h,070c9h,0716eh	; 646e
	defw 07213h,072b8h,0731dh,07382h,073c7h,0740ch,07451h	; 647c

; ----------------------------------------------------------------------
; DATOS naves_de_frente: Catorce tamanos de la nave vista de frente. Cada uno:
;   filas y columnas de sprites, medio ancho, y donde va el brillo (x, y);
;   luego 32 bytes por sprite: el brillo y la nave, fila a fila desde el suelo
;   0x648a..0x6c90  (2054 bytes)
DATA_naves_de_frente:
	defb 003h,002h,01fh,010h,022h	; 648a
	defb 001h,001h,003h,003h,007h,007h,00fh,00fh,01fh,01fh,03fh,03fh,07fh,07fh,0ffh,0ffh	; 648f  ..........??....
	defb 000h,000h,080h,080h,0c0h,0c0h,0e0h,0e0h,0f0h,0f0h,0f8h,0f8h,0fch,0fch,0feh,0feh	; 649f  ................
	defb 03fh,03fh,07fh,07fh,0ffh,07fh,03fh,01fh,00fh,007h,007h,00fh,01fh,03fh,07fh,0ffh	; 64af  ??....?......?..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 64bf  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 64cf  ................
	defb 0f8h,0f8h,0fch,0fch,0feh,0fch,0f8h,0f0h,0e0h,0c0h,0c0h,0e0h,0f0h,0f8h,0fch,0feh	; 64df  ................
	defb 000h,000h,000h,000h,000h,000h,001h,001h,003h,003h,007h,007h,00fh,00fh,01fh,01fh	; 64ef  ................
	defb 03fh,03fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 64ff  ??..............
	defb 0f8h,0f8h,0fch,0fch,0feh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 650f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,080h,080h,0c0h,0c0h,0e0h,0e0h,0f0h,0f0h	; 651f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 652f  ................
	defb 000h,000h,000h,000h,000h,000h,001h,001h,003h,003h,007h,007h,00fh,00fh,01fh,01fh	; 653f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,080h,080h,0c0h,0c0h,0e0h,0e0h,0f0h,0f0h	; 654f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 655f  ................
	defb 003h,002h,01dh,010h,022h,000h,000h,002h,002h,007h,007h,00fh,00fh,01fh,01fh,03fh	; 656f  ...."..........?
	defb 03fh,07fh,07fh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,080h,080h,0c0h,0c0h,0e0h	; 657f  ?...............
	defb 0e0h,0f0h,0f0h,0f8h,0f8h,03fh,03fh,07fh,07fh,0ffh,07fh,03fh,01fh,00fh,007h,007h	; 658f  .....??....?....
	defb 00fh,01fh,03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 659f  ..?.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 65af  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0e0h,0f0h,0f0h,0f8h,0f0h,0e0h,0c0h,080h,000h,000h	; 65bf  ................
	defb 080h,0c0h,0e0h,0f0h,0f8h,000h,000h,000h,000h,000h,000h,001h,001h,003h,003h,007h	; 65cf  ................
	defb 007h,00fh,00fh,01fh,01fh,03fh,03fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 65df  .....??.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0e0h,0f0h,0f0h,0f8h,0f8h,0fch,0fch,0feh,0feh,0ffh	; 65ef  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 65ff  ................
	defb 000h,080h,080h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 660f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,002h,007h	; 661f  ................
	defb 007h,00fh,00fh,01fh,01fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 662f  ................
	defb 000h,080h,080h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 663f  ................
	defb 000h,000h,000h,000h,000h,003h,002h,01bh,00eh,022h,000h,000h,002h,002h,007h,007h	; 664f  ........."......
	defb 00fh,00fh,01fh,01fh,03fh,03fh,07fh,07fh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; 665f  ....??..........
	defb 080h,080h,0c0h,0c0h,0e0h,0e0h,0f0h,0f0h,0f8h,0f8h,03fh,03fh,07fh,07fh,0ffh,07fh	; 666f  ..........??....
	defb 03fh,01fh,00fh,007h,007h,00fh,01fh,03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 667f  ?......?........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 668f  ................
	defb 0ffh,0ffh,0feh,0fch,0fch,0feh,0ffh,0ffh,0ffh,0ffh,080h,080h,0c0h,0c0h,0e0h,0c0h	; 669f  ................
	defb 080h,000h,000h,000h,000h,000h,000h,080h,0c0h,0e0h,000h,000h,000h,000h,000h,000h	; 66af  ................
	defb 001h,001h,003h,003h,007h,007h,00fh,00fh,01fh,01fh,03fh,03fh,07fh,07fh,0ffh,0ffh	; 66bf  ..........??....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,080h,0c0h,0c0h,0e0h,0e0h	; 66cf  ................
	defb 0f0h,0f0h,0f8h,0f8h,0fch,0fch,0feh,0feh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; 66df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 66ff  ................
	defb 000h,000h,000h,000h,004h,004h,00eh,00eh,01fh,01fh,000h,000h,000h,000h,000h,000h	; 670f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 671f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,002h,019h,00ch,01ch,000h	; 672f  ................
	defb 000h,000h,002h,002h,007h,007h,00fh,00fh,01fh,01fh,03fh,03fh,07fh,07fh,0ffh,000h	; 673f  ..........??....
	defb 000h,000h,000h,000h,000h,000h,080h,080h,0c0h,0c0h,0e0h,0e0h,0f0h,0f0h,0f8h,01fh	; 674f  ................
	defb 01fh,03fh,03fh,07fh,07fh,0ffh,07fh,03fh,01fh,00fh,00fh,01fh,03fh,07fh,0ffh,0ffh	; 675f  .??....?....?...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch	; 676f  ................
	defb 0fch,0feh,0feh,0ffh,0ffh,0ffh,0ffh,0feh,0fch,0f8h,0f8h,0fch,0feh,0ffh,0ffh,000h	; 677f  ................
	defb 000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h	; 678f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,003h,003h,007h,007h,00fh,00fh,01ch	; 679f  ................
	defb 01ch,03eh,03eh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; 67af  .>>.............
	defb 000h,000h,000h,000h,000h,080h,080h,0c0h,0c0h,0e0h,0e0h,0f0h,0f0h,0f8h,0f8h,000h	; 67bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,008h,000h	; 67ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 67ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h	; 680f  ................
	defb 002h,017h,00ch,01ch,000h,000h,000h,000h,000h,004h,004h,00eh,00eh,01fh,01fh,03fh	; 681f  ...............?
	defb 03fh,07fh,07fh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h	; 682f  ?...............
	defb 080h,0c0h,0c0h,0e0h,01fh,01fh,03fh,03fh,07fh,07fh,0ffh,07fh,03fh,01fh,00fh,00fh	; 683f  ......??....?...
	defb 01fh,03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 684f  .?..............
	defb 0ffh,0ffh,0ffh,0ffh,0f0h,0f0h,0f8h,0f8h,0fch,0fch,0feh,0fch,0f8h,0f0h,0e0h,0e0h	; 685f  ................
	defb 0f0h,0f8h,0fch,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 686f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,003h,003h	; 687f  ................
	defb 007h,007h,00fh,00fh,010h,010h,038h,038h,07ch,07ch,0feh,0feh,0ffh,0ffh,0ffh,0ffh	; 688f  ......88||......
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,080h	; 689f  ................
	defb 0c0h,0c0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 68af  ................
	defb 000h,000h,000h,000h,002h,002h,015h,00ah,01ah,000h,000h,000h,000h,000h,004h,004h	; 68bf  ................
	defb 00eh,00eh,01fh,01fh,03fh,03fh,07fh,07fh,0ffh,000h,000h,000h,000h,000h,000h,000h	; 68cf  ....??..........
	defb 000h,000h,000h,000h,080h,080h,0c0h,0c0h,0e0h,00fh,01fh,01fh,03fh,03fh,07fh,07fh	; 68df  ............??..
	defb 0ffh,07fh,03fh,01fh,00fh,01fh,03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 68ef  ..?...?.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,0c0h,0c0h,0e0h,0e0h,0f0h,0f0h	; 68ff  ................
	defb 0f8h,0f0h,0e0h,0c0h,080h,0c0h,0e0h,0f0h,0f8h,000h,000h,000h,000h,000h,000h,000h	; 690f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 691f  ................
	defb 000h,000h,001h,001h,003h,003h,007h,007h,00fh,000h,000h,000h,020h,020h,070h,070h	; 692f  ............  pp
	defb 0f8h,0f8h,0fch,0fch,0feh,0feh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h	; 693f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h	; 694f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,002h,013h,00ah,018h,000h,000h	; 695f  ................
	defb 000h,000h,000h,000h,008h,008h,01ch,01ch,03eh,03eh,07fh,07fh,0ffh,0ffh,000h,000h	; 696f  ........>>......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,080h,00fh,01fh	; 697f  ................
	defb 01fh,03fh,03fh,07fh,07fh,0ffh,07fh,03fh,01fh,00fh,01fh,03fh,07fh,0ffh,0feh,0ffh	; 698f  .??....?...?....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,000h,000h	; 699f  ................
	defb 000h,080h,080h,0c0h,0c0h,0e0h,0c0h,080h,000h,000h,000h,080h,0c0h,0e0h,000h,000h	; 69af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,003h,003h,007h,007h,00fh,000h,000h	; 69cf  ................
	defb 000h,000h,000h,040h,040h,0e0h,0e0h,0f0h,0f0h,0f8h,0f8h,0fch,0fch,0feh,000h,000h	; 69df  ...@@...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 69ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,002h	; 69ff  ................
	defb 011h,008h,014h,000h,000h,000h,000h,000h,000h,000h,008h,008h,01ch,01ch,03eh,03eh	; 6a0f  ..............>>
	defb 07fh,07fh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a1f  ................
	defb 000h,000h,080h,00fh,00fh,01fh,01fh,03fh,03fh,07fh,07fh,0ffh,07fh,03fh,01fh,01fh	; 6a2f  .......??....?..
	defb 03fh,07fh,0ffh,0f8h,0f8h,0fch,0fch,0feh,0feh,0ffh,0ffh,0ffh,0ffh,0feh,0fch,0fch	; 6a3f  ?...............
	defb 0feh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h	; 6a4f  ................
	defb 000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,003h	; 6a6f  ................
	defb 003h,007h,007h,000h,000h,000h,000h,000h,000h,000h,000h,080h,080h,0c0h,0c0h,0e0h	; 6a7f  ................
	defb 0e0h,0f0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a9f  ................
	defb 000h,000h,000h,002h,001h,00fh,008h,014h,000h,000h,000h,000h,000h,000h,000h,000h	; 6aaf  ................
	defb 000h,010h,010h,038h,038h,07ch,07ch,0feh,000h,000h,000h,000h,000h,000h,000h,000h	; 6abf  ...88||.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,01fh,01fh,03fh,03fh,07fh,07fh	; 6acf  ............??..
	defb 0ffh,07fh,03fh,01fh,01fh,03fh,07fh,0ffh,0e0h,0e0h,0f0h,0f0h,0f8h,0f8h,0fch,0fch	; 6adf  ..?..?..........
	defb 0feh,0fch,0f8h,0f0h,0f0h,0f8h,0fch,0feh,000h,000h,000h,000h,000h,000h,000h,000h	; 6aef  ................
	defb 000h,000h,001h,001h,003h,003h,007h,007h,000h,000h,000h,000h,000h,000h,000h,000h	; 6aff  ................
	defb 000h,000h,000h,000h,080h,080h,0c0h,0c0h,002h,001h,00dh,008h,012h,000h,000h,000h	; 6b0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,020h,020h,070h,070h,0f8h,000h,000h,000h	; 6b1f  ........  pp....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,00fh,00fh	; 6b2f  ................
	defb 01fh,01fh,03fh,03fh,07fh,07fh,0ffh,07fh,03fh,01fh,03fh,07fh,0ffh,000h,080h,080h	; 6b3f  ..??....?.?.....
	defb 0c0h,0c0h,0e0h,0e0h,0f0h,0f0h,0f8h,0f0h,0e0h,0c0h,0e0h,0f0h,0f8h,000h,000h,000h	; 6b4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,002h,007h,000h,000h,000h	; 6b5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,00bh	; 6b6f  ................
	defb 008h,00eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,040h	; 6b7f  ..............@@
	defb 0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6b8f  ................
	defb 000h,000h,004h,004h,00eh,00eh,01fh,01fh,03fh,03fh,07fh,07fh,0ffh,07fh,03fh,03fh	; 6b9f  ........??....??
	defb 07fh,0ffh,000h,000h,000h,000h,000h,000h,080h,080h,0c0h,0c0h,0e0h,0c0h,080h,080h	; 6baf  ................
	defb 0c0h,0e0h,001h,001h,009h,006h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6bbf  ................
	defb 000h,000h,000h,000h,040h,0e0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6bcf  ....@...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,008h,01ch,01ch,03eh,03eh	; 6bdf  ..............>>
	defb 07fh,07fh,0ffh,07fh,03eh,07fh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6bef  ....>...........
	defb 000h,000h,080h,000h,000h,000h,080h,001h,001h,007h,004h,00ah,000h,000h,000h,000h	; 6bff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,0e0h,000h,000h,000h,000h	; 6c0f  ..........@.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c1f  ................
	defb 000h,010h,010h,038h,038h,07ch,07ch,0feh,07ch,038h,07ch,0feh,000h,000h,000h,000h	; 6c2f  ...88||.|8|.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,005h,002h	; 6c3f  ................
	defb 006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h	; 6c4f  ...............@
	defb 0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,020h,070h,070h,0f8h,070h	; 6c6f  ..........  pp.p
	defb 0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c7f  ................
	defb 000h	; 6c8f

; ----------------------------------------------------------------------
; DATOS naves_de_costado: Y catorce de costado
;   0x6c90..0x7496  (2054 bytes)
DATA_naves_de_costado:
	defb 003h,002h,01fh,00ch,022h	; 6c90
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,00fh,01fh,03fh,07fh,0ffh	; 6c95  .............?..
	defb 001h,003h,007h,00fh,01fh,03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6ca5  .....?..........
	defb 00fh,01fh,03fh,07fh,0ffh,07fh,03fh,01fh,00fh,007h,007h,00fh,01fh,03fh,07fh,0ffh	; 6cb5  ..?...?......?..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6cc5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6cd5  ................
	defb 0feh,0feh,0feh,0feh,0feh,0fch,0f8h,0f0h,0e0h,0c0h,0c0h,0e0h,0f0h,0f8h,0fch,0feh	; 6ce5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h	; 6cf5  ................
	defb 000h,000h,000h,000h,000h,001h,003h,007h,00fh,01fh,03fh,07fh,0ffh,0ffh,0ffh,0ffh	; 6d05  ..........?.....
	defb 00fh,01fh,03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6d15  ..?.............
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; 6d25  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d35  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d45  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h	; 6d55  ................
	defb 000h,000h,000h,000h,000h,000h,002h,006h,00eh,01eh,03eh,07eh,0feh,0feh,0feh,0feh	; 6d65  ..........>~....
	defb 003h,002h,01dh,00ch,022h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h	; 6d75  ...."...........
	defb 00fh,01fh,03fh,07fh,0ffh,000h,002h,006h,00eh,01eh,03eh,07eh,0feh,0feh,0feh,0feh	; 6d85  ..?.......>~....
	defb 0feh,0feh,0feh,0feh,0feh,00fh,01fh,03fh,07fh,0ffh,07fh,03fh,01fh,00fh,007h,007h	; 6d95  .......?...?....
	defb 00fh,01fh,03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6da5  ..?.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6db5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,0f8h,0f8h,0f8h,0f8h,0f0h,0e0h,0c0h,080h,000h,000h	; 6dc5  ................
	defb 080h,0c0h,0e0h,0f0h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6dd5  ................
	defb 000h,000h,001h,003h,007h,000h,000h,000h,000h,000h,001h,003h,007h,00fh,01fh,03fh	; 6de5  ...............?
	defb 07fh,0ffh,0ffh,0ffh,0ffh,00fh,01fh,03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6df5  .......?........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; 6e05  ................
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e15  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e25  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e35  ................
	defb 000h,000h,001h,003h,007h,000h,000h,000h,000h,000h,000h,000h,000h,008h,018h,038h	; 6e45  ...............8
	defb 078h,0f8h,0f8h,0f8h,0f8h,003h,002h,01bh,00ch,022h,000h,000h,000h,000h,000h,000h	; 6e55  x........"......
	defb 000h,000h,001h,003h,007h,00fh,01fh,03fh,07fh,0ffh,000h,000h,004h,00ch,01ch,03ch	; 6e65  .......?.......<
	defb 07ch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,00fh,01fh,03fh,07fh,0ffh,07fh	; 6e75  |...........?...
	defb 03fh,01fh,00fh,007h,007h,00fh,01fh,03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6e85  ?......?........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6e95  ................
	defb 0ffh,0ffh,0feh,0fch,0fch,0feh,0ffh,0ffh,0ffh,0ffh,0e0h,0e0h,0e0h,0e0h,0e0h,0c0h	; 6ea5  ................
	defb 080h,000h,000h,000h,000h,000h,000h,080h,0c0h,0e0h,000h,000h,000h,000h,000h,000h	; 6eb5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,000h,000h,000h,000h,000h,001h	; 6ec5  ................
	defb 003h,007h,00fh,01fh,03fh,07fh,0ffh,0ffh,0ffh,0ffh,00fh,01fh,03fh,07fh,0ffh,0ffh	; 6ed5  ....?.......?...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; 6ee5  ................
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,000h,000h,000h,000h,000h,000h	; 6ef5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f05  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f15  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,000h,000h,000h,000h,000h,000h	; 6f25  ................
	defb 000h,000h,000h,000h,020h,060h,0e0h,0e0h,0e0h,0e0h,003h,002h,019h,00ah,01ch,000h	; 6f35  .... `..........
	defb 000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,00fh,01fh,03fh,07fh,0ffh,000h	; 6f45  ............?...
	defb 000h,000h,008h,018h,038h,078h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,003h	; 6f55  ....8x..........
	defb 007h,00fh,01fh,03fh,07fh,0ffh,07fh,03fh,01fh,00fh,00fh,01fh,03fh,07fh,0ffh,0ffh	; 6f65  ...?...?....?...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6f75  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0fch,0f8h,0f8h,0fch,0feh,0ffh,0ffh,080h	; 6f85  ................
	defb 080h,080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h	; 6f95  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h	; 6fa5  ................
	defb 000h,000h,000h,000h,000h,000h,001h,003h,007h,00fh,01fh,03fh,07fh,0ffh,0ffh,003h	; 6fb5  ...........?....
	defb 007h,00fh,01fh,03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h	; 6fc5  ...?............
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,000h	; 6fd5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fe5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ff5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h	; 7005  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,080h,002h	; 7015  ................
	defb 002h,017h,00ah,01ch,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,00fh	; 7025  ................
	defb 01fh,03fh,07fh,0ffh,000h,000h,000h,000h,010h,030h,070h,0f0h,0f0h,0f0h,0f0h,0f0h	; 7035  .?.......0p.....
	defb 0f0h,0f0h,0f0h,0f0h,003h,007h,00fh,01fh,03fh,07fh,0ffh,07fh,03fh,01fh,00fh,00fh	; 7045  ........?...?...
	defb 01fh,03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7055  .?..............
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0fch,0f8h,0f0h,0e0h,0e0h	; 7065  ................
	defb 0f0h,0f8h,0fch,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7075  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7085  ................
	defb 000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,00fh,01fh	; 7095  ................
	defb 03fh,07fh,0ffh,0ffh,002h,006h,00eh,01eh,03eh,07eh,0feh,0feh,0feh,0feh,0feh,0feh	; 70a5  ?.......>~......
	defb 0feh,0feh,0feh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 70b5  ................
	defb 000h,000h,000h,000h,002h,002h,015h,00ah,01ah,000h,000h,000h,000h,000h,000h,000h	; 70c5  ................
	defb 000h,001h,003h,007h,00fh,01fh,03fh,07fh,0ffh,000h,000h,000h,000h,000h,020h,060h	; 70d5  ......?....... `
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,001h,003h,007h,00fh,01fh,03fh,07fh	; 70e5  ..............?.
	defb 0ffh,07fh,03fh,01fh,00fh,01fh,03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 70f5  ..?...?.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; 7105  ................
	defb 0f8h,0f0h,0e0h,0c0h,080h,0c0h,0e0h,0f0h,0f8h,000h,000h,000h,000h,000h,000h,000h	; 7115  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7125  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7135  ................
	defb 000h,001h,003h,007h,00fh,01fh,03fh,07fh,0ffh,000h,000h,000h,008h,018h,038h,078h	; 7145  ......?.......8x
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,000h,000h,000h,000h,000h,000h,000h	; 7155  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,002h,013h,008h,018h,000h,000h	; 7165  ................
	defb 000h,000h,000h,000h,000h,000h,001h,003h,007h,00fh,01fh,03fh,07fh,0ffh,000h,000h	; 7175  ...........?....
	defb 000h,000h,000h,000h,040h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,001h,003h	; 7185  ....@...........
	defb 007h,00fh,01fh,03fh,07fh,0ffh,07fh,03fh,01fh,00fh,01fh,03fh,07fh,0ffh,0ffh,0ffh	; 7195  ...?...?...?....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0e0h,0e0h	; 71a5  ................
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0c0h,080h,000h,000h,000h,080h,0c0h,0e0h,000h,000h	; 71b5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 71c5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 71d5  ................
	defb 000h,000h,000h,000h,000h,000h,001h,003h,007h,00fh,01fh,03fh,07fh,0ffh,000h,000h	; 71e5  ...........?....
	defb 000h,000h,000h,020h,060h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,000h,000h	; 71f5  ... `...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,002h	; 7205  ................
	defb 011h,006h,014h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,00fh,01fh	; 7215  ................
	defb 03fh,07fh,0ffh,000h,000h,000h,000h,000h,000h,000h,080h,080h,080h,080h,080h,080h	; 7225  ?...............
	defb 080h,080h,080h,000h,001h,003h,007h,00fh,01fh,03fh,07fh,0ffh,07fh,03fh,01fh,01fh	; 7235  .........?...?..
	defb 03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0fch,0fch	; 7245  ?...............
	defb 0feh,0ffh,0ffh,080h,080h,080h,080h,080h,080h,080h,080h,080h,000h,000h,000h,000h	; 7255  ................
	defb 000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7265  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7275  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,00fh	; 7285  ................
	defb 01fh,03fh,07fh,000h,000h,000h,000h,000h,000h,000h,000h,080h,080h,080h,080h,080h	; 7295  .?..............
	defb 080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 72a5  ................
	defb 000h,000h,000h,002h,001h,00fh,006h,014h,000h,000h,000h,000h,000h,000h,000h,000h	; 72b5  ................
	defb 000h,002h,006h,00eh,01eh,03eh,07eh,0feh,000h,000h,000h,000h,000h,000h,000h,000h	; 72c5  .....>~.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,00fh,01fh,03fh,07fh	; 72d5  ..............?.
	defb 0ffh,07fh,03fh,01fh,01fh,03fh,07fh,0ffh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; 72e5  ..?..?..........
	defb 0feh,0fch,0f8h,0f0h,0f0h,0f8h,0fch,0feh,000h,000h,000h,000h,000h,000h,000h,000h	; 72f5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7305  ................
	defb 000h,000h,002h,006h,00eh,01eh,03eh,07eh,002h,001h,00dh,006h,012h,000h,000h,000h	; 7315  ......>~........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,018h,038h,078h,0f8h,000h,000h,000h	; 7325  ..........8x....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h	; 7335  ................
	defb 003h,007h,00fh,01fh,03fh,07fh,0ffh,07fh,03fh,01fh,03fh,07fh,0ffh,078h,0f8h,0f8h	; 7345  ....?...?.?..x..
	defb 0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f0h,0e0h,0c0h,0e0h,0f0h,0f8h,000h,000h,000h	; 7355  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7365  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,018h,038h,001h,001h,00bh	; 7375  ............8...
	defb 004h,00eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,030h	; 7385  ...............0
	defb 070h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7395  p...............
	defb 000h,000h,000h,000h,000h,001h,003h,007h,00fh,01fh,03fh,07fh,0ffh,07fh,03fh,03fh	; 73a5  ..........?...??
	defb 07fh,0ffh,020h,060h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0c0h,080h,080h	; 73b5  .. `............
	defb 0c0h,0e0h,001h,001h,009h,004h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73c5  ................
	defb 000h,000h,000h,000h,020h,060h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73d5  .... `..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,003h,007h,00fh,01fh	; 73e5  ................
	defb 03fh,07fh,0ffh,07fh,03eh,07fh,0ffh,000h,000h,000h,080h,080h,080h,080h,080h,080h	; 73f5  ?...>...........
	defb 080h,080h,080h,000h,000h,000h,080h,001h,001h,007h,002h,008h,000h,000h,000h,000h	; 7405  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,060h,0e0h,000h,000h,000h,000h	; 7415  ......... `.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7425  ................
	defb 000h,000h,002h,006h,00eh,01eh,03eh,07eh,0feh,07ch,07ch,0feh,000h,000h,000h,000h	; 7435  ......>~.||.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,005h,002h	; 7445  ................
	defb 006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,060h	; 7455  .............. `
	defb 0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7465  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,018h,038h,078h,0f8h,070h	; 7475  ............8x.p
	defb 0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7485  ................
	defb 000h	; 7495

; ----------------------------------------------------------------------
; DATOS bolas: Catorce tamanos de la bola, de mas lejos (0) a mas cerca (13),
;   un sprite cada uno
;   0x7496..0x7656  (448 bytes)
DATA_bolas:
	defb 000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7496  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 74a6  ................
	defb 000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 74b6  ................
	defb 000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 74c6  ................
	defb 000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; 74d6  ................
	defb 000h,000h,000h,000h,000h,000h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; 74e6  ................
	defb 000h,000h,000h,000h,000h,000h,001h,001h,001h,000h,000h,000h,000h,000h,000h,000h	; 74f6  ................
	defb 000h,000h,000h,000h,000h,000h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h	; 7506  ................
	defb 000h,000h,000h,000h,000h,000h,001h,003h,001h,000h,000h,000h,000h,000h,000h,000h	; 7516  ................
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h	; 7526  ................
	defb 000h,000h,000h,000h,000h,000h,001h,003h,003h,001h,000h,000h,000h,000h,000h,000h	; 7536  ................
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h,0c0h,080h,000h,000h,000h,000h,000h,000h	; 7546  ................
	defb 000h,000h,000h,000h,000h,001h,003h,007h,007h,003h,001h,000h,000h,000h,000h,000h	; 7556  ................
	defb 000h,000h,000h,000h,000h,080h,0c0h,0e0h,0e0h,0c0h,080h,000h,000h,000h,000h,000h	; 7566  ................
	defb 000h,000h,000h,000h,001h,003h,007h,007h,007h,007h,003h,001h,000h,000h,000h,000h	; 7576  ................
	defb 000h,000h,000h,000h,080h,0c0h,0e0h,0e0h,0e0h,0e0h,0c0h,080h,000h,000h,000h,000h	; 7586  ................
	defb 000h,000h,000h,001h,007h,007h,00fh,00fh,00fh,00fh,007h,007h,001h,000h,000h,000h	; 7596  ................
	defb 000h,000h,000h,080h,0e0h,0e0h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,080h,000h,000h,000h	; 75a6  ................
	defb 000h,000h,000h,003h,007h,007h,00fh,00fh,00fh,00fh,007h,007h,003h,000h,000h,000h	; 75b6  ................
	defb 000h,000h,000h,0c0h,0e0h,0e0h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0c0h,000h,000h,000h	; 75c6  ................
	defb 000h,000h,003h,00fh,00fh,01fh,01fh,01fh,01fh,01fh,01fh,00fh,00fh,003h,000h,000h	; 75d6  ................
	defb 000h,000h,0c0h,0f0h,0f0h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f0h,0f0h,0c0h,000h,000h	; 75e6  ................
	defb 000h,003h,007h,00fh,01fh,01fh,03fh,03fh,03fh,03fh,01fh,01fh,00fh,007h,003h,000h	; 75f6  ......????......
	defb 000h,0c0h,0e0h,0f0h,0f8h,0f8h,0fch,0fch,0fch,0fch,0f8h,0f8h,0f0h,0e0h,0c0h,000h	; 7606  ................
	defb 000h,007h,00fh,01fh,01fh,03fh,03fh,03fh,03fh,03fh,03fh,01fh,01fh,00fh,007h,000h	; 7616  .....??????.....
	defb 000h,0e0h,0f0h,0f8h,0f8h,0fch,0fch,0fch,0fch,0fch,0fch,0f8h,0f8h,0f0h,0e0h,000h	; 7626  ................
	defb 003h,00fh,01fh,01fh,03fh,03fh,07fh,07fh,07fh,07fh,03fh,03fh,01fh,01fh,00fh,003h	; 7636  ....??....??....
	defb 0c0h,0f0h,0f8h,0f8h,0fch,0fch,0feh,0feh,0feh,0feh,0fch,0fch,0f8h,0f8h,0f0h,0c0h	; 7646  ................

; ----------------------------------------------------------------------
; DATOS distancia_a_fila: De distancia (1 a 8 casillas, en 1/256) a fila de la
;   vista, en cuartos de linea: 199 a una casilla, 0 a ocho
;   0x7656..0x7d56  (1792 bytes)
DATA_distancia_a_fila:
	defb 0c7h,0c6h,0c5h,0c4h,0c4h,0c3h,0c2h,0c1h,0c0h,0bfh,0beh,0beh,0bdh,0bch,0bbh,0bah,0bah,0b9h,0b8h,0b7h,0b7h,0b6h,0b5h,0b4h,0b4h,0b3h,0b2h,0b1h,0b1h,0b0h,0afh,0aeh	; 7656  ................................
	defb 0aeh,0adh,0ach,0ach,0abh,0aah,0aah,0a9h,0a8h,0a8h,0a7h,0a6h,0a6h,0a5h,0a4h,0a4h,0a3h,0a2h,0a2h,0a1h,0a1h,0a0h,09fh,09fh,09eh,09eh,09dh,09ch,09ch,09bh,09bh,09ah	; 7676  ................................
	defb 09ah,099h,098h,098h,097h,097h,096h,096h,095h,095h,094h,093h,093h,092h,092h,091h,091h,090h,090h,08fh,08fh,08eh,08eh,08dh,08dh,08ch,08ch,08bh,08bh,08ah,08ah,089h	; 7696  ................................
	defb 089h,089h,088h,088h,087h,087h,086h,086h,085h,085h,084h,084h,084h,083h,083h,082h,082h,081h,081h,081h,080h,080h,07fh,07fh,07eh,07eh,07eh,07dh,07dh,07ch,07ch,07ch	; 76b6  ........................~~~}}|||
	defb 07bh,07bh,07ah,07ah,07ah,079h,079h,078h,078h,078h,077h,077h,077h,076h,076h,075h,075h,075h,074h,074h,074h,073h,073h,073h,072h,072h,072h,071h,071h,071h,070h,070h	; 76d6  {{zzzyyxxxwwwvvuuutttsssrrrqqqpp
	defb 070h,06fh,06fh,06fh,06eh,06eh,06eh,06dh,06dh,06dh,06ch,06ch,06ch,06bh,06bh,06bh,06ah,06ah,06ah,069h,069h,069h,068h,068h,068h,068h,067h,067h,067h,066h,066h,066h	; 76f6  pooonnnmmmlllkkkjjjiiihhhhgggfff
	defb 066h,065h,065h,065h,064h,064h,064h,064h,063h,063h,063h,062h,062h,062h,062h,061h,061h,061h,061h,060h,060h,060h,05fh,05fh,05fh,05fh,05eh,05eh,05eh,05eh,05dh,05dh	; 7716  feeeddddcccbbbbaaaa```____^^^^]]
	defb 05dh,05dh,05ch,05ch,05ch,05ch,05bh,05bh,05bh,05bh,05ah,05ah,05ah,05ah,059h,059h,059h,059h,058h,058h,058h,058h,058h,057h,057h,057h,057h,056h,056h,056h,056h,056h	; 7736  ]]\\\\[[[[ZZZZYYYYXXXXXWWWWVVVVV
	defb 055h,055h,055h,055h,054h,054h,054h,054h,054h,053h,053h,053h,053h,052h,052h,052h,052h,052h,051h,051h,051h,051h,051h,050h,050h,050h,050h,050h,04fh,04fh,04fh,04fh	; 7756  UUUUTTTTTSSSSRRRRRQQQQQPPPPPOOOO
	defb 04fh,04eh,04eh,04eh,04eh,04eh,04dh,04dh,04dh,04dh,04dh,04ch,04ch,04ch,04ch,04ch,04ch,04bh,04bh,04bh,04bh,04bh,04ah,04ah,04ah,04ah,04ah,04ah,049h,049h,049h,049h	; 7776  ONNNNNMMMMMLLLLLLKKKKKJJJJJJIIII
	defb 049h,048h,048h,048h,048h,048h,048h,047h,047h,047h,047h,047h,047h,046h,046h,046h,046h,046h,046h,045h,045h,045h,045h,045h,045h,044h,044h,044h,044h,044h,044h,043h	; 7796  IHHHHHHGGGGGGFFFFFFEEEEEEDDDDDDC
	defb 043h,043h,043h,043h,043h,043h,042h,042h,042h,042h,042h,042h,041h,041h,041h,041h,041h,041h,041h,040h,040h,040h,040h,040h,040h,040h,03fh,03fh,03fh,03fh,03fh,03fh	; 77b6  CCCCCCBBBBBBAAAAAAA@@@@@@@??????
	defb 03fh,03eh,03eh,03eh,03eh,03eh,03eh,03eh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03ch,03ch,03ch,03ch,03ch,03ch,03ch,03ch,03bh,03bh,03bh,03bh,03bh,03bh,03bh,03ah,03ah	; 77d6  ?>>>>>>>=======<<<<<<<<;;;;;;;::
	defb 03ah,03ah,03ah,03ah,03ah,03ah,039h,039h,039h,039h,039h,039h,039h,039h,038h,038h,038h,038h,038h,038h,038h,038h,037h,037h,037h,037h,037h,037h,037h,037h,037h,036h	; 77f6  ::::::99999999888888887777777776
	defb 036h,036h,036h,036h,036h,036h,036h,035h,035h,035h,035h,035h,035h,035h,035h,035h,034h,034h,034h,034h,034h,034h,034h,034h,034h,033h,033h,033h,033h,033h,033h,033h	; 7816  66666665555555554444444443333333
	defb 033h,033h,032h,032h,032h,032h,032h,032h,032h,032h,032h,032h,031h,031h,031h,031h,031h,031h,031h,031h,031h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,02fh	; 7836  3322222222221111111110000000000/
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02dh,02ch	; 7856  //////////..........-----------,
	defb 02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02bh,02bh,02bh,02bh,02bh,02bh,02bh,02bh,02bh,02bh,02bh,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	; 7876  ,,,,,,,,,,+++++++++++***********
	defb 02ah,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,029h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,027h,027h,027h,027h,027h,027h	; 7896  *))))))))))))(((((((((((((''''''
	defb 027h,027h,027h,027h,027h,027h,026h,026h,026h,026h,026h,026h,026h,026h,026h,026h,026h,026h,026h,026h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h	; 78b6  ''''''&&&&&&&&&&&&&&%%%%%%%%%%%%
	defb 025h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,023h,022h,022h	; 78d6  %$$$$$$$$$$$$$$###############""
	defb 022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,020h,020h,020h,020h	; 78f6  """""""""""""!!!!!!!!!!!!!!!    
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01eh,01eh,01eh	; 7916              ....................
	defb 01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,01ch	; 7936  ................................
	defb 01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01ch,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh	; 7956  ................................
	defb 01bh,01bh,01bh,01bh,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,019h,019h,019h,019h,019h,019h,019h,019h	; 7976  ................................
	defb 019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,019h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h	; 7996  ................................
	defb 018h,018h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,016h,016h,016h,016h,016h,016h,016h,016h	; 79b6  ................................
	defb 016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h	; 79d6  ................................
	defb 015h,015h,015h,015h,015h,015h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,013h	; 79f6  ................................
	defb 013h,013h,013h,013h,013h,013h,013h,013h,013h,013h,013h,013h,013h,013h,013h,013h,013h,013h,013h,013h,013h,013h,013h,013h,013h,012h,012h,012h,012h,012h,012h,012h	; 7a16  ................................
	defb 012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,012h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; 7a36  ................................
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; 7a56  ................................
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 7a76  ................................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh	; 7a96  ................................
	defb 00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh	; 7ab6  ................................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch	; 7ad6  ................................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh	; 7af6  ................................
	defb 00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 7b16  ................................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 7b36  ................................
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h	; 7b56  ................................
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; 7b76  ................................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 7b96  ................................
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 7bb6  ................................
	defb 007h,007h,007h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 7bd6  ................................
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 7bf6  ................................
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 7c16  ................................
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 7c36  ................................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 7c56  ................................
	defb 003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h	; 7c76  ................................
	defb 003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,002h,002h,002h,002h,002h	; 7c96  ................................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 7cb6  ................................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,001h,001h,001h,001h,001h,001h	; 7cd6  ................................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 7cf6  ................................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,000h,000h,000h	; 7d16  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d36  ................................

; ----------------------------------------------------------------------
; DATOS arranques_de_las_tiras: Para cada una de las 20 bandas, 17 arranques
;   en puntos (lejos de la pared, junto a ella...) y otros 17 un poco mas
;   largos que nadie lee
;   0x7d56..0x82a6  (1360 bytes)
DATA_arranques_de_las_tiras:
	defw 00000h,00010h,00020h,00030h,00040h,00050h,00060h,00070h,00080h,000d0h,000e0h,000f0h,00100h,00110h,00120h,00130h,00140h	; 7d56
	defw 00000h,00012h,00026h,00038h,0004ch,0005eh,00072h,00084h,00098h,000d2h,000e4h,000f8h,0010ah,0011eh,00130h,00144h,00156h	; 7d78
	defw 00000h,00016h,0002ch,00042h,00058h,0006eh,00084h,0009ah,000b0h,000c6h,000dch,000f2h,00108h,0011eh,00134h,0014ah,00160h	; 7d9a
	defw 00000h,00018h,00032h,0004ah,00064h,0007ch,00096h,000aeh,000c8h,000e2h,000fah,00114h,0012ch,00146h,0015eh,00178h,00190h	; 7dbc
	defw 00000h,0001ch,00038h,00054h,00070h,0008ch,000a8h,000c4h,000e0h,000c4h,000e0h,000fch,00118h,00134h,00150h,0016ch,00188h	; 7dde
	defw 00000h,0001eh,0003eh,0005ch,0007ch,0009ah,000bah,000d8h,000f8h,000dah,000f8h,00118h,00136h,00156h,00174h,00194h,001b2h	; 7e00
	defw 00000h,00022h,00044h,00066h,00088h,000aah,000cch,000eeh,00110h,000aah,000cch,000eeh,00110h,00132h,00154h,00176h,00198h	; 7e22
	defw 00000h,00024h,0004ah,0006eh,00094h,000b8h,000deh,00102h,000deh,00102h,000deh,00104h,00128h,0014eh,00172h,00198h,001bch	; 7e44
	defw 00000h,00028h,00050h,00078h,000a0h,000c8h,000f0h,00118h,000f0h,00118h,000f0h,00118h,00140h,00168h,00190h,001b8h,001e0h	; 7e66
	defw 00000h,0002ah,00056h,00080h,000ach,000d6h,00102h,000d6h,00102h,000d6h,00102h,000d8h,00102h,0012eh,00158h,00184h,001aeh	; 7e88
	defw 00000h,0002eh,0005ch,0008ah,000b8h,000e6h,00114h,000e6h,00114h,000e6h,00114h,000e6h,00114h,00142h,00170h,0019eh,001cch	; 7eaa
	defw 00000h,00030h,00062h,00092h,000c4h,000f4h,00126h,000f4h,00126h,000f4h,00126h,000f6h,00126h,00158h,00188h,001bah,001eah	; 7ecc
	defw 00000h,00034h,00068h,0009ch,000d0h,00104h,000d0h,00104h,000d0h,00104h,000d0h,00104h,00138h,0016ch,001a0h,001d4h,00208h	; 7eee
	defw 00000h,00036h,0006eh,000a4h,000dch,00112h,000dch,00112h,000dch,00112h,000dch,00112h,0014ah,00182h,001b8h,001f0h,00226h	; 7f10
	defw 00000h,0003ah,00074h,000aeh,000e8h,00122h,000e8h,00122h,000e8h,00122h,000e8h,00122h,0015ch,00196h,001d0h,0020ah,00244h	; 7f32
	defw 00000h,0003ch,0007ah,000b6h,000f4h,00130h,000f4h,00130h,000f4h,00130h,000f4h,00130h,0016eh,001ach,001e8h,00226h,00262h	; 7f54
	defw 00000h,00040h,00080h,000c0h,00100h,00140h,00100h,00140h,00100h,00140h,00100h,00140h,00100h,00140h,00180h,001c0h,00200h	; 7f76
	defw 00000h,00042h,00086h,000c8h,0010ch,000c8h,0010ch,000c8h,0010ch,000c8h,0010ch,000c8h,0010ch,00150h,00192h,001d6h,00218h	; 7f98
	defw 00000h,00046h,0008ch,000d2h,00118h,000d2h,00118h,000d2h,00118h,000d2h,00118h,000d2h,00118h,0015eh,001a4h,001eah,00230h	; 7fba
	defw 00000h,00048h,00092h,000dah,00124h,000dah,00124h,000dah,00124h,000dah,00124h,000dah,00124h,0016eh,001b6h,00200h,00248h	; 7fdc
	defw 00000h,0004ch,00098h,000e4h,00130h,000e4h,00130h,000e4h,00130h,000e4h,00130h,000e4h,00130h,0017ch,001c8h,00214h,00260h	; 7ffe
	defw 00000h,0004eh,0009eh,000ech,0013ch,000ech,0013ch,000ech,0013ch,000ech,0013ch,000ech,0013ch,0018ch,001dah,0022ah,00278h	; 8020
	defw 00000h,00052h,000a4h,000f6h,00148h,000f6h,00148h,000f6h,00148h,000f6h,00148h,000f6h,00148h,0019ah,001ech,0023eh,00290h	; 8042
	defw 00000h,00054h,000aah,000feh,00154h,000feh,00154h,000feh,00154h,000feh,00154h,000feh,00154h,001aah,001feh,00254h,002a8h	; 8064
	defw 00000h,00058h,000b0h,00108h,000b0h,00108h,000b0h,00108h,000b0h,00108h,000b0h,00108h,000b0h,00108h,00210h,00268h,002c0h	; 8086
	defw 00000h,0005ah,000b6h,00110h,000b6h,00110h,000b6h,00110h,000b6h,00110h,000b6h,00110h,000b6h,00110h,00222h,0027eh,002d8h	; 80a8
	defw 00000h,0005eh,000bch,0011ah,000bch,0011ah,000bch,0011ah,000bch,0011ah,000bch,0011ah,000bch,0011ah,00234h,00292h,002f0h	; 80ca
	defw 00000h,00060h,000c2h,00122h,000c2h,00122h,000c2h,00122h,000c2h,00122h,000c2h,00122h,000c2h,00122h,00246h,002a8h,00308h	; 80ec
	defw 00000h,00064h,000c8h,0012ch,000c8h,0012ch,000c8h,0012ch,000c8h,0012ch,000c8h,0012ch,000c8h,0012ch,00258h,002bch,00320h	; 810e
	defw 00000h,00066h,000ceh,00134h,000ceh,00134h,000ceh,00134h,000ceh,00134h,000ceh,00134h,000ceh,00134h,0026ah,002d2h,00338h	; 8130
	defw 00000h,0006ah,000d4h,0013eh,000d4h,0013eh,000d4h,0013eh,000d4h,0013eh,000d4h,0013eh,000d4h,0013eh,0027ch,002e6h,00350h	; 8152
	defw 00000h,0006ch,000dah,00146h,000dah,00146h,000dah,00146h,000dah,00146h,000dah,00146h,000dah,00146h,001b4h,00222h,0028eh	; 8174
	defw 00000h,00070h,000e0h,00150h,000e0h,00150h,000e0h,00150h,000e0h,00150h,000e0h,00150h,000e0h,00150h,001c0h,00230h,002a0h	; 8196
	defw 00000h,00072h,000e6h,00158h,000e6h,00158h,000e6h,00158h,000e6h,00158h,000e6h,00158h,000e6h,00158h,001cch,00240h,002b2h	; 81b8
	defw 00000h,00076h,000ech,00162h,000ech,00162h,000ech,00162h,000ech,00162h,000ech,00162h,000ech,00162h,001d8h,0024eh,002c4h	; 81da
	defw 00000h,00078h,000f2h,0016ah,000f2h,0016ah,000f2h,0016ah,000f2h,0016ah,000f2h,0016ah,000f2h,0016ah,001e4h,0025eh,002d6h	; 81fc
	defw 00000h,0007ch,000f8h,00174h,000f8h,00174h,000f8h,00174h,000f8h,00174h,000f8h,00174h,000f8h,00174h,001f0h,0026ch,002e8h	; 821e
	defw 00000h,0007eh,000feh,0017ch,000feh,0017ch,000feh,0017ch,000feh,0017ch,000feh,0017ch,000feh,0017ch,001fch,0027ch,002fah	; 8240
	defw 00000h,00082h,00104h,00082h,00104h,00082h,00104h,00082h,00104h,00082h,00104h,00082h,00104h,00082h,00104h,0028ah,0030ch	; 8262
	defw 00000h,00084h,0010ah,00084h,0010ah,00084h,0010ah,00084h,0010ah,00084h,0010ah,00084h,0010ah,00084h,0010ah,0029ah,0031eh	; 8284

; ----------------------------------------------------------------------
; DATOS tiras_del_suelo: El suelo ya dibujado: 20 bandas y, de cada una,
;   cuatro copias corridas dos puntos cada vez
;   0x82a6..0xbb9a  (14580 bytes)
DATA_tiras_del_suelo:
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,0ffh,0feh,000h,001h,0ffh,0feh,000h,001h,0ffh,0feh,000h,001h,0ffh,0feh,000h,001h	; 82a6  UUUUUUUUUUUUUUUU................
	defb 0ffh,0feh,000h,001h,0ffh,0feh,000h,001h,0ffh,0feh,000h,001h,0ffh,0feh,000h,001h,0ffh,0feh,000h,001h,0ffh,0feh,000h,001h,055h,055h,055h,055h,055h,055h,055h,055h	; 82c6  ........................UUUUUUUU
	defb 055h,055h,055h,055h,055h,055h,055h,057h,0ffh,0f8h,000h,007h,0ffh,0f8h,000h,007h,0ffh,0f8h,000h,007h,0ffh,0f8h,000h,007h,0ffh,0f8h,000h,007h,0ffh,0f8h,000h,007h	; 82e6  UUUUUUUW........................
	defb 0ffh,0f8h,000h,007h,0ffh,0f8h,000h,007h,0ffh,0f8h,000h,007h,0ffh,0f8h,000h,005h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,05fh	; 8306  ................UUUUUUUUUUUUUUU_
	defb 0ffh,0e0h,000h,01fh,0ffh,0e0h,000h,01fh,0ffh,0e0h,000h,01fh,0ffh,0e0h,000h,01fh,0ffh,0e0h,000h,01fh,0ffh,0e0h,000h,01fh,0ffh,0e0h,000h,01fh,0ffh,0e0h,000h,01fh	; 8326  ................................
	defb 0ffh,0e0h,000h,01fh,0ffh,0e0h,000h,015h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,07fh,0ffh,080h,000h,07fh,0ffh,080h,000h,07fh	; 8346  ........UUUUUUUUUUUUUUU.........
	defb 0ffh,080h,000h,07fh,0ffh,080h,000h,07fh,0ffh,080h,000h,07fh,0ffh,080h,000h,07fh,0ffh,080h,000h,07fh,0ffh,080h,000h,07fh,0ffh,080h,000h,07fh,0ffh,080h,000h,02ah	; 8366  ...............................*
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh,0ffh,0ffh,0c0h,000h,007h,0ffh,0ffh,000h,000h,01fh,0ffh,0fch,000h,000h,07fh,0ffh	; 8386  ................................
	defb 0f0h,000h,001h,0ffh,0ffh,0c0h,000h,007h,0ffh,0ffh,000h,000h,01fh,0ffh,0fch,000h,000h,07fh,0ffh,0f0h,000h,001h,0ffh,0ffh,0c0h,000h,002h,0aah,0aah,0aah,0aah,0aah	; 83a6  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0afh,0ffh,0ffh,000h,000h,01fh,0ffh,0fch,000h,000h,07fh,0ffh,0f0h,000h,001h,0ffh,0ffh,0c0h,000h,007h,0ffh,0ffh	; 83c6  ................................
	defb 000h,000h,01fh,0ffh,0fch,000h,000h,07fh,0ffh,0f0h,000h,001h,0ffh,0ffh,0c0h,000h,007h,0ffh,0ffh,000h,000h,00ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 83e6  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0fch,000h,000h,07fh,0ffh,0f0h,000h,001h,0ffh,0ffh,0c0h,000h,007h,0ffh,0ffh,000h,000h,01fh,0ffh,0fch,000h,000h,07fh,0ffh,0f0h	; 8406  ................................
	defb 000h,001h,0ffh,0ffh,0c0h,000h,007h,0ffh,0ffh,000h,000h,01fh,0ffh,0fch,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 8426  ................*...............
	defb 0ffh,0ffh,0f0h,000h,001h,0ffh,0ffh,0c0h,000h,007h,0ffh,0ffh,000h,000h,01fh,0ffh,0fch,000h,000h,07fh,0ffh,0f0h,000h,001h,0ffh,0ffh,0c0h,000h,007h,0ffh,0ffh,000h	; 8446  ................................
	defb 000h,01fh,0ffh,0fch,000h,000h,07fh,0ffh,0f0h,000h,001h,054h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,0ffh,0ffh,0f8h,000h	; 8466  ...........TUUUUUUUUUUUUUUUU....
	defb 000h,01fh,0ffh,0ffh,080h,000h,001h,0ffh,0ffh,0f8h,000h,000h,01fh,0ffh,0ffh,080h,000h,001h,0ffh,0ffh,0f8h,000h,000h,01fh,0ffh,0ffh,080h,000h,001h,0ffh,0ffh,0f8h	; 8486  ................................
	defb 000h,000h,01fh,0ffh,0ffh,080h,000h,001h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,057h,0ffh,0ffh,0e0h,000h,000h,07fh,0ffh,0feh	; 84a6  ........UUUUUUUUUUUUUUUW........
	defb 000h,000h,007h,0ffh,0ffh,0e0h,000h,000h,07fh,0ffh,0feh,000h,000h,007h,0ffh,0ffh,0e0h,000h,000h,07fh,0ffh,0feh,000h,000h,007h,0ffh,0ffh,0e0h,000h,000h,07fh,0ffh	; 84c6  ................................
	defb 0feh,000h,000h,005h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,05fh,0ffh,0ffh,080h,000h,001h,0ffh,0ffh,0f8h,000h,000h,01fh,0ffh	; 84e6  ....UUUUUUUUUUUUUUU_............
	defb 0ffh,080h,000h,001h,0ffh,0ffh,0f8h,000h,000h,01fh,0ffh,0ffh,080h,000h,001h,0ffh,0ffh,0f8h,000h,000h,01fh,0ffh,0ffh,080h,000h,001h,0ffh,0ffh,0f8h,000h,000h,015h	; 8506  ................................
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,07fh,0ffh,0feh,000h,000h,007h,0ffh,0ffh,0e0h,000h,000h,07fh,0ffh,0feh,000h,000h,007h	; 8526  UUUUUUUUUUUUUUU.................
	defb 0ffh,0ffh,0e0h,000h,000h,07fh,0ffh,0feh,000h,000h,007h,0ffh,0ffh,0e0h,000h,000h,07fh,0ffh,0feh,000h,000h,007h,0ffh,0ffh,0e0h,000h,000h,02ah,0aah,0aah,0aah,0aah	; 8546  ...........................*....
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh,000h,000h,000h,07fh,0ffh,0ffh,0c0h,000h,000h,01fh,0ffh,0ffh,0f0h,000h,000h,007h,0ffh	; 8566  ................................
	defb 0ffh,0fch,000h,000h,001h,0ffh,0ffh,0ffh,000h,000h,000h,07fh,0ffh,0ffh,0c0h,000h,000h,01fh,0ffh,0ffh,0f0h,000h,000h,007h,0ffh,0ffh,0fch,000h,000h,000h,0aah,0aah	; 8586  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0afh,0ffh,0ffh,0fch,000h,000h,001h,0ffh,0ffh,0ffh,000h,000h,000h,07fh,0ffh,0ffh,0c0h,000h,000h	; 85a6  ................................
	defb 01fh,0ffh,0ffh,0f0h,000h,000h,007h,0ffh,0ffh,0fch,000h,000h,001h,0ffh,0ffh,0ffh,000h,000h,000h,07fh,0ffh,0ffh,0c0h,000h,000h,01fh,0ffh,0ffh,0f0h,000h,000h,002h	; 85c6  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0ffh,0f0h,000h,000h,007h,0ffh,0ffh,0fch,000h,000h,001h,0ffh,0ffh,0ffh,000h	; 85e6  ................................
	defb 000h,000h,07fh,0ffh,0ffh,0c0h,000h,000h,01fh,0ffh,0ffh,0f0h,000h,000h,007h,0ffh,0ffh,0fch,000h,000h,001h,0ffh,0ffh,0ffh,000h,000h,000h,07fh,0ffh,0ffh,0c0h,000h	; 8606  ................................
	defb 000h,00ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0c0h,000h,000h,01fh,0ffh,0ffh,0f0h,000h,000h,007h,0ffh,0ffh	; 8626  ................................
	defb 0fch,000h,000h,001h,0ffh,0ffh,0ffh,000h,000h,000h,07fh,0ffh,0ffh,0c0h,000h,000h,01fh,0ffh,0ffh,0f0h,000h,000h,007h,0ffh,0ffh,0fch,000h,000h,001h,0ffh,0ffh,0ffh	; 8646  ................................
	defb 000h,000h,000h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,0ffh,0ffh,0ffh,0e0h,000h,000h,001h,0ffh,0ffh,0ffh,0e0h,000h	; 8666  ...UUUUUUUUUUUUUUUUU............
	defb 000h,001h,0ffh,0ffh,0ffh,0e0h,000h,000h,001h,0ffh,0ffh,0ffh,0e0h,000h,000h,001h,0ffh,0ffh,0ffh,0e0h,000h,000h,001h,0ffh,0ffh,0ffh,0e0h,000h,000h,001h,0ffh,0ffh	; 8686  ................................
	defb 0ffh,0e0h,000h,000h,001h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,057h,0ffh,0ffh,0ffh,080h,000h,000h,007h,0ffh,0ffh,0ffh,080h	; 86a6  .....UUUUUUUUUUUUUUUW...........
	defb 000h,000h,007h,0ffh,0ffh,0ffh,080h,000h,000h,007h,0ffh,0ffh,0ffh,080h,000h,000h,007h,0ffh,0ffh,0ffh,080h,000h,000h,007h,0ffh,0ffh,0ffh,080h,000h,000h,007h,0ffh	; 86c6  ................................
	defb 0ffh,0ffh,080h,000h,000h,005h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,05fh,0ffh,0ffh,0feh,000h,000h,000h,01fh,0ffh,0ffh,0feh	; 86e6  ......UUUUUUUUUUUUUUU_..........
	defb 000h,000h,000h,01fh,0ffh,0ffh,0feh,000h,000h,000h,01fh,0ffh,0ffh,0feh,000h,000h,000h,01fh,0ffh,0ffh,0feh,000h,000h,000h,01fh,0ffh,0ffh,0feh,000h,000h,000h,01fh	; 8706  ................................
	defb 0ffh,0ffh,0feh,000h,000h,000h,015h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,07fh,0ffh,0ffh,0f8h,000h,000h,000h,07fh,0ffh,0ffh	; 8726  .......UUUUUUUUUUUUUUU..........
	defb 0f8h,000h,000h,000h,07fh,0ffh,0ffh,0f8h,000h,000h,000h,07fh,0ffh,0ffh,0f8h,000h,000h,000h,07fh,0ffh,0ffh,0f8h,000h,000h,000h,07fh,0ffh,0ffh,0f8h,000h,000h,000h	; 8746  ................................
	defb 07fh,0ffh,0ffh,0f8h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,007h	; 8766  .......*........................
	defb 0ffh,0ffh,0ffh,0f0h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,000h,000h,000h,001h,0ffh,0ffh,0ffh,0fch,000h,000h,000h,007h,0ffh	; 8786  ................................
	defb 0ffh,0ffh,0f0h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0afh,0ffh	; 87a6  ..............*.................
	defb 0ffh,0ffh,0f0h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,000h,000h,000h,001h,0ffh,0ffh,0ffh,0fch,000h,000h,000h,007h,0ffh,0ffh	; 87c6  ................................
	defb 0ffh,0f0h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 87e6  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,000h,000h,000h,001h,0ffh,0ffh,0ffh,0fch,000h,000h,000h,007h,0ffh,0ffh,0ffh	; 8806  ................................
	defb 0f0h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,000h,000h,000h,001h,0ffh,0ffh,0ffh,0fch,000h,000h,000h,002h,0aah,0aah,0aah,0aah	; 8826  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,001h,0ffh,0ffh,0ffh,0fch,000h,000h,000h,007h,0ffh,0ffh,0ffh,0f0h	; 8846  ................................
	defb 000h,000h,000h,01fh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,000h,000h,000h,001h,0ffh,0ffh,0ffh,0fch,000h,000h,000h,007h,0ffh,0ffh,0ffh,0f0h,000h	; 8866  ................................
	defb 000h,000h,015h,04ah,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,01fh,0ffh,0ffh,0ffh	; 8886  ...JUUUUUUUUUUUUUUUU............
	defb 0f8h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,01fh,0ffh	; 88a6  ................................
	defb 0ffh,0ffh,0f8h,000h,000h,000h,001h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,057h,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,07fh	; 88c6  .......UUUUUUUUUUUUUUUW.........
	defb 0ffh,0ffh,0ffh,0e0h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0feh,000h,000h,000h	; 88e6  ................................
	defb 000h,07fh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,005h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,05fh,0ffh,0ffh,0ffh,0f8h,000h,000h	; 8906  ..........UUUUUUUUUUUUUUU_......
	defb 000h,001h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0f8h	; 8926  ................................
	defb 000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,015h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,07fh,0ffh,0ffh,0ffh	; 8946  .............UUUUUUUUUUUUUUU....
	defb 0e0h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,07fh,0ffh	; 8966  ................................
	defb 0ffh,0ffh,0e0h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh	; 8986  ...............*................
	defb 0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh	; 89a6  ................................
	defb 0c0h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,00ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 89c6  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0afh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0fch,000h	; 89e6  ................................
	defb 000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,02ah	; 8a06  ...............................*
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h	; 8a26  ................................
	defb 000h,001h,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,007h,0ffh,0ffh	; 8a46  ................................
	defb 0ffh,0ffh,0c0h,000h,000h,000h,000h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h	; 8a66  ................................
	defb 01fh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh	; 8a86  ................................
	defb 0fch,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,005h,052h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; 8aa6  ...............RUUUUUUUUUUUUUUUU
	defb 0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,001h,0ffh,0ffh	; 8ac6  ................................
	defb 0ffh,0ffh,0feh,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,001h,055h,055h,055h,055h	; 8ae6  ............................UUUU
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,057h,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,007h	; 8b06  UUUUUUUUUUUW....................
	defb 0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,007h,0ffh,0ffh	; 8b26  ................................
	defb 0ffh,0ffh,0f8h,000h,000h,000h,000h,005h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,05fh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h	; 8b46  ........UUUUUUUUUUUUUUU_........
	defb 000h,01fh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,01fh	; 8b66  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,015h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; 8b86  ....................UUUUUUUUUUUU
	defb 055h,055h,055h,07fh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h	; 8ba6  UUU.............................
	defb 000h,07fh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,02ah	; 8bc6  ...............................*
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh	; 8be6  ................................
	defb 000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c06  ................................
	defb 0c0h,000h,000h,000h,000h,002h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	; 8c26  ................................
	defb 01fh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h	; 8c46  ................................
	defb 007h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,00ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0ffh,0ffh,0ffh	; 8c66  ................................
	defb 0fch,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh	; 8c86  ................................
	defb 0ffh,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 8ca6  .................*..............
	defb 0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 8cc6  ................................
	defb 000h,01fh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,001h,054h,055h,055h,055h,055h,055h,055h,055h,055h	; 8ce6  .......................TUUUUUUUU
	defb 055h,055h,055h,055h,055h,055h,055h,055h,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,001h,0ffh	; 8d06  UUUUUUUU........................
	defb 0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h	; 8d26  ................................
	defb 000h,015h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,057h,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh	; 8d46  ..UUUUUUUUUUUUUUUW..............
	defb 0ffh,0ffh,0feh,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,007h	; 8d66  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,05fh,0ffh,0ffh,0ffh,0ffh	; 8d86  ...........UUUUUUUUUUUUUUUU_....
	defb 0ffh,080h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,001h,0ffh,0ffh	; 8da6  ................................
	defb 0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,001h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; 8dc6  .....................UUUUUUUUUUU
	defb 055h,055h,055h,055h,055h,07fh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh	; 8de6  UUUUU...........................
	defb 0ffh,0feh,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,002h,0adh	; 8e06  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh	; 8e26  ................................
	defb 0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h	; 8e46  ................................
	defb 001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0afh,0ffh,0ffh	; 8e66  .............*..................
	defb 0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h	; 8e86  ................................
	defb 000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,0aah,0aah,0aah,0aah,0aah	; 8ea6  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h	; 8ec6  ................................
	defb 000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh	; 8ee6  ................................
	defb 0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,002h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h	; 8f06  ................................
	defb 000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,001h,0ffh,0ffh	; 8f26  ................................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,015h,04ah,055h,055h,055h,055h,055h,055h,055h,055h	; 8f46  .......................JUUUUUUUU
	defb 055h,055h,055h,055h,055h,055h,055h,055h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h	; 8f66  UUUUUUUU........................
	defb 000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh	; 8f86  ................................
	defb 0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,001h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,057h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h	; 8fa6  .........UUUUUUUUUUUUUUUW.......
	defb 000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,007h	; 8fc6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,005h,055h,055h,055h,055h,055h,055h	; 8fe6  ..........................UUUUUU
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h	; 9006  UUUUUUUUU_......................
	defb 000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh	; 9026  ................................
	defb 0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,015h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9046  ...........UUUUUUUUUUUUUUU......
	defb 0f8h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h	; 9066  ................................
	defb 000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah	; 9086  ...........................*....
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90a6  ................................
	defb 0f0h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; 90c6  ................................
	defb 000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,002h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 90e6  ................................
	defb 0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh	; 9106  ................................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h	; 9126  ................................
	defb 000h,000h,000h,000h,000h,00ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h	; 9146  ................................
	defb 000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,007h,0ffh	; 9166  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah	; 9186  ..........................*.....
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h	; 91a6  ................................
	defb 000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h	; 91c6  ................................
	defb 000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,001h,054h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; 91e6  ...............TUUUUUUUUUUUUUUUU
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh	; 9206  ................................
	defb 0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9226  ................................
	defb 0ffh,080h,000h,000h,000h,000h,000h,000h,015h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,057h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 9246  .........UUUUUUUUUUUUUUUW.......
	defb 000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h	; 9266  ................................
	defb 000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h	; 9286  ................................
	defb 000h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,001h	; 92a6  .UUUUUUUUUUUUUUUU_..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh	; 92c6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,001h,055h,055h,055h,055h,055h,055h	; 92e6  ..........................UUUUUU
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 9306  UUUUUUUUUU......................
	defb 000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h	; 9326  ................................
	defb 000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,002h,0adh,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 9346  ................................
	defb 0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h	; 9366  ................................
	defb 000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h	; 9386  ................................
	defb 001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 93a6  ................*...............
	defb 0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,07fh	; 93c6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh	; 93e6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0ffh	; 9406  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh	; 9426  ................................
	defb 0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9446  ................................
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,002h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9466  ................................
	defb 0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9486  ................................
	defb 0c0h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h	; 94a6  ................................
	defb 000h,000h,000h,000h,000h,000h,015h,04ah,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 94c6  .......JUUUUUUUUUUUUUUUU........
	defb 000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 94e6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,001h,055h,055h,055h,055h,055h,055h,055h,055h	; 9506  ........................UUUUUUUU
	defb 055h,055h,055h,055h,055h,055h,055h,057h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h	; 9526  UUUUUUUW........................
	defb 000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h	; 9546  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,005h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h	; 9566  ........UUUUUUUUUUUUUUU_........
	defb 000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h	; 9586  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,015h,055h,055h,055h,055h,055h,055h,055h,055h	; 95a6  ........................UUUUUUUU
	defb 055h,055h,055h,055h,055h,055h,055h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h	; 95c6  UUUUUUU.........................
	defb 000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h	; 95e6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9606  .......*........................
	defb 0c0h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9626  ................................
	defb 0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,0aah,0aah,0aah,0aah,0aah	; 9646  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh	; 9666  ................................
	defb 0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh	; 9686  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,002h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0ffh	; 96a6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh	; 96c6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 96e6  ................................
	defb 00ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h	; 9706  ................................
	defb 001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; 9726  ................................
	defb 000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; 9746  ...................UUUUUUUUUUUUU
	defb 055h,055h,055h,055h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h	; 9766  UUUU............................
	defb 000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9786  ................................
	defb 0ffh,080h,000h,000h,000h,000h,000h,000h,000h,001h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,057h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97a6  ..........UUUUUUUUUUUUUUUW......
	defb 0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh	; 97c6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,005h	; 97e6  ................................
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h	; 9806  UUUUUUUUUUUUUUU_................
	defb 001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h	; 9826  ................................
	defb 000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,015h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; 9846  ......................UUUUUUUUUU
	defb 055h,055h,055h,055h,055h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h	; 9866  UUUUU...........................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9886  ................................
	defb 0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh,0ffh	; 98a6  ...........*....................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; 98c6  ................................
	defb 01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h	; 98e6  ................................
	defb 000h,000h,000h,000h,000h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h	; 9906  ................................
	defb 000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9926  ................................
	defb 0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,002h,0aah,0aah	; 9946  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,007h	; 9966  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	; 9986  ................................
	defb 000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 99a6  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99c6  ................................
	defb 0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh	; 99e6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; 9a06  ...............UUUUUUUUUUUUUUUUU
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h	; 9a26  ................................
	defb 000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a46  ................................
	defb 0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,001h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,057h,0ffh,0ffh,0ffh,0ffh	; 9a66  ............UUUUUUUUUUUUUUUW....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h	; 9a86  ................................
	defb 000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h	; 9aa6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,005h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ac6  ........UUUUUUUUUUUUUUU_........
	defb 0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh	; 9ae6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h	; 9b06  ................................
	defb 000h,000h,000h,015h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h	; 9b26  ....UUUUUUUUUUUUUUU.............
	defb 000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b46  ................................
	defb 0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah	; 9b66  ...............................*
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h	; 9b86  ................................
	defb 000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ba6  ................................
	defb 0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0aah	; 9bc6  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h	; 9be6  ................................
	defb 000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c06  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,0aah,0aah	; 9c26  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c46  ................................
	defb 000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h	; 9c66  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,0aah,0aah,0aah	; 9c86  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h	; 9ca6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h	; 9cc6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,055h,055h,055h,055h,055h	; 9ce6  ...........................UUUUU
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d06  UUUUUUUUUUUU....................
	defb 01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h	; 9d26  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,055h,055h	; 9d46  ..............................UU
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,057h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h	; 9d66  UUUUUUUUUUUUUW..................
	defb 000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d86  ................................
	defb 0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h	; 9da6  ................................
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h	; 9dc6  UUUUUUUUUUUUUUU_................
	defb 000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9de6  ................................
	defb 0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e06  ................................
	defb 000h,015h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h	; 9e26  ..UUUUUUUUUUUUUUU...............
	defb 000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e46  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h	; 9e66  ................................
	defb 000h,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h	; 9e86  ...*............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh	; 9ea6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h	; 9ec6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ee6  ................................
	defb 0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h	; 9f06  ................................
	defb 000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f26  ................................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0ffh	; 9f46  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h	; 9f66  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh	; 9f86  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 9fa6  ................................
	defb 0aah,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fc6  ................................
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; 9fe6  ................................
	defb 000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; a006  .......................UUUUUUUUU
	defb 055h,055h,055h,055h,055h,055h,055h,055h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh	; a026  UUUUUUUU........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h	; a046  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h	; a066  ................................
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,057h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h	; a086  UUUUUUUUUUUUUUUW................
	defb 000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh	; a0a6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h	; a0c6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,005h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0e6  ........UUUUUUUUUUUUUUU_........
	defb 0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h	; a106  ................................
	defb 000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a126  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,015h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,07fh	; a146  ................UUUUUUUUUUUUUUU.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a166  ................................
	defb 080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a186  ................................
	defb 000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; a1a6  .......................*........
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh	; a1c6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1e6  ................................
	defb 0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h	; a206  ................................
	defb 000h,000h,000h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; a226  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a246  ................................
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a266  ................................
	defb 0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0ffh	; a286  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h	; a2a6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a2c6  ................................
	defb 000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; a2e6  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh	; a306  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a326  ................................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h	; a346  ................................
	defb 000h,000h,000h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h	; a366  ...UUUUUUUUUUUUUUUUU............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h	; a386  ................................
	defb 000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3a6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; a3c6  ..................UUUUUUUUUUUUUU
	defb 055h,057h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3e6  UW..............................
	defb 0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h	; a406  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h	; a426  ................................
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h	; a446  UUUUUUUUUUUUUUU_................
	defb 000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh	; a466  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a486  ................................
	defb 0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,015h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,07fh,0ffh,0ffh	; a4a6  ..............UUUUUUUUUUUUUUU...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4c6  ................................
	defb 0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h	; a4e6  ................................
	defb 000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah	; a506  ...........................*....
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; a526  ................................
	defb 000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh	; a546  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a566  ................................
	defb 0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0afh,0ffh,0ffh,0ffh	; a586  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5a6  ................................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h	; a5c6  ................................
	defb 000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,0aah,0aah	; a5e6  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h	; a606  ................................
	defb 000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh	; a626  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a646  ................................
	defb 0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0ffh,0ffh	; a666  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a686  ................................
	defb 0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h	; a6a6  ................................
	defb 000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,055h	; a6c6  ...............................U
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h	; a6e6  UUUUUUUUUUUUUUUU................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a706  ................................
	defb 000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh	; a726  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; a746  ....................UUUUUUUUUUUU
	defb 055h,055h,055h,057h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh	; a766  UUUW............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a786  ................................
	defb 0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h	; a7a6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,005h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7c6  ........UUUUUUUUUUUUUUU_........
	defb 0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h	; a7e6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a806  ................................
	defb 000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,015h,055h,055h,055h,055h	; a826  ............................UUUU
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h	; a846  UUUUUUUUUUU.....................
	defb 000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh	; a866  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a886  ................................
	defb 0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh	; a8a6  ...............*................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8c6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8e6  ................................
	defb 0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; a906  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a926  ................................
	defb 0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h	; a946  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a966  ................................
	defb 000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,0aah,0aah	; a986  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h	; a9a6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9c6  ................................
	defb 001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh	; a9e6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; aa06  ................................
	defb 0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh	; aa26  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa46  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h	; aa66  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,0ffh,0ffh,0ffh,0ffh	; aa86  ...........UUUUUUUUUUUUUUUUU....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaa6  ................................
	defb 0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h	; aac6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h	; aae6  ................................
	defb 000h,000h,000h,000h,000h,001h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,057h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab06  ......UUUUUUUUUUUUUUUW..........
	defb 0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h	; ab26  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h	; ab46  ................................
	defb 000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h	; ab66  ................................
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h	; ab86  UUUUUUUUUUUUUUU_................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h	; aba6  ................................
	defb 000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh	; abc6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,015h,055h,055h,055h,055h,055h,055h	; abe6  ..........................UUUUUU
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac06  UUUUUUUUU.......................
	defb 000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh	; ac26  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac46  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; ac66  ...................*............
	defb 0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh	; ac86  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh	; aca6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; acc6  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ace6  ................................
	defb 001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh	; ad06  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; ad26  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad46  ................................
	defb 000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh	; ad66  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah,0aah	; ad86  .........................*......
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ada6  ................................
	defb 000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h	; adc6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,054h,055h,055h,055h,055h	; ade6  ...........................TUUUU
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h	; ae06  UUUUUUUUUUUU....................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae26  ................................
	defb 000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h	; ae46  ................................
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,057h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h	; ae66  UUUUUUUUUUUUUUUW................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h	; ae86  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aea6  ................................
	defb 000h,000h,000h,005h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aec6  ....UUUUUUUUUUUUUUU_............
	defb 0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h	; aee6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h	; af06  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,015h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af26  ........UUUUUUUUUUUUUUU.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af46  ................................
	defb 0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h	; af66  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh,0ffh	; af86  ...........*....................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afa6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afc6  ................................
	defb 0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; afe6  ..................*.............
	defb 0aah,0aah,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh	; b006  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh	; b026  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; b046  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h	; b066  ................................
	defb 000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b086  ................................
	defb 000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h	; b0a6  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h	; b0c6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h	; b0e6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; b106  ................................
	defb 000h,000h,000h,000h,000h,000h,015h,04ah,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b126  .......JUUUUUUUUUUUUUUUU........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b146  ................................
	defb 0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b166  ................................
	defb 0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,015h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; b186  .................UUUUUUUUUUUUUUU
	defb 057h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh	; b1a6  W...............................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh	; b1c6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,055h,055h,055h,055h,055h,055h,055h	; b1e6  .........................UUUUUUU
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h	; b206  UUUUUUUUU_......................
	defb 000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b226  ................................
	defb 000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b246  ................................
	defb 000h,001h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b266  ..UUUUUUUUUUUUUUUU..............
	defb 0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h	; b286  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h	; b2a6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,0adh,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh,0ffh	; b2c6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2e6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b306  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; b326  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b346  ................................
	defb 000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b366  ................................
	defb 000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b386  ................................
	defb 000h,00ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3a6  ................................
	defb 0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h	; b3c6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b3e6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh	; b406  ............*...................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh	; b426  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b446  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,054h,055h,055h,055h,055h,055h,055h,055h,055h	; b466  .......................TUUUUUUUU
	defb 055h,055h,055h,055h,055h,055h,055h,055h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; b486  UUUUUUUU........................
	defb 000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4a6  ................................
	defb 000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4c6  ................................
	defb 000h,000h,000h,000h,001h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,057h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4e6  .....UUUUUUUUUUUUUUUW...........
	defb 0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b506  ................................
	defb 0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b526  ................................
	defb 0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; b546  ..................UUUUUUUUUUUUUU
	defb 055h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b566  U_..............................
	defb 01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh	; b586  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,015h,055h	; b5a6  ...............................U
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h	; b5c6  UUUUUUUUUUUUUU..................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h	; b5e6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h	; b606  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh,0ffh	; b626  ...........*....................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh	; b646  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh	; b666  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah	; b686  ...........................*....
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h	; b6a6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h	; b6c6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	; b6e6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0ffh,0ffh,0ffh	; b706  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh	; b726  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh	; b746  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,0aah,0aah,0aah,0aah,0aah	; b766  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	; b786  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h	; b7a6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h	; b7c6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,015h,04ah,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,0ffh,0ffh,0ffh,0ffh	; b7e6  ...........JUUUUUUUUUUUUUUUU....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh	; b806  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh	; b826  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,015h,055h,055h	; b846  ..............................UU
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,057h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h	; b866  UUUUUUUUUUUUUW..................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h	; b886  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h	; b8a6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,05fh	; b8c6  ...............UUUUUUUUUUUUUUUU_
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h	; b8e6  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b906  ................................
	defb 01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b926  ................................
	defb 001h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b946  .UUUUUUUUUUUUUUUU...............
	defb 0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b966  ................................
	defb 0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b986  ................................
	defb 0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,0adh,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; b9a6  ................................
	defb 0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9c6  ................................
	defb 000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9e6  ................................
	defb 000h,000h,000h,000h,000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba06  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,002h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba26  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba46  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba66  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,0aah,0aah,0aah,0aah	; ba86  ................................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h	; baa6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h	; bac6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h	; bae6  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0ffh	; bb06  ...............*................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb26  ................................
	defb 01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb46  ................................
	defb 000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb66  ................................
	defb 000h,000h,001h,054h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h	; bb86  ...T................

; ----------------------------------------------------------------------
; DATOS ceros_finales: Ceros
;   0xbb9a..0xbc00  (102 bytes)
DATA_ceros_finales:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,0aah,0aah	; bb9a  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0bfh,0ffh,0ffh	; bbaa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h	; bbba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh	; bbca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h	; bbda  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbfa

; ======================================================================
; CODIGO 0xbc00..0xbc2f  (47 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL CARGADOR DE LA CINTA =====
; De la version en cinta: cuando el juego ya esta cargado mapea la RAM en las cuatro paginas y salta. En este cartucho no se usa: eso lo hace el
; montador (0xF87F).
; ----------------------------------------------------------------------
cargador_de_cinta:
	di			;bc00   ; sin interrupciones: la direccion del VDP va en dos mitades
	in a,(0a8h)		;bc01
	ld e,a			;bc03
	rrca			;bc04   ; la ranura de la pagina 3, a todas
	rrca			;bc05
	rrca			;bc06
	rrca			;bc07
	or e			;bc08
	out (0a8h),a		;bc09
	ld hl,0fd9ah		;bc0b   ; los ganchos del sistema, llenos de ret
	ld de,0fd9bh		;bc0e
	ld bc,0022fh		;bc11
	ld (hl),0c9h		;bc14
	ldir		;bc16   ; la interrupcion, a un ret propio
	ld a,0c3h		;bc18
	ld (00038h),a		;bc1a
	ld hl,interrupcion_vacia		;bc1d
	ld (00039h),hl		;bc20
	ld sp,0c800h		;bc23   ; pila provisional y al juego
	jp entrada		;bc26
interrupcion_vacia:		; Lee el estado del VDP y vuelve
	push af			;bc29
	in a,(099h)		;bc2a
	pop af			;bc2c
	ei			;bc2d
	ret			;bc2e

; ----------------------------------------------------------------------
; DATOS ceros_del_final: Ceros. En los otros volcados hay aqui restos de
;   memoria distintos en cada uno
;   0xbc2f..0xc000  (977 bytes)
DATA_ceros_del_final:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcaf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcbf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bccf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcdf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdaf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdbf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdcf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bddf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; beaf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bebf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; becf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bedf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; beef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; beff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfaf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfbf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfcf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfdf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfef  ................
	defb 000h	; bfff
