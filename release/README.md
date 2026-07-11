# Release staging

Do not commit the vendor-derived CAP to Git history. To prepare `3854-r1` locally:

1. Copy `FINAL_3854_ACTIVE_RPL_FCH_SPREAD_UNLOCK.CAP` into this directory.
2. Run `../scripts/verify-checksum.ps1` against `../checksums/SHA256SUMS`.
3. Create a GitHub Release tagged `3854-r1` and mark it pre-release until a second tester reports success.
4. Attach the CAP and a copy named `SHA256SUMS` from `checksums/SHA256SUMS`.
5. Paste the matching section from `CHANGELOG.md` into the release notes.

If redistribution permission is uncertain, attach neither vendor firmware nor vendor tools. Publish only the documentation and a reviewed patching workflow.
