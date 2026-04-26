# Bash CLI Template — Einfaches Ein-Datei-Skript

Dies ist eine einfache Projektvorlage für ein einzelnes Bash-Skript. Die Struktur und Inhalte orientieren sich an einer typischen Bash-CLI-Template-Repository.

Dateien:
- bin/simple-script.sh — das eigentliche Skript
- Makefile — einfache Targets: `install`, `uninstall`, `test`, `lint`, `format`
- .gitignore, .gitattributes — Git-Hilfsdateien
- LICENSE — MIT

Schnellstart

1. Skript lokal ausführen:

```bash
bash bin/simple-script.sh --help
```

2. Installieren (kopiert nach `/usr/local/bin`):

```bash
make install
```

3. Testen (zeigt Version):

```bash
make test
```

Entwicklung

- `make lint` führt `shellcheck` aus, falls installiert.
- `make format` formatiert mit `shfmt`, falls vorhanden.

Inspiriert von: https://github.com/A-Noizes/bash-cli-template
