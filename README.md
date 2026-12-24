# A lower bound of three digit iterations for Neel’s smaller primes

## Original statement

Let $S(n)$ be the sum of the squares of the decimal digits of $n$. Call $n$ happy if some iterate of $S$ reaches $1$. Consider consecutive primes $p$ and $p+6$ such that both are happy and $S(p)$ and $S(p+6)$ are both prime.

For every such pair the smaller prime $p$ needs at least three iterations to reach $1$. More precisely, if $S^k(p)=1$ for an integer $k\ge 0$, then $k\ge 3$.

## Source or original work

Harry E. Neel stated the lower bound in the second revision of A396234. Sean A. Irvine edited the comment in revision twenty one.

## Definitions and assumptions

The exponent denotes iteration, with $S^0(p)=p$. Count steps from the smaller endpoint.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Consecutive happy primes six apart with prime first iterates

https://raw.githubusercontent.com/oeis/oeisdata/9b59c758280f870fb681f548fc4827e5ee2fc91c/seq/A396/A396234.seq

Paper 6b2bc1f548baa47a9b8b4aec / 3 / root

SHA-256: 70943bd89cf0ebddb6c1a2046bc6c96cb69ec294bb24d9aeacef622fd3ce28c4

Harry E. Neel, OEIS A396234, revision thirty one, lines five and eight, minimum number of iterations for the smaller member.

%N A396234 Smaller term of pairs of consecutive primes of the form p, p+6 where both primes eventually reach a value of 1 under iteration of the sums of the squares of their digits and the first iteration of both terms are also prime.
%C A396234 Equivalently, consecutive happy sexy primes where both primes produce a second prime.
%C A396234 Conjecture: this sequence has an infinite number of terms.
%C A396234 All terms of this sequence go through a minimum of three iterations before going to the value of 1.
