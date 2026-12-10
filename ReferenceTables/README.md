# ReferenceTables

Standalone reusable LaTeX template for technical reference books. Copy this directory into a new project; build from its root using `latexmk -pdf main.tex` or pdfLaTeX in Overleaf. Select `printmono` for monochrome printing. All sample data are illustrative.

## Files
- technicaltables.cls: generic layout, nonfloating table headings, cross-references, CSV import, drawing and plot styles.
- main.tex: document assembly.
- config.tex: metadata and optional localized labels.
- notation.tex: empty starting point for subject-specific symbols.
- examples/demo.tex and data/demo.csv: removable demonstrations.

## Interface
`\TTsection{title}`, `\TTtable[source]{label}{title}`, `\TTref{label}`, `\TTgeometry{drawing}{parameters}`, `\TTparameters{content}`, `\TTrequirements{content}`, `\TTformula{math}`, `\TTnote{content}`, `\TTsource{content}`, `\TTcsv[options]{path}`, `\TTth{heading}`, `\TTrowshade`.

Use tabularx with L/C/R, longtable for repeated headers, booktabs, siunitx and landscape pages. TikZ styles have prefix tt; PGFPlots style is tt plot. No external fonts or shell escape required.

This folder is the frozen reusable baseline; subject-specific changes belong outside it.
