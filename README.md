# Spotty

**A desktop search and launcher for [Haiku](https://www.haiku-os.org).**

Spotty finds apps, games, files, bookmarks and your favourites in Maps, from
anywhere on the desktop. Press Alt+Space to open it over any window, start
typing, and press Enter to open what you chose. What you opened recently is
there before you type, and Boffin, where it is installed, can answer what you
ask.

[![ci](https://img.shields.io/github/actions/workflow/status/sente-os/spotty/ci.yml?branch=main&label=ci)](https://github.com/sente-os/spotty/actions/workflows/ci.yml)
[![release](https://img.shields.io/github/v/release/sente-os/spotty?label=release)](https://github.com/sente-os/spotty/releases)
[![licence](https://img.shields.io/badge/licence-MIT-blue)](LICENSE)
![For Haiku](https://img.shields.io/badge/for-Haiku-f2cb5c)

<p align="center"><img src="https://raw.githubusercontent.com/sente-os/packages/main/registry/spotty/screenshot-1.png" width="820" alt="Spotty, finding apps, a game and documents by two letters"></p>

## Features

- **Anywhere**: Alt+Space, or its icon in Deskbar's tray, opens it over every window.
- **As you type**: apps, games, files, bookmarks, web pages you visited and your favourites in Maps at once, and Enter opens the one selected.
- **Lately opened**: what you used last is there before you type.
- **Boffin's answers**: what you type can be asked of Boffin, where it is installed.

<p align="center"><img src="https://raw.githubusercontent.com/sente-os/packages/main/registry/spotty/screenshot-2.png" width="820" alt="Spotty, finding Markdown and documents by three letters"></p>

## Install

On Haiku, 64-bit Intel or AMD:

```sh
pkgman add-repo https://pkg.getsente.io/haiku/x86_64
pkgman install spotty
```

On [air/OS](https://airos.works), 64-bit ARM:

```sh
pkgman add-repo https://pkg.getsente.io/airos/arm64
pkgman install spotty
```

## Contributing

See [AGENTS.md](AGENTS.md).

## Licence

MIT, copyright Sente. See [LICENSE](LICENSE).
