#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Ballblazer'
EDITOR = 'Lucasfilm Games'
ANIO = 1987
REPOSITORIO = 'https://github.com/antxiko/Ballblazer-disassembly'
SHA1 = 'def93715769792e204445c19b7c288bac48435d1'
TAM = 65536
CODIGO = 21856
DATOS = 43680
RUTINAS = 953
INSTRUCCIONES = 10885
COMENTARIOS = 4902


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Ballblazer</em> es un juego de Lucasfilm Games, pasado a MSX por Mr. Micro en 1987, para MSX. Todos los derechos '
       'sobre el juego siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y '
       'la imagen del original no se distribuye.',
 'en': '<em>Ballblazer</em> is a 1987 Lucasfilm Games and Mr. Micro game for the MSX. All rights in the game remain with their '
       'holders. This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Ballblazer - desensamblado comentado',
        'claim': 'F&uacute;tbol del futuro, uno contra uno y visto desde dentro de la nave. Aqu&iacute; est&aacute; '
                 '<b>c&oacute;mo piensan los nueve droides</b>, los nueve vencidos 10 a 0, <b>el truco con el que dibuja el '
                 'campo</b> y la m&uacute;sica del t&iacute;tulo, <b>que se compone sola</b>. Y sus secretos: una palabra que '
                 'saca a los autores y <b>un poste que estropea el marcador</b>.',
        'ficha': ['&copy; 1987 <b>Lucasfilm Ltd.</b>',
                  'versi&oacute;n de <b>Mr. Micro</b>',
                  '<b>MSX</b>, <b>64 KB</b>',
                  'Volcado <b>def93715...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro. Donde hemos cambiado algo, est&aacute; dicho.'},
 'en': {'titulo': 'Ballblazer - commented disassembly',
        'claim': 'Football of the future, one against one and seen from inside the craft. Here is <b>how the nine droids '
                 'think</b>, all nine beaten 10 to 0, <b>the trick that draws the field</b> and the title music, <b>which '
                 'composes itself</b>. And its secrets: a word that brings out the authors and <b>a post that spoils the '
                 'score</b>.',
        'ficha': ['&copy; 1987 <b>Lucasfilm Ltd.</b>',
                  '<b>Mr. Micro</b> version',
                  '<b>MSX</b>, <b>64 KB</b>',
                  'Dump <b>def93715...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the ROM's own data</b> "
                 'or from <b>running it</b> on an emulator of ours. Where we changed something, it says so.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the rules, the points and the controls',
   'las reglas, los puntos y los controles'),
  ('THE-DROIDS.html',
   'LOS-DROIDES.html',
   'The droids',
   'Los droides',
   'how they think, and all nine beaten',
   'c&oacute;mo piensan, y los nueve vencidos'),
  ('THE-FIELD.html',
   'EL-CAMPO.html',
   'The field',
   'El campo',
   'how it draws the perspective',
   'c&oacute;mo dibuja la perspectiva'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures and the texts',
   'Los dibujos y los textos',
   'the title, the craft, the ball and the letters',
   'el t&iacute;tulo, las naves, la bola y las letras'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'the music that composes itself',
   'la m&uacute;sica que se compone sola')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the secret word and the post that spoils the score',
   'la palabra secreta y el poste que estropea el marcador')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the figures, who made it and the copies',
   'las cifras, qui&eacute;n lo hizo y las copias')]]

VIEJAS = {}

LOGOTIPO = 'titulo.png'
