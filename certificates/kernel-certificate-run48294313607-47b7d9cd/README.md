# Official CI kernel certificate: run 48294313607 on commit 47b7d9cd

`kernel-certificate-run48294313607.zip` is the GitHub Actions artifact `kernel-certificate`
(artifact id 16279928110) from the push run of the workflow "Kernel certificate":

- Run: https://github.com/BenFrohman/frohmanian-symplectic-tether-may-form/actions/runs/48294313607 (conclusion: success)
- Commit: 47b7d9cd7d9ee59ee3a3444c4627b1eceb83fd29 (fresh-public, "Merge pull request #8 from BenFrohman/ci/paper-pdf")
- Run date: 2026-12-09 05:43 CT (11:43 UTC)
- Artifact expires on GitHub: 2027-03-09
- Zip SHA-256: 8337c20cdee920722f81c7782c7b5d4d5fd3fbbbcbe5904c16de76b7249b035c

The zip is committed byte-for-byte as GitHub produced it (downloaded from the artifact API; its
members were checked against `gh run download` of the same artifact). The Lean sources, lakefile,
lake-manifest.json and lean-toolchain at 47b7d9cd are identical to those on `fresh-public` when this file was added.

Contents (8 files, unmodified; SHA-256 of each in `SHA256SUMS.txt`):
KernelCertificateAudit.lean, axioms.raw.txt, axioms.txt, build.log, environment.txt, leanchecker.txt, modules.txt, sorry-scan.txt.

Result lines, quoted from the files:
- environment.txt: `lean-toolchain: leanprover/lean4:v4.30.0-rc1`
- build.log: `Build completed successfully (2683 jobs).`
- sorry-scan.txt: `RESULT: 0 hits`
- axioms.txt: `AUDIT PASS: 387 theorems in 23 modules depend only on propext, Classical.choice, Quot.sound (or on no axioms)`
- leanchecker.txt: `RESULT: 24 of 24 modules replayed through the kernel, 0 failures`

Why a zip and not the extracted files: the artifact's generated `KernelCertificateAudit.lean`
has no module header and is not a built module, so committing it extracted would put an
unbuilt `.lean` file in the tree. The zip keeps every artifact file exactly as CI produced it.

The older certificate files elsewhere in certificates/ (run 43937821907) are unchanged and kept as history.
