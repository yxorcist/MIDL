# MIDL

One boring study workflow for the whole year.

## Model

```text
GitHub = canonical editable source
dist/ = generated portable PDF tree
```

The repository keeps processed study material and the code/configuration needed to build it. Raw photographs, copied subjects, archival inputs and temporary reference documents do not belong in Git once conversion is complete.

## Canonical structure

```text
SUBJECT/
├── CM/
│   ├── style.typ
│   ├── 01_chapter-name/
│   │   ├── chapitre.typ
│   │   └── sessions/
│   │       ├── YYYY-MM-DD.typ
│   │       └── ...
│   └── 02_next-chapter/
│       ├── chapitre.typ
│       └── sessions/
├── TD/
│   ├── fiche01/
│   │   └── exercices/
│   │       ├── ex01.typ
│   │       └── ex02.typ
│   ├── fiche02/
│   │   └── exercices/
│   └── rappels/           # optional reusable reminders
└── TP/
    └── tp01/
        └── exercices/
            └── ex01.typ
```

**CM is chapter-oriented, with dated sessions as the canonical content. TD and TP are exercise-oriented.**

## First setup

Arch Linux:

```bash
sudo pacman -S git python typst neovim make rclone
git clone https://github.com/yxorcist/MIDL.git ~/MIDL
cd ~/MIDL
make shell-install
source ~/.zshrc
rclone config   # create a Google Drive remote named gdrive
midl doctor
```

## Install the `midl` shell command

The `midl` command is provided by `00_admin/shell/midl.zsh`. From the repository root, install it into Zsh with:

```bash
cd ~/MIDL
make shell-install
source ~/.zshrc
```

`make shell-install` adds this line to `~/.zshrc` if it is not already present:

```zsh
source '/absolute/path/to/MIDL/00_admin/shell/midl.zsh'
```

The shell file defines `midl` as a wrapper around:

```bash
python3 "$MIDL_ROOT/00_admin/midl.py"
```

and sets `MIDL_ROOT` automatically from the location of the shell file.

To install it manually instead of using `make shell-install`:

```bash
echo "source '$HOME/MIDL/00_admin/shell/midl.zsh'" >> ~/.zshrc
source ~/.zshrc
```

Verify the command is available:

```bash
type midl
midl help
midl doctor
```

If the repository is not located at `~/MIDL`, use its real path in the `source` line.

## Daily use

CM:

```bash
midl fvr cm      # open today's session in the latest chapter
midl fvr cm 1    # target chapter 1 explicitly
```

CM has no global `cours.typ`, `fragments/`, or global `sessions/`. Each chapter is a self-contained publication unit: `chapitre.typ` only aggregates the dated files in its own `sessions/`.

TD:

```bash
midl md td 2 6
# -> 01_methodes_discretes/TD/fiche02/exercices/ex06.typ
```

TP:

```bash
midl pn tp 1 3
# -> 06_prog_numerique/TP/tp01/exercices/ex03.typ
```

For the separate Logique TD numbering: `midl lg td 1 5`. Logique follows Méthodes discrètes but its TD exercises restart at 1.

Without the fiche/TP and exercise numbers, `midl` asks for them interactively. For CM, omitting the chapter selects the highest-numbered existing chapter.

Build all publishable Typst sources:

```bash
make
```

Remove all generated PDFs:

```bash
make clean
```

Generated PDFs are written under `dist/`, mirroring the source tree. CM builds produce chapter PDFs only; there is no giant full-course PDF.

## Subjects

| Shortcut | Subject | Types |
| --- | --- | --- |
| `md` | Méthodes discrètes | `cm td` |
| `al` | Algèbre linéaire | `cm td` |
| `si` | Systèmes d'information | `cm td tp` |
| `pa` | Programmation avancée | `cm tp` |
| `fvr` | Fonctions d'une variable réelle | `cm td` |
| `pn` | Programmation numérique | `cm td tp` |
| `en` | Anglais | `work` |
| `lg` | Logique | `td` |
| `cr` | Arithmétique et cryptographie | `td` |

## Google Drive mirror

Google Drive is intentionally separate from the build system.

The Drive layout is:

```text
MIDL/
├── INBOX/                  # unsorted incoming university documents
├── 01_methodes_discretes/  # static/original material
├── 02_algebre_lineaire/
├── 03_systemes_information/
├── 04_programmation_avancee/
├── 05_fonctions_variable_reelle/
├── 06_prog_numerique/
├── 07_anglais/
├── 08_logique/                 # sources issues des photos ; aucun TD officiel synchronisé
├── 11_cryptographie/       # sujets et ressources
└── dist/                   # generated PDFs
```

Normal commands:

```bash
make
make drive
midl inbox <file-or-folder>
```

Send any local file or directory straight to Google Drive `MIDL/INBOX/`:

```bash
midl inbox ~/Downloads/TD1.pdf
midl inbox ~/Downloads/photos_cours/
midl inbox *                    # batch all selected entries from the current directory
```

When several arguments come from the same local directory, `midl inbox` sends them with one batched `rclone` process instead of reconnecting once per item. Arguments from different parent directories are grouped into the minimum number of transfers while preserving the same INBOX destination layout.

`midl inbox` is destructive by design: after an item is successfully transferred to Google Drive, the local source is removed. If a selected directory becomes empty after upload, its empty directory tree is cleaned up as well.

- `make`: build changed PDFs into local `dist/`.
- `make drive`: build changed PDFs, then make Google Drive `MIDL/dist/` exactly match local `dist/`.

The default remote is `gdrive:MIDL/dist`, and `midl inbox` uses `gdrive:MIDL/INBOX`.

`midl doctor` is read-only. It checks the local toolchain, repository structure, TD/TP numbering gaps, broken Typst includes/imports, orphan CM files, source-confidence markers, PDF/build-state hygiene, and compiles every publishable Typst entry in a temporary directory. Missing `rclone`/`gdrive:` is reported as a warning because normal local study and builds do not depend on Drive.

After pulling changes to the shell integration, reload completion with:

```bash
source ~/.zshrc
```

The normal `make` command never requires rclone or Google Drive.
