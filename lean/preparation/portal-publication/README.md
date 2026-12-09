# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Aceska and Kaczanowski’s Conjecture 42 on Exclusive Grassmannian Duals

## Original statement

    For a finite frame $F=(f_i)_{i=1}^k$ in $\mathbb{R}^n$ or $\mathbb{C}^n$, suppose that one dual $G=(g_i)_{i=1}^k$ uniquely minimizes $\mu(F,H)=\max_{i\ne j}|\langle f_i,h_j\rangle|$ over all dual frames $H=(h_i)_{i=1}^k$ of $F$. Must $G$ be the canonical dual $(S_F^{-1}f_i)_{i=1}^k$? The Lean target is the assertion that it must.

## Source or original work

    Aceska and Kaczanowski, Cross-Frame Potential, arXiv:2205.05613v3, §4.2, Conjecture 42, p. 17. Definitions 1, 3 and 34 and §4 give the frame, dual and coherence conventions.

## Definitions and assumptions

    The family has $k\ge n$ and frame bounds $0<A\le B<\infty$ with $A\|x\|^2\le\sum_i|\langle x,f_i\rangle|^2\le B\|x\|^2$ for all $x$. A dual reconstructs every $x$ by $\sum_i\langle x,h_i\rangle f_i=x$, whose adjoint gives the other reconstruction formula. The frame operator is $S_F x=\sum_i\langle x,f_i\rangle f_i$. The cross-Gramian has row $i$, column $j$ entry $\langle f_i,h_j\rangle$. The off-diagonal maximum is taken to be zero when the index set is empty.
