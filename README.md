# Assignment Workspace

A subject-organized home for coursework, laboratory assignments, research papers, source documents, and reproducible outputs.

## Subjects

- [Control Engineering](subjects/control-engineering/README.md) — assignments, experiments, reusable worksheet layout, and the Francis turbine-governing research paper.

## Quick access

**Latest Control Engineering submission — Experiment No. 10**

- [PDF](build/control-engineering/assignments/experiment-10/pdf/experiment-10.pdf)
- [Page previews](build/control-engineering/assignments/experiment-10/previews/)
- [Typst source](subjects/control-engineering/assignments/experiment-10/source/experiment-10.typ)
- [Figures and diagrams](subjects/control-engineering/assignments/experiment-10/assets/)

[![Experiment 10 first-page preview](build/control-engineering/assignments/experiment-10/previews/page-01.png)](build/control-engineering/assignments/experiment-10/pdf/experiment-10.pdf)

## Repository structure

```text
.
├── subjects/
│   ├── README.md
│   └── control-engineering/
│       ├── assignments/
│       │   ├── activity-04/
│       │   ├── activity-05/
│       │   ├── activity-06/
│       │   └── experiment-10/
│       ├── research/
│       │   └── francis-turbine-governing/
│       └── templates/
├── shared/
│   └── assets/fonts/
├── _template/
├── build/
│   └── control-engineering/
├── .github/workflows/
├── CORE_RULES.md
└── README.md
```

## Working conventions

- Keep each subject's editable sources, supplied originals, and supporting assets together.
- Keep one authoritative source per document. Generated PDFs, previews, and QA reports belong under `build/<subject>/`.
- Put reusable subject-specific layouts in that subject's `templates/` directory. Put genuinely cross-subject resources in `shared/`.
- Use [the subject starter guide](_template/README.md) when adding another subject or assignment.
- Preserve supplied originals under each assignment's `originals/` directory; do not edit them in place.
- GitHub Actions validates and publishes the rendered outputs. See each workflow for its exact triggers and build scope.

## Rules

`CORE_RULES.md` remains at the repository root and governs all repository work. No Texeno workflow is used; GitHub is the source of truth.
