# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Caro, Škrekovski and Zarb’s Problem 51 on bounded degree-spread errors in maximal planar graphs

## Original statement

    Classify the pairs $(\delta,k)\in\{3,4,5\}\times\mathbb{Z}_{\ge0}$ for which $\mathrm{MP}(n,\delta,k)-c_{\delta,k}n$ is bounded as $n$ ranges over the feasible orders $\mathcal{N}_\delta$. The authors suggest that every pair qualifies. The Lean target states this proposed full classification. For every admissible pair there is a constant $C_{\delta,k}\ge0$ such that
    
    $$
    \left|\mathrm{MP}(n,\delta,k)-c_{\delta,k}n\right|\le C_{\delta,k}
    \qquad \text{for all } n\in\mathcal{N}_\delta .
    $$

## Source or original work

    Yair Caro, Riste Škrekovski and Christina Zarb. Spreads of degrees in maximal planar graphs – an exposition. 2026, arXiv:2610.11395v1. Section Five, Problem 51, first question.

## Definitions and assumptions

    All graphs are finite and simple. A graph is maximal planar if it is planar and adding any missing edge destroys planarity. Let $\mathcal{G}_{n,\delta}$ be the family of maximal planar graphs on $n$ vertices with minimum degree exactly $\delta$, and put $\mathcal{N}_\delta=\{n\in\mathbb{N}:\mathcal{G}_{n,\delta}\ne\varnothing\}$. For $G\in\mathcal{G}_{n,\delta}$, its $k$-spread $\mathrm{sp}(G,k)$ is the largest size of a nonempty vertex set whose degrees in $G$ differ by at most $k$. Equivalently, it is the maximum number of vertices with degrees in $[p,p+k]$ over nonnegative integers $p$. For $n\in\mathcal{N}_\delta$, $\mathrm{MP}(n,\delta,k)=\min_{G\in\mathcal{G}_{n,\delta}}\mathrm{sp}(G,k)$. The coefficients are those of Table 4.
    
    $$
    \begin{array}{c|ccc}
    k & c_{3,k} & c_{4,k} & c_{5,k} \\ \hline
    0 & \frac{1}{7} & \frac{1}{5} & \frac{1}{3} \\
    1 & \frac{1}{4} & \frac{1}{3} & \frac{1}{2} \\
    2 & \frac{1}{3} & \frac{4}{9} & \frac{2}{3} \\
    3 & \frac{5}{12} & \frac{1}{2} & \frac{3}{4} \\
    4 & \frac{7}{15} & \frac{3}{5} & \frac{4}{5} \\
    5\le k\le 8 & \frac{k-2}{k+1} & \frac{k-1}{k+1} & \frac{k}{k+1} \\
    k\ge9 & \frac{k-4}{k-2} & \frac{k-1}{k+1} & \frac{k}{k+1}
    \end{array}
    $$
