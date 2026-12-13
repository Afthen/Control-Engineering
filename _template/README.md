# Adding a subject or assignment

## Add a subject

1. Create `subjects/<subject-slug>/README.md`.
2. Add `assignments/`, `research/`, and `templates/` only as needed.
3. Register the subject in `subjects/README.md` and the root `README.md`.
4. Store generated files under `build/<subject-slug>/`.
5. Add or extend a focused GitHub Actions workflow when automated rendering or validation is required.

## Add an assignment

Use this layout:

```text
subjects/<subject-slug>/assignments/<assignment-id>/
├── source/
├── assets/
└── originals/
```

- Keep the editable source in `source/`.
- Keep images, diagrams, and other referenced working assets in `assets/`.
- Keep supplied DOCX/PDF scans and page captures unchanged in `originals/`.
- Use stable, descriptive file names that reflect the actual assignment or experiment number.
- Store generated PDFs, page previews, extracted text, and QA reports under the matching path in `build/<subject-slug>/`.
- Update relative imports and asset paths if a source is moved. Verify the complete build after path changes.

## Reusable resources

- Put subject-specific layouts and macros in `subjects/<subject-slug>/templates/`.
- Put cross-subject fonts, scripts, and reusable resources in `shared/`.
- Do not create a second editable copy of an existing source merely to preserve an obsolete path.
