# Control Engineering

Editable activity sheets, original reference material, and reproducible Typst builds for the Control Engineering project.

## Activity sheets

The PDFs and page previews are generated from the Typst sources by GitHub Actions.

| Activity | PDF | Source |
|---|---|---|
| 04 | [PDF](build/pdf/activity-04.pdf) | [Typst](activities/activity-04/source/activity-04.typ) |
| 05 | [PDF](build/pdf/activity-05.pdf) | [Typst](activities/activity-05/source/activity-05.typ) |
| 06 | [PDF](build/pdf/activity-06.pdf) | [Typst](activities/activity-06/source/activity-06.typ) |
| 15 | — | [Typst](activities/activity-15/source/activity-15.typ) |

### Page previews

**Activity 04**

![Activity 04 preview](build/previews/activity-04/page-1.png)

**Activity 05**

![Activity 05 preview](build/previews/activity-05/page-1.png)

**Activity 06**

![Activity 06 preview](build/previews/activity-06/page-1.png)

Browse all generated pages in [build/previews](build/previews/).

## Repository layout

```text
.
├── activities/
│   ├── template.typ                 # shared page, typography, spacing and worksheet helpers
│   ├── activity-04/
│   │   ├── assets/
│   │   ├── originals/
│   │   └── source/
│   ├── activity-05/
│   │   ├── assets/
│   │   ├── originals/
│   │   └── source/
│   └── activity-06/
│       ├── assets/
│       ├── originals/
│       └── source/
├── assets/
│   └── fonts/arial-narrow/  # retained for comparison/rollback
├── build/
│   ├── pdf/
│   └── previews/
├── .github/workflows/
├── CORE_RULES.md
└── README.md
```

- `activities/template.typ`: shared worksheet layout and reusable helpers (`ans`, `header`, and `ruled`).
- `activities/activity-XX/source/`: activity-specific content; imports the shared template so layout changes apply consistently.
- `activities/activity-XX/originals/`: supplied DOCX, PDF, and page scans, retained as references.
- `activities/activity-XX/assets/`: images and diagrams used by that activity.
- `assets/fonts/`: shared fonts used by Typst builds.
- `build/`: generated PDFs and page-by-page PNG previews. Do not edit these by hand.

## Build process

Push changes to activity Typst sources or their assets on `main`, or run the **Build Typst activity sheets** workflow manually from the Actions tab. The workflow compiles the sources, publishes PDFs/previews under `build/`, and uploads a 30-day workflow artifact.

All activity sheets use A4 paper, 20 mm margins, and 12 pt Libertinus Serif, a font bundled with Typst. The template pins ascender/descender line-box edges to keep bold runs from changing line spacing.
