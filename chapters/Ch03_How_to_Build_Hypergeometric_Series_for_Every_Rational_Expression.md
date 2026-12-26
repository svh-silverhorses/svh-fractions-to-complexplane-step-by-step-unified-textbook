# Chapter 3 — How to Build Hypergeometric Series for Every Rational Expression

> **Chapter Scope:** A complete, step-by-step algebraic, analytic, and geometric manual showing how **every single-variable rational expression** $R(x) = P(x)/Q(x)$ expands via exact hypergeometric building blocks across both disks of the extended complex plane $\Phi = \mathbb{C} \cup \lbrace\infty\rbrace$ — proving the **Theorem 3.1 single-term dichotomy** for degree-1 Möbius maps (single $`{}_1F_0`$ iff $a = 0$ unshifted or $b = 0$ $x$-shifted, including Newsvendor $\phi(x)$ and Bose–Einstein/Planck $\mu(t)$, versus canonical split $`g(0) + g'(0)x\cdot {}_1F_0`$ whenever $a, b \neq 0$), finite partial-fraction linear combinations of $`{}_1F_0`$ / $`{}_2F_1`$ pole blocks for arbitrary multi-pole higher-degree maps on $`\lvert x \rvert \lt \min_j \lvert p_j \rvert`$, and exact single-$`{}_{d+1}F_d`$ collapse strictly in the repeated single-pole case $P(u)/(1 - u)^m$ with $\deg P \lt m$, $P(0) \neq 0$, and $`\alpha_j \notin \mathbb{Z}_{\le 0}`$; how the **$H$-Harmonic Argand Clock** (`H = 1..360` and all 72 primes $p \le 360$) acts as a lacunary hypergeometric filter; and how reversing the lens — letting a rational function act on the **index $n$** — builds Euler's $e^x$, logarithms, Planck thermal sums, and the transcendental SVH rank-3 Beal analytic factor $`{}_3F_2\left(\tfrac{2}{3}, \tfrac{11}{12}, \tfrac{17}{12};\thinspace 1, 1;\thinspace t\right)`$.

> **Series:** SVH ✧ Silver Horses — ⚜ The Philosophers  
> **Author:** Jonathan Pyles (Independent Researcher, SVH — Silver Horses)  
> **Edition:** GitHub Chapter 3 — Rational-to-Hypergeometric Construction Manual (December 2026)  
> **New to Hypergeometric Series?** Start with our plain-English [**Chapter 3 High-School Step-by-Step Companion Guide**](../study_guides/Ch03_High_School_Companion_Hypergeometric_Series_Step_by_Step.md) — explaining rising factorials, semicolons, empty-slot dashes (`−`), every algebra step, and every figure at an Algebra 2 / AP Calculus level.  
> **Quick Navigation:** [Repository Home](../README.md) &nbsp;|&nbsp; [High-School Companion Guide](../study_guides/Ch03_High_School_Companion_Hypergeometric_Series_Step_by_Step.md) &nbsp;|&nbsp; [Chapter 1 — Fractions to Argand Clocks](Ch01_Fractions_Direct_Proportionality_and_Argand_Circle.md) &nbsp;|&nbsp; [Chapter 2 — 11 Classifications & 4,444-Clock Atlas](Ch02_Rational_Classifications_and_4444_Clock_Atlas.md) &nbsp;|&nbsp; [3D Real-Time Harmonic Studio Guidebook](../Visual%20Animation%20and%203D%20Calibration%20of%20Argand%20Clocks%20in%20real%20time%20for%20all%20rational%20expressions%20with%20single%20variable/GUIDE_3D_Argand_Clock_Harmonics_360.md) &nbsp;|&nbsp; [Pattern Analysis Study Guide](../study_guides/Pattern_Analysis_and_Maximum_Clocks_Study_Guide.md)  
> **Reproducible Figure & Math Verifier:** [`scripts/generate_ch03_figures.rb`](../scripts/generate_ch03_figures.rb)  
> **Originality & IP Status:** 17 U.S.C. § 102(b) Cleared — 100% original SVH prose, worked proofs across all 11 textbook classifications, reproducible SVG figures (`fig_24`–`fig_28`), and unified harmonic-hypergeometric exposition; primary historical sources credited in Section 3.8.

---

## Chapter Overview

In **Chapter 1** and **Chapter 2**, you learned how to take any degree-1-reducible single-variable rational fraction $R(x) = P(x)/Q(x)$, cancel removable holes $(x - r)$, split into mixed form $g(x) = A + \frac{K}{x - p}$, draw exact tangent lines $T_{x_0}(x)$, and calibrate its dual-scale Argand clock on the extended complex plane $\Phi = \mathbb{C} \cup \lbrace\infty\rbrace$ (where every complex number is viewed geometrically as a **fractal vector or endpoint of a rotation vector anchored at the origin**). In our interactive 3D studio ([`SVH_3D_Argand_Clock_Harmonics_360.html`](../Visual%20Animation%20and%203D%20Calibration%20of%20Argand%20Clocks%20in%20real%20time%20for%20all%20rational%20expressions%20with%20single%20variable/SVH_3D_Argand_Clock_Harmonics_360.html)), you also saw Mode 4 expand every live degree-1 Möbius expression into its hypergeometric form alongside the transcendental SVH rank-3 factor ${}_3F_2$.

Now we open the hood completely and answer one crisp question: **how do you construct an exact hypergeometric series for EVERY rational expression — without guessing, without skipping edge cases, and with total honesty about when a single hypergeometric series suffices versus when a rational function requires a finite linear combination of hypergeometric building blocks?**

### Quick Reading Key

| Symbol | Spoken Name | Plain-English Meaning |
| :--- | :--- | :--- |
| $(a)_n$ | "Pochhammer symbol / rising factorial" | $(a)_0 = 1$ and $(a)_n = a(a + 1)\cdots(a + n - 1)$ for positive integers $n$ |
| $`{}_pF_q(a_1, \dots, a_p;\thinspace b_1, \dots, b_q;\thinspace z)`$ | "generalized hypergeometric series" | Power series $\sum c_n z^n$ whose consecutive term ratio $`c_{n+1}/c_n`$ is a rational function of $n$ |
| ${}_1F_0(m;\thinspace -;\thinspace u)$ | "binomial / pole hypergeometric series" | Exact expansion of $(1 - u)^{-m} = \sum \frac{(m)_n}{n!} u^n$ inside $\lvert u \rvert \lt 1$ |
| ${}_2F_1(a, b;\thinspace c;\thinspace z)$ | "Gauss hypergeometric series" | Two upper parameters, one lower parameter; absorbs single-pole polynomials, logs, and $\arctan$ |
| ${}_0F_0(-;\thinspace -;\thinspace x)$ | "exponential hypergeometric series" | Zero upper and zero lower parameters: $\sum \frac{x^n}{n!} = e^x$ |
| $G(t) = {}_3F_2\left(\tfrac{2}{3}, \tfrac{11}{12}, \tfrac{17}{12};\thinspace 1, 1;\thinspace t\right)$ | "SVH rank-3 analytic factor" | Generalized hypergeometric series studied in *Perplexity Side Quests II & III* |
| $L_F^{(H)}(t),\thinspace S_F^{(H)}(t)$ | "H-harmonic Lobe and Seam averages" | Roots-of-unity Argand clock averages selecting exponents $n \equiv H \pmod{2H}$ |

> **How to Read the Semicolons and Dashes (`−`):** Inside ${}_pF_q(\text{Slot 1};\thinspace \text{Slot 2};\thinspace \text{Slot 3})$, the two semicolons separate the **$p$ upper parameters**, the **$q$ lower parameters**, and the **variable**, while a dash (`−`) simply means an **empty slot** (zero parameters in that box). For a plain-English Algebra 2 / Calculus walkthrough of every step in this chapter, open the [**Chapter 3 High-School Step-by-Step Companion Guide**](../study_guides/Ch03_High_School_Companion_Hypergeometric_Series_Step_by_Step.md).

---

## 3.1 What Makes a Series Hypergeometric? (The Term-Ratio Law & Pochhammer Symbols)

A power series $F(z) = \sum_{n=0}^{\infty} c_n z^n$ ($c_0 \neq 0$) is **hypergeometric** if and only if the ratio of consecutive coefficients is a **rational function of the index $n$**:

$$
\frac{c_{n+1}}{c_n} = \frac{(n + a_1)(n + a_2)\cdots(n + a_p)}{(n + b_1)(n + b_2)\cdots(n + b_q)(n + 1)} \cdot \alpha.
$$

Look closely at that single equation. In a familiar **geometric series** $1 + z + z^2 + z^3 + \dots$, the term ratio $c_{n+1}/c_n = 1$ is constant. Upgrading that constant to a **rational fraction in $n$** immediately produces the entire classical NIST DLMF 16.2 family of **generalized hypergeometric functions**:

$$
{}_pF_q\left(a_1, \dots, a_p;\thinspace b_1, \dots, b_q;\thinspace z\right) = \sum_{n=0}^{\infty} \frac{(a_1)_n (a_2)_n \cdots (a_p)_n}{(b_1)_n (b_2)_n \cdots (b_q)_n} \cdot \frac{z^n}{n!},
$$

where no lower parameter $b_j$ is a nonpositive integer ($0, -1, -2, \dots$), and the **Pochhammer rising factorial** $(a)_n$ is defined by:

$$
(a)_0 = 1, \qquad (a)_n = a(a + 1)(a + 2)\cdots(a + n - 1) = \frac{\Gamma(a + n)}{\Gamma(a)} \qquad (n \ge 1).
$$

### Four Elementary Pochhammer Identities That Unlock Every Rational Function

Before touching a single rational expression, master these four arithmetic facts about $(a)_n$:

| Pochhammer Pattern | Exact Formula | What It Builds in a Power Series |
| :--- | :--- | :--- |
| $(1)_n = n!$ | Cancels $n!$ in the denominator completely | Pure geometric pole $\frac{1}{1 - u} = {}_1F_0(1;\thinspace -;\thinspace u)$ |
| $\frac{(m)_n}{n!} = \binom{n + m - 1}{n}$ | Positive integer $m \ge 1$ | Repeated pole of order $m$: $\frac{1}{(1 - u)^m} = {}_1F_0(m;\thinspace -;\thinspace u) = {}_2F_1(m, 1;\thinspace 1;\thinspace u)$ |
| $\frac{(c + 1)_n}{(c)_n} = 1 + \frac{n}{c}$ | Consecutive shifted pair (upper = lower + 1) | Injects linear factor $(1 + n/c)$ into $c_n$, lifting $\frac{1}{1 - u}$ to $\frac{1 + \gamma u}{(1 - u)^2}$ |
| $(-N)_n = 0$ for all $n \gt N$ | Negative integer upper parameter $-N$ | Exact **terminating polynomial** of degree $N$ (finite sum) |

Notice the third row: **$(c + 1)_n / (c)_n = (c + n)/c = 1 + n/c$**. Intermediate factors cancel identically from $(c + 1)(c + 2)\cdots(c + n)$ divided by $c(c + 1)\cdots(c + n - 1)$, leaving only the final numerator factor $(c + n)$ over the first denominator factor $c$. That single elementary cancellation drives both our single-term multi-pole rational theorem (Section 3.4) and the exact beta-weighted thermal representation of SVH ${}_3F_2$ (Section 3.6).

---

## 3.2 The Universal 6-Step Recipe for Every Degree-1 Rational Expression (All 4,444 Clocks)

Start with any single-variable rational expression from Chapters 1 and 2 that reduces to degree 1 after canceling a removable hole $(x - r)$:

$$
R(x) = \frac{(x - r)(ax + b)}{(x - r)(cx + d)} \enspace\Longrightarrow\enspace g(x) = \frac{ax + b}{cx + d} = A + \frac{K}{x - p},
$$

with $c \gt 0$, $ad - bc \neq 0$, $d \neq 0$, asymptote $A = a/c$, vertical pole $p = -d/c \neq 0$, and residue $K = (bc - ad)/c^2$. Follow these **six exact steps** to build BOTH of its hypergeometric series (inner and outer) on $\Phi$:

### Step 1 — Factor Out the Pole $-p$ to Expose $(1 - x/p)$

Rewrite the denominator $(x - p)$ by pulling out $-p$:

$$
\frac{K}{x - p} = -\frac{K}{p}\cdot \frac{1}{1 - x/p}.
$$

Because $\frac{1}{1 - u} = \sum_{n=0}^{\infty} u^n = {}_1F_0(1;\thinspace -;\thinspace u)$ whenever $\lvert u \rvert \lt 1$, setting $u = x/p$ immediately gives the **Asymptote-Anchored Hypergeometric Form**:

$$
g(x) = A - \frac{K}{p} \cdot {}_1F_0\left(1;\thinspace -;\thinspace \frac{x}{p}\right) = A - \frac{K}{p} \cdot {}_2F_1\left(1, 1;\thinspace 1;\thinspace \frac{x}{p}\right) \qquad (\lvert x \rvert \lt \lvert p \rvert).
$$

### Step 2 — Anchor Directly to the Origin Tangent Line $T_0(x) = g(0) + g'(0)x$

Pull out the $n = 0$ term $g(0) = A - \frac{K}{p} = \frac{b}{d}$ and factor out $x$ from the remaining sum:

$$
g(x) - g(0) = \frac{K}{x - p} + \frac{K}{p} = \frac{Kx}{p(x - p)} = -\frac{K}{p^2} \cdot \frac{x}{1 - x/p} = g'(0)\thinspace x \cdot {}_1F_0\left(1;\thinspace -;\thinspace \frac{x}{p}\right).
$$

This yields the **Calculus-Anchored Hypergeometric Form** displayed live in Mode 4 of our 3D Studio:

$$
g(x) = g(0) + g'(0)\thinspace x \cdot {}_1F_0\left(1;\thinspace -;\thinspace \frac{x}{p}\right) = g(0) + \sum_{n=1}^{\infty} \frac{g'(0)}{p^{n-1}} x^n \qquad (\lvert x \rvert \lt \lvert p \rvert).
$$

Look at the first two terms ($N = 1$ truncation): $g(0) + g'(0)x = T_0(x)$ is literally the **exact origin tangent line** from Chapter 1, the $N = 2$ truncation adds the exact curvature $\frac{1}{2}g''(0)x^2 = \frac{g'(0)}{p}x^2$, and every higher term simply multiplies the previous term by the constant pole-reciprocal ratio $x/p$.

### Step 3 — Check the Single-Term vs. Split-Constant Dichotomy (Honest Structural Theorem)

Can an improper degree-1 fraction ($a \neq 0$, $b \neq 0$) be compressed into a single unshifted hypergeometric series $c_0 \cdot {}_pF_q(\dots; u)$ without an additive constant outside? The answer is an exact, instructive **no**:

> **Theorem 3.1 (Single-Term Hypergeometric Dichotomy for Möbius Maps):** Let $g(x) = \frac{ax + b}{cx + d}$ with $d \neq 0$ and $ad - bc \neq 0$.
> 1. $g(x)$ equals a **single unshifted hypergeometric series** $g(0) \cdot {}_1F_0(1;\thinspace -;\thinspace x/p)$ **if and only if $a = 0$** (the proper zero-asymptote reciprocals of **Class 08**, `Vol_08`).
> 2. $g(x)$ equals a **single $x$-shifted hypergeometric series** $g'(0)\thinspace x \cdot {}_1F_0(1;\thinspace -;\thinspace x/p)$ **if and only if $b = 0$** (zero-origin clocks such as canonical Newsvendor $\phi(x) = \frac{x}{x + 1}$ in **Class 02** and the Bose–Einstein / Planck occupancy $`\mu(t) = \frac{t}{1 - t} = t \cdot {}_1F_0(1;\thinspace -;\thinspace t)`$ ).
> 3. Whenever **both $a \neq 0$ and $b \neq 0$**, the ratio $c_{n+1}/c_n$ equals $1/p$ for all $n \ge 1$ yet equals $(ad - bc)/(bd) \neq 1/p$ at $n = 0$. Because no non-constant rational function of $n$ can equal $1/p$ at infinitely many integers $n \ge 1$ while taking a different value at $n = 0$, $g(x)$ splits canonically into **constant + one hypergeometric series**: $g(0) + g'(0)\thinspace x \cdot {}_1F_0(1;\thinspace -;\thinspace x/p)$.

### Step 4 — Lock the Convergence Disk to the Unrolling Circle $\lvert z \rvert = \lvert p \rvert$ on $\Phi$

Every single-variable rational clock in Chapters 1 and 2 has a special origin-centered circle $\lvert z \rvert = \lvert p \rvert$ that touches the vertical pole $z = p$ and unrolls into the exact vertical line $\mathrm{Re}(w) = A - \frac{K}{2p}$. That exact same circle is the **exact convergence boundary** of the inner hypergeometric series:
- Strictly **inside** the unrolling circle ($\lvert z \rvert \lt \lvert p \rvert$), the origin-centered series $g(0) + g'(0)z \cdot {}_1F_0(1;\thinspace -;\thinspace z/p)$ converges absolutely and geometrically.
- Strictly **on** the unrolling circle ($\lvert z \rvert = \lvert p \rvert$), the series meets the pole singularity at $z = p$ and diverges everywhere along the boundary edge.

### Step 5 — Build the Twin Outer Hypergeometric Series Around $\infty \in \Phi$ ($\lvert z \rvert \gt \lvert p \rvert$)

What happens outside the unrolling circle, where $\lvert z \rvert \gt \lvert p \rvert$ (for example at the removable hole $r = 3$ of `CLK-0001`, which sits outside $\lvert z \rvert = 2$)? Factor $z$ out of $(z - p)$ instead of $-p$:

$$
g(z) = A + \frac{K}{z - p} = A + \frac{K}{z} \cdot \frac{1}{1 - p/z} = A + \frac{K}{z} \cdot {}_1F_0\left(1;\thinspace -;\thinspace \frac{p}{z}\right) \qquad (\lvert z \rvert \gt \lvert p \rvert).
$$

Now the argument is $p/z$ with $\lvert p/z \rvert \lt 1$. As $z \to \infty$, every power $(p/z)^n$ vanishes and the series settles smoothly onto the horizontal asymptote $A$. Together, the **inner origin ${}_1F_0(1; -; z/p)$** and the **outer infinity ${}_1F_0(1; -; p/z)$** tile the entire extended complex plane $\Phi$ on both sides of the unrolling wall $\lvert z \rvert = \lvert p \rvert$ (Figure 3.1).

### Step 6 — Check the Removable Hole Limit Across the Appropriate Disk

Because canceling $(x - r)$ removes the $0/0$ puncture before forming $g(x)$, the limit $\lim_{x \to r} R(x) = g(r)$ is evaluated automatically by whichever twin disk contains $r$:
- If $\lvert r \rvert \lt \lvert p \rvert$: plug $x = r$ directly into the inner ${}_1F_0(1;\thinspace -;\thinspace r/p)$ series.
- If $\lvert r \rvert \gt \lvert p \rvert$: plug $x = r$ directly into the outer $`{}_1F_0(1;\thinspace -;\thinspace p/r)`$ series (for `CLK-0001`, $r = 3 \gt 2$, so $`1 + \frac{1}{3}\sum_{n=0}^{\infty} (-2/3)^n = 1 + \frac{1/3}{5/3} = \frac{6}{5}`$ exactly).

![Figure 3.1 — Partial sums of CLK-0001 converging inside |x| < 2 alongside Twin Hypergeometric Disk Duality on extended plane Phi](../figures/fig_24_rational_to_hypergeometric_pipeline.svg)

> **Figure 3.1 (Inner Convergence & Twin Disk Duality on $\Phi$):** Left — truncating `CLK-0001` $g(x) = \frac{3}{2} - \frac{1}{4}x \cdot {}_1F_0\left(1;\thinspace -;\thinspace -\frac{x}{2}\right)$ at $N = 1$ gives the exact origin tangent $T_0(x)$, while $N = 2, 4, 8$ lock rapidly onto $g(x)$ across $\lvert x \rvert \lt 2$; Right — the inner disk $\lvert z \rvert \lt 2$ and outer infinity region $\lvert z \rvert \gt 2$ meet seamlessly along the crimson unrolling circle $\lvert z \rvert = 2$ ($\mapsto \mathrm{Re}(w) = 5/4$).

---

## 3.3 Worked Flagships & All 11 Textbook Classifications (`C01`–`C11`) in Hypergeometric Form

Apply the 6-Step Recipe across our flagship rational expressions and every classification from Chapter 2 (`CLK-0001` through `CLK-4444`).

### Flagship Spotlight: Euler's $e^x = {}_0F_0$ vs. `CLK-2021` Padé $1 + x \cdot {}_1F_0(1;\thinspace -;\thinspace x/2)$

In Chapter 2 Section 2.7 (`Vol_06`), `CLK-2021` reduces to the `[1/1]` Padé approximant $g(x) = \frac{2 + x}{2 - x} = -1 - \frac{4}{x - 2}$ ($g(0) = 1$, $g'(0) = 1$, pole $p = 2$). Applying Step 2 gives:

$$
\frac{2 + x}{2 - x} = 1 + x \cdot {}_1F_0\left(1;\thinspace -;\thinspace \frac{x}{2}\right) = 1 + x + \frac{x^2}{2} + \frac{x^3}{4} + \frac{x^4}{8} + \frac{x^5}{16} + \cdots \qquad (\lvert x \rvert \lt 2).
$$

Place that side by side with Euler's exponential series $`e^x = {}_0F_0(-;\thinspace -;\thinspace x) = \sum_{n=0}^{\infty} \frac{x^n}{n!}`$:

$$
e^x = {}_0F_0(-;\thinspace -;\thinspace x) = 1 + x + \frac{x^2}{2} + \frac{x^3}{6} + \frac{x^4}{24} + \frac{x^5}{120} + \cdots \qquad (\lvert x \rvert \lt \infty).
$$

Both series match **identically** at $x^0$, $x^1$, and $x^2/2$ — explaining at the coefficient level why both share $y(0) = 1$, tangent $y = 1 + x$, and curvature $y''(0) = 1$. Their first divergence opens at $x^3$, where $1/4 - 1/6 = 1/12$: `CLK-2021` keeps a constant term ratio $1/2$ (producing a finite pole at $x = 2$ and mapping the imaginary axis $z = it$ onto the unit Cayley Argand circle), whereas ${}_0F_0$ shrinks its ratio like $1/(n + 1) \to 0$ (pushing its convergence radius all the way to $\infty$). See Figure 3.2 (Left).

### Master 11-Class Hypergeometric Translation Table (`C01`–`C11`)

| Class | Sample Clock | Reduced Rational $g(x)$ | Exact Inner Hypergeometric Series ($\lvert x \rvert \lt \lvert p \rvert$) | Radius $\lvert p \rvert$ | Outer Series ($\lvert x \rvert \gt \lvert p \rvert$) |
| :---: | :---: | :--- | :--- | :---: | :--- |
| **C01** | `CLK-0001` | $1 + \frac{1}{x + 2}$ | $\frac{3}{2} - \frac{1}{4}x \cdot {}_1F_0\left(1;\thinspace -;\thinspace -\frac{x}{2}\right)$ | 2 | $1 + \frac{1}{x} \cdot {}_1F_0\left(1;\thinspace -;\thinspace -\frac{2}{x}\right)$ |
| **C01** | `CLK-0002` | $1 + \frac{2}{x + 1}$ | $3 - 2x \cdot {}_1F_0(1;\thinspace -;\thinspace -x)$ | 1 | $1 + \frac{2}{x} \cdot {}_1F_0\left(1;\thinspace -;\thinspace -\frac{1}{x}\right)$ |
| **C02** | `CLK-0405` | $\frac{x}{x + 1} = 1 - \frac{1}{x + 1}$ | $x \cdot {}_1F_0(1;\thinspace -;\thinspace -x)$ (single shifted term) | 1 | $1 - \frac{1}{x} \cdot {}_1F_0\left(1;\thinspace -;\thinspace -\frac{1}{x}\right)$ |
| **C03** | `CLK-0809` | $2 + \frac{1}{x + 1}$ | $3 - x \cdot {}_1F_0(1;\thinspace -;\thinspace -x)$ | 1 | $2 + \frac{1}{x} \cdot {}_1F_0\left(1;\thinspace -;\thinspace -\frac{1}{x}\right)$ |
| **C04** | `CLK-1233` | $2 - \frac{3}{x + 1}$ | $-1 + 3x \cdot {}_1F_0(1;\thinspace -;\thinspace -x)$ | 1 | $2 - \frac{3}{x} \cdot {}_1F_0\left(1;\thinspace -;\thinspace -\frac{1}{x}\right)$ |
| **C05** | `CLK-1751` | $1 - \frac{1}{x - 2}$ | $\frac{3}{2} + \frac{1}{4}x \cdot {}_1F_0\left(1;\thinspace -;\thinspace \frac{x}{2}\right)$ (all positive) | 2 | $1 - \frac{1}{x} \cdot {}_1F_0\left(1;\thinspace -;\thinspace \frac{2}{x}\right)$ |
| **C06** | `CLK-2021` | $\frac{2 + x}{2 - x}$ | $1 + x \cdot {}_1F_0\left(1;\thinspace -;\thinspace \frac{x}{2}\right)$ (Padé $e^x$) | 2 | $-1 - \frac{4}{x} \cdot {}_1F_0\left(1;\thinspace -;\thinspace \frac{2}{x}\right)$ |
| **C07** | `CLK-2425` | $\frac{1}{2} + \frac{1}{2(2x + 1)}$ | $1 - x \cdot {}_1F_0(1;\thinspace -;\thinspace -2x)$ (compressed disk) | 1/2 | $\frac{1}{2} + \frac{1}{4x} \cdot {}_1F_0\left(1;\thinspace -;\thinspace -\frac{1}{2x}\right)$ |
| **C08** | `CLK-2829` | $\frac{1}{x + 1}$ | ${}_1F_0(1;\thinspace -;\thinspace -x)$ (pure single term) | 1 | $\frac{1}{x} \cdot {}_1F_0\left(1;\thinspace -;\thinspace -\frac{1}{x}\right)$ |
| **C09** | `CLK-3233` | $-1 - \frac{4}{x + 1}$ | $-5 + 4x \cdot {}_1F_0(1;\thinspace -;\thinspace -x)$ | 1 | $-1 - \frac{4}{x} \cdot {}_1F_0\left(1;\thinspace -;\thinspace -\frac{1}{x}\right)$ |
| **C10** | `CLK-3637` | $3 - \frac{2}{x + 1}$ | $1 + 2x \cdot {}_1F_0(1;\thinspace -;\thinspace -x)$ (Silver cobweb) | 1 | $3 - \frac{2}{x} \cdot {}_1F_0\left(1;\thinspace -;\thinspace -\frac{1}{x}\right)$ |
| **C11** | `CLK-4041` | $\frac{1}{2} + \frac{3}{2(2x - 1)}$ | $-1 - 3x \cdot {}_1F_0(1;\thinspace -;\thinspace 2x)$ (Period-2 mirror) | 1/2 | $\frac{1}{2} + \frac{3}{4x} \cdot {}_1F_0\left(1;\thinspace -;\thinspace \frac{1}{2x}\right)$ |

Look at **Class 07** (`CLK-2425`, $c = 2$) and **Class 11** (`CLK-4041`, $c = 2$): raising the denominator leading coefficient $c$ pulls the fractional pole $p = -d/c$ inward toward the origin ($\lvert p \rvert = 1/2$), tightening the convergence disk by $1/c$ and magnifying successive coefficients by factors of $c^n$ — directly matching the $c^2$ derivative gain documented in Chapter 2 Section 2.8.

---

## 3.4 Every Higher-Degree Rational Expression $P(x)/Q(x)$: The Complete Universal Algorithm

Now lift the degree-1 restriction completely and allow **ANY** single-variable rational expression $R(x) = P(x)/Q(x) \in \mathbb{C}(x)$ of arbitrary degree — multiple distinct poles, repeated high-order poles, and complex conjugate poles.

### The Universal Four-Stage Rational-to-Hypergeometric Algorithm

1. **Stage 1 — Cancel Common Factors & Divide Out the Polynomial Part:** Cancel $\gcd(P, Q)$ (marking removable holes) and run Euclidean polynomial division to write $R(x) = \Pi(x) + \frac{N(x)}{Q(x)}$ with $\deg N \lt \deg Q$. Every polynomial $\Pi(x) = \sum_{j=0}^{D} a_j x^j$ is already a finite sum (and any binomial polynomial $(1 - x)^D = {}_1F_0(-D;\thinspace -;\thinspace x)$ terminates automatically at $n = D$).
2. **Stage 2 — Partial Fraction Decomposition Over $\mathbb{C}$:** Factor the denominator completely over $\mathbb{C}$ into $Q(x) = c_0 x^{m_0} \prod_{j=1}^{s} (x - p_j)^{m_j}$ ($p_j \neq 0$ distinct) to split the proper part uniquely into pure pole powers:

$$
R(x) = \Pi(x) + \sum_{k=1}^{m_0} \frac{C_k}{x^k} + \sum_{j=1}^{s} \sum_{k=1}^{m_j} \frac{K_{j,k}}{(x - p_j)^k}.
$$

3. **Stage 3 — Lift Every Multiplicity $k$ Pole Into an Exact ${}_1F_0$ / ${}_2F_1$ Block:** For each nonzero pole $p_j \neq 0$ and multiplicity $k \ge 1$, factor out $(-p_j)^k$ and apply the generalized binomial expansion:

$$
\frac{K_{j,k}}{(x - p_j)^k} = \frac{K_{j,k}}{(-p_j)^k} \cdot \frac{1}{(1 - x/p_j)^k} = \frac{K_{j,k}}{(-p_j)^k} \cdot {}_1F_0\left(k;\thinspace -;\thinspace \frac{x}{p_j}\right) = \frac{K_{j,k}}{(-p_j)^k} \cdot {}_2F_1\left(k, 1;\thinspace 1;\thinspace \frac{x}{p_j}\right),
$$

converging on $\lvert x \rvert \lt \lvert p_j \rvert$ with exact coefficient $`\binom{n + k - 1}{n} p_j^{-n} = \frac{(k)_n}{n!} p_j^{-n}`$. Summing across all nonzero poles gives a closed-form finite linear combination of hypergeometric series valid inside the **nearest-pole disk** $`\lvert x \rvert \lt R_{\text{conv}} = \min_j \lvert p_j \rvert`$.
4. **Stage 4 — Single-Pole Collapse Theorem (When One Single $`{}_{d+1}F_d`$ Captures Everything):** Whenever all poles coincide at a single point $p \neq 0$, so $R(u) = \frac{P(u)}{(1 - u)^m}$ with $u = x/p$, $\deg P \lt m$, and $P(0) \neq 0$, its power-series coefficients form a polynomial $Q(n)$ of degree $d \le m - 1$ in the index $n$. Factoring $`Q(n) = Q(0) \prod_{j=1}^{d} \left(1 + \frac{n}{\alpha_j}\right)`$ (with $`\alpha_j \notin \mathbb{Z}_{\le 0}`$) collapses the entire rational expression into **ONE SINGLE generalized hypergeometric function**:

$$
\frac{P(u)}{(1 - u)^m} = \sum_{n=0}^{\infty} Q(n)\thinspace u^n = Q(0) \cdot {}_{d+1}F_d\left(1,\enspace \alpha_1 + 1, \dots, \alpha_d + 1;\thinspace \alpha_1, \dots, \alpha_d;\thinspace u\right) \qquad (\lvert u \rvert \lt 1).
$$

### Four Worked Higher-Degree Examples (Verified to $\lt 10^{-10}$)

#### Example 3.4A — Single-Term ${}_2F_1$ Double-Pole Collapse (Figure 3.2, Right)
Take $S(x) = \frac{1 + x}{(1 - x)^2}$. Expanding gives $S(x) = \frac{1}{1 - x} + \frac{2x}{(1 - x)^2} = \sum_{n=0}^{\infty} (2n + 1) x^n$, so $Q(n) = 1 + 2n = 1 + \frac{n}{1/2}$ ($\alpha_1 = 1/2$, $Q(0) = 1$). Stage 4 collapses $S(x)$ directly into one Gauss hypergeometric series:

$$
\frac{1 + x}{(1 - x)^2} = {}_2F_1\left(1,\enspace \frac{3}{2};\thinspace \frac{1}{2};\thinspace x\right) = 1 + 3x + 5x^2 + 7x^3 + 9x^4 + \cdots \qquad (\lvert x \rvert \lt 1).
$$

More generally, every linear-numerator double pole with $\gamma \neq -1$ obeys $\frac{1 + \gamma u}{(1 - u)^2} = {}_2F_1\left(1,\enspace \frac{\gamma + 2}{\gamma + 1};\thinspace \frac{1}{\gamma + 1};\thinspace u\right)$.

![Figure 3.2 — Euler 0F0 vs Pade 1F0 on the left and Single-Term 2F1 Double-Pole Collapse on the right](../figures/fig_25_euler_pade_vs_0F0_and_double_pole_2F1.svg)

> **Figure 3.2 (Comparing Index Ratios & Parameter Shifts):** Left — Euler's $e^x = {}_0F_0$ vs. `CLK-2021` Padé $1 + x \cdot {}_1F_0(1;\thinspace -;\thinspace x/2)$; Right — raising one upper parameter by $+1$ above its matching lower partner ($\tfrac{3}{2}$ over $\tfrac{1}{2}$) transforms the simple pole $\frac{1}{1 - x}$ directly into the odd-integer double-pole series $\frac{1 + x}{(1 - x)^2}$.

#### Example 3.4B — Awakening the Second Pole: Perturbed Degree-2 Rational Map (Figure 3.3, Left)
Take `CLK-0001` from Chapter 1 and add perturbation $\varepsilon = 1$ to break $(x - 3)$ cancellation:

$$
R_1(x) = \frac{x^2 - 9 + 1}{x^2 - x - 6} = \frac{x^2 - 8}{(x + 2)(x - 3)}.
$$

Stage 1 (division) pulls out asymptote $1$, leaving $\frac{x - 2}{(x + 2)(x - 3)}$. Stage 2 (Heaviside cover-up at $x = -2$ and $x = 3$) gives residues $4/5$ and $1/5$. Stage 3 lifts both poles simultaneously:

$$
R_1(x) = 1 + \frac{4/5}{x + 2} + \frac{1/5}{x - 3} = 1 + \frac{2}{5}\thinspace{}_1F_0\left(1;\thinspace -;\thinspace -\frac{x}{2}\right) - \frac{1}{15}\thinspace{}_1F_0\left(1;\thinspace -;\thinspace \frac{x}{3}\right) \qquad (\lvert x \rvert \lt \min(2, 3) = 2).
$$

As $\varepsilon \to 0$, the second residue $\varepsilon / 5$ vanishes smoothly and the two-pole interference collapses back onto `CLK-0001`.

#### Example 3.4C — Complex Conjugate Poles on $\Phi$ & Integration Into Genuine ${}_2F_1$ (Figure 3.3, Right)
Take the real-smooth rational function $L(x) = \frac{1}{1 + x^2}$. On the real line $L(x)$ has zero vertical walls, yet on $\Phi$ it carries two pure-imaginary poles at $p_{\pm} = \pm i$ of modulus $\lvert \pm i \rvert = 1$. Factoring $1 + x^2 = (1 - ix)(1 + ix)$ gives:

$$
\frac{1}{1 + x^2} = {}_1F_0(1;\thinspace -;\thinspace -x^2) = \frac{1}{2}\thinspace{}_1F_0(1;\thinspace -;\thinspace ix) + \frac{1}{2}\thinspace{}_1F_0(1;\thinspace -;\thinspace -ix) \qquad (\lvert x \rvert \lt 1).
$$

Now integrate term by term from $0$ to $x$. Integration divides each $n$-th term by $(2n + 1) = \frac{(3/2)_n}{(1/2)_n}$, **upgrading ${}_1F_0$ into a genuine transcendental Gauss hypergeometric function**:

$$
\arctan x = \int_0^x \frac{dt}{1 + t^2} = x \cdot {}_2F_1\left(\frac{1}{2}, 1;\thinspace \frac{3}{2};\thinspace -x^2\right) = x - \frac{x^3}{3} + \frac{x^5}{5} - \frac{x^7}{7} + \cdots \qquad (\lvert x \rvert \lt 1).
$$

Similarly, integrating any degree-1 rational pole term $\frac{1}{1 - t/p}$ divides each $n$-th term by $(n + 1) = \frac{(2)_n}{(1)_n}$, upgrading ${}_1F_0(1;\thinspace -;\thinspace x/p)$ into the exact logarithmic Gauss series:

$$
\int_0^x \frac{dt}{1 - t/p} = -p \ln\left(1 - \frac{x}{p}\right) = x \cdot {}_2F_1\left(1, 1;\thinspace 2;\thinspace \frac{x}{p}\right) \qquad (\lvert x \rvert \lt \lvert p \rvert).
$$

![Figure 3.3 — Multi-pole hypergeometric interference when perturbation awakens pole x = 3 and complex conjugate poles at ±i capping arctan(x)](../figures/fig_26_perturbed_degree2_two_pole_interference.svg)

> **Figure 3.3 (Two-Pole Interference & Invisible Complex Poles):** Left — setting $\varepsilon = 1$ shatters the removable hole $(3, 6/5)$ of `CLK-0001` into a second vertical pole wall, creating a two-block ${}_1F_0$ sum capped at $\lvert x \rvert \lt 2$; Right — the smooth bell $\frac{1}{1 + x^2}$ and its integral $\arctan x = x \cdot {}_2F_1\left(\tfrac{1}{2}, 1;\thinspace \tfrac{3}{2};\thinspace -x^2\right)$ still stop converging at $\lvert x \rvert = 1$ because of their complex poles $\pm i \in \Phi$.

---

## 3.5 The $H$-Harmonic Argand Clock Filter (`H = 1 .. 360` & Prime Harmonics) as a Hypergeometric Operator

Now connect our **3D Real-Time Argand Clock Harmonics Studio** (`H = 1..360`) and *Perplexity Side Quests III* directly to hypergeometric series. For any integer harmonic $H \in \lbrace1, 2, \dots, 360\rbrace$, put $\zeta_H = e^{i 2\pi / H}$ and $\eta_H = e^{i\pi / H}$, defining the $H$ Lobe directions $`L_H = \lbrace\zeta_H^j\rbrace_{j=0}^{H-1}`$ and $H$ Seam directions $`S_H = \lbrace\eta_H \zeta_H^j\rbrace_{j=0}^{H-1}`$.

For any convergent power series $F(t) = \sum_{n=0}^{\infty} b_n t^n$, take the Lobe average $L_F^{(H)}(t) = \frac{1}{H}\sum_{j=0}^{H-1} F(t \zeta_H^j)$ and the Seam average $S_F^{(H)}(t) = \frac{1}{H}\sum_{j=0}^{H-1} F(t \eta_H \zeta_H^j)$. By the classical **roots-of-unity orthogonality identity**:

$$
L_F^{(H)}(t) = \sum_{m=0}^{\infty} b_{Hm}\thinspace t^{Hm}, \qquad S_F^{(H)}(t) = \sum_{m=0}^{\infty} (-1)^m b_{Hm}\thinspace t^{Hm}.
$$

Both averages agree on $n = 0$ and all multiples of $2H$. Taking **half their difference** cancels every exponent except the odd multiples of $H$ ($n \equiv H \pmod{2H}$):

$$
\Delta_F^{(H)}(t) = \frac{L_F^{(H)}(t) - S_F^{(H)}(t)}{2} = b_H t^H + b_{3H} t^{3H} + b_{5H} t^{5H} + \cdots = \sum_{j=0}^{\infty} b_{(2j+1)H}\thinspace t^{(2j+1)H}.
$$

### Exact Hypergeometric Multisection Law (Applying the Clock Filter to Any Rational Function)

Applying $\Delta^{(H)}$ to any single-pole rational block $g(x) = A - \frac{K}{p} \cdot {}_1F_0(1;\thinspace -;\thinspace x/p)$ produces a closed-form **lacunary hypergeometric series** stepping by $2H$:

$$
\Delta_g^{(H)}(x) = -\frac{K}{p} \left(\frac{x}{p}\right)^H \frac{1}{1 - (x/p)^{2H}} = -\frac{K}{p}\left(\frac{x}{p}\right)^H {}_1F_0\left(1;\thinspace -;\thinspace \left(\frac{x}{p}\right)^{2H}\right).
$$

More generally, applying $\Delta^{(H)}$ to **any** generalized hypergeometric series ${}_pF_q(a_1, \dots, a_p;\thinspace b_1, \dots, b_q;\thinspace t)$ invokes Gauss's multiplication formula for Pochhammer symbols:

$$
(a)_{2Hj + H} = (a)_H \cdot (2H)^{2Hj} \prod_{r=0}^{2H - 1} \left(\frac{a + H + r}{2H}\right)_j.
$$

Thus the $H$-harmonic Argand clock transforms a rank $p$ hypergeometric series into a lacunary hypergeometric series of step $2H$ in the variable $w = (2H)^{2H(p - q - 1)} t^{2H}$ (where for balanced ${}_{q+1}F_q$ series, the scaling exponent $p - q - 1 = 0$ vanishes cleanly, leaving pure argument $t^{2H}$).

### Composite Divisors of 360 vs. All 72 Prime Harmonics ($p \le 360$)

- **Composite Harmonics (e.g., $H = 6 = 2 \times 3$, $H = 12$, $H = 360 = 2^3 \cdot 3^2 \cdot 5$):** Because $H$ factors into smaller divisors, the Lobe group $L_H$ contains proper nested sub-clocks (inside the 12:72 sixth-harmonic clock sit both the 3-fold Eisenstein triangle and the 2-fold antipodal axis).
- **Prime Harmonics ($H = p \in \lbrace2, 3, 5, 7, 11, \dots, 359\rbrace$):** Euler's totient hits its maximum $\varphi(p) = p - 1$, meaning every single nonzero fraction $1/p, 2/p, \dots, (p - 1)/p$ generates the **entire** $p$-fold harmonic clock with zero sub-harmonic aliasing. As shown in Figure 3.4, moving from $H = 6$ to the first non-divisor prime **$H = 7$** shifts surviving exponents from $6, 18, 30, \dots$ to $7, 21, 35, \dots$, yielding exact half-differences at $t = 1/2$ of `0.007812977` (Geometric) vs. `0.006286423` (SVH ${}_3F_2$).

![Figure 3.4 — H-Harmonic Argand Clock roots-of-unity sampling wheel and surviving stem spectrum comparing Geometric 1/(1-t) and SVH 3F2](../figures/fig_27_harmonic_clock_roots_of_unity_filter_360.svg)

> **Figure 3.4 (Clock Filter Spectrum — *Perplexity Side Quests III* Table 2 Generalized):** Left — the $H = 6$ sampling circle contrasting cyan Lobes $t \cdot L_6$ against gold Seams $t \cdot S_6$; Right — stem heights for $n = 0 \dots 18$ showing how the identical clock filter selects the exact same exponent slots ($n = 6, 18, \dots$) on both $1/(1 - t)$ ($b_6 = 1$) and SVH ${}_3F_2$ ($b_6 \approx 0.806988$), separating their half-differences (`0.015628816` vs. `0.012612225`).

---

## 3.6 The Reverse Bridge: From Rational Functions of the Index $m$ to Thermal Photons & SVH ${}_3F_2$

Everything in Sections 3.2–3.4 started with a **rational function of the variable $x$** and produced sums of $`{}_1F_0(k;\thinspace -;\thinspace x/p)`$ and $`{}_{d+1}F_d`$ series. Now flip the mirror and look at the **reverse direction** — the heart of *Perplexity Side Quests II & III*: **pick ANY rational function of the index $m = n + 1$ as the term ratio $r(m) = c_m / c_{m-1}$, factor its numerator and denominator over $\mathbb{C}$, and read off the resulting generalized hypergeometric series $`{}_pF_q`$ immediately.**

| Rational Index Ratio $r(m) = \frac{c_m}{c_{m-1}}$ | Factored Pochhammer Form | Resulting Hypergeometric Function | Closed Form / Physical & Arithmetic Meaning |
| :--- | :--- | :--- | :--- |
| $r(m) = 1$ | $\frac{m}{m}$ | ${}_1F_0(1;\thinspace -;\thinspace t)$ | $\frac{1}{1 - t}$: Geometric series & single-mode thermal partition function $Z(q)$ |
| $r(m) = \frac{1}{m}$ | $\frac{1}{m}$ | ${}_0F_0(-;\thinspace -;\thinspace t)$ | $e^t$: Euler's entire exponential function (infinite radius) |
| $r(m) = \frac{m}{m + 1}$ | $\frac{m \cdot m}{(m + 1) \cdot m}$ | ${}_2F_1(1, 1;\thinspace 2;\thinspace t)$ | $-\frac{\ln(1 - t)}{t}$: Integral of a degree-1 rational pole |
| $r(m) = \frac{2m + 1}{2m - 1}$ | $\frac{m(m + 1/2)}{m(m - 1/2)}$ | ${}_2F_1\left(1, \tfrac{3}{2};\thinspace \tfrac{1}{2};\thinspace t\right)$ | $\frac{1 + t}{(1 - t)^2}$: Single-term double-pole rational function |
| $r(m) = 1 - \frac{7}{48m^2} + \frac{5}{432m^3}$ | $\frac{(m - 1/3)(m - 1/12)(m + 5/12)}{m^3}$ | ${}_3F_2\left(\tfrac{2}{3}, \tfrac{11}{12}, \tfrac{17}{12};\thinspace 1, 1;\thinspace t\right)$ | **SVH Rank-3 Analytic Factor $G(t)$** from the $(3, 4, p)$ Beal study |

### Exact Verification of the SVH Rank-3 Factor $G(t) = {}_3F_2\left(\tfrac{2}{3}, \tfrac{11}{12}, \tfrac{17}{12};\thinspace 1, 1;\thinspace t\right)$

Expanding the cubic numerator $(m - \tfrac{1}{3})(m - \tfrac{1}{12})(m + \tfrac{5}{12})$ verifies the exact index-ratio rational function from *Perplexity Side Quests II* (Eq. 21) and *Side Quests III* (Section 4):
- Sum of shifts: $-\frac{1}{3} - \frac{1}{12} + \frac{5}{12} = 0$ (so the $1/m$ term vanishes identically).
- Pairwise product sum: $\frac{1}{36} - \frac{5}{36} - \frac{5}{144} = -\frac{21}{144} = -\frac{7}{48}$.
- Triple product: $\left(-\frac{1}{3}\right)\left(-\frac{1}{12}\right)\left(\frac{5}{12}\right) = +\frac{5}{432}$.

Therefore $b_0 = 1$, $b_1 = 1 - \frac{7}{48} + \frac{5}{432} = \frac{187}{216} \approx 0.865740741$, and $b_m / b_{m-1} = 1 - \frac{7}{48m^2} + \frac{5}{432m^3}$ for every $m \ge 1$. Because every ratio obeys $0 \lt r(m) \lt 1$ strictly and rises toward $1$ from below, the coefficients decrease smoothly ($b_6 \approx 0.806988174$) and $G(t)$ satisfies the two exact theorems established in *Perplexity Side Quests II* (Figure 3.5):

1. **Exact Beta-Weighted Thermal Representation (Side Quests II, Theorem 1):** Using the shifted-pair identity $`\frac{(17/12)_n}{(5/12)_n} = 1 + \frac{12}{5}n`$ alongside three independent Beta variables $X_a \sim \mathrm{Beta}(a, 1 - a)$ with $`U = X_{2/3} X_{11/12} X_{5/12}`$:

$$
G(t) = 1 + \mathbb{E}[\mu(tU)] + \frac{12}{5}\thinspace\mathbb{E}[V(tU)] \qquad (0 \lt t \lt 1),
$$

where $\mu(q) = \frac{q}{1 - q} = q \cdot {}_1F_0(1;\thinspace -;\thinspace q)$ is the mean thermal photon number and $V(q) = \frac{q}{(1 - q)^2} = q \cdot {}_1F_0(2;\thinspace -;\thinspace q)$ is its variance. As emphasized in *Side Quests II*, this is an exact mathematical identity dictated by the parameter shift $c = 5/12 \implies 1/c = 12/5$ — not a claim that a blackbody cavity spontaneously samples $U$, nor an identification of $G(t)$ with the fractional-power solution $t^{2/3}G(t)$ or finite-field Frobenius traces.

2. **Sharp Planck Occupation Bounds (Side Quests II, Theorem 2):** Letting $K = \left[\Gamma\left(\tfrac{2}{3}\right)\Gamma\left(\tfrac{11}{12}\right)\Gamma\left(\tfrac{17}{12}\right)\right]^{-1} \approx 0.7892164650$, the ratio $\frac{G(t) - 1}{\mu(t)}$ decreases strictly across the entire interval $0 \lt t \lt 1$ inside the razor-sharp corridor:

$$
0.7892164650 \approx K \enspace\lt\enspace \frac{G(t) - 1}{\mu(t)} \enspace\lt\enspace \frac{187}{216} \approx 0.8657407407.
$$

![Figure 3.5 — Index-ratio fingerprint r(m) on the left and Side Quests II Theorem 2 sharp Planck ratio bounds for SVH 3F2 on the right](../figures/fig_28_index_ratio_bridge_to_3F2_and_planck_bounds.svg)

> **Figure 3.5 (The Reverse Bridge & Sharp Bounds):** Left — four rational functions of the index $m$ uniquely fingerprint Geometric ${}_1F_0$, SVH ${}_3F_2$, logarithmic ${}_2F_1$, and Euler ${}_0F_0$; Right — exact numerical plot of $(G(t) - 1)/\mu(t)$ descending smoothly across $(0, 1)$ strictly inside the green corridor $[K,\enspace 187/216]$.

---

## 3.7 Practice Lab & Chapter 3 Diagnostic Quiz (Click to Reveal)

### Build-Your-Own Hypergeometric Series Exercises

1. **Both Sides of the Unrolling Circle:** Take `CLK-0002` from Chapter 1, $g(x) = 1 + \frac{2}{x + 1}$. Write BOTH its inner origin hypergeometric series ($\lvert x \rvert \lt 1$) and its outer infinity Laurent hypergeometric series ($\lvert x \rvert \gt 1$), and evaluate the outer series at the removable hole $r = 5$ to confirm $\lim_{x \to 5} Q(x) = \frac{4}{3}$.
2. **Single-Term ${}_2F_1$ Collapse:** Convert $F(x) = \frac{1 + 3x}{(1 - x)^2}$ into a single Gauss hypergeometric series ${}_2F_1(a, b;\thinspace c;\thinspace x)$ by finding the linear polynomial $Q(n)$ in $\sum Q(n)x^n$ and identifying its shifted pair $(\alpha + 1;\thinspace \alpha)$.
3. **Awakening Two Poles:** Perturb `CLK-0002` by adding $\varepsilon = 6$ to the numerator: $Q_6(x) = \frac{x^2 - 2x - 9}{(x + 1)(x - 5)}$. Run the 4-Stage Universal Algorithm to express $Q_6(x)$ as $1 + C_1 \thinspace{}_1F_0(1;\thinspace -;\thinspace -x) + C_2 \thinspace{}_1F_0(1;\thinspace -;\thinspace x/5)$ and state its radius of convergence.
4. **Prime Harmonic Filtering in the 3D Studio:** Open [`SVH_3D_Argand_Clock_Harmonics_360.html`](../Visual%20Animation%20and%203D%20Calibration%20of%20Argand%20Clocks%20in%20real%20time%20for%20all%20rational%20expressions%20with%20single%20variable/SVH_3D_Argand_Clock_Harmonics_360.html), switch to Mode 4, jump to prime harmonic $H = 11$ (`1/11`), and record which exponents survive $(L_g^{(11)} - S_g^{(11)})/2$ for `CLK-0001`.

### Chapter 3 Self-Check Diagnostic Quiz

<details>
<summary><strong>Q1.</strong> Why can Class 08 proper fractions <em>g</em>(<em>x</em>) = <em>b</em>/(<em>cx</em> + <em>d</em>) be written as ONE unshifted <sub>1</sub><em>F</em><sub>0</sub> term, while Class 01 clocks like <em>g</em>(<em>x</em>) = (<em>x</em> + 3)/(<em>x</em> + 2) require <em>g</em>(0) + <em>g</em>′(0)<em>x</em> · <sub>1</sub><em>F</em><sub>0</sub>?</summary>

- **Answer:** In $g(x) = \frac{b}{cx + d} = \frac{b}{d} \sum_{n=0}^{\infty} (-cx/d)^n$, the consecutive coefficient ratio $c_{n+1}/c_n = -c/d$ holds for **every** $n \ge 0$, including $n = 0 \to 1$. Whenever $a \neq 0$ and $b \neq 0$, the ratio at $n = 0 \to 1$ equals $\frac{ad - bc}{bd} \neq -\frac{c}{d}$, creating a one-step jump that no rational function of $n$ can reproduce while staying constant for all $n \ge 1$ (Theorem 3.1). Separating $g(0)$ removes that jump cleanly.

</details>

<details>
<summary><strong>Q2.</strong> Write the exact Gauss hypergeometric form of (1 + 3<em>x</em>)/(1 − <em>x</em>)<sup>2</sup> and verify its first four coefficients.</summary>

- **Answer:** Expanding $\frac{1 + 3x}{(1 - x)^2} = \frac{1}{1 - x} + \frac{4x}{(1 - x)^2} = \sum_{n=0}^{\infty} (1 + 4n)x^n$ gives $Q(n) = 1 + \frac{n}{1/4}$, so $\alpha_1 = 1/4$ and $\alpha_1 + 1 = 5/4$. Thus $\frac{1 + 3x}{(1 - x)^2} = {}_2F_1\left(1,\enspace \tfrac{5}{4};\thinspace \tfrac{1}{4};\thinspace x\right) = 1 + 5x + 9x^2 + 13x^3 + \cdots$ for $\lvert x \rvert \lt 1$.

</details>

<details>
<summary><strong>Q3.</strong> For CLK-0001 <em>g</em>(<em>x</em>) = 1 + 1/(<em>x</em> + 2), why does its inner hypergeometric series fail at the removable hole <em>x</em> = 3, and how do we still evaluate the hole limit with a hypergeometric series?</summary>

- **Answer:** The vertical pole sits at $p = -2$, capping the inner origin series ${}_1F_0(1;\thinspace -;\thinspace -x/2)$ at $\lvert x \rvert \lt 2$. Because $r = 3$ lies outside that disk ($\lvert 3 \rvert \gt 2$), we switch to the **twin outer infinity series** $g(x) = 1 + \frac{1}{x} \cdot {}_1F_0\left(1;\thinspace -;\thinspace -\frac{2}{x}\right)$, where $\lvert -2/3 \rvert = 2/3 \lt 1$, converging cleanly to $1 + \frac{1/3}{1 + 2/3} = \frac{6}{5}$.

</details>

<details>
<summary><strong>Q4.</strong> Which exponents survive when the Prime <em>H</em> = 11 Argand Clock Filter (<em>L</em><sub><em>F</em></sub><sup>(11)</sup> − <em>S</em><sub><em>F</em></sub><sup>(11)</sup>)/2 acts on any convergent series <em>F</em>(<em>t</em>) = ∑ <em>b</em><sub><em>n</em></sub><em>t</em><sup><em>n</em></sup>?</summary>

- **Answer:** Exactly the odd multiples of $11$, i.e. $n \equiv 11 \pmod{22}$: **$n = 11, 33, 55, 77, 99, \dots$**. All multiples of $22$ ($0, 22, 44, \dots$) agree on Lobes and Seams and cancel in the difference, while all non-multiples of $11$ vanish on both averages individually.

</details>

<details>
<summary><strong>Q5.</strong> What is the exact closed form of the index ratio <em>r</em>(<em>m</em>) = <em>b</em><sub><em>m</em></sub> / <em>b</em><sub><em>m</em>−1</sub> for SVH <em>G</em>(<em>t</em>) = <sub>3</sub><em>F</em><sub>2</sub>(2/3, 11/12, 17/12; 1, 1; <em>t</em>), and why is its 1/<em>m</em> term zero?</summary>

- **Answer:** Factoring the three upper shifts gives $r(m) = \frac{(m - 1/3)(m - 1/12)(m + 5/12)}{m^3} = 1 - \frac{7}{48m^2} + \frac{5}{432m^3}$. The $1/m$ term vanishes identically because the three upper parameters sum to $\frac{2}{3} + \frac{11}{12} + \frac{17}{12} = 3$, matching the three denominator parameters $(1 + 1 + 1 = 3)$ so the shift sum $-\frac{1}{3} - \frac{1}{12} + \frac{5}{12} = 0$.

</details>

---

## 3.8 Primary Sources & Attribution (17 U.S.C. § 102(b))

Under 17 U.S.C. § 102(b), Pochhammer rising factorials, partial fraction decompositions, binomial and Gauss hypergeometric series, roots-of-unity multisection filters, Euler's beta integral, and Padé approximants are uncopyrightable mathematical facts. All unifying exposition, worked derivations across the 11 rational clock classifications, reproducible Ruby verification code (`scripts/generate_ch03_figures.rb`), and vector diagrams (`fig_24`–`fig_28`) in this chapter are 100% original works of **SVH — Silver Horses**. Primary historical and scientific literature credited:

| Domain | Historical / Reference Source | Core Mathematical Fact Cited |
| :--- | :--- | :--- |
| **Binomial & Exponential Series** | Isaac Newton (1665); Leonhard Euler, *Introductio in analysin infinitorum* (1748) | Generalized binomial series ${}_1F_0(m; -; u) = (1 - u)^{-m}$, Euler beta integral, and $e^x = {}_0F_0(-; -; x)$ |
| **Gauss Hypergeometric Series** | Carl Friedrich Gauss, *Disquisitiones generales circa seriem infinitam* (1812) | ${}_2F_1(a, b; c; z)$, convergence disk $\lvert z \rvert \lt 1$, and Gauss multiplication formula |
| **Generalized ${}_pF_q$ & ODEs** | Thomas Clausen (1828); Johannes Thomae (1870); NIST DLMF, Chapter 16 (`dlmf.nist.gov/16.2`, `16.8`) | Term-ratio characterization of ${}_pF_q$, differential operator $\theta = t \frac{d}{dt}$, and ${}_3F_2$ local solutions |
| **Padé Rational Approximants** | Henri Padé, *Sur la représentation approchée d'une fonction par des fractions rationnelles* (1892) | `[1/1]` rational fraction $(2 + x)/(2 - x)$ matching ${}_0F_0$ through second order |
| **Hypergeometric Motives & Equal-List ODEs** | T. N. Venkataramana (2019), arXiv:1911.02840 | Equal-list hypergeometric differential operator convention connecting parameters to local analytic factors |
| **Thermal Photon Statistics & Entanglement** | Stephen M. Barnett, *Eur. Phys. J. Spec. Top.* (2023); Mark Hillery & M. Suhail Zubairy, *Phys. Rev. Lett.* **96**, 050503 (2006) | Single-mode thermal partition function $Z(q) = {}_1F_0(1; -; q)$ and higher-order entanglement witness bound $\lvert W_k \rvert \le 1$ |
