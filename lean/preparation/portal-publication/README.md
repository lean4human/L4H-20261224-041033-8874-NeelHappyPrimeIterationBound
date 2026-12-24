# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A lower bound of three digit iterations for Neel’s smaller primes

## Original statement

    Let $S(n)$ be the sum of the squares of the decimal digits of $n$. Call $n$ happy if some iterate of $S$ reaches $1$. Consider consecutive primes $p$ and $p+6$ such that both are happy and $S(p)$ and $S(p+6)$ are both prime.
    
    For every such pair the smaller prime $p$ needs at least three iterations to reach $1$. More precisely, if $S^k(p)=1$ for an integer $k\ge 0$, then $k\ge 3$.

## Source or original work

    Harry E. Neel stated the lower bound in the second revision of A396234. Sean A. Irvine edited the comment in revision twenty one.

## Definitions and assumptions

    The exponent denotes iteration, with $S^0(p)=p$. Count steps from the smaller endpoint.
