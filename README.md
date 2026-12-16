# Spotty

Finds programs, games and files on [Haiku](https://www.haiku-os.org) and [air/OS](https://airos.works).
Press Alt+Space, and type.

[![ci](https://img.shields.io/github/actions/workflow/status/sente-os/spotty/ci.yml?branch=main&label=ci)](https://github.com/sente-os/spotty/actions/workflows/ci.yml)
[![release](https://img.shields.io/github/v/release/sente-os/spotty?label=release)](https://github.com/sente-os/spotty/releases)
[![licence](https://img.shields.io/badge/licence-MIT-blue)](LICENSE)
![Haiku and air/OS](https://img.shields.io/badge/for-Haiku%20%C2%B7%20air%2FOS-f2cb5c)

<p align="center"><img src="https://raw.githubusercontent.com/sente-os/packages/main/registry/spotty/screenshot-1.png" width="820" alt="Spotty, finding programs, a game and documents by two letters"></p>

## Features

- **Anywhere**: Alt+Space, or its icon in Deskbar's tray, opens it over every window.
- **As you type**: programs, games and files at once, and Enter opens the one selected.
- **Lately opened**: what you used last is there before you type.

<p align="center"><img src="https://raw.githubusercontent.com/sente-os/packages/main/registry/spotty/screenshot-2.png" width="820" alt="Spotty, finding Markdown and documents by three letters"></p>

## Install

On Haiku, 64-bit Intel or AMD:

```sh
pkgman add-repo https://pkg.getsente.io/haiku/x86_64
pkgman install spotty
```

On air/OS, 64-bit ARM:

```sh
pkgman add-repo https://pkg.getsente.io/airos/arm64
pkgman install spotty
```

## Contributing

See [AGENTS.md](AGENTS.md).

## Licence

MIT, copyright Sente. See [LICENSE](LICENSE).
