; ==========================================================================
; Ballblazer - el montador: pasa el juego del cartucho a la RAM
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0f87f


; ======================================================================
; CODIGO 0xf87f..0xf944  (197 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL MONTADOR =====
; Pasa los bancos del cartucho a la RAM y salta al juego. Banco 2 a 0x4000, banco 3 a 0x0000 y banco 1 a 0x8000. Los bancos se eligen
; escribiendo en 0x6000 (mapper ASCII de 16 KB) y siempre se ven en 0x4000-0x7FFF.
; ----------------------------------------------------------------------
montador:
	di			;f87f
	ld sp,0f380h		;f880   ; la pila, debajo de las variables del sistema
	call subranuras		;f883   ; subranuras: la pagina 0 y la 1, en la misma que la 2 y la 3
	nop			;f886
	nop			;f887
	nop			;f888
	ld hl,04001h		;f889   ; se puede escribir en 0x4001?
	ld a,(hl)			;f88c
	inc (hl)			;f88d
	cp (hl)			;f88e   ; en un cartucho no
	jr nz,si_hay_ram_en_la_pagina_1		;f88f   ; si es RAM, por el camino de 0xF8F0
	ld a,002h		;f891   ; banco 2, a la pagina 2 de momento
	ld (06000h),a		;f893
	ld hl,04000h		;f896
	ld de,08000h		;f899
	ld bc,04000h		;f89c
	ldir		;f89f
	in a,(0a8h)		;f8a1   ; en que ranura esta cada pagina
	push af			;f8a3
	ld b,a			;f8a4
	and 030h		;f8a5   ; la de la pagina 2, tambien para la 1
	rrca			;f8a7
	rrca			;f8a8
	or b			;f8a9
	ld (0f945h),a		;f8aa   ; la guarda para despues
	out (0a8h),a		;f8ad   ; desde aqui la pagina 1 es RAM
	ld hl,08000h		;f8af   ; y el banco 2 baja a su sitio
	ld de,04000h		;f8b2
	ld bc,04000h		;f8b5
	ldir		;f8b8
	pop af			;f8ba
	out (0a8h),a		;f8bb   ; otra vez el cartucho
	xor a			;f8bd   ; banco 0
	ld (06000h),a		;f8be
	in a,(0a8h)		;f8c1
	and 0fch		;f8c3   ; la pagina 0 deja de ser la BIOS: la RAM de la pagina 3
	ld b,a			;f8c5
	and 0c0h		;f8c6
	rlca			;f8c8
	rlca			;f8c9
	or b			;f8ca
	out (0a8h),a		;f8cb
	call banco_3_a_0		;f8cd   ; banco 3 a 0x0000 y banco 1 a 0x8000
	call banco_1_a_8000		;f8d0   ; el banco 1 se copia por segunda vez: la rutina anterior acaba en esta
	ld a,(0f945h)		;f8d3   ; y para jugar, las cuatro paginas de RAM
	and 0f0h		;f8d6
	ld b,a			;f8d8
	rrca			;f8d9
	rrca			;f8da
	rrca			;f8db
	rrca			;f8dc
	or b			;f8dd
	ld (0f946h),a		;f8de
	out (0a8h),a		;f8e1
	and 0f0h		;f8e3
	ld (0f944h),a		;f8e5   ; solo se escribe
	nop			;f8e8
	nop			;f8e9
	nop			;f8ea
	nop			;f8eb
	nop			;f8ec
L_F8ED:
	jp 00100h		;f8ed   ; a jugar
si_hay_ram_en_la_pagina_1:		; Con un mapeador de memoria: cambia la pagina del puerto FC
	add a,003h		;f8f0
	out (0fch),a		;f8f2
	call banco_3_a_0		;f8f4
	call banco_1_a_8000		;f8f7
	ld a,002h		;f8fa
	ld (06000h),a		;f8fc
	nop			;f8ff
	nop			;f900
	nop			;f901
	nop			;f902
	nop			;f903
	nop			;f904
	jr L_F8ED		;f905
banco_3_a_0:
	ld a,003h		;f907
	ld (06000h),a		;f909
	ld hl,04000h		;f90c
	ld de,00000h		;f90f
	ld bc,04000h		;f912
	ldir		;f915
banco_1_a_8000:
	ld a,001h		;f917
	ld (06000h),a		;f919
	ld hl,04000h		;f91c
	ld de,08000h		;f91f
	ld bc,04000h		;f922
	ldir		;f925
	ret			;f927
copia_a_c000_sin_uso:		; Nadie la llama: 12 KB del banco que haya, a 0xC000
	ld hl,04200h		;f928
	ld de,0c000h		;f92b
	ld bc,03000h		;f92e
	ldir		;f931
	ret			;f933
subranuras:
	ld a,(0ffffh)		;f934
	cpl			;f937   ; el registro de subranuras se lee al reves
	and 0f0h		;f938   ; las de las paginas 2 y 3
	ld b,a			;f93a
	rrca			;f93b   ; y las mismas para la 0 y la 1
	rrca			;f93c
	rrca			;f93d
	rrca			;f93e
	or b			;f93f
	ld (0ffffh),a		;f940
	ret			;f943

; ----------------------------------------------------------------------
; DATOS montador_vars: Tres copias del registro de ranuras (0xF944, 0xF945 y
;   0xF946) y ceros
;   0xf944..0xf94f  (11 bytes)
DATA_montador_vars:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; f944  ...........
