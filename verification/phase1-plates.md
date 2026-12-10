# Phase 1 audit — Plates

## 1. Scope and source inventory

Institute reference PDF D.2–D.20 (T2–13), supplied in the conversation. T1 and T14 onward are not part of this phase.

| Source | Content | New representation |
|---|---|---|
| T2 D.2 | Six rectangular support cases; uniform pressure | Two groups of three |
| T3 D.3–5 | Nine Pieper/Martens support/restraint subtables | Three pages, finite and limiting rows |
| T4 D.6 | Sinusoidal edge moment | Table and native plots, linear connection of original sample points |
| T5–6 D.7–8 | Five circular plate load cases | Forces and deformations grouped by case |
| T7–8 D.9–10 | Four annular plate load cases | Forces and deformations grouped by case |
| T9–13 D.11–20 | Ten numeric load cases | One original case per page, original coefficients/scaling |

## 2. Exam comparison (11 supplied exams)

| Exam | Relevant finding |
|---|---|
| H20 | No direct use of T2–13 identified; rotationally symmetric shell system is later scope. |
| F21 | Task 3 rectangular plate is Reissner–Mindlin FEM; not a T2–13 lookup problem. |
| F22 | Task 3, solution p. 9: explicit T11 and T10 lookup for force method. |
| H22 | Task 3 sinusoidally distributed surface load; different from T4 sinusoidal boundary moment, so no substitution. |
| F23 | Task 3: rotationally symmetric plate differential equation, analytical displacement and support moment. |
| H23 | Task 3: rotationally symmetric plate differential equation, displacement/support moment and qualitative diagrams. |
| F24 | Task 3 Reissner–Mindlin FEM; outside scope. |
| H24 | Task 3 rotationally symmetric plate differential equation, nu=0. |
| F25 | Task 3 Reissner–Mindlin FEM; outside scope. |
| H25 | Task 3 pp. 8–10: analytical differential equation; explicit alternative using T7 for shear. |
| F26 | Task 3 rectangular plate discretization; not replaced by T2–13. |

Direct lookup reproduction: F22 at beta=2, a=5 m, K=8789.06 kNm.
T11 D.15/D.16 deflection coefficients 2.82191 and 1.57191 enter with opposite signs in the exam: delta10=(2.82191−1.57191)×75×25/8789.06 ≈ 0.26667 m. T10 D.13 unit-load coefficient 2.96091 gives delta11=2.96091×125/8789.06 ≈ 0.04211 in consistent unit-load notation. X1≈−6.333 kN/m. Preserve this two-state sequence, do not introduce a combined coefficient. H25 T7 alternative: q_r(5)=−5(25−6.25)/(2×5)−20×2.5/5=−19.375 kN/m. This confirms separate contributions and zero shear from the moment case.

## 3. Optimization and notation

Navigator first; explicit source tags, common thickness t and Poisson ratio nu, point force P0 distinct from circumferential P. Preserve a and b because the original normalizations depend on them, but define a as support radius for annular cases. Explicit note: inner-supported analytic T7–8 positive P is upward, numeric T10 downward. T9–13 only for nu=0.2. Retain kappa_1 and kappa_2 from the source; no new shorthand. No additional combined cases justified by the exam sample.

## 4. Implementation

All cases in native LaTeX/TikZ/PGFPlots; 37 CSV files. T2/T9–13 read CSV directly; T3–4 inline representations were generated from the same transcription, so changing CSV alone does not update those blocks. T4 curve shape between original samples is linear interpolation, not a new analytical solution. P.1–P.25 is project numbering, while source numbers remain explicit.

## 5. Verification

- Source table inventories and extracted values checked against the supplied PDF text and source sketches.
- T9–13: 192 rows, 1,248 moment/deformation coefficients. Independent numerical solution of the Kirchhoff axisymmetric plate ODE (regular center or annular boundary conditions, appropriate jump at ring/patch radius). All coefficients reproduced within half the last printed decimal digit, plus 1e-8 numerical tolerance.
- T5–8: 4,440 sampled scalar comparisons between manually transcribed algebra and independent boundary-value solutions at normalized reference radius and stiffness, for nu=0, 0.2, 0.3, 0.45; no discrepancies at 1e-8 relative/absolute tolerance. This is a sampled mathematical check, not an automatic proof of all TeX formulas.
- T2–4: transcription and layout checks; no independent recomputation of the full Stiglat/Wippel or Pieper/Martens coefficient families.
- Full project compiled with latexmk, 23 pages; final LaTeX log has no overfull/underfull boxes or unresolved reference warnings; page overview visually reviewed.
- No complete re-solution of every exam; checks focus on actual table use and relevant mechanics.

## 6. Review gate

Phase 1 is a review draft. Before locking it, review page density and lookup speed, especially the rectangular tables and the separate analytical cases. The new document is 23 pages versus 19 original Plates pages: added navigator and larger layout. Do not start Phase 2 until review. The ReferenceTables subtree is frozen.
