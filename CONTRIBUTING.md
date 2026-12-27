# Contributing to ARA 5215

Thank you for helping improve ARA 5215, the Planner for metal recycling.

## Principles
- Keep everything trilingual: user-facing text in English, Português (Brasil) and Español.
- Keep it local-first: data stays in the browser; do not add accounts, tracking or server storage.
- Keep the Crystal core (`src/ara5215.cr`) and the web interface behaviour in sync.

## Before submitting
Run the test suites and make sure they pass:

```sh
crystal spec
node tests/run.mjs
```

## Changes
- Use small, focused commits with messages that name the content changed.
- Update `README.md`, `README.pt-BR.md` and `README.es.md` together when behaviour changes.
- Note user-visible changes in `CHANGELOG.md`.
