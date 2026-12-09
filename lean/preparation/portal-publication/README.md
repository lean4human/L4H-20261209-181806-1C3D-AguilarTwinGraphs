# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Aguilar’s twin graph conjecture

## Original statement

    Prove that for every integer $n\ge 7$ there exists a simple graph $G$ on $n$ vertices whose Laplacian has simple spectrum and whose number of unordered twin pairs is exactly $\lfloor(n-1)/2\rfloor$.

## Source or original work

    Cesar O. Aguilar, Strongly uncontrollable network topologies, arXiv:1911.06398v1, 14 November 2019. Journal DOI 10.1109/TCNS.2019.2951665. Section III, Definition III.1 and the immediately following conjecture, printed p. 5 (PDF p. 5), left column.

## Definitions and assumptions

    The vertices $u$ and $v$ form a twin pair if $u\ne v$ and $N_G(u)\setminus\{v\}=N_G(v)\setminus\{u\}$, where $N_G(u)$ is the neighbor set of $u$. The two vertices may be adjacent or nonadjacent. The Laplacian is $L(G)=D(G)-A(G)$, where $D(G)$ is the diagonal degree matrix and $A(G)$ is the adjacency matrix. Simple spectrum means that each eigenvalue has algebraic multiplicity one. Under this condition distinct twin pairs are vertex-disjoint.
