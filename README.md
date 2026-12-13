# Control Engineering

Typst source files, reference material, and reproducible builds for the Control Engineering project.

## Current rendered submission

**Experiment No. 10 — Test for Flash Point, Fire Point, and Acidity of Lubricants**

- [Open the complete PDF](build/pdf/experiment-10.pdf)
- [Browse all page previews](build/previews/experiment-10/)

[![Experiment 10 — first-page preview](build/previews/experiment-10/page-01.png)](build/pdf/experiment-10.pdf)

The preview above opens the complete PDF when clicked. The PDF and page images are generated from the Typst source by GitHub Actions and are committed under `build/` so they can be viewed directly in the repository.

## Source

- [Experiment No. 10 Typst source](activities/activity-15/source/activity-15.typ)
- [Experiment No. 10 figures and diagrams](activities/activity-15/assets/)

The directory name `activity-15` is retained for repository continuity; the document itself is **Experiment No. 10**.

## Archived submissions

Activities 04, 05, and 06 have already been submitted. Their source files, supplied originals, and supporting assets remain in `activities/` for reference, but they are no longer included in the current rendered output. Only Experiment No. 10 is published in `build/`.

## Repository layout

```text
.
├── activities/
│   ├── activity-04/                 # archived source and originals
│   ├── activity-05/                 # archived source and originals
│   ├── activity-06/                 # archived source and originals
│   ├── activity-15/
│   │   ├── assets/                  # Experiment 10 diagrams
│   │   └── source/activity-15.typ   # Experiment 10 source
│   └── template.typ
├── build/
│   ├── pdf/experiment-10.pdf
│   └── previews/experiment-10/      # one PNG per PDF page
├── .github/workflows/typst-build.yml
├── CORE_RULES.md
└── README.md
```

## Build process

The **Build Experiment 10** workflow compiles only `activities/activity-15/source/activity-15.typ`, renders each PDF page to PNG, and uploads a build artifact. Pull requests run the build for validation. A successful push to `main` also updates the committed PDF and page previews in `build/`.

The document uses A4 paper, Roboto, and 12 pt text throughout.
