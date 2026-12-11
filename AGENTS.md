# AGENTS.md

Spotty is in OCaml: a program for Haiku and air/OS on guitype.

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
results/  what the palette shows
bin/      the program
test/     tests
package/  its package's build, icons and file types, and, in C++, the key that
          summons it and its Deskbar item; sente-os/packages builds it on Haiku
```

## Rules

- What it offers is what the volumes' indexes answer, followed live: it never
  scans a folder.
- Spotty runs from login, its palette hidden until summoned, so a summons only
  shows a window already made.
- The program follows Haiku's Human Interface Guidelines, through guitype's
  components.
