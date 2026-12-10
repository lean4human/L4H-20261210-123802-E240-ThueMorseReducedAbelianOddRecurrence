# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Campbell–Currie–Rampersad conjecture on odd-length reduced abelian complexity of the Thue–Morse word

## Original statement

    Does the recurrence $\rho_t^{\mathrm{ab,red}}(2n+1)=\rho_t^{\mathrm{ab,red}}(n+1)$ hold for every integer $n\ge 0$?

## Source or original work

    John M. Campbell, James Currie and Narad Rampersad, Reduced complexities for sequences over finite alphabets, arXiv:2509.16034v1 (19 September 2025). DOI 10.48550/arXiv.2509.16034. §3 (Conclusion), first sentence and its unnumbered displayed equality, printed p. 15 and PDF p. 15.

## Definitions and assumptions

    Let $t=(t_i)_{i\ge 0}$ be the binary Thue–Morse word, indexed from zero, with $t_i$ equal to the parity of the number of ones in the binary expansion of $i$. For each positive length $m$, consider all contiguous factors $t_i t_{i+1}\cdots t_{i+m-1}$ with $i\ge 0$. Reduce a factor by replacing each maximal run of identical letters with one copy of that letter. The reduced abelian complexity $\rho_t^{\mathrm{ab,red}}(m)$ counts the equivalence classes of the length-$m$ factors. Two factors are equivalent if their reduced words have the same number of zeros and the same number of ones.
