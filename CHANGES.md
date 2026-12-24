# Changes

## 0.3.4 (2026-12-24)

Spotty quits cleanly though it was never opened.

### Changed

- Its description in Bento and HaikuDepot is the one on its page at
  getsente.io.

### Fixed

- Spotty can be quit before its palette was first opened. It could hang.

## 0.3.3 (2026-12-22)

Its link in HaikuDepot opens its source on GitHub.

### Changed

- Spotty's link in HaikuDepot opens its page on GitHub, where its source is.

## 0.3.2 (2026-12-21)

About shows the version you have installed.

### Fixed

- About shows the version that is installed: it showed the one before.

## 0.3.1 (2026-12-21)

An answer is laid out as the rest of the palette is.

### Fixed

- An answer's text has the margins of what is found, and is in the middle of
  its line.
- Spotty's item stays in Deskbar when an update replaces it.
- Text stands in the middle of its buttons and fields, whatever its font.
- Spotty says so and stops when the system names no folder for its settings,
  and no longer goes on without one.

## 0.3.0 (2026-12-19)

Spotty finds bookmarks, pages visited and the favourites of Maps.

### New

- Bookmarks, and the web pages a browser keeps as files, are found by their
  titles and addresses.
- The favourites of Maps are found by their names and where they are, and open
  there.
- Its palette is smaller and has rounded corners: its text and icons are the
  size of those in Maps.
- The field to type in is taller than what it finds.

### Fixed

- Its icon stays in Deskbar's tray when Spotty is updated while it runs.
- Haiku's preferences are found as settings: "settings" finds them, and each
  is found by the words a person reaches for, as "display" finds Screen and
  "wallpaper" Backgrounds.
- A game is no longer found a second time, as a document.
- Boffin is asked again later if its service does not answer, not only once
  Spotty is started again.

## 0.2.0 (2026-12-16)

It asks Boffin what you type, and wears a better icon.

### New

- What is typed can be asked of Boffin, where that is installed, and its
  answer is shown and carried on in Boffin's window.
- Spotty needs no libcurl.

### Fixed

- Its icon's shadow falls straight to the right, as the system's do, and its
  handle is longer. In the palette it is larger, and better placed in its
  corner.
- Spotty wears its icon when it is started from Deskbar's menu too.

## 0.1.0 (2026-12-13)

First public release.

### New

- Alt+Space, anywhere, or its icon in Deskbar's tray, shows a palette over
  every window.
- It shows what it opened lately, finds programs, games and files as you
  type, and Enter opens the one selected.
