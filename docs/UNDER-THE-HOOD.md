# Under the hood

## Rebuilding the ROM

The image is not distributed. With yours in the root as `ballblazer.rom` (65,536 bytes, sha1 `def93715769792e204445c19b7c288bac48435d1`):

    make comprueba    # the sha256 of the dump
    make              # the listings, the byte for byte rebuild and the checks
    make juego        # the tests with the game running (they need gcc)
    make web          # the pages, with Jekyll

## The figures

| | |
|---|---|
| bytes | 65,536 |
| of them, code | 21,856 |
| and data, with a name | 43,680 |
| unidentified bytes | 0 |
| instructions | 10,885 |
| commented instructions | 4,902 (45.0%) |
| routines and labels | 953 |

There are six listings: the game, and the pieces of the cartridge that load it. Most of the comments are written by a program of ours, which says which variable each instruction touches. The explanations are by hand.

Everything is measured on our emulator, not on a real MSX.

## A cartridge that is not from a factory

The game **does not run in the cartridge**. It is 48 KB copied to memory and run from there, because it is **the tape version**: it even keeps the tape loader inside. We compared it with the one Proein sold in Spain, and it is the same game, byte for byte.

Somebody turned it into a cartridge and left a signature: "JaM!". *That it is a signature is our guess.*

## And Pony Canyon?

The dump goes around as **"Ballblazer (1988)(Pony Canyon)(JP)"**, and that is why we took it apart. But **that name does not fit**:

- Pony Canyon does not appear anywhere in the program. It says "Copyright 1987 Lucasfilm Ltd.".
- The openMSX database has it as Lucasfilm's, from 1987.
- [Generation MSX](https://generation-msx.nl/software/activision/ballblazer/1212) has the Pony Canyon one as **another version, from 1988 and for the MSX2**. [This is the one from 1987](https://generation-msx.nl/software/activision/ballblazer/2921).

We have not seen the Pony Canyon version.

## The other dumps

There are three disks and a 128 KB cartridge, and **the game is identical in all of them**. Two of the disks and that cartridge also carry the name of Pony Canyon.
