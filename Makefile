# Ballblazer (Lucasfilm Games; conversion para MSX de Mr. Micro, 1987) - desensamblado
#
# Cartucho de 64 KB, cuatro bancos de 16 KB (mapper ASCII16). El juego no corre en el cartucho: el arranque lo copia a los 64 KB de RAM.
# tools/trozos.py parte la ROM y dice donde acaba cada trozo; hay un listado por trozo (src/*.asm).
#
# El orden: trazar el flujo -> generar los listados -> comprobar que vuelven a dar la ROM byte a byte -> lo que el reensamblado no caza.
# La ROM no se distribuye: va en la raiz como ballblazer.rom.
WORK  = work
PY   ?= python3
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
SHA   = f54c37e27a4d39ee7905af72e2cc3660b09b682f11191455e8c66915dceb7b1d
export WORK

all: listado verify sanity

ballblazer.rom:
	@echo "Falta ballblazer.rom (Ballblazer, MSX, 65536 bytes). Este repositorio NO lo distribuye."
	@echo "sha256 $(SHA)"
	@false

comprueba: ballblazer.rom
	@echo "$(SHA)  ballblazer.rom" | sha256sum -c -

trace: ballblazer.rom
	@$(PY) tools/trozos.py traza

listado: trace
	@$(PY) tools/anota.py
	@$(PY) tools/trozos.py listado

# La prueba que decide si el desensamblado es fiable: los listados dan la ROM.
verify: ballblazer.rom
	@$(PY) tools/trozos.py verify

# Lo que el reensamblado NO puede cazar: datos leidos como codigo, notas fuera de sitio, bytes sin explicar.
sanity: trace
	@$(PY) tools/trozos.py sanity

densidad:
	@$(PY) tools/trozos.py densidad

# rapido: sin numpy, ni PIL, ni BIOS
test:
	$(PY) -m unittest tests.test_listado -v

.PHONY: all comprueba trace listado verify sanity densidad test

# con el juego en marcha: necesita gcc, PIL y la BIOS de un MSX1 (variable MSX_BIOS)
juego:
	$(PYIMG) -m unittest tests.test_juego -v

imagenes:
	$(PYIMG) tools/imagenes.py work/web

gif:
	$(PYIMG) tools/escenas.py work/web

musica:
	$(PYIMG) tools/sonidos.py work/web

.PHONY: juego imagenes gif musica

# La web: docs/ con Jekyll.
JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
