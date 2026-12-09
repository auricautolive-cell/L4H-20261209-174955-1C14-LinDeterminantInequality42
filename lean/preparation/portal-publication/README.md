# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lin’s Conjecture 4.2 on a determinantal inequality for positive semidefinite matrices

## Original statement

    For every positive integer $n$, every pair of complex $n\times n$ positive semidefinite matrices $A,B$, and every real $p$ with $0\le p\le2$, Lin conjectured that
    $$
    \det\!\left(A^2+|AB|^p\right)\ge\det\!\left(A^2+A^pB^p\right).
    $$

## Source or original work

    Minghua Lin, On a determinantal inequality arising from diffusion tensor imaging, arXiv:1604.04141v1 (8 April 2016). Communications in Contemporary Mathematics 19 (2017), 1650044. DOI 10.1142/S0219199716500449. §4, p. 5, Conjecture 4.2, equation (4.3) in the arXiv version.

## Definitions and assumptions

    For a complex matrix $X$, $X^*$ denotes its conjugate transpose and $|X|=(X^*X)^{1/2}$ is defined using the positive semidefinite square root. Powers of positive semidefinite matrices are defined by applying $x\mapsto x^p$ to their eigenvalues. At $p=0$ this is the constant function $1$, so $M^0=I$ even when $M$ is singular.
    
    The matrix on the left is positive semidefinite. The matrix on the right can be written as $A^p(A^{2-p}+B^p)$, a product of two positive semidefinite matrices since $0\le p\le2$. Its determinant is therefore real and nonnegative by multiplicativity, so the Lean target can compare the real parts of the two determinants.
