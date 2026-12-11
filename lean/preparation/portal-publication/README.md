# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Beccaria–Hagendorf central-site density conjecture for the open staggered fermion chain

## Original statement

    Consider the open supersymmetric fermion chain with $N=3n$ sites for each integer $n\ge1$, with the couplings $(y,1,y)$ repeated from site one. Choose the central probe site by
    $$
    j_c(n)=
    \begin{cases}
    \dfrac{3n}{2}-1, & n\text{ even},\\[4pt]
    \dfrac{3n+1}{2}, & n\text{ odd}.
    \end{cases}
    $$
    For every fixed real coupling $y$ and every choice of the specified nonzero ground state $\Psi_n(y)$ for each chain size, Beccaria and Hagendorf conjecture that the normalized occupation probability at this site satisfies
    $$
    \lim_{n\to\infty}\rho_n^{(j_c(n))}(y)=\rho_\infty(|y|),
    $$
    where
    $$
    \rho_\infty(r)=
    \begin{cases}
    \dfrac{2r^2}{1+2r^2+\sqrt{1+8r^2}}, & 0\le r\le 1,\\[6pt]
    \dfrac{4r^2-1+4r\sqrt{r^2-1}}{1+8r^2}, & r>1.
    \end{cases}
    $$
    The weak-coupling branch is written in rationalized form and gives the common branch value $1/3$ at $|y|=1$. The magnitude $|y|$ expresses the evenness of the occupation probability under reversal of the coupling sign.

## Source or original work

    Matteo Beccaria and Christian Hagendorf, A staggered fermion chain with supersymmetry on open intervals, 2012. Section Three, subsection One, part Three, printed page eleven, the paragraph on the centre of the chain and the piecewise formula that follows.

## Definitions and assumptions

    The orthonormal occupation basis consists of binary strings $a=(a_1,\ldots,a_N)\in\{0,1\}^N$ with $a_ja_{j+1}=0$ for $1\le j<N$. The two fictitious sites $0$ and $N+1$ are fixed empty. The annihilator $c_j$ removes an occupied particle at site $j$ with sign $(-1)^{a_1+\cdots+a_{j-1}}$ and acts by zero on a string with $a_j=0$. Put $P_j=1-c_j^\dagger c_j$ at the physical sites and $P_0=P_{N+1}=1$. For every integer $1\le p\le n$ set $\lambda_{3p-2}=\lambda_{3p}=y$ and $\lambda_{3p-1}=1$. The supercharge and Hamiltonian are
    $$
    Q=\sum_{j=1}^N\lambda_j P_{j-1}c_jP_{j+1},\qquad H=QQ^\dagger+Q^\dagger Q.
    $$
    Here $\dagger$ denotes the Hilbert adjoint. For $y\ne0$ take any nonzero vector in the unique zero-energy ground-state ray in the sector with exactly $n$ particles. At $y=0$ take the ray selected by continuity from nonzero coupling. Its representative is the uniform sum of the $n+1$ kink configurations $(100)^m(001)^{n-m}$ for $m=0,\ldots,n$, where the powers denote repetition of the corresponding three-site blocks. The normalized occupation probability is
    $$
    \rho_n^{(j)}(y)=
    \frac{\langle\Psi_n(y),c_j^\dagger c_j\Psi_n(y)\rangle}{\|\Psi_n(y)\|^2}.
    $$
