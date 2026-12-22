# Spotty

**A desktop search and launcher for [Haiku](https://www.haiku-os.org).**

Spotty finds your things, wherever you left them. Press Alt+Space, type a few
letters, and there are your apps, games, files, bookmarks and favourite places.
Press Enter to open one. With Boffin installed, you can ask it a question from
the same box.

[![ci](https://img.shields.io/github/actions/workflow/status/sente-os/spotty/ci.yml?branch=main&label=ci)](https://github.com/sente-os/spotty/actions/workflows/ci.yml)
[![release](https://img.shields.io/github/v/release/sente-os/spotty?label=release)](https://github.com/sente-os/spotty/releases)
[![licence](https://img.shields.io/badge/licence-MIT-blue)](LICENSE)
![For Haiku](https://img.shields.io/badge/for-Haiku-f2cb5c)

<p align="center"><img src="https://raw.githubusercontent.com/sente-os/packages/main/registry/spotty/screenshot-1.png" width="820" alt="Spotty open over a busy desktop, with the web pages and documents it found by three letters"></p>

## Features

- **Always a key away**: Alt+Space opens it over whatever you are doing, and so does its icon in Deskbar.
- **Everything in one box**: apps, games, documents, folders, bookmarks, pages you visited and your favourites in Maps.
- **Settings in your own words**: type "wallpaper" or "wifi", and the right settings appear.
- **Ready before you type**: what you used last is already there.
- **Ask Boffin**: with [Boffin](https://github.com/sente-os/boffin) installed, put a question to it and read the answer right there.
- **Yours to tune**: choose what it searches, and leave out folders you would rather keep to yourself.

<p align="center"><img src="https://raw.githubusercontent.com/sente-os/packages/main/registry/spotty/screenshot-2.png" width="820" alt="Spotty before anything is typed, with the apps and documents used last"></p>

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
