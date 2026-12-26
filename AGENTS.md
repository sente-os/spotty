# AGENTS.md

Spotty is in OCaml: a program for Haiku on guitype.

## Commands

```sh
make setup    # once
make test
make lint
```

They run on any system.

## Layout

```
search/   what it offers for a query
recent/   what was opened lately
answer/   Boffin's answer, as the palette shows it
boffin/   what Spotty and Boffin's service say to each other
screens/  the palette and its settings, launcher.mlx, and the computer they are
          on, computer.ml; test/test_screens.mlx uses them with no display
bin/      the program: the palette, on this computer
test/     tests; installed/ is Spotty's as its package installs it, driven by
          `hey`: sente-os/packages runs it in a new Haiku and air/OS
          before a release, `make test` only builds it
package/  its package's build, icons and file types, and, in C++, the key that
          summons it and its Deskbar item; sente-os/packages builds it, on Linux
```

## Rules

- What it offers is what the volumes' indexes answer, followed live: it never
  scans a folder.
- Spotty runs from login, its palette hidden until summoned, so a summons only
  shows a window already made.
