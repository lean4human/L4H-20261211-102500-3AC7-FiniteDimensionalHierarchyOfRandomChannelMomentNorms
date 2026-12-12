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

## Source attribution

Authors: Matthew Duschenes, Diego García-Martín, Zoë Holmes, M. Cerezo

Location: Appendix B, Conjecture One, page thirty-two, Equation B ninety-two and the sentence immediately following it.

The four authors posed the finite-dimensional hierarchy in Appendix B. They proved the Depolarize lower bound using trace preservation in Proposition One and Equation B ninety-four. Theorem One, part three, proves an asymptotic comparison.

Previous manuscript commit: `67a8cfeb73a5f432f75a457dd359ab4b75dc5e21`

## 中文题面

任取正整数 $d,d_E,t,k$，令系统为 $H=\mathbb C^d$，环境为 $E=\mathbb C^{d_E}$。考虑以下三个作用在系统 $H$ 上的信道系综。

- Haar 系综由信道 $X\mapsto VXV^\dagger$ 构成，其中 $V$ 按 $\mathrm{U}(H)$ 上的 Haar 概率测度抽取。
- 信道 Haar 系综由信道
  $$\Lambda_U(X)=\operatorname{Tr}_E\!\left[U(X\otimes |0\rangle\langle 0|)U^\dagger\right]$$
  构成，其中 $U$ 按 $\mathrm{U}(H\otimes E)$ 上的 Haar 概率测度抽取，$|0\rangle$ 是环境 $E$ 的第一个基向量。
- 去极化系综仅含信道 $D_d(X)=\operatorname{Tr}(X)I_d/d$，抽取概率为一。

分别以 $M_{\mathrm H}^{(t)}$、$M_{\mathrm C}^{(t)}$ 和 $M_{\mathrm D}^{(t)}$ 表示三个系综的矩算子 $M^{(t)}=\mathbb E_\Lambda[\Lambda^{\otimes t}]$。它们作用在 $H^{\otimes t}$ 上的线性算子空间。有限维层级猜想为
$$
\bigl\|M_{\mathrm D}^{(t)}\bigr\|_{\mathrm{HS}}^2
\le \bigl\|(M_{\mathrm C}^{(t)})^k\bigr\|_{\mathrm{HS}}^2
\le \bigl\|M_{\mathrm H}^{(t)}\bigr\|_{\mathrm{HS}}^2 .
$$
