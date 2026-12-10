# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Han–Pedon Conjecture C on quasipolynomiality of higher-shift Hankel determinants of q-metallic numbers

## Original statement

    For every integer $n\ge 1$, there exists an integral formal power series $\Phi(q)=\sum_{i\ge0}f_iq^i$ with $f_0=1$ satisfying the quadratic equation for the $n$-th $q$-metallic number.
    
    $$
    q\Phi(q)^2+\bigl((1+q^n)(1-q)-q[n]_q\bigr)\Phi(q)=1,
    \qquad [n]_q=\sum_{i=0}^{n-1}q^i.
    $$
    
    For a series $\Phi$ and nonnegative integers $\ell,j$, define the shifted Hankel determinants from its coefficients.
    
    $$
    \Delta_j^{(\ell)}(\Phi)=\det\bigl(f_{\ell+a+b}\bigr)_{0\le a,b<j},
    \qquad \Delta_0^{(\ell)}(\Phi)=1.
    $$
    
    For every such normalized series and every integer shift $\ell\ge n+3$, put
    
    $$
    \rho_n=\begin{cases}
    2n(n+1), & n\text{ even},\\
    4n(n+1), & n\text{ odd}.
    \end{cases}
    $$
    
    There exists a family $(Q_{\ell,r})_{0\le r<\rho_n}$ of polynomials in $\mathbb{Q}[X]$. Each $Q_{\ell,r}$ takes integer values at every integer argument. For every residue $0\le r<\rho_n$ and every integer $m\ge0$,
    
    $$
    \Delta_{r+m\rho_n}^{(\ell)}(\Phi)=Q_{\ell,r}(m).
    $$

## Source or original work

    Guo-Niu Han and Emmanuel Pedon, Hankel determinants for the (n+2)-shifted q-metallic numbers, arXiv:2610.36132v1 (26 October 2026), DOI 10.48550/arXiv.2610.36132. §1, Conjecture C, p. 6. The shifted and empty Hankel determinants are defined in (1.4)–(1.5), p. 2. See (1.2)–(1.3), p. 2, and (2.13) with the following expansion, p. 10, for the q-integer and the normalized q-metallic series.

## Definitions and assumptions

    The quadratic equation is interpreted in the ring $\mathbb{Z}[[q]]$ of formal power series.
