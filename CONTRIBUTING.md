# Contributing to ARA 4090 Planner

Thank you for helping improve this local-first, trilingual party decoration
agent. Contributions in English, Português, or Español are welcome.

## Before you start

- Open an issue for large changes so the scope can be agreed first.
- Keep the app usable without an account or a server; user data stays in the
  browser unless an export is explicitly requested.
- Update all three languages (EN/PT/ES) when changing user-facing text.

## Development

```sh
crystal spec
crystal run src/demo.cr
node tests/run.mjs
```

- Crystal is the primary language: keep core logic in `src/ara4090.cr` and
  cover changes in `spec/ara4090_spec.cr`.
- Keep `index.html` self-contained and accessible (labels, focus states, and
  sufficient contrast).
- Use clear, detailed commit messages that explain what changed and why.

## Pull requests

Describe the change, link the issue when there is one, and confirm that the
Crystal specs and the Node checks pass. Screenshots help for visual changes.
