# Assignment Workspace

Subject-organized coursework, laboratory assignments, research, source documents, and reproducible outputs.

## Subjects
- [Control Engineering](subjects/control-engineering/README.md) — Activities 04–06 and Final Requirement.
- [ME Lab 2](subjects/me-lab-2/README.md) — Activity 15 / Experiment 10.

## Control Engineering — Final Requirement
- [PDF](build/control-engineering/research/final-requirement/pdf/final-requirement.pdf)
- [Page previews](build/control-engineering/research/final-requirement/previews/)
- [Typst source](subjects/control-engineering/research/final-requirement/final-requirement.typ)
- [Build and technical notes](subjects/control-engineering/research/final-requirement/README.md)

## ME Lab 2 — Activity 15 / Experiment 10
- [PDF](build/me-lab-2/assignments/experiment-10/pdf/experiment-10.pdf)
- [Previews](build/me-lab-2/assignments/experiment-10/previews/)
- [Typst source](subjects/me-lab-2/assignments/experiment-10/source/experiment-10.typ)
- [Figures](subjects/me-lab-2/assignments/experiment-10/assets/)

[![Experiment 10 preview](build/me-lab-2/assignments/experiment-10/previews/page-01.png)](build/me-lab-2/assignments/experiment-10/pdf/experiment-10.pdf)

## Structure
```text
subjects/
  control-engineering/assignments/activity-04..06/
  control-engineering/research/final-requirement/
  me-lab-2/assignments/experiment-10/
shared/assets/fonts/
_template/
build/{control-engineering,me-lab-2}/
.github/workflows/
CORE_RULES.md
```

Keep authoritative sources, supplied originals, and supporting assets with their subject. Generated PDFs, previews, and QA reports belong under `build/<subject-slug>/`. GitHub Actions validates and publishes rendered outputs. `CORE_RULES.md` governs repository work. GitHub is the sole source of truth; Texeno is not used.
