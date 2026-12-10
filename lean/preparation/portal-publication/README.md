# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Matijasevick–Rodríguez–Salazar’s question on rational recursions with cube sums

## Original statement

    The authors ask whether there is a natural family of rational recursions for which $c a_n+b_n$ is always a cube, excluding maps conjugate to $z\mapsto z^3$. Prove that the following uniform family gives such a construction with $c=1$.
    
    For every integer $t\ge 0$, define
    
    $$
    F_t(z)=\frac{z+t}{(z+t+1)^3-(z+t)}.
    $$
    
    As a rational map of $\mathbb{P}^1(\mathbb{C})$, $F_t$ has degree $3$. Every pole maps to $\infty$ and $F_t(\infty)=0$. For every $g\in\operatorname{PGL}_2(\mathbb{C})$, the map $g\circ F_t\circ g^{-1}$ differs from the cube map on $\mathbb{P}^1(\mathbb{C})$, with the cube map fixing $\infty$.
    
    For every positive rational $x_0$, take the orbit $x_{n+1}=F_t(x_n)$ for $n\ge 0$. Every $x_n$ is a positive rational and its reduced fraction $x_n=a_n/b_n$ has positive coprime integers $a_n,b_n$. The rational orbit agrees with the projective orbit under the affine embedding. For every $n\ge 1$ the reduced pair satisfies
    
    $$
    a_n+b_n=\bigl(a_{n-1}+(t+1)b_{n-1}\bigr)^3.
    $$

## Source or original work

    Mateo Matijasevick, Santiago Rodríguez, and Gregorio Salazar, Perfect squares in reciprocal-sum sequences and primes that are inert in quadratic fields, arXiv:2610.00765v1 (30 September 2026), DOI 10.48550/arXiv.2610.00765. Section 7, question (2), p. 7. Problem 1.1, p. 1, supplies the reduced-fraction convention and the range for the square problem.

## Definitions and assumptions

    The paper leaves “natural” undefined. This target uses a single autonomous rational formula over $\mathbb Q$ of fixed degree, parametrized by nonnegative integers, with one $c$ for all parameters, starting values and indices. Problem 1.1 uses positive integer starts, a positive rational $c$, and indices $n\ge 2$. The construction takes $c=1$, allows positive rational starts and proves the cube identity for $n\ge 1$.
