# Ballblazer - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Ballblazer** (Lucasfilm Games / Mr. Micro, 1987) for the MSX, a 64 KB cartridge made from the tape version.

- **100 %** of the binary explained: 21,856 bytes of code and 43,680 of named data; not one byte unassigned.
- **45.0 %** of the instructions commented, 953 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- How the nine droids think, and all nine beaten: [THE DROIDS](docs/THE-DROIDS.md).
- How a field in perspective is drawn on a split screen: [THE FIELD](docs/THE-FIELD.md). How the title music composes itself: [THE SOUND](docs/THE-SOUND.md).
- The secret word and the post that breaks the score: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).

The site: <https://antxiko.github.io/Ballblazer-disassembly/>
(in Spanish: <https://antxiko.github.io/Ballblazer-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `ballblazer.rom` (sha1 `def93715...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
