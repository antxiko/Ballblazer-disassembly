# The field

Two views in perspective at once, on a computer that does **three and a half million cycles per second**. How does it manage?

## The floor is already drawn

![the strips](imagenes/tiras_del_suelo_en.png)

The game **does not calculate the board**. It keeps twenty strips, one for every two lines of the screen, with wider squares the nearer they are. They take up almost a third of the program.

To draw, it only has to **copy a piece of each strip**, further left or further right depending on where you are (`bandas_1`, 0x4851).

And when you move forward? Each time you cross a line, white turns to green and green to white. **It copies the same strip in negative.**

## Beyond the horizon

![beyond the horizon](imagenes/tras_el_horizonte_en.png)

The floor reaches eight squares. Beyond that, the other craft **sinks like a ship**, until at sixteen it vanishes.

![from distance to screen](imagenes/distancia_a_linea_en.png)

## Only four ways of looking

![all four](imagenes/cuatro_giros_en.png)

You look ahead, behind, left or right. That is why the craft turn all at once.

## The invisible lids

![the lids](imagenes/tapaderas_en.png)

The craft are sprites, figures the video chip paints on top of everything. When it comes close, the one above **would spill out of its half** and cover the scoreboard. The game avoids it with a trick: the chip only shows four figures per line, so it puts **four empty ones** in front (`tapaderas`, 0x5D45). There is no room left for the craft.

*The picture on the left is ours: the game never shows it like that.*

## How many pictures per second

**Almost nine** on a 60 Hz MSX, and ten on a 50 Hz one. But the rules, the clock and the droids run apart, at 60 or at 50: **the match does not slow down even if the drawing does**.

*We copied the recipe and drew the field ourselves. In 800 pictures from two matches, not one pixel differs.*
