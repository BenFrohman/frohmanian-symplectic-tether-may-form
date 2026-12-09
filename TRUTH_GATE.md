# TRUTH GATE — the GOD gate. Read this first.

Author: Benjamin Stanley Frohman. This file is the root instruction for every person and every
automated agent (every bot) that touches this repository. Load it before any other file.

**Only truth and honest, kernel-proved theorems pass this gate. Nothing from this repository is
published, released, deposited on Zenodo, cited or claimed unless the `truth-gate` check is green
on the exact commit being cited.** That is why it is the GOD gate: it sits above every other
check, and no other green check can stand in for it.

## The issue this gate fixes

A paper states its claim in English. Lean can only prove `formal_claim ↔ paper_claim` once
`paper_claim` is itself written in Lean. If `paper_claim` were simply *defined to be*
`formal_claim` (or an alias of it, or something that unfolds to it), the theorem
`intended_correspondence` would be `Iff.rfl`: it would be empty and prove nothing about the
paper. A green certificate could then "certify" a statement different from the one the paper
makes (drift), whether by accident or by an injected instruction.

## The fix rule (binding, permanent)

1. `paper_claim` is an **independent Lean transcription of the paper's exact claim**, written in
   the paper's own terms, with every hypothesis the paper states. The verbatim English quote,
   the paper path, its sha256 and the section are recorded in the doc comment of
   `Semantics.lean` **and** in this file (below).
2. `paper_claim` must **not** be defined as, reference, or trivially alias `formal_claim`.
3. `intended_correspondence : formal_claim ↔ paper_claim` must have a **substantive proof**. It
   may not be `Iff.rfl`, `rfl`, `exact Iff.rfl` or similar, and it may not use the main theorem
   (it is a statement-level equivalence, not "both sides happen to be provable").
4. `formal_claim` is exactly the statement of the repository's main theorem, and
   `paper_claim_holds` is the main theorem transported across the correspondence.
5. Only `propext`, `Classical.choice` and `Quot.sound`. No `sorry`, `admit`, `native_decide` or
   new `axiom` anywhere outside the draft directories in `TRUTH_GATE.lock`.
6. If the paper's English claim cannot be faithfully transcribed, or is not what Lean proves,
   the gate stays **red** and the mismatch is reported. Never patch over it: never weaken
   `paper_claim`, drop a hypothesis, or redefine it to match the formal side. If the
   formalization drifted, rewrite the formalization so it transports across the lock again.
7. Open problems stay hypotheses. No Millennium Prize problem is claimed solved; the gate only
   ensures the certificate proves precisely the locked claim and nothing else.
8. The locked region of `Semantics.lean`, the quote and `TRUTH_GATE.lock` change only with the
   author's explicit sign-off, as a PR that says "new lock" in its title.
9. Commits are authored by Benjamin Stanley Frohman only, with no AI co-author trailers. No
   force-push and no history rewriting.

## What `scripts/verify-lock.sh` checks mechanically

* `lake build` succeeds, with no `sorry` warning outside the draft directories;
* no `sorry` / `admit` / `native_decide` / `axiom` token outside the draft directories
  (comments and strings excluded);
* `Semantics.lean` has `PAPER_PATH`, `PAPER_SHA256`, `PAPER_SECTION` and a verbatim
  `PAPER_QUOTE`; the hash matches the paper file and the quote occurs in it; this file carries
  the same path, hash and quote;
* the lock region hash matches `TRUTH_GATE.lock`;
* `paper_claim`'s body does not mention `formal_claim`; the correspondence is not proved by
  `Iff.rfl`/`rfl`;
* in Lean: the bodies of `formal_claim` and `paper_claim` differ, the two are not
  definitionally equal, the correspondence proof does not reach the main theorem, the main
  theorem's statement is `formal_claim`, `paper_claim_holds` goes through the correspondence,
  and `#print axioms` shows only the three standard axioms.

What it cannot check: whether the transcription is the right reading of the English. That
reading is fixed once, in writing, below and in `Semantics.lean`, and is the author's sign-off.

## Running the gate locally

```
lake exe cache get
bash scripts/verify-lock.sh
```

Reports are written to `truth-gate-report/`.

## Failure classes (what a red Truth Gate means)

A red Truth Gate is not automatically a math failure. Since 2026-11-17, `scripts/verify-lock.sh`
runs every phase even after one fails. `scripts/truth_gate_classify.py` then sorts each failure
into exactly one class and prints a `TRUTH GATE VERDICT` block at the end of the log. The block
also goes to the job summary and to `truth-gate-report/classification.json`.

This exists because of frohmanian-tether-sdiff PR #13 (run 44039231121). That PR changed only CI,
but its merge ref was built on a main whose lock still had the old `paper_claim` form. The gate
printed `TRUTH GATE FAIL: this lock is NOT certifying` and `TRUTH GATE STATIC FAIL`, which read like
a proof failure, though every kernel check was green.

| Class | Raised by | What the verdict prints | What fixes it |
|---|---|---|---|
| **KERNEL/PROOF** | `lake build` fails; `sorry`/`admit`/`native_decide`/`axiom` outside the draft dirs; nonstandard axioms; a missing or ill-typed locked declaration; `intended_correspondence` fails to check | `KERNEL/PROOF FAILURE (a proof does not check)` and `This is a proof failure`, with the failing lines | Fix the proof. **This is the only class ever described as a proof failure.** |
| **LOCK-FORM** | `paper_claim` reuses a repository Prop or definition; a vacuous alias of `formal_claim`; an `rfl` correspondence; a partial lock; a lock marked `"certifying": false`; an edited lock region; missing `PAPER_*` fields | `LOCK-FORM: lock wording/form problem, not a math failure`, each offending identifier with `file:line` in the Semantics file and the `file:line` of its repository declaration, then the independent transcription that is required | Rewrite the paper side from the paper's own definition, in the paper's symbols, and prove `intended_correspondence` with real reasoning. A new lock needs the author's sign-off. |
| **PAPER-HASH** | the paper's sha256 differs from the lock | `PAPER-HASH: the paper changed after the lock (not a math failure)`, the commit whose bytes match the lock, every changed line, whether only copyright/license/attribution lines changed, and whether the locked quote is still verbatim | If the edit is intended, update `paper_sha256` in `TRUTH_GATE.lock`, the `PAPER_SHA256:` line in the Semantics file and the hash in this file, all in one commit. If the quote changed, that is a statement change and needs sign-off. |
| **STALE-BASE** | a PR's merge ref was built on an older main, and main has since changed the lock, a Semantics file, a paper or a gate script | `STALE-BASE: branch is behind main's lock; update branch (not a math failure)` | The workflow re-merges the PR head onto the current main and judges that merge, which is what would actually land. It goes red only if that merge conflicts, and then it says to update the branch. |

Two more labels can appear in the verdict:

* **`[INHERITED]`** appears when the PR touches no lock, vocabulary, Semantics or paper file but a
  LOCK-FORM or PAPER-HASH failure remains. The failure comes from main, so it has to be fixed on
  main.
* **`UNCLASSIFIED`** appears when a checker crashed or printed a message no rule recognises. It is
  shown verbatim and is never presumed to be a math failure.

The last line always states the classes, for example
`VERDICT: FAIL (LOCK-FORM). Kernel checks passed: no math was found false.`

### Lock-form lint (runs on every PR, no Lean needed)

The `lock-form-lint` job in `.github/workflows/truth-gate.yml` runs
`python3 scripts/truth_gate_classify.py lint --fetch-deps`. It collects every declaration in
`lean_roots` and in the author's own Lake dependencies (every non-Mathlib package in
`lake-manifest.json`), then reads `paper_claim` and any paper-side helper defined in the Semantics
file. It rejects:

1. any Prop that is a whole hypothesis or the conclusion of `formal_claim` (for example the old
   sdiff form `(∀ ν > 0, PeriodicTetherClosingBound ν) → …`). This is never allowed, with or without
   a vocabulary entry;
2. any other repository name that is not listed, with a reason, in `TRUTH_GATE.vocabulary.json`
   (basic notions such as the velocity-field type);
3. any name in `paper_forbidden_names`, and any mention of `formal_claim`.

`TRUTH_GATE.vocabulary.json` is lint configuration. It cannot change the locked claim, because the
lock region hash still pins `paper_claim`. For an existing author-approved lock, it records only the
basic names that the approved claim already uses. Any new name on the paper side goes into the
new-lock PR together with the author's sign-off.

### Tests

`scripts/tests/test_truth_gate_classify.py` has one throw-away fixture repository per class:

* KERNEL/PROOF: build error, sorry, nonstandard axioms;
* LOCK-FORM: named hypothesis Prop, unlisted repository name, alias, non-certifying,
  partial lock, vacuous lock;
* PAPER-HASH: copyright-only change, and a change to the quote;
* STALE-BASE: re-merge onto the current main, and a merge conflict;
* `[INHERITED]` label.

The `lock-form-lint` job runs them on every PR:

```
python3 -m unittest discover -s scripts/tests -p 'test_truth_gate_classify.py' -v
```

## The locked claim of this repository

* Paper: `paper/companion.tex`
* sha256: `5744d891a0733bdfa240bb1274f4b6b4c6ef1bc7bd4ee9d25366bac706684817`
* Section: every stated result of the paper (all theorem, lemma, proposition and corollary
  environments, plus the claims stated in running text: the log-loss paragraph, Section
  sec:riccati "Plain Riccati"/"Tethered", and Section sec:metriplectic items 1–3 and the sign
  condition for real fields)
* Main theorem(s): `Frohman.Tether.frohmanianTether_symm`, `Frohman.Tether.frohmanianTether_self_nonpos_of_mul_nonneg`, `Frohman.Tether.degeneracy_verification`, `Frohman.Tether.frohmanianTether_invariant`, `Frohman.Tether.admissible_eq_smul_frohmanianTether`, `Frohman.Tether.uniqueness_of_minimal_metric_tether`, `Frohman.Tether.routeA_determines_kappa_of_matching`, `Frohman.Tether.routeA_admissible_iff`, `Frohman.Tether.jacobiator_eq_mixed`, `Frohman.Tether.jacobi_iff_mixed_cancel`, `Frohman.Tether.jacobiator_eq_zero_of_central`, `Frohman.Tether.split_unique`, `Frohman.Tether.symPart_add_antiPart`, `Frohman.Tether.symPart_symm`, `Frohman.Tether.antiPart_antisymm`, `Frohman.Tether.symPart_frohmanianTether`, `Frohman.Tether.antiPart_frohmanianTether`, `Frohman.Tether.metriplectic_energy_conserved`, `Frohman.Tether.CE.d2_d1`, `Frohman.Tether.CE.cocycle_of_coboundary`, `Frohman.Tether.CE.symPart_not_cochain`, `Frohman.Tether.Shear.shear_divFree`, `Frohman.Tether.Shear.shearBad_div`, `Frohman.Tether.FieldJacobi.jacF_eq_zero`, `Frohman.Tether.FieldJacobi.jacT_eq_mixedSum`, `Frohman.Tether.FieldJacobi.br_eq_zero_of_xOnly_divFree`, `Frohman.Tether.FieldJacobi.xOnly_uY`, `Frohman.Tether.FieldJacobi.divFree_uY`, `Frohman.Tether.FieldJacobi.shearY_mixed_cancel`, `Frohman.Tether.FieldJacobi.shearY_jacobi_holds`, `Frohman.Tether.FieldJacobi.not_divFree_uX`, `Frohman.Tether.FieldJacobi.divFree_eX`, `Frohman.Tether.FieldJacobi.shearX_mixed_coeff`, `Frohman.Tether.FieldJacobi.shearX_jacobi_fails`, `Frohman.Tether.FieldJacobi.divFree_aZ`, `Frohman.Tether.FieldJacobi.shearY_transverse_coeff`, `Frohman.Tether.FieldJacobi.shearY_jacobi_fails_transverse`, `Frohman.Tether.FieldMetriplectic.tetF_symm`, `Frohman.Tether.FieldMetriplectic.tetF_energy_left`, `Frohman.Tether.FieldMetriplectic.tetF_energy_right`, `Frohman.Tether.FieldMetriplectic.dissF_shearY`, `Frohman.Tether.FieldMetriplectic.dissF_shearX`, `Frohman.Tether.FieldMetriplectic.dissF_energy_uY`, `Frohman.Tether.FieldMetriplectic.dissF_energy_uX`, `Frohman.Tether.FieldMetriplectic.dissF_shear_nonpos`, `Frohman.Tether.FieldMetriplectic.conj_pr`, `Frohman.Tether.FieldMetriplectic.pr_self_eq`, `Frohman.Tether.FieldMetriplectic.pr_self_re_nonneg`, `Frohman.Tether.FieldMetriplectic.isRealF_piF`, `Frohman.Tether.FieldMetriplectic.dissF_nonpos`, `Frohman.Tether.CurlNS.curlOfForcedNS`, `Frohman.Tether.BiotSavart.curlC_bsC`, `Frohman.Tether.BiotSavart.divC_bsC`, `Frohman.Tether.BiotSavart.bsC_unique`, `Frohman.Tether.BiotSavart.curl_bsSum`, `Frohman.Tether.VorticityTether.tetheredVorticity_of_velocity`, `Frohman.Tether.VorticityTether.tether_L2_term`, `Frohman.Tether.VorticityTether.inner_cubic`, `Frohman.Tether.EnstrophyL2.tethered_enstrophy_uniform`, `Frohman.Tether.PalinstrophyH1.tether_H1_density_eq`, `Frohman.Tether.PalinstrophyH1.tether_H1_density_nonneg`, `Frohman.Tether.PalinstrophyH1.tethered_palinstrophy_gronwall`, `Frohman.Tether.viscous_nonpos_at_max`, `Frohman.Tether.periodic_exists_max`, `Frohman.Tether.quarticTether_eq`, `Frohman.Tether.tether_pointwise_logloss`, `Frohman.Tether.comparison_bound_logloss`, `Frohman.Tether.global_regularity_logloss`, `Frohman.Tether.PalinstrophyH1.higherNormControl_tethered`, `Frohman.Tether.Riccati.ricSol_zero`, `Frohman.Tether.Riccati.ricSol_hasDerivAt`, `Frohman.Tether.Riccati.riccati_blowup`, `Frohman.Tether.Riccati.tethered_ceiling`
* Lock file: `TRUTH_GATE.lock` (`"certifying": true`, one `claims` entry per result); semantics: `TetherMayForm/Semantics.lean`

Structure: one pair `formal_claim_<id>` / `paper_claim_<id>` per stated result, each with its own
proved equivalence `corr_<id>`; `formal_claim`, `paper_claim` and `intended_correspondence` are the
conjunctions. Claim ids: `basic`, `unique`, `routeA`, `jacobi`, `split`, `ce`, `shear`, `fieldjacobi`, `fieldmetriplectic`, `curlNS`, `biotsavart`, `corollary`, `L2lemma`, `L2`, `H1sign`, `H1`, `logloss`, `global`, `riccati`.

How each equivalence is proved: for Route A, uniqueness, the basic properties, Jacobi, the split
and the quartic tether, the paper writes `Π_u` and `T` with its own formula and the proof goes
through `piU_apply` (the library's `Π_u` is an orthogonal projection, not that formula), `LinearMap`
extensionality and the structure fields. For the L², H¹, Riccati, log-loss and global statements
the paper's hypotheses are curried and reordered, the solution structures (`LogLossData`,
`NSTetherSolution`, `LerayProj`) are unbundled, and the global theorem's `κ''` is the paper's
`κ/2 - C_abs` (the converse direction instantiates `κ = 2κ''`, `C_abs = 0`). The field-level,
Biot–Savart, curl-of-NS and corollary statements are written from the paper's formulas, and the
equivalence unfolds the library definitions to those formulas.

Not locked, because they state no result: proofs, remarks, the "Scope" paragraphs, the
"Entropy/Casimir degeneracy (not proved)" and "Where 4/3 appears" paragraphs, the cited-proposition
list (hypotheses, never axioms; those used are written out inside the theorems that use them), the
open question and the appendices.

Verbatim quotes (also in the doc comment of `TetherMayForm/Semantics.lean`):

Standing assumptions of Section sec:geom and the scope sentence after them:

```
Throughout, $H$ is a real inner-product space with $\dim H\ge 3$, $u\in H$, $u\neq0$, and
$\Pi_u x = x-\frac{\ip{u}{x}}{\|u\|^2}u$.
The Basic-properties Lemma, Theorem~\ref{thm:jacobi} and the Metriplectic-split Theorem hold for every real inner-product space $H$ and every $u\in H$, without $\dim H\ge3$ or $u\neq0$.
```

Definition of T (Section sec:geom):

```
$\T[\kappa,w,u](F,G):=-(\kappa w)\ip{\Pi_uF}{\Pi_uG}$. \LeanRef{Frohman.Tether.frohmanianTether; frohmanianTether_apply}
```

Lemma (Basic properties):

```
(a) $\T$ is symmetric. (b) $\T(F,F)\le0$ whenever $\kappa w\ge0$ (\lean{frohmanianTether_self_nonpos_of_mul_nonneg}; the earlier \lean{frohmanianTether_self_nonpos} assumes the stronger $\kappa\ge0$ and $w\ge0$). (c) It is degenerate with respect to the
kinetic-energy gradient: $\T(F,u)=0$ for all $F$. (d) It is invariant under every linear isometry that fixes $u$ (such an isometry commutes with $\Pi_u$). Lean proves invariance for this class, not for an arbitrary isometry that merely commutes with $\Pi_u$.
```

Theorem thm:unique:

```
In a finite-dimensional real inner-product space of dimension at least $3$, with $u\neq0$, let $B$ be a symmetric bilinear form that is (C1) invariant under the coadjoint isometries fixing
$u$ and (C2) degenerate with respect to $u$. Then $B=\T[c,1,u]$ for some $c\in\mathbb R$ (\lean{admissible_eq_smul_frohmanianTether}).
If, in addition, $B$ satisfies a condition (C3) on bilinear forms that fixes the coefficient ($C3(\T[c,1,u])\Rightarrow c=\kappa w$ for every $c\in\mathbb R$), then $B=\T[\kappa,w,u]$ (\lean{uniqueness_of_minimal_metric_tether}). The result is not proved in infinite dimension, and not proved for an arbitrary $C3$ that does not fix the coefficient.
```

Definition def:routeA:

```
Let $\omega\perp u$ with $\|\omega\|=1$, and let $S,w\in\mathbb R$. A bilinear form $B$ on $H$ is a
\emph{correction admissible for Route~A} if all of the following hold:
$B(F,G)=B(G,F)$ for all $F,G$;
(C1) $B(gF,gG)=B(F,G)$ for all $F,G$ and every linear isometry $g$ of $H$ onto $H$ with $gu=u$;
(C2) $B(F,u)=0$ for all $F$;
(C3-A) $B(F,F)\le0$ for all $F$, $B(\omega,\omega)+Sw=0$, and $\tfrac12\bigl(B(F,G)-B(G,F)\bigr)=0$ for all $F,G\perp u$.
```

Theorem thm:routeA:

```
Let $\omega\perp u$, $\|\omega\|=1$, $w\neq0$. Suppose $\T[\kappa,w,u]$ matches the stretching
coefficient $S$ in the sense $\T[\kappa,w,u](\omega,\omega)+S w=0$. Then $\kappa=S$.
Consequently, in $\dim\ge3$ with $S\ge0$, $w>0$, and $\omega$ as above, a bilinear form $B$ is a
correction admissible for Route~A (Definition~\ref{def:routeA}) iff $B=\T[\kappa,w,u]$ with $\kappa=S$.
```

Theorem thm:jacobi:

```
Let $P:H\times H\to H$ be a classical bracket: additive in its first slot, $P(x+y,z)=P(x,z)+P(y,z)$,
and satisfying Jacobi, $P(P(a,b),c)+P(P(b,c),a)+P(P(c,a),b)=0$. Let the tethered bracket be
$\{a,b\}=P(a,b)+\T[\kappa,w,u](a,b)\,u$ and the mixed term $M(a,b,c)=P(\T(a,b)\,u,c)+\T(P(a,b),c)\,u$.
The Jacobiator $\{\{a,b\},c\}+\{\{b,c\},a\}+\{\{c,a\},b\}$ expands into
nine terms. The three purely classical ones cancel by Jacobi of $P$, and the three purely tether
terms vanish. So the Jacobiator equals the cyclic sum $M(a,b,c)+M(b,c,a)+M(c,a,b)$, and Jacobi holds on a set
$R$ iff that cyclic sum vanishes on $R$. It vanishes when $u$ is central for $P$ ($P(u,c)=0$ for all $c$), $P$ is
homogeneous in its first slot ($P(rx,z)=rP(x,z)$ for $r\in\mathbb R$), and $\Pi_u P(a,b)=0$ for all $a,b$.
```

Theorem (Metriplectic split):

```
Every bilinear form $B$ splits uniquely as $B=B_{\rm sym}+B_{\rm anti}$ with $B_{\rm sym}=\tfrac12(B+B^\top)$
symmetric and $B_{\rm anti}=\tfrac12(B-B^\top)$ antisymmetric: if $B=S+A$ with $S$ symmetric and $A$
antisymmetric, then $S=B_{\rm sym}$ and $A=B_{\rm anti}$. $\T$ is purely symmetric ($(\T)_{\rm sym}=\T$, $(\T)_{\rm anti}=0$),
and the metriplectic bracket $P+\T$ with $P$ alternating ($P(F,F)=0$ for all $F$) conserves kinetic energy:
with $\nabla E=u$, $P(\nabla E,\nabla E)=0$, $\T(F,\nabla E)=0$ for all $F$, and $\{E,E\}=(P+\T)(\nabla E,\nabla E)=0$.
```

Proposition prop:ce:

```
Let $L$ be a Lie algebra over a commutative ring $R$, with $d_1f(x,y)=-f([x,y])$ for linear $f:L\to R$ and
$d_2c(x,y,z)=-c([x,y],z)+c([x,z],y)-c([y,z],x)$; a cocycle is an alternating $c$ ($c(x,y)=-c(y,x)$) with $d_2c=0$.
(a) $d_2\circ d_1=0$ on 1-cochains of any Lie algebra. (b) Hence coboundaries are cocycles: $d_2(d_1f)=0$; in
particular an antisymmetrized correction $\beta(x,y)-\beta(y,x)$ that equals $d_1f$ is a cocycle.
(c) If $2$ is invertible in $R$ and the symmetrization $s(x,y)=\beta(x,y)+\beta(y,x)$ of $\beta:L\times L\to R$ is
alternating, then $s=0$. So a nonzero
symmetric correction such as $\T$ is never a CE 2-cochain.
```

Proposition prop:shear:

```
$\mathrm{div}(\sin y,0,0)\equiv0$, whereas $\mathrm{div}(\sin x,0,0)=\cos x$ at every $(x,y,z)\in\mathbb R^3$, which equals $1$ at the origin.
```

Section sec:fieldjacobi, the field-level definitions:

```
we work on trigonometric-polynomial vector fields on $T^3$, written as finite Fourier sums
$a=\sum_k\hat a_k e^{ik\cdot x}$ (\lean{Fld}). On these fields we use:
\begin{itemize}
\item the Lie bracket $[a,b]=(a\cdot\nabla)b-(b\cdot\nabla)a$, mode by mode
$[v e^{ip\cdot x},w e^{iq\cdot x}]=i\bigl((v\cdot q)w-(w\cdot p)v\bigr)e^{i(p+q)\cdot x}$ (\lean{br});
\item the $L^2$ pairing $\langle a,b\rangle=(2\pi)^{-3}\int a\cdot b$ (\lean{pr});
\item the projection $\Pi_ux=x-\frac{\langle u,x\rangle}{\langle u,u\rangle}u$ (\lean{piF});
\item the tether $T(a,b)=-(\kappa w)\langle\Pi_ua,\Pi_ub\rangle\,u$ (\lean{tetF});
\item the tethered bracket $[a,b]+T(a,b)$ (\lean{brT});
\item divergence-free, meaning $k\cdot\hat a_k=0$ for every mode $k$ (\lean{DivergenceFree}).
\end{itemize}
Scalars are complex. The real fields used below have conjugate-symmetric coefficients.
```

Theorem thm:fieldjacobi:

```
\begin{enumerate}
\item[(a)] The field bracket satisfies Jacobi. So the Arnold (Lie--Poisson) bracket on linear
functionals is classical.
\item[(b)] If $\langle u,u\rangle\neq0$, the Jacobiator of the tethered bracket equals the cyclic sum
of the mixed terms $[T(a,b),c]+T([a,b],c)$.
\item[(c)] Divergence-free fields along $e_x$ (parallel shears $f(y,z)e_x$; $\hat a_k$ has zero $y$- and $z$-components for every $k$) commute pairwise. The field $u=(\sin y,0,0)$ is in that class, and
at $u=(\sin y,0,0)$ the mixed terms cancel, and Jacobi holds, for every triple in that class.
\item[(d)] At $u=(\sin x,0,0)$, which is not divergence-free, take the triple
$a=b=c=(1,0,0)$, which is divergence-free. The $e^{ix}$, $x$-component coefficient of the mixed sum is $\tfrac32\kappa w$. So
Jacobi fails whenever $\kappa w\ne0$.
\item[(e)] At $u=(\sin y,0,0)$ with the triple $a=b=c=(0,0,\sin x)$, which is divergence-free, the
$e^{i(x+y)}$, $z$-component coefficient is $\tfrac{3i}{8}\kappa w\neq0$. So Jacobi fails here too.
\end{enumerate}
```

Section sec:metriplectic, items 1-3:

```
\item \emph{Antisymmetric part.} The Lie bracket satisfies Jacobi on all trigonometric-polynomial fields (\lean{jacF_eq_zero}).
\item \emph{Symmetric part.} $T(a,b)=T(b,a)$ (\lean{pr_comm, tetF_symm}). Degeneracy: for $H=\tfrac12\langle u,u\rangle$ with $\langle u,u\rangle\neq0$ we have $dH=u$, and $\Pi_uu=0$, so $T(u,\cdot)=T(\cdot,u)=0$ (\lean{tetF_energy_left, tetF_energy_right}). The quadratic form is $d(a)=-\kappa w\langle\Pi_ua,\Pi_ua\rangle$.
\item \emph{Shears.} At $u=(\sin y,0,0)$ with $a=(0,0,\sin x)$, $d=-\kappa w/2$. At $u=(\sin x,0,0)$ with $a=(1,0,0)$, $d=-\kappa w$. Both are real and $\le0$ when $\kappa,w$ are real with $\kappa w\ge0$, and both vanish in the energy direction $a=u$ (\lean{dissF_shearY, dissF_shearX, dissF_shear_nonpos, dissF_energy_uY, dissF_energy_uX}).
```

Section sec:metriplectic, sign condition for all real fields:

```
\emph{Sign condition for all real fields (proved).} Call a field real when $\hat a_{-k}=\overline{\hat a_k}$. For real fields, $\langle a,b\rangle$ is real (\lean{conj_pr}). $\langle a,a\rangle=\sum_k|\hat a_k|^2\ge0$ (\lean{pr_self_eq, pr_self_re_nonneg}). $\Pi_u$ maps real fields to real fields (\lean{isRealF_piF}). Hence $d(a)=-\kappa w\langle\Pi_ua,\Pi_ua\rangle$ is real and $\le0$ for all real $u,a$ when $\kappa,w$ are real with $\kappa w\ge0$ (\lean{dissF_nonpos}).
```

Theorem (Curl of forced NS):

```
Let $\nu,T\in\mathbb R$ and let $(u,p)$ be a classical smooth solution on $[0,T)\times\mathbb T^3$ of $\partial_tu+(u\cdot\nabla)u=-\nabla p+\nu\Delta u+F$ with
$\mathrm{div}\,u=0$: $u$ and $p$ are $C^\infty$ jointly in $(t,x)$ on $[0,T)\times\mathbb R^3$ and $1$-periodic in each coordinate, and
$\mathrm{div}\,u=0$ and the equation hold for every $t\in[0,T)$ and $x\in\mathbb R^3$. Then $\omega=\mathrm{curl}\,u$ satisfies
$\partial_t\omega+(u\cdot\nabla)\omega=(\omega\cdot\nabla)u+\nu\Delta\omega+\mathrm{curl}\,F$ for every $t\in(0,T)$ and $x\in\mathbb R^3$.
```

Theorem (Biot--Savart on trigonometric polynomials):

```
On the $k$-th Fourier coefficient, $\mathrm{curl}$ acts as $\hat u\mapsto ik\times\hat u$ and $\mathrm{div}$ as $\hat u\mapsto ik\cdot\hat u$.
For each nonzero wavevector $k\in\mathbb Z^3$ and amplitude $a\in\mathbb C^3$ with $a\perp k$ ($k\cdot a=0$), the mode $b=\frac{ik\times a}{|k|^2}e^{ik\cdot x}$
satisfies $\mathrm{curl}\,b=a\,e^{ik\cdot x}$, and $\mathrm{div}\,b=0$ (for every $a$); and it is the unique such divergence-free
mode: if $k\cdot\hat u=0$ and $ik\times\hat u=a$, then $\hat u=\frac{ik\times a}{|k|^2}$. Summing gives a right inverse of curl on mean-zero divergence-free trigonometric polynomials:
for every finite list of real modes $\cos(K\cdot x)\,a+\sin(K\cdot x)\,b$ with $K\in\mathbb R^3$, $|K|^2\neq0$ and $K\cdot a=K\cdot b=0$, the sum of the potentials
$\cos(K\cdot x)\,\frac{K\times b}{|K|^2}-\sin(K\cdot x)\,\frac{K\times a}{|K|^2}$ has curl equal to the sum of the modes.
```

Corollary (Velocity form => vorticity form):

```
Let $P$ and $\mathrm{curl}^{-1}$ be maps on vector fields on $\mathbb R^3$ and let $\mathcal A$ be a class of fields with
$\mathrm{curl}(\mathrm{curl}^{-1}g)=g$ for every $g\in\mathcal A$. If
$-\kappa P(|\omega(t)|^2\omega(t))\in\mathcal A$ for every $t$, where $\omega(t)=\mathrm{curl}\,u(t)$, then every classical smooth solution $(u,p)$ on $[0,T)\times\mathbb T^3$
(as in the Theorem above) of the tethered NS, with force $F(t)=\mathrm{curl}^{-1}(-\kappa P(|\omega(t)|^2\omega(t)))$, solves \eqref{eq:tv} for every $t\in(0,T)$ and $x\in\mathbb R^3$.
```

Lemma (L^2 tether term):

```
Let $P$ be a linear map on a real inner-product space with $\ip{Pa}{b}=\ip{a}{Pb}$ and $P(Pa)=Pa$ for all $a,b$. If $P\omega=\omega$, then $\ip{\omega}{-\kappa Pg}=-\kappa\ip{\omega}{g}$;
that is, $\ip{\omega}{-\kappa Pg}=-\kappa Q$ whenever $\ip{\omega}{g}=Q$.
With $g=|\omega|^2\omega$ the integrand is $\omega\cdot(|\omega|^2\omega)=|\omega|^4$ pointwise, so $Q=\int|\omega|^4=\|\omega\|_4^4$ and this equals $-\kappa\|\omega\|_4^4$.
```

Theorem thm:L2:

```
Let $E,E',S,D,Q:\mathbb R\to\mathbb R$ and $\nu,\kappa,C,T\in\mathbb R$ with $\nu\ge0$ and $\kappa>0$. Assume $D\ge0$, $E\ge0$ and $Q\ge0$ on $[0,T)$
and $E(0)\ge0$ (in the application $E=\tfrac12\|\omega\|_2^2$, $D=\|\nabla\omega\|_2^2$ and $Q=\|\omega\|_4^4$ are norms, so these hold),
and that $E$ is continuous on $[0,T]$ with right derivative $E'$ on $[0,T)$. Assume, on $[0,T)$, $E'=S-\nu D-\kappa Q$ (Cited Prop.~\ref{cp:EI}),
$S\le C\sqrt{2E}\sqrt Q$ (Cited Prop.~\ref{cp:CZ}), and $(2E)^2\le Q$ (Cited Prop.~\ref{cp:Holder}). Then
$E(t)\le\max(E_0,\,C^2/(2\kappa^2))$ for every $t\in[0,T]$, where $E_0=E(0)$.
```

Lemma (Tether is sign-definite at H^1):

```
For $\omega\in\mathbb R^3$ and $D=\nabla\omega$ (any real $3\times3$ matrix $D_{ij}=\partial_j\omega_i$), with
$\partial_j(|\omega|^2\omega_i)=|\omega|^2D_{ij}+2\omega_i\sum_k\omega_kD_{kj}$ by the chain rule,
$\sum_{ij}D_{ij}\,\partial_j(|\omega|^2\omega_i)=|\omega|^2|D|^2+\tfrac12\sum_j(2\sum_k\omega_kD_{kj})^2\ge0$,
with no alignment assumption.
```

Theorem thm:H1:

```
Let $G,G',L,J,N:\mathbb R\to\mathbb R$ and $A,\nu,\kappa,T\in\mathbb R$ with $A\ge0$, $\nu>0$ and $\kappa\ge0$. Assume $G\ge0$, $L\ge0$ and $J\ge0$ on $[0,T)$
(in the application $G=\|\nabla\omega\|_2^2$, $L=\|\Delta\omega\|_2$ and the tether term $J$ of the Lemma above are nonnegative),
and that $G$ is continuous on $[0,T]$ with right derivative $G'$ on $[0,T)$. Assume, on $[0,T)$, $G'=2(-\nu L^2-\kappa J+N)$
(Cited Prop.~\ref{cp:H1I}) and $N\le A\,G^{1/4}L^{3/2}$ (Cited Prop.~\ref{cp:NL}). Then
$G(t)\le G(0)\exp\!\big(\tfrac{27A^4}{16\nu^3}t\big)$ for every $t\in[0,T]$.
```

Log-loss paragraph:

```
At a spatial maximum of $|\omega|$, with $y=\|\omega\|_\infty$, the maximum principle gives a nonpositive
viscous term (proved: \lean{viscous_nonpos_at_max}, \lean{viscousAtMax_of_max}, \lean{periodic_exists_max}): if $\nu\ge0$, $|\omega|$ is maximal at $x$, and
$t\mapsto\omega(x+te_i)$ and its derivative are differentiable for each $i$, then $\nu\sum_i\omega(x)\cdot\partial_i^2\omega(x)\le0$;
and a continuous $1$-periodic function on $\mathbb R^3$ attains its maximum. The tether gives $-\kappa y^3$
(proved from $\T$: \lean{quarticTether_eq}, \lean{tetherFeedback_of_quartic}): $\T[\kappa,|\omega|^2,u](\omega,\omega)=-\kappa|\omega|^4$ for $\omega\perp u$. With Cited Props.~\ref{cp:SbS}, \ref{cp:BKMlog},
\ref{cp:cross} this gives the pointwise inequality: if $\kappa>0$, $y>0$, $yy'=\omega\cdot S\omega+V+\T+2y^2b$, $\omega\cdot S\omega\le\|S\|_\infty y^2$,
$\|S\|_\infty\le C(1+Z_0+y\log(e+Z))$, $V\le0$, $\T=-\kappa y^4$ and $\tfrac2\kappa b^2\le C_{abs}y^4$, then
$y'\le C(1+Z_0)\,y+C\log(e+Z)\,y^2-(\kappa/2-C_{abs})y^3$ (\lean{tether_pointwise_logloss}).
The cubic dominates, so $y$ stays below the largest root of the comparison field (\lean{comparison_bound_logloss}): if $\kappa''>0$, $C\ge0$, $Z_b,Z_{0b}\ge0$, $y(0)\ge0$,
$y$ is continuous on $[0,T]$ with right derivative $y'$ on $[0,T)$, and on $[0,T)$ we have $0\le Z\le Z_b$, $Z_0\le Z_{0b}$ and
$y'\le C(1+Z_0)\,y+C\log(e+Z)\,y^2-\kappa''y^3$, then $y(t)\le\max\bigl(y(0),\,B/\kappa''+\sqrt{A/\kappa''}\bigr)$ for every $t\in[0,T]$, where $A=C(1+Z_{0b})$ and $B=C\log(e+Z_b)$.
```

Theorem (Global smoothness of the tethered system, conditional):

```
The solution is recorded abstractly, for any solution structure satisfying the stated hypotheses: a controlled quantity $y$ (for example $\|\omega(t)\|_\infty$)
with $y(0)\ge0$ and right derivative $y'$, norms $Z$ and $Z_0$ (for $\|\omega\|_{H^s}$ and $\|\omega\|_{L^2}$), and a predicate $\mathcal S(T)$,
``smooth on $[0,T]$'', that holds for $T=0$ and passes from $T$ to every $T'\le T$. Let $C\ge0$ and $\kappa,C_{abs}\in\mathbb R$ with
$\kappa''=\kappa/2-C_{abs}>0$.
Assume the tethered log inequality (Cited Prop.~\ref{cp:NSlog}), higher-norm control (for every $T>0$ with $\mathcal S(T')$ for all $T'<T$ there are
$Z_b,Z_{0b}\ge0$ with $0\le Z\le Z_b$ and $Z_0\le Z_{0b}$ on $[0,T)$), BKM continuation
(Cited Prop.~\ref{cp:BKM}) and local continuation (Cited Prop.~\ref{cp:LC}). Then the solution is smooth on $[0,T]$ for every $T$.
Higher-norm control is itself discharged by Theorems~\ref{thm:L2} and \ref{thm:H1} together with Cited Prop.~\ref{cp:boot}: it follows from
a uniform bound $Z_0\le Z_{0b}$ on $[0,\infty)$ with $Z_{0b}\ge0$, a bound $G\le G_b$ on $[0,T)$ for every $T>0$ with $\mathcal S(T')$ for all $T'<T$, and Cited Prop.~\ref{cp:boot}.
```

Cited Proposition cp:boot (hypothesis written out in the theorem):

```
\begin{hypothesis}[\lean{H1ToHsBootstrap}]\label{cp:boot} $H^1$ bounds on $[0,T)$ imply $H^s$ bounds for all $s$: for every $T>0$ and $G_b$ with $G\le G_b$ on $[0,T)$ there is $Z_b\ge0$ with $0\le Z\le Z_b$ on $[0,T)$. For plain NS this is classical parabolic regularity~\cite{Temam,CF,MB}. \textbf{The tether-specific step (controlling $\kappa P(|\omega|^2\omega)$ in $H^s$, which is plausible since $H^2\subset L^\infty$ in 3D) is not in the literature and remains to be proved.}\end{hypothesis}
```

Cited Proposition cp:NSlog (hypothesis written out in the theorem):

```
\begin{hypothesis}[\lean{NSTetherLogInequality}, \lean{NSTetherEnstrophyInequality}]\label{cp:NSlog} The integrated (time-continuous) form of the pointwise inequality along the solution: for every $T$ with $\mathcal S(T)$, $y$ is continuous on $[0,T]$ with right derivative $y'$ on $[0,T)$, and $y'\le C(1+Z_0)\,y+C\log(e+Z)\,y^2-\kappa''y^3$ on $[0,T)$.\end{hypothesis}
```

Cited Proposition cp:BKM (hypothesis written out in the theorem):

```
\begin{hypothesis}[\lean{BKMContinuation}]\label{cp:BKM} Beale--Kato--Majda~\cite{BKM}: bounded $\|\omega\|_\infty$ on $[0,T)$ implies continuation: if $T>0$, $\mathcal S(T')$ for every $T'<T$, and $y\le M$ on $[0,T)$ for some $M$, then $\mathcal S(T)$. Stated for plain NS; its extension to \eqref{eq:tv} is assumed.\end{hypothesis}
```

Cited Proposition cp:LC (hypothesis written out in the theorem):

```
\begin{hypothesis}[\lean{LocalContinuation}]\label{cp:LC} Local existence for smooth periodic data (Fujita--Kato~\cite{FK}, Kato~\cite{Kato}): if $\mathcal S(T)$, then $\mathcal S(T+\delta)$ for some $\delta>0$.\end{hypothesis}
```

Section sec:riccati, Plain Riccati:

```
\emph{Plain Riccati.} The function $y(t)=y_0/(1-Cy_0t)$ satisfies $y(0)=y_0$ and solves $y'=Cy^2$ at every $t$ with $1-Cy_0t\neq0$. For $C,y_0>0$ it exceeds every bound before $T^*=1/(Cy_0)$: for every $M$ there is $t\in[0,T^*)$ with $y(t)>M$.
```

Section sec:riccati, Tethered:

```
\emph{Tethered.} Let $y$ be continuous on $[0,T]$ with right derivative $y'$ on $[0,T)$. If $y'\le Cy^2-\kappa''y^3$ on $[0,T)$ with $\kappa''>0$ and $y(0)\ge0$, then $y(t)\le\max(y(0),C/\kappa'')$ for all $t\in[0,T]$.
```

See the doc comment of `TetherMayForm/Semantics.lean` for the fixed reading of the paper's terms and the scope.

## Status (2026-12-09): certifying, whole paper

Every stated result of `paper/companion.tex` is locked. Hypotheses that the Lean statements use
and the paper had left implicit are now stated in the paper (strengthening its assumptions, never
weakening a conclusion): `ν ≥ 0` and the nonnegativity/continuity/right-derivative hypotheses in
thm:L2; `A ≥ 0`, `ν > 0`, `κ ≥ 0` in thm:H1; `C ≥ 0` and `κ'' = κ/2 − C_abs > 0` in the
global theorem. The library's classical-solution notion now uses `C^∞` (`ContDiff ℝ ∞`), as the
paper says, instead of the analytic exponent `ω` it used before.

No Navier–Stokes regularity or Millennium claim is made; the Frohmanian Tether Hypothesis stays
open. The history of the earlier partial lock is in git (`git log -p TRUTH_GATE.md`).
