# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Tian–Dokyeesun–Klavžar Conjecture 3.4 on outer general position under vertex deletion

## Original statement

    Let \(G\) be any finite simple connected graph and \(x\) any non-cut vertex of \(G\). Must the outer general position numbers satisfy
    
    \[
    \operatorname{gp}_o(G-x)\le \operatorname{gp}_o(G)+\deg_G(x).
    \]

## Source or original work

    Jing Tian, Pakanun Dokyeesun and Sandi Klavžar, On the variety of general position problems under vertex and edge removal, arXiv:2510.01294v2 (2026). §3.2, Conjecture 3.4, printed and PDF p. 8. Definitions in §1, p. 2, and §2, p. 3.

## Definitions and assumptions

    A set \(S\subseteq V(G)\) is in outer general position if, for every pair of vertices with at least one endpoint in \(S\), every shortest path between them has no internal vertex in \(S\). The outer general position number \(\operatorname{gp}_o(G)\) is the largest cardinality of such a set.
    
    The graph \(G-x\) is the induced graph on \(V(G)\setminus\{x\}\), and \(\deg_G(x)\) counts the neighbors of \(x\) in \(G\). A vertex is non-cut if its deletion does not increase the number of connected components. This includes the vertex of \(K_1\). The empty graph has outer general position number zero.
