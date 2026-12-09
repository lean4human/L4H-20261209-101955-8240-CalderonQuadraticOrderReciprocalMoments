# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Calderon’s Conjecture 6.3 on reciprocal moments in imaginary quadratic orders

## Original statement

    For every admissible $\omega,p$ and integer $k\ge 1$, define
    $$
    U_{\omega,k}=\{x+y\omega : x,y\in\mathbb Z,\ 1\le x,y\le p^k,\ p\nmid(x,y)\},
    \qquad
    H_{r,\omega}(k)=\sum_{z\in U_{\omega,k}} z^{-r}.
    $$
    
    The conjecture asserts that
    $$
    H_{1,\omega}(k)\in p^{2k}\mathcal O_{\omega,p},
    \qquad
    H_{2,\omega}(k)\in p^k\mathcal O_{\omega,p}.
    $$

## Source or original work

    Kevin Calderon, “Ljunggren–Jacobsthal and Bailey-Type Congruences for Rectangular Gaussian Binomial Coefficients,” arXiv:2608.00347v1 (31 July 2026), DOI 10.48550/arXiv.2608.00347. §6.1, Conjecture 6.3, printed and PDF p. 19. Equations (6.1), (6.3), and the definition of the positive block are on p. 18.

## Definitions and assumptions

    Let $\omega$ be an imaginary quadratic algebraic integer satisfying $\omega^2-T\omega+N=0$ for $T,N\in\mathbb Z$ and $\Delta=T^2-4N<0$. Let $p$ be a rational prime with $p>5$, $p\nmid\Delta$ and $\left(\frac{\Delta}{p}\right)=-1$ (the Legendre symbol). Set $\mathcal O_{\omega,p}=\mathbb Z_p[\omega]$ using the generator $\omega$. The condition $p\nmid(x,y)$ excludes pairs in which $p$ divides both coordinates. Each $z\in U_{\omega,k}$ is a unit of $\mathcal O_{\omega,p}$.
