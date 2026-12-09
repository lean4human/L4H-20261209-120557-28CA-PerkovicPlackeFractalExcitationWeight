# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Perković–Placke Remark 2.11 on exponential flipped-bit growth in fractal excitations

## Original statement

    For every excitation map $H$ and every fractal generator $f$ of $H$, can one choose a witness $(p,e)$ so that the self-similar family $E_r=f^{2^r-1}p$ has exponentially many flipped bits as $r$ grows? The family satisfies $HE_r=f^{2^r}e$ at every level, and the growth claim is $\log(\operatorname{wt}(E_r))=\Theta(r)$ as $r\to\infty$.

## Source or original work

    Domagoj Perković and Benedikt Placke. On the Structure of Translation-Invariant, Linear Constraint Models in Two Dimensions. arXiv:2612.00406v1 (2026). §2.2, Remark 2.11 (p. 12), immediately after Proposition 2.10, “Numerically, we observe that there always exists a choice of excitation for which the number of flipped bits in Eᵣ grows exponentially with r.”

## Definitions and assumptions

    Work on the infinite square lattice $\mathbb Z^2$. Set $R=\mathbb F_2[x^{\pm1},y^{\pm1}]$. For finite numbers $q$ of bit types and $m$ of check types, let $H:R^q\to R^m$ be an $R$-linear excitation map. A fractal generator is a nonzero $f\in R$ for which there exist $p\in R^q$ and $e\in R^m$ with $Hp=fe$ and $e\notin\operatorname{im}H$. Configurations have finite support. For $v\in R^q$, the weight $\operatorname{wt}(v)$ counts the pairs of a bit type and a lattice site at which the coefficient is nonzero. The level $r$ ranges over the nonnegative integers.
