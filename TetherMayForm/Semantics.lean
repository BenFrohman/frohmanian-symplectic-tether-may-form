/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import TetherMayForm

/-!
# Truth Gate: whole-paper semantics lock (see `TRUTH_GATE.md`)

PAPER_PATH: paper/companion.tex
PAPER_SHA256: 5744d891a0733bdfa240bb1274f4b6b4c6ef1bc7bd4ee9d25366bac706684817
PAPER_SECTION: every stated result of the paper: Sections sec:geom (Lemma Basic properties, thm:unique, def:routeA, thm:routeA, thm:jacobi, Metriplectic split, prop:ce, prop:shear), sec:fieldjacobi (thm:fieldjacobi), sec:model (Curl of forced NS, Biot-Savart, Corollary, L2 Lemma, thm:L2, H1 Lemma, thm:H1, the log-loss paragraph, Global smoothness), sec:riccati (Plain and Tethered), sec:metriplectic (items 1-3 and the sign condition)

Each stated result has its own pair `formal_claim_<id>` / `paper_claim_<id>` and its own proved
equivalence `corr_<id>`; `formal_claim`, `paper_claim` and `intended_correspondence` are their
conjunctions. `paper_claim_<id>` is written from the quoted text with the paper's formulas; the
Lie bracket and pairing of trigonometric-polynomial fields (`br`, `pr`), the operators of
`Torus.lean` (`pd`, `curl`, `divergence`, `laplacian`, `advection`, `grad`), `R3`, `toE`, `th`
and `DFMode` are the basic vocabulary listed with reasons in `TRUTH_GATE.vocabulary.json`.

Standing assumptions of Section sec:geom and the scope sentence after them, quoted verbatim:

PAPER_QUOTE_BEGIN
Throughout, $H$ is a real inner-product space with $\dim H\ge 3$, $u\in H$, $u\neq0$, and
$\Pi_u x = x-\frac{\ip{u}{x}}{\|u\|^2}u$.
The Basic-properties Lemma, Theorem~\ref{thm:jacobi} and the Metriplectic-split Theorem hold for every real inner-product space $H$ and every $u\in H$, without $\dim H\ge3$ or $u\neq0$.
PAPER_QUOTE_END

Definition of T (Section sec:geom), quoted verbatim:

PAPER_QUOTE_BEGIN
$\T[\kappa,w,u](F,G):=-(\kappa w)\ip{\Pi_uF}{\Pi_uG}$. \LeanRef{Frohman.Tether.frohmanianTether; frohmanianTether_apply}
PAPER_QUOTE_END

Lemma (Basic properties), quoted verbatim:

PAPER_QUOTE_BEGIN
(a) $\T$ is symmetric. (b) $\T(F,F)\le0$ whenever $\kappa w\ge0$ (\lean{frohmanianTether_self_nonpos_of_mul_nonneg}; the earlier \lean{frohmanianTether_self_nonpos} assumes the stronger $\kappa\ge0$ and $w\ge0$). (c) It is degenerate with respect to the
kinetic-energy gradient: $\T(F,u)=0$ for all $F$. (d) It is invariant under every linear isometry that fixes $u$ (such an isometry commutes with $\Pi_u$). Lean proves invariance for this class, not for an arbitrary isometry that merely commutes with $\Pi_u$.
PAPER_QUOTE_END

Theorem thm:unique, quoted verbatim:

PAPER_QUOTE_BEGIN
In a finite-dimensional real inner-product space of dimension at least $3$, with $u\neq0$, let $B$ be a symmetric bilinear form that is (C1) invariant under the coadjoint isometries fixing
$u$ and (C2) degenerate with respect to $u$. Then $B=\T[c,1,u]$ for some $c\in\mathbb R$ (\lean{admissible_eq_smul_frohmanianTether}).
If, in addition, $B$ satisfies a condition (C3) on bilinear forms that fixes the coefficient ($C3(\T[c,1,u])\Rightarrow c=\kappa w$ for every $c\in\mathbb R$), then $B=\T[\kappa,w,u]$ (\lean{uniqueness_of_minimal_metric_tether}). The result is not proved in infinite dimension, and not proved for an arbitrary $C3$ that does not fix the coefficient.
PAPER_QUOTE_END

Definition def:routeA, quoted verbatim:

PAPER_QUOTE_BEGIN
Let $\omega\perp u$ with $\|\omega\|=1$, and let $S,w\in\mathbb R$. A bilinear form $B$ on $H$ is a
\emph{correction admissible for Route~A} if all of the following hold:
$B(F,G)=B(G,F)$ for all $F,G$;
(C1) $B(gF,gG)=B(F,G)$ for all $F,G$ and every linear isometry $g$ of $H$ onto $H$ with $gu=u$;
(C2) $B(F,u)=0$ for all $F$;
(C3-A) $B(F,F)\le0$ for all $F$, $B(\omega,\omega)+Sw=0$, and $\tfrac12\bigl(B(F,G)-B(G,F)\bigr)=0$ for all $F,G\perp u$.
PAPER_QUOTE_END

Theorem thm:routeA, quoted verbatim:

PAPER_QUOTE_BEGIN
Let $\omega\perp u$, $\|\omega\|=1$, $w\neq0$. Suppose $\T[\kappa,w,u]$ matches the stretching
coefficient $S$ in the sense $\T[\kappa,w,u](\omega,\omega)+S w=0$. Then $\kappa=S$.
Consequently, in $\dim\ge3$ with $S\ge0$, $w>0$, and $\omega$ as above, a bilinear form $B$ is a
correction admissible for Route~A (Definition~\ref{def:routeA}) iff $B=\T[\kappa,w,u]$ with $\kappa=S$.
PAPER_QUOTE_END

Theorem thm:jacobi, quoted verbatim:

PAPER_QUOTE_BEGIN
Let $P:H\times H\to H$ be a classical bracket: additive in its first slot, $P(x+y,z)=P(x,z)+P(y,z)$,
and satisfying Jacobi, $P(P(a,b),c)+P(P(b,c),a)+P(P(c,a),b)=0$. Let the tethered bracket be
$\{a,b\}=P(a,b)+\T[\kappa,w,u](a,b)\,u$ and the mixed term $M(a,b,c)=P(\T(a,b)\,u,c)+\T(P(a,b),c)\,u$.
The Jacobiator $\{\{a,b\},c\}+\{\{b,c\},a\}+\{\{c,a\},b\}$ expands into
nine terms. The three purely classical ones cancel by Jacobi of $P$, and the three purely tether
terms vanish. So the Jacobiator equals the cyclic sum $M(a,b,c)+M(b,c,a)+M(c,a,b)$, and Jacobi holds on a set
$R$ iff that cyclic sum vanishes on $R$. It vanishes when $u$ is central for $P$ ($P(u,c)=0$ for all $c$), $P$ is
homogeneous in its first slot ($P(rx,z)=rP(x,z)$ for $r\in\mathbb R$), and $\Pi_u P(a,b)=0$ for all $a,b$.
PAPER_QUOTE_END

Theorem (Metriplectic split), quoted verbatim:

PAPER_QUOTE_BEGIN
Every bilinear form $B$ splits uniquely as $B=B_{\rm sym}+B_{\rm anti}$ with $B_{\rm sym}=\tfrac12(B+B^\top)$
symmetric and $B_{\rm anti}=\tfrac12(B-B^\top)$ antisymmetric: if $B=S+A$ with $S$ symmetric and $A$
antisymmetric, then $S=B_{\rm sym}$ and $A=B_{\rm anti}$. $\T$ is purely symmetric ($(\T)_{\rm sym}=\T$, $(\T)_{\rm anti}=0$),
and the metriplectic bracket $P+\T$ with $P$ alternating ($P(F,F)=0$ for all $F$) conserves kinetic energy:
with $\nabla E=u$, $P(\nabla E,\nabla E)=0$, $\T(F,\nabla E)=0$ for all $F$, and $\{E,E\}=(P+\T)(\nabla E,\nabla E)=0$.
PAPER_QUOTE_END

Proposition prop:ce, quoted verbatim:

PAPER_QUOTE_BEGIN
Let $L$ be a Lie algebra over a commutative ring $R$, with $d_1f(x,y)=-f([x,y])$ for linear $f:L\to R$ and
$d_2c(x,y,z)=-c([x,y],z)+c([x,z],y)-c([y,z],x)$; a cocycle is an alternating $c$ ($c(x,y)=-c(y,x)$) with $d_2c=0$.
(a) $d_2\circ d_1=0$ on 1-cochains of any Lie algebra. (b) Hence coboundaries are cocycles: $d_2(d_1f)=0$; in
particular an antisymmetrized correction $\beta(x,y)-\beta(y,x)$ that equals $d_1f$ is a cocycle.
(c) If $2$ is invertible in $R$ and the symmetrization $s(x,y)=\beta(x,y)+\beta(y,x)$ of $\beta:L\times L\to R$ is
alternating, then $s=0$. So a nonzero
symmetric correction such as $\T$ is never a CE 2-cochain.
PAPER_QUOTE_END

Proposition prop:shear, quoted verbatim:

PAPER_QUOTE_BEGIN
$\mathrm{div}(\sin y,0,0)\equiv0$, whereas $\mathrm{div}(\sin x,0,0)=\cos x$ at every $(x,y,z)\in\mathbb R^3$, which equals $1$ at the origin.
PAPER_QUOTE_END

Section sec:fieldjacobi, the field-level definitions, quoted verbatim:

PAPER_QUOTE_BEGIN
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
PAPER_QUOTE_END

Theorem thm:fieldjacobi, quoted verbatim:

PAPER_QUOTE_BEGIN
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
PAPER_QUOTE_END

Section sec:metriplectic, items 1-3, quoted verbatim:

PAPER_QUOTE_BEGIN
\item \emph{Antisymmetric part.} The Lie bracket satisfies Jacobi on all trigonometric-polynomial fields (\lean{jacF_eq_zero}).
\item \emph{Symmetric part.} $T(a,b)=T(b,a)$ (\lean{pr_comm, tetF_symm}). Degeneracy: for $H=\tfrac12\langle u,u\rangle$ with $\langle u,u\rangle\neq0$ we have $dH=u$, and $\Pi_uu=0$, so $T(u,\cdot)=T(\cdot,u)=0$ (\lean{tetF_energy_left, tetF_energy_right}). The quadratic form is $d(a)=-\kappa w\langle\Pi_ua,\Pi_ua\rangle$.
\item \emph{Shears.} At $u=(\sin y,0,0)$ with $a=(0,0,\sin x)$, $d=-\kappa w/2$. At $u=(\sin x,0,0)$ with $a=(1,0,0)$, $d=-\kappa w$. Both are real and $\le0$ when $\kappa,w$ are real with $\kappa w\ge0$, and both vanish in the energy direction $a=u$ (\lean{dissF_shearY, dissF_shearX, dissF_shear_nonpos, dissF_energy_uY, dissF_energy_uX}).
PAPER_QUOTE_END

Section sec:metriplectic, sign condition for all real fields, quoted verbatim:

PAPER_QUOTE_BEGIN
\emph{Sign condition for all real fields (proved).} Call a field real when $\hat a_{-k}=\overline{\hat a_k}$. For real fields, $\langle a,b\rangle$ is real (\lean{conj_pr}). $\langle a,a\rangle=\sum_k|\hat a_k|^2\ge0$ (\lean{pr_self_eq, pr_self_re_nonneg}). $\Pi_u$ maps real fields to real fields (\lean{isRealF_piF}). Hence $d(a)=-\kappa w\langle\Pi_ua,\Pi_ua\rangle$ is real and $\le0$ for all real $u,a$ when $\kappa,w$ are real with $\kappa w\ge0$ (\lean{dissF_nonpos}).
PAPER_QUOTE_END

Theorem (Curl of forced NS), quoted verbatim:

PAPER_QUOTE_BEGIN
Let $\nu,T\in\mathbb R$ and let $(u,p)$ be a classical smooth solution on $[0,T)\times\mathbb T^3$ of $\partial_tu+(u\cdot\nabla)u=-\nabla p+\nu\Delta u+F$ with
$\mathrm{div}\,u=0$: $u$ and $p$ are $C^\infty$ jointly in $(t,x)$ on $[0,T)\times\mathbb R^3$ and $1$-periodic in each coordinate, and
$\mathrm{div}\,u=0$ and the equation hold for every $t\in[0,T)$ and $x\in\mathbb R^3$. Then $\omega=\mathrm{curl}\,u$ satisfies
$\partial_t\omega+(u\cdot\nabla)\omega=(\omega\cdot\nabla)u+\nu\Delta\omega+\mathrm{curl}\,F$ for every $t\in(0,T)$ and $x\in\mathbb R^3$.
PAPER_QUOTE_END

Theorem (Biot--Savart on trigonometric polynomials), quoted verbatim:

PAPER_QUOTE_BEGIN
On the $k$-th Fourier coefficient, $\mathrm{curl}$ acts as $\hat u\mapsto ik\times\hat u$ and $\mathrm{div}$ as $\hat u\mapsto ik\cdot\hat u$.
For each nonzero wavevector $k\in\mathbb Z^3$ and amplitude $a\in\mathbb C^3$ with $a\perp k$ ($k\cdot a=0$), the mode $b=\frac{ik\times a}{|k|^2}e^{ik\cdot x}$
satisfies $\mathrm{curl}\,b=a\,e^{ik\cdot x}$, and $\mathrm{div}\,b=0$ (for every $a$); and it is the unique such divergence-free
mode: if $k\cdot\hat u=0$ and $ik\times\hat u=a$, then $\hat u=\frac{ik\times a}{|k|^2}$. Summing gives a right inverse of curl on mean-zero divergence-free trigonometric polynomials:
for every finite list of real modes $\cos(K\cdot x)\,a+\sin(K\cdot x)\,b$ with $K\in\mathbb R^3$, $|K|^2\neq0$ and $K\cdot a=K\cdot b=0$, the sum of the potentials
$\cos(K\cdot x)\,\frac{K\times b}{|K|^2}-\sin(K\cdot x)\,\frac{K\times a}{|K|^2}$ has curl equal to the sum of the modes.
PAPER_QUOTE_END

Corollary (Velocity form => vorticity form), quoted verbatim:

PAPER_QUOTE_BEGIN
Let $P$ and $\mathrm{curl}^{-1}$ be maps on vector fields on $\mathbb R^3$ and let $\mathcal A$ be a class of fields with
$\mathrm{curl}(\mathrm{curl}^{-1}g)=g$ for every $g\in\mathcal A$. If
$-\kappa P(|\omega(t)|^2\omega(t))\in\mathcal A$ for every $t$, where $\omega(t)=\mathrm{curl}\,u(t)$, then every classical smooth solution $(u,p)$ on $[0,T)\times\mathbb T^3$
(as in the Theorem above) of the tethered NS, with force $F(t)=\mathrm{curl}^{-1}(-\kappa P(|\omega(t)|^2\omega(t)))$, solves \eqref{eq:tv} for every $t\in(0,T)$ and $x\in\mathbb R^3$.
PAPER_QUOTE_END

Lemma (L^2 tether term), quoted verbatim:

PAPER_QUOTE_BEGIN
Let $P$ be a linear map on a real inner-product space with $\ip{Pa}{b}=\ip{a}{Pb}$ and $P(Pa)=Pa$ for all $a,b$. If $P\omega=\omega$, then $\ip{\omega}{-\kappa Pg}=-\kappa\ip{\omega}{g}$;
that is, $\ip{\omega}{-\kappa Pg}=-\kappa Q$ whenever $\ip{\omega}{g}=Q$.
With $g=|\omega|^2\omega$ the integrand is $\omega\cdot(|\omega|^2\omega)=|\omega|^4$ pointwise, so $Q=\int|\omega|^4=\|\omega\|_4^4$ and this equals $-\kappa\|\omega\|_4^4$.
PAPER_QUOTE_END

Theorem thm:L2, quoted verbatim:

PAPER_QUOTE_BEGIN
Let $E,E',S,D,Q:\mathbb R\to\mathbb R$ and $\nu,\kappa,C,T\in\mathbb R$ with $\nu\ge0$ and $\kappa>0$. Assume $D\ge0$, $E\ge0$ and $Q\ge0$ on $[0,T)$
and $E(0)\ge0$ (in the application $E=\tfrac12\|\omega\|_2^2$, $D=\|\nabla\omega\|_2^2$ and $Q=\|\omega\|_4^4$ are norms, so these hold),
and that $E$ is continuous on $[0,T]$ with right derivative $E'$ on $[0,T)$. Assume, on $[0,T)$, $E'=S-\nu D-\kappa Q$ (Cited Prop.~\ref{cp:EI}),
$S\le C\sqrt{2E}\sqrt Q$ (Cited Prop.~\ref{cp:CZ}), and $(2E)^2\le Q$ (Cited Prop.~\ref{cp:Holder}). Then
$E(t)\le\max(E_0,\,C^2/(2\kappa^2))$ for every $t\in[0,T]$, where $E_0=E(0)$.
PAPER_QUOTE_END

Lemma (Tether is sign-definite at H^1), quoted verbatim:

PAPER_QUOTE_BEGIN
For $\omega\in\mathbb R^3$ and $D=\nabla\omega$ (any real $3\times3$ matrix $D_{ij}=\partial_j\omega_i$), with
$\partial_j(|\omega|^2\omega_i)=|\omega|^2D_{ij}+2\omega_i\sum_k\omega_kD_{kj}$ by the chain rule,
$\sum_{ij}D_{ij}\,\partial_j(|\omega|^2\omega_i)=|\omega|^2|D|^2+\tfrac12\sum_j(2\sum_k\omega_kD_{kj})^2\ge0$,
with no alignment assumption.
PAPER_QUOTE_END

Theorem thm:H1, quoted verbatim:

PAPER_QUOTE_BEGIN
Let $G,G',L,J,N:\mathbb R\to\mathbb R$ and $A,\nu,\kappa,T\in\mathbb R$ with $A\ge0$, $\nu>0$ and $\kappa\ge0$. Assume $G\ge0$, $L\ge0$ and $J\ge0$ on $[0,T)$
(in the application $G=\|\nabla\omega\|_2^2$, $L=\|\Delta\omega\|_2$ and the tether term $J$ of the Lemma above are nonnegative),
and that $G$ is continuous on $[0,T]$ with right derivative $G'$ on $[0,T)$. Assume, on $[0,T)$, $G'=2(-\nu L^2-\kappa J+N)$
(Cited Prop.~\ref{cp:H1I}) and $N\le A\,G^{1/4}L^{3/2}$ (Cited Prop.~\ref{cp:NL}). Then
$G(t)\le G(0)\exp\!\big(\tfrac{27A^4}{16\nu^3}t\big)$ for every $t\in[0,T]$.
PAPER_QUOTE_END

Log-loss paragraph, quoted verbatim:

PAPER_QUOTE_BEGIN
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
PAPER_QUOTE_END

Theorem (Global smoothness of the tethered system, conditional), quoted verbatim:

PAPER_QUOTE_BEGIN
The solution is recorded abstractly, for any solution structure satisfying the stated hypotheses: a controlled quantity $y$ (for example $\|\omega(t)\|_\infty$)
with $y(0)\ge0$ and right derivative $y'$, norms $Z$ and $Z_0$ (for $\|\omega\|_{H^s}$ and $\|\omega\|_{L^2}$), and a predicate $\mathcal S(T)$,
``smooth on $[0,T]$'', that holds for $T=0$ and passes from $T$ to every $T'\le T$. Let $C\ge0$ and $\kappa,C_{abs}\in\mathbb R$ with
$\kappa''=\kappa/2-C_{abs}>0$.
Assume the tethered log inequality (Cited Prop.~\ref{cp:NSlog}), higher-norm control (for every $T>0$ with $\mathcal S(T')$ for all $T'<T$ there are
$Z_b,Z_{0b}\ge0$ with $0\le Z\le Z_b$ and $Z_0\le Z_{0b}$ on $[0,T)$), BKM continuation
(Cited Prop.~\ref{cp:BKM}) and local continuation (Cited Prop.~\ref{cp:LC}). Then the solution is smooth on $[0,T]$ for every $T$.
Higher-norm control is itself discharged by Theorems~\ref{thm:L2} and \ref{thm:H1} together with Cited Prop.~\ref{cp:boot}: it follows from
a uniform bound $Z_0\le Z_{0b}$ on $[0,\infty)$ with $Z_{0b}\ge0$, a bound $G\le G_b$ on $[0,T)$ for every $T>0$ with $\mathcal S(T')$ for all $T'<T$, and Cited Prop.~\ref{cp:boot}.
PAPER_QUOTE_END

Cited Proposition cp:boot (hypothesis written out in the theorem), quoted verbatim:

PAPER_QUOTE_BEGIN
\begin{hypothesis}[\lean{H1ToHsBootstrap}]\label{cp:boot} $H^1$ bounds on $[0,T)$ imply $H^s$ bounds for all $s$: for every $T>0$ and $G_b$ with $G\le G_b$ on $[0,T)$ there is $Z_b\ge0$ with $0\le Z\le Z_b$ on $[0,T)$. For plain NS this is classical parabolic regularity~\cite{Temam,CF,MB}. \textbf{The tether-specific step (controlling $\kappa P(|\omega|^2\omega)$ in $H^s$, which is plausible since $H^2\subset L^\infty$ in 3D) is not in the literature and remains to be proved.}\end{hypothesis}
PAPER_QUOTE_END

Cited Proposition cp:NSlog (hypothesis written out in the theorem), quoted verbatim:

PAPER_QUOTE_BEGIN
\begin{hypothesis}[\lean{NSTetherLogInequality}, \lean{NSTetherEnstrophyInequality}]\label{cp:NSlog} The integrated (time-continuous) form of the pointwise inequality along the solution: for every $T$ with $\mathcal S(T)$, $y$ is continuous on $[0,T]$ with right derivative $y'$ on $[0,T)$, and $y'\le C(1+Z_0)\,y+C\log(e+Z)\,y^2-\kappa''y^3$ on $[0,T)$.\end{hypothesis}
PAPER_QUOTE_END

Cited Proposition cp:BKM (hypothesis written out in the theorem), quoted verbatim:

PAPER_QUOTE_BEGIN
\begin{hypothesis}[\lean{BKMContinuation}]\label{cp:BKM} Beale--Kato--Majda~\cite{BKM}: bounded $\|\omega\|_\infty$ on $[0,T)$ implies continuation: if $T>0$, $\mathcal S(T')$ for every $T'<T$, and $y\le M$ on $[0,T)$ for some $M$, then $\mathcal S(T)$. Stated for plain NS; its extension to \eqref{eq:tv} is assumed.\end{hypothesis}
PAPER_QUOTE_END

Cited Proposition cp:LC (hypothesis written out in the theorem), quoted verbatim:

PAPER_QUOTE_BEGIN
\begin{hypothesis}[\lean{LocalContinuation}]\label{cp:LC} Local existence for smooth periodic data (Fujita--Kato~\cite{FK}, Kato~\cite{Kato}): if $\mathcal S(T)$, then $\mathcal S(T+\delta)$ for some $\delta>0$.\end{hypothesis}
PAPER_QUOTE_END

Section sec:riccati, Plain Riccati, quoted verbatim:

PAPER_QUOTE_BEGIN
\emph{Plain Riccati.} The function $y(t)=y_0/(1-Cy_0t)$ satisfies $y(0)=y_0$ and solves $y'=Cy^2$ at every $t$ with $1-Cy_0t\neq0$. For $C,y_0>0$ it exceeds every bound before $T^*=1/(Cy_0)$: for every $M$ there is $t\in[0,T^*)$ with $y(t)>M$.
PAPER_QUOTE_END

Section sec:riccati, Tethered, quoted verbatim:

PAPER_QUOTE_BEGIN
\emph{Tethered.} Let $y$ be continuous on $[0,T]$ with right derivative $y'$ on $[0,T)$. If $y'\le Cy^2-\kappa''y^3$ on $[0,T)$ with $\kappa''>0$ and $y(0)\ge0$, then $y(t)\le\max(y(0),C/\kappa'')$ for all $t\in[0,T]$.
PAPER_QUOTE_END

Reading of the paper's terms (fixed here, once):
* `H` is a real inner-product space (`Type`), `u ∈ H`; `Π_u`, `T` are written out (`paperT`);
  "dimension at least 3" is `3 ≤ Module.finrank ℝ H` with `FiniteDimensional ℝ H` in thm:unique and
  `3 ≤ Module.rank ℝ H` in thm:routeA; "bilinear form" is `LinearMap.BilinForm ℝ H`;
  "linear isometry fixing `u`" is `g : H ≃ₗᵢ[ℝ] H` with `g u = u`; "`B = T[c,1,u]`" is pointwise.
* In thm:unique, "(C3) fixes the coefficient" is: for every `c` and every bilinear form equal to
  `T[c,1,u]`, `C3` of it implies `c = κ w`.
* The symmetric/antisymmetric parts are pointwise `(B(F,G) ± B(G,F))/2`; `∇E = u`.
* In prop:ce, `L` is a Lie algebra over a commutative ring `R` (both in `Type`).
* Field-level objects are finite Fourier sums `(Fin 3 → ℤ) →₀ (Fin 3 → ℂ)`; `(sin y,0,0)`,
  `(sin x,0,0)`, `(0,0,sin x)`, `(1,0,0)` are written as their Fourier coefficients; the
  `e^{ix}`, `x`-component coefficient is the value at mode `(1,0,0)`, index `0`, and the
  `e^{i(x+y)}`, `z`-component coefficient the value at mode `(0,1,0)+(1,0,0)`, index `2`.
* "Real fields": `â_{-k} = conj(â_k)`; "`κ, w` real" means `κ w : ℝ` cast to `ℂ`.
* `𝕋³` fields are `1`-periodic fields on `ℝ³` (`EuclideanSpace ℝ (Fin 3)`); "`C^∞` jointly in
  `(t,x)` on `[0,T) × ℝ³`" is `ContDiffOn ℝ ((⊤ : ℕ∞) : WithTop ℕ∞)` (exponent `∞`, i.e. `C^∞`, not analytic `ω`)
  on `Set.Ico 0 T ×ˢ univ`; `∂ₜ` is `deriv` in `t`; the identities hold for every `x`.
* In the Corollary, `P`, `curl⁻¹` are arbitrary maps on vector fields and `𝒜` an arbitrary class.
* In thm:L2, thm:H1, the comparison bound and the global theorem, "continuous on `[0,T]` with right
  derivative `y'` on `[0,T)`" is `ContinuousOn` on `Icc 0 T` and `HasDerivWithinAt … (Ici x) x` for
  `x ∈ Ico 0 T`; `G^{1/4} L^{3/2}` is `√(√G) (√L)³`.
* The global theorem is stated for any solution structure satisfying the stated hypotheses: `y`,
  `y'`, `Z`, `Z₀`, and a predicate `𝒮` with `𝒮 0`, monotone downward, `y 0 ≥ 0`; `κ'' = κ/2 - C_abs`.

Scope: every result is an exact statement about the stated (abstract or concrete) model under its
stated hypotheses. The cited propositions are hypotheses, never axioms. No Navier–Stokes
regularity or Millennium claim is made; the Frohmanian Tether Hypothesis stays open.
-/

namespace TruthGate

open Frohman.Tether
open scoped InnerProductSpace RealInnerProductSpace Matrix

-- TRUTH-GATE LOCK BEGIN
/-! ### Paper-side notation, transcribed from the paper's own definitions -/

/-- Paper, Section sec:geom: `T[κ,w,u](F,G) = -(κ w) ⟪Π_u F, Π_u G⟫` with
`Π_u x = x - (⟪u,x⟫/‖u‖²) u`, written with the paper's formulas. -/
noncomputable def paperT {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (κ w : ℝ) (u F G : H) : ℝ :=
  -(κ * w) * ⟪F - (⟪u, F⟫ / ‖u‖ ^ 2) • u, G - (⟪u, G⟫ / ‖u‖ ^ 2) • u⟫

/-- Paper, Theorem thm:jacobi: the tethered bracket `{a,b} = P(a,b) + T(a,b) u`. -/
noncomputable def paperBr {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (P : H → H → H) (κ w : ℝ) (u a b : H) : H :=
  P a b + paperT κ w u a b • u

/-- Paper, Theorem thm:jacobi: the mixed term `M(a,b,c) = P(T(a,b) u, c) + T(P(a,b), c) u`. -/
noncomputable def paperM {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (P : H → H → H) (κ w : ℝ) (u a b c : H) : H :=
  P (paperT κ w u a b • u) c + paperT κ w u (P a b) c • u

/-- Paper, Proposition prop:ce: `d₁ f (x,y) = -f([x,y])`. -/
def paperD1 {R L : Type} [CommRing R] [LieRing L] [LieAlgebra R L] (f : L →ₗ[R] R)
    (x y : L) : R :=
  -f ⁅x, y⁆

/-- Paper, Proposition prop:ce: `d₂ c (x,y,z) = -c([x,y],z) + c([x,z],y) - c([y,z],x)`. -/
def paperD2 {R L : Type} [CommRing R] [LieRing L] (c : L → L → R) (x y z : L) : R :=
  -c ⁅x, y⁆ z + c ⁅x, z⁆ y - c ⁅y, z⁆ x

/-- Paper, Section sec:fieldjacobi: `Π_u x = x - (⟨u,x⟩/⟨u,u⟩) u` on Fourier fields. -/
noncomputable def paperPiF (u x : FieldJacobi.Fld) : FieldJacobi.Fld :=
  x - (FieldJacobi.pr u x / FieldJacobi.pr u u) • u

/-- Paper, Section sec:fieldjacobi: `T(a,b) = -(κ w) ⟨Π_u a, Π_u b⟩ u`. -/
noncomputable def paperTetF (κ w : ℂ) (u a b : FieldJacobi.Fld) : FieldJacobi.Fld :=
  (-(κ * w) * FieldJacobi.pr (paperPiF u a) (paperPiF u b)) • u

/-- Paper, Section sec:fieldjacobi: the tethered bracket `[a,b] + T(a,b)`. -/
noncomputable def paperBrT (κ w : ℂ) (u a b : FieldJacobi.Fld) : FieldJacobi.Fld :=
  FieldJacobi.br a b + paperTetF κ w u a b

/-- The Jacobiator of the tethered field bracket. -/
noncomputable def paperJacT (κ w : ℂ) (u a b c : FieldJacobi.Fld) : FieldJacobi.Fld :=
  paperBrT κ w u (paperBrT κ w u a b) c + paperBrT κ w u (paperBrT κ w u b c) a +
    paperBrT κ w u (paperBrT κ w u c a) b

/-- Paper, Theorem thm:fieldjacobi (b): the cyclic sum of the mixed terms `[T(a,b),c] + T([a,b],c)`. -/
noncomputable def paperMixedSum (κ w : ℂ) (u a b c : FieldJacobi.Fld) : FieldJacobi.Fld :=
  (FieldJacobi.br (paperTetF κ w u a b) c + paperTetF κ w u (FieldJacobi.br a b) c) +
    (FieldJacobi.br (paperTetF κ w u b c) a + paperTetF κ w u (FieldJacobi.br b c) a) +
    (FieldJacobi.br (paperTetF κ w u c a) b + paperTetF κ w u (FieldJacobi.br c a) b)

/-- Paper, Section sec:fieldjacobi: divergence-free means `k · â_k = 0` for every mode `k`. -/
def paperDivFree (a : FieldJacobi.Fld) : Prop :=
  ∀ k : Fin 3 → ℤ, (fun i => (k i : ℂ)) ⬝ᵥ a k = 0

/-- Paper, Theorem thm:fieldjacobi (c): `â_k` has zero `y`- and `z`-components for every `k`. -/
def paperXOnly (a : FieldJacobi.Fld) : Prop :=
  ∀ k : Fin 3 → ℤ, a k 1 = 0 ∧ a k 2 = 0

/-- `(sin x, 0, 0) = (e^{ix} - e^{-ix})/(2i) e_x` as a finite Fourier sum. -/
noncomputable def paperUX : FieldJacobi.Fld :=
  Finsupp.single ![1, 0, 0] ![-Complex.I / 2, 0, 0] + Finsupp.single (-![1, 0, 0]) ![Complex.I / 2, 0, 0]

/-- `(sin y, 0, 0)` as a finite Fourier sum. -/
noncomputable def paperUY : FieldJacobi.Fld :=
  Finsupp.single ![0, 1, 0] ![-Complex.I / 2, 0, 0] + Finsupp.single (-![0, 1, 0]) ![Complex.I / 2, 0, 0]

/-- `(0, 0, sin x)` as a finite Fourier sum. -/
noncomputable def paperAZ : FieldJacobi.Fld :=
  Finsupp.single ![1, 0, 0] ![0, 0, -Complex.I / 2] + Finsupp.single (-![1, 0, 0]) ![0, 0, Complex.I / 2]

/-- The constant field `(1, 0, 0)` (mode `k = 0`). -/
noncomputable def paperEX : FieldJacobi.Fld :=
  Finsupp.single 0 ![1, 0, 0]

/-- Paper, Section sec:metriplectic: `d(a) = -κ w ⟨Π_u a, Π_u a⟩`. -/
noncomputable def paperDiss (κ w : ℂ) (u a : FieldJacobi.Fld) : ℂ :=
  -(κ * w) * FieldJacobi.pr (paperPiF u a) (paperPiF u a)

/-- Paper, Section sec:metriplectic: a field is real when `â_{-k} = conj(â_k)`. -/
def paperIsReal (a : FieldJacobi.Fld) : Prop :=
  ∀ (p : Fin 3 → ℤ) (i : Fin 3), a (-p) i = starRingEnd ℂ (a p i)

/-- Paper, Theorem "Curl of forced NS": `(u,p)` is a classical smooth solution on `[0,T) × 𝕋³` of
`∂ₜu + (u·∇)u = -∇p + νΔu + F` with `div u = 0`: `u`, `p` are `C^∞` jointly in `(t,x)` on
`[0,T) × ℝ³`, `1`-periodic in each coordinate, and the equations hold for every `t ∈ [0,T)`, `x`. -/
def paperClassical (ν : ℝ) (F : ℝ → Torus.R3 → Torus.R3) (u : ℝ → Torus.R3 → Torus.R3)
    (p : ℝ → Torus.R3 → ℝ) (T : ℝ) : Prop :=
  ContDiffOn ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) (fun q : ℝ × Torus.R3 => u q.1 q.2) (Set.Ico 0 T ×ˢ Set.univ) ∧
  ContDiffOn ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) (fun q : ℝ × Torus.R3 => p q.1 q.2) (Set.Ico 0 T ×ˢ Set.univ) ∧
  ∀ t ∈ Set.Ico 0 T,
    (∀ (x : Torus.R3) (i : Fin 3), u t (x + EuclideanSpace.single i 1) = u t x) ∧
    (∀ (x : Torus.R3) (i : Fin 3), p t (x + EuclideanSpace.single i 1) = p t x) ∧
    (∀ x, Torus.divergence (u t) x = 0) ∧
    (∀ x, deriv (fun s => u s x) t + Torus.advection (u t) x + Torus.grad (p t) x =
      ν • Torus.laplacian (u t) x + F t x)

/-- Paper: `∂ₜω + (u·∇)ω = (ω·∇)u + νΔω + G` at `(t,x)`, with `ω = curl u`. -/
def paperVort (ν : ℝ) (G : ℝ → Torus.R3 → Torus.R3) (u : ℝ → Torus.R3 → Torus.R3) (t : ℝ)
    (x : Torus.R3) : Prop :=
  deriv (fun s => Torus.curl (u s) x) t + ∑ i, (u t x) i • Torus.pd i (Torus.curl (u t)) x =
    ∑ i, (Torus.curl (u t) x) i • Torus.pd i (u t) x + ν • Torus.laplacian (Torus.curl (u t)) x +
      G t x

/-- Paper, Biot–Savart theorem: the integer wavevector `k` viewed in `ℂ³`. -/
def paperKC (k : Fin 3 → ℤ) : Fin 3 → ℂ := fun i => (k i : ℂ)

/-! ### Bridge lemmas (library definitions ↔ the paper's formulas) -/

theorem tether_eq_paperT {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (κ w : ℝ) (u F G : H) : 𝔗_F[κ, w, u] F G = paperT κ w u F G := by
  rw [paperT, frohmanianTether_apply, piU_apply, piU_apply]

theorem eq_tether_iff {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (κ w : ℝ) (u : H) (B : LinearMap.BilinForm ℝ H) :
    B = 𝔗_F[κ, w, u] ↔ ∀ F G, B F G = paperT κ w u F G := by
  constructor
  · rintro rfl F G
    exact tether_eq_paperT κ w u F G
  · intro h
    refine LinearMap.ext₂ fun F G => ?_
    rw [h F G, tether_eq_paperT]

theorem bil_eq_iff {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (X Y : LinearMap.BilinForm ℝ H) : X = Y ↔ ∀ F G, X F G = Y F G :=
  ⟨fun h F G => by rw [h], fun h => LinearMap.ext₂ h⟩

theorem classical_iff {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (P : H → H → H) :
    IsClassicalBracket P ↔ ((∀ x y z, P (x + y) z = P x z + P y z) ∧
      ∀ a b c, P (P a b) c + P (P b c) a + P (P c a) b = 0) :=
  ⟨fun h => ⟨h.add_left, h.jacobi⟩, fun h => ⟨h.1, h.2⟩⟩

theorem jac_eq {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (P : H → H → H) (κ w : ℝ) (u a b c : H) :
    jacobiator (tetheredBracketVec P κ w u) a b c =
      paperBr P κ w u (paperBr P κ w u a b) c + paperBr P κ w u (paperBr P κ w u b c) a +
        paperBr P κ w u (paperBr P κ w u c a) b := by
  simp only [jacobiator, tetheredBracketVec, tetherVec, tether_eq_paperT, paperBr]

theorem mixed_eq {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (P : H → H → H) (κ w : ℝ) (u a b c : H) :
    mixedTerm P κ w u a b c = paperM P κ w u a b c := by
  simp only [mixedTerm, tetherVec, tether_eq_paperT, paperM]

theorem th_100 (x : Torus.R3) : BiotSavart.th ![1, 0, 0] x = x 0 := by
  simp [BiotSavart.th, Fin.sum_univ_three]

theorem shear_eq :
    Shear.shear = fun y : Torus.R3 => BiotSavart.toE ![Real.sin (y 1), 0, 0] := by
  funext y
  first
  | (ext i; fin_cases i <;> simp [Shear.shear, BiotSavart.mode, BiotSavart.th, Fin.sum_univ_three])
  | (apply PiLp.ext; intro i; fin_cases i <;>
      simp [Shear.shear, BiotSavart.mode, BiotSavart.th, Fin.sum_univ_three])

theorem shearBad_eq :
    Shear.shearBad = fun y : Torus.R3 => BiotSavart.toE ![Real.sin (y 0), 0, 0] := by
  funext y
  first
  | (ext i; fin_cases i <;> simp [Shear.shearBad, BiotSavart.mode, BiotSavart.th, Fin.sum_univ_three])
  | (apply PiLp.ext; intro i; fin_cases i <;>
      simp [Shear.shearBad, BiotSavart.mode, BiotSavart.th, Fin.sum_univ_three])

/-! ### Lemma (Basic properties) -/

/-- Library statements: `frohmanianTether_symm`, `frohmanianTether_self_nonpos_of_mul_nonneg`,
`degeneracy_verification`, `frohmanianTether_invariant`. -/
def formal_claim_basic : Prop :=
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (κ w : ℝ) (u F G : H),
      𝔗_F[κ, w, u] F G = 𝔗_F[κ, w, u] G F) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (κ w : ℝ), 0 ≤ κ * w →
      ∀ (u F : H), 𝔗_F[κ, w, u] F F ≤ 0) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (κ w : ℝ) (u F : H),
      𝔗_F[κ, w, u] F (kineticEnergyGradient u) = 0) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (κ w : ℝ) (u : H),
      InvariantUnderCoadjointAction u (frohmanianTether κ w u))

/-- The paper's Lemma (Basic properties), (a)–(d), for every `H`, `u` (see the sentence after the
standing assumptions). -/
def paper_claim_basic : Prop :=
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (κ w : ℝ) (u F G : H),
      paperT κ w u F G = paperT κ w u G F) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (κ w : ℝ), 0 ≤ κ * w →
      ∀ (u F : H), paperT κ w u F F ≤ 0) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (κ w : ℝ) (u F : H),
      paperT κ w u F u = 0) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (κ w : ℝ) (u : H),
      ∀ g : H ≃ₗᵢ[ℝ] H, g u = u → ∀ F G, paperT κ w u (g F) (g G) = paperT κ w u F G)

theorem corr_basic : formal_claim_basic ↔ paper_claim_basic := by
  unfold formal_claim_basic paper_claim_basic
  simp only [InvariantUnderCoadjointAction, kineticEnergyGradient, tether_eq_paperT]

/-! ### Theorem thm:unique -/

/-- Library statements: `admissible_eq_smul_frohmanianTether`, `uniqueness_of_minimal_metric_tether`. -/
def formal_claim_unique : Prop :=
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] [FiniteDimensional ℝ H],
      3 ≤ Module.finrank ℝ H → ∀ (u : H), u ≠ 0 → ∀ (B : LinearMap.BilinForm ℝ H),
      (∀ F G, B F G = B G F) → InvariantUnderCoadjointAction u B →
      DegenerateWRTKineticEnergy u B → ∃ c : ℝ, B = 𝔗_F[c, 1, u]) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] [FiniteDimensional ℝ H],
      3 ≤ Module.finrank ℝ H → ∀ (κ w : ℝ) (u : H), u ≠ 0 →
      ∀ (C3 : LinearMap.BilinForm ℝ H → Prop), (∀ c : ℝ, C3 (𝔗_F[c, 1, u]) → c = κ * w) →
      ∀ (B : LinearMap.BilinForm ℝ H), IsAdmissibleCorrection u C3 B → B = 𝔗_F[κ, w, u])

/-- The paper's Theorem thm:unique, both sentences, with (C1), (C2) and the coefficient-fixing
condition on (C3) written out. -/
def paper_claim_unique : Prop :=
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] [FiniteDimensional ℝ H],
      3 ≤ Module.finrank ℝ H → ∀ (u : H), u ≠ 0 → ∀ (B : LinearMap.BilinForm ℝ H),
      (∀ F G, B F G = B G F) →
      (∀ g : H ≃ₗᵢ[ℝ] H, g u = u → ∀ F G, B (g F) (g G) = B F G) →
      (∀ F, B F u = 0) → ∃ c : ℝ, ∀ F G, B F G = paperT c 1 u F G) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] [FiniteDimensional ℝ H],
      3 ≤ Module.finrank ℝ H → ∀ (κ w : ℝ) (u : H), u ≠ 0 →
      ∀ (C3 : LinearMap.BilinForm ℝ H → Prop),
      (∀ (c : ℝ) (Tc : LinearMap.BilinForm ℝ H), (∀ F G, Tc F G = paperT c 1 u F G) → C3 Tc →
        c = κ * w) →
      ∀ (B : LinearMap.BilinForm ℝ H),
      ((∀ F G, B F G = B G F) ∧ (∀ g : H ≃ₗᵢ[ℝ] H, g u = u → ∀ F G, B (g F) (g G) = B F G) ∧
        (∀ F, B F u = 0) ∧ C3 B) →
      ∀ F G, B F G = paperT κ w u F G)

theorem corr_unique : formal_claim_unique ↔ paper_claim_unique := by
  unfold formal_claim_unique paper_claim_unique
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨?_, ?_⟩
    · intro H _ _ _ hdim u hu B hs hc1 hc2
      obtain ⟨c, hc⟩ := h1 H hdim u hu B hs hc1 hc2
      exact ⟨c, (eq_tether_iff c 1 u B).1 hc⟩
    · intro H _ _ _ hdim κ w u hu C3 hfix B hB
      refine (eq_tether_iff κ w u B).1
        (h2 H hdim κ w u hu C3 ?_ B ⟨hB.1, hB.2.1, hB.2.2.1, hB.2.2.2⟩)
      intro c hc
      exact hfix c (𝔗_F[c, 1, u]) ((eq_tether_iff c 1 u _).1 rfl) hc
  · rintro ⟨h1, h2⟩
    refine ⟨?_, ?_⟩
    · intro H _ _ _ hdim u hu B hs hc1 hc2
      obtain ⟨c, hc⟩ := h1 H hdim u hu B hs hc1 hc2
      exact ⟨c, (eq_tether_iff c 1 u B).2 hc⟩
    · intro H _ _ _ hdim κ w u hu C3 hfix B hB
      refine (eq_tether_iff κ w u B).2
        (h2 H hdim κ w u hu C3 ?_ B ⟨hB.symm, hB.c1, hB.c2, hB.c3⟩)
      intro c Tc hT hC
      rw [(eq_tether_iff c 1 u Tc).2 hT] at hC
      exact hfix c hC

/-! ### Definition def:routeA and Theorem thm:routeA -/

/-- The repository's main statements: `routeA_determines_kappa_of_matching` (first two sentences
of `thm:routeA`) and `routeA_admissible_iff` (third sentence). -/
def formal_claim_routeA : Prop :=
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H], 3 ≤ Module.rank ℝ H →
    ∀ {S w κ : ℝ}, w ≠ 0 → ∀ {u ω : H}, u ≠ 0 →
      ⟪u, ω⟫ = 0 → ‖ω‖ = 1 → 𝔗_F[κ, w, u] ω ω + S * w = 0 → κ = S) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H], 3 ≤ Module.rank ℝ H →
    ∀ {S w : ℝ}, 0 ≤ S → 0 < w → ∀ {u ω : H}, u ≠ 0 → ⟪u, ω⟫ = 0 → ‖ω‖ = 1 →
      ∀ B : LinearMap.BilinForm ℝ H,
        IsAdmissibleCorrection u (RouteAFeedback S w u ω) B ↔ ∃ κ, κ = S ∧ B = 𝔗_F[κ, w, u])

/-- The paper's Theorem thm:routeA (all three sentences) with Definition def:routeA, written with
the paper's formulas for `Π_u` and `T` and the paper's conditions (C1), (C2), (C3-A). -/
def paper_claim_routeA : Prop :=
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H], 3 ≤ Module.rank ℝ H →
    ∀ (u : H), u ≠ 0 → ∀ (κ w S : ℝ) (ω : H),
      ⟪ω, u⟫ = 0 → ‖ω‖ = 1 → w ≠ 0 →
      (let Pu : H → H := fun x => x - (⟪u, x⟫ / ‖u‖ ^ 2) • u;
        -(κ * w) * ⟪Pu ω, Pu ω⟫ + S * w = 0) →
      κ = S) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H], 3 ≤ Module.rank ℝ H →
    ∀ (u : H), u ≠ 0 → ∀ (S w : ℝ) (ω : H),
      ⟪ω, u⟫ = 0 → ‖ω‖ = 1 → 0 ≤ S → 0 < w →
      ∀ B : LinearMap.BilinForm ℝ H,
        ((∀ F G, B F G = B G F) ∧
          (∀ g : H ≃ₗᵢ[ℝ] H, g u = u → ∀ F G, B (g F) (g G) = B F G) ∧
          (∀ F, B F u = 0) ∧
          ((∀ F, B F F ≤ 0) ∧ B ω ω + S * w = 0 ∧
            ∀ F G, ⟪F, u⟫ = 0 → ⟪G, u⟫ = 0 → (B F G - B G F) / 2 = 0)) ↔
        ∃ κ : ℝ, κ = S ∧
          let Pu : H → H := fun x => x - (⟪u, x⟫ / ‖u‖ ^ 2) • u;
          ∀ F G, B F G = -(κ * w) * ⟪Pu F, Pu G⟫)

/-- The fixed correspondence between the formal statement and the paper's claim. -/
theorem corr_routeA : formal_claim_routeA ↔ paper_claim_routeA := by
  have hT : ∀ {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (κ w : ℝ) (u : H)
      (B : LinearMap.BilinForm ℝ H),
      B = 𝔗_F[κ, w, u] ↔
        ∀ F G, B F G = -(κ * w) * ⟪F - (⟪u, F⟫ / ‖u‖ ^ 2) • u, G - (⟪u, G⟫ / ‖u‖ ^ 2) • u⟫ := by
    intro H _ _ κ w u B
    constructor
    · rintro rfl F G
      rw [frohmanianTether_apply, piU_apply, piU_apply]
    · intro h
      refine LinearMap.ext₂ fun F G => ?_
      rw [h F G, frohmanianTether_apply, piU_apply, piU_apply]
  have hA : ∀ {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (S w : ℝ) (u ω : H)
      (B : LinearMap.BilinForm ℝ H), ⟪u, ω⟫ = 0 → ‖ω‖ = 1 →
      (IsAdmissibleCorrection u (RouteAFeedback S w u ω) B ↔
        ((∀ F G, B F G = B G F) ∧
          (∀ g : H ≃ₗᵢ[ℝ] H, g u = u → ∀ F G, B (g F) (g G) = B F G) ∧
          (∀ F, B F u = 0) ∧
          ((∀ F, B F F ≤ 0) ∧ B ω ω + S * w = 0 ∧
            ∀ F G, ⟪F, u⟫ = 0 → ⟪G, u⟫ = 0 → (B F G - B G F) / 2 = 0))) := by
    intro H _ _ S w u ω B hω hn
    constructor
    · intro h
      refine ⟨h.symm, h.c1, h.c2, h.c3.nonpos, h.c3.matches_stretching, ?_⟩
      intro F G hF hG
      have := h.c3.jacobi_reduced F G (by rw [real_inner_comm]; exact hF)
        (by rw [real_inner_comm]; exact hG)
      rwa [antiPart_apply] at this
    · rintro ⟨hs, h1, h2, hnp, hm, hj⟩
      refine ⟨hs, h1, h2, ⟨hnp, hω, hn, hm, ?_⟩⟩
      intro F G hF hG
      rw [antiPart_apply]
      exact hj F G (by rw [real_inner_comm]; exact hF) (by rw [real_inner_comm]; exact hG)
  unfold formal_claim_routeA paper_claim_routeA
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨?_, ?_⟩
    · intro H _ _ hdim u hu κ w S ω hperp hunit hw hm
      refine h1 H hdim hw hu (by rw [real_inner_comm]; exact hperp) hunit ?_
      simp only [frohmanianTether_apply, piU_apply]
      exact hm
    · intro H _ _ hdim u hu S w ω hperp hunit hS hw B
      have hω : ⟪u, ω⟫ = 0 := by rw [real_inner_comm]; exact hperp
      rw [← hA S w u ω B hω hunit, h2 H hdim hS hw hu hω hunit B]
      exact exists_congr fun κ => and_congr Iff.rfl (hT κ w u B)
  · rintro ⟨h1, h2⟩
    refine ⟨?_, ?_⟩
    · intro H _ _ hdim S w κ hw u ω hu hperp hunit hm
      refine h1 H hdim u hu κ w S ω (by rw [real_inner_comm]; exact hperp) hunit hw ?_
      simp only [frohmanianTether_apply, piU_apply] at hm
      exact hm
    · intro H _ _ hdim S w hS hw u ω hu hω hunit B
      rw [hA S w u ω B hω hunit, h2 H hdim u hu S w ω (by rw [real_inner_comm]; exact hω) hunit hS hw B]
      exact exists_congr fun κ => and_congr Iff.rfl (hT κ w u B).symm

/-! ### Theorem thm:jacobi -/

/-- Library statements: `jacobiator_eq_mixed`, `jacobi_iff_mixed_cancel`,
`jacobiator_eq_zero_of_central`. -/
def formal_claim_jacobi : Prop :=
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (P : H → H → H),
      IsClassicalBracket P → ∀ (κ w : ℝ) (u a b c : H),
      jacobiator (tetheredBracketVec P κ w u) a b c =
        mixedTerm P κ w u a b c + mixedTerm P κ w u b c a + mixedTerm P κ w u c a b) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (P : H → H → H),
      IsClassicalBracket P → ∀ (κ w : ℝ) (u : H) (R : Set H),
      ((∀ a ∈ R, ∀ b ∈ R, ∀ c ∈ R, jacobiator (tetheredBracketVec P κ w u) a b c = 0) ↔
        ∀ a ∈ R, ∀ b ∈ R, ∀ c ∈ R,
          mixedTerm P κ w u a b c + mixedTerm P κ w u b c a + mixedTerm P κ w u c a b = 0)) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (u : H) (P : H → H → H),
      IsClassicalBracket P → (∀ c, P u c = 0) → (∀ (r : ℝ) (x z : H), P (r • x) z = r • P x z) →
      (∀ a b, piU u (P a b) = 0) →
      ∀ (κ w : ℝ) (a b c : H), jacobiator (tetheredBracketVec P κ w u) a b c = 0)

/-- The paper's Theorem thm:jacobi, with the classical bracket, the tethered bracket, the
Jacobiator and the mixed term written out. -/
def paper_claim_jacobi : Prop :=
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (P : H → H → H),
      ((∀ x y z, P (x + y) z = P x z + P y z) ∧
        ∀ a b c, P (P a b) c + P (P b c) a + P (P c a) b = 0) →
      ∀ (κ w : ℝ) (u a b c : H),
      paperBr P κ w u (paperBr P κ w u a b) c + paperBr P κ w u (paperBr P κ w u b c) a +
          paperBr P κ w u (paperBr P κ w u c a) b =
        paperM P κ w u a b c + paperM P κ w u b c a + paperM P κ w u c a b) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (P : H → H → H),
      ((∀ x y z, P (x + y) z = P x z + P y z) ∧
        ∀ a b c, P (P a b) c + P (P b c) a + P (P c a) b = 0) →
      ∀ (κ w : ℝ) (u : H) (R : Set H),
      ((∀ a ∈ R, ∀ b ∈ R, ∀ c ∈ R,
          paperBr P κ w u (paperBr P κ w u a b) c + paperBr P κ w u (paperBr P κ w u b c) a +
            paperBr P κ w u (paperBr P κ w u c a) b = 0) ↔
        ∀ a ∈ R, ∀ b ∈ R, ∀ c ∈ R,
          paperM P κ w u a b c + paperM P κ w u b c a + paperM P κ w u c a b = 0)) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (u : H) (P : H → H → H),
      ((∀ x y z, P (x + y) z = P x z + P y z) ∧
        ∀ a b c, P (P a b) c + P (P b c) a + P (P c a) b = 0) →
      (∀ c, P u c = 0) → (∀ (r : ℝ) (x z : H), P (r • x) z = r • P x z) →
      (∀ a b, P a b - (⟪u, P a b⟫ / ‖u‖ ^ 2) • u = 0) →
      ∀ (κ w : ℝ) (a b c : H),
      paperBr P κ w u (paperBr P κ w u a b) c + paperBr P κ w u (paperBr P κ w u b c) a +
        paperBr P κ w u (paperBr P κ w u c a) b = 0)

theorem corr_jacobi : formal_claim_jacobi ↔ paper_claim_jacobi := by
  unfold formal_claim_jacobi paper_claim_jacobi
  simp only [classical_iff, jac_eq, mixed_eq, piU_apply]

/-! ### Theorem (Metriplectic split) -/

/-- Library statements: `split_unique`, `symPart_add_antiPart`, `symPart_symm`, `antiPart_antisymm`,
`symPart_frohmanianTether`, `antiPart_frohmanianTether`, `metriplectic_energy_conserved`. -/
def formal_claim_split : Prop :=
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H]
      (B S A : LinearMap.BilinForm ℝ H), B = S + A → (∀ F G, S F G = S G F) →
      (∀ F G, A F G = -A G F) → S = symPart B ∧ A = antiPart B) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (B : LinearMap.BilinForm ℝ H),
      symPart B + antiPart B = B) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (B : LinearMap.BilinForm ℝ H)
      (F G : H), symPart B F G = symPart B G F) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (B : LinearMap.BilinForm ℝ H)
      (F G : H), antiPart B F G = -antiPart B G F) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (κ w : ℝ) (u : H),
      symPart 𝔗_F[κ, w, u] = 𝔗_F[κ, w, u]) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (κ w : ℝ) (u : H),
      antiPart 𝔗_F[κ, w, u] = 0) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (P : LinearMap.BilinForm ℝ H),
      (∀ F, P F F = 0) → ∀ (κ w : ℝ) (u : H),
      P (kineticEnergyGradient u) (kineticEnergyGradient u) = 0 ∧
        (∀ F, 𝔗_F[κ, w, u] F (kineticEnergyGradient u) = 0) ∧
        metriplecticBracket P κ w u (kineticEnergyGradient u) (kineticEnergyGradient u) = 0)

/-- The paper's Metriplectic-split Theorem, with `B_sym = ½(B + Bᵀ)`, `B_anti = ½(B - Bᵀ)`,
`T` and `∇E = u` written out. -/
def paper_claim_split : Prop :=
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H]
      (B S A : LinearMap.BilinForm ℝ H), (∀ F G, B F G = S F G + A F G) →
      (∀ F G, S F G = S G F) → (∀ F G, A F G = -A G F) →
      (∀ F G, S F G = (B F G + B G F) / 2) ∧ ∀ F G, A F G = (B F G - B G F) / 2) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (B : LinearMap.BilinForm ℝ H)
      (F G : H), (B F G + B G F) / 2 + (B F G - B G F) / 2 = B F G) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (B : LinearMap.BilinForm ℝ H)
      (F G : H), (B F G + B G F) / 2 = (B G F + B F G) / 2) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (B : LinearMap.BilinForm ℝ H)
      (F G : H), (B F G - B G F) / 2 = -((B G F - B F G) / 2)) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (κ w : ℝ) (u : H) (F G : H),
      (paperT κ w u F G + paperT κ w u G F) / 2 = paperT κ w u F G) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (κ w : ℝ) (u : H) (F G : H),
      (paperT κ w u F G - paperT κ w u G F) / 2 = 0) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (P : LinearMap.BilinForm ℝ H),
      (∀ F, P F F = 0) → ∀ (κ w : ℝ) (u : H),
      P u u = 0 ∧ (∀ F, paperT κ w u F u = 0) ∧ P u u + paperT κ w u u u = 0)

theorem corr_split : formal_claim_split ↔ paper_claim_split := by
  unfold formal_claim_split paper_claim_split
  simp only [bil_eq_iff, LinearMap.add_apply, LinearMap.zero_apply, symPart_apply,
    antiPart_apply, metriplecticBracket, kineticEnergyGradient, tether_eq_paperT]

/-! ### Proposition prop:ce -/

/-- Library statements: `CE.d2_d1`, `CE.cocycle_of_coboundary`, `CE.symPart_not_cochain`. -/
def formal_claim_ce : Prop :=
  (∀ (R L : Type) [CommRing R] [LieRing L] [LieAlgebra R L] (f : L →ₗ[R] R) (x y z : L),
      CE.d2 (CE.d1 f) x y z = 0) ∧
  (∀ (R L : Type) [CommRing R] [LieRing L] [LieAlgebra R L] (β : L → L → R) (f : L →ₗ[R] R),
      (∀ x y, CE.antiCorr β x y = CE.d1 f x y) → CE.IsCocycle (CE.antiCorr β)) ∧
  (∀ (R L : Type) [CommRing R] [Invertible (2 : R)] (β : L → L → R),
      CE.IsAlt (CE.symPart β) → CE.symPart β = 0)

/-- The paper's Proposition prop:ce (a)–(c), with `d₁`, `d₂`, cocycles and the symmetrization
written out. -/
def paper_claim_ce : Prop :=
  (∀ (R L : Type) [CommRing R] [LieRing L] [LieAlgebra R L] (f : L →ₗ[R] R) (x y z : L),
      paperD2 (paperD1 f) x y z = 0) ∧
  (∀ (R L : Type) [CommRing R] [LieRing L] [LieAlgebra R L] (β : L → L → R) (f : L →ₗ[R] R),
      (∀ x y, β x y - β y x = paperD1 f x y) →
      (∀ x y, β x y - β y x = -(β y x - β x y)) ∧
        ∀ x y z, paperD2 (fun p q => β p q - β q p) x y z = 0) ∧
  (∀ (R L : Type) [CommRing R] [Invertible (2 : R)] (β : L → L → R),
      (∀ x y, β x y + β y x = -(β y x + β x y)) → ∀ x y, β x y + β y x = 0)

theorem corr_ce : formal_claim_ce ↔ paper_claim_ce := by
  unfold formal_claim_ce paper_claim_ce
  refine and_congr ?_ (and_congr ?_ ?_)
  · simp only [CE.d1, CE.d2, paperD1, paperD2]
  · simp only [CE.d1, CE.d2, CE.IsCocycle, CE.IsAlt, CE.antiCorr, paperD1, paperD2]
  · constructor
    · intro h R L _ _ β hs x y
      exact congrFun (congrFun (h R L β hs) x) y
    · intro h R L _ _ β hs
      funext x y
      exact h R L β hs x y

/-! ### Proposition prop:shear -/

/-- Library statements: `Shear.shear_divFree`, `Shear.shearBad_div`. -/
def formal_claim_shear : Prop :=
  (∀ x, Torus.divergence Shear.shear x = 0) ∧
  (∀ x : Torus.R3, Torus.divergence Shear.shearBad x = Real.cos (BiotSavart.th ![1, 0, 0] x))

/-- The paper's Proposition prop:shear, with the fields `(sin y,0,0)` and `(sin x,0,0)` written
in coordinates. -/
def paper_claim_shear : Prop :=
  (∀ x : Torus.R3,
      Torus.divergence (fun y : Torus.R3 => BiotSavart.toE ![Real.sin (y 1), 0, 0]) x = 0) ∧
  (∀ x : Torus.R3,
      Torus.divergence (fun y : Torus.R3 => BiotSavart.toE ![Real.sin (y 0), 0, 0]) x =
        Real.cos (x 0))

theorem corr_shear : formal_claim_shear ↔ paper_claim_shear := by
  unfold formal_claim_shear paper_claim_shear
  simp only [shear_eq, shearBad_eq, th_100]

/-! ### Theorem thm:fieldjacobi -/

/-- Library statements (`FieldJacobi`): `jacF_eq_zero`, `jacT_eq_mixedSum`,
`br_eq_zero_of_xOnly_divFree`, `xOnly_uY`, `divFree_uY`, `shearY_mixed_cancel`,
`shearY_jacobi_holds`, `not_divFree_uX`, `divFree_eX`, `shearX_mixed_coeff`, `shearX_jacobi_fails`,
`divFree_aZ`, `shearY_transverse_coeff`, `shearY_jacobi_fails_transverse`. -/
def formal_claim_fieldjacobi : Prop :=
  (∀ a b c : FieldJacobi.Fld, FieldJacobi.jacF a b c = 0) ∧
  (∀ u : FieldJacobi.Fld, FieldJacobi.pr u u ≠ 0 → ∀ (κ w : ℂ) (a b c : FieldJacobi.Fld),
      FieldJacobi.jacT κ w u a b c = FieldJacobi.mixedSumF κ w u a b c) ∧
  (∀ a b : FieldJacobi.Fld, FieldJacobi.XOnly a → FieldJacobi.DivergenceFree a →
      FieldJacobi.XOnly b → FieldJacobi.DivergenceFree b → FieldJacobi.br a b = 0) ∧
  FieldJacobi.XOnly FieldJacobi.uY ∧ FieldJacobi.DivergenceFree FieldJacobi.uY ∧
  (∀ (κ w : ℂ) (a b c : FieldJacobi.Fld), FieldJacobi.XOnly a → FieldJacobi.DivergenceFree a →
      FieldJacobi.XOnly b → FieldJacobi.DivergenceFree b → FieldJacobi.XOnly c →
      FieldJacobi.DivergenceFree c → FieldJacobi.mixedSumF κ w FieldJacobi.uY a b c = 0) ∧
  (∀ (κ w : ℂ) (a b c : FieldJacobi.Fld), FieldJacobi.XOnly a → FieldJacobi.DivergenceFree a →
      FieldJacobi.XOnly b → FieldJacobi.DivergenceFree b → FieldJacobi.XOnly c →
      FieldJacobi.DivergenceFree c → FieldJacobi.jacT κ w FieldJacobi.uY a b c = 0) ∧
  ¬ FieldJacobi.DivergenceFree FieldJacobi.uX ∧
  FieldJacobi.DivergenceFree FieldJacobi.eX ∧
  (∀ κ w : ℂ, FieldJacobi.mixedSumF κ w FieldJacobi.uX FieldJacobi.eX FieldJacobi.eX
      FieldJacobi.eX FieldJacobi.kx 0 = 3 / 2 * (κ * w)) ∧
  (∀ κ w : ℂ, κ * w ≠ 0 →
      FieldJacobi.jacT κ w FieldJacobi.uX FieldJacobi.eX FieldJacobi.eX FieldJacobi.eX ≠ 0) ∧
  FieldJacobi.DivergenceFree FieldJacobi.aZ ∧
  (∀ κ w : ℂ, FieldJacobi.mixedSumF κ w FieldJacobi.uY FieldJacobi.aZ FieldJacobi.aZ
      FieldJacobi.aZ (FieldJacobi.ky + FieldJacobi.kx) 2 = 3 * Complex.I / 8 * (κ * w)) ∧
  (∀ κ w : ℂ, κ * w ≠ 0 →
      FieldJacobi.jacT κ w FieldJacobi.uY FieldJacobi.aZ FieldJacobi.aZ FieldJacobi.aZ ≠ 0)

/-- The paper's Theorem thm:fieldjacobi (a)–(e), with the projection, tether, tethered bracket,
Jacobiator, mixed sum, divergence-free condition, the `e_x`-directed class and the fields written
out; the Lie bracket `[·,·]` and the pairing `⟨·,·⟩` are the paper's `br`, `pr`. -/
def paper_claim_fieldjacobi : Prop :=
  (∀ a b c : FieldJacobi.Fld,
      FieldJacobi.br (FieldJacobi.br a b) c + FieldJacobi.br (FieldJacobi.br b c) a +
        FieldJacobi.br (FieldJacobi.br c a) b = 0) ∧
  (∀ u : FieldJacobi.Fld, FieldJacobi.pr u u ≠ 0 → ∀ (κ w : ℂ) (a b c : FieldJacobi.Fld),
      paperJacT κ w u a b c = paperMixedSum κ w u a b c) ∧
  (∀ a b : FieldJacobi.Fld, paperXOnly a → paperDivFree a → paperXOnly b → paperDivFree b →
      FieldJacobi.br a b = 0) ∧
  paperXOnly paperUY ∧ paperDivFree paperUY ∧
  (∀ (κ w : ℂ) (a b c : FieldJacobi.Fld), paperXOnly a → paperDivFree a → paperXOnly b →
      paperDivFree b → paperXOnly c → paperDivFree c → paperMixedSum κ w paperUY a b c = 0) ∧
  (∀ (κ w : ℂ) (a b c : FieldJacobi.Fld), paperXOnly a → paperDivFree a → paperXOnly b →
      paperDivFree b → paperXOnly c → paperDivFree c → paperJacT κ w paperUY a b c = 0) ∧
  ¬ paperDivFree paperUX ∧
  paperDivFree paperEX ∧
  (∀ κ w : ℂ, paperMixedSum κ w paperUX paperEX paperEX paperEX ![1, 0, 0] 0 =
      3 / 2 * (κ * w)) ∧
  (∀ κ w : ℂ, κ * w ≠ 0 → paperJacT κ w paperUX paperEX paperEX paperEX ≠ 0) ∧
  paperDivFree paperAZ ∧
  (∀ κ w : ℂ, paperMixedSum κ w paperUY paperAZ paperAZ paperAZ (![0, 1, 0] + ![1, 0, 0]) 2 =
      3 * Complex.I / 8 * (κ * w)) ∧
  (∀ κ w : ℂ, κ * w ≠ 0 → paperJacT κ w paperUY paperAZ paperAZ paperAZ ≠ 0)

theorem corr_fieldjacobi : formal_claim_fieldjacobi ↔ paper_claim_fieldjacobi := by
  unfold formal_claim_fieldjacobi paper_claim_fieldjacobi
  simp only [FieldJacobi.jacF, FieldJacobi.jacT, FieldJacobi.brT, FieldJacobi.tetF,
    FieldJacobi.piF, FieldJacobi.mixedSumF, FieldJacobi.mixedF, FieldJacobi.DivergenceFree,
    FieldJacobi.XOnly, BiotSavart.kC, FieldJacobi.uX, FieldJacobi.uY, FieldJacobi.aZ,
    FieldJacobi.eX, FieldJacobi.kx, FieldJacobi.ky, paperJacT, paperBrT, paperTetF, paperPiF,
    paperMixedSum, paperDivFree, paperXOnly, paperUX, paperUY, paperAZ, paperEX] <;>
    exact Iff.rfl

/-! ### Section sec:metriplectic (metriplectic reading of the field-level test) -/

/-- Library statements (`FieldMetriplectic`): `tetF_symm`, `tetF_energy_left`, `tetF_energy_right`,
`dissF_shearY`, `dissF_shearX`, `dissF_energy_uY`, `dissF_energy_uX`, `dissF_shear_nonpos`,
`conj_pr`, `pr_self_eq`, `pr_self_re_nonneg`, `isRealF_piF`, `dissF_nonpos`. -/
def formal_claim_fieldmetriplectic : Prop :=
  (∀ (κ w : ℂ) (u a b : FieldJacobi.Fld), FieldJacobi.tetF κ w u a b = FieldJacobi.tetF κ w u b a) ∧
  (∀ u : FieldJacobi.Fld, FieldJacobi.pr u u ≠ 0 → ∀ (κ w : ℂ) (b : FieldJacobi.Fld),
      FieldJacobi.tetF κ w u u b = 0) ∧
  (∀ u : FieldJacobi.Fld, FieldJacobi.pr u u ≠ 0 → ∀ (κ w : ℂ) (a : FieldJacobi.Fld),
      FieldJacobi.tetF κ w u a u = 0) ∧
  (∀ κ w : ℂ, FieldMetriplectic.dissF κ w FieldJacobi.uY FieldJacobi.aZ = -(κ * w) / 2) ∧
  (∀ κ w : ℂ, FieldMetriplectic.dissF κ w FieldJacobi.uX FieldJacobi.eX = -(κ * w)) ∧
  (∀ κ w : ℂ, FieldMetriplectic.dissF κ w FieldJacobi.uY FieldJacobi.uY = 0) ∧
  (∀ κ w : ℂ, FieldMetriplectic.dissF κ w FieldJacobi.uX FieldJacobi.uX = 0) ∧
  (∀ κ w : ℝ, 0 ≤ κ * w →
      (FieldMetriplectic.dissF κ w FieldJacobi.uY FieldJacobi.aZ).re ≤ 0 ∧
      (FieldMetriplectic.dissF κ w FieldJacobi.uY FieldJacobi.aZ).im = 0 ∧
      (FieldMetriplectic.dissF κ w FieldJacobi.uX FieldJacobi.eX).re ≤ 0 ∧
      (FieldMetriplectic.dissF κ w FieldJacobi.uX FieldJacobi.eX).im = 0) ∧
  (∀ a b : FieldJacobi.Fld, FieldMetriplectic.IsRealF a → FieldMetriplectic.IsRealF b →
      starRingEnd ℂ (FieldJacobi.pr a b) = FieldJacobi.pr a b) ∧
  (∀ a : FieldJacobi.Fld, FieldMetriplectic.IsRealF a →
      FieldJacobi.pr a a = ((∑ p ∈ a.support, ∑ i, Complex.normSq (a p i) : ℝ) : ℂ)) ∧
  (∀ a : FieldJacobi.Fld, FieldMetriplectic.IsRealF a →
      0 ≤ (FieldJacobi.pr a a).re ∧ (FieldJacobi.pr a a).im = 0) ∧
  (∀ u a : FieldJacobi.Fld, FieldMetriplectic.IsRealF u → FieldMetriplectic.IsRealF a →
      FieldMetriplectic.IsRealF (FieldJacobi.piF u a)) ∧
  (∀ u a : FieldJacobi.Fld, FieldMetriplectic.IsRealF u → FieldMetriplectic.IsRealF a →
      ∀ κ w : ℝ, 0 ≤ κ * w →
      (FieldMetriplectic.dissF κ w u a).re ≤ 0 ∧ (FieldMetriplectic.dissF κ w u a).im = 0)

/-- The paper's Section sec:metriplectic items 2–3 and the sign condition for real fields, with
`T`, `Π_u`, `d`, real fields and the shear fields written out. -/
def paper_claim_fieldmetriplectic : Prop :=
  (∀ (κ w : ℂ) (u a b : FieldJacobi.Fld), paperTetF κ w u a b = paperTetF κ w u b a) ∧
  (∀ u : FieldJacobi.Fld, FieldJacobi.pr u u ≠ 0 → ∀ (κ w : ℂ) (b : FieldJacobi.Fld),
      paperTetF κ w u u b = 0) ∧
  (∀ u : FieldJacobi.Fld, FieldJacobi.pr u u ≠ 0 → ∀ (κ w : ℂ) (a : FieldJacobi.Fld),
      paperTetF κ w u a u = 0) ∧
  (∀ κ w : ℂ, paperDiss κ w paperUY paperAZ = -(κ * w) / 2) ∧
  (∀ κ w : ℂ, paperDiss κ w paperUX paperEX = -(κ * w)) ∧
  (∀ κ w : ℂ, paperDiss κ w paperUY paperUY = 0) ∧
  (∀ κ w : ℂ, paperDiss κ w paperUX paperUX = 0) ∧
  (∀ κ w : ℝ, 0 ≤ κ * w →
      (paperDiss κ w paperUY paperAZ).re ≤ 0 ∧ (paperDiss κ w paperUY paperAZ).im = 0 ∧
      (paperDiss κ w paperUX paperEX).re ≤ 0 ∧ (paperDiss κ w paperUX paperEX).im = 0) ∧
  (∀ a b : FieldJacobi.Fld, paperIsReal a → paperIsReal b →
      starRingEnd ℂ (FieldJacobi.pr a b) = FieldJacobi.pr a b) ∧
  (∀ a : FieldJacobi.Fld, paperIsReal a →
      FieldJacobi.pr a a = ((∑ p ∈ a.support, ∑ i, Complex.normSq (a p i) : ℝ) : ℂ)) ∧
  (∀ a : FieldJacobi.Fld, paperIsReal a →
      0 ≤ (FieldJacobi.pr a a).re ∧ (FieldJacobi.pr a a).im = 0) ∧
  (∀ u a : FieldJacobi.Fld, paperIsReal u → paperIsReal a → paperIsReal (paperPiF u a)) ∧
  (∀ u a : FieldJacobi.Fld, paperIsReal u → paperIsReal a → ∀ κ w : ℝ, 0 ≤ κ * w →
      (paperDiss κ w u a).re ≤ 0 ∧ (paperDiss κ w u a).im = 0)

theorem corr_fieldmetriplectic : formal_claim_fieldmetriplectic ↔ paper_claim_fieldmetriplectic := by
  unfold formal_claim_fieldmetriplectic paper_claim_fieldmetriplectic
  simp only [FieldJacobi.tetF, FieldJacobi.piF, FieldMetriplectic.dissF,
    FieldMetriplectic.IsRealF, FieldJacobi.uX, FieldJacobi.uY, FieldJacobi.aZ, FieldJacobi.eX,
    FieldJacobi.kx, FieldJacobi.ky, paperTetF, paperPiF, paperDiss, paperIsReal, paperUX,
    paperUY, paperAZ, paperEX] <;>
    exact Iff.rfl

/-! ### Theorem (Curl of forced NS) -/

/-- Library statement: `CurlNS.curlOfForcedNS`. -/
def formal_claim_curlNS : Prop :=
  ∀ ν : ℝ, VorticityTether.CurlOfForcedNS ν

/-- The paper's Theorem "Curl of forced NS", with the classical smooth solution and the vorticity
equation written out. -/
def paper_claim_curlNS : Prop :=
  ∀ (ν : ℝ) (F : ℝ → Torus.R3 → Torus.R3) (u : ℝ → Torus.R3 → Torus.R3)
    (p : ℝ → Torus.R3 → ℝ) (T : ℝ), paperClassical ν F u p T →
    ∀ t ∈ Set.Ioo 0 T, ∀ x, paperVort ν (fun s => Torus.curl (F s)) u t x

theorem corr_curlNS : formal_claim_curlNS ↔ paper_claim_curlNS := by
  unfold formal_claim_curlNS paper_claim_curlNS
  simp only [VorticityTether.CurlOfForcedNS, Torus.ClassicalSolutionOn, Torus.IsPeriodic,
    Torus.IsNSEquation, VorticityTether.IsVorticityEq, Torus.vorticity,
    VorticityTether.vortAdvect, VorticityTether.vortStretch, Torus.e, paperClassical,
    paperVort] <;>
    exact Iff.rfl

/-! ### Theorem (Biot–Savart on trigonometric polynomials) -/

/-- Library statements: `BiotSavart.curlC_bsC`, `divC_bsC`, `bsC_unique`, `curl_bsSum`. -/
def formal_claim_biotsavart : Prop :=
  (∀ k : Fin 3 → ℤ, k ≠ 0 → ∀ w : Fin 3 → ℂ, BiotSavart.kC k ⬝ᵥ w = 0 →
      BiotSavart.curlC k (BiotSavart.bsC k w) = w) ∧
  (∀ (k : Fin 3 → ℤ) (w : Fin 3 → ℂ), BiotSavart.divC k (BiotSavart.bsC k w) = 0) ∧
  (∀ k : Fin 3 → ℤ, k ≠ 0 → ∀ u w : Fin 3 → ℂ, BiotSavart.kC k ⬝ᵥ u = 0 →
      BiotSavart.curlC k u = w → u = BiotSavart.bsC k w) ∧
  (∀ L : List BiotSavart.DFMode, Torus.curl (BiotSavart.bsSum L) = BiotSavart.sumModes L)

/-- The paper's Biot–Savart Theorem: curl `û ↦ ik×û`, div `û ↦ ik·û`, the potential
`ik×a/|k|²`, its uniqueness, and the summed real potentials, written out. -/
def paper_claim_biotsavart : Prop :=
  (∀ k : Fin 3 → ℤ, k ≠ 0 → ∀ a : Fin 3 → ℂ, paperKC k ⬝ᵥ a = 0 →
      Complex.I • crossProduct (paperKC k)
          ((Complex.I / (paperKC k ⬝ᵥ paperKC k)) • crossProduct (paperKC k) a) = a) ∧
  (∀ (k : Fin 3 → ℤ) (a : Fin 3 → ℂ),
      Complex.I * (paperKC k ⬝ᵥ ((Complex.I / (paperKC k ⬝ᵥ paperKC k)) •
        crossProduct (paperKC k) a)) = 0) ∧
  (∀ k : Fin 3 → ℤ, k ≠ 0 → ∀ v a : Fin 3 → ℂ, paperKC k ⬝ᵥ v = 0 →
      Complex.I • crossProduct (paperKC k) v = a →
      v = (Complex.I / (paperKC k ⬝ᵥ paperKC k)) • crossProduct (paperKC k) a) ∧
  (∀ L : List BiotSavart.DFMode,
      Torus.curl (fun x => (L.map fun m =>
          Real.cos (BiotSavart.th m.K x) •
              BiotSavart.toE ((m.K ⬝ᵥ m.K)⁻¹ • crossProduct m.K m.b) +
            Real.sin (BiotSavart.th m.K x) •
              BiotSavart.toE (-((m.K ⬝ᵥ m.K)⁻¹ • crossProduct m.K m.a))).sum) =
        fun x => (L.map fun m =>
          Real.cos (BiotSavart.th m.K x) • BiotSavart.toE m.a +
            Real.sin (BiotSavart.th m.K x) • BiotSavart.toE m.b).sum)

theorem corr_biotsavart : formal_claim_biotsavart ↔ paper_claim_biotsavart := by
  unfold formal_claim_biotsavart paper_claim_biotsavart
  simp only [BiotSavart.curlC, BiotSavart.divC, BiotSavart.bsC, BiotSavart.kSq, BiotSavart.kC,
    BiotSavart.bsSum, BiotSavart.sumModes, BiotSavart.bsMode, BiotSavart.mode, BiotSavart.nK,
    paperKC] <;>
    exact Iff.rfl

/-! ### Corollary (Velocity form ⇒ vorticity form) -/

/-- Library statement: `VorticityTether.tetheredVorticity_of_velocity` with its `CurlOfForcedNS`
hypothesis discharged by the proved `CurlNS.curlOfForcedNS` (the paper's preceding Theorem). -/
def formal_claim_corollary : Prop :=
  ∀ (ν κ : ℝ) (P curlInv : VorticityTether.VField → VorticityTether.VField)
    (Adm : VorticityTether.VField → Prop) (u : ℝ → VorticityTether.VField)
    (p : ℝ → Torus.R3 → ℝ) (T : ℝ),
    VorticityTether.CurlRightInverse curlInv Adm →
    (∀ t, Adm (fun y => -κ • P (VorticityTether.cubic (Torus.vorticity u t)) y)) →
    VorticityTether.IsTetheredNSQuartic ν κ P curlInv u p T →
    ∀ t ∈ Set.Ioo 0 T, ∀ x, VorticityTether.IsTetheredVorticityEq ν κ P u t x

/-- The paper's Corollary, with `curl(curl⁻¹ g) = g` on `𝒜`, the force
`F(t) = curl⁻¹(-κ P(|ω(t)|²ω(t)))`, the classical solution and eq:tv written out. -/
def paper_claim_corollary : Prop :=
  ∀ (ν κ : ℝ) (P cinv : (Torus.R3 → Torus.R3) → (Torus.R3 → Torus.R3))
    (Adm : (Torus.R3 → Torus.R3) → Prop) (u : ℝ → Torus.R3 → Torus.R3)
    (p : ℝ → Torus.R3 → ℝ) (T : ℝ),
    (∀ g, Adm g → Torus.curl (cinv g) = g) →
    (∀ t, Adm (fun y => -κ • P (fun z => (‖Torus.curl (u t) z‖ ^ 2) • Torus.curl (u t) z) y)) →
    paperClassical ν
      (fun t => cinv (fun y => -κ • P (fun z => (‖Torus.curl (u t) z‖ ^ 2) • Torus.curl (u t) z) y))
      u p T →
    ∀ t ∈ Set.Ioo 0 T, ∀ x,
      paperVort ν
        (fun s y => -κ • P (fun z => (‖Torus.curl (u s) z‖ ^ 2) • Torus.curl (u s) z) y) u t x

theorem corr_corollary : formal_claim_corollary ↔ paper_claim_corollary := by
  unfold formal_claim_corollary paper_claim_corollary
  simp only [VorticityTether.CurlRightInverse, VorticityTether.IsTetheredNSQuartic,
    Torus.IsTetheredNS, VorticityTether.lerayTetherForce, Torus.ClassicalSolutionOn,
    Torus.IsPeriodic, Torus.IsNSEquation, VorticityTether.IsTetheredVorticityEq,
    VorticityTether.IsVorticityEq, Torus.vorticity, VorticityTether.cubic,
    VorticityTether.vortAdvect, VorticityTether.vortStretch, Torus.e, paperClassical,
    paperVort] <;>
    exact Iff.rfl

/-! ### Lemma (L² tether term) -/

/-- Library statements: `VorticityTether.tether_L2_term`, `VorticityTether.inner_cubic`. -/
def formal_claim_L2lemma : Prop :=
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (L : VorticityTether.LerayProj H)
      (ω g : H) (κ Q : ℝ), L.P ω = ω → ⟪ω, g⟫ = Q → ⟪ω, -κ • L.P g⟫ = -κ * Q) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (ω : H),
      ⟪ω, (‖ω‖ ^ 2) • ω⟫ = ‖ω‖ ^ 4)

/-- The paper's L² Lemma: a linear, self-adjoint, idempotent `P` (written out), and the pointwise
integrand identity. -/
def paper_claim_L2lemma : Prop :=
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (P : H →ₗ[ℝ] H),
      (∀ a b, ⟪P a, b⟫ = ⟪a, P b⟫) → (∀ a, P (P a) = P a) →
      ∀ (ω g : H) (κ Q : ℝ), P ω = ω → ⟪ω, g⟫ = Q → ⟪ω, -κ • P g⟫ = -κ * Q) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (ω : H),
      ⟪ω, (‖ω‖ ^ 2) • ω⟫ = ‖ω‖ ^ 4)

theorem corr_L2lemma : formal_claim_L2lemma ↔ paper_claim_L2lemma := by
  unfold formal_claim_L2lemma paper_claim_L2lemma
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨fun H _ _ P hs hi ω g κ Q hω hg => h1 H ⟨P, hs, hi⟩ ω g κ Q hω hg, h2⟩
  · rintro ⟨h1, h2⟩
    exact ⟨fun H _ _ L ω g κ Q hω hg => h1 H L.P L.symm L.idem ω g κ Q hω hg, h2⟩

/-! ### Theorem thm:L2 -/

/-- Library statement: `EnstrophyL2.tethered_enstrophy_uniform`. -/
def formal_claim_L2 : Prop :=
  ∀ (E E' S D Q : ℝ → ℝ) (ν κ C T : ℝ), 0 < κ → 0 ≤ ν →
    (∀ x ∈ Set.Ico 0 T, 0 ≤ D x) → (∀ x ∈ Set.Ico 0 T, 0 ≤ E x) → 0 ≤ E 0 →
    (∀ x ∈ Set.Ico 0 T, 0 ≤ Q x) → EnstrophyL2.TetheredEnstrophyIdentity E E' S D Q ν κ T →
    EnstrophyL2.StrainL2Bound E S Q C T → EnstrophyL2.L4L2Holder E Q T →
    ∀ t ∈ Set.Icc 0 T, E t ≤ max (E 0) (C ^ 2 / (2 * κ ^ 2))

/-- The paper's Theorem thm:L2, every hypothesis written out in the paper's order. -/
def paper_claim_L2 : Prop :=
  ∀ (E E' S D Q : ℝ → ℝ) (ν κ C T : ℝ), 0 ≤ ν → 0 < κ →
    (∀ x ∈ Set.Ico 0 T, 0 ≤ D x) → (∀ x ∈ Set.Ico 0 T, 0 ≤ E x) →
    (∀ x ∈ Set.Ico 0 T, 0 ≤ Q x) → 0 ≤ E 0 →
    ContinuousOn E (Set.Icc 0 T) →
    (∀ x ∈ Set.Ico 0 T, HasDerivWithinAt E (E' x) (Set.Ici x) x) →
    (∀ x ∈ Set.Ico 0 T, E' x = S x - ν * D x - κ * Q x) →
    (∀ x ∈ Set.Ico 0 T, S x ≤ C * Real.sqrt (2 * E x) * Real.sqrt (Q x)) →
    (∀ x ∈ Set.Ico 0 T, (2 * E x) ^ 2 ≤ Q x) →
    ∀ t ∈ Set.Icc 0 T, E t ≤ max (E 0) (C ^ 2 / (2 * κ ^ 2))

theorem corr_L2 : formal_claim_L2 ↔ paper_claim_L2 := by
  unfold formal_claim_L2 paper_claim_L2
  constructor
  · intro h E E' S D Q ν κ C T hν hκ hD hE hQ hE0 hc hd hid hS hH
    exact h E E' S D Q ν κ C T hκ hν hD hE hE0 hQ ⟨hc, hd, hid⟩ hS hH
  · intro h E E' S D Q ν κ C T hκ hν hD hE hE0 hQ hI hS hH
    obtain ⟨hc, hd, hid⟩ := hI
    exact h E E' S D Q ν κ C T hν hκ hD hE hQ hE0 hc hd hid hS hH

/-! ### Lemma (Tether is sign-definite at H¹) -/

/-- Library statements: `PalinstrophyH1.tether_H1_density_eq`, `tether_H1_density_nonneg`. -/
def formal_claim_H1sign : Prop :=
  (∀ (ω : Fin 3 → ℝ) (D : Fin 3 → Fin 3 → ℝ),
      ∑ i, ∑ j, D i j * PalinstrophyH1.tetherGrad ω D i j =
        (∑ k, ω k ^ 2) * (∑ i, ∑ j, D i j ^ 2) + (1 / 2) * ∑ j, (2 * ∑ k, ω k * D k j) ^ 2) ∧
  (∀ (ω : Fin 3 → ℝ) (D : Fin 3 → Fin 3 → ℝ),
      0 ≤ ∑ i, ∑ j, D i j * PalinstrophyH1.tetherGrad ω D i j)

/-- The paper's H¹ sign Lemma, with the chain-rule expression for `∂ⱼ(|ω|²ωᵢ)` written out. -/
def paper_claim_H1sign : Prop :=
  (∀ (ω : Fin 3 → ℝ) (D : Fin 3 → Fin 3 → ℝ),
      ∑ i, ∑ j, D i j * ((∑ k, ω k ^ 2) * D i j + 2 * ω i * ∑ k, ω k * D k j) =
        (∑ k, ω k ^ 2) * (∑ i, ∑ j, D i j ^ 2) + (1 / 2) * ∑ j, (2 * ∑ k, ω k * D k j) ^ 2) ∧
  (∀ (ω : Fin 3 → ℝ) (D : Fin 3 → Fin 3 → ℝ),
      0 ≤ ∑ i, ∑ j, D i j * ((∑ k, ω k ^ 2) * D i j + 2 * ω i * ∑ k, ω k * D k j))

theorem corr_H1sign : formal_claim_H1sign ↔ paper_claim_H1sign := by
  unfold formal_claim_H1sign paper_claim_H1sign
  simp only [PalinstrophyH1.tetherGrad]

/-! ### Theorem thm:H1 -/

/-- Library statement: `PalinstrophyH1.tethered_palinstrophy_gronwall`. -/
def formal_claim_H1 : Prop :=
  ∀ (P P' L J N : ℝ → ℝ) (A ν κ T : ℝ), 0 ≤ A → 0 < ν → 0 ≤ κ →
    (∀ x ∈ Set.Ico 0 T, 0 ≤ P x) → (∀ x ∈ Set.Ico 0 T, 0 ≤ L x) →
    (∀ x ∈ Set.Ico 0 T, 0 ≤ J x) → PalinstrophyH1.TetheredH1Identity P P' L J N ν κ T →
    PalinstrophyH1.NonlinH1Bound P L N A T →
    ∀ t ∈ Set.Icc 0 T, P t ≤ P 0 * Real.exp (27 * A ^ 4 / (16 * ν ^ 3) * t)

/-- The paper's Theorem thm:H1 (`G = P` in the library), every hypothesis written out;
`G^{1/4} L^{3/2}` is read as `√(√G) · (√L)³`. -/
def paper_claim_H1 : Prop :=
  ∀ (G G' L J N : ℝ → ℝ) (A ν κ T : ℝ), 0 ≤ A → 0 < ν → 0 ≤ κ →
    (∀ x ∈ Set.Ico 0 T, 0 ≤ G x) → (∀ x ∈ Set.Ico 0 T, 0 ≤ L x) →
    (∀ x ∈ Set.Ico 0 T, 0 ≤ J x) →
    ContinuousOn G (Set.Icc 0 T) →
    (∀ x ∈ Set.Ico 0 T, HasDerivWithinAt G (G' x) (Set.Ici x) x) →
    (∀ x ∈ Set.Ico 0 T, G' x = 2 * (-(ν * L x ^ 2) - κ * J x + N x)) →
    (∀ x ∈ Set.Ico 0 T, N x ≤ A * Real.sqrt (Real.sqrt (G x)) * Real.sqrt (L x) ^ 3) →
    ∀ t ∈ Set.Icc 0 T, G t ≤ G 0 * Real.exp (27 * A ^ 4 / (16 * ν ^ 3) * t)

theorem corr_H1 : formal_claim_H1 ↔ paper_claim_H1 := by
  unfold formal_claim_H1 paper_claim_H1
  constructor
  · intro h G G' L J N A ν κ T hA hν hκ hG hL hJ hc hd hid hN
    exact h G G' L J N A ν κ T hA hν hκ hG hL hJ ⟨hc, hd, hid⟩ hN
  · intro h G G' L J N A ν κ T hA hν hκ hG hL hJ hI hN
    obtain ⟨hc, hd, hid⟩ := hI
    exact h G G' L J N A ν κ T hA hν hκ hG hL hJ hc hd hid hN

/-! ### Log-loss paragraph (Section "Log-loss comparison and global smoothness") -/

/-- Library statements: `viscous_nonpos_at_max`, `periodic_exists_max`, `quarticTether_eq`,
`tether_pointwise_logloss`, `comparison_bound_logloss`. -/
def formal_claim_logloss : Prop :=
  (∀ (ω : Torus.R3 → Torus.R3) (x : Torus.R3) (ν : ℝ), 0 ≤ ν →
      (∀ i, Differentiable ℝ (fun t : ℝ => ω (x + t • Torus.e i))) →
      (∀ i, Differentiable ℝ (deriv fun t : ℝ => ω (x + t • Torus.e i))) →
      (∀ z, ‖ω z‖ ≤ ‖ω x‖) →
      ν * ∑ i, ⟪ω x, deriv (deriv fun t : ℝ => ω (x + t • Torus.e i)) 0⟫ ≤ 0) ∧
  (∀ g : Torus.R3 → ℝ, Continuous g → Torus.IsPeriodic g → ∃ x, ∀ z, g z ≤ g x) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (κ : ℝ) (u ω : H),
      ⟪u, ω⟫ = 0 → quarticTether κ u ω = -κ * ‖ω‖ ^ 4) ∧
  (∀ (d : LogLossData) (C κ Cabs : ℝ), 0 < κ → 0 < d.y → EnergyIdentity d.toMaxPointData →
      StretchingByStrain d → BKMLogInequality d C → ViscousAtMax d.toMaxPointData →
      TetherFeedback d.toMaxPointData κ → CrossControlled d.toMaxPointData κ Cabs →
      d.y' ≤ logField (C * (1 + d.Z0)) (C * Real.log (Real.exp 1 + d.Z)) (κ / 2 - Cabs) d.y) ∧
  (∀ (y y' Z Z0 : ℝ → ℝ) (C κ'' T Zb Z0b : ℝ), 0 < κ'' → 0 ≤ C → 0 ≤ Zb → 0 ≤ Z0b →
      0 ≤ y 0 → ContinuousOn y (Set.Icc 0 T) →
      (∀ x ∈ Set.Ico 0 T, HasDerivWithinAt y (y' x) (Set.Ici x) x) →
      (∀ x ∈ Set.Ico 0 T, 0 ≤ Z x ∧ Z x ≤ Zb) → (∀ x ∈ Set.Ico 0 T, Z0 x ≤ Z0b) →
      (∀ x ∈ Set.Ico 0 T,
        y' x ≤ logField (C * (1 + Z0 x)) (C * Real.log (Real.exp 1 + Z x)) κ'' (y x)) →
      ∀ t ∈ Set.Icc 0 T, y t ≤
        max (y 0) (logThreshold (C * (1 + Z0b)) (C * Real.log (Real.exp 1 + Zb)) κ''))

/-- The paper's log-loss paragraph: maximum principle, attained maximum, quartic tether, the
pointwise inequality and the comparison bound, each written out. -/
def paper_claim_logloss : Prop :=
  (∀ (ω : Torus.R3 → Torus.R3) (x : Torus.R3) (ν : ℝ), 0 ≤ ν → (∀ z, ‖ω z‖ ≤ ‖ω x‖) →
      (∀ i : Fin 3, Differentiable ℝ (fun t : ℝ => ω (x + t • EuclideanSpace.single i 1))) →
      (∀ i : Fin 3,
        Differentiable ℝ (deriv fun t : ℝ => ω (x + t • EuclideanSpace.single i 1))) →
      ν * ∑ i : Fin 3, ⟪ω x, deriv (deriv fun t : ℝ => ω (x + t • EuclideanSpace.single i 1)) 0⟫
        ≤ 0) ∧
  (∀ g : Torus.R3 → ℝ, Continuous g →
      (∀ (x : Torus.R3) (i : Fin 3), g (x + EuclideanSpace.single i 1) = g x) →
      ∃ x, ∀ z, g z ≤ g x) ∧
  (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] (κ : ℝ) (u ω : H),
      ⟪u, ω⟫ = 0 → paperT κ (‖ω‖ ^ 2) u ω ω = -κ * ‖ω‖ ^ 4) ∧
  (∀ (y y' St V Tt b Sinf Z0 Z C κ Cabs : ℝ), 0 < κ → 0 < y →
      y * y' = St + V + Tt + 2 * y ^ 2 * b → St ≤ Sinf * y ^ 2 →
      Sinf ≤ C * (1 + Z0 + y * Real.log (Real.exp 1 + Z)) → V ≤ 0 → Tt = -κ * y ^ 4 →
      2 / κ * b ^ 2 ≤ Cabs * y ^ 4 →
      y' ≤ C * (1 + Z0) * y + C * Real.log (Real.exp 1 + Z) * y ^ 2 - (κ / 2 - Cabs) * y ^ 3) ∧
  (∀ (y y' Z Z0 : ℝ → ℝ) (C κ'' T Zb Z0b : ℝ), 0 < κ'' → 0 ≤ C → 0 ≤ Zb → 0 ≤ Z0b →
      0 ≤ y 0 → ContinuousOn y (Set.Icc 0 T) →
      (∀ x ∈ Set.Ico 0 T, HasDerivWithinAt y (y' x) (Set.Ici x) x) →
      (∀ x ∈ Set.Ico 0 T, 0 ≤ Z x ∧ Z x ≤ Zb) → (∀ x ∈ Set.Ico 0 T, Z0 x ≤ Z0b) →
      (∀ x ∈ Set.Ico 0 T, y' x ≤ C * (1 + Z0 x) * y x + C * Real.log (Real.exp 1 + Z x) * y x ^ 2
        - κ'' * y x ^ 3) →
      ∀ t ∈ Set.Icc 0 T, y t ≤
        max (y 0) (C * Real.log (Real.exp 1 + Zb) / κ'' + Real.sqrt (C * (1 + Z0b) / κ'')))

theorem corr_logloss : formal_claim_logloss ↔ paper_claim_logloss := by
  unfold formal_claim_logloss paper_claim_logloss
  refine and_congr ?_ (and_congr ?_ (and_congr ?_ (and_congr ?_ ?_)))
  · constructor
    · intro h ω x ν hν hm hd hd'
      exact h ω x ν hν hd hd' hm
    · intro h ω x ν hν hd hd' hm
      exact h ω x ν hν hm hd hd'
  · constructor
    · intro h g hg hp
      exact h g hg hp
    · intro h g hg hp
      exact h g hg hp
  · simp only [quarticTether, tether_eq_paperT]
  · constructor
    · intro h y y' St V Tt b Sinf Z0 Z C κ Cabs hκ hy hE hS hB hV hT hX
      exact h
        { y := y, y' := y', St := St, V := V, tetherTerm := Tt, b := b, Sinf := Sinf,
          Z0 := Z0, Z := Z } C κ Cabs hκ hy hE hS hB hV hT hX
    · intro h d C κ Cabs hκ hy hE hS hB hV hT hX
      exact h d.y d.y' d.St d.V d.tetherTerm d.b d.Sinf d.Z0 d.Z C κ Cabs hκ hy hE hS hB hV hT hX
  · simp only [logField, logThreshold]

/-! ### Theorem (Global smoothness of the tethered system, conditional) -/

/-- Library statements: `global_regularity_logloss`, `PalinstrophyH1.higherNormControl_tethered`. -/
def formal_claim_global : Prop :=
  (∀ (s : NSTetherSolution) (Z Z0 : ℝ → ℝ) (C κ'' : ℝ), 0 < κ'' → 0 ≤ C →
      NSTetherLogInequality s Z Z0 C κ'' → HigherNormControl Z Z0 s.SmoothOn →
      BKMContinuation s → LocalContinuation s → GloballySmooth s) ∧
  (∀ (Z Z0 G : ℝ → ℝ) (SmoothOn : ℝ → Prop), (∃ Z0b, 0 ≤ Z0b ∧ ∀ x, 0 ≤ x → Z0 x ≤ Z0b) →
      (∀ T, 0 < T → (∀ T' < T, SmoothOn T') → ∃ Gb, ∀ x ∈ Set.Ico 0 T, G x ≤ Gb) →
      PalinstrophyH1.H1ToHsBootstrap G Z → HigherNormControl Z Z0 SmoothOn)

/-- The paper's conditional global-smoothness Theorem for any solution structure satisfying the
stated hypotheses (`y`, `y'`, `Z`, `Z₀`, `𝒮`), with `κ'' = κ/2 - C_abs`, and its discharge of
higher-norm control; all hypotheses written out. -/
def paper_claim_global : Prop :=
  (∀ (y y' : ℝ → ℝ) (Sm : ℝ → Prop), (∀ T T' : ℝ, T' ≤ T → Sm T → Sm T') → Sm 0 → 0 ≤ y 0 →
      ∀ (Z Z0 : ℝ → ℝ) (C κ Cabs : ℝ), 0 ≤ C → 0 < κ / 2 - Cabs →
      (∀ T, Sm T → ContinuousOn y (Set.Icc 0 T) ∧
        (∀ x ∈ Set.Ico 0 T, HasDerivWithinAt y (y' x) (Set.Ici x) x) ∧
        ∀ x ∈ Set.Ico 0 T, y' x ≤ C * (1 + Z0 x) * y x + C * Real.log (Real.exp 1 + Z x) * y x ^ 2
          - (κ / 2 - Cabs) * y x ^ 3) →
      (∀ T, 0 < T → (∀ T' < T, Sm T') → ∃ Zb Z0b, 0 ≤ Zb ∧ 0 ≤ Z0b ∧
        ∀ x ∈ Set.Ico 0 T, (0 ≤ Z x ∧ Z x ≤ Zb) ∧ Z0 x ≤ Z0b) →
      (∀ T, 0 < T → (∀ T' < T, Sm T') → (∃ M, ∀ t ∈ Set.Ico 0 T, y t ≤ M) → Sm T) →
      (∀ T, Sm T → ∃ δ > 0, Sm (T + δ)) →
      ∀ T, Sm T) ∧
  (∀ (Z Z0 G : ℝ → ℝ) (Sm : ℝ → Prop), (∃ Z0b, 0 ≤ Z0b ∧ ∀ x, 0 ≤ x → Z0 x ≤ Z0b) →
      (∀ T, 0 < T → (∀ T' < T, Sm T') → ∃ Gb, ∀ x ∈ Set.Ico 0 T, G x ≤ Gb) →
      (∀ T : ℝ, 0 < T → ∀ Gb : ℝ, (∀ x ∈ Set.Ico (0 : ℝ) T, G x ≤ Gb) →
        ∃ Zb : ℝ, 0 ≤ Zb ∧ ∀ x ∈ Set.Ico (0 : ℝ) T, 0 ≤ Z x ∧ Z x ≤ Zb) →
      ∀ T, 0 < T → (∀ T' < T, Sm T') → ∃ Zb Z0b, 0 ≤ Zb ∧ 0 ≤ Z0b ∧
        ∀ x ∈ Set.Ico 0 T, (0 ≤ Z x ∧ Z x ≤ Zb) ∧ Z0 x ≤ Z0b)

theorem corr_global : formal_claim_global ↔ paper_claim_global := by
  unfold formal_claim_global paper_claim_global
  refine and_congr ?_ ?_
  · constructor
    · intro h y y' Sm hmono h0 hy0 Z Z0 C κ Cabs hC hκ hI hH hB hL
      exact h ⟨y, y', Sm, fun hle hs => hmono _ _ hle hs, h0, hy0⟩ Z Z0 C (κ / 2 - Cabs) hκ hC
        hI hH hB hL
    · intro h s Z Z0 C κ'' hκ hC hI hH hB hL
      have key := h s.y s.y' s.SmoothOn (fun T T' hle hs => s.smoothOn_mono hle hs)
        s.smoothOn_zero s.y_zero_nonneg Z Z0 C (2 * κ'') 0 hC
      have e : 2 * κ'' / 2 - 0 = κ'' := by ring
      rw [e] at key
      exact key hκ hI hH hB hL
  · constructor
    · intro h Z Z0 G Sm hL2 hH1 hB
      exact h Z Z0 G Sm hL2 hH1 hB
    · intro h Z Z0 G Sm hL2 hH1 hB
      exact h Z Z0 G Sm hL2 hH1 hB

/-! ### Section sec:riccati (plain and tethered Riccati) -/

/-- Library statements: `Riccati.ricSol_zero`, `ricSol_hasDerivAt`, `riccati_blowup`,
`tethered_ceiling`. -/
def formal_claim_riccati : Prop :=
  (∀ C y₀ : ℝ, Riccati.ricSol C y₀ 0 = y₀) ∧
  (∀ C y₀ t : ℝ, 1 - C * y₀ * t ≠ 0 →
      HasDerivAt (Riccati.ricSol C y₀) (C * Riccati.ricSol C y₀ t ^ 2) t) ∧
  (∀ C y₀ : ℝ, 0 < C → 0 < y₀ → ∀ M : ℝ,
      ∃ t, 0 ≤ t ∧ t < 1 / (C * y₀) ∧ M < Riccati.ricSol C y₀ t) ∧
  (∀ (y y' : ℝ → ℝ) (C κ'' T : ℝ), 0 < κ'' → 0 ≤ y 0 → ContinuousOn y (Set.Icc 0 T) →
      (∀ x ∈ Set.Ico 0 T, HasDerivWithinAt y (y' x) (Set.Ici x) x) →
      (∀ x ∈ Set.Ico 0 T, y' x ≤ comparisonField C κ'' (y x)) →
      ∀ t ∈ Set.Icc 0 T, y t ≤ max (y 0) (C / κ''))

/-- The paper's "Plain Riccati" and "Tethered" statements with `y(t) = y₀/(1 - C y₀ t)` and the
comparison field `C y² - κ'' y³` written out. -/
def paper_claim_riccati : Prop :=
  (∀ C y₀ : ℝ, y₀ / (1 - C * y₀ * 0) = y₀) ∧
  (∀ C y₀ t : ℝ, 1 - C * y₀ * t ≠ 0 →
      HasDerivAt (fun s => y₀ / (1 - C * y₀ * s)) (C * (y₀ / (1 - C * y₀ * t)) ^ 2) t) ∧
  (∀ C y₀ M : ℝ, 0 < C → 0 < y₀ →
      ∃ t, 0 ≤ t ∧ t < 1 / (C * y₀) ∧ M < y₀ / (1 - C * y₀ * t)) ∧
  (∀ (y y' : ℝ → ℝ) (C κ'' T : ℝ), ContinuousOn y (Set.Icc 0 T) →
      (∀ x ∈ Set.Ico 0 T, HasDerivWithinAt y (y' x) (Set.Ici x) x) →
      (∀ x ∈ Set.Ico 0 T, y' x ≤ C * y x ^ 2 - κ'' * y x ^ 3) → 0 < κ'' → 0 ≤ y 0 →
      ∀ t ∈ Set.Icc 0 T, y t ≤ max (y 0) (C / κ''))

theorem corr_riccati : formal_claim_riccati ↔ paper_claim_riccati := by
  unfold formal_claim_riccati paper_claim_riccati
  refine and_congr ?_ (and_congr ?_ (and_congr ?_ ?_))
  · constructor
    · intro h C y₀
      exact h C y₀
    · intro h C y₀
      exact h C y₀
  · constructor
    · intro h C y₀ t ht
      exact h C y₀ t ht
    · intro h C y₀ t ht
      exact h C y₀ t ht
  · constructor
    · intro h C y₀ M hC hy
      exact h C y₀ hC hy M
    · intro h C y₀ hC hy M
      exact h C y₀ M hC hy
  · constructor
    · intro h y y' C κ'' T hc hd hi hκ hy0
      exact h y y' C κ'' T hκ hy0 hc hd hi
    · intro h y y' C κ'' T hκ hy0 hc hd hi
      exact h y y' C κ'' T hc hd hi hκ hy0

/-! ### The whole-paper lock -/

/-- Everything the paper states, as proved in the library (conjunction of the per-result
statements above). -/
def formal_claim : Prop :=
  formal_claim_basic ∧ formal_claim_unique ∧ formal_claim_routeA ∧ formal_claim_jacobi ∧
  formal_claim_split ∧ formal_claim_ce ∧ formal_claim_shear ∧ formal_claim_fieldjacobi ∧
  formal_claim_fieldmetriplectic ∧ formal_claim_curlNS ∧ formal_claim_biotsavart ∧
  formal_claim_corollary ∧ formal_claim_L2lemma ∧ formal_claim_L2 ∧ formal_claim_H1sign ∧
  formal_claim_H1 ∧ formal_claim_logloss ∧ formal_claim_global ∧ formal_claim_riccati

/-- Everything the paper states, transcribed from the paper (conjunction of the per-result
transcriptions above). -/
def paper_claim : Prop :=
  paper_claim_basic ∧ paper_claim_unique ∧ paper_claim_routeA ∧ paper_claim_jacobi ∧
  paper_claim_split ∧ paper_claim_ce ∧ paper_claim_shear ∧ paper_claim_fieldjacobi ∧
  paper_claim_fieldmetriplectic ∧ paper_claim_curlNS ∧ paper_claim_biotsavart ∧
  paper_claim_corollary ∧ paper_claim_L2lemma ∧ paper_claim_L2 ∧ paper_claim_H1sign ∧
  paper_claim_H1 ∧ paper_claim_logloss ∧ paper_claim_global ∧ paper_claim_riccati

/-- The fixed correspondence: one statement-level equivalence per stated result. -/
theorem intended_correspondence : formal_claim ↔ paper_claim := by
  unfold formal_claim paper_claim
  exact and_congr corr_basic <| and_congr corr_unique <| and_congr corr_routeA <|
    and_congr corr_jacobi <| and_congr corr_split <| and_congr corr_ce <|
    and_congr corr_shear <| and_congr corr_fieldjacobi <| and_congr corr_fieldmetriplectic <|
    and_congr corr_curlNS <| and_congr corr_biotsavart <| and_congr corr_corollary <|
    and_congr corr_L2lemma <| and_congr corr_L2 <| and_congr corr_H1sign <|
    and_congr corr_H1 <| and_congr corr_logloss <| and_congr corr_global corr_riccati
-- TRUTH-GATE LOCK END

/-- The library's theorems prove `formal_claim` (every main theorem is used). -/
theorem formal_claim_holds : formal_claim := by
  refine ⟨?basic, ?unique, ?routeA, ?jacobi, ?split, ?ce, ?shear, ?fj, ?fm, ?curl, ?bs, ?cor,
    ?l2l, ?l2, ?h1s, ?h1, ?ll, ?gl, ?ric⟩
  case basic =>
    exact ⟨fun _ _ _ κ w u F G => frohmanianTether_symm κ w u F G,
      fun _ _ _ _ _ h u F => frohmanianTether_self_nonpos_of_mul_nonneg h u F,
      fun _ _ _ κ w u F => degeneracy_verification κ w u F,
      fun _ _ _ κ w u => frohmanianTether_invariant κ w u⟩
  case unique =>
    exact ⟨fun _ _ _ _ hdim u hu B hs h1 h2 =>
        admissible_eq_smul_frohmanianTether hdim u hu B hs h1 h2,
      fun _ _ _ _ hdim κ w u hu C3 hfix B hB =>
        uniqueness_of_minimal_metric_tether hdim κ w u hu C3 hfix B hB⟩
  case routeA =>
    exact ⟨fun _ _ _ hdim _ _ _ hw _ _ hu hperp hunit hm =>
        routeA_determines_kappa_of_matching hdim hw hu hperp hunit hm,
      fun _ _ _ hdim _ _ hS hw _ _ hu hω hn B => routeA_admissible_iff hdim hS hw hu hω hn B⟩
  case jacobi =>
    exact ⟨fun _ _ _ _ hP κ w u a b c => jacobiator_eq_mixed hP κ w u a b c,
      fun _ _ _ _ hP κ w u R => jacobi_iff_mixed_cancel hP κ w u R,
      fun _ _ _ _ _ hP hcen hsmul hproj κ w a b c =>
        jacobiator_eq_zero_of_central hP hcen hsmul hproj κ w a b c⟩
  case split =>
    exact ⟨fun _ _ _ B S A hB hS hA => split_unique B S A hB hS hA,
      fun _ _ _ B => symPart_add_antiPart B,
      fun _ _ _ B F G => symPart_symm B F G,
      fun _ _ _ B F G => antiPart_antisymm B F G,
      fun _ _ _ κ w u => symPart_frohmanianTether κ w u,
      fun _ _ _ κ w u => antiPart_frohmanianTether κ w u,
      fun _ _ _ P hP κ w u => metriplectic_energy_conserved P hP κ w u⟩
  case ce =>
    exact ⟨fun _ _ _ _ _ f x y z => CE.d2_d1 f x y z,
      fun _ _ _ _ _ β f hB => CE.cocycle_of_coboundary β f hB,
      fun _ _ _ _ β h => CE.symPart_not_cochain β h⟩
  case shear =>
    exact ⟨Shear.shear_divFree, Shear.shearBad_div⟩
  case fj =>
    exact ⟨FieldJacobi.jacF_eq_zero,
      fun _ hu κ w a b c => FieldJacobi.jacT_eq_mixedSum hu κ w a b c,
      fun _ _ ha hda hb hdb => FieldJacobi.br_eq_zero_of_xOnly_divFree ha hda hb hdb,
      FieldJacobi.xOnly_uY, FieldJacobi.divFree_uY,
      fun κ w _ _ _ ha hda hb hdb hc hdc =>
        FieldJacobi.shearY_mixed_cancel κ w ha hda hb hdb hc hdc,
      fun _ _ _ _ _ ha hda hb hdb hc hdc =>
        FieldJacobi.shearY_jacobi_holds ha hda hb hdb hc hdc,
      FieldJacobi.not_divFree_uX, FieldJacobi.divFree_eX,
      FieldJacobi.shearX_mixed_coeff,
      fun _ _ h => FieldJacobi.shearX_jacobi_fails h,
      FieldJacobi.divFree_aZ,
      FieldJacobi.shearY_transverse_coeff,
      fun _ _ h => FieldJacobi.shearY_jacobi_fails_transverse h⟩
  case fm =>
    exact ⟨FieldMetriplectic.tetF_symm,
      fun _ hu κ w b => FieldMetriplectic.tetF_energy_left hu κ w b,
      fun _ hu κ w a => FieldMetriplectic.tetF_energy_right hu κ w a,
      FieldMetriplectic.dissF_shearY, FieldMetriplectic.dissF_shearX,
      FieldMetriplectic.dissF_energy_uY, FieldMetriplectic.dissF_energy_uX,
      fun _ _ h => FieldMetriplectic.dissF_shear_nonpos h,
      fun _ _ ha hb => FieldMetriplectic.conj_pr ha hb,
      fun _ ha => FieldMetriplectic.pr_self_eq ha,
      fun _ ha => FieldMetriplectic.pr_self_re_nonneg ha,
      fun _ _ hu ha => FieldMetriplectic.isRealF_piF hu ha,
      fun _ _ hu ha _ _ h => FieldMetriplectic.dissF_nonpos hu ha h⟩
  case curl =>
    exact fun ν => CurlNS.curlOfForcedNS ν
  case bs =>
    exact ⟨fun _ hk _ hw => BiotSavart.curlC_bsC hk hw, BiotSavart.divC_bsC,
      fun _ hk _ _ hdiv hcurl => BiotSavart.bsC_unique hk hdiv hcurl, BiotSavart.curl_bsSum⟩
  case cor =>
    exact fun ν _ _ _ _ _ _ _ hinv hadm hsol =>
      VorticityTether.tetheredVorticity_of_velocity (CurlNS.curlOfForcedNS ν) hinv hadm hsol
  case l2l =>
    exact ⟨fun _ _ _ L _ _ _ _ hω hg => VorticityTether.tether_L2_term L hω hg,
      fun _ _ _ ω => VorticityTether.inner_cubic ω⟩
  case l2 =>
    exact fun _ _ _ _ _ _ _ _ _ hκ hν hD hE hE0 hQ hI hS hH =>
      EnstrophyL2.tethered_enstrophy_uniform hκ hν hD hE hE0 hQ hI hS hH
  case h1s =>
    exact ⟨PalinstrophyH1.tether_H1_density_eq, PalinstrophyH1.tether_H1_density_nonneg⟩
  case h1 =>
    exact fun _ _ _ _ _ _ _ _ _ hA hν hκ hP hL hJ hI hN =>
      PalinstrophyH1.tethered_palinstrophy_gronwall hA hν hκ hP hL hJ hI hN
  case ll =>
    exact ⟨fun _ _ _ hν hd hd' hm => viscous_nonpos_at_max hν hd hd' hm,
      fun _ hg hp => periodic_exists_max hg hp,
      fun _ _ _ κ _ _ h => quarticTether_eq κ h,
      fun _ _ _ _ hκ hy hE hS hB hV hT hX => tether_pointwise_logloss hκ hy hE hS hB hV hT hX,
      fun _ _ _ _ _ _ _ _ _ hκ hC hZb hZ0b hy0 hc hd hZ hZ0 hineq =>
        comparison_bound_logloss hκ hC hZb hZ0b hy0 hc hd hZ hZ0 hineq⟩
  case gl =>
    exact ⟨fun _ _ _ _ _ hκ hC hI hH hB hL => global_regularity_logloss hκ hC hI hH hB hL,
      fun _ _ _ _ hL2 hH1 hB => PalinstrophyH1.higherNormControl_tethered hL2 hH1 hB⟩
  case ric =>
    exact ⟨Riccati.ricSol_zero, Riccati.ricSol_hasDerivAt,
      fun _ _ hC hy M => Riccati.riccati_blowup hC hy M,
      fun _ _ _ _ _ hκ hy0 hc hd hi => Riccati.tethered_ceiling hκ hy0 hc hd hi⟩

/-- The paper's claim, transported across the correspondence. -/
theorem paper_claim_holds : paper_claim :=
  intended_correspondence.mp formal_claim_holds

end TruthGate
