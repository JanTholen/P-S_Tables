# P-S Tables

Technical reference tables for Plates & Shells. Phase 1 (Plates) is ready for layout and technical review; the later 2D Shells and Shells chapters have not been implemented.

## Reusable template (frozen)

[ReferenceTables/](ReferenceTables/) is a self-contained, subject-neutral copy of the original LaTeX template. Compile its own main.tex from that directory. Do not edit it for this project: the active project uses the separate root technicaltables.cls, config.tex and notation.tex.

## Build the active reference work

Run from the repository root:

```sh
latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex
```

The document uses native LaTeX, TikZ, PGFPlots and CSV files. No images of the original tables are embedded. English terminology follows the exams; every table heading includes the original source table/page. See [Phase 1 audit](verification/phase1-plates.md).

## Structure

- chapters/plates.tex: navigator, notation and submodule inputs
- chapters/plates/rectangular.tex: T2–4
- chapters/plates/analytical-axisymmetric.tex: T5–8
- chapters/plates/numerical-axisymmetric.tex: T9–13
- data/plates/: extracted numerical data (T2 and T9–13 are read directly; T3–4 additionally have inline generated representations for special rows and diagrams)
- verification/: source and technical review notes
- ReferenceTables/: frozen generic template

No FEM tables or alternative complete solution methods are included. Keep individual load cases, unit-load states and superposition steps identifiable. New shorthand requires demonstrated repeated use; none has been introduced in Phase 1.
