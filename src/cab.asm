; ==========================================================================
; Ballblazer - cabecera del cartucho
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS cabecera: "AB", INIT = 0x4010 y ceros
;   0x4000..0x4010  (16 bytes)
DATA_cabecera:
	defb 041h,042h	; 4000
	defw 04010h	; 4002  -> init
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4004  ............

; ======================================================================
; CODIGO 0x4010..0x403c  (44 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ARRANQUE DEL CARTUCHO =====
; El cartucho solo hace de disquete: ensena la pantalla de carga, espera una tecla y copia el juego, que es un programa de 64 KB de RAM.
; ----------------------------------------------------------------------
init:
	xor a			;4010   ; colores a cero antes de cambiar de pantalla: texto...
	ld (0f3e9h),a		;4011
	ld (0f3eah),a		;4014   ; fondo...
	ld (0f3ebh),a		;4017   ; y borde
	call 00072h		;401a   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels) | SCREEN 2
	ld hl,04200h		;401d   ; la pantalla de carga...
	ld de,09000h		;4020   ; a 0x9000, donde la esperaba el programa original
	ld bc,03079h		;4023   ; 12.409 bytes
	ldir		;4026
	call 09000h		;4028   ; la pinta
	call 0009fh		;402b   ; BIOS CHGET - One character input (waiting) | y espera a que se pulse una tecla
	ld hl,04040h		;402e   ; el montador...
	ld de,0f87fh		;4031   ; a 0xF87F, encima de los textos de las teclas de funcion
	ld bc,000d0h		;4034   ; 208 bytes
	ldir		;4037
	jp 0f87fh		;4039   ; BIOS FNKSTR - Texts for function keys (16 bytes each). | ya no se vuelve al cartucho ni a la BIOS

; ----------------------------------------------------------------------
; DATOS firma: "JaM!": quien monto este cartucho dejo aqui su firma; ninguna
;   instruccion la lee
;   0x403c..0x4040  (4 bytes)
DATA_firma:
	defb 04ah,061h,04dh,021h	; 403c
