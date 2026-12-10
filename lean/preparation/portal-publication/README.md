# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Roldán’s Universality Conjecture for Integral Circulant Graphs of Order p²q³

## Original statement

    Let $p$ and $q$ be distinct odd primes and set $n=p^2q^3$. Roldán's Universality Conjecture states that
    $$
    D^*=\{1,p^2,pq,q^2,p^2q^2,pq^3\}
    $$
    is the unique maximizer of $E(n,D)$ among all nonempty sets $D$ of proper divisors of $n$. More explicitly, $D^*$ is admissible and every admissible $D\ne D^*$ satisfies
    $$
    E(n,D)<E(n,D^*).
    $$

## Source or original work

    Diego Gerardo Roldán, Graph Energy Maximisation for Integral Circulant Graphs of Order n = p²q³, arXiv:2604.09491v1 (10 April 2026). §1, Conjecture 1.3 (Universality), printed and PDF p. 3.

## Definitions and assumptions

    A proper divisor is a positive divisor other than $n$. For each nonempty set $D$ of proper divisors, the integral circulant graph $\operatorname{ICG}(n,D)$ has vertex set $\mathbb{Z}/n\mathbb{Z}$. Vertices $a,b$ are adjacent exactly when $\gcd((a-b)\bmod n,\,n)\in D$, where the residue is taken in $\{0,\ldots,n-1\}$. Its energy is $E(n,D)=\sum_{j=1}^{n}|\lambda_j|$, where the adjacency eigenvalues $\lambda_j$ are listed with algebraic multiplicity.
