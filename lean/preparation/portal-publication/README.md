# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Defant’s Conjecture 4.1 on powerful solitude of rational prime powers

## Original statement

    For every $d\in K$, every positive rational prime $p$, and all positive integers $k$ and $n$, is $p^k$ $n$-powerfully solitary in $R_d$? Equivalently, the conjecture asserts the following implication for every nonzero $z\in R_d$.
    
    $$
    I_n(z)=I_n(p^k)\ \Longrightarrow\ |z|=|p^k|
    $$

## Source or original work

    Colin Defant, An Extension of the Abundancy Index to Certain Quadratic Rings, arXiv:1506.05416v1 (17 June 2015), DOI 10.48550/arXiv.1506.05416. §4, Conjecture 4.1, p. 23 of arXiv v1 (PDF page 23).

## Definitions and assumptions

    Let $K=\{-163,-67,-43,-19,-11,-7,-3,-2,-1\}$ and $R_d=\mathcal O_{\mathbb Q(\sqrt d)}$. Embed $R_d$ in $\mathbb C$ by $\sqrt d=i\sqrt{|d|}$ and use the absolute value $|z|=\sqrt{z\bar z}$. Let $A(d)$ consist of the nonzero elements of $R_d$ whose arguments are in $[0,\pi/2)$ for $d=-1$, $[0,\pi/3)$ for $d=-3$, and $[0,\pi)$ otherwise. This chooses one representative of each associate class. Divisibility is in $R_d$, and $p^k$ is viewed in $R_d$ via the integer embedding. For $z\ne 0$, use the following definitions.
    
    $$
    I_n(z)=\frac{\delta_n(z)}{|z|^n},\qquad\delta_n(z)=\sum_{\substack{x\mid z\\x\in A(d)}} |x|^n
    $$
