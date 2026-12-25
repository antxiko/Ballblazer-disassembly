# El sonido

Solo usa el PSG, el chip de sonido del MSX, y no hay voces. Los MP3 salen de ejecutar el juego y sintetizar lo que escribe en él: no están grabados de un MSX.

## La música que se compone sola

La del título **no es una canción escrita**. Hay cinco frases, y al acabar una el juego **echa a suertes la siguiente** (`frase_siguiente`, 0x1CDA): casi siempre repite la principal, y una de cada cuatro veces improvisa con dos o cuatro frases sueltas. Tres arranques distintos:

| | |
|---|---|
| Una vez | <audio controls src="../audio/musica_titulo_1.mp3"></audio> |
| Otra | <audio controls src="../audio/musica_titulo_2.mp3"></audio> |
| Y otra | <audio controls src="../audio/musica_titulo_3.mp3"></audio> |

## Las dos frases mudas

**Un salto está escrito al revés**, y dos de las cinco frases no suenan nunca. En 4.000 sorteos no salió ninguna de las dos.

| | |
|---|---|
| La principal | <audio controls src="../audio/frase_principal.mp3"></audio> |
| Suelta | <audio controls src="../audio/frase_suelta_a.mp3"></audio> |
| Suelta | <audio controls src="../audio/frase_suelta_d.mp3"></audio> |
| **No suena nunca** | <audio controls src="../audio/frase_suelta_b_no_suena.mp3"></audio> |
| **No suena nunca** | <audio controls src="../audio/frase_suelta_c_no_suena.mp3"></audio> |

Así sonaría con el salto bien puesto. *Esto lo hemos cambiado nosotros: el juego no suena así.*

| | |
|---|---|
| Arreglada | <audio controls src="../audio/musica_titulo_salto_arreglado.mp3"></audio> |

## En el partido

| | |
|---|---|
| El saque | <audio controls src="../audio/musica_saque.mp3"></audio> |
| Gol de la nave 1 | <audio controls src="../audio/musica_gol_nave_1.mp3"></audio> |
| Gol de la nave 2 | <audio controls src="../audio/musica_gol_nave_2.mp3"></audio> |
| La prórroga | <audio controls src="../audio/musica_prorroga.mp3"></audio> |
| El final | <audio controls src="../audio/efecto_bocina_del_final.mp3"></audio> |
| La bola da en la pared | <audio controls src="../audio/efecto_bola_en_la_pared.mp3"></audio> |
| La nave da en la pared | <audio controls src="../audio/efecto_nave_en_la_pared.mp3"></audio> |
| Chocan las naves | <audio controls src="../audio/efecto_choque_de_naves.mp3"></audio> |
| Las dos quieren la bola | <audio controls src="../audio/efecto_forcejeo.mp3"></audio> |
| Se engancha la bola | <audio controls src="../audio/efecto_captura.mp3"></audio> |
| Cambiar una opción | <audio controls src="../audio/efecto_opcion.mp3"></audio> |

## El motor

**Se oye quién lleva la bola**: hay tres ritmos.

| | |
|---|---|
| Nadie | <audio controls src="../audio/motor_sin_bola.mp3"></audio> |
| La nave 1 | <audio controls src="../audio/motor_bola_nave_1.mp3"></audio> |
| La nave 2 | <audio controls src="../audio/motor_bola_nave_2.mp3"></audio> |
| Girando | <audio controls src="../audio/motor_con_giros.mp3"></audio> |
| Cambiando de rumbo | <audio controls src="../audio/motor_con_cambios_de_rumbo.mp3"></audio> |

**El disparo no se oye.** Tiene su sonido, pero espera a que un canal esté libre, y el motor no lo suelta nunca. Al silbato del saque también lo pierdes.
