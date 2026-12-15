# Final Requirement research paper

This is the individual MEENG415/MEENG416 Control Engineering research paper for [assignment issue #35](https://github.com/Afthen/Control-Engineering/issues/35).

## Scope

The paper uses the assignment's exact title, **Application of Control Engineering Principles in Mechanical Engineering Systems**, and develops a focused case study of the electro-hydraulic governing system of a conventional reservoir-based Francis hydroelectric generating unit.

The mathematical model is a simplified local linearization, not a plant-specific governor design. Islanded speed regulation and grid-connected droop response are treated as distinct operating modes. No plant-specific performance data or parameters are invented.

## Source and outputs

- Typst source: \`final-requirement.typ\`
- Reproducible build: \`build.sh\`
- PDF: \`build/control-engineering/research/final-requirement/pdf/final-requirement.pdf\`
- Page previews: \`build/control-engineering/research/final-requirement/previews/\`
- Extracted text: \`build/control-engineering/research/final-requirement/text/final-requirement.txt\`
- Embedded-font report: \`build/control-engineering/research/final-requirement/text/final-requirement-fonts.txt\`

## Formatting and build

The document uses A4 paper, 2 cm page margins, a 1 cm inset page border, Roboto at 12 pt with 50% stretch, and a filled six-cell identity/course/date table. Ordinary text uses one size; emphasis and structural hierarchy use bold and paragraph organization.

The build requires Typst, Poppler utilities, and the Roboto font. From the repository root:

\`\`\`bash
bash subjects/control-engineering/research/final-requirement/build.sh
\`\`\`

The build compiles the source, verifies the embedded font, checks required assignment sections and citation identifiers, renders every page, and verifies that the preview count matches the PDF page count.

## Technical model boundaries

- The governor actuator is represented by a first-order approximation.
- The classical rigid-water-column turbine transfer function is evaluated around a stated operating point.
- The generator swing equation is used for the islanded frequency-response loop.
- Grid-connected primary response is represented through permanent droop; system-frequency dynamics require an appropriate network equivalent.
- Gate position/rate limits, hydraulic transients, long-penstock wave travel, and reservoir water availability remain operating constraints.

## GitHub Actions

The dedicated workflow \`.github/workflows/build-francis-turbine-paper.yml\` builds the paper on pushes to its candidate branches, on pull requests targeting \`main\`, and by manual dispatch. It installs Roboto and Poppler, runs \`build.sh\`, and uploads the PDF, previews, extracted text, and font report. Generated outputs are published to the candidate branch after a successful push build. The Experiment 10 workflow remains separate.
