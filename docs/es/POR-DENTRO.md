# Por dentro

## Rehacer la ROM

La imagen no se distribuye. Con la tuya en la raíz como `ballblazer.rom` (65.536 bytes, sha1 `def93715769792e204445c19b7c288bac48435d1`):

    make comprueba    # el sha256 del volcado
    make              # los listados, el reensamblado byte a byte y las comprobaciones
    make juego        # las pruebas con el juego en marcha (necesitan gcc)
    make web          # las páginas, con Jekyll

## Las cifras

| | |
|---|---|
| bytes | 65.536 |
| de ellos, código | 21.856 |
| y datos, con nombre | 43.680 |
| bytes sin identificar | 0 |
| instrucciones | 10.885 |
| instrucciones comentadas | 4.902 (45,0 %) |
| rutinas y etiquetas | 953 |

Son seis listados: el juego, y los trozos del cartucho que lo cargan. La mayoría de los comentarios los pone un programa nuestro, que dice qué variable toca cada instrucción. A mano van las explicaciones.

Todo está medido en nuestro emulador, no en un MSX de verdad.

## Un cartucho que no es de fábrica

El juego **no se ejecuta en el cartucho**. Son 48 KB que se copian a la memoria y corren desde allí, porque es **la versión de cinta**: hasta conserva dentro el cargador de la cinta. Lo comparamos con la que vendió Proein en España, y es el mismo juego, byte a byte.

Alguien lo pasó a cartucho y dejó su firma: «JaM!». *Que sea una firma lo suponemos.*

## ¿Y Pony Canyon?

El volcado circula como **«Ballblazer (1988)(Pony Canyon)(JP)»**, y por eso lo desmontamos. Pero **ese nombre no cuadra**:

- Pony Canyon no aparece en ningún sitio del programa. Dice «Copyright 1987 Lucasfilm Ltd.».
- La base de datos de openMSX lo da por el de Lucasfilm, de 1987.
- [Generation MSX](https://generation-msx.nl/software/activision/ballblazer/1212) tiene el de Pony Canyon como **otra versión, de 1988 y para MSX2**. [Este es el de 1987](https://generation-msx.nl/software/activision/ballblazer/2921).

La versión de Pony Canyon no la hemos visto.

## Los otros volcados

Hay tres disquetes y un cartucho de 128 KB, y **en todos el juego es idéntico**. Dos de los disquetes y ese cartucho también llevan el nombre de Pony Canyon.
