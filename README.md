# Assignment Workspace

Subject-organized coursework, laboratory assignments, research, source documents, and reproducible outputs.

## Subjects
- [Control Engineering](subjects/control-engineering/README.md) — Activities 04–06 and Final Requirement.
- [ME Lab 2](subjects/me-lab-2/README.md) — Experiments 1–7 and Experiment 10.

## ME Lab 2 — Experiments 1–7
| Experiment | Report | Editable source |
|---|---|---|
| 1 | [Coefficient of velocity from jet trajectory](subjects/me-lab-2/assignments/experiment-1/source/experiment-1.typ) | Typst |
| 2 | [Coefficient of discharge under constant head](subjects/me-lab-2/assignments/experiment-2/source/experiment-2.typ) | Typst |
| 3 | [Coefficient of discharge under varying head](subjects/me-lab-2/assignments/experiment-3/source/experiment-3.typ) | Typst |
| 4 | [AC trainer technical report](subjects/me-lab-2/assignments/experiment-4/source/experiment-4.typ) | Typst |
| 5 | [Energy levels and energy conversion](subjects/me-lab-2/assignments/experiment-5/source/experiment-5.typ) | Typst |
| 6 | [Fire-tube boiler heating surface](subjects/me-lab-2/assignments/experiment-6/source/experiment-6.typ) | Typst |
| 7 | [Boiler operation and maintenance](subjects/me-lab-2/assignments/experiment-7/source/experiment-7.typ) | Typst |

The shared report layout is [lab-report.typ](subjects/me-lab-2/templates/lab-report.typ). Run subjects/me-lab-2/build-experiments.sh from anywhere inside the repository to compile Experiments 1–7 and generate PDFs, page previews, extracted text, and font reports under build/me-lab-2/.

## Control Engineering — Final Requirement
- [PDF](build/control-engineering/research/final-requirement/pdf/final-requirement.pdf)
- [Page previews](build/control-engineering/research/final-requirement/previews/)
- [Typst source](subjects/control-engineering/research/final-requirement/final-requirement.typ)
- [Build and technical notes](subjects/control-engineering/research/final-requirement/README.md)

## ME Lab 2 — Experiment 10
- [PDF](build/me-lab-2/assignments/experiment-10/pdf/experiment-10.pdf)
- [Previews](build/me-lab-2/assignments/experiment-10/previews/)
- [Typst source](subjects/me-lab-2/assignments/experiment-10/source/experiment-10.typ)
- [Figures](subjects/me-lab-2/assignments/experiment-10/assets/)

## Structure
    subjects/
      control-engineering/assignments/activity-04..06/
      control-engineering/research/final-requirement/
      me-lab-2/templates/lab-report.typ
      me-lab-2/assignments/experiment-01..07/
      me-lab-2/assignments/experiment-10/
    shared/assets/fonts/
    _template/
    build/{control-engineering,me-lab-2}/
    .github/workflows/
    CORE_RULES.md

Keep authoritative sources, supplied originals, and supporting assets with their subject. Generated PDFs, previews, extracted text, and QA reports belong under build/<subject-slug>/. GitHub is the source of truth; Texeno is not used.
