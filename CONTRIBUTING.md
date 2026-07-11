# Contributing

Contributions that improve testing evidence, documentation, checksum tooling, or reproducibility are welcome.

## Ground rules

- Never submit vendor firmware binaries, signing keys, secrets, board-unique dumps, or tools without clear redistribution permission.
- Do not label a firmware image stable without hardware test evidence and a recovery plan.
- Preserve exact hashes and distinguish observation from inference.
- Keep changes scoped to this exact motherboard and base BIOS.
- Do not provide instructions that bypass platform security for unrelated purposes.

## Reports

Use the provided issue forms. A compatibility report should include the template from `docs/TESTING.md`; a bug report should include the exact release hash and recovery outcome.

## Pull requests

Explain the motivation, files changed, evidence, and validation performed. For firmware logic changes, include stock/modded hashes, decoded IFR before/after, the exact formset and opcode/condition affected, parser results, and hardware test results. Do not attach a CAP to a pull request.

