# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Das–Mori’s purification lower-bound conjecture for Krylov operator complexity (full-rank states)

## Original statement

    Let $\rho(t)=U_t\rho U_t^\dagger$ with $U_t=e^{-itH}$. In the full-rank case the initial purification is $|\Psi_\rho\rangle=\operatorname{vec}_{\mathrm{row}}(\sqrt\rho)=\sum_{i,j}(\sqrt\rho)_{ij}|i\rangle\otimes|j\rangle$. Write $|\Psi^{U^*}_\rho(t)\rangle=(U_t\otimes\overline{U_t})|\Psi_\rho\rangle$ for the time-dependent purification in Eq. (2).
    
    Does the spread complexity of this purification lower-bound the Krylov operator complexity of the evolving mixed state for every admissible $d,\rho,H,t$?
    
    $$C_S\bigl(|\Psi^{U^*}_\rho(t)\rangle\bigr)\le C_K\bigl(\rho(t)\bigr).$$

## Source or original work

    Rathindra Nath Das and Takato Mori, “Krylov complexity of purification,” Phys. Rev. Lett. 136, 030201 (2026), DOI 10.1103/qgcx-wxpd, arXiv:2408.00826v4. Printed and PDF p. 2, “Inequalities among complexities,” conjecture 1, left inequality of Eq. (4), restricted to full-rank density matrices. The time-dependent purification is defined in Eq. (2) on the same page.

## Definitions and assumptions

    The dimension $d$ is any positive integer. The initial density matrix $\rho\in M_d(\mathbb{C})$ is positive definite with $\operatorname{Tr}\rho=1$. The Hamiltonian $H\in M_d(\mathbb{C})$ is Hermitian and the time $t$ is real with $t\ge 0$. $\sqrt\rho$ is the positive matrix square root and $\overline{U_t}$ is entrywise complex conjugation.
    
    For a generator $L$ and a normalized seed $v$, use the orthonormal Lanczos basis $(q_n)_{n=0}^{m-1}$ of the span of $v,Lv,L^2v,\dots$. The complexity is $\sum_{n=0}^{m-1}n|\langle q_n,e^{-itL}v\rangle|^2$. For $C_K$, use the Hilbert–Schmidt product $\langle A,B\rangle=\operatorname{Tr}(A^\dagger B)$, the seed $\rho/\sqrt{\operatorname{Tr}(\rho^\dagger\rho)}$ and the commutator $L(A)=HA-AH$. For $C_S$, use the usual Hilbert-space product, seed $|\Psi_\rho\rangle$ and generator $H\otimes I-I\otimes H^{\mathsf{T}}$. Under row vectorization this generator represents the same commutator.
