# dirpeek

See where your disk space went: a clickable treemap in one self-contained HTML file. Python 3, no dependencies.

```bash
./dirpeek ~/
```

Scans the directory, writes `dirpeek.html` and opens it in your browser.

## Install

Linux / macOS (needs Python 3):

```bash
git clone https://github.com/xyzen-x/dirpeek.git && cd dirpeek && ./install.sh
```

Windows (PowerShell, needs Python 3; not tested by the author):

```powershell
git clone https://github.com/xyzen-x/dirpeek.git; cd dirpeek; .\install.ps1
```

`install.sh` puts `dirpeek` in `~/.local/bin` (set `PREFIX_BIN` to change it). `install.ps1` installs to `%LOCALAPPDATA%\dirpeek` and adds it to your user PATH. Or just run `./dirpeek` from the clone.

## Usage

```bash
dirpeek [path] [-o report.html] [--no-open]
```

- Click a folder to zoom in; click the breadcrumbs to zoom out.
- Hover for the full name, size and share of the current view.
- Sizes are real disk usage (allocated blocks); hard links are counted once and symlinks are not followed.

Scanning a whole home directory can take a couple of minutes.

## How it works

The script walks the tree, drops entries under 0.05% of the total (grouped as "small items") to keep the report small, and embeds the result as JSON in an HTML page with a squarified treemap written in plain JS. The report works offline and can be shared as a single file.

## License

MIT
