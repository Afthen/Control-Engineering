# Francis turbine governing research paper

This directory contains the source and reproducible build procedure for the individual Control Engineering research paper required by [assignment issue #35](https://github.com/Afthen/Control-Engineering/issues/35).

## Scope

The paper studies the electro-hydraulic turbine-governing system of a conventional reservoir-based hydroelectric generating unit with a Francis reaction turbine and synchronous generator. It emphasizes the mechanical plant (waterway, water inertia, wicket gates, hydraulic servomotor, turbine runner, shaft, and generator) and the control-engineering concepts required by the assignment.

The mathematical model is a simplified, local linearization. It is not a plant-specific governor design or a substitute for a validated nonlinear model. Islanded speed regulation and grid-connected droop response are presented as distinct operating modes.

## Source and outputs

- Source: `francis-turbine-governing.typ`
- Build script: `build.sh`
- PDF output: `build/control-engineering/research/francis-turbine-governing/pdf/francis-turbine-governing.pdf`
- Page previews: `build/control-engineering/research/francis-turbine-governing/previews/`
- Extracted text: `build/control-engineering/research/francis-turbine-governing/text/francis-turbine-governing.txt`
- Embedded-font report: `build/control-engineering/research/francis-turbine-governing/text/francis-turbine-governing-fonts.txt`

## Reproducible build

The build requires Typst, Poppler utilities (`pdfinfo`, `pdftoppm`, `pdftotext`, and `pdffonts`), and Typst's built-in Libertinus Serif default font.

From the repository root:

```bash
bash subjects/control-engineering/research/francis-turbine-governing/build.sh
```

The script compiles the Typst source, verifies that the PDF uses Typst's default Libertinus Serif font, checks the required assignment sections and key DOI strings in extracted text, renders every PDF page to PNG, and checks that the preview count matches the PDF page count.

## Technical model boundaries

- The governor actuator is represented by a first-order approximation.
- The classical rigid-water-column turbine transfer function is evaluated around a stated operating point.
- The generator swing equation is used for the islanded frequency-response loop.
- Grid-connected primary response is represented through permanent droop; system-frequency dynamics require an appropriate network equivalent.
- Gate position/rate limits, hydraulic transients, long-penstock wave travel, and reservoir water availability remain operating constraints.

## GitHub Actions build

The dedicated workflow at `.github/workflows/build-francis-turbine-paper.yml` builds this paper on pushes to the candidate branch and on pull requests targeting `main`. It installs Typst and Poppler utilities, runs `build.sh`, and uploads the PDF, page previews, extracted text, and font report as an artifact. On a successful push to `research/issue-35-hydroelectric-governing`, it commits those generated outputs under `build/control-engineering/` to this candidate branch only. Pull-request builds do not write generated files. The workflow does not modify or replace the Experiment 10 build workflow.
