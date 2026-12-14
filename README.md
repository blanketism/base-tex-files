# base-tex-files

The LaTeX class, packages and macros behind my solutions manuals:

- [Axler, *Linear Algebra Done Right*](https://github.com/blanketism/Axler-Solutions)
- [Dummit & Foote, *Abstract Algebra*](https://github.com/blanketism/Dummit-Foote-Solutions)
- [Folland, *Real Analysis: Modern Techniques and Their Applications*](https://github.com/blanketism/Folland-Solutions)

Upon request, I have made the repository public so that contributors to the manuals can build them locally, or any individuals interested in the design of the LaTeX setup can explore and use it. I have tried my best to make the setup as clear and modular as possible, so that it can be easily understood and adapted by others.

## Repository Content

| Folder | Contents |
| --- | --- |
| `.github/workflows/` | `test-manuals.yml` compiles every manual against every push to the default branch, every pull request and every manual run. This deploys nothing and ensures the setup works correctly with the latest changes. |
| `shared/` | Page layout, core packages and fixes, and the math macros (`math-commands/`) |
| `solution-manual/` | `blanketmanual.cls` and the packages it loads: exercise and solution boxes, the alternate-solutions appendix, lemmas, fonts, colors, and one theme per book in `themes/`. |
| `external/` | Code I didn't write (see [Credits](#credits)) |

## Usage

A manual starts with the book as a class option:

```latex
\documentclass[book-name]{blanketmanual}   % where book-name is axler, dummit, folland, or future supported books
\freemathon
```
To use the environments provided by `blanketmanual` without using my macros, adding the `nomacros` class option will skip loading the math macros from `shared/math-commands/`. However, themes still define their book's own notation (Axler's bold `\RR`, `\FF`, ..., D&F's `\cyc`).

### Math Subjects

Every manual gets the general macros and the letter-font shortcuts. The rest are split by subject, one package each in `shared/math-commands/`: `linear` (linear algebra), `algebra` (abstract algebra), `analysis` and `statistics`. Each theme loads only its book's subjects: Axler `linear`, D&F `algebra` and `linear`, Folland `analysis`. No two subjects define the same name: `\out` and `\inn` are $\operatorname{Out}$ and $\operatorname{Inn}$ in `algebra`, and `\os` and `\is` are the outer- and inner-measure stars ($\mu^\ast$, $\mu_\ast$) in `analysis`.

TeX has to find these files. Either clone this repo into a folder that's on your TeX search path (your local texmf tree), or clone it inside the manual as `mytexmf/` and set

```
TEXINPUTS=.:./mytexmf//:
```

That's what each manual's GitHub Actions workflow does. It checks out the default branch without pinning a commit, so a change here shows up in the next build of every manual.

### Palettes

The `palette` class option picks the colors: `orchid` (the default), `ocean`, `forest`, `ember`, or `charcoal` (dark mode).

```latex
\documentclass[axler, palette=charcoal]{blanketmanual}
```

To build another palette without editing the manual, pass the option on the command line:

```
pdflatex -jobname=axler-ladr-solutions-ocean "\PassOptionsToClass{palette=ocean}{blanketmanual}\input{axler-ladr-solutions}"
```

Each palette is a file in `solution-manual/palettes/` that sets five seed colors: `maincolor`, `specialcolor`, `personalcolor`, `paper` (the background) and `ink` (the text). Every other color is derived from them at `\begin{document}`, so redefining a seed in the preamble works too. A palette can change a derived color with `\blanketpaletteoverrides{...}`; see `blanket-palette-charcoal.sty`.

### Manuals Without Exercise Statements

For books whose exercise statements can't be reprinted, the theme loads `blanket-noexercise`. Solutions are then headed by the book's number, `\begin{sol}{N.M.K}` (`{N.K}` in Folland, whose exercises are numbered through each chapter), appendix entries use `altsol`, and the statement environments (`exercise`, `\appendixex`) and `altproof` give an error. The D&F and Folland themes do this.

### A Note on freemath

`blanket-fonts.sty` loads [freemath](#credits). After `\freemathon`, any run of two or more letters in math mode becomes the command of that name, if one exists: `fr ab` is `\fr ab`, `x inv` is `x\inv`, `abs{x}` is `\abs{x}`. Runs that would collide with products of variables (`TT`, `QQ`, `xi`, `gg`, `id`, `ip`, and the fraktur shortcuts like `DF`) are blacklisted, so they stay as letters. The macros still work with a backslash.

`\widebar` (and `\bar`, which is redefined to it) and `\ubar` are fitted to italic letters and work with freemath on: `widebar{\mu}` and `ubar{\mu}`.

When writing a product of variables, put spaces between the letters (`T v`, `g x g\inv`). Then it can't turn into a command if one with that name is added later.

## Credits

- **`external/freemath.sty`** is an unmodified copy of freemath v1.2 by plante, under the LPPL 1.3c. Its own notice is at the end of the file.
- **`external/widebar-notmine.sty`** is adapted from Hendrik Vogt's answer to [*Can I get a \widebar without using the mathabx package?*](https://tex.stackexchange.com/questions/16337/can-i-get-a-widebar-without-using-the-mathabx-package) on TeX Stack Exchange, used under [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/). I added `\widebarlower`, which pulls the bar down slightly. The adapted file is also under CC BY-SA 3.0.

## License

My files in this repository may be distributed and/or modified under the conditions of the LaTeX Project Public License, either version 1.3c of this license or (at your option) any later version. The latest version of this license is in https://www.latex-project.org/lppl.txt and version 1.3c or later is part of all distributions of LaTeX version 2008 or later. A copy is in [LICENSE](LICENSE).

This work has the LPPL maintenance status `maintained`. The Current Maintainer of this work is blanketism, and you may reach me in the issues of this repository.

Copyright © 2026 blanketism

This work consists of all files in this repository except those in `external/`, which keep their own licenses (see [Credits](#credits)).
