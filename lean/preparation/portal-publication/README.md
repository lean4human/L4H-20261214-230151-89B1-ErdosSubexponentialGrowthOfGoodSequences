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

## Source attribution

Authors: Paul Erdős

Location: Printed p. 178, final sentence of the paragraph beginning “The real problem here is.” The gap bound is equation (3.5) on p. 177.

Paul Erdős proposed the subexponential existence claim. Peter Li gave a probabilistic proof using GPT-5.5 Pro in April 2026. In December 2026, hhmm-umr independently gave an elementary proof and a Lean formalization registered by Palomar.

Previous manuscript commit: `257dc7969ef9fe028e0bb055db74145af6a4c410`

## 中文题名

Erdős 关于次指数增长良好序列的存在问题

## 中文题面

将不被任何 $u_i$ 整除的正整数按递增顺序记为 $a_1<a_2<\cdots$。令 $P_0=1$，$P_t=\prod_{i=1}^{t}u_i$。对每个整数 $x\ge 1$，由下式确定 $t_x$。
\[
P_{t_x}\le x<P_{t_x+1}.
\]
令 $D(u)=\prod_{i=1}^{\infty}(1-1/u_i)$。在下列假设下，该乘积为正。若对每个 $\varepsilon>0$ 都存在 $X$，使所有整数 $x\ge X$ 满足下式，则称 $u$ 为良好序列。
\[
\max_{a_k<x}(a_{k+1}-a_k)<(1+\varepsilon)t_xD(u)^{-1}.
\]
条件 $a_k<x$ 约束间距的左端点。

是否存在良好序列 $u$，使得 $n\to\infty$ 时 $u_n^{1/n}\to 1$，等价地，$\log u_n=o(n)$？

## 中文假设

模数为整数 $2\le u_1<u_2<\cdots$，且两两互素，即对 $i\ne j$ 有 $\gcd(u_i,u_j)=1$。倒数和满足 $\sum_{i=1}^{\infty}1/u_i<\infty$。

## 中文来源说明

Paul Erdős，《加法与乘法数论中的若干问题和结果》，载《解析数论》，1981 年，第 177–178 页。

## Mathematical value

Pin down the subexponential existence claim with the same gap bound, so the written proof and the Lean construction can be compared directly against Erdős’s question.

## 中文价值说明

固定次指数存在命题及原间距界，使书面证明和 Lean 构造都能逐项对照 Erdős 的原问。
