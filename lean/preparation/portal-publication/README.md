# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sharpness of the factor two in the exponential matrix inequality of Qi and coauthors

## Original statement

    Call a real coefficient $c$ admissible if the following inequality holds for every choice of dimensions, matrix, and $x$ specified below.
    
    $$
    \begin{aligned}
    &\sum_{i=1}^{m}\frac{1}{e^{x/\nu_i}-1}
      +\sum_{j=1}^{n}\frac{1}{e^{x/\tau_j}-1}\\
    &\qquad\ge c\sum_{i=1}^{m}\sum_{j=1}^{n}\frac{1}{e^{x/\mu_{ij}}-1}.
    \end{aligned}
    $$
    
    Theorem 3.1 establishes admissibility of $2$. Section 6.3 asks whether this bound is sharp. The proposition to prove or disprove is that $2$ is admissible and every real $c>2$ fails to be admissible.

## Source or original work

    Feng Qi, Wen-Hui Li, Shu-Bin Yu, Xin-Yu Du, and Bai-Ni Guo, A Ratio of Many Gamma Functions and Its Properties with Applications, arXiv:1911.05883v1, 14 November 2019. Printed page 8, Section 6.3, “Third open problem,” on the sharpness of Equation (3.1). Theorem 3.1 and Equation (3.1) are on printed page 2.

## Definitions and assumptions

    Let $m,n$ be arbitrary positive integers, let $\mu=(\mu_{ij})\in\mathbb{R}^{m\times n}$ have $\mu_{ij}>0$ for all $1\le i\le m$ and $1\le j\le n$, and let $x>0$ be real. The row sums and column sums are given by
    
    $$
    \nu_i=\sum_{j=1}^{n}\mu_{ij},\qquad
    \tau_j=\sum_{i=1}^{m}\mu_{ij}.
    $$
