# The sound

It only uses the PSG, the MSX sound chip, and there are no voices. The MP3s come from running the game and synthesising what it writes to it: they are not recorded from an MSX.

## The music that composes itself

The one on the title **is not a written tune**. There are five phrases, and when one ends the game **draws lots for the next** (`frase_siguiente`, 0x1CDA): almost always it repeats the main one, and one time in four it improvises with two or four loose phrases. Three different starts:

| | |
|---|---|
| Once | <audio controls src="audio/musica_titulo_1.mp3"></audio> |
| Again | <audio controls src="audio/musica_titulo_2.mp3"></audio> |
| And again | <audio controls src="audio/musica_titulo_3.mp3"></audio> |

## The two silent phrases

**A jump is written the wrong way round**, and two of the five phrases never play. In 4,000 draws neither came up.

| | |
|---|---|
| The main one | <audio controls src="audio/frase_principal.mp3"></audio> |
| Loose | <audio controls src="audio/frase_suelta_a.mp3"></audio> |
| Loose | <audio controls src="audio/frase_suelta_d.mp3"></audio> |
| **Never plays** | <audio controls src="audio/frase_suelta_b_no_suena.mp3"></audio> |
| **Never plays** | <audio controls src="audio/frase_suelta_c_no_suena.mp3"></audio> |

This is how it would sound with the jump put right. *We changed this ourselves: the game does not sound like this.*

| | |
|---|---|
| Mended | <audio controls src="audio/musica_titulo_salto_arreglado.mp3"></audio> |

## In the match

| | |
|---|---|
| The kick-off | <audio controls src="audio/musica_saque.mp3"></audio> |
| Goal by craft 1 | <audio controls src="audio/musica_gol_nave_1.mp3"></audio> |
| Goal by craft 2 | <audio controls src="audio/musica_gol_nave_2.mp3"></audio> |
| Overtime | <audio controls src="audio/musica_prorroga.mp3"></audio> |
| The end | <audio controls src="audio/efecto_bocina_del_final.mp3"></audio> |
| The ball hits the wall | <audio controls src="audio/efecto_bola_en_la_pared.mp3"></audio> |
| The craft hits the wall | <audio controls src="audio/efecto_nave_en_la_pared.mp3"></audio> |
| The craft crash | <audio controls src="audio/efecto_choque_de_naves.mp3"></audio> |
| Both want the ball | <audio controls src="audio/efecto_forcejeo.mp3"></audio> |
| The ball hooks on | <audio controls src="audio/efecto_captura.mp3"></audio> |
| Changing an option | <audio controls src="audio/efecto_opcion.mp3"></audio> |

## The engine

**You can hear who has the ball**: there are three rhythms.

| | |
|---|---|
| Nobody | <audio controls src="audio/motor_sin_bola.mp3"></audio> |
| Craft 1 | <audio controls src="audio/motor_bola_nave_1.mp3"></audio> |
| Craft 2 | <audio controls src="audio/motor_bola_nave_2.mp3"></audio> |
| Turning | <audio controls src="audio/motor_con_giros.mp3"></audio> |
| Changing course | <audio controls src="audio/motor_con_cambios_de_rumbo.mp3"></audio> |

**You cannot hear the shot.** It has its sound, but it waits for a channel to be free, and the engine never lets go of it. The kick-off whistle is lost in the same way.
