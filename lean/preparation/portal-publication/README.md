# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős’s question on subexponential growth of good sequences

## Original statement

    Let $a_1<a_2<\cdots$ enumerate the positive integers divisible by none of the $u_i$. Write $P_0=1$ and $P_t=\prod_{i=1}^{t}u_i$. For every integer $x\ge 1$, define $t_x$ by
    \[
    P_{t_x}\le x<P_{t_x+1}.
    \]
    Put $D(u)=\prod_{i=1}^{\infty}(1-1/u_i)$, which is positive under the assumptions below. Call $u$ good if for every $\varepsilon>0$ there is an $X$ such that every integer $x\ge X$ satisfies
    \[
    \max_{a_k<x}(a_{k+1}-a_k)<(1+\varepsilon)t_xD(u)^{-1}.
    \]
    The restriction $a_k<x$ applies to the left endpoint of the gap.
    
    Does there exist a good sequence $u$ such that $u_n^{1/n}\to 1$ as $n\to\infty$, equivalently $\log u_n=o(n)$?

## Source or original work

    Paul Erdős, Some problems and results on additive and multiplicative number theory, in Analytic Number Theory, 1981, pp. 177–178.

## Definitions and assumptions

    The moduli are integers $2\le u_1<u_2<\cdots$. They are pairwise coprime, so $\gcd(u_i,u_j)=1$ for $i\ne j$, and $\sum_{i=1}^{\infty}1/u_i<\infty$.
