# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kalmykov–Karp Conjecture 2 on coefficients of the two-block hypergeometric Turánian

## Original statement

    Let $p=p_1+p_2$ and $q=q_1+q_2$. For parameter blocks satisfying the hypotheses below, add the same real parameter $\mu\geq1$ to every entry of $\mathbf a_2$ and $\mathbf b_2$. Equation (3) defines
    $$
    f(\mu;x)=\frac{\Gamma(\mathbf a_2+\mu)}{\Gamma(\mathbf b_2+\mu)}
    \,{}_pF_q(\mathbf a_1,\mathbf a_2+\mu;\mathbf b_1,\mathbf b_2+\mu;x).
    $$
    
    Here $\Gamma$ of a vector denotes the product of the Gamma values of its entries, and ${}_pF_q$ is the generalized hypergeometric function. Write $(a)_n$ for the rising factorial, with $(a)_0=1$. For $t\geq1$ and an integer $n\geq0$, write the coefficient of $x^n$ in $f(t;x)$ as
    $$
    F_n(t)=
    \frac{\prod_{i=1}^{p_1}(a_{1,i})_n}{\prod_{j=1}^{q_1}(b_{1,j})_n}
    \frac{\prod_{i=1}^{p_2}\Gamma(a_{2,i}+t+n)}{\prod_{j=1}^{q_2}\Gamma(b_{2,j}+t+n)}
    \frac{1}{n!}.
    $$
    
    Form the generalized Turánian from equation (2).
    $$
    \Delta_f(\alpha,\beta;x)=
    f(\mu+\alpha;x)f(\mu+\beta;x)-f(\mu;x)f(\mu+\alpha+\beta;x).
    $$
    
    Its coefficient of $x^m$ is
    $$
    \delta_m=\sum_{k=0}^m
    \bigl[F_k(\mu+\alpha)F_{m-k}(\mu+\beta)
          -F_k(\mu)F_{m-k}(\mu+\alpha+\beta)\bigr].
    $$
    
    For every choice of blocks satisfying the hypotheses below, is $\delta_m\geq0$ for every real $\mu\geq1$, all real $\alpha,\beta\geq0$, and every integer $m\geq0$?

## Source or original work

    S. I. Kalmykov and D. B. Karp (2016), Log-concavity and Turán-type inequalities for the generalized hypergeometric function, arXiv:1611.06724v1 (21 November 2016). arXiv:1611.06724v1, §3, Conjecture 2, coefficient clause (p. 6). See §1, equations (1)–(3) (pp. 1–2), §2, first paragraph (p. 2), and §3, equation (13) (p. 5). The journal version appeared in Analysis Mathematica 43(4) (2017), 567–580, DOI 10.1007/s10476-017-0503-z.

## Definitions and assumptions

    For each $r\in\{1,2\}$, choose vectors $\mathbf a_r$ and $\mathbf b_r$ of strictly positive real entries with lengths $p_r$ and $q_r$. All lengths are nonnegative integers, with $p_1\leq q_1$ and $1\leq p_2\leq q_2$. The unshifted vectors $\mathbf a_1$ and $\mathbf b_1$ may be empty, with empty products equal to $1$.
    
    Let $e_k$ denote the elementary symmetric polynomial of degree $k$ on the indexed entries, with $e_0=1$. Impose the chain from equation (13) on each block separately.
    $$
    \frac{e_{q_r-j}(\mathbf b_r)}{e_{p_r-j}(\mathbf a_r)}
    \leq
    \frac{e_{q_r-j-1}(\mathbf b_r)}{e_{p_r-j-1}(\mathbf a_r)}
    \qquad (r\in\{1,2\},\ 0\leq j<p_r).
    $$
    
    The chain has no inequalities when $p_r=0$.
