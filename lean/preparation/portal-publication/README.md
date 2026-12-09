# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Marinescu–Niculescu Problem 3 on the Hornich–Hlawka inequality in variable-exponent Lebesgue spaces

## Original statement

    Is every variable-exponent Lebesgue space $L^{p(\cdot)}(0,1)$ with measurable $p\colon(0,1)\to[1,2]$ a Hornich–Hlawka space for its Luxemburg norm? That is, for every such $p$ and all $f,g,h\in L^{p(\cdot)}(0,1)$, does the following inequality hold?
    
    $$
    \|f+g\|_{p(\cdot)}+\|g+h\|_{p(\cdot)}+\|h+f\|_{p(\cdot)}
    \le \|f\|_{p(\cdot)}+\|g\|_{p(\cdot)}+\|h\|_{p(\cdot)}+\|f+g+h\|_{p(\cdot)}.
    $$

## Source or original work

    Dan-Ștefan Marinescu and Constantin P. Niculescu, A survey of the Hornich-Hlawka inequality, arXiv:2407.03278v1 (3 July 2024). §3, Problem 3 and its introductory paragraph, printed and PDF p. 5. See §2, (2.2), p. 3 for the inequality.

## Definitions and assumptions

    Use Lebesgue measure on $(0,1)$ and real-valued measurable functions modulo equality almost everywhere. The exponent satisfies $1\le p(t)\le 2$ on $(0,1)$. Membership means $\rho_{p(\cdot)}(f/\lambda)<\infty$ for some $\lambda>0$, equivalently $\rho_{p(\cdot)}(f/\lambda)\le1$ at some positive scale. The modular and Luxemburg norm are given by
    
    $$
    \rho_{p(\cdot)}(f)=\int_0^1 |f(t)|^{p(t)}\,dt,\qquad
    \|f\|_{p(\cdot)}=\inf\{\lambda>0:\rho_{p(\cdot)}(f/\lambda)\le 1\}.
    $$
    
    Lean uses measurable representatives on $\mathbb R$ and restricts the exponent bounds and the integral to $(0,1)$. Measurable representatives on the interval extend by constants outside it, and the norm depends only on the almost-everywhere class on the interval.
