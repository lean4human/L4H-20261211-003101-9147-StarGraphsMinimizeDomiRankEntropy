# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do stars minimize DomiRank entropy at fixed relative competition?

## Original statement

    Let $G$ be a finite connected simple graph on $N\ge 2$ vertices, and let $S_N=K_{1,N-1}$ be the star of the same order. For each $x\in(0,1)$, Zhang and Zhao conjecture that
    $$H_{S_N}\!\left(x\sigma_{S_N}^{*}\right)\le H_G\!\left(x\sigma_G^{*}\right).$$
    Here $\sigma_F^{*}$ is the stability cutoff of the graph $F$, and $H_F$ is its DomiRank entropy in bits. Dividing both sides by $\log_2 N$ gives the comparison of normalized entropies in Remark 4.8.

## Source or original work

    Yingying Zhang and Chengye Zhao (2026). Theoretical Analysis of DomiRank Centrality: Automorphism, Entropy, and Graph Transformations. arXiv:2610.00107v1. Conjecture 4.7 and Remark 4.8 on page 14.

## Definitions and assumptions

    For $F=G$ or $F=S_N$, let $A_F$ be its adjacency matrix and let $\lambda_{\min}(A_F)$ be the least eigenvalue. Set $\sigma_F^{*}=-1/\lambda_{\min}(A_F)$. Each connected graph in this comparison has an edge, so $\lambda_{\min}(A_F)<0$. For each $0<\sigma<\sigma_F^{*}$, use the equilibrium at dominance threshold one and the positive part of its scores:
    $$\Gamma_F(\sigma)=\sigma(I+\sigma A_F)^{-1}A_F\mathbf{1},
    \qquad q_{F,i}(\sigma)=\max\{\Gamma_{F,i}(\sigma),0\}.$$
    The probabilities and entropy are
    $$p_{F,i}(\sigma)=\frac{q_{F,i}(\sigma)}{\sum_{j\in V(F)}q_{F,j}(\sigma)},\qquad
    H_F(\sigma)=-\sum_{i\in V(F)}p_{F,i}(\sigma)\log_2 p_{F,i}(\sigma),$$
    with each zero-probability term taken to be zero. The equilibrium equation guarantees a positive denominator. If all scores were nonpositive, any vertex with a neighbor would have a positive score by that equation. The one-vertex graph has zero equilibrium at every parameter, so the probability normalization is undefined there.
