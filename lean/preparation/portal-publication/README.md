# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wu’s conjecture on the Jensen–Shannon order score of mutually unbiased bases

## Original statement

    For a joint distribution $p$ on the outcome pairs, let $H(p)=-\sum_{a,b}p(a,b)\log_2 p(a,b)$ be its Shannon entropy in bits, with $0\log_2 0=0$. The Jensen–Shannon order score is
    
    $$
    J(A,B)=\max_{\rho}\left[
    H\!\left(\frac{p_{AB}^{\rho}+p_{BA}^{\rho}}{2}\right)
    -\frac{H(p_{AB}^{\rho})+H(p_{BA}^{\rho})}{2}
    \right],
    $$
    
    where the maximum is over all density matrices on $\mathbb{C}^d$. Put $h(x)=-x\log_2 x-(1-x)\log_2(1-x)$ for $0\le x\le 1$ and $\varphi(x)=h\!\left(\frac{1+x}{2}\right)-\frac{h(x)}{2}$. Does
    
    $$
    J(A,B)=\varphi(1/d)
    $$
    
    hold for every integer $d\ge 3$ and every pair of mutually unbiased bases as above?

## Source or original work

    Shengjun Wu, Measurement-order dependence bounds uncertainty, contextuality, steering, and Bell nonlocality. arXiv preprint, version one, 2026. Section Two, subsection D, paragraph before Remark One on printed page Six, conjecturing equality on the left of Equation Eight. Theorem Three, part A, states the bound on printed page Five. Section Eight, closing discussion of open problems on printed page Fifteen, specifying dimension at least three.

## Definitions and assumptions

    Let $d\ge 3$ be an integer and let $(u_a)_{a=1}^d$ and $(v_b)_{b=1}^d$ be any two orthonormal bases of $\mathbb{C}^d$ with $|\langle u_a,v_b\rangle|^2=1/d$ for every $a,b$. Write $A=(P_a)_a$ and $B=(Q_b)_b$ for the corresponding rank-one projective measurements, with $P_a=u_a u_a^\dagger$ and $Q_b=v_b v_b^\dagger$. Use the Lüders instruments for both measurements.
    
    A density matrix $\rho$ is Hermitian and positive semidefinite with $\operatorname{Tr}(\rho)=1$. For the same input $\rho$ in both orders, label each outcome pair $(a,b)$ by its measurement. Mutual unbiasedness gives the two joint records
    
    $$
    p_{AB}^{\rho}(a,b)=\operatorname{Tr}(\rho P_a Q_b P_a)=\frac{\langle u_a,\rho u_a\rangle}{d},
    \qquad
    p_{BA}^{\rho}(a,b)=\operatorname{Tr}(\rho Q_b P_a Q_b)=\frac{\langle v_b,\rho v_b\rangle}{d}.
    $$

## Source attribution

Authors: Shengjun Wu

Location: Section Two, subsection D, paragraph before Remark One on printed page Six, conjecturing equality on the left of Equation Eight. Theorem Three, part A, states the bound on printed page Five. Section Eight, closing discussion of open problems on printed page Fifteen, specifying dimension at least three.

Wu proved the lower bound using an eigenstate, gave a strict upper bound, and established equality in dimension two. He reported numerical agreement to eight digits for Fourier pairs in dimensions three, four, and five. The proof of the benchmark bounds appears in Appendix A on printed page Sixteen.

Previous manuscript commit: `1af1a96b9109b8d1c8974473f940bf8c471c3666`

## 中文题面

对结果对上的联合分布 $p$，令 $H(p)=-\sum_{a,b}p(a,b)\log_2 p(a,b)$ 为以比特计的香农熵，约定 $0\log_2 0=0$。Jensen–Shannon 顺序评分为

$$
J(A,B)=\max_{\rho}\left[
H\!\left(\frac{p_{AB}^{\rho}+p_{BA}^{\rho}}{2}\right)
-\frac{H(p_{AB}^{\rho})+H(p_{BA}^{\rho})}{2}
\right],
$$

其中最大值在 $\mathbb{C}^d$ 上的所有密度矩阵中取。对 $0\le x\le 1$，定义 $h(x)=-x\log_2 x-(1-x)\log_2(1-x)$ 和 $\varphi(x)=h\!\left(\frac{1+x}{2}\right)-\frac{h(x)}{2}$。对于每个整数 $d\ge 3$ 和上述每一对互无偏基，是否都有

$$
J(A,B)=\varphi(1/d)?
$$

## 中文来源说明

Shengjun Wu，《Measurement-order dependence bounds uncertainty, contextuality, steering, and Bell nonlocality》，二〇二六年 arXiv 预印本第一版。第二节 D 小节，印刷第六页，评注一前一段明确猜想式八的左端取等。印刷第五页定理三的第一部分给出该下界。第八节，印刷第十五页，结语中的开放问题段明确限定维数至少为三。
