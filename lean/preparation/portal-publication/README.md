# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Finite-dimensional hierarchy of Haar, channel-Haar, and depolarizing moment norms

## Original statement

    For every choice of positive integers $d,d_E,t,k$, take the system $H=\mathbb C^d$ and environment $E=\mathbb C^{d_E}$. Consider three ensembles of channels on $H$.
    
    - The Haar ensemble consists of $X\mapsto VXV^\dagger$, with $V$ drawn from Haar probability measure on $\mathrm{U}(H)$.
    - The channel-Haar ensemble consists of the channels
      $$\Lambda_U(X)=\operatorname{Tr}_E\!\left[U(X\otimes |0\rangle\langle 0|)U^\dagger\right],$$
      with $U$ drawn from Haar probability measure on $\mathrm{U}(H\otimes E)$ and $|0\rangle$ the first basis vector of $E$.
    - The Depolarize ensemble consists of the single channel $D_d(X)=\operatorname{Tr}(X)I_d/d$ with probability one.
    
    Write $M_{\mathrm H}^{(t)}$, $M_{\mathrm C}^{(t)}$, and $M_{\mathrm D}^{(t)}$ for the respective moment operators $M^{(t)}=\mathbb E_\Lambda[\Lambda^{\otimes t}]$, acting on the space of linear operators on $H^{\otimes t}$. The finite-dimensional hierarchy conjectures that
    $$
    \bigl\|M_{\mathrm D}^{(t)}\bigr\|_{\mathrm{HS}}^2
    \le \bigl\|(M_{\mathrm C}^{(t)})^k\bigr\|_{\mathrm{HS}}^2
    \le \bigl\|M_{\mathrm H}^{(t)}\bigr\|_{\mathrm{HS}}^2 .
    $$

## Source or original work

    Matthew Duschenes, Diego García-Martín, Zoë Holmes, and M. Cerezo, Moments of Quantum Channel Ensembles, PRX Quantum 7, 033050 (2026), DOI 10.1103/grdp-jph9. Appendix B, Conjecture One, page thirty-two, Equation B ninety-two and the sentence immediately following it. The Haar endpoint uses the commutant norm described on page four beside Equation Thirty.

## Definitions and assumptions

    Within a tensor power all copies share the same channel draw. The $k$ concatenated layers are sampled independently, so their moment operator is the $k$-fold composition $(M_{\mathrm C}^{(t)})^k$. The norm is the Hilbert–Schmidt norm of the superoperator, computed in an orthonormal matrix-unit basis.
    
    The actual Haar moment norm is used for all orders. Its square equals $t!$ when $t\le d$, by the commutant description on page four. The authors prove the Depolarize lower bound using trace preservation in Proposition One and in Equation B ninety-four. The finite-dimensional upper bound is the part left open by that argument.
