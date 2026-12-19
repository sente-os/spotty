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
test/     tests
package/  its package's build, icons and file types, and, in C++, the key that
          summons it and its Deskbar item; sente-os/packages builds it, on Linux
```

## Rules

- What it offers is what the volumes' indexes answer, followed live: it never
  scans a folder.
- Spotty runs from login, its palette hidden until summoned, so a summons only
  shows a window already made.
- The program follows Haiku's Human Interface Guidelines, through guitype's
  components.

## Releasing

A release is made by hand, *Release Spotty* in its Actions, at the version
`package/build.sh` names: semantic, `0.2.0`, and new, the About's too.
`CHANGES.md` has an entry for it, which is its notes: a sentence saying what
the release is, then `### New`, `### Fixed` or `### Upgrading`. A change a
user meets adds its line there in the same commit, under `## Unreleased`
until the version is set.
