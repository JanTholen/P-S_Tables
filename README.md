# P-S Tables

A reusable LaTeX template for technical reference tables. Layout and subject matter are deliberately separate. This first stage implements the template only, not the institute's Plates & Shells tables.

## Build

Open the repository root in Overleaf (select main.tex and pdfLaTeX), or run:

    latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex

Use a current TeX Live or MiKTeX distribution with latexmk, PGF/TikZ, PGFPlots, siunitx and standard LaTeX packages. Run from the repository root. The build requires no shell escape or external fonts. Use the monochrome class option for black-and-white printing.

## Structure

- technicaltables.cls: reusable, subject-independent class (page layout, table headings, styles, CSV import, drawing conventions).
- config.tex: project metadata and localized labels.
- notation.tex: subject-specific symbol macros.
- main.tex: assembly and chapter order.
- examples/demo.tex and data/demo.csv: removable template preview and synthetic data.
- chapters/: reserved content modules, not yet populated.
- CHANGELOG.md: record structural, notation and verified technical changes.

## Authoring interface

| Command | Purpose |
|---|---|
| TTsection{title} | Topic heading and running header |
| TTtable[source]{label}{title} | Non-floating numbered reference table, source provenance and list-of-tables entry |
| TTref{label} | Cross-reference to a table |
| TTgeometry{drawing}{parameters} | Two-column drawing and parameter area |
| TTparameters{content} | Parameter block |
| TTrequirements{content} | Validity conditions |
| TTformula{math} | Highlight a principal equation (math without delimiters) |
| TTnote{content} | Compact note |
| TTsource{content} | Explicit source reference |
| TTcsv[options]{path} | Native CSV table; preserves strings by default |

Use tabularx with L/C/R for elastic columns, longtable with repeated headers for multipage tables, booktabs for rules, siunitx for units, and landscape for wide pages. TikZ styles: tt geometry, tt body, tt load, tt displacement, tt axis, tt dimension, tt support, tt centerline, tt extension and tt label. PGFPlots style: tt plot.

## Reuse

Copy technicaltables.cls to a new project (or keep it as a shared local class). Copy main.tex/config.tex as starting points, replace metadata and notation, remove the demo input, and input new chapter files. Table labels must be unique. Metadata and block labels can be redefined in config.tex. Sources are explicit and independent of the new sequential table numbering.

## Content policy for the P&S project

1. Preserve all original cases, signs, assumptions, coefficients and traceable source references.
2. Keep the exam solution sequence: individual load and unit-load contributions, superposition and compatibility.
3. Introduce shorthand only for repeatedly used factors with demonstrated savings; otherwise retain full formulas.
4. Keep thickness notation consistent (t), but verify each original radius, angle and normalization before changing symbols.
5. Record any correction or extension in CHANGELOG.md; do not silently change mechanics.
6. FEM belongs to a separate formula collection.

The preview is not an exam reference. Technical content will be implemented and verified chapter by chapter.
