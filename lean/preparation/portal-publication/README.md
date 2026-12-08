# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Grandjean et al.’s facet conjecture for the tripartite Mermin–CGLMP Bell inequality

## Original statement

    Let $K\ge 2$ be an integer. Alice, Bob, and Charlie each have two measurement settings, numbered $1,2$, and each setting has outcomes in $\{0,\ldots,K-1\}$.
    
    A deterministic strategy $s$ assigns outcomes $A_1,A_2,B_1,B_2,C_1,C_2$ to these settings. Its joint conditional probability table is
    $$
    p_s(a,b,c\mid x,y,z)=\mathbf 1_{\{A_x=a,\ B_y=b,\ C_z=c\}}.
    $$
    Let $\mathcal L_K$ be the convex hull of all these tables in $\mathbb R^{8K^3}$.
    
    Write $[X]_K$ for the least nonnegative residue modulo $K$. For an expression $X$ involving outcomes from one setting at each party, take the probability with respect to the corresponding joint distribution of $p$ and set
    $$
    \langle[X]_K\rangle_p=\sum_{j=0}^{K-1}j\,P_p(X\equiv j\pmod K).
    $$
    The Bell functional in equation (1) is
    $$
    \begin{aligned}
    S^{(K)}(p)={}&\langle[A_2-B_1+C_1]_K\rangle_p
    +\langle[A_1+B_2-C_1]_K\rangle_p\\
    &+\langle[-A_1+B_1+C_2]_K\rangle_p
    +\langle[-A_2-B_2-C_2-1]_K\rangle_p.
    \end{aligned}
    $$
    
    For every such $K$, does the inequality $S^{(K)}(p)\ge K-1$ define a facet of $\mathcal L_K$? Equivalently, require the inequality for all $p\in\mathcal L_K$ and require the equality face to have affine codimension one, so that
    $$
    \dim\operatorname{aff}\{p\in\mathcal L_K:S^{(K)}(p)=K-1\}+1=\dim\operatorname{aff}(\mathcal L_K).
    $$

## Source or original work

    Basile Grandjean, Yeong-Cherng Liang, Jean-Daniel Bancal, Nicolas Brunner, and Nicolas Gisin, Bell inequalities for three systems and arbitrarily many measurement outcomes, Phys. Rev. A 85, 052113 (2012), DOI 10.1103/PhysRevA.85.052113, arXiv:1204.3829v2 (17 May 2012). Section II, final paragraph, PDF p. 2. “We conjecture that inequality (1) is indeed facet-defining for all K ≥ 2.” Equations (1)–(2) are on PDF p. 1.

## Definitions and assumptions

    Let $K\ge 2$ be an integer. Alice, Bob, and Charlie each have two measurement settings, numbered $1,2$, and each setting has outcomes in $\{0,\ldots,K-1\}$.
