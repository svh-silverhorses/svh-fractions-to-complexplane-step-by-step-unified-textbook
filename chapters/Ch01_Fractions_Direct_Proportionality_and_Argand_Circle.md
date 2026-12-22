# Chapter 1 — From Basic Fractions to Calibrated Argand Clocks on $\Phi$

*A Complete Step-by-Step Guide for Mapping Any Single-Variable Rational Function $R(x)$ onto Its Directly Proportional Argand Circle — with Full Limits, Calculus 1 Derivatives, Exact Tangent Lines, Newsvendor Critical Fractiles, and Complex-Plane Fractals*

> **Series:** SVH ✧ Silver Horses — ⚜ The Philosophers  
> **Author:** Jonathan Pyles (Independent Researcher, SVH — Silver Horses)  
> **Edition:** GitHub Beginning Chapter — Direct Proportionality & Rational Circle Construction Manual (December 2026)  
> **Exact Basis:** *From a High-School Fraction to Complex-Plane Fractals: The Dual-Scale Clock, the Limit Derivative, and the Bridge to $\Phi$*  
> **Originality & IP Status:** 17 U.S.C. § 102(b) Cleared — 100% original SVH prose, derivations, worked examples, and reproducible SVG figures; primary historical sources credited in Section 1.8.

---

## Chapter Overview

Before touching complex numbers or fractals, every single mechanism in this chapter grows out of **elementary arithmetic fractions** — reducing $\frac{15}{25}$ to $\frac{3}{5}$, rewriting an improper fraction like $\frac{5}{3}$ as $1 + \frac{2}{3}$, and locking two measuring rings in a constant ratio $1 : k$.

In this opening chapter you will learn the **exact step-by-step engineering protocol** for taking **any single-variable rational fraction**, starting with our brand-new flagship worked example

$$
Q(x) = \frac{x^2 - 2x - 15}{x^2 - 4x - 5},
$$

and carrying it all the way from basic fraction rules through quadratic factoring, Euclidean GCD locks, hole and pole limits, first and second derivatives, **explicit tangent lines on both Cartesian graphs and circle rims**, to constructing its own custom-adjusted **$12 : 60$ Argand clock** (with $72$ outer sixth-hour ticks and $60$ inner $1:5$ units). We then compare that clock directly against the classic **$12 : 72$ (48-tick)** reference fraction $R(x) = \frac{x^2 - 9}{x^2 - x - 6}$ and the **Newsvendor critical fractile** $\phi(x) = \frac{x}{x + 1}$, proving why **every** rational fraction automatically builds directly proportional Argand circles inside the extended complex plane $\Phi = \mathbb{C} \cup \{\infty\}$ — where every complex number is viewed geometrically as a **fractal vector or the endpoint of a rotation vector anchored at the origin**.

---

### Quick Reading Key

| Symbol | Spoken Name | Plain-English Meaning |
| :--- | :--- | :--- |
| $\frac{a}{b} = \frac{ka}{kb}$ | "equivalent fraction / direct proportion" | Multiplying top and bottom by the same nonzero $k$ keeps the ratio locked |
| $Q(x) = \frac{x^2 - 2x - 15}{x^2 - 4x - 5}$ | "new worked rational fraction $Q$ of $x$" | Flagship guide fraction that builds the adjusted $12 : 60$ Argand clock (72 outer ticks) |
| $g(x) = \frac{x + 3}{x + 1} = 1 + \frac{2}{x + 1}$ | "reduced Möbius map $g$ of $x$" | Mixed-fraction form of $Q(x)$ exposing asymptote $1$, residue $K = 2$, and pole $x = -1$ |
| $f(x) = \frac{x + 3}{x + 2} = 1 + \frac{1}{x + 2}$ | "classic Möbius map $f$ of $x$" | Original Dual-Scale guide fraction building the $12 : 72$ wheel (48 quarter-ticks) |
| $\phi(x) = \frac{x}{x + 1} = 1 - \frac{1}{x + 1}$ | "Newsvendor critical fractile $\phi$ of $x$" | Optimal service-level fraction for cost ratio $x = c_u / c_o$, feeding Normal $z^* = \Phi_{\text{norm}}^{-1}(\phi(x))$ |
| $g'(x),\; g''(x)$ | "first and second derivatives" | Instantaneous tangent slope ($g'$) and curvature/concavity ($g''$) |
| $T_{x_0}(x)$ | "tangent line at $x_0$" | Straight line $y = g(x_0) + g'(x_0)(x - x_0)$ kissing the curve at $(x_0, g(x_0))$ |
| $\mathbb{C} \; / \; \Phi$ | "complex plane" / "extended complex plane (capital Phi)" | 2D rotation-vector endpoints $z = a + bi$, extended with $\infty$ to form $\Phi = \mathbb{C} \cup \{\infty\}$ |

---

## 1.1 Starting With Basic Arithmetic Fractions

Everything that feels intimidating about rational calculus is actually just **four everyday arithmetic fraction rules** upgraded to carry a single variable $x$. Master these four arithmetic moves first:

### Rule 1 — What a Fraction Means (Direct Proportionality)

A basic fraction $\frac{a}{b}$ ($b \neq 0$) compares a numerator $a$ against a denominator $b$. Two quantities $A$ and $B$ are **directly proportional** with multiplier $k \gt 0$ whenever their fraction never changes:

$$
B = k \cdot A \iff \frac{A}{B} = \frac{1}{k}.
$$

For example, locking $k = 5$ generates an entire chain of equivalent fractions that all represent the exact same proportion $\frac{1}{5}$:

$$
\frac{1}{5} = \frac{2}{10} = \frac{3}{15} = \frac{4}{20} = \frac{5}{25} = \frac{6}{30} = \frac{7}{35} = \frac{8}{40} = \frac{9}{45} = \frac{10}{50} = \frac{11}{55} = \frac{12}{60}.
$$

Notice that last fraction: **$\frac{12}{60}$**. That is literally a 12-hour clock paired with a 60-minute inner ring ($n_{\text{inner}} = 5 \cdot h_{\text{outer}}$). Change the constant to $k = 6$, and you get the $12 : 72$ chain $\frac{1}{6} = \frac{2}{12} = \dots = \frac{12}{72}$. **Every dual-scale Argand clock is simply an equivalent-fraction chain wrapped around a $360^\circ$ circle.**

### Rule 2 — Canceling a Common Factor (And Watching Out for Zero)

In arithmetic, simplifying a fraction means factoring top and bottom and dividing out a shared factor:

$$
\frac{15}{25} = \frac{5 \cdot 3}{5 \cdot 5} = \frac{3}{5}.
$$

Why is that legal? Because $\frac{5}{5} = 1$. Now replace the constant $5$ by an algebraic factor $(x - 5)$:

$$
\frac{(x - 5)(x + 3)}{(x - 5)(x + 1)} = \frac{x + 3}{x + 1} \qquad \text{ONLY when } x - 5 \neq 0 \text{ (that is, } x \neq 5\text{)}.
$$

When $x = 5$, the canceled factor turns into $\frac{0}{0}$ — which is undefined in arithmetic, leaving a pinpoint **removable hole** in the graph at $x = 5$.

### Rule 3 — Turning an Improper Fraction Into a Mixed Number

In arithmetic, when the top is at least as big as the bottom, you pull out the whole-number quotient and keep the remainder over the denominator:

$$
\frac{5}{3} = \frac{3 + 2}{3} = 1 + \frac{2}{3}, \qquad \frac{8}{6} = \frac{6 + 2}{6} = 1 + \frac{1}{3} = \frac{4}{3}.
$$

Do the **exact same move** to the algebraic fraction $\frac{x + 3}{x + 1}$ by writing $x + 3 = (x + 1) + 2$:

$$
\frac{x + 3}{x + 1} = \frac{(x + 1) + 2}{x + 1} = 1 + \frac{2}{x + 1}.
$$

That single arithmetic-style split exposes the entire geometry in one glance: **the whole number $1$ is the horizontal asymptote, the remainder $2$ is the residue strength $K$, and the denominator $(x + 1)$ puts the vertical pole at $x = -1$.**

### Rule 4 — Least Common Denominators (How Clock Ticks Are Chosen)

In arithmetic, to place $\frac{1}{2}$, $\frac{4}{3}$, and $\frac{5}{3}$ accurately on the same ruler, you take the **least common multiple** of their denominators: $\operatorname{lcm}(2, 3) = 6$, rewriting them as $\frac{3}{6}$, $\frac{8}{6}$, and $\frac{10}{6}$. On a circular Argand clock, **that exact least common denominator tells you how many ticks to carve into every outer hour** so every fraction lands squarely on a tick mark.

---

## 1.2 Step-by-Step Construction Guide: From $Q(x) = \frac{x^2 - 2x - 15}{x^2 - 4x - 5}$ to Its Adjusted $12 : 60$ Argand Clock

Now follow the exact normal instructions from start to finish on our flagship single-variable rational function:

$$
Q(x) = \frac{x^2 - 2x - 15}{x^2 - 4x - 5}.
$$

---

### Step 1 — Factor Numerator and Denominator (With Dual Euclidean GCD Checks)

Apply Vieta's sum-and-product rule to both quadratics ($x^2 + bx + c = (x + p)(x + q)$ where $p + q = b$ and $pq = c$):

- **Numerator $y_{\text{num}}(x) = x^2 - 2x - 15$:** We need two integers adding to $-2$ and multiplying to $-15$. Since $c = -15 \lt 0$, they carry opposite signs with gap $\lvert -2 \rvert = 2$; checking $5 \times 3 = 15$ gives $-5$ and $+3$:
  $$
  x^2 - 2x - 15 = (x - 5)(x + 3).
  $$
- **Denominator $y_{\text{den}}(x) = x^2 - 4x - 5$:** We need two integers adding to $-4$ and multiplying to $-5$. Opposite signs with gap $4$ and product $5$ give $-5$ and $+1$:
  $$
  x^2 - 4x - 5 = (x - 5)(x + 1).
  $$

**Double-Check Both Roots Without Guessing (Euclidean Subtraction Locks):**
1. **Hole Lock (Numerator minus Denominator):** Subtracting cancels $x^2$ immediately:
   $$
   (x^2 - 2x - 15) - (x^2 - 4x - 5) = 2x - 10 = 2(x - 5).
   $$
   This certifies $\gcd(x^2 - 2x - 15,\; x^2 - 4x - 5) = (x - 5)$, locking the exact **removable hole at $x = 5$**.
2. **Pole Lock (Auxiliary Difference-of-Squares Check):** Compare the denominator against the elementary difference of squares $y_{\text{aux}}(x) = x^2 - 1 = (x - 1)(x + 1)$:
   $$
   (x^2 - 1) - (x^2 - 4x - 5) = 4x + 4 = 4(x + 1).
   $$
   All three curves ($y_{\text{den}}$, $y_{\text{aux}}$, and the crimson line $4(x + 1)$) pierce the $x$-axis together at the uncancelable **pole $x = -1$** (Figure 1.1, Left).

---

### Step 2 — Reduce, Split Into Mixed Form, and Evaluate All Four Limits

Cancel $(x - 5)$ for $x \neq 5$ and perform the Rule 3 mixed-number split:

$$
Q(x) = \frac{(x - 5)(x + 3)}{(x - 5)(x + 1)} \;\Longrightarrow\; g(x) = \frac{x + 3}{x + 1} = 1 + \frac{2}{x + 1} \qquad (x \neq 5,\; x \neq -1).
$$

Now compute **every required limit** directly:

1. **Removable Hole Limit at $x = 5$ (Resolving $0/0$):**  
   Direct substitution gives $Q(5) = \frac{25 - 10 - 15}{25 - 20 - 5} = \frac{0}{0}$. Taking the limit across the canceled factor gives the exact hole height:
   $$
   \lim_{x \to 5} Q(x) = \lim_{x \to 5} \frac{x + 3}{x + 1} = \frac{5 + 3}{5 + 1} = \frac{8}{6} = \frac{4}{3} \approx 1.3333.
   $$
   Thus the hollow removable hole sits at **$\left(5,\; \tfrac{4}{3}\right)$**.

2. **One-Sided Infinite Pole Limits at $x = -1$:**  
   Because $(x + 1)$ survives in the denominator with positive numerator residue $+2$:
   $$
   \lim_{x \to -1^+} g(x) = \lim_{x \to -1^+} \left(1 + \frac{2}{x + 1}\right) = +\infty, \qquad \lim_{x \to -1^-} g(x) = -\infty.
   $$
   On the extended complex plane $\Phi = \mathbb{C} \cup \{\infty\}$, both sides join seamlessly at $g(-1) = \infty$.

3. **Horizontal Asymptote Limits ($x \to \pm\infty$):**  
   Divide numerator and denominator by $x$ (or read straight off the mixed form):
   $$
   \lim_{x \to \pm\infty} g(x) = \lim_{x \to \pm\infty} \left(1 + \frac{2}{x + 1}\right) = 1 + 0 = 1.
   $$

4. **Zero and Origin Anchor:**  
   - **Zero:** $g(x) = 0 \iff x + 3 = 0 \iff x = -3$.
   - **Origin Height:** $g(0) = 1 + \frac{2}{0 + 1} = \mathbf{3}$ (matching $Q(0) = \frac{-15}{-5} = 3$).

---

### Step 3 — Full Calculus 1: Finite Increment $\Delta g$, Limit Derivative $g'(x)$, Concavity $g''(x)$, and Exact Tangent Lines

#### 3A. Finite Increment $\Delta g$

Add a finite step $h$ to the input $x$ and subtract $g(x)$:

$$
\Delta g = g(x + h) - g(x) = \left(1 + \frac{2}{x + h + 1}\right) - \left(1 + \frac{2}{x + 1}\right) = \frac{2(x + 1) - 2(x + h + 1)}{(x + 1)(x + h + 1)} = \frac{-2h}{(x + 1)(x + h + 1)}.
$$

#### 3B. Five-Step Limit Definition of the Derivative $g'(x)$

Form the secant slope $\frac{g(x + h) - g(x)}{h}$. Setting $h = 0$ directly creates a **second $0/0$ removable hole** — cleared by the exact same factor cancellation used in Step 1:

$$
g'(x) = \lim_{h \to 0} \frac{g(x + h) - g(x)}{h} = \lim_{h \to 0} \frac{-2h}{h(x + 1)(x + h + 1)} = \lim_{h \to 0} \frac{-2}{(x + 1)(x + h + 1)} = -\frac{2}{(x + 1)^2} \qquad (x \neq -1).
$$

Watch the secant slope anchored at the origin $(0,\; 3)$ converge onto the exact tangent slope $g'(0) = -2$ as $h \to 0$:

| Step Size $h$ | Endpoint $g(0 + h)$ | Drop $\Delta g = g(h) - 3$ | Secant Slope $\frac{g(h) - g(0)}{h}$ | Geometric Motion on Figure 1.1 (Right) |
| :---: | :---: | :---: | :---: | :--- |
| $1.00$ | $2.00000$ | $-1.00000$ | $-1.00000$ | **Amber dashed secant** connecting $(0, 3)$ to $(1, 2)$ |
| $0.50$ | $2.33333$ | $-0.66667$ | $-1.33333$ | Chord rotates steeper downward |
| $0.25$ | $2.60000$ | $-0.40000$ | $-1.60000$ | Quarter-step chord tightens |
| $0.10$ | $2.81818$ | $-0.18182$ | $-1.81818$ | Closely hugs the hyperbola |
| $0.01$ | $2.98020$ | $-0.01980$ | $-1.98020$ | Within $1\%$ of exact derivative |
| **$h \to 0$** | **$\longrightarrow 3.00000$** | **$\longrightarrow 0$** | **$g'(0) = -2.00000$** | **Exact crimson tangent line $T_0(x) = 3 - 2x$** |

#### 3C. Second Derivative $g''(x)$ (Concavity & Tangent-Line Side Test)

Differentiating $g'(x) = -2(x + 1)^{-2}$ once more yields the exact concavity:

$$
g''(x) = \lim_{h \to 0} \frac{g'(x + h) - g'(x)}{h} = +\frac{4}{(x + 1)^3} \qquad (x \neq -1).
$$

- For all $x \gt -1$ (the entire right branch), **$g''(x) \gt 0$ (concave up)**, which guarantees that **every tangent line lies strictly underneath the hyperbola** (touching only at its point of tangency).
- For all $x \lt -1$ (the left branch), **$g''(x) \lt 0$ (concave down)**, so every tangent line lies strictly above the curve.

#### 3D. Exact Tangent-Line Family $T_{x_0}(x)$ & the Asymptote Midpoint Law

At any base point $x_0 \neq -1$, the exact tangent line is:

$$
T_{x_0}(x) = g(x_0) + g'(x_0)(x - x_0) = \left(1 + \frac{2}{x_0 + 1}\right) - \frac{2}{(x_0 + 1)^2}(x - x_0).
$$

Setting $T_{x_0}(x) = 1$ reveals the universal **asymptote-piercing midpoint law**: $x_{\text{hit}} - x_0 = x_0 - (-1) \implies x_{\text{hit}} = 2x_0 + 1$.

| Base Point $x_0$ | Curve Point $(x_0,\; g(x_0))$ | Exact Slope $g'(x_0)$ | Explicit Tangent Line $y = T_{x_0}(x)$ | Hits $y = 1$ At | Hits $x$-Axis At | Derivative Zone |
| :---: | :---: | :---: | :--- | :---: | :---: | :--- |
| **$-3$** *(zero)* | $(-3,\; 0)$ | $-0.5000$ | $y = -0.5x - 1.5$ | $x = -5.0$ | $x = -3.0$ | Zone 1 Compression |
| **$-0.5$** | $(-0.5,\; 5.00)$ | $-8.0000$ | $y = -8x + 1$ | $x = 0.0$ | $x = 0.125$ | Zone 3 ($8\times$ Blow-Up) |
| **$0$** *(origin)* | **$(0,\; 3.00)$** | **$-2.0000$** | **$T_0(x) = 3 - 2x$** | **$x = 1.0$** | **$x = 1.5$** | **Zone 3 ($2\times$ Blow-Up)** |
| **$\sqrt{2} - 1 \approx 0.414$** | $(0.414,\; 2.414)$ | **$-1.0000$** | $y = -x + 2\sqrt{2}$ | $x = 2\sqrt{2} - 1$ | $x = 2\sqrt{2}$ | **Zone 2 Isometric Ring** |
| **$1$** | **$(1,\; 2.00)$** | **$-0.5000$** | **$T_1(x) = 2.5 - 0.5x$** | **$x = 3.0$** | **$x = 5.0$ (hole)** | **Zone 1 Compression** |
| **$3$** | **$(3,\; 1.50)$** | **$-0.1250$** | **$T_3(x) = 1.875 - 0.125x$** | **$x = 7.0$** | **$x = 15.0$** | **Zone 1 Compression** |
| **$5$** *(hole)* | $(5,\; \frac{4}{3})$ | $-\frac{1}{18} \approx -0.0556$ | $y = \frac{29}{18} - \frac{1}{18}x$ | $x = 11.0$ | $x = 29.0$ | Zone 1 (Limiting Tangent) |

Look at $T_1(x) = 2.5 - 0.5x$ at $(1,\; 2)$: its $x$-intercept lands at **$x = 5$** — the exact $x$-coordinate of the removable hole — while $T_3(x)$ crosses the $x$-axis at **$x = 15$** — echoing the numerator constant $-15$ of $Q(x)$.

![Figure 1.1: Factoring Q(x) = (x^2 - 2x - 15)/(x^2 - 4x - 5) with dual Euclidean GCD locks alongside the Cartesian curve g(x) = 1 + 2/(x + 1) and three exact tangent lines](../figures/fig_01_qx_basic_fractions_and_cartesian_tangents.svg)

*Figure 1.1: Left — Euclidean subtractions lock both singularities cleanly ($2(x - 5)$ locks the canceled hole $x = 5$, while $4(x + 1)$ locks the shared pole $x = -1$ against $x^2 - 1$); Right — the reduced hyperbola $g(x) = 1 + \frac{2}{x+1}$ displays the pole $x = -1$, asymptote $y = 1$, hollow hole $(5, \tfrac{4}{3})$, fixed points $\pm\sqrt{3}$, amber secant ($h = 1$), and all three exact tangent lines $T_0, T_1, T_3$.*

---

### Step 4 — Calibrate the Adjusted Argand Clock ($12 : 60$ Scale & $72$ Outer Sixth-Hour Ticks)

Why does $Q(x) = \frac{x^2 - 2x - 15}{x^2 - 4x - 5}$ NOT reuse the old $12 : 72$ (48-tick) dial from $R(x) = \frac{x^2 - 9}{x^2 - x - 6}$? Watch how **three exact numbers from $Q(x)$** automatically engineer its own tailored Argand clock:

1. **Direct-Proportionality Multiplier $k = 5$ (From the Denominator Constant $\lvert c_{\text{den}} \rvert = 5$):**  
   In the original $Q(x) = \frac{x^2 - 2x - 15}{x^2 - 4x - 5}$, evaluating at $x = 0$ yields $Q(0) = \frac{-15}{-5} = 3$. Locking the inner ring to **$k = 5$**:
   $$
   n_{\text{inner}} = 5 \cdot h_{\text{outer}} \iff \frac{h_{\text{outer}}}{n_{\text{inner}}} = \frac{1}{5}
   $$
   maps outer origin height $g(0) = 3$ straight onto inner partner $5 \cdot g(0) = \mathbf{15}$ — reconstructing the **exact unreduced origin pair $3 / 15$** ($\frac{3}{15} = \frac{1}{5}$).

2. **Outer Ring $M = 12$ Hours $\implies$ Inner Ring $N = 5 \times 12 = 60$ Units ($12 : 60$ Clock):**  
   Keeping a standard 12-hour outer face ($30^\circ$ per outer unit, $\theta(x) = 30^\circ \cdot g(x)$) sets the inner proportional circumference to **$60$ units** ($6^\circ$ per inner unit) — a literal 12-hour : 60-minute watch dial displaying $\frac{1}{5}, \frac{2}{10}, \frac{3}{15}, \frac{4}{20}, \frac{5}{25}, \frac{6}{30}, \dots, \frac{12}{60}$.

3. **Adjusting the Fine Ticks ($48 \longrightarrow 72$ Outer Sixth-Hour Ticks):**  
   In the classic $12 : 72$ wheel, key fractions carried denominators $2$ and $4$ ($\frac{5}{4}, \frac{3}{2}, \lvert f'(0) \rvert = \frac{1}{4}$), so $\operatorname{lcm}(2, 4) = 4$ ticks per hour gave $12 \times 4 = 48$ ticks ($7.5^\circ$ each).  
   In our **new** function $g(x) = 1 + \frac{2}{x + 1}$, the landmark outputs carry denominators **$2$ and $3$**:
   - Removable hole: $g(5) = \mathbf{\frac{4}{3}}$
   - Integer landmark $x = 2$: $g(2) = \mathbf{\frac{5}{3}}$
   - Integer landmark $x = 3$: $g(3) = \mathbf{\frac{3}{2}}$
   - Derivative at $x = 1$: $g'(1) = -\mathbf{\frac{1}{2}}$
   
   Taking the least common denominator gives **$d = \operatorname{lcm}(2, 3) = 6$ ticks per outer hour** ($\Delta h = \frac{1}{6}$, **$5^\circ$ per tick**, $12 \times 6 = \mathbf{72\text{ outer ticks}}$). Check how cleanly **every** landmark snaps dead onto an exact tick mark:

| Input $x$ | Output $g(x)$ | Inner $5\cdot g(x)$ | Exact Angle $\theta = 30^\circ g(x)$ | Outer Tick (# of 72) | Derivative $g'(x) = -\frac{2}{(x+1)^2}$ | Zone & Rim Landmark on Figure 1.2 |
| :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| **$-3$** | **$0$** | $0$ | **$0^\circ$** | Tick #0 ($12/60$) | $-0.5000$ | Top zero anchor; Zone 1 |
| **$x \to \infty$** | **$1$** | $5$ | **$30^\circ$** | Tick #6 ($1/5$) | $0$ | Horizontal asymptote |
| **$11$** | $\frac{7}{6} \approx 1.167$ | $5.83$ | **$35^\circ$** | Tick #7 | $-0.0139$ | One sixth-tick past asymptote |
| **$5$ *(hole)*** | **$\frac{4}{3} \approx 1.333$** | $6.67$ | **$40^\circ$** | **Tick #8** | $-\frac{1}{18} \approx -0.0556$ | **Removable hole + rim tangent** |
| **$3$** | **$\frac{3}{2} = 1.500$** | $7.50$ | **$45^\circ$** | **Tick #9** | $-0.1250$ | Major octant; Zone 1 |
| **$2$** | **$\frac{5}{3} \approx 1.667$** | $8.33$ | **$50^\circ$** | **Tick #10** | $-\frac{2}{9} \approx -0.2222$ | Exact third-hour tick; Zone 1 |
| **$z_+ = \sqrt{3}$** | **$\sqrt{3} \approx 1.732$** | $8.66$ | $51.96^\circ$ | Between #10 & #11 | $-(2 - \sqrt{3}) \approx -0.268$ | **Attracting fixed point** |
| **$1$** | **$2$** | $10$ | **$60^\circ$** | **Tick #12 ($2/10$)** | **$-0.5000$** | **Blue spoke + rim tangent** |
| **$\sqrt{2} - 1$** | $1 + \sqrt{2} \approx 2.414$ | $12.07$ | $72.43^\circ$ | Isometric ring | **$-1.0000$** | **Zone 2 Isometric boundary ($\lvert x+1 \rvert = \sqrt{2}$)** |
| **$0$** | **$3$** | **$15$** | **$90^\circ$** | **Tick #18 ($3/15$)** | **$-2.0000$** | **Flagship crimson East vector + vertical rim tangent** |
| **$-0.5$** | **$5$** | $25$ | **$150^\circ$** | Tick #30 ($5/25$) | $-8.0000$ | Zone 3 ($8\times$ stretch) |
| **$-0.6$** | **$6$** | $30$ | **$180^\circ$** | Tick #36 ($6/30$) | $-12.5000$ | South $6/30$ anchor |
| **$-1$ *(pole)*** | **$\infty$** | $\infty$ | Pole on $\Phi$ | $\infty$ | $-\infty$ | Vertical pole on $\Phi$ |

Notice the dramatic **Derivative Zone Shift** caused by $K$ doubling from $1$ to $2$: the Isometric Ring radius expands to $R_{\text{iso}} = \sqrt{\lvert K \rvert} = \sqrt{2} \approx 1.4142$. Because the origin $x = 0$ sits only distance $\lvert 0 - (-1) \rvert = 1 \lt \sqrt{2}$ from the pole, **$x = 0$ is now captured INSIDE Zone 3 (Pole Blow-Up)** with $2\times$ expansion ($\lvert g'(0) \rvert = 2$), whereas for $f(x) = 1 + \frac{1}{x+2}$ the origin sat outside the isometric ring in Zone 1 ($\lvert f'(0) \rvert = 0.25$).

![Figure 1.2: Calibrated 12:60 Argand clock for Q(x) displaying 72 outer sixth-hour ticks, 60 inner 1:5 units, explicit rim tangent lines, and the sqrt(2) isometric ring](../figures/fig_02_qx_adjusted_12_60_argand_clock.svg)

*Figure 1.2 presents the completed adjusted $12 : 60$ Argand clock for $Q(x) = \frac{x^2 - 2x - 15}{x^2 - 4x - 5}$: every landmark spoke carries $(x,\; g(x),\; 5g(x),\; g'(x))$, dashed lines along the circumference show exact orthogonal rim tangent lines at $40^\circ$, $60^\circ$, and the flagship crimson $90^\circ$ ($3/15$) vector, and the far-right cards track the expanded $\sqrt{2}$ isometric boundary.*

---

### Step 5 — Lift $g(z) = 1 + \frac{2}{z + 1}$ to $\Phi$: Concentric Circles, Apollonius Circles, and Circle Tangent Lines

Promote $x \to z = a + bi \in \Phi = \mathbb{C} \cup \{\infty\}$ (each finite $z$ representing a rotation vector anchored at the origin). Because $g(z) = 1 + \frac{2}{z + 1}$ is a conformal Möbius transformation (shift $z \mapsto z + 1$, invert & double $u \mapsto 2/u$, shift $v \mapsto 1 + v$), it preserves tangent angles everywhere and sends every concentric circle $\lvert z \rvert = R$ onto an exact circle or straight line in the $w$-plane:

| Input Circle $\lvert z \rvert = R$ | Exact $w$-Plane Image Under $g(z) = 1 + \frac{2}{z + 1}$ | Center & Radius (or Line) | Real-Axis Diameter |
| :---: | :--- | :---: | :---: |
| **$\lvert z \rvert = 1$** *(hits pole $z = -1$)* | **Exact vertical straight line** through $g(1) = 2$ and $g(i) = 2 - i$ | $\operatorname{Re}(w) = 2$ | Passes through $2$ and $\infty$ |
| **$\lvert z \rvert = 2$** | Large circle enclosing $w = 1$ | Center $\frac{1}{3} \approx 0.333$, radius $\frac{4}{3} \approx 1.333$ | $[-1,\; \frac{5}{3}]$ |
| **$\lvert z \rvert = 3$** *(hits zero $z = -3$)* | Circle tangent to imaginary axis at $w = 0$ | Center $0.750$, radius $0.750$ | $[0,\; 1.5]$ |
| **$\lvert z \rvert = 5$** *(hits hole $z = 5$)* | Tighter circle passing through hole height $\frac{4}{3}$ | Center $\frac{11}{12} \approx 0.917$, radius $\frac{5}{12} \approx 0.417$ | $[0.5,\; \frac{4}{3}]$ |
| **$\lvert z \rvert = 12$** | Tight ring contracting around asymptote $w = 1$ | Center $\frac{141}{143} \approx 0.986$, radius $\frac{24}{143} \approx 0.168$ | $[\frac{9}{11},\; \frac{15}{13}]$ |

#### Fixed Points & Rational Orbit Toward $+\sqrt{3}$

Solving $g(z) = z$ gives $\frac{z + 3}{z + 1} = z \iff z^2 + z = z + 3 \iff z^2 = 3 \implies z_{\pm} = \pm\sqrt{3} \approx \pm 1.73205$:
- **Attracting Fixed Point $z_+ = +\sqrt{3}$:** $\lvert g'(\sqrt{3}) \rvert = \frac{2}{(\sqrt{3} + 1)^2} = 2 - \sqrt{3} \approx 0.2680 \lt 1$. Iterating from $z_0 = 0$ traces exact rational convergents directly into $\sqrt{3}$:
  $$
  0 \longrightarrow 3 \longrightarrow \frac{3}{2} (1.5) \longrightarrow \frac{9}{5} (1.8) \longrightarrow \frac{12}{7} (1.7143) \longrightarrow \frac{33}{19} (1.7368) \longrightarrow \frac{45}{26} (1.7308) \longrightarrow +\sqrt{3}.
  $$
- **Repelling Fixed Point $z_- = -\sqrt{3}$:** $\lvert g'(-\sqrt{3}) \rvert = 2 + \sqrt{3} \approx 3.7321 \gt 1$.

#### Apollonius Ratio Circles & Exact Circle Tangent Lines for $g(z)$

Setting $\lvert g(z) \rvert = \left\lvert \frac{z + 3}{z + 1} \right\rvert = k$ ($z_1 = -3$, $z_2 = -1$, gap $2$) generates exact Apollonius circles:

$$
C(k) = \frac{-3 + k^2}{1 - k^2}, \qquad \rho(k) = \frac{2k}{\lvert 1 - k^2 \rvert},
$$

with $k = 1$ tracing the vertical bisector $\operatorname{Re}(z) = -2$, $k = 0.5$ giving center $-\frac{11}{3}$ and radius $\frac{4}{3}$, and $k = 2.0$ giving center $-\frac{1}{3}$ and radius $\frac{4}{3}$. Every tangent line drawn on any circle $\lvert z - C \rvert = \rho$ meets its radial spoke at an exact $90^\circ$ right angle — and because $g$ is conformal on $\Phi$, those $90^\circ$ tangent angles survive intact in the $w$-plane (Figure 1.3).

![Figure 1.3: Concentric Mobius circle images and Apollonius ratio circles with explicit orthogonal circle tangent lines for g(z) = 1 + 2/(z + 1)](../figures/fig_03_qx_mobius_circles_and_tangents_on_phi.svg)

*Figure 1.3 shows both circular geometries for $g(z) = \frac{z+3}{z+1}$ with explicit circle tangent lines: Left — exact $w$-plane images of $\lvert z \rvert = 1$ (vertical line $\operatorname{Re}(w) = 2$), $2, 3, 5, 12$ carrying orthogonal rim tangents and the orbit into $z_+ = \sqrt{3}$; Right — Apollonius ratio circles around $z_1 = -3$ and $z_2 = -1$ with tangent lines drawn at $k = 0.5$ and $k = 2.0$.*

---

## 1.3 The Universal 7-Step Protocol for Mapping ANY Single-Variable Rational Function onto Its Argand Circle

Use the exact checklist below whenever you are handed **any** new single-variable rational fraction $R(x) = \frac{P(x)}{Q(x)}$ that reduces to degree 1:

| Step | Action | Exact Formula / Rule |
| :---: | :--- | :--- |
| **1** | **Factor & Lock Singularities** | Factor $P(x)$ and $Q(x)$; verify common roots by subtracting polynomials ($\gcd$). Cancel shared $(x - r)$ to locate each hole $\left(r,\; \lim_{x \to r} R(x)\right)$; mark the surviving pole $z_{\text{pole}}$. |
| **2** | **Split to Mixed-Fraction Form** | Divide numerator by denominator to obtain $g(x) = A + \frac{K}{x - z_{\text{pole}}}$, reading off asymptote $A = \lim_{x\to\pm\infty} g(x)$, residue $K$, zero $z_{\text{zero}} = z_{\text{pole}} - \frac{K}{A}$, and origin height $g(0) = A - \frac{K}{z_{\text{pole}}}$. |
| **3** | **Compute Limit Derivative & Concavity** | Clear the second $0/0$ hole via $\lim_{h \to 0} \frac{g(x+h)-g(x)}{h}$ to get $g'(x) = -\frac{K}{(x - z_{\text{pole}})^2}$ and $g''(x) = \frac{2K}{(x - z_{\text{pole}})^3}$. Locate the **Isometric Ring** at radius $R_{\text{iso}} = \sqrt{\lvert K \rvert}$. |
| **4** | **Graph Curve & Explicit Tangent Lines** | Plot asymptotes, hole, fixed points ($g(z) = z$), and tangent lines $T_{x_0}(x) = g(x_0) + g'(x_0)(x - x_0)$ at the origin, isometric ring, and integer landmarks; verify the midpoint hit law $x_{\text{hit}} = 2x_0 - z_{\text{pole}}$. |
| **5** | **Calibrate Multiplier $k$ & Wheel $M : kM$** | Set $k = \lvert c_{\text{den}} \rvert$ (unreduced denominator constant, or natural scale ratio) so $n_{\text{inner}} = k \cdot h_{\text{outer}}$ and $k \cdot g(0)$ reproduces the unreduced numerator constant. Choose outer ring $M$ (typically $12$, giving $\theta(x) = \frac{360^\circ}{M} g(x)$). |
| **6** | **Adjust Tick Resolution ($T = M \cdot d$)** | Take $d = \operatorname{lcm}$ of denominators of key landmark outputs $g(x)$ (hole, integers, $g'(0)$). Carve $d$ ticks per outer hour ($\Delta h = \frac{1}{d}$, angle $\frac{360^\circ}{Md}$) alongside $kM$ inner units ($\frac{360^\circ}{kM}$). |
| **7** | **Lay Out $(x, g, kg, g')$ & Lift to $\Phi$** | Plot every spoke with $(x,\; g(x),\; kg(x),\; g'(x))$ plus orthogonal rim tangent lines; map concentric circles $\lvert z \rvert = R$ (noting $\lvert z \rvert = \lvert z_{\text{pole}} \rvert$ unrolls into a straight line) and Apollonius circles $\lvert g(z) \rvert = k$. |

### Master Calibration Matrix: Three Rational Functions Side by Side

| Property | New Flagship $Q(x) = \frac{x^2 - 2x - 15}{x^2 - 4x - 5}$ | Classic Reference $R(x) = \frac{x^2 - 9}{x^2 - x - 6}$ | Newsvendor Fractile $\phi(x) = \frac{x}{x + 1}$ |
| :--- | :---: | :---: | :---: |
| **Mixed Canonical Form** | $g(x) = 1 + \frac{2}{x + 1}$ | $f(x) = 1 + \frac{1}{x + 2}$ | $\phi(x) = 1 - \frac{1}{x + 1}$ |
| **Asymptote $A$, Residue $K$, Pole** | $A = 1,\; K = +2,\; z_p = -1$ | $A = 1,\; K = +1,\; z_p = -2$ | $A = 1,\; K = -1,\; z_p = -1$ |
| **Removable Hole** | $\left(5,\; \frac{4}{3}\right)$ | $(3,\; 1.2)$ | None (pure degree 1) |
| **Exact Derivative & Concavity** | $g'(x) = -\frac{2}{(x+1)^2}$ | $f'(x) = -\frac{1}{(x+2)^2}$ | $\phi'(x) = +\frac{1}{(x+1)^2}$ |
| **Isometric Radius $R_{\text{iso}} = \sqrt{\lvert K \rvert}$** | $\sqrt{2} \approx 1.414$ ($x=0$ inside Zone 3) | $1.000$ ($x=0$ in Zone 1) | $1.000$ ($x=0$ on Isometric Ring) |
| **Calibrated Wheel ($M : kM$)** | **$12 : 60$** ($k = 5$) | **$12 : 72$** ($k = 6$) | **$12 : 72$** ($\theta = 360^\circ \phi(x)$) |
| **Adjusted Outer Ticks** | **$72$ sixth-ticks** ($5^\circ$, $\Delta h = \frac{1}{6}$) | **$48$ quarter-ticks** ($7.5^\circ$, $\Delta h = \frac{1}{4}$) | **$48$ quarter-ticks** ($\Delta \phi = \frac{1}{48}$) |
| **Flagship Crimson Spoke & Slope** | **$90^\circ$ ($3 / 15$)**, $g'(0) = -2.00$ | **$45^\circ$ ($1.5 / 9$)**, $f'(0) = -0.25$ | **$180^\circ$ ($6 / 36$)**, $\phi'(1) = +0.25$ |
| **Circle That Unrolls Into a Line** | $\lvert z \rvert = 1 \mapsto \operatorname{Re}(w) = 2$ | $\lvert z \rvert = 2 \mapsto \operatorname{Re}(w) = 1.25$ | $\lvert z \rvert = 1 \mapsto \operatorname{Re}(w) = 0.5$ |
| **Fixed Points ($h(z) = z$)** | $z_{\pm} = \pm\sqrt{3} \approx \pm 1.732$ | $z_{\pm} = \frac{-1 \pm \sqrt{13}}{2} \approx 1.303, -2.303$ | $z = 0$ (parabolic double fixed point) |

---

## 1.4 Classic Reference Calibration: $R(x) = \frac{x^2 - 9}{x^2 - x - 6}$ on the $12 : 72$ (48-Tick) Wheel

To see the universal protocol adapt effortlessly to different constants, compare our new $12 : 60$ clock directly against the original *Dual-Scale Clock* study-guide fraction:

$$
R(x) = \frac{x^2 - 9}{x^2 - x - 6} = \frac{(x - 3)(x + 3)}{(x - 3)(x + 2)} \;\Longrightarrow\; f(x) = \frac{x + 3}{x + 2} = 1 + \frac{1}{x + 2} \qquad (x \neq 3,\; x \neq -2).
$$

- **Auxiliary Quadratic Pole Lock:** Subtracting $y_1 = x^2 - 5x - 14 = (x - 7)(x + 2)$ from $y_2 = x^2 - x - 6 = (x - 3)(x + 2)$ yields $(x^2 - x - 6) - (x^2 - 5x - 14) = 4(x + 2)$, locking the pole $x = -2$.
- **Removable Hole & Pole:** $\lim_{x \to 3} R(x) = \frac{6}{5} = 1.2$ gives hole $(3,\; 1.2)$; pole at $x = -2$.
- **Limit Derivative & Three Tangent Lines:**
  $$
  f'(x) = \lim_{h \to 0} \frac{f(x + h) - f(x)}{h} = -\frac{1}{(x + 2)^2}, \qquad f''(x) = +\frac{2}{(x + 2)^3}.
  $$
  - At $x = -1$ (Isometric Ring, $\lvert x + 2 \rvert = 1$): **$T_{-1}(x) = 1 - x$** ($f'(-1) = -1.00$).
  - At $x = 0$ (Flagship Origin): **$T_0(x) = 1.5 - 0.25x$** ($f'(0) = -0.25$, hitting $y = 1$ at $x = 2$ and $x$-axis at $x = 6$).
  - At $x = 2$ (Quarter-Tick): **$T_2(x) = 1.375 - 0.0625x$** ($f'(2) = -0.0625$).
- **Why Its Clock Locks to $12 : 72$ With $48$ Ticks:** Denominator constant $\lvert -6 \rvert = 6$ locks **$k = 6$** ($n_{\text{inner}} = 6 \cdot h_{\text{outer}}$, so $f(0) = 1.5$ pairs with $6 \times 1.5 = 9$ at $45^\circ$ echoing $9$ in $x^2 - 9$), and $\operatorname{lcm}(2, 4) = 4$ gives **$48$ quarter-hour ticks** ($7.5^\circ$, $\Delta h = 0.25 = \lvert f'(0) \rvert$).

![Figure 1.4: Classic 12:72 reference fraction f(x) = 1 + 1/(x + 2) with three Cartesian tangent lines paired alongside its 48-tick wheel and rim tangents](../figures/fig_04_rx_classic_12_72_tangents_and_clock.svg)

*Figure 1.4 compares the classic $12 : 72$ (48-tick) clock directly against our new $12 : 60$ (72-tick) clock from Figures 1.1–1.2, displaying all three Cartesian tangent lines $T_{-1}, T_0, T_2$ on the left and orthogonal rim tangent lines at $45^\circ$, $60^\circ$, and $90^\circ$ on the right.*

---

## 1.5 Deep Dive: Newsvendor Critical Fractiles ("Fractal $z$'s") on the Argand Circle & Tangent Graph

Now apply the exact same protocol to the **Newsvendor Model** (Edgeworth 1888; Arrow, Harris & Marschak 1951). Facing random demand $D$ with unit **underage (shortage) cost $c_u \gt 0$** and unit **overage (leftover) cost $c_o \gt 0$**, setting marginal expected benefit $c_u(1 - F(Q^*))$ equal to marginal expected cost $c_o F(Q^*)$ yields the **critical fractile** $F^*$ and optimal Normal **fractile $z$-score** $z^*$:

$$
F^* = \frac{c_u}{c_u + c_o}, \qquad z^* = \Phi_{\text{norm}}^{-1}(F^*), \qquad Q^* = \mu + \sigma z^*.
$$

*(Notation Note: Plain $\Phi = \mathbb{C} \cup \{\infty\}$ denotes the extended complex plane, while subscripted $\Phi_{\text{norm}}$ denotes the standard Normal CDF.)*

### Scale-Invariance & Exact Algebraic Unification With BOTH $Q(x)$ and $R(x)$

Multiplying both costs by any positive currency or batch multiplier $k \gt 0$ leaves the fraction unchanged: $\frac{k c_u}{k c_u + k c_o} = \frac{c_u}{c_u + c_o}$. Setting the single dimensionless cost ratio $x = c_u / c_o \ge 0$ produces:

$$
\phi(x) = \frac{x}{x + 1} = 1 - \frac{1}{x + 1}, \qquad \phi'(x) = +\frac{1}{(x + 1)^2}, \qquad \phi''(x) = -\frac{2}{(x + 1)^3} \lt 0 \quad (x \gt -1).
$$

Look at the **exact double algebraic identity** linking all three functions in this chapter:

$$
\phi(x) = 2 - f(x - 1) = \frac{3 - g(x)}{2}, \qquad \phi'(x) = -\frac{1}{2} g'(x) = +\frac{1}{(x + 1)^2}.
$$

Because $\phi(x)$ and our new flagship $g(x) = 1 + \frac{2}{x + 1}$ share the **exact same pole $x = -1$**, every step of $g(x)$ translates directly to the Newsvendor critical fractile (with $\phi''(x) \lt 0$ concave down so every Newsvendor tangent line lies strictly **above** the curve for $x \gt -1$).

### Complete Newsvendor Tangent-Line & $12 : 72$ Argand Wheel Layout

Wrapping $\theta(x) = 360^\circ \cdot \phi(x)$ around the $12 : 72$ wheel ($h = 12\phi(x),\; n = 72\phi(x) = 6h$) maps every operating state onto a single proportional spoke with orthogonal rim tangent lines:

| Cost Ratio $x = c_u / c_o$ | Fractile $\phi(x) = F^*$ | Normal $z^* = \Phi_{\text{norm}}^{-1}(F^*)$ | Tangent Slope $\phi'(x) = \frac{1}{(x+1)^2}$ | Wheel Angle $\theta$ | $12 : 72$ Spoke | Exact Tangent Line $T_{x_0}(x)$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| **$0$** | $0.000$ ($0\%$) | $-\infty$ | **$+1.0000$** | $0^\circ$ | $0 / 0$ | $y = x$ (Isometric) |
| **$\frac{1}{7} \approx 0.143$** | $0.125$ ($12.5\%$) | $-1.150$ | $+0.7656$ | $45^\circ$ | $1.5 / 9$ | $y = 0.7656x + 0.0156$ |
| **$\frac{1}{3} \approx 0.333$** | $0.250$ ($25\%$) | $-0.674$ | $+0.5625$ | $90^\circ$ | $3 / 18$ | $y = 0.5625x + 0.0625$ |
| **$1$ *(balanced)*** | **$0.500$ ($50\%$)** | **$0.000$** | **$+0.2500$** | **$180^\circ$** | **$6 / 36$** | **$y = 0.25x + 0.25$** |
| **$3$** | $0.750$ ($75\%$) | $+0.674$ | $+0.0625$ | $270^\circ$ | $9 / 54$ | $y = 0.0625x + 0.5625$ |
| **$7$** | $0.875$ ($87.5\%$) | $+1.150$ | $+0.0156$ | $315^\circ$ | $10.5 / 63$ | $y = 0.0156x + 0.7656$ |
| **$9$** | $0.900$ ($90\%$) | $+1.282$ | $+0.0100$ | $324^\circ$ | $10.8 / 64.8$ | $y = 0.01x + 0.81$ |
| **$19$** | $0.950$ ($95\%$) | $+1.645$ | $+0.0025$ | $342^\circ$ | $11.4 / 68.4$ | $y = 0.0025x + 0.9025$ |
| **$x \to \infty$** | $1.000$ ($100\%$) | $+\infty$ | $0$ | $360^\circ$ | $12 / 72$ | $y = 1$ (asymptote) |

Notice the **Reciprocal Mirror Symmetry** across the vertical $12/72$–$6/36$ diameter: swapping $c_u$ and $c_o$ sends $x \mapsto 1/x$, giving $\phi(1/x) = 1 - \phi(x)$, $z^*(1/x) = -z^*(x)$, and exact derivative ratio $\frac{\phi'(1/x)}{\phi'(x)} = x^2$. Meanwhile, $\phi'(x)$ collapses $400\times$ between $x = 0$ ($\phi' = 1.0$) and $x = 19$ ($\phi' = 0.0025$), proving quantitatively why pushing fill rates from $95\%$ toward $99\%$ demands steep underage-to-overage ratios ($x = 19 \to 99$).

![Figure 1.5: Newsvendor critical fractile function phi(x) = x/(x+1) with three exact Cartesian tangent lines paired with its 12:72 Argand circle and rim tangents](../figures/fig_05_newsvendor_tangents_and_argand_circle.svg)

*Figure 1.5 pairs the Cartesian Newsvendor hyperbola and three explicit tangent lines ($T_0, T_1, T_3$, left) directly with the $12 : 72$ Argand wheel carrying Normal $z^*$, reciprocal mirror chord, and orthogonal rim tangent lines at $180^\circ$ ($6/36$) and $270^\circ$ ($9/54$).*

---

## 1.6 Why ANY Rational Fraction Generates Directly Proportional Argand Circles on $\Phi$

Take **any** degree-1 rational fraction $f(z) = \frac{az + b}{cz + d}$ ($c \neq 0$, $ad - bc \neq 0$). Division puts it into canonical mixed form:

$$
f(z) = A + \frac{K}{z - z_{\text{pole}}}, \qquad A = \frac{a}{c},\quad z_{\text{pole}} = -\frac{d}{c},\quad K = \frac{bc - ad}{c^2}, \qquad f'(z) = -\frac{K}{(z - z_{\text{pole}})^2}.
$$

Three universal theorems prove why every such fraction automatically creates directly proportional Argand circles:

1. **Mechanism A — Apollonius Ratio Circles:** Writing $f(z) = \frac{a}{c}\cdot\frac{z - z_1}{z - z_2}$ (zero $z_1 = -b/a$, pole $z_2 = -d/c$), squaring $\left\lvert \frac{z - z_1}{z - z_2} \right\rvert = k$ gives the perpendicular bisector line when $k = 1$, and for every $k \neq 1$ an **exact Argand circle**:
   $$
   \lvert z - C(k) \rvert = \rho(k), \qquad C(k) = \frac{z_1 - k^2 z_2}{1 - k^2}, \qquad \rho(k) = \frac{k \lvert z_1 - z_2 \rvert}{\lvert 1 - k^2 \rvert}.
   $$
2. **Mechanism B — Pole-to-Asymptote Inversion & the $-2\theta$ Derivative Spin:** Parameterizing any pole-centered circle $z(\theta) = z_{\text{pole}} + R e^{i\theta}$ gives:
   $$
   w(\theta) = A + \frac{K}{R} e^{-i\theta}, \qquad f'(z(\theta)) = -\frac{K}{R^2} e^{-i 2\theta}.
   $$
   Every input circle of radius $R$ maps conformally onto an output circle of radius $\lvert K \rvert / R$ around $A$, with **strictly constant derivative modulus $\lvert f'(z) \rvert = \lvert K \rvert / R^2$** whose tangent vector spins backward at twice the orbital speed ($-2\theta$). Higher-degree rational fractions $P(z)/Q(z)$ split via partial fractions into sums of these exact pole terms and act locally via $w \approx R(z_0) + R'(z_0)(z - z_0)$ as infinitesimal directly proportional circle maps everywhere $R'(z_0) \neq 0$.
3. **Mechanism C — Universal $1 : k$ Direct-Proportion Conjugacy:** Scaling $\zeta = kz$ defines $\tilde{f}_k(\zeta) = k \cdot f\left(\frac{\zeta}{k}\right)$, scaling every circle and landmark by $k$ while leaving the derivative strictly invariant:
   $$
   \tilde{f}_k'(k z) = k \cdot f'(z) \cdot \frac{1}{k} = f'(z).
   $$

![Figure 1.6: Universal proof showing why any rational fraction creates directly proportional Argand circles via Apollonius, pole-to-asymptote inversion, and 1:k conjugacy](../figures/fig_06_universal_any_rational_fraction_circles.svg)

*Figure 1.6 summarizes all three universal circle generators for any rational fraction on $\Phi$: Apollonius constant-ratio circles with rim tangent (left), pole-to-asymptote circle inversion with $-2\theta$ derivative arrow, and $1:k$ conjugacy (right).*

---

## 1.7 From One Graduated Circle to Complex-Plane Fractals & the SVH Research Program

A single reduced degree-1 Möbius map produces smooth orbits converging from its repelling fixed point ($z_- = -\sqrt{3}$ for $g$, or $z_- = \frac{-1-\sqrt{13}}{2}$ for $f$) into its attracting fixed point ($z_+ = +\sqrt{3}$ for $g$, or $z_+ = \frac{-1+\sqrt{13}}{2}$ for $f$). Two classical, rigorous routes cross the **fractal threshold** on $\Phi$:

1. **Route 1 — Awakening the Unreduced Degree-2 Rational Map (Rational Julia Webs):** Adding a tiny complex perturbation $\varepsilon \neq 0$ prevents exact factor cancellation, awakening **both** poles simultaneously:
   $$
   R_\varepsilon(z) = \frac{z^2 - 9 + \varepsilon}{z^2 - z - 6} \qquad \text{or} \qquad Q_\varepsilon(z) = \frac{z^2 - 2z - 15 + \varepsilon}{z^2 - 4z - 5}.
   $$
   Under iteration $z_{n+1} = R_\varepsilon(z_n)$ (for example $\varepsilon = -6.25 + 0.75i$ with its period-7 attracting cycle) or $z_{n+1} = Q_\varepsilon(z_n)$ (poles $z = -1$ and $z = 5$), every point owns two preimages folding endlessly across $\Phi$, carving self-similar degree-2 rational Julia webs.
2. **Route 2 — Recursive 6-Fold Circle Constellations Inside the Dual-Scale Clock:** Pairing conformal circle scaling ($r \mapsto r/3$) with the 6-fold rotational symmetry of the $12 : 72$ clock packs 1 central disk plus 6 tangent lobes touching the rim cleanly at every even hour ($12/72, 2/12, 4/24, 6/36, 8/48, 10/60$). Repeating across four levels yields $1 + 7 + 49 + 343 = 400$ nested circles and exact **Hausdorff dimension** $D = \frac{\ln 7}{\ln 3} \approx 1.7712$.

![Figure 1.7: Classic concentric Mobius circle images alongside the 400-circle 6-fold fractal seated inside the 12:72 Argand clock](../figures/fig_07_mobius_circles_and_fractal_bridge.svg)

*Figure 1.7 unites the classic concentric circle images of $f(z) = 1 + \frac{1}{z+2}$ (where $\lvert z \rvert = 2$ unrolls into $\operatorname{Re}(w) = 1.25$, directly mirroring $\lvert z \rvert = 1$ unrolling into $\operatorname{Re}(w) = 2$ in Figure 1.3) with the complete 400-circle 6-fold fractal ($D \approx 1.7712$) seated inside the $12 : 72$ Argand clock.*

### Bridge to SVH Stages 0, 1, and 2

- **Stage 0 — Complex Iteration & Boundary Funnels:** Reading any rational formula as a dynamical system on $\Phi$ whose derivative modulus $\lvert f'(z) \rvert$ separates attracting basins ($\lt 1$) from repelling walls ($\gt 1$).
- **Stage 1 — Eisenstein Integers ($\mathbb{Z}[\omega]$):** Inheriting the 6-fold hexagonal unit-circle symmetry to split cubes $A^3 + B^3 = (A + B)(A + \omega B)(A + \omega^2 B)$.
- **Stage 2 — Modular Clock Math & CRT Sieving:** Wrapping integer arithmetic onto discrete circular clocks so impossible residue classes vanish immediately.

---

## 1.8 Practice Lab & Term 1 Self-Test Quiz

### Build-Your-Own Argand Clock Exercises

1. **Apply the 7-Step Protocol From Scratch:** Take $H(x) = \frac{x^2 + x - 12}{x^2 - 2x - 3}$. Factor top and bottom, lock the canceled hole and surviving pole via Euclidean subtraction, reduce to mixed form $A + \frac{K}{x - z_{\text{pole}}}$, compute $H'(x)$ by the $h \to 0$ limit, find the tangent line at $x = 0$, determine the calibrated multiplier $k$ and outer tick denominator $d$, and state which origin-centered circle $\lvert z \rvert = R$ unrolls into a vertical straight line.
2. **Concavity Verification:** For $g(x) = 1 + \frac{2}{x + 1}$, verify algebraically that $g(x) - T_1(x) = \frac{(x - 1)^2}{2(x + 1)} \ge 0$ for all $x \gt -1$, confirming why the tangent line $T_1(x) = 2.5 - 0.5x$ never rises above the right branch of the hyperbola.
3. **Newsvendor Bridge Check:** A print shop has $c_u = \text{USD } 27$ and $c_o = \text{USD } 9$. Compute $x$, $\phi(x)$, $g(x) = 3 - 2\phi(x)$, the tangent slope $\phi'(x)$, the $12 : 72$ clock angle, and the mirror state when $c_u$ and $c_o$ swap.

### Term 1 Diagnostic Quiz (Click to Reveal Solutions)

<details>
<summary><strong>Q1.</strong> For Q(x) = (x² − 2x − 15)/(x² − 4x − 5), what are the exact coordinates of the removable hole, the pole, the mixed-fraction form g(x), and the origin tangent line T₀(x)?</summary>

- **Answer:** Factoring gives $\frac{(x - 5)(x + 3)}{(x - 5)(x + 1)}$, so the **removable hole** is **$(5,\; \tfrac{4}{3})$** ($\lim_{x \to 5} Q(x) = \frac{8}{6} = \frac{4}{3}$), the **pole** is **$x = -1$**, the mixed form is **$g(x) = 1 + \frac{2}{x + 1}$**, the derivative is **$g'(x) = -\frac{2}{(x + 1)^2}$**, and at $(0, 3)$ the slope is $g'(0) = -2$, giving exact tangent line **$T_0(x) = 3 - 2x$**.

</details>

<details>
<summary><strong>Q2.</strong> Why does Q(x) calibrate to a 12 : 60 clock with 72 outer sixth-hour ticks (5° each), whereas R(x) = (x² − 9)/(x² − x − 6) calibrated to 12 : 72 with 48 quarter-hour ticks (7.5° each)?</summary>

- **Answer:** In $Q(x)$, the denominator constant is $\lvert -5 \rvert = 5$, locking multiplier **$k = 5$** ($12 \times 5 = 60$ inner units, pairing $g(0) = 3$ with inner $15$ to match $-15/-5$). Its landmark outputs ($\frac{4}{3}$ hole, $\frac{3}{2}$, $\frac{5}{3}$) have denominators $2$ and $3$, whose least common multiple is **$d = \operatorname{lcm}(2, 3) = 6$ ticks per outer hour** ($12 \times 6 = 72$ outer ticks at $5^\circ$, hitting $40^\circ, 45^\circ, 50^\circ, 60^\circ, 90^\circ$ dead on). By contrast, $R(x)$ has denominator constant $6$ ($12 : 72$) and quarter-tick landmarks ($\frac{5}{4}, \frac{3}{2}, \lvert f'(0) \rvert = \frac{1}{4} \implies d = 4 \implies 48$ ticks at $7.5^\circ$).

</details>

<details>
<summary><strong>Q3.</strong> For g(z) = 1 + 2/(z + 1), which origin-centered circle |z| = R unrolls into an exact vertical straight line on Φ, and what is the equation of that line?</summary>

- **Answer:** The **unit circle $\lvert z \rvert = 1$** passes directly through the pole $z = -1$, sending $-1 \mapsto \infty$. Testing $g(1) = 2$ and $g(i) = 1 + \frac{2}{1 + i} = 2 - i$ shows it unrolls into the exact vertical straight line **$\operatorname{Re}(w) = 2$**.

</details>

<details>
<summary><strong>Q4.</strong> Why does the origin x = 0 sit inside Zone 3 (Pole Blow-Up) for g(x) = 1 + 2/(x + 1) even though it sat in Zone 1 (Compression) for f(x) = 1 + 1/(x + 2)?</summary>

- **Answer:** The Isometric Ring where $\lvert g'(z) \rvert = 1$ has radius **$R_{\text{iso}} = \sqrt{\lvert K \rvert}$** around the pole. For $g(x)$, $K = 2$ gives $R_{\text{iso}} = \sqrt{2} \approx 1.414$, and the distance from $x = 0$ to pole $x = -1$ is only $1 \lt \sqrt{2}$, yielding $\lvert g'(0) \rvert = 2 \gt 1$. For $f(x)$, $K = 1$ gives $R_{\text{iso}} = 1$, and distance from $x = 0$ to pole $x = -2$ is $2 \gt 1$, yielding $\lvert f'(0) \rvert = 0.25 \lt 1$.

</details>

<details>
<summary><strong>Q5.</strong> How is the Newsvendor critical fractile φ(x) = x/(x + 1) algebraically connected to g(x) = 1 + 2/(x + 1), and why are their poles identical?</summary>

- **Answer:** **$\phi(x) = \frac{3 - g(x)}{2}$** (equivalently $g(x) = 3 - 2\phi(x)$), with **$\phi'(x) = -\frac{1}{2} g'(x) = +\frac{1}{(x + 1)^2}$**. Both share the exact pole $x = -1$, so every geometric circle theorem on $g(z)$ maps immediately onto the Newsvendor critical fractile.

</details>

---

## Primary Sources & Attribution (17 U.S.C. § 102(b))

Under 17 U.S.C. § 102(b), basic arithmetic fraction laws, algebraic factoring, limits, derivatives, Möbius transformations, Apollonius's circle theorem, and the Newsvendor critical fractile equation are uncopyrightable mathematical facts. All prose, step-by-step clock calibration protocols, worked examples, and reproducible SVG figures in this chapter are 100% original works of **SVH — Silver Horses**. Primary historical literature is credited below:

| Domain | Historical Source | Core Mathematical Fact Cited |
| :--- | :--- | :--- |
| **Fractions, Ratios & GCD** | Euclid of Alexandria, *Elements*, Books V & VII (c. 300 BCE) | Direct proportionality of magnitudes, equivalent ratios, and Euclidean GCD algorithm |
| **Ratio Circles** | Apollonius of Perga, *Plane Loci* (c. 200 BCE; reconstructed via Pappus) | Constant distance ratio $\lvert z - z_1 \rvert / \lvert z - z_2 \rvert = k$ traces an exact circle or line |
| **Limits & Derivatives** | Augustin-Louis Cauchy, *Résumé des leçons sur le calcul infinitésimal* (1823) | Formal $\lim_{h \to 0} \frac{f(x + h) - f(x)}{h}$ definition of the derivative |
| **Conformal Circle Maps** | August Ferdinand Möbius, *Über eine neue Verwandtschaft zwischen ebenen Figuren* (1855) | Fractional linear maps preserve angles and generalized circles on $\Phi$ |
| **Newsvendor Fractile** | Francis Ysidro Edgeworth, *The Mathematical Theory of Banking*, JRSS (1888); Kenneth J. Arrow, Theodore Harris & Jacob Marschak, *Optimal Inventory Policy*, *Econometrica* **19**(3) (1951) | Optimal stocking critical fractile $F^* = \frac{c_u}{c_u + c_o}$ and Normal quantile $z^* = \Phi_{\text{norm}}^{-1}(F^*)$ |
| **Rational Julia Sets** | Gaston Julia (1918) & Pierre Fatou (1919), *Mémoire sur l'itération des fonctions rationnelles* | Degree $\ge 2$ rational iteration on $\Phi$ produces self-similar fractal Julia webs |
| **Fractal Dimension** | Felix Hausdorff (1918); Benoit B. Mandelbrot, *The Fractal Geometry of Nature* (1982) | Scaling dimension $D = \frac{\ln N}{\ln(1/r)}$ for self-similar circle constellations |
