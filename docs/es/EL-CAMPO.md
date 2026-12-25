# El campo

Dos vistas en perspectiva a la vez, en un ordenador que hace **tres millones y medio de ciclos por segundo**. ¿Cómo lo consigue?

## El suelo ya está dibujado

![las tiras](../imagenes/tiras_del_suelo.png)

El juego **no calcula el tablero**. Lleva guardadas veinte tiras, una por cada dos líneas de la pantalla, con las casillas más anchas cuanto más cerca. Ocupan casi un tercio del programa.

Para dibujar solo tiene que **copiar un trozo de cada tira**, más a la izquierda o más a la derecha según dónde estés (`bandas_1`, 0x4851).

¿Y al avanzar? Cada vez que cruzas una raya, el blanco pasa a verde y el verde a blanco. **Copia la misma tira en negativo.**

## Detrás del horizonte

![detrás del horizonte](../imagenes/tras_el_horizonte.png)

El suelo llega a ocho casillas. Más allá, la otra nave **se va hundiendo como un barco**, hasta que a las dieciséis desaparece.

![de distancia a pantalla](../imagenes/distancia_a_linea.png)

## Solo cuatro miradas

![las cuatro](../imagenes/cuatro_giros.png)

Se mira al frente, atrás, a la izquierda o a la derecha. Por eso las naves giran de golpe.

## Las tapaderas invisibles

![las tapaderas](../imagenes/tapaderas.png)

Las naves son sprites, figuras que el chip de vídeo pinta por encima de todo. Al acercarse, la de arriba **se saldría de su mitad** y taparía el marcador. El juego lo evita con un truco: el chip solo enseña cuatro figuras por línea, así que pone delante **cuatro vacías** (`tapaderas`, 0x5D45). Para la nave no queda sitio.

*El dibujo de la izquierda es nuestro: el juego no lo enseña nunca así.*

## Cuántas imágenes por segundo

**Casi nueve** en un MSX de 60 Hz, y diez en uno de 50. Pero las reglas, el reloj y los droides van aparte, a 60 o a 50: **el partido no se frena aunque el dibujo vaya lento**.

*Hemos copiado la receta y dibujado el campo por nuestra cuenta. En 800 imágenes de dos partidos, ni un punto distinto.*
